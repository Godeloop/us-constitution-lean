import USConstitution.Model

namespace USConstitution

/-- Amendment II ¶1. Militia recital and the right to keep and bear arms.

A well regulated Militia, being necessary to the security of a free State, the right of the
people to keep and bear Arms, shall not be infringed.
-/
def am2_0_1 : Provision where
  citation := .amendment 2 0 1
  rules := [
    purpose .people .securityOfFreeStateThroughWellRegulatedMilitia,
    right .people .keepAndBearArms,
    ban .unitedStates .infringeRightToKeepAndBearArms]

def amendmentIIProvisions : List Provision := [
  am2_0_1]

end USConstitution
