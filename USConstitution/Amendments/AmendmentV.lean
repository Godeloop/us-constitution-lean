import USConstitution.Model

namespace USConstitution

/-- Amendment V ¶1. Grand jury, double jeopardy, self-incrimination, due process and takings.

No person shall be held to answer for a capital, or otherwise infamous crime, unless on a
presentment or indictment of a Grand Jury, except in cases arising in the land or naval
forces, or in the Militia, when in actual service in time of War or public danger; nor shall
any person be subject for the same offence to be twice put in jeopardy of life or limb; nor
shall be compelled in any criminal case to be a witness against himself, nor be deprived of
life, liberty, or property, without due process of law; nor shall private property be taken
for public use, without just compensation.
-/
def am5_0_1 : Provision where
  citation := .amendment 5 0 1
  rules := [
    ban .unitedStates .holdToAnswerForCapitalOrInfamousCrime
      (fun c => (c.fact .capitalOrOtherwiseInfamousCrime) && !((c.fact .grandJuryPresentment) ||
        (c.fact .grandJuryIndictment)) && !((c.fact .caseInLandOrNavalForces) ||
        ((c.fact .caseInMilitia) && (c.fact .militiaInActualService) && ((c.fact .wartime) ||
        (c.fact .publicDanger))))),
    ban .unitedStates .placeTwiceInJeopardyOfLifeOrLimb
      (fun c => (c.fact .sameOffence)),
    ban .unitedStates .compelWitnessAgainstSelf
      (fun c => (c.fact .criminalCase)),
    ban .unitedStates .depriveLifeLibertyOrProperty
      (fun c => !(c.fact .dueProcessOfLaw)),
    ban .unitedStates .takePrivatePropertyForPublicUse
      (fun c => !(c.fact .justCompensation))]

def amendmentVProvisions : List Provision := [
  am5_0_1]

end USConstitution
