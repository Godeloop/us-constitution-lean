import USConstitution.Model

namespace USConstitution

/-- Article V ¶1. Proposing and ratifying amendments.

The Congress, whenever two thirds of both Houses shall deem it necessary, shall propose
Amendments to this Constitution, or, on the Application of the Legislatures of two thirds of
the several States, shall call a Convention for proposing Amendments, which, in either Case,
shall be valid to all Intents and Purposes, as Part of this Constitution, when ratified by the
Legislatures of three fourths of the several States, or by Conventions in three fourths
thereof, as the one or the other Mode of Ratification may be proposed by the Congress;
Provided that no Amendment which may be made prior to the Year One thousand eight hundred and
eight shall in any Manner affect the first and fourth Clauses in the Ninth Section of the
first Article; and that no State, without its Consent, shall be deprived of its equal Suffrage
in the Senate.
-/
def art5_0_1 : Provision where
  citation := .article 5 0 1
  rules := [
    duty .congress .proposeAmendment
      (fun c => articleVProposalVote c),
    duty .congress .callProposingConvention
      (fun c => twoThirds (c.number .applyingStateLegislatures) (c.number .allStates)),
    power .proposingConvention .proposeAmendment
      (fun c => (c.fact .articleVConventionDulyCalled)),
    power .congress .chooseLegislaturesOrConventionsForRatification,
    constitutes .proposal .partOfConstitution
      (fun c => amendmentAdopted c),
    ban .amendingAuthority .affectProtectedImportationOrDirectTaxClause
      (fun c => c.date < 18080101),
    ban .amendingAuthority .depriveStateOfEqualSenateSuffrage
      (fun c => !(c.fact .affectedStateConsents))]

def articleVProvisions : List Provision := [
  art5_0_1]

end USConstitution
