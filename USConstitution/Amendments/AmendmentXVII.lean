import USConstitution.Model

namespace USConstitution

/-- Amendment XVII ¶1. Direct election of senators.

The Senate of the United States shall be composed of two Senators from each State, elected by
the people thereof, for six years; and each Senator shall have one vote. The electors in each
State shall have the qualifications requisite for electors of the most numerous branch of the
State legislatures.
-/
def am17_0_1 : Provision where
  citation := .amendment 17 0 1
  rules := [
    assign .state .senateSeats (fun _ => 2),
    assign .senator .termYears (fun _ => 6),
    assign .senator .votesPerMember (fun _ => 1),
    constitutes .senate .senatorsElectedByPeopleOfEachState,
    constitutes .person .qualifiedToVoteForSenate
      (fun c => (c.fact .qualifiedForLargestStateLegislativeChamber)),
    ban .electionOfficials .applyDifferentSenateVoterQualificationFromLargestStateChamber]

/-- Amendment XVII ¶2. Senate vacancy elections and temporary appointments.

When vacancies happen in the representation of any State in the Senate, the executive
authority of such State shall issue writs of election to fill such vacancies: Provided, That
the legislature of any State may empower the executive thereof to make temporary appointments
until the people fill the vacancies by election as the legislature may direct.
-/
def am17_0_2 : Provision where
  citation := .amendment 17 0 2
  rules := [
    duty .stateExecutive .issueWritForSenateElection
      (fun c => (c.fact .senateVacancy)),
    power .stateLegislature .authorizeTemporarySenateAppointmentUntilPopularElection,
    power .stateExecutive .appointUntilPopularElectionAsLegislatureDirects
      (fun c => (c.fact .senateVacancy) && (c.fact .stateLegislatureAuthorizesTemporaryAppointment))]

/-- Amendment XVII ¶3. Existing terms and elections.

This amendment shall not be so construed as to affect the election or term of any Senator
chosen before it becomes valid as part of the Constitution.
-/
def am17_0_3 : Provision where
  citation := .amendment 17 0 3
  rules := [
    ban .interpreter .affectExistingSenatorElectionOrTermByAmendment17
      (fun c => (c.fact .senatorChosenBeforeAmendment17))]

def amendmentXVIIProvisions : List Provision := [
  am17_0_1,
  am17_0_2,
  am17_0_3]

end USConstitution
