import USConstitution.Model

namespace USConstitution

/-- Amendment XIV §1 ¶1. Citizenship, privileges or immunities, due process and equal protection.

All persons born or naturalized in the United States, and subject to the jurisdiction thereof,
are citizens of the United States and of the State wherein they reside. No State shall make or
enforce any law which shall abridge the privileges or immunities of citizens of the United
States; nor shall any State deprive any person of life, liberty, or property, without due
process of law; nor deny to any person within its jurisdiction the equal protection of the
laws.
-/
def am14_1_1 : Provision where
  citation := .amendment 14 1 1
  rules := [
    constitutes .person .citizenOfUnitedStates
      (fun c => citizenshipClause c),
    constitutes .person .citizenOfStateInWhichResident
      (fun c => citizenshipClause c && (c.fact .residesInAState)),
    ban .state .makeOrEnforceLawAbridgingPrivilegesOrImmunitiesOfUSCitizen
      (fun c => isUSCitizen c),
    ban .state .depriveLifeLibertyOrProperty
      (fun c => !(c.fact .dueProcessOfLaw)),
    ban .state .denyEqualProtectionOfLaws
      (fun c => (c.fact .personWithinStateJurisdiction))]

/-- Amendment XIV §2 ¶1. Apportionment and reduction for disenfranchisement.

Representatives shall be apportioned among the several States according to their respective
numbers, counting the whole number of persons in each State, excluding Indians not taxed. But
when the right to vote at any election for the choice of electors for President and
Vice-President of the United States, Representatives in Congress, the Executive and Judicial
officers of a State, or the members of the Legislature thereof, is denied to any of the male
inhabitants of such State, being twenty-one years of age,* and citizens of the United States,
or in any way abridged, except for participation in rebellion, or other crime, the basis of
representation therein shall be reduced in the proportion which the number of such male
citizens shall bear to the whole number of male citizens twenty-one years of age in such
State.
-/
def am14_2_1 : Provision where
  citation := .amendment 14 2 1
  rules := [
    duty .unitedStates .apportionHouseSeatsByRespectiveNumbers,
    assign .state .populationBeforeRepresentationReduction
      (fun c => (c.number .allPersons) - (c.number .untaxedIndians)),
    duty .unitedStates .reduceRepresentationBasisProportionally
      (fun c => representationDenials c > 0 && representationDenials c ≤ representationDenominator c),
    assign .state .reducedBasisNumerator
      (fun c => ((c.number .allPersons) - (c.number .untaxedIndians)) * (representationDenominator c - representationDenials c))
      (fun c => representationDenominator c > 0 && representationDenials c ≤ representationDenominator c),
    assign .state .reducedBasisDenominator
      (fun c => representationDenominator c)
      (fun c => representationDenominator c > 0 && representationDenials c ≤ representationDenominator c)]

/-- Amendment XIV §3 ¶1. Office disqualification and removal of disability.

No person shall be a Senator or Representative in Congress, or elector of President and
Vice-President, or hold any office, civil or military, under the United States, or under any
State, who, having previously taken an oath, as a member of Congress, or as an officer of the
United States, or as a member of any State legislature, or as an executive or judicial officer
of any State, to support the Constitution of the United States, shall have engaged in
insurrection or rebellion against the same, or given aid or comfort to the enemies thereof.
But Congress may by a vote of two-thirds of each House, remove such disability.
-/
def am14_3_1 : Provision where
  citation := .amendment 14 3 1
  rules := [
    ban .person .serveInCoveredOffice
      (fun c => (c.fact .senatorRepresentativeElectorOrFederalOrStateCivilOrMilitaryOffice) &&
        priorSectionThreeOath c && ((c.fact .engagedInInsurrectionOrRebellion) ||
        (c.fact .gaveAidOrComfortToEnemies)) && !(c.fact .congressRemovedDisability)),
    power .congress .removeSectionThreeDisability
      (fun c => bothTwoThirds c)]

/-- Amendment XIV §4 ¶1. Public debt, rebellion debts and emancipation claims.

The validity of the public debt of the United States, authorized by law, including debts
incurred for payment of pensions and bounties for services in suppressing insurrection or
rebellion, shall not be questioned. But neither the United States nor any State shall assume
or pay any debt or obligation incurred in aid of insurrection or rebellion against the United
States, or any claim for the loss or emancipation of any slave; but all such debts,
obligations and claims shall be held illegal and void.
-/
def am14_4_1 : Provision where
  citation := .amendment 14 4 1
  rules := [
    ban .allActors .questionValidityOfAuthorizedFederalPublicDebt
      (fun c => (c.fact .authorizedFederalDebtIncludingUnionPensionsAndBounties)),
    ban .federalOrStateGovernment .assumeOrPayDebtOrClaim
      (fun c => (c.fact .debtInAidOfRebellionOrInsurrection) || (c.fact .claimForLossOrEmancipationOfSlave)),
    constitutes .claim .illegalAndVoid
      (fun c => (c.fact .debtInAidOfRebellionOrInsurrection) || (c.fact .claimForLossOrEmancipationOfSlave))]

/-- Amendment XIV §5 ¶1. Enforcement.

The Congress shall have power to enforce, by appropriate legislation, the provisions of this
article.
-/
def am14_5_1 : Provision where
  citation := .amendment 14 5 1
  rules := [
    power .congress .enforceAmendment14ByAppropriateLegislation]

def amendmentXIVProvisions : List Provision := [
  am14_1_1,
  am14_2_1,
  am14_3_1,
  am14_4_1,
  am14_5_1]

end USConstitution
