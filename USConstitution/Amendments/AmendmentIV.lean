import USConstitution.Model

namespace USConstitution

/-- Amendment IV ¶1. Searches, seizures and warrants.

The right of the people to be secure in their persons, houses, papers, and effects, against
unreasonable searches and seizures, shall not be violated, and no Warrants shall issue, but
upon probable cause, supported by Oath or affirmation, and particularly describing the place
to be searched, and the persons or things to be seized.
-/
def am4_0_1 : Provision where
  citation := .amendment 4 0 1
  rules := [
    right .people .securityOfPersonsHousesPapersAndEffectsAgainstUnreasonableSearchesAndSeizures,
    ban .unitedStates .searchOrSeizeProtectedPersonHousePaperOrEffect
      (fun c => (c.fact .unreasonableSearchOrSeizure)),
    ban .issuingAuthority .issueWarrant
      (fun c => !((c.fact .probableCause) && (c.fact .supportedByOathOrAffirmation) &&
        (c.fact .particularlyDescribesPlaceToSearch) && (c.fact .particularlyDescribesPersonsOrThingsToSeize)))]

def amendmentIVProvisions : List Provision := [
  am4_0_1]

end USConstitution
