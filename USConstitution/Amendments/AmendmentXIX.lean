import USConstitution.Model

namespace USConstitution

/-- Amendment XIX ¶1. Sex in voting.

The right of citizens of the United States to vote shall not be denied or abridged by the
United States or by any State on account of sex.
-/
def am19_0_1 : Provision where
  citation := .amendment 19 0 1
  rules := [
    ban .federalOrStateGovernment .denyOrAbridgeVote
      (fun c => isUSCitizen c && (c.fact .onAccountOfSex))]

/-- Amendment XIX ¶2. Enforcement.

Congress shall have power to enforce this article by appropriate legislation.
-/
def am19_0_2 : Provision where
  citation := .amendment 19 0 2
  rules := [
    power .congress .enforceAmendment19ByAppropriateLegislation]

def amendmentXIXProvisions : List Provision := [
  am19_0_1,
  am19_0_2]

end USConstitution
