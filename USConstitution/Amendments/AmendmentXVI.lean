import USConstitution.Model

namespace USConstitution

/-- Amendment XVI ¶1. Income taxes.

The Congress shall have power to lay and collect taxes on incomes, from whatever source
derived, without apportionment among the several States, and without regard to any census or
enumeration.
-/
def am16_0_1 : Provision where
  citation := .amendment 16 0 1
  rules := [
    power .congress .taxIncomeFromAnySourceWithoutApportionmentOrCensus
      (fun c => (c.fact .taxOnIncome))]

def amendmentXVIProvisions : List Provision := [
  am16_0_1]

end USConstitution
