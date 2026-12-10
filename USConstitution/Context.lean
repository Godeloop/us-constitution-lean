import USConstitution.Vocabulary

namespace USConstitution

inductive OriginalState where
  | newHampshire | massachusetts | rhodeIsland | connecticut | newYork | newJersey
  | pennsylvania | delaware | maryland | virginia | northCarolina | southCarolina | georgia
  deriving BEq, DecidableEq, Repr

def initialSeats : Option OriginalState → Nat
  | some .newHampshire => 3
  | some .massachusetts => 8
  | some .rhodeIsland => 1
  | some .connecticut => 5
  | some .newYork => 6
  | some .newJersey => 4
  | some .pennsylvania => 8
  | some .delaware => 1
  | some .maryland => 6
  | some .virginia => 10
  | some .northCarolina => 5
  | some .southCarolina => 5
  | some .georgia => 3
  | none => 0

inductive RatificationMode where
  | legislatures | conventions
  deriving BEq, DecidableEq, Repr

inductive ApportionmentReading where
  | originalAgeText | applyVotingAgeChange
  deriving BEq, DecidableEq, Repr

inductive Election where
  | presidentialElectors | usRepresentatives | stateExecutive
  | stateJudiciary | stateLegislature | other
  deriving BEq, DecidableEq, Repr

structure VotingDenial where
  election : Election
  forRebellionOrOtherCrime : Bool

structure TermService where
  served : Nat
  twoCalendarYears : Nat

structure Resident where
  male : Bool
  usCitizen : Bool
  ageYears : Nat
  denials : List VotingDenial

/-- An interpretation of one case at one date. Dates use Gregorian YYYYMMDD.
    The caller fixes the relevant person, state, act, measure and proceeding.
    Counterfactual inputs are possible. Institutional sittings are assumed valid
    unless the provision itself is testing the quorum. -/
structure Context where
  date : Nat
  fact : Fact → Bool
  number : Quantity → Nat
  originalState : Option OriginalState := none
  ratificationMode : RatificationMode := .legislatures
  residentRoll : List Resident := []
  serviceInOthersTerms : List TermService := []
  amendmentUnderReview : Option Nat := none
  proposalRatifiedOn : Option Nat := none
  apportionmentReading : ApportionmentReading := .originalAgeText

/-- Counts refer to one vote with a positive denominator. -/
def fraction (yes total numerator denominator : Nat) : Bool :=
  total > 0 && yes ≤ total && denominator > 0 && yes * denominator ≥ total * numerator

def twoThirds (yes total : Nat) : Bool := fraction yes total 2 3

def majority (yes total : Nat) : Bool :=
  total > 0 && yes ≤ total && 2 * yes > total

/-- House and Senate denominators are those voting in a valid sitting.
    Rules that expressly require all appointees or the members present use separate quantities. -/
def bothTwoThirds (c : Context) : Bool :=
  twoThirds (c.number .houseYes) (c.number .houseVoting) && twoThirds (c.number .senateYes) (c.number .senateVoting)

/-- For the congressional proposal route the denominator is each chamber's members
    present, with a quorum in each chamber (National Prohibition Cases). -/
def articleVProposalVote (c : Context) : Bool :=
  (c.fact .bothHousesHaveQuorum) && twoThirds (c.number .houseYes) (c.number .housePresent) && twoThirds (c.number .senateYes) (c.number .senatorsPresent)

def presidentialQualifications (c : Context) : Bool :=
  (c.number .ageYears) ≥ 35 && (c.number .yearsUSResident) ≥ 14 &&
    ((c.fact .naturalBornUSCitizen) || (c.fact .usCitizenAtConstitutionAdoption))

def presidentialVacancy (c : Context) : Bool :=
  (c.fact .presidentRemoved) || (c.fact .presidentDied) || (c.fact .presidentResigned)

def ordinaryAppointment (c : Context) : Bool :=
  ((c.fact .ambassadorMinisterConsulOrSupremeCourtJudge) ||
    ((c.fact .otherFederalOfficeEstablishedByLaw) && !(c.fact .appointmentOtherwiseProvidedByConstitution))) &&
    !((c.fact .inferiorOfficer) && (c.fact .appointmentVestedElsewhereByLaw))

def eleventhSuit (c : Context) : Bool :=
  (c.fact .suitInLawOrEquityAgainstState) && ((c.fact .plaintiffCitizenOfAnotherState) || (c.fact .plaintiffForeignCitizenOrSubject))

def eleventhBar (c : Context) : Bool := c.date ≥ 17950207 && eleventhSuit c

def enumeratedFederalCase (c : Context) : Bool :=
  (c.fact .arisesUnderConstitutionFederalLawOrTreaty) || (c.fact .affectsDiplomatOrConsul) ||
  (c.fact .admiraltyOrMaritime) || (c.fact .unitedStatesParty) || (c.fact .controversyBetweenStates) ||
  (c.fact .betweenStateAndOtherStatesCitizen) || (c.fact .betweenCitizensOfDifferentStates) ||
  (c.fact .sameStateCitizensClaimLandUnderDifferentStateGrants) ||
  (c.fact .betweenStateOrItsCitizensAndForeignStateCitizensOrSubjects)

def supremeLaw (c : Context) : Bool :=
  (c.fact .isConstitution) || (c.fact .federalLawMadePursuantToConstitution) || (c.fact .treatyUnderUSAuthority)

def ratifiedAsSpecified (c : Context) : Bool :=
  match c.ratificationMode with
  | .legislatures => fraction (c.number .ratifyingLegislatures) (c.number .allStates) 3 4
  | .conventions => fraction (c.number .ratifyingStateConventions) (c.number .allStates) 3 4

/-- The four textual seven-year deadlines all start on dates other than Feb. 29.
    Adding 70000 to YYYYMMDD therefore gives their seventh calendar anniversary. -/
def withinSevenYears (c : Context) (submission : Nat) : Bool :=
  c.proposalRatifiedOn.any fun d => submission ≤ d && d ≤ submission + 70000 && d ≤ c.date

def timelyLegislativeRatification (c : Context) (submission : Nat) : Bool :=
  withinSevenYears c submission && c.ratificationMode == .legislatures &&
    fraction (c.number .ratifyingLegislatures) (c.number .allStates) 3 4

def timelyConventionRatification (c : Context) (submission : Nat) : Bool :=
  withinSevenYears c submission && c.ratificationMode == .conventions &&
    fraction (c.number .ratifyingStateConventions) (c.number .allStates) 3 4

def specificRatificationCondition (c : Context) : Bool :=
  match c.amendmentUnderReview with
  | some 18 => timelyLegislativeRatification c 19171218
  | some 20 => timelyLegislativeRatification c 19320302
  | some 21 => timelyConventionRatification c 19330220
  | some 22 => timelyLegislativeRatification c 19470321
  | _ => true

/-- The proposal and ratification are distinct events. The state-application count is
    a condition for calling the convention, not a count of votes on its proposal. -/
def amendmentAdopted (c : Context) : Bool :=
  let proposed := ((c.fact .congressProposed) && articleVProposalVote c) ||
    ((c.fact .articleVConventionDulyCalled) && (c.fact .conventionProposed))
  proposed && ratifiedAsSpecified c && specificRatificationCondition c &&
    !(c.date < 18080101 && (c.fact .affectsProtectedImportationOrDirectTaxClause)) &&
    (!(c.fact .deprivesStateOfEqualSenateSuffrage) || (c.fact .affectedStateConsents))

/-- Reading of the interaction between Amendments XIV §2 and XXVI §1. -/
def usesEighteenYearCohort (c : Context) : Bool :=
  c.date ≥ 19710701 && c.apportionmentReading == .applyVotingAgeChange

def inRepresentationCohort (c : Context) (r : Resident) : Bool :=
  r.male && r.usCitizen && r.ageYears ≥ (if usesEighteenYearCohort c then 18 else 21)

def representationDenominator (c : Context) : Nat :=
  c.residentRoll.countP (inRepresentationCohort c)

/-- One row per resident. Multiple denials to a single resident count once. -/
def representationDenials (c : Context) : Nat :=
  c.residentRoll.countP fun r =>
    inRepresentationCohort c r && r.denials.any fun d =>
      d.election != .other && !d.forRebellionOrOtherCrime

/-- Each written declaration must reach the Speaker and the Senate president pro tempore.
    The alternative body's legal establishment is a separate condition from its majority. -/
def jointInabilityDeclaration (c : Context) : Bool :=
  (c.fact .vpJoinedWrittenInabilityToBothRecipients) &&
    (majority (c.number .principalOfficersJoining) (c.number .principalOfficers) ||
      ((c.fact .alternativeBodyEstablishedByLaw) && majority (c.number .alternativeMembersJoining) (c.number .alternativeMembers)))

def timelyChallenge (c : Context) : Bool :=
  (c.fact .afterSectionFourDeclaration) && (c.fact .presidentSentWrittenRecoveryToBothRecipients) &&
    (c.fact .renewedJointDeclarationAfterRecovery) && jointInabilityDeclaration c &&
    (c.number .daysFromRecoveryToChallenge) ≤ 4

/-- The 21-day clock uses the required assembly date if Congress was out of session. -/
def decisionDays (c : Context) : Nat :=
  if (c.fact .congressInSessionAtChallenge) then (c.number .daysFromChallengeReceipt) else (c.number .daysFromRequiredAssembly)

def congressionalInabilityDetermination (c : Context) : Bool :=
  (c.fact .congressVotedPresidentUnable) && decisionDays c ≤ 21 && bothTwoThirds c

def priorSectionThreeOath (c : Context) : Bool :=
  (c.fact .previouslySworeToSupportConstitution) &&
    ((c.fact .thenMemberOfCongress) || (c.fact .thenOfficerOfUnitedStates) ||
     (c.fact .thenMemberOfStateLegislature) || (c.fact .thenStateExecutiveOrJudicialOfficer))

/-- Each record aggregates service as holder or acting President during one term
    to which another person was elected, in a common exact unit. -/
def servedOverTwoYearsOfAnotherTerm (c : Context) : Bool :=
  c.serviceInOthersTerms.any fun t => t.served > t.twoCalendarYears

def citizenshipClause (c : Context) : Bool :=
  ((c.fact .bornInUS) || (c.fact .naturalizedInUS)) && (c.fact .subjectToUSJurisdiction)

/-- Citizenship may be independently established, or follow from Amendment XIV. -/
def isUSCitizen (c : Context) : Bool :=
  (c.fact .usCitizen) || (c.date ≥ 18680709 && citizenshipClause c)

end USConstitution
