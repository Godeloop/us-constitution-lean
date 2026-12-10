import USConstitution.Model

namespace USConstitution

/-- Article II §1 ¶1. Executive vesting and term.

The executive Power shall be vested in a President of the United States of America. He shall
hold his Office during the Term of four Years, and, together with the Vice President, chosen
for the same Term, be elected, as follows
-/
def art2_1_1 : Provision where
  citation := .article 2 1 1
  rules := [
    exclusive .president .exerciseFederalExecutivePower,
    assign .president .termYears (fun _ => 4),
    assign .vicePresident .termYears (fun _ => 4),
    constitutes .unitedStates .presidentAndVicePresidentElectedForSameTerm]

/-- Article II §1 ¶2. Appointment and qualifications of electors.

Each State shall appoint, in such Manner as the Legislature thereof may direct, a Number of
Electors, equal to the whole Number of Senators and Representatives to which the State may be
entitled in the Congress: but no Senator or Representative, or Person holding an Office of
Trust or Profit under the United States, shall be appointed an Elector.
-/
def art2_1_2 : Provision where
  citation := .article 2 1 2
  rules := [
    duty .state .appointElectorsAsStateLegislatureDirects,
    assign .state .electoralVotes
      (fun c => (c.number .stateSenateSeats) + (c.number .stateHouseSeats)),
    ban .state .appointPersonAsElector
      (fun c => (c.fact .memberOfCongress) || (c.fact .federalOfficeOfProfitOrTrust))]

/-- Article II §1 ¶3. Original electoral procedure.

The Electors shall meet in their respective States, and vote by Ballot for two Persons, of
whom one at least shall not be an Inhabitant of the same State with themselves. And they shall
make a List of all the Persons voted for, and of the Number of Votes for each; which List they
shall sign and certify, and transmit sealed to the Seat of the Government of the United
States, directed to the President of the Senate. The President of the Senate shall, in the
Presence of the Senate and House of Representatives, open all the Certificates, and the Votes
shall then be counted. The Person having the greatest Number of Votes shall be the President,
if such Number be a Majority of the whole Number of Electors appointed; and if there be more
than one who have such Majority, and have an equal Number of Votes, then the House of
Representatives shall immediately chuse by Ballot one of them for President; and if no Person
have a Majority, then from the five highest on the List the said House shall in like Manner
chuse the President. But in chusing the President, the Votes shall be taken by States, the
Representation from each State having one Vote; A quorum for this Purpose shall consist of a
Member or Members from two thirds of the States, and a Majority of all the States shall be
necessary to a Choice. In every Case, after the Choice of the President, the Person having the
greatest Number of Votes of the Electors shall be the Vice President. But if there should
remain two or more who have equal Votes, the Senate shall chuse from them by Ballot the Vice
President.
-/
def art2_1_3 : Provision where
  citation := .article 2 1 3
  rules := [
    duty .electors .meetInRespectiveStates,
    duty .electors .castBallotsForTwoPersons,
    ban .electors .choosePair
      (fun c => (c.fact .bothCandidatesInhabitantOfElectorsState)),
    duty .electors .listAllCandidatesAndVoteCounts,
    duty .electors .signAndCertifyLists,
    duty .electors .transmitSealedListsToSenatePresidentAtSeatOfGovernment,
    duty .senatePresident .openAllCertificatesInPresenceOfBothHouses,
    duty .jointSession .countElectoralVotes,
    constitutes .candidate .chosenPresident
      (fun c => (c.fact .soleHighestPresidentialTotal) && majority (c.number .candidateElectoralVotes) (c.number .electorsAppointed)),
    duty .house .immediatelyChoosePresidentByBallotFromTiedMajorityLeaders
      (fun c => (c.fact .tieForHighestPresidentialVote) && majority (c.number .highestElectoralVotes) (c.number .electorsAppointed)),
    duty .house .immediatelyChoosePresidentByBallotFromTopFive
      (fun c => (c.fact .noPresidentialElectoralMajority)),
    assign .state .votesInHousePresidentialChoice (fun _ => 1)
      (fun c => (c.fact .houseContingentElection)),
    constitutes .house .contingentElectionQuorum
      (fun c => (c.fact .houseContingentElection) && twoThirds (c.number .statesRepresented) (c.number .allStates)),
    ban .house .choosePresidentInContingentElection
      (fun c => (c.fact .houseContingentElection) && (!(twoThirds (c.number .statesRepresented) (c.number .allStates)) ||
        !(majority (c.number .statesForCandidate) (c.number .allStates)))),
    constitutes .candidate .chosenVicePresident
      (fun c => (c.fact .presidentAlreadyChosen) && (c.fact .soleHighestRemainingElectoralTotal)),
    duty .senate .chooseVicePresidentByBallotFromTiedRunnersUp
      (fun c => (c.fact .presidentAlreadyChosen) && (c.fact .tieForHighestRemainingTotal))]

/-- Article II §1 ¶4. National electoral calendar.

The Congress may determine the Time of chusing the Electors, and the Day on which they shall
give their Votes; which Day shall be the same throughout the United States.
-/
def art2_1_4 : Provision where
  citation := .article 2 1 4
  rules := [
    power .congress .setTimeOfChoosingElectors,
    power .congress .setElectorVotingDay,
    duty .electors .voteOnSameDayThroughoutUS]

/-- Article II §1 ¶5. Qualifications for the presidency.

No Person except a natural born Citizen, or a Citizen of the United States, at the time of the
Adoption of this Constitution, shall be eligible to the Office of President; neither shall any
Person be eligible to that Office who shall not have attained to the Age of thirty five Years,
and been fourteen Years a Resident within the United States.
-/
def art2_1_5 : Provision where
  citation := .article 2 1 5
  rules := [
    ban .person .serveAsPresident
      (fun c => !(presidentialQualifications c))]

/-- Article II §1 ¶6. Devolution of powers and double vacancy.

In Case of the Removal of the President from Office, or of his Death, Resignation, or
Inability to discharge the Powers and Duties of the said Office, the Same shall devolve on the
Vice President, and the Congress may by Law provide for the Case of Removal, Death,
Resignation or Inability, both of the President and Vice President, declaring what Officer
shall then act as President, and such Officer shall act accordingly, until the Disability be
removed, or a President shall be elected.
-/
def art2_1_6 : Provision where
  citation := .article 2 1 6
  rules := [
    constitutes .vicePresident .receivesPresidentialPowersAndDuties
      (fun c => (presidentialVacancy c || (c.fact .presidentUnable)) && c.date < 19670210),
    power .congress .designateByLawOfficerToAct
      (fun c => (presidentialVacancy c || (c.fact .presidentUnable)) && (c.fact .vicePresidentRemovedDeadResignedOrUnable)),
    duty .designatedOfficer .actAsPresident
      (fun c => (c.fact .designatedBySuccessionLaw) && (presidentialVacancy c || (c.fact .presidentUnable)) &&
        (c.fact .vicePresidentRemovedDeadResignedOrUnable) && !(c.fact .disabilityRemovedOrPresidentElected))]

/-- Article II §1 ¶7. Presidential compensation.

The President shall, at stated Times, receive for his Services, a Compensation, which shall
neither be encreased nor diminished during the Period for which he shall have been elected,
and he shall not receive within that Period any other Emolument from the United States, or any
of them.
-/
def art2_1_7 : Provision where
  citation := .article 2 1 7
  rules := [
    right .president .compensationAtStatedTimes,
    ban .unitedStates .changePresidentialCompensation
      (fun c => (c.fact .duringElectedTerm)),
    ban .president .receiveOtherEmolumentFromUSOrState
      (fun c => (c.fact .duringElectedTerm))]

/-- Article II §1 ¶8. Presidential oath.

Before he enter on the Execution of his Office, he shall take the following Oath or
Affirmation:—"I do solemnly swear (or affirm) that I will faithfully execute the Office of
President of the United States, and will to the best of my Ability, preserve, protect and
defend the Constitution of the United States."
-/
def art2_1_8 : Provision where
  citation := .article 2 1 8
  rules := [
    duty .president .takePrescribedOathOrAffirmationBeforeExecutionOfOffice,
    ban .president .beginExecutionOfOffice
      (fun c => !((c.fact .presidentialOathOrAffirmationMade) && (c.fact .undertakesFaithfulExecutionOfPresidentialOffice) &&
        (c.fact .undertakesToBestOfAbilityToPreserveProtectDefendConstitution)))]

/-- Article II §2 ¶1. Command, opinions and clemency.

The President shall be Commander in Chief of the Army and Navy of the United States, and of
the Militia of the several States, when called into the actual Service of the United States;
he may require the Opinion, in writing, of the principal Officer in each of the executive
Departments, upon any Subject relating to the Duties of their respective Offices, and he shall
have Power to grant Reprieves and Pardons for Offences against the United States, except in
Cases of Impeachment.
-/
def art2_2_1 : Provision where
  citation := .article 2 2 1
  rules := [
    constitutes .president .commanderInChiefOfArmyAndNavy,
    constitutes .president .commanderInChiefOfStateMilitia
      (fun c => (c.fact .militiaInUSService)),
    power .president .requirePrincipalDepartmentOfficerWrittenOpinion
      (fun c => (c.fact .subjectRelatesToOfficerDuties)),
    power .president .grantReprieveOrPardon
      (fun c => (c.fact .offenceAgainstUnitedStates) && !(c.fact .impeachmentCase))]

/-- Article II §2 ¶2. Treaties and appointments.

He shall have Power, by and with the Advice and Consent of the Senate, to make Treaties,
provided two thirds of the Senators present concur; and he shall nominate, and by and with the
Advice and Consent of the Senate, shall appoint Ambassadors, other public Ministers and
Consuls, Judges of the supreme Court, and all other Officers of the United States, whose
Appointments are not herein otherwise provided for, and which shall be established by Law: but
the Congress may by Law vest the Appointment of such inferior Officers, as they think proper,
in the President alone, in the Courts of Law, or in the Heads of Departments.
-/
def art2_2_2 : Provision where
  citation := .article 2 2 2
  rules := [
    power .president .makeTreaty
      (fun c => (c.fact .senateAdviceAndConsent) && twoThirds (c.number .senateYes) (c.number .senatorsPresent)),
    ban .president .makeTreaty
      (fun c => !(c.fact .senateAdviceAndConsent) || !(twoThirds (c.number .senateYes) (c.number .senatorsPresent))),
    duty .president .nominateOfficer
      (fun c => ordinaryAppointment c),
    duty .president .appointOfficer
      (fun c => ordinaryAppointment c && (c.fact .senateAdviceAndConsent)),
    ban .president .appointOfficer
      (fun c => ordinaryAppointment c && !(c.fact .senateAdviceAndConsent) && !(c.fact .validRecessAppointment)),
    power .congress .vestInferiorAppointmentByLawInPresidentAloneCourtsOrDepartmentHeads
      (fun c => (c.fact .inferiorOfficer))]

/-- Article II §2 ¶3. Recess appointments.

The President shall have Power to fill up all Vacancies that may happen during the Recess of
the Senate, by granting Commissions which shall expire at the End of their next Session.
-/
def art2_2_3 : Provision where
  citation := .article 2 2 3
  rules := [
    power .president .fillVacancyByRecessCommission
      (fun c => (c.fact .vacancyHappensDuringSenateRecess)),
    constitutes .commission .expired
      (fun c => (c.fact .recessCommission) && (c.fact .endOfNextSenateSessionReached))]

/-- Article II §3 ¶1. Presidential duties toward Congress, diplomacy and execution.

He shall from time to time give to the Congress Information of the State of the Union, and
recommend to their Consideration such Measures as he shall judge necessary and expedient; he
may, on extraordinary Occasions, convene both Houses, or either of them, and in Case of
Disagreement between them, with Respect to the Time of Adjournment, he may adjourn them to
such Time as he shall think proper; he shall receive Ambassadors and other public Ministers;
he shall take Care that the Laws be faithfully executed, and shall Commission all the Officers
of the United States.
-/
def art2_3_1 : Provision where
  citation := .article 2 3 1
  rules := [
    duty .president .informCongressOfStateOfUnionFromTimeToTime,
    duty .president .recommendMeasuresToCongress
      (fun c => (c.fact .presidentJudgesNecessaryAndExpedient)),
    power .president .conveneEitherOrBothHouses
      (fun c => (c.fact .extraordinaryOccasion)),
    power .president .adjournHousesToTimeDeemedProper
      (fun c => (c.fact .housesDisagreeOnTimeOfAdjournment)),
    duty .president .receiveAmbassadorsAndOtherPublicMinisters,
    duty .president .takeCareLawsFaithfullyExecuted,
    duty .president .commissionAllUSOfficers]

/-- Article II §4 ¶1. Removal following impeachment and conviction.

The President, Vice President and all civil Officers of the United States, shall be removed
from Office on Impeachment for, and Conviction of, Treason, Bribery, or other high Crimes and
Misdemeanors.
-/
def art2_4_1 : Provision where
  citation := .article 2 4 1
  rules := [
    duty .unitedStates .removeOfficeHolder
      (fun c => (c.fact .presidentVicePresidentOrCivilOfficer) && (c.fact .impeached) &&
        (c.fact .convictedOnImpeachment) && ((c.fact .treason) || (c.fact .bribery) ||
        (c.fact .otherHighCrimeOrMisdemeanor)))]

def articleIIProvisions : List Provision := [
  art2_1_1,
  art2_1_2,
  art2_1_3,
  art2_1_4,
  art2_1_5,
  art2_1_6,
  art2_1_7,
  art2_1_8,
  art2_2_1,
  art2_2_2,
  art2_2_3,
  art2_3_1,
  art2_4_1]

end USConstitution
