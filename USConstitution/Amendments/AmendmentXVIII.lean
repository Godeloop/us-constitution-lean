import USConstitution.Model

namespace USConstitution

/-- Amendment XVIII §1 ¶1. Historical prohibition for beverage purposes.

After one year from the ratification of this article the manufacture, sale, or transportation
of intoxicating liquors within, the importation thereof into, or the exportation thereof from
the United States and all territory subject to the jurisdiction thereof for beverage purposes
is hereby prohibited.
-/
def am18_1_1 : Provision where
  citation := .amendment 18 1 1
  rules := [
    ban .allActors .manufactureIntoxicatingLiquor
      (fun c => (c.fact .beveragePurpose) && (c.fact .withinUSOrItsJurisdiction)),
    ban .allActors .sellIntoxicatingLiquor
      (fun c => (c.fact .beveragePurpose) && (c.fact .withinUSOrItsJurisdiction)),
    ban .allActors .transportIntoxicatingLiquor
      (fun c => (c.fact .beveragePurpose) && (c.fact .withinUSOrItsJurisdiction)),
    ban .allActors .importIntoxicatingLiquor
      (fun c => (c.fact .beveragePurpose) && (c.fact .intoUSOrItsJurisdiction)),
    ban .allActors .exportIntoxicatingLiquor
      (fun c => (c.fact .beveragePurpose) && (c.fact .fromUSOrItsJurisdiction))]

/-- Amendment XVIII §2 ¶1. Concurrent enforcement.

The Congress and the several States shall have concurrent power to enforce this article by
appropriate legislation.
-/
def am18_2_1 : Provision where
  citation := .amendment 18 2 1
  rules := [
    power .congress .enforceAmendment18ByAppropriateLegislation,
    power .state .enforceAmendment18ByAppropriateLegislation]

/-- Amendment XVIII §3 ¶1. Ratification deadline and mode.

This article shall be inoperative unless it shall have been ratified as an amendment to the
Constitution by the legislatures of the several States, as provided in the Constitution,
within seven years from the date of the submission hereof to the States by the Congress.
-/
def am18_3_1 : Provision where
  citation := .amendment 18 3 1
  rules := [
    constitutes .proposal .inoperative
      (fun c => c.amendmentUnderReview == some 18 && !(timelyLegislativeRatification c 19171218))]

def amendmentXVIIIProvisions : List Provision := [
  am18_1_1,
  am18_2_1,
  am18_3_1]

end USConstitution
