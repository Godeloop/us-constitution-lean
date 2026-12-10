import USConstitution.Model

namespace USConstitution

/-- Amendment IX ¶1. Retained rights.

The enumeration in the Constitution, of certain rights, shall not be construed to deny or
disparage others retained by the people.
-/
def am9_0_1 : Provision where
  citation := .amendment 9 0 1
  rules := [
    ban .interpreter .construeEnumeratedRightsToDenyOrDisparageOtherRightsRetainedByPeople]

def amendmentIXProvisions : List Provision := [
  am9_0_1]

end USConstitution
