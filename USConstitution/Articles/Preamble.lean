import USConstitution.Model

namespace USConstitution

/-- Preamble. Enactment and purposes.

We the People of the United States, in Order to form a more perfect Union, establish Justice,
insure domestic Tranquility, provide for the common defence, promote the general Welfare, and
secure the Blessings of Liberty to ourselves and our Posterity, do ordain and establish this
Constitution for the United States of America.
-/
def preamble : Provision where
  citation := .preamble
  rules := [
    constitutes .people .establishConstitutionForUnitedStates,
    purpose .people .morePerfectUnion,
    purpose .people .establishJustice,
    purpose .people .domesticTranquility,
    purpose .people .commonDefence,
    purpose .people .generalWelfare,
    purpose .people .libertyForOurselvesAndPosterity]

def preambleProvisions : List Provision := [
  preamble]

end USConstitution
