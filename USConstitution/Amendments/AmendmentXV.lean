import USConstitution.Model

namespace USConstitution

/-- Amendment XV §1 ¶1. Race, color and former servitude in voting.

The right of citizens of the United States to vote shall not be denied or abridged by the
United States or by any State on account of race, color, or previous condition of servitude--
-/
def am15_1_1 : Provision where
  citation := .amendment 15 1 1
  rules := [
    ban .federalOrStateGovernment .denyOrAbridgeVote
      (fun c => isUSCitizen c && ((c.fact .onAccountOfRace) || (c.fact .onAccountOfColor) ||
        (c.fact .onAccountOfPreviousServitude)))]

/-- Amendment XV §2 ¶1. Enforcement.

The Congress shall have power to enforce this article by appropriate legislation.
-/
def am15_2_1 : Provision where
  citation := .amendment 15 2 1
  rules := [
    power .congress .enforceAmendment15ByAppropriateLegislation]

def amendmentXVProvisions : List Provision := [
  am15_1_1,
  am15_2_1]

end USConstitution
