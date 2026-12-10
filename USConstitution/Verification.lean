import USConstitution.Catalogue

namespace USConstitution

/-! Structural checks run at build time. The text inventory comes from the three
    National Archives transcriptions and is independent of the rule declarations. -/
#guard constitution.length == 139
#guard constitution.all fun p => !p.rules.isEmpty
#guard (constitution.map (·.citation.key)) == (transcript.map Prod.fst)
#guard (transcript.map Prod.fst).eraseDups.length == 139
#guard transcript.all fun pair => !pair.2.isEmpty

private def countArticle (n : Nat) : Nat := constitution.countP fun p =>
  match p.citation with
  | .article a .. => a == n
  | _ => false

private def countAmendment (n : Nat) : Nat := constitution.countP fun p =>
  match p.citation with
  | .amendment a .. => a == n
  | _ => false

#guard ((List.range 7).map (fun n => countArticle (n+1))) == [53, 13, 6, 7, 1, 3, 1]
#guard ((List.range 27).map (fun n => countAmendment (n+1))) ==
  [1,1,1,1,1,1,1,1,1,1,1,1,2,5,2,1,3,3,2,6,3,2,3,2,5,2,1]

/-- Rule-level consequence of satisfying the registered provision. -/
theorem satisfiesActiveRule {p : Provision} {r : Rule} {c : Context} {i : Interpretation}
    (hs : p.Satisfied c i) (ha : p.citation.activeOn c.date = true)
    (hm : r ∈ p.rules) (hc : r.condition c = true) : (r.conclusion c).Satisfied i := by
  apply hs
  simp only [Provision.conclusions, ha, ite_true]
  exact List.mem_filterMap.mpr ⟨r, hm, by simp [hc]⟩

/-- The denominator is the membership present. The theorem gives a constraint on
    conduct in every interpretation satisfying Article I §3 clause 6. -/
theorem noConvictionBelowThreshold (c : Context) (i : Interpretation)
    (ha : art1_3_6.citation.activeOn c.date = true)
    (trial : c.fact .impeachmentTrial = true)
    (shortfall : twoThirds (c.number .guiltyVotes) (c.number .senatorsPresent) = false)
    (hs : art1_3_6.Satisfied c i) : ¬ i.performed .senate .convictOnImpeachment := by
  let r := ban .senate .convictOnImpeachment (fun d =>
    d.fact .impeachmentTrial && !twoThirds (d.number .guiltyVotes) (d.number .senatorsPresent))
  have hm : r ∈ art1_3_6.rules := by simp [r, art1_3_6]
  have hc : r.condition c = true := by simp [r, ban, norm, trial, shortfall]
  exact satisfiesActiveRule hs ha hm hc .senate (Or.inl rfl)

/-- Exact arithmetic for every valid tally, without rounding or floating point. -/
theorem twoThirds_iff (yes present : Nat) (positive : 0 < present) (valid : yes ≤ present) :
    twoThirds yes present = true ↔ 3 * yes ≥ 2 * present := by
  simp [twoThirds, fraction, positive, valid, Nat.mul_comm]

/-- The Eighteenth Amendment's substantive paragraph yields no effect after repeal,
    regardless of the activity or the other facts of the case. -/
theorem eighteenthRepealed (c : Context) (afterRepeal : c.date ≥ 19331205) :
    am18_1_1.conclusions c = [] := by
  have h : ¬ c.date < 19331205 := by omega
  simp [am18_1_1, Provision.conclusions, Citation.activeOn, h]

/-- Even unanimous ratification cannot bypass the affected state's consent requirement. -/
theorem equalSuffrageRequiresConsent (c : Context)
    (loss : c.fact .deprivesStateOfEqualSenateSuffrage = true)
    (refusal : c.fact .affectedStateConsents = false) : amendmentAdopted c = false := by
  simp [amendmentAdopted, loss, refusal]

namespace Examples

/-- Finite synthetic cases. For these examples only, unlisted premises are false
    and unlisted counts are zero. Always identify the provision being queried. -/
def scenario (date : Nat) (facts : List Fact := [])
    (counts : List (Quantity × Nat) := []) : Context where
  date := date
  fact := facts.contains
  number := fun q => (counts.lookup q).getD 0

private def finds (p : Provision) (c : Context) (e : Effect) : Bool :=
  (p.conclusions c).contains e

def impeachment (present yes : Nat) : Context :=
  scenario 20200101 [.impeachmentTrial] [(.senatorsPresent, present), (.guiltyVotes, yes)]

#guard finds art1_3_6 (impeachment 100 66) (.norm .ban .senate .convictOnImpeachment)
#guard !(finds art1_3_6 (impeachment 100 67) (.norm .ban .senate .convictOnImpeachment))
#guard !(finds art1_3_6 (impeachment 90 60) (.norm .ban .senate .convictOnImpeachment))

private def convention (yes : Nat) : Context :=
  { scenario 20200101 [.articleVConventionDulyCalled, .conventionProposed]
      [(.allStates, 50), (.ratifyingStateConventions, yes)] with ratificationMode := .conventions }

#guard finds art5_0_1 (convention 38) (.norm .constitutes .proposal .partOfConstitution)
#guard !(finds art5_0_1 (convention 37) (.norm .constitutes .proposal .partOfConstitution))
#guard !(amendmentAdopted { convention 38 with ratificationMode := .legislatures })

private def prohibition (date : Nat) := scenario date [.beveragePurpose, .withinUSOrItsJurisdiction]
private def saleBan := Effect.norm .ban .allActors .sellIntoxicatingLiquor
#guard !(finds am18_1_1 (prohibition 19200116) saleBan)
#guard finds am18_1_1 (prohibition 19200117) saleBan
#guard finds am18_1_1 (prohibition 19331204) saleBan
#guard !(finds am18_1_1 (prohibition 19331205) saleBan)
#guard finds am21_1_1 (prohibition 19331205) (.norm .constitutes .amendment18 .repealed)

private def civilJury (cents : Nat) := scenario 20200101 [.suitAtCommonLaw] [(.amountInControversyCents, cents)]
#guard !(finds am7_0_1 (civilJury 2000) (.norm .right .litigant .juryTrial))
#guard finds am7_0_1 (civilJury 2001) (.norm .right .litigant .juryTrial)

private def electionAge (age : Nat) := scenario 20200101 [.usCitizen, .onAccountOfAge] [(.ageYears, age)]
#guard !(finds am26_1_1 (electionAge 17) (.norm .ban .federalOrStateGovernment .denyOrAbridgeVote))
#guard finds am26_1_1 (electionAge 18) (.norm .ban .federalOrStateGovernment .denyOrAbridgeVote)

private def incumbent (elapsed : Nat) : Context :=
  { scenario 20200101 [] [(.priorPresidentialElectionsWon, 1)] with
    serviceInOthersTerms := [⟨elapsed, 731⟩] }
#guard !(finds am22_1_1 (incumbent 731) (.norm .ban .person .beElectedPresident))
#guard finds am22_1_1 (incumbent 732) (.norm .ban .person .beElectedPresident)

private def compensation := Effect.norm .ban .compensationLaw .takeEffect
#guard finds am27_0_1 (scenario 20200101 [.variesPayForCongressionalService]) compensation
#guard !(finds am27_0_1 (scenario 20200101
  [.variesPayForCongressionalService, .houseElectionIntervenedSinceLaw]) compensation)

private def vetoCase (blocked : Bool) : Context :=
  scenario 20200101 ([.presentedAfterBicameralPassage, .notSignedOrReturnedWithinTenDays] ++
    (if blocked then [.adjournmentPreventsReturn] else [])) [(.elapsedDaysExcludingSundays, 10)]
#guard finds art1_7_2 (vetoCase false) (.norm .constitutes .bill .becomesLaw)
#guard finds art1_7_2 (vetoCase true) (.norm .constitutes .bill .failsToBecomeLaw)
#guard !(finds art1_7_2 (vetoCase true) (.norm .constitutes .bill .becomesLaw))

private def disputedRecovery (delay decision : Nat) : Context :=
  scenario 20200101 [.afterSectionFourDeclaration, .presidentSentWrittenRecoveryToBothRecipients,
    .renewedJointDeclarationAfterRecovery, .vpJoinedWrittenInabilityToBothRecipients,
    .congressVotedPresidentUnable, .fourDayChallengeWindowClosed]
    [(.principalOfficersJoining, 6), (.principalOfficers, 10), (.daysFromRecoveryToChallenge, delay),
     (.daysFromRequiredAssembly, decision), (.senateYes, 60), (.senateVoting, 90),
     (.houseYes, 200), (.houseVoting, 300)]
#guard finds am25_4_2 (disputedRecovery 4 21) (.norm .duty .vicePresident .continueAsActingPresident)
#guard finds am25_4_2 (disputedRecovery 5 21) (.norm .duty .president .resumePresidentialDuties)
#guard finds am25_4_2 (disputedRecovery 4 22) (.norm .duty .president .resumePresidentialDuties)

/-- Distinct voters, with repeat denials and the crime exception. -/
private def roll : List Resident := [
  ⟨true, true, 19, [⟨.usRepresentatives, false⟩]⟩,
  ⟨true, true, 43, [⟨.stateJudiciary, false⟩, ⟨.stateLegislature, false⟩]⟩,
  ⟨true, true, 36, [⟨.presidentialElectors, true⟩]⟩]

private def apportionment (reading : ApportionmentReading) : Context :=
  { scenario 20200101 [] [(.allPersons, 150)] with
    residentRoll := roll, apportionmentReading := reading }

#guard finds am14_2_1 (apportionment .originalAgeText) (.quantity .state .reducedBasisNumerator 150)
#guard finds am14_2_1 (apportionment .originalAgeText) (.quantity .state .reducedBasisDenominator 2)
#guard finds am14_2_1 (apportionment .applyVotingAgeChange) (.quantity .state .reducedBasisNumerator 150)
#guard finds am14_2_1 (apportionment .applyVotingAgeChange) (.quantity .state .reducedBasisDenominator 3)

private def usBornVoter := scenario 20200101 [.bornInUS, .subjectToUSJurisdiction, .onAccountOfRace]
#guard finds am14_1_1 usBornVoter (.norm .constitutes .person .citizenOfUnitedStates)
#guard finds am15_1_1 usBornVoter (.norm .ban .federalOrStateGovernment .denyOrAbridgeVote)

private def januaryMeeting := Effect.atTime .congress .annualMeeting ⟨1, 3, 12, 0⟩
#guard !(finds am20_2_1 (scenario 19331014) januaryMeeting)
#guard finds am20_2_1 (scenario 19331015) januaryMeeting
#guard !(finds am20_2_1 (scenario 19331015 [.differentDaySetByLaw]) januaryMeeting)
#guard finds art1_4_2 (scenario 19331014) (.norm .duty .congress .meetOnFirstMondayOfDecember)
#guard !(finds art1_4_2 (scenario 19331015) (.norm .duty .congress .meetOnFirstMondayOfDecember))

private def originalBallots := Effect.norm .duty .electors .castBallotsForTwoPersons
#guard finds art2_1_3 (scenario 17890204) originalBallots
#guard !(finds art2_1_3 (scenario 18040615) originalBallots)
#guard finds am12_0_1 (scenario 18040615)
  (.norm .duty .electors .castDistinctNamedBallotsForPresidentAndVicePresident)

private def repealProposal (completion : Nat) (mode : RatificationMode) : Context :=
  { scenario 19400221 [.articleVConventionDulyCalled, .conventionProposed]
      [(.allStates, 48), (.ratifyingStateConventions, 36), (.ratifyingLegislatures, 36)] with
    ratificationMode := mode, amendmentUnderReview := some 21, proposalRatifiedOn := some completion }
#guard amendmentAdopted (repealProposal 19400220 .conventions)
#guard !(amendmentAdopted (repealProposal 19400221 .conventions))
#guard !(amendmentAdopted (repealProposal 19400220 .legislatures))

end Examples
end USConstitution
