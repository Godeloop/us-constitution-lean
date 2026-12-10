import USConstitution.Model

namespace USConstitution

/-- Amendment VI ¶1. Rights of the criminally accused.

In all criminal prosecutions, the accused shall enjoy the right to a speedy and public trial,
by an impartial jury of the State and district wherein the crime shall have been committed,
which district shall have been previously ascertained by law, and to be informed of the nature
and cause of the accusation; to be confronted with the witnesses against him; to have
compulsory process for obtaining witnesses in his favor, and to have the Assistance of Counsel
for his defence.
-/
def am6_0_1 : Provision where
  citation := .amendment 6 0 1
  rules := [
    right .accused .speedyTrial
      (fun c => (c.fact .criminalProsecution)),
    right .accused .publicTrial
      (fun c => (c.fact .criminalProsecution)),
    right .accused .impartialJuryOfStateAndPreviouslyLegallyDefinedDistrictOfCrime
      (fun c => (c.fact .criminalProsecution)),
    right .accused .noticeOfNatureAndCauseOfAccusation
      (fun c => (c.fact .criminalProsecution)),
    right .accused .confrontationOfAdverseWitnesses
      (fun c => (c.fact .criminalProsecution)),
    right .accused .compulsoryProcessForFavorableWitnesses
      (fun c => (c.fact .criminalProsecution)),
    right .accused .assistanceOfDefenseCounsel
      (fun c => (c.fact .criminalProsecution))]

def amendmentVIProvisions : List Provision := [
  am6_0_1]

end USConstitution
