import USConstitution.Model

namespace USConstitution

/-- Amendment XIII §1 ¶1. Slavery and involuntary servitude.

Neither slavery nor involuntary servitude, except as a punishment for crime whereof the party
shall have been duly convicted, shall exist within the United States, or any place subject to
their jurisdiction.
-/
def am13_1_1 : Provision where
  citation := .amendment 13 1 1
  rules := [
    ban .allActors .holdInSlavery
      (fun c => (c.fact .withinUSOrItsJurisdiction) && !((c.fact .punishmentForCrime) &&
        (c.fact .personDulyConvictedOfThatCrime))),
    ban .allActors .imposeInvoluntaryServitude
      (fun c => (c.fact .withinUSOrItsJurisdiction) && !((c.fact .punishmentForCrime) &&
        (c.fact .personDulyConvictedOfThatCrime)))]

/-- Amendment XIII §2 ¶1. Enforcement.

Congress shall have power to enforce this article by appropriate legislation.
-/
def am13_2_1 : Provision where
  citation := .amendment 13 2 1
  rules := [
    power .congress .enforceAmendment13ByAppropriateLegislation]

def amendmentXIIIProvisions : List Provision := [
  am13_1_1,
  am13_2_1]

end USConstitution
