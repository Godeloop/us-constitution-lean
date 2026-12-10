import USConstitution.Model

namespace USConstitution

/-- Amendment XXII §1 ¶1. Presidential election limits and transition.

No person shall be elected to the office of the President more than twice, and no person who
has held the office of President, or acted as President, for more than two years of a term to
which some other person was elected President shall be elected to the office of the President
more than once. But this Article shall not apply to any person holding the office of President
when this Article was proposed by the Congress, and shall not prevent any person who may be
holding the office of President, or acting as President, during the term within which this
Article becomes operative from holding the office of President or acting as President during
the remainder of such term.
-/
def am22_1_1 : Provision where
  citation := .amendment 22 1 1
  rules := [
    ban .person .beElectedPresident
      (fun c => !(c.fact .wasPresidentAtProposalOfAmendment22) && ((c.number .priorPresidentialElectionsWon) ≥ 2 ||
        (servedOverTwoYearsOfAnotherTerm c && (c.number .priorPresidentialElectionsWon) ≥ 1))),
    ban .interpreter .applyAmendment22ToPreventCompletionOfTransitionTerm
      (fun c => (c.fact .servingWhenAmendment22BecameOperative) && (c.fact .remainderOfThatTerm))]

/-- Amendment XXII §2 ¶1. Ratification deadline and mode.

This article shall be inoperative unless it shall have been ratified as an amendment to the
Constitution by the legislatures of three-fourths of the several States within seven years
from the date of its submission to the States by the Congress.
-/
def am22_2_1 : Provision where
  citation := .amendment 22 2 1
  rules := [
    constitutes .proposal .inoperative
      (fun c => c.amendmentUnderReview == some 22 && !(timelyLegislativeRatification c 19470321))]

def amendmentXXIIProvisions : List Provision := [
  am22_1_1,
  am22_2_1]

end USConstitution
