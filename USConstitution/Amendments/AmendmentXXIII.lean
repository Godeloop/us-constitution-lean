import USConstitution.Model

namespace USConstitution

/-- Amendment XXIII §1 ¶1. District appointment.

The District constituting the seat of Government of the United States shall appoint in such
manner as the Congress may direct:
-/
def am23_1_1 : Provision where
  citation := .amendment 23 1 1
  rules := [
    duty .federalDistrict .appointElectorsAsCongressDirects]

/-- Amendment XXIII §1 ¶2. Number, status and duties of District electors.

A number of electors of President and Vice President equal to the whole number of Senators and
Representatives in Congress to which the District would be entitled if it were a State, but in
no event more than the least populous State; they shall be in addition to those appointed by
the States, but they shall be considered, for the purposes of the election of President and
Vice President, to be electors appointed by a State; and they shall meet in the District and
perform such duties as provided by the twelfth article of amendment.
-/
def am23_1_2 : Provision where
  citation := .amendment 23 1 2
  rules := [
    assign .federalDistrict .electoralVotes
      (fun c => min ((c.number .districtHypotheticalHouseSeats) + (c.number .districtHypotheticalSenateSeats)) (c.number .leastPopulousStateElectors)),
    constitutes .districtElectors .additionalToStateElectorsAndTreatedAsStateElectorsForPresidentialElection,
    duty .districtElectors .meetInDistrictAndPerformTwelfthAmendmentDuties]

/-- Amendment XXIII §2 ¶1. Enforcement.

The Congress shall have power to enforce this article by appropriate legislation.
-/
def am23_2_1 : Provision where
  citation := .amendment 23 2 1
  rules := [
    power .congress .enforceAmendment23ByAppropriateLegislation]

def amendmentXXIIIProvisions : List Provision := [
  am23_1_1,
  am23_1_2,
  am23_2_1]

end USConstitution
