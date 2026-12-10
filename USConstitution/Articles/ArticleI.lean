import USConstitution.Model

namespace USConstitution

/-- Article I §1 ¶1. Congress and legislative power.

All legislative Powers herein granted shall be vested in a Congress of the United States,
which shall consist of a Senate and House of Representatives.
-/
def art1_1_1 : Provision where
  citation := .article 1 1 1
  rules := [
    exclusive .congress .exerciseLegislativePowersGrantedHerein,
    constitutes .congress .composedOfSenateAndHouse]

/-- Article I §2 ¶1. House elections and voter qualifications.

The House of Representatives shall be composed of Members chosen every second Year by the
People of the several States, and the Electors in each State shall have the Qualifications
requisite for Electors of the most numerous Branch of the State Legislature.
-/
def art1_2_1 : Provision where
  citation := .article 1 2 1
  rules := [
    constitutes .house .composedOfMembersElectedByPeopleOfSeveralStates,
    assign .house .electionIntervalYears (fun _ => 2),
    constitutes .person .qualifiedToVoteForHouse
      (fun c => (c.fact .qualifiedForLargestStateLegislativeChamber)),
    ban .electionOfficials .applyDifferentHouseVoterQualificationFromLargestStateChamber]

/-- Article I §2 ¶2. Qualifications for the House.

No Person shall be a Representative who shall not have attained to the Age of twenty five
Years, and been seven Years a Citizen of the United States, and who shall not, when elected,
be an Inhabitant of that State in which he shall be chosen.
-/
def art1_2_2 : Provision where
  citation := .article 1 2 2
  rules := [
    ban .person .serveAsRepresentative
      (fun c => (c.number .ageYears) < 25 || (c.number .yearsUSCitizen) < 7 || !(c.fact .inhabitantOfElectingStateWhenElected))]

/-- Article I §2 ¶3. Apportionment, enumeration and initial allocation.

Representatives and direct Taxes shall be apportioned among the several States which may be
included within this Union, according to their respective Numbers, which shall be determined
by adding to the whole Number of free Persons, including those bound to Service for a Term of
Years, and excluding Indians not taxed, three fifths of all other Persons. The actual
Enumeration shall be made within three Years after the first Meeting of the Congress of the
United States, and within every subsequent Term of ten Years, in such Manner as they shall by
Law direct. The Number of Representatives shall not exceed one for every thirty Thousand, but
each State shall have at Least one Representative; and until such enumeration shall be made,
the State of New Hampshire shall be entitled to chuse three, Massachusetts eight, Rhode-Island
and Providence Plantations one, Connecticut five, New-York six, New Jersey four, Pennsylvania
eight, Delaware one, Maryland six, Virginia ten, North Carolina five, South Carolina five, and
Georgia three.
-/
def art1_2_3 : Provision where
  citation := .article 1 2 3
  rules := [
    duty .unitedStates .apportionHouseSeatsByRespectiveNumbers,
    duty .unitedStates .apportionDirectTaxesByRespectiveNumbers
      (fun c => !(c.date ≥ 19130203 && (c.fact .taxOnIncome))),
    assign .state .originalPopulationBasisInFifths
      (fun c => 5 * (c.number .freePersonsIncludingTermServantsExcludingUntaxedIndians) + 3 * (c.number .otherPersons))
      (fun c => c.date < 18680709),
    duty .unitedStates .conductActualEnumeration,
    duty .congress .directMannerOfEnumerationByLaw,
    assign .congress .firstEnumerationDeadlineYearsAfterFirstMeeting (fun _ => 3),
    assign .congress .subsequentEnumerationMaximumIntervalYears (fun _ => 10),
    right .state .atLeastOneRepresentative,
    ban .unitedStates .exceedOneRepresentativePerThirtyThousand
      (fun c => (c.number .totalHouseSeats) * 30000 > (c.number .nationalApportionmentPopulation)),
    assign .state .initialHouseSeats
      (fun c => initialSeats c.originalState)
      (fun c => c.originalState.isSome && !(c.fact .firstEnumerationCompleted))]

/-- Article I §2 ¶4. Vacancies in the House.

When vacancies happen in the Representation from any State, the Executive Authority thereof
shall issue Writs of Election to fill such Vacancies.
-/
def art1_2_4 : Provision where
  citation := .article 1 2 4
  rules := [
    duty .stateExecutive .issueWritForHouseElection
      (fun c => (c.fact .houseVacancy))]

/-- Article I §2 ¶5. House officers and impeachment.

The House of Representatives shall chuse their Speaker and other Officers; and shall have the
sole Power of Impeachment.
-/
def art1_2_5 : Provision where
  citation := .article 1 2 5
  rules := [
    duty .house .chooseSpeaker,
    duty .house .chooseOtherHouseOfficers,
    exclusive .house .impeach]

/-- Article I §3 ¶1. Senate membership and original selection method.

The Senate of the United States shall be composed of two Senators from each State, chosen by
the Legislature thereof, for six Years; and each Senator shall have one Vote.
-/
def art1_3_1 : Provision where
  citation := .article 1 3 1
  rules := [
    assign .state .senateSeats (fun _ => 2),
    assign .senator .termYears (fun _ => 6),
    assign .senator .votesPerMember (fun _ => 1),
    constitutes .senate .senatorsChosenByStateLegislatures
      (fun c => c.date < 19130408)]

/-- Article I §3 ¶2. Staggered classes and the original vacancy procedure.

Immediately after they shall be assembled in Consequence of the first Election, they shall be
divided as equally as may be into three Classes. The Seats of the Senators of the first Class
shall be vacated at the Expiration of the second Year, of the second Class at the Expiration
of the fourth Year, and of the third Class at the Expiration of the sixth Year, so that one
third may be chosen every second Year; and if Vacancies happen by Resignation, or otherwise,
during the Recess of the Legislature of any State, the Executive thereof may make temporary
Appointments until the next Meeting of the Legislature, which shall then fill such Vacancies.
-/
def art1_3_2 : Provision where
  citation := .article 1 3 2
  rules := [
    duty .senate .divideFirstSenateIntoThreeClassesAsEquallyAsPossible
      (fun c => (c.fact .firstSenateAssembly)),
    assign .senate .initialClassTermYears
      (fun c => 2 * (c.number .senateClass))
      (fun c => (c.fact .firstSenateAssembly) && (1 ≤ (c.number .senateClass) && (c.number .senateClass) ≤ 3)),
    duty .senate .staggerOneClassEverySecondYear,
    power .stateExecutive .appointUntilNextLegislatureMeeting
      (fun c => (c.fact .senateVacancy) && (c.fact .stateLegislatureInRecess) && c.date < 19130408),
    duty .stateLegislature .fillSenateVacancyAtNextMeeting
      (fun c => (c.fact .recessVacancyAtNextStateLegislatureMeeting) && c.date < 19130408)]

/-- Article I §3 ¶3. Qualifications for the Senate.

No Person shall be a Senator who shall not have attained to the Age of thirty Years, and been
nine Years a Citizen of the United States, and who shall not, when elected, be an Inhabitant
of that State for which he shall be chosen.
-/
def art1_3_3 : Provision where
  citation := .article 1 3 3
  rules := [
    ban .person .serveAsSenator
      (fun c => (c.number .ageYears) < 30 || (c.number .yearsUSCitizen) < 9 || !(c.fact .inhabitantOfElectingStateWhenElected))]

/-- Article I §3 ¶4. Vice President in the Senate.

The Vice President of the United States shall be President of the Senate, but shall have no
Vote, unless they be equally divided.
-/
def art1_3_4 : Provision where
  citation := .article 1 3 4
  rules := [
    constitutes .vicePresident .presidentOfSenate,
    ban .vicePresident .voteInSenate
      (fun c => !(c.fact .senateEquallyDivided)),
    power .vicePresident .voteInSenate
      (fun c => (c.fact .senateEquallyDivided))]

/-- Article I §3 ¶5. Senate officers.

The Senate shall chuse their other Officers, and also a President pro tempore, in the Absence
of the Vice President, or when he shall exercise the Office of President of the United States.
-/
def art1_3_5 : Provision where
  citation := .article 1 3 5
  rules := [
    duty .senate .chooseOtherSenateOfficers,
    duty .senate .choosePresidentProTempore
      (fun c => (c.fact .vicePresidentAbsent) || (c.fact .vicePresidentExercisesPresidency))]

/-- Article I §3 ¶6. Trial of impeachments.

The Senate shall have the sole Power to try all Impeachments. When sitting for that Purpose,
they shall be on Oath or Affirmation. When the President of the United States is tried, the
Chief Justice shall preside: And no Person shall be convicted without the Concurrence of two
thirds of the Members present.
-/
def art1_3_6 : Provision where
  citation := .article 1 3 6
  rules := [
    exclusive .senate .tryImpeachments,
    duty .senators .sitUnderOathOrAffirmation
      (fun c => (c.fact .impeachmentTrial)),
    duty .chiefJustice .preside
      (fun c => (c.fact .impeachmentTrial) && (c.fact .presidentIsTried)),
    ban .senate .convictOnImpeachment
      (fun c => (c.fact .impeachmentTrial) && !(twoThirds (c.number .guiltyVotes) (c.number .senatorsPresent)))]

/-- Article I §3 ¶7. Limits of impeachment judgments.

Judgment in Cases of Impeachment shall not extend further than to removal from Office, and
disqualification to hold and enjoy any Office of honor, Trust or Profit under the United
States: but the Party convicted shall nevertheless be liable and subject to Indictment, Trial,
Judgment and Punishment, according to Law.
-/
def art1_3_7 : Provision where
  citation := .article 1 3 7
  rules := [
    ban .senate .imposeImpeachmentSanctionBeyondRemovalAndFederalDisqualification,
    constitutes .convictedParty .subjectToOrdinaryIndictmentTrialJudgmentAndPunishment
      (fun c => (c.fact .convictedOnImpeachment))]

/-- Article I §4 ¶1. Regulations for congressional elections.

The Times, Places and Manner of holding Elections for Senators and Representatives, shall be
prescribed in each State by the Legislature thereof; but the Congress may at any time by Law
make or alter such Regulations, except as to the Places of chusing Senators.
-/
def art1_4_1 : Provision where
  citation := .article 1 4 1
  rules := [
    duty .stateLegislature .prescribeCongressionalElectionTimesPlacesAndManner,
    power .congress .makeOrAlterCongressionalElectionRegulationsByLaw
      (fun c => !(c.fact .concernsPlaceOfChoosingSenators))]

/-- Article I §4 ¶2. Annual meeting of Congress.

The Congress shall assemble at least once in every Year, and such Meeting shall be on the
first Monday in December, unless they shall by Law appoint a different Day.
-/
def art1_4_2 : Provision where
  citation := .article 1 4 2
  rules := [
    duty .congress .assembleAtLeastAnnually,
    duty .congress .meetOnFirstMondayOfDecember
      (fun c => !(c.fact .differentDaySetByLaw) && c.date < 19331015)]

/-- Article I §5 ¶1. Membership, quorum and attendance.

Each House shall be the Judge of the Elections, Returns and Qualifications of its own Members,
and a Majority of each shall constitute a Quorum to do Business; but a smaller Number may
adjourn from day to day, and may be authorized to compel the Attendance of absent Members, in
such Manner, and under such Penalties as each House may provide.
-/
def art1_5_1 : Provision where
  citation := .article 1 5 1
  rules := [
    power .eachHouse .judgeOwnElectionsReturnsAndQualifications,
    constitutes .eachHouse .quorumForBusiness
      (fun c => majority (c.number .membersPresent) (c.number .wholeMembership)),
    power .membersPresent .adjournFromDayToDay
      (fun c => (c.number .membersPresent) > 0 && !(majority (c.number .membersPresent) (c.number .wholeMembership))),
    power .membersPresent .compelAttendanceUnderHouseRulesAndPenalties
      (fun c => (c.fact .houseAuthorizesCompulsion) && (c.number .membersPresent) > 0 &&
        !(majority (c.number .membersPresent) (c.number .wholeMembership)))]

/-- Article I §5 ¶2. House rules, discipline and expulsion.

Each House may determine the Rules of its Proceedings, punish its Members for disorderly
Behaviour, and, with the Concurrence of two thirds, expel a Member.
-/
def art1_5_2 : Provision where
  citation := .article 1 5 2
  rules := [
    power .eachHouse .determineRulesOfProceedings,
    power .eachHouse .punishMember
      (fun c => (c.fact .disorderlyBehaviour)),
    power .eachHouse .expelMember
      (fun c => twoThirds (c.number .votesInFavor) (c.number .membersVoting)),
    ban .eachHouse .expelMember
      (fun c => !(twoThirds (c.number .votesInFavor) (c.number .membersVoting)))]

/-- Article I §5 ¶3. Journals and recorded votes.

Each House shall keep a Journal of its Proceedings, and from time to time publish the same,
excepting such Parts as may in their Judgment require Secrecy; and the Yeas and Nays of the
Members of either House on any question shall, at the Desire of one fifth of those Present, be
entered on the Journal.
-/
def art1_5_3 : Provision where
  citation := .article 1 5 3
  rules := [
    duty .eachHouse .keepJournal,
    duty .eachHouse .publishJournalFromTimeToTime
      (fun c => !(c.fact .houseJudgesPartRequiresSecrecy)),
    duty .eachHouse .enterYeasAndNaysInJournal
      (fun c => fraction (c.number .membersRequesting) (c.number .membersPresent) 1 5)]

/-- Article I §5 ¶4. Adjournments.

Neither House, during the Session of Congress, shall, without the Consent of the other,
adjourn for more than three days, nor to any other Place than that in which the two Houses
shall be sitting.
-/
def art1_5_4 : Provision where
  citation := .article 1 5 4
  rules := [
    ban .eachHouse .adjournAsProposed
      (fun c => (c.fact .congressInSession) && !(c.fact .otherHouseConsents) && ((c.number .daysOfAdjournment) > 3 ||
        (c.fact .moveFromPlaceWhereBothHousesSit)))]

/-- Article I §6 ¶1. Compensation, arrest privilege and legislative debate.

The Senators and Representatives shall receive a Compensation for their Services, to be
ascertained by Law, and paid out of the Treasury of the United States. They shall in all
Cases, except Treason, Felony and Breach of the Peace, be privileged from Arrest during their
Attendance at the Session of their respective Houses, and in going to and returning from the
same; and for any Speech or Debate in either House, they shall not be questioned in any other
Place.
-/
def art1_6_1 : Provision where
  citation := .article 1 6 1
  rules := [
    right .legislator .compensationFixedByLawPaidFromTreasury,
    right .legislator .privilegeFromArrest
      (fun c => ((c.fact .attendingHouseSession) || (c.fact .travelToOrFromHouseSession)) &&
        !((c.fact .treason) || (c.fact .felony) || (c.fact .breachOfPeace))),
    ban .otherForum .questionLegislatorForSpeechOrDebate
      (fun c => (c.fact .speechOrDebateInEitherHouse))]

/-- Article I §6 ¶2. Ineligibility and incompatibility of offices.

No Senator or Representative shall, during the Time for which he was elected, be appointed to
any civil Office under the Authority of the United States, which shall have been created, or
the Emoluments whereof shall have been encreased during such time; and no Person holding any
Office under the United States, shall be a Member of either House during his Continuance in
Office.
-/
def art1_6_2 : Provision where
  citation := .article 1 6 2
  rules := [
    ban .legislator .acceptAppointmentToFederalCivilOffice
      (fun c => (c.fact .duringElectedTerm) && ((c.fact .officeCreatedDuringTerm) ||
        (c.fact .emolumentsIncreasedDuringTerm))),
    ban .federalOfficeHolder .serveInEitherHouse
      (fun c => (c.fact .continuesInFederalOffice))]

/-- Article I §7 ¶1. Origination of revenue bills.

All Bills for raising Revenue shall originate in the House of Representatives; but the Senate
may propose or concur with Amendments as on other Bills.
-/
def art1_7_1 : Provision where
  citation := .article 1 7 1
  rules := [
    duty .house .originateBill
      (fun c => (c.fact .revenueBill)),
    power .senate .proposeOrConcurInAmendments
      (fun c => (c.fact .revenueBill))]

/-- Article I §7 ¶2. Presentment, veto and enactment.

Every Bill which shall have passed the House of Representatives and the Senate, shall, before
it become a Law, be presented to the President of the United States; If he approve he shall
sign it, but if not he shall return it, with his Objections to that House in which it shall
have originated, who shall enter the Objections at large on their Journal, and proceed to
reconsider it. If after such Reconsideration two thirds of that House shall agree to pass the
Bill, it shall be sent, together with the Objections, to the other House, by which it shall
likewise be reconsidered, and if approved by two thirds of that House, it shall become a Law.
But in all such Cases the Votes of both Houses shall be determined by yeas and Nays, and the
Names of the Persons voting for and against the Bill shall be entered on the Journal of each
House respectively. If any Bill shall not be returned by the President within ten Days
(Sundays excepted) after it shall have been presented to him, the Same shall be a Law, in like
Manner as if he had signed it, unless the Congress by their Adjournment prevent its Return, in
which Case it shall not be a Law.
-/
def art1_7_2 : Provision where
  citation := .article 1 7 2
  rules := [
    duty .congress .presentBillToPresidentBeforeEnactment
      (fun c => (c.fact .passedBothHouses)),
    duty .president .signBill
      (fun c => (c.fact .presentedAfterBicameralPassage) && (c.fact .presidentApproves)),
    constitutes .bill .becomesLaw
      (fun c => (c.fact .presentedAfterBicameralPassage) && (c.fact .signedByPresident)),
    duty .president .returnBillWithObjectionsToOriginatingHouse
      (fun c => (c.fact .presentedAfterBicameralPassage) && (c.fact .presidentDisapproves)),
    duty .originatingHouse .enterObjectionsInFullAndReconsider
      (fun c => (c.fact .returnedWithObjections)),
    duty .originatingHouse .transmitBillAndObjectionsToOtherHouse
      (fun c => (c.fact .returnedWithObjections) && twoThirds (c.number .originYes) (c.number .originVoting)),
    duty .otherHouse .reconsiderReturnedBill
      (fun c => (c.fact .overrideTransmittedWithObjections)),
    constitutes .bill .becomesLaw
      (fun c => (c.fact .returnedWithObjections) && twoThirds (c.number .originYes) (c.number .originVoting) &&
        (c.fact .reconsideredInOtherHouse) && twoThirds (c.number .otherYes) (c.number .otherVoting)),
    duty .eachHouse .recordNamedYeasAndNaysInJournal
      (fun c => (c.fact .vetoReconsideration)),
    constitutes .bill .becomesLaw
      (fun c => (c.fact .presentedAfterBicameralPassage) && (c.fact .notSignedOrReturnedWithinTenDays) &&
        (c.number .elapsedDaysExcludingSundays) ≥ 10 && !(c.fact .adjournmentPreventsReturn)),
    constitutes .bill .failsToBecomeLaw
      (fun c => (c.fact .presentedAfterBicameralPassage) && (c.fact .notSignedOrReturnedWithinTenDays) &&
        (c.number .elapsedDaysExcludingSundays) ≥ 10 && (c.fact .adjournmentPreventsReturn))]

/-- Article I §7 ¶3. Orders, resolutions and votes.

Every Order, Resolution, or Vote to which the Concurrence of the Senate and House of
Representatives may be necessary (except on a question of Adjournment) shall be presented to
the President of the United States; and before the Same shall take Effect, shall be approved
by him, or being disapproved by him, shall be repassed by two thirds of the Senate and House
of Representatives, according to the Rules and Limitations prescribed in the Case of a Bill.
-/
def art1_7_3 : Provision where
  citation := .article 1 7 3
  rules := [
    duty .congress .presentMeasureToPresident
      (fun c => (c.fact .bicameralOrderResolutionOrVote) && !(c.fact .adjournmentQuestion)),
    ban .congress .giveEffectToMeasure
      (fun c => (c.fact .bicameralOrderResolutionOrVote) && !(c.fact .adjournmentQuestion) &&
        !((c.fact .presidentialApprovalUnderPresentmentRules) || ((c.fact .disapprovedMeasure) &&
        (c.fact .sameBillRulesObserved) && bothTwoThirds c)))]

/-- Article I §8 ¶1. Taxing and spending.

The Congress shall have Power To lay and collect Taxes, Duties, Imposts and Excises, to pay
the Debts and provide for the common Defence and general Welfare of the United States; but all
Duties, Imposts and Excises shall be uniform throughout the United States;
-/
def art1_8_1 : Provision where
  citation := .article 1 8 1
  rules := [
    power .congress .layAndCollectTaxesDutiesImpostsExcises
      (fun c => (c.fact .payDebts) || (c.fact .provideCommonDefence) || (c.fact .provideGeneralWelfare)),
    duty .congress .useUniformDutiesImpostsAndExcisesThroughoutUS]

/-- Article I §8 ¶2. Borrowing.

To borrow Money on the credit of the United States;
-/
def art1_8_2 : Provision where
  citation := .article 1 8 2
  rules := [
    power .congress .borrowOnCreditOfUnitedStates]

/-- Article I §8 ¶3. Commerce.

To regulate Commerce with foreign Nations, and among the several States, and with the Indian
Tribes;
-/
def art1_8_3 : Provision where
  citation := .article 1 8 3
  rules := [
    power .congress .regulateCommerce
      (fun c => (c.fact .withForeignNations) || (c.fact .amongStates) || (c.fact .withIndianTribes))]

/-- Article I §8 ¶4. Naturalization and bankruptcy.

To establish an uniform Rule of Naturalization, and uniform Laws on the subject of
Bankruptcies throughout the United States;
-/
def art1_8_4 : Provision where
  citation := .article 1 8 4
  rules := [
    power .congress .establishUniformNaturalizationRule,
    power .congress .establishUniformBankruptcyLaws]

/-- Article I §8 ¶5. Money and measures.

To coin Money, regulate the Value thereof, and of foreign Coin, and fix the Standard of
Weights and Measures;
-/
def art1_8_5 : Provision where
  citation := .article 1 8 5
  rules := [
    power .congress .coinMoney,
    power .congress .regulateValueOfUSAndForeignCoin,
    power .congress .fixWeightsAndMeasuresStandards]

/-- Article I §8 ¶6. Counterfeiting.

To provide for the Punishment of counterfeiting the Securities and current Coin of the United
States;
-/
def art1_8_6 : Provision where
  citation := .article 1 8 6
  rules := [
    power .congress .providePunishmentForCounterfeitingUSSecuritiesOrCurrentCoin]

/-- Article I §8 ¶7. Postal service.

To establish Post Offices and post Roads;
-/
def art1_8_7 : Provision where
  citation := .article 1 8 7
  rules := [
    power .congress .establishPostOffices,
    power .congress .establishPostRoads]

/-- Article I §8 ¶8. Writings and discoveries.

To promote the Progress of Science and useful Arts, by securing for limited Times to Authors
and Inventors the exclusive Right to their respective Writings and Discoveries;
-/
def art1_8_8 : Provision where
  citation := .article 1 8 8
  rules := [
    purpose .congress .promoteScienceAndUsefulArts,
    power .congress .secureExclusiveRightForLimitedTime
      (fun c => (c.fact .authorOfRespectiveWriting) || (c.fact .inventorOfRespectiveDiscovery))]

/-- Article I §8 ¶9. Inferior tribunals.

To constitute Tribunals inferior to the supreme Court;
-/
def art1_8_9 : Provision where
  citation := .article 1 8 9
  rules := [
    power .congress .constituteTribunalsInferiorToSupremeCourt]

/-- Article I §8 ¶10. Offences at sea and against the law of nations.

To define and punish Piracies and Felonies committed on the high Seas, and Offences against
the Law of Nations;
-/
def art1_8_10 : Provision where
  citation := .article 1 8 10
  rules := [
    power .congress .defineAndPunishOffence
      (fun c => (c.fact .piracyOnHighSeas) || (c.fact .felonyOnHighSeas) || (c.fact .offenceAgainstLawOfNations))]

/-- Article I §8 ¶11. War and captures.

To declare War, grant Letters of Marque and Reprisal, and make Rules concerning Captures on
Land and Water;
-/
def art1_8_11 : Provision where
  citation := .article 1 8 11
  rules := [
    power .congress .declareWar,
    power .congress .grantLettersOfMarqueAndReprisal,
    power .congress .makeRulesForCapturesOnLandAndWater]

/-- Article I §8 ¶12. Armies and appropriations.

To raise and support Armies, but no Appropriation of Money to that Use shall be for a longer
Term than two Years;
-/
def art1_8_12 : Provision where
  citation := .article 1 8 12
  rules := [
    power .congress .raiseAndSupportArmies,
    ban .congress .makeArmyAppropriation
      (fun c => (c.fact .appropriationExtendsBeyondTwoCalendarYears))]

/-- Article I §8 ¶13. Navy.

To provide and maintain a Navy;
-/
def art1_8_13 : Provision where
  citation := .article 1 8 13
  rules := [
    power .congress .provideAndMaintainNavy]

/-- Article I §8 ¶14. Armed forces regulations.

To make Rules for the Government and Regulation of the land and naval Forces;
-/
def art1_8_14 : Provision where
  citation := .article 1 8 14
  rules := [
    power .congress .regulateLandAndNavalForces]

/-- Article I §8 ¶15. Calling forth the militia.

To provide for calling forth the Militia to execute the Laws of the Union, suppress
Insurrections and repel Invasions;
-/
def art1_8_15 : Provision where
  citation := .article 1 8 15
  rules := [
    power .congress .provideForCallingMilitia
      (fun c => (c.fact .executeUnionLaws) || (c.fact .suppressInsurrection) || (c.fact .repelInvasion))]

/-- Article I §8 ¶16. Militia administration.

To provide for organizing, arming, and disciplining, the Militia, and for governing such Part
of them as may be employed in the Service of the United States, reserving to the States
respectively, the Appointment of the Officers, and the Authority of training the Militia
according to the discipline prescribed by Congress;
-/
def art1_8_16 : Provision where
  citation := .article 1 8 16
  rules := [
    power .congress .organizeArmAndDisciplineMilitia,
    power .congress .governMilitia
      (fun c => (c.fact .militiaInUSService)),
    reserved .state .appointMilitiaOfficers,
    reserved .state .trainMilitiaUnderDisciplinePrescribedByCongress]

/-- Article I §8 ¶17. Federal district and federal sites.

To exercise exclusive Legislation in all Cases whatsoever, over such District (not exceeding
ten Miles square) as may, by Cession of particular States, and the Acceptance of Congress,
become the Seat of the Government of the United States, and to exercise like Authority over
all Places purchased by the Consent of the Legislature of the State in which the Same shall
be, for the Erection of Forts, Magazines, Arsenals, dock-Yards, and other needful
Buildings;—And
-/
def art1_8_17 : Provision where
  citation := .article 1 8 17
  rules := [
    exclusive .congress .legislateInAllCasesOverSite
      (fun c => (c.fact .stateCession) && (c.fact .congressAcceptsSeatOfGovernment) &&
        (c.fact .withinTenMilesSquare)),
    exclusive .congress .legislateInAllCasesOverSite
      (fun c => (c.fact .sitePurchasedWithStateLegislatureConsent) && (c.fact .fortMagazineArsenalDockyardOrOtherNeedfulBuilding))]

/-- Article I §8 ¶18. Necessary and proper laws.

To make all Laws which shall be necessary and proper for carrying into Execution the foregoing
Powers, and all other Powers vested by this Constitution in the Government of the United
States, or in any Department or Officer thereof.
-/
def art1_8_18 : Provision where
  citation := .article 1 8 18
  rules := [
    power .congress .enactImplementingLaw
      (fun c => (c.fact .necessaryAndProper) && ((c.fact .implementsEnumeratedPower) ||
        (c.fact .implementsConstitutionalPowerOfUSGovernmentDepartmentOrOfficer)))]

/-- Article I §9 ¶1. Time-limited migration and importation restriction.

The Migration or Importation of such Persons as any of the States now existing shall think
proper to admit, shall not be prohibited by the Congress prior to the Year one thousand eight
hundred and eight, but a Tax or duty may be imposed on such Importation, not exceeding ten
dollars for each Person.
-/
def art1_9_1 : Provision where
  citation := .article 1 9 1
  rules := [
    ban .congress .prohibitMigrationOrImportation
      (fun c => c.date < 18080101 && (c.fact .admittedByStateExistingAtAdoption)),
    power .congress .taxSuchImportation
      (fun c => c.date < 18080101 && (c.fact .admittedByStateExistingAtAdoption) &&
        (c.number .dutyCentsPerPerson) ≤ 1000),
    ban .congress .taxSuchImportation
      (fun c => c.date < 18080101 && (c.fact .admittedByStateExistingAtAdoption) &&
        (c.number .dutyCentsPerPerson) > 1000)]

/-- Article I §9 ¶2. Habeas corpus.

The Privilege of the Writ of Habeas Corpus shall not be suspended, unless when in Cases of
Rebellion or Invasion the public Safety may require it.
-/
def art1_9_2 : Provision where
  citation := .article 1 9 2
  rules := [
    ban .unitedStates .suspendHabeasCorpusPrivilege
      (fun c => !(((c.fact .rebellion) || (c.fact .invasion)) && (c.fact .publicSafetyRequiresSuspension)))]

/-- Article I §9 ¶3. Attainder and retroactive penal laws.

No Bill of Attainder or ex post facto Law shall be passed.
-/
def art1_9_3 : Provision where
  citation := .article 1 9 3
  rules := [
    ban .congress .passBillOfAttainder,
    ban .congress .passExPostFactoLaw]

/-- Article I §9 ¶4. Direct taxes.

No Capitation, or other direct, Tax shall be laid, unless in Proportion to the Census or
enumeration herein before directed to be taken.
-/
def art1_9_4 : Provision where
  citation := .article 1 9 4
  rules := [
    ban .congress .levyDirectTax
      (fun c => ((c.fact .capitation) || (c.fact .otherDirectTax)) && !(c.fact .apportionedAccordingToEnumeration) &&
        !(c.date ≥ 19130203 && (c.fact .taxOnIncome)))]

/-- Article I §9 ¶5. State exports.

No Tax or Duty shall be laid on Articles exported from any State.
-/
def art1_9_5 : Provision where
  citation := .article 1 9 5
  rules := [
    ban .congress .taxArticlesExportedFromState]

/-- Article I §9 ¶6. Ports and interstate shipping.

No Preference shall be given by any Regulation of Commerce or Revenue to the Ports of one
State over those of another: nor shall Vessels bound to, or from, one State, be obliged to
enter, clear, or pay Duties in another.
-/
def art1_9_6 : Provision where
  citation := .article 1 9 6
  rules := [
    ban .unitedStates .preferPortsOfOneStateByCommerceOrRevenueRegulation,
    ban .unitedStates .requireVesselBoundToOrFromOneStateToEnterClearOrPayDutiesInAnother]

/-- Article I §9 ¶7. Treasury and public accounts.

No Money shall be drawn from the Treasury, but in Consequence of Appropriations made by Law;
and a regular Statement and Account of the Receipts and Expenditures of all public Money shall
be published from time to time.
-/
def art1_9_7 : Provision where
  citation := .article 1 9 7
  rules := [
    ban .unitedStates .drawTreasuryMoney
      (fun c => !(c.fact .appropriationMadeByLaw)),
    duty .unitedStates .publishRegularAccountsOfAllPublicReceiptsAndExpenditures]

/-- Article I §9 ¶8. Nobility and foreign emoluments.

No Title of Nobility shall be granted by the United States: And no Person holding any Office
of Profit or Trust under them, shall, without the Consent of the Congress, accept of any
present, Emolument, Office, or Title, of any kind whatever, from any King, Prince, or foreign
State.
-/
def art1_9_8 : Provision where
  citation := .article 1 9 8
  rules := [
    ban .unitedStates .grantTitleOfNobility,
    ban .federalOfficeHolder .acceptForeignPresentEmolumentOfficeOrTitle
      (fun c => (c.fact .federalOfficeOfProfitOrTrust) && (c.fact .fromForeignKingPrinceOrState) &&
        !(c.fact .congressConsents))]

/-- Article I §10 ¶1. Unconditional limits on states.

No State shall enter into any Treaty, Alliance, or Confederation; grant Letters of Marque and
Reprisal; coin Money; emit Bills of Credit; make any Thing but gold and silver Coin a Tender
in Payment of Debts; pass any Bill of Attainder, ex post facto Law, or Law impairing the
Obligation of Contracts, or grant any Title of Nobility.
-/
def art1_10_1 : Provision where
  citation := .article 1 10 1
  rules := [
    ban .state .enterTreatyAllianceOrConfederation,
    ban .state .grantLettersOfMarqueAndReprisal,
    ban .state .coinMoney,
    ban .state .emitBillsOfCredit,
    ban .state .passBillOfAttainder,
    ban .state .passExPostFactoLaw,
    ban .state .impairObligationOfContracts,
    ban .state .grantTitleOfNobility,
    ban .state .makeTenderForDebts
      (fun c => !(c.fact .goldOrSilverCoin))]

/-- Article I §10 ¶2. Import and export duties.

No State shall, without the Consent of the Congress, lay any Imposts or Duties on Imports or
Exports, except what may be absolutely necessary for executing it's inspection Laws: and the
net Produce of all Duties and Imposts, laid by any State on Imports or Exports, shall be for
the Use of the Treasury of the United States; and all such Laws shall be subject to the
Revision and Controul of the Congress.
-/
def art1_10_2 : Provision where
  citation := .article 1 10 2
  rules := [
    ban .state .layImportOrExportDuty
      (fun c => !(c.fact .congressConsents) && !(c.fact .absolutelyNecessaryForInspectionLaws)),
    duty .state .devoteNetImportExportDutyProceedsToUSTreasury,
    power .congress .reviseAndControlStateImportExportDutyLaws]

/-- Article I §10 ¶3. Interstate and foreign relations.

No State shall, without the Consent of Congress, lay any Duty of Tonnage, keep Troops, or
Ships of War in time of Peace, enter into any Agreement or Compact with another State, or with
a foreign Power, or engage in War, unless actually invaded, or in such imminent Danger as will
not admit of delay.
-/
def art1_10_3 : Provision where
  citation := .article 1 10 3
  rules := [
    ban .state .layTonnageDuty
      (fun c => !(c.fact .congressConsents)),
    ban .state .enterCompactWithStateOrForeignPower
      (fun c => !(c.fact .congressConsents)),
    ban .state .keepTroopsOrWarships
      (fun c => (c.fact .peacetime) && !(c.fact .congressConsents)),
    ban .state .engageInWar
      (fun c => !(c.fact .congressConsents) && !(c.fact .actuallyInvaded) && !(c.fact .imminentDangerAdmitsNoDelay))]

def articleIProvisions : List Provision := [
  art1_1_1,
  art1_2_1,
  art1_2_2,
  art1_2_3,
  art1_2_4,
  art1_2_5,
  art1_3_1,
  art1_3_2,
  art1_3_3,
  art1_3_4,
  art1_3_5,
  art1_3_6,
  art1_3_7,
  art1_4_1,
  art1_4_2,
  art1_5_1,
  art1_5_2,
  art1_5_3,
  art1_5_4,
  art1_6_1,
  art1_6_2,
  art1_7_1,
  art1_7_2,
  art1_7_3,
  art1_8_1,
  art1_8_2,
  art1_8_3,
  art1_8_4,
  art1_8_5,
  art1_8_6,
  art1_8_7,
  art1_8_8,
  art1_8_9,
  art1_8_10,
  art1_8_11,
  art1_8_12,
  art1_8_13,
  art1_8_14,
  art1_8_15,
  art1_8_16,
  art1_8_17,
  art1_8_18,
  art1_9_1,
  art1_9_2,
  art1_9_3,
  art1_9_4,
  art1_9_5,
  art1_9_6,
  art1_9_7,
  art1_9_8,
  art1_10_1,
  art1_10_2,
  art1_10_3]

end USConstitution
