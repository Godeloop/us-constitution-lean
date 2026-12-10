import USConstitution.Model

namespace USConstitution

/-- Article VII ¶1. Establishment among ratifying states.

The Ratification of the Conventions of nine States, shall be sufficient for the Establishment
of this Constitution between the States so ratifying the Same.
-/
def art7_0_1 : Provision where
  citation := .article 7 0 1
  rules := [
    constitutes .ratifyingState .constitutionEstablishedBetweenRatifiers
      (fun c => (c.number .ratifyingStateConventions) ≥ 9 && (c.fact .ownConventionRatified))]

def articleVIIProvisions : List Provision := [
  art7_0_1]

end USConstitution
