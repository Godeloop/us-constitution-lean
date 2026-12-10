import USConstitution.Model

namespace USConstitution

/-- Article VI ¶1. Prior debts and engagements.

All Debts contracted and Engagements entered into, before the Adoption of this Constitution,
shall be as valid against the United States under this Constitution, as under the
Confederation.
-/
def art6_0_1 : Provision where
  citation := .article 6 0 1
  rules := [
    constitutes .unitedStates .priorDebtOrEngagementAsValidAsUnderConfederation
      (fun c => (c.fact .debtContractedOrEngagementEnteredBeforeAdoption))]

/-- Article VI ¶2. Supremacy and state judges.

This Constitution, and the Laws of the United States which shall be made in Pursuance thereof;
and all Treaties made, or which shall be made, under the Authority of the United States, shall
be the supreme Law of the Land; and the Judges in every State shall be bound thereby, any
Thing in the Constitution or Laws of any State to the Contrary notwithstanding.
-/
def art6_0_2 : Provision where
  citation := .article 6 0 2
  rules := [
    constitutes .instrument .supremeLawOfLand
      (fun c => supremeLaw c),
    duty .stateJudge .followSupremeLawDespiteContraryStateConstitutionOrLaw
      (fun c => supremeLaw c)]

/-- Article VI ¶3. Oaths and religious tests.

The Senators and Representatives before mentioned, and the Members of the several State
Legislatures, and all executive and judicial Officers, both of the United States and of the
several States, shall be bound by Oath or Affirmation, to support this Constitution; but no
religious Test shall ever be required as a Qualification to any Office or public Trust under
the United States.
-/
def art6_0_3 : Provision where
  citation := .article 6 0 3
  rules := [
    duty .officeHolder .supportConstitutionByOathOrAffirmation
      (fun c => (c.fact .memberOfCongress) || (c.fact .memberOfStateLegislature) ||
        (c.fact .federalOrStateExecutiveOrJudicialOfficer)),
    ban .unitedStates .requireReligiousTestForFederalOfficeOrPublicTrust]

def articleVIProvisions : List Provision := [
  art6_0_1,
  art6_0_2,
  art6_0_3]

end USConstitution
