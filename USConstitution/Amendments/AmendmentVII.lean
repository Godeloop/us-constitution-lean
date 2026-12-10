import USConstitution.Model

namespace USConstitution

/-- Amendment VII ¶1. Civil jury and re-examination of facts.

In Suits at common law, where the value in controversy shall exceed twenty dollars, the right
of trial by jury shall be preserved, and no fact tried by a jury, shall be otherwise
re-examined in any Court of the United States, than according to the rules of the common law.
-/
def am7_0_1 : Provision where
  citation := .amendment 7 0 1
  rules := [
    right .litigant .juryTrial
      (fun c => (c.fact .suitAtCommonLaw) && (c.number .amountInControversyCents) > 2000),
    ban .federalCourt .reexamineFactTriedByJury
      (fun c => (c.fact .factTriedByJury) && !(c.fact .accordingToCommonLawRules))]

def amendmentVIIProvisions : List Provision := [
  am7_0_1]

end USConstitution
