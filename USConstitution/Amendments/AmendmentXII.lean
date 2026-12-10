import USConstitution.Model

namespace USConstitution

/-- Amendment XII ¶1. Separate electoral ballots and contingent elections.

The Electors shall meet in their respective states and vote by ballot for President and
Vice-President, one of whom, at least, shall not be an inhabitant of the same state with
themselves; they shall name in their ballots the person voted for as President, and in
distinct ballots the person voted for as Vice-President, and they shall make distinct lists of
all persons voted for as President, and of all persons voted for as Vice-President, and of the
number of votes for each, which lists they shall sign and certify, and transmit sealed to the
seat of the government of the United States, directed to the President of the Senate; -- the
President of the Senate shall, in the presence of the Senate and House of Representatives,
open all the certificates and the votes shall then be counted; -- The person having the
greatest number of votes for President, shall be the President, if such number be a majority
of the whole number of Electors appointed; and if no person have such majority, then from the
persons having the highest numbers not exceeding three on the list of those voted for as
President, the House of Representatives shall choose immediately, by ballot, the President.
But in choosing the President, the votes shall be taken by states, the representation from
each state having one vote; a quorum for this purpose shall consist of a member or members
from two-thirds of the states, and a majority of all the states shall be necessary to a
choice. [And if the House of Representatives shall not choose a President whenever the right
of choice shall devolve upon them, before the fourth day of March next following, then the
Vice-President shall act as President, as in the case of the death or other constitutional
disability of the President. --]* The person having the greatest number of votes as
Vice-President, shall be the Vice-President, if such number be a majority of the whole number
of Electors appointed, and if no person have a majority, then from the two highest numbers on
the list, the Senate shall choose the Vice-President; a quorum for the purpose shall consist
of two-thirds of the whole number of Senators, and a majority of the whole number shall be
necessary to a choice. But no person constitutionally ineligible to the office of President
shall be eligible to that of Vice-President of the United States.
-/
def am12_0_1 : Provision where
  citation := .amendment 12 0 1
  rules := [
    duty .electors .meetInRespectiveStates,
    duty .electors .castDistinctNamedBallotsForPresidentAndVicePresident,
    ban .electors .choosePair
      (fun c => (c.fact .bothCandidatesInhabitantOfElectorsState)),
    duty .electors .makeSeparateCandidateListsWithVoteCounts,
    duty .electors .signAndCertifyLists,
    duty .electors .transmitSealedListsToSenatePresidentAtSeatOfGovernment,
    duty .senatePresident .openAllCertificatesInPresenceOfBothHouses,
    duty .jointSession .countElectoralVotes,
    constitutes .candidate .chosenPresident
      (fun c => (c.fact .highestPresidentialTotal) && majority (c.number .candidateElectoralVotes) (c.number .electorsAppointed)),
    duty .house .immediatelyChoosePresidentByBallotFromTopThree
      (fun c => (c.fact .noPresidentialElectoralMajority)),
    assign .state .votesInHousePresidentialChoice (fun _ => 1)
      (fun c => (c.fact .houseContingentElection)),
    constitutes .house .contingentElectionQuorum
      (fun c => (c.fact .houseContingentElection) && twoThirds (c.number .statesRepresented) (c.number .allStates)),
    ban .house .choosePresidentInContingentElection
      (fun c => (c.fact .houseContingentElection) && (!(twoThirds (c.number .statesRepresented) (c.number .allStates)) ||
        !(majority (c.number .statesForCandidate) (c.number .allStates)) ||
        (c.number .presidentialRank) > 3)),
    duty .vicePresident .actAsPresident
      (fun c => (c.fact .houseContingentElection) && (c.fact .noHouseChoiceBeforeNextMarchFourth) &&
        c.date < 19330123),
    constitutes .candidate .chosenVicePresident
      (fun c => (c.fact .highestVicePresidentialTotal) && majority (c.number .candidateVPElectoralVotes) (c.number .electorsAppointed)),
    duty .senate .chooseVicePresidentFromTopTwo
      (fun c => (c.fact .noVicePresidentialElectoralMajority)),
    constitutes .senate .contingentElectionQuorum
      (fun c => (c.fact .senateContingentElection) && twoThirds (c.number .senatorsPresent) (c.number .wholeSenate)),
    ban .senate .chooseVicePresidentInContingentElection
      (fun c => (c.fact .senateContingentElection) && (!(twoThirds (c.number .senatorsPresent) (c.number .wholeSenate)) ||
        !(majority (c.number .senateYes) (c.number .wholeSenate)) || (c.number .vicePresidentialRank) > 2)),
    ban .person .serveAsVicePresident
      (fun c => !(c.fact .constitutionallyEligibleForPresidency) || !(presidentialQualifications c))]

def amendmentXIIProvisions : List Provision := [
  am12_0_1]

end USConstitution
