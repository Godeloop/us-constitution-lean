import USConstitution.Model

namespace USConstitution

/-- Amendment XXVI §1 ¶1. Age in voting.

The right of citizens of the United States, who are eighteen years of age or older, to vote
shall not be denied or abridged by the United States or by any State on account of age.
-/
def am26_1_1 : Provision where
  citation := .amendment 26 1 1
  rules := [
    ban .federalOrStateGovernment .denyOrAbridgeVote
      (fun c => isUSCitizen c && (c.number .ageYears) ≥ 18 && (c.fact .onAccountOfAge))]

/-- Amendment XXVI §2 ¶1. Enforcement.

The Congress shall have power to enforce this article by appropriate legislation.
-/
def am26_2_1 : Provision where
  citation := .amendment 26 2 1
  rules := [
    power .congress .enforceAmendment26ByAppropriateLegislation]

def amendmentXXVIProvisions : List Provision := [
  am26_1_1,
  am26_2_1]

end USConstitution
