import USConstitution.Model

namespace USConstitution

/-- Amendment X ¶1. Reserved powers.

The powers not delegated to the United States by the Constitution, nor prohibited by it to the
States, are reserved to the States respectively, or to the people.
-/
def am10_0_1 : Provision where
  citation := .amendment 10 0 1
  rules := [
    reserved .statesOrPeople .exercisePower
      (fun c => !(c.fact .powerDelegatedToUS) && !(c.fact .powerProhibitedToStates))]

def amendmentXProvisions : List Provision := [
  am10_0_1]

end USConstitution
