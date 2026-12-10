import USConstitution.Model

namespace USConstitution

/-- Amendment XXI §1 ¶1. Repeal of the Eighteenth Amendment.

The eighteenth article of amendment to the Constitution of the United States is hereby
repealed.
-/
def am21_1_1 : Provision where
  citation := .amendment 21 1 1
  rules := [
    constitutes .amendment18 .repealed]

/-- Amendment XXI §2 ¶1. Transport or import contrary to local law.

The transportation or importation into any State, Territory, or possession of the United
States for delivery or use therein of intoxicating liquors, in violation of the laws thereof,
is hereby prohibited.
-/
def am21_2_1 : Provision where
  citation := .amendment 21 2 1
  rules := [
    ban .allActors .transportOrImportIntoxicatingLiquor
      (fun c => (c.fact .intoStateTerritoryOrPossession) && (c.fact .forDeliveryOrUseThere) &&
        (c.fact .violatesDestinationLaw))]

/-- Amendment XXI §3 ¶1. Convention ratification and deadline.

This article shall be inoperative unless it shall have been ratified as an amendment to the
Constitution by conventions in the several States, as provided in the Constitution, within
seven years from the date of the submission hereof to the States by the Congress.
-/
def am21_3_1 : Provision where
  citation := .amendment 21 3 1
  rules := [
    constitutes .proposal .inoperative
      (fun c => c.amendmentUnderReview == some 21 && !(timelyConventionRatification c 19330220))]

def amendmentXXIProvisions : List Provision := [
  am21_1_1,
  am21_2_1,
  am21_3_1]

end USConstitution
