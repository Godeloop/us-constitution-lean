import USConstitution.Model

namespace USConstitution

/-- Article IV §1 ¶1. Full faith and credit.

Full Faith and Credit shall be given in each State to the public Acts, Records, and judicial
Proceedings of every other State. And the Congress may by general Laws prescribe the Manner in
which such Acts, Records and Proceedings shall be proved, and the Effect thereof.
-/
def art4_1_1 : Provision where
  citation := .article 4 1 1
  rules := [
    duty .state .giveFullFaithAndCreditToOtherStatesPublicActsRecordsAndProceedings,
    power .congress .prescribeProofAndEffectOfThoseActsRecordsAndProceedingsByGeneralLaw]

/-- Article IV §2 ¶1. Interstate privileges and immunities.

The Citizens of each State shall be entitled to all Privileges and Immunities of Citizens in
the several States.
-/
def art4_2_1 : Provision where
  citation := .article 4 2 1
  rules := [
    right .stateCitizen .privilegesAndImmunitiesOfCitizensInSeveralStates]

/-- Article IV §2 ¶2. Interstate extradition.

A Person charged in any State with Treason, Felony, or other Crime, who shall flee from
Justice, and be found in another State, shall on Demand of the executive Authority of the
State from which he fled, be delivered up, to be removed to the State having Jurisdiction of
the Crime.
-/
def art4_2_2 : Provision where
  citation := .article 4 2 2
  rules := [
    duty .asylumState .deliverFugitiveToStateWithJurisdiction
      (fun c => (c.fact .chargedWithTreasonFelonyOrOtherCrime) && (c.fact .fledChargingState) &&
        (c.fact .foundInOtherState) && (c.fact .chargingStateExecutiveDemandsReturn))]

/-- Article IV §2 ¶3. Historical fugitive service clause.

No Person held to Service or Labour in one State, under the Laws thereof, escaping into
another, shall, in Consequence of any Law or Regulation therein, be discharged from such
Service or Labour, but shall be delivered up on Claim of the Party to whom such Service or
Labour may be due.
-/
def art4_2_3 : Provision where
  citation := .article 4 2 3
  rules := [
    ban .asylumState .dischargeEscapedPersonByLocalLaw
      (fun c => (c.fact .legallyHeldToServiceInOriginState) && (c.fact .escapedIntoAnotherState)),
    duty .asylumState .deliverEscapedPerson
      (fun c => (c.fact .legallyHeldToServiceInOriginState) && (c.fact .escapedIntoAnotherState) &&
        (c.fact .claimByPartyToWhomServiceDue))]

/-- Article IV §3 ¶1. Admission and formation of states.

New States may be admitted by the Congress into this Union; but no new State shall be formed
or erected within the Jurisdiction of any other State; nor any State be formed by the Junction
of two or more States, or Parts of States, without the Consent of the Legislatures of the
States concerned as well as of the Congress.
-/
def art4_3_1 : Provision where
  citation := .article 4 3 1
  rules := [
    power .congress .admitNewState,
    ban .unitedStates .formNewState
      (fun c => ((c.fact .insideExistingState) || (c.fact .joiningStatesOrParts)) &&
        !((c.fact .allAffectedStateLegislaturesConsent) && (c.fact .congressConsents)))]

/-- Article IV §3 ¶2. Federal territory, property and claims.

The Congress shall have Power to dispose of and make all needful Rules and Regulations
respecting the Territory or other Property belonging to the United States; and nothing in this
Constitution shall be so construed as to Prejudice any Claims of the United States, or of any
particular State.
-/
def art4_3_2 : Provision where
  citation := .article 4 3 2
  rules := [
    power .congress .disposeOfFederalTerritoryOrProperty,
    power .congress .makeNeedfulRulesForFederalTerritoryOrProperty,
    ban .interpreter .construeConstitutionToPrejudiceUSOrStateClaims]

/-- Article IV §4 ¶1. Guarantees to the states.

The United States shall guarantee to every State in this Union a Republican Form of
Government, and shall protect each of them against Invasion; and on Application of the
Legislature, or of the Executive (when the Legislature cannot be convened) against domestic
Violence.
-/
def art4_4_1 : Provision where
  citation := .article 4 4 1
  rules := [
    duty .unitedStates .guaranteeRepublicanGovernmentToEachState,
    duty .unitedStates .protectEachStateAgainstInvasion,
    duty .unitedStates .protectStateAgainstDomesticViolence
      (fun c => (c.fact .stateLegislatureApplies) || ((c.fact .stateExecutiveApplies) &&
        !(c.fact .stateLegislatureCanConvene)))]

def articleIVProvisions : List Provision := [
  art4_1_1,
  art4_2_1,
  art4_2_2,
  art4_2_3,
  art4_3_1,
  art4_3_2,
  art4_4_1]

end USConstitution
