import USConstitution.Model

namespace USConstitution

/-- Article III §1 ¶1. Judicial vesting, tenure and compensation.

The judicial Power of the United States, shall be vested in one supreme Court, and in such
inferior Courts as the Congress may from time to time ordain and establish. The Judges, both
of the supreme and inferior Courts, shall hold their Offices during good Behaviour, and shall,
at stated Times, receive for their Services, a Compensation, which shall not be diminished
during their Continuance in Office.
-/
def art3_1_1 : Provision where
  citation := .article 3 1 1
  rules := [
    assign .unitedStates .numberOfSupremeCourts (fun _ => 1),
    constitutes .supremeCourt .vestedWithFederalJudicialPower,
    constitutes .inferiorCourt .vestedWithFederalJudicialPower
      (fun c => (c.fact .courtEstablishedByCongress)),
    right .federalJudge .holdOfficeDuringGoodBehaviour,
    right .federalJudge .receiveCompensationAtStatedTimes,
    ban .unitedStates .diminishFederalJudgeCompensation
      (fun c => (c.fact .judgeContinuesInOffice))]

/-- Article III §2 ¶1. Heads of federal judicial power.

The judicial Power shall extend to all Cases, in Law and Equity, arising under this
Constitution, the Laws of the United States, and Treaties made, or which shall be made, under
their Authority;—to all Cases affecting Ambassadors, other public Ministers and Consuls;—to
all Cases of admiralty and maritime Jurisdiction;—to Controversies to which the United States
shall be a Party;—to Controversies between two or more States;— between a State and Citizens
of another State,—between Citizens of different States,—between Citizens of the same State
claiming Lands under Grants of different States, and between a State, or the Citizens thereof,
and foreign States, Citizens or Subjects.
-/
def art3_2_1 : Provision where
  citation := .article 3 2 1
  rules := [
    power .federalJudiciary .hearCase
      (fun c => enumeratedFederalCase c && !(eleventhBar c))]

/-- Article III §2 ¶2. Original and appellate jurisdiction.

In all Cases affecting Ambassadors, other public Ministers and Consuls, and those in which a
State shall be Party, the supreme Court shall have original Jurisdiction. In all the other
Cases before mentioned, the supreme Court shall have appellate Jurisdiction, both as to Law
and Fact, with such Exceptions, and under such Regulations as the Congress shall make.
-/
def art3_2_2 : Provision where
  citation := .article 3 2 2
  rules := [
    power .supremeCourt .exerciseOriginalJurisdiction
      (fun c => enumeratedFederalCase c && !(eleventhBar c) && ((c.fact .affectsDiplomatOrConsul) ||
        (c.fact .stateParty))),
    power .supremeCourt .exerciseAppellateJurisdictionOnLawAndFact
      (fun c => enumeratedFederalCase c && !(eleventhBar c) && !((c.fact .affectsDiplomatOrConsul) ||
        (c.fact .stateParty)) && !(c.fact .exceptedByCongress) && (c.fact .congressionalAppellateRegulationsSatisfied))]

/-- Article III §2 ¶3. Jury and venue.

The Trial of all Crimes, except in Cases of Impeachment, shall be by Jury; and such Trial
shall be held in the State where the said Crimes shall have been committed; but when not
committed within any State, the Trial shall be at such Place or Places as the Congress may by
Law have directed.
-/
def art3_2_3 : Provision where
  citation := .article 3 2 3
  rules := [
    duty .judiciary .tryCrimeByJury
      (fun c => (c.fact .criminalTrial) && !(c.fact .impeachmentCase)),
    duty .judiciary .holdTrialInStateOfCrime
      (fun c => (c.fact .criminalTrial) && !(c.fact .impeachmentCase) && (c.fact .crimeCommittedInState)),
    duty .judiciary .holdTrialAtPlaceDirectedByCongress
      (fun c => (c.fact .criminalTrial) && !(c.fact .impeachmentCase) && !(c.fact .crimeCommittedInState))]

/-- Article III §3 ¶1. Treason and proof.

Treason against the United States, shall consist only in levying War against them, or in
adhering to their Enemies, giving them Aid and Comfort. No Person shall be convicted of
Treason unless on the Testimony of two Witnesses to the same overt Act, or on Confession in
open Court.
-/
def art3_3_1 : Provision where
  citation := .article 3 3 1
  rules := [
    constitutes .conduct .treasonAgainstUS
      (fun c => (c.fact .leviesWarAgainstUS) || ((c.fact .adheresToUSEnemies) && (c.fact .givesThemAidAndComfort))),
    ban .judiciary .treatConductAsTreason
      (fun c => !((c.fact .leviesWarAgainstUS) || ((c.fact .adheresToUSEnemies) && (c.fact .givesThemAidAndComfort)))),
    ban .judiciary .convictOfTreason
      (fun c => (c.number .witnessesToSameOvertAct) < 2 && !(c.fact .confessionInOpenCourt))]

/-- Article III §3 ¶2. Punishment of treason.

The Congress shall have Power to declare the Punishment of Treason, but no Attainder of
Treason shall work Corruption of Blood, or Forfeiture except during the Life of the Person
attainted.
-/
def art3_3_2 : Provision where
  citation := .article 3 3 2
  rules := [
    power .congress .declarePunishmentOfTreason,
    ban .unitedStates .imposeCorruptionOfBloodForTreason,
    ban .unitedStates .forfeitBeyondLifeOfAttaintedPerson]

def articleIIIProvisions : List Provision := [
  art3_1_1,
  art3_2_1,
  art3_2_2,
  art3_2_3,
  art3_3_1,
  art3_3_2]

end USConstitution
