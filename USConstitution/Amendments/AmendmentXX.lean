import USConstitution.Model

namespace USConstitution

/-- Amendment XX §1 ¶1. Noon boundaries of terms.

The terms of the President and Vice President shall end at noon on the 20th day of January,
and the terms of Senators and Representatives at noon on the 3d day of January, of the years
in which such terms would have ended if this article had not been ratified; and the terms of
their successors shall then begin.
-/
def am20_1_1 : Provision where
  citation := .amendment 20 1 1
  rules := [
    schedule .unitedStates .presidentialAndVPTermsEndAndSuccessorsBegin ⟨1, 20, 12, 0⟩
      (fun c => (c.fact .yearTermWouldOtherwiseEnd)),
    schedule .unitedStates .congressionalTermsEndAndSuccessorsBegin ⟨1, 3, 12, 0⟩
      (fun c => (c.fact .yearTermWouldOtherwiseEnd))]

/-- Amendment XX §2 ¶1. Annual congressional meeting.

The Congress shall assemble at least once in every year, and such meeting shall begin at noon
on the 3d day of January, unless they shall by law appoint a different day.
-/
def am20_2_1 : Provision where
  citation := .amendment 20 2 1
  rules := [
    duty .congress .assembleAtLeastAnnually,
    schedule .congress .annualMeeting ⟨1, 3, 12, 0⟩
      (fun c => !(c.fact .differentDaySetByLaw))]

/-- Amendment XX §3 ¶1. Death, delayed selection and failure to qualify.

If, at the time fixed for the beginning of the term of the President, the President elect
shall have died, the Vice President elect shall become President. If a President shall not
have been chosen before the time fixed for the beginning of his term, or if the President
elect shall have failed to qualify, then the Vice President elect shall act as President until
a President shall have qualified; and the Congress may by law provide for the case wherein
neither a President elect nor a Vice President elect shall have qualified, declaring who shall
then act as President, or the manner in which one who is to act shall be selected, and such
person shall act accordingly until a President or Vice President shall have qualified.
-/
def am20_3_1 : Provision where
  citation := .amendment 20 3 1
  rules := [
    constitutes .vicePresidentElect .becomesPresident
      (fun c => (c.fact .startOfPresidentialTerm) && (c.fact .presidentElectDied)),
    duty .vicePresidentElect .actUntilPresidentQualifies
      (fun c => (c.fact .startOfPresidentialTerm) && ((c.fact .noPresidentChosen) ||
        (c.fact .presidentElectFailedToQualify)) && (c.fact .vicePresidentElectQualified)),
    power .congress .designateOrSpecifySelectionOfActingPresidentByLaw
      (fun c => (c.fact .neitherPresidentElectNorVPElectQualified)),
    duty .designatedPerson .actUntilPresidentOrVicePresidentQualifies
      (fun c => (c.fact .selectedUnderDualFailureLaw) && (c.fact .neitherPresidentElectNorVPElectQualified))]

/-- Amendment XX §4 ¶1. Death of contingent-election candidates.

The Congress may by law provide for the case of the death of any of the persons from whom the
House of Representatives may choose a President whenever the right of choice shall have
devolved upon them, and for the case of the death of any of the persons from whom the Senate
may choose a Vice President whenever the right of choice shall have devolved upon them.
-/
def am20_4_1 : Provision where
  citation := .amendment 20 4 1
  rules := [
    power .congress .provideByLawForDeathOfCandidate
      (fun c => ((c.fact .houseContingentElection) && (c.fact .housePresidentialCandidateDied)) ||
        ((c.fact .senateContingentElection) && (c.fact .senateVPCandidateDied)))]

/-- Amendment XX §5 ¶1. Delayed operation of the first two sections.

Sections 1 and 2 shall take effect on the 15th day of October following the ratification of
this article.
-/
def am20_5_1 : Provision where
  citation := .amendment 20 5 1
  rules := [
    constitutes .amendment20 .sectionsOneAndTwoEffectiveOctober15FollowingRatification]

/-- Amendment XX §6 ¶1. Ratification deadline and mode.

This article shall be inoperative unless it shall have been ratified as an amendment to the
Constitution by the legislatures of three-fourths of the several States within seven years
from the date of its submission.
-/
def am20_6_1 : Provision where
  citation := .amendment 20 6 1
  rules := [
    constitutes .proposal .inoperative
      (fun c => c.amendmentUnderReview == some 20 && !(timelyLegislativeRatification c 19320302))]

def amendmentXXProvisions : List Provision := [
  am20_1_1,
  am20_2_1,
  am20_3_1,
  am20_4_1,
  am20_5_1,
  am20_6_1]

end USConstitution
