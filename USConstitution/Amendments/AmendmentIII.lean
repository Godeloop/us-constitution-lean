import USConstitution.Model

namespace USConstitution

/-- Amendment III ¶1. Quartering.

No Soldier shall, in time of peace be quartered in any house, without the consent of the
Owner, nor in time of war, but in a manner to be prescribed by law.
-/
def am3_0_1 : Provision where
  citation := .amendment 3 0 1
  rules := [
    ban .military .quarterSoldierInHouse
      (fun c => ((c.fact .peacetime) && !(c.fact .ownerConsents)) || ((c.fact .wartime) &&
        !(c.fact .mannerPrescribedByLaw)))]

def amendmentIIIProvisions : List Provision := [
  am3_0_1]

end USConstitution
