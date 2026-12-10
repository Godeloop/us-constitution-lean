import USConstitution.Model

namespace USConstitution

/-- Amendment XXIV §1 ¶1. Poll and other taxes in federal elections.

The right of citizens of the United States to vote in any primary or other election for
President or Vice President, for electors for President or Vice President, or for Senator or
Representative in Congress, shall not be denied or abridged by the United States or any State
by reason of failure to pay any poll tax or other tax.
-/
def am24_1_1 : Provision where
  citation := .amendment 24 1 1
  rules := [
    ban .federalOrStateGovernment .denyOrAbridgeVote
      (fun c => isUSCitizen c && (c.fact .primaryOrOtherElectionForPresidentVPElectorsSenatorOrRepresentative) &&
        ((c.fact .failureToPayPollTax) || (c.fact .failureToPayOtherTax)))]

/-- Amendment XXIV §2 ¶1. Enforcement.

The Congress shall have power to enforce this article by appropriate legislation.
-/
def am24_2_1 : Provision where
  citation := .amendment 24 2 1
  rules := [
    power .congress .enforceAmendment24ByAppropriateLegislation]

def amendmentXXIVProvisions : List Provision := [
  am24_1_1,
  am24_2_1]

end USConstitution
