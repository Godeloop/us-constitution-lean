import USConstitution.Model

namespace USConstitution

/-- Amendment I ¶1. Religion, expression, assembly and petition.

Congress shall make no law respecting an establishment of religion, or prohibiting the free
exercise thereof; or abridging the freedom of speech, or of the press; or the right of the
people peaceably to assemble, and to petition the Government for a redress of grievances.
-/
def am1_0_1 : Provision where
  citation := .amendment 1 0 1
  rules := [
    ban .congress .enactLawRespectingReligiousEstablishment,
    ban .congress .prohibitFreeExerciseOfReligion,
    ban .congress .abridgeSpeech,
    ban .congress .abridgePress,
    ban .congress .abridgePeaceableAssembly,
    ban .congress .abridgePetitionForRedress]

def amendmentIProvisions : List Provision := [
  am1_0_1]

end USConstitution
