import USConstitution.Model

namespace USConstitution

/-- Amendment VIII ¶1. Bail, fines and punishment.

Excessive bail shall not be required, nor excessive fines imposed, nor cruel and unusual
punishments inflicted.
-/
def am8_0_1 : Provision where
  citation := .amendment 8 0 1
  rules := [
    ban .unitedStates .requireExcessiveBail,
    ban .unitedStates .imposeExcessiveFine,
    ban .unitedStates .inflictCruelAndUnusualPunishment]

def amendmentVIIIProvisions : List Provision := [
  am8_0_1]

end USConstitution
