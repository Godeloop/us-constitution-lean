import USConstitution.Model

namespace USConstitution

/-- Amendment XXV §1 ¶1. Vice President becomes President.

In case of the removal of the President from office or of his death or resignation, the Vice
President shall become President.
-/
def am25_1_1 : Provision where
  citation := .amendment 25 1 1
  rules := [
    constitutes .vicePresident .becomesPresident
      (fun c => presidentialVacancy c)]

/-- Amendment XXV §2 ¶1. Filling a vice-presidential vacancy.

Whenever there is a vacancy in the office of the Vice President, the President shall nominate
a Vice President who shall take office upon confirmation by a majority vote of both Houses of
Congress.
-/
def am25_2_1 : Provision where
  citation := .amendment 25 2 1
  rules := [
    duty .president .nominateVicePresident
      (fun c => (c.fact .vicePresidentialVacancy)),
    constitutes .nominee .takesOfficeAsVicePresident
      (fun c => (c.fact .nominatedForVicePresidentialVacancy) && majority (c.number .houseYes) (c.number .houseVoting) &&
        majority (c.number .senateYes) (c.number .senateVoting))]

/-- Amendment XXV §3 ¶1. Voluntary declaration of inability.

Whenever the President transmits to the President pro tempore of the Senate and the Speaker of
the House of Representatives his written declaration that he is unable to discharge the powers
and duties of his office, and until he transmits to them a written declaration to the
contrary, such powers and duties shall be discharged by the Vice President as Acting
President.
-/
def am25_3_1 : Provision where
  citation := .amendment 25 3 1
  rules := [
    duty .vicePresident .actAsPresident
      (fun c => (c.fact .presidentSentWrittenInabilityToBothRecipients) && !(c.fact .presidentSentWrittenRecoveryToBothRecipients))]

/-- Amendment XXV §4 ¶1. Involuntary declaration.

Whenever the Vice President and a majority of either the principal officers of the executive
departments or of such other body as Congress may by law provide, transmit to the President
pro tempore of the Senate and the Speaker of the House of Representatives their written
declaration that the President is unable to discharge the powers and duties of his office, the
Vice President shall immediately assume the powers and duties of the office as Acting
President.
-/
def am25_4_1 : Provision where
  citation := .amendment 25 4 1
  rules := [
    duty .vicePresident .immediatelyActAsPresident
      (fun c => (c.fact .initialSectionFourDeclarationJustDelivered) && jointInabilityDeclaration c)]

/-- Amendment XXV §4 ¶2. Recovery declaration, challenge, congressional decision.

Thereafter, when the President transmits to the President pro tempore of the Senate and the
Speaker of the House of Representatives his written declaration that no inability exists, he
shall resume the powers and duties of his office unless the Vice President and a majority of
either the principal officers of the executive department or of such other body as Congress
may by law provide, transmit within four days to the President pro tempore of the Senate and
the Speaker of the House of Representatives their written declaration that the President is
unable to discharge the powers and duties of his office. Thereupon Congress shall decide the
issue, assembling within forty-eight hours for that purpose if not in session. If the
Congress, within twenty-one days after receipt of the latter written declaration, or, if
Congress is not in session, within twenty-one days after Congress is required to assemble,
determines by two-thirds vote of both Houses that the President is unable to discharge the
powers and duties of his office, the Vice President shall continue to discharge the same as
Acting President; otherwise, the President shall resume the powers and duties of his office.
-/
def am25_4_2 : Provision where
  citation := .amendment 25 4 2
  rules := [
    duty .president .resumePresidentialDuties
      (fun c => (c.fact .afterSectionFourDeclaration) && (c.fact .presidentSentWrittenRecoveryToBothRecipients) &&
        (c.fact .fourDayChallengeWindowClosed) && !(timelyChallenge c)),
    duty .congress .decidePresidentialInability
      (fun c => timelyChallenge c),
    duty .congress .assembleWithinFortyEightHours
      (fun c => timelyChallenge c && !(c.fact .congressInSessionAtChallenge)),
    duty .vicePresident .continueAsActingPresident
      (fun c => timelyChallenge c && congressionalInabilityDetermination c),
    duty .president .resumePresidentialDuties
      (fun c => timelyChallenge c && !(congressionalInabilityDetermination c) && ((c.fact .congressFinallyRejectedInability) ||
        decisionDays c > 21 || (c.fact .twentyOneDayDecisionWindowClosed)))]

def amendmentXXVProvisions : List Provision := [
  am25_1_1,
  am25_2_1,
  am25_3_1,
  am25_4_1,
  am25_4_2]

end USConstitution
