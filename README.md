# The U.S. Constitution in Lean 4

This project represents the Preamble, all seven original Articles, and all 27 ratified Amendments as queryable Lean 4 rules. Each provision pairs the English text with its formalization. For example, Article I, Section 3, Clause 6 covers the Senate's power to try impeachments, the oath or affirmation, who presides when the President is tried, and the vote threshold for conviction. Its Lean declaration is `art1_3_6`. [Article I source](USConstitution/Articles/ArticleI.lean)

## Build and run queries

Run `lake build` from the repository root. The project uses Lean 4.36.0 and depends only on the Lean standard library. The default build runs the coverage checks and compiles the theorems and boundary cases. [Verification source](USConstitution/Verification.lean)

The first query retrieves the text of the impeachment trial clause. The next two check whether the rule against conviction with insufficient votes applies. With 100 senators present, it returns `true` for 66 votes to convict and `false` for 67. Other requirements for an impeachment trial can be checked separately.

```lean
import USConstitution

open USConstitution

#eval wording (.article 1 3 6)
#eval (art1_3_6.conclusions (Examples.impeachment 100 66)).contains
  (.norm .ban .senate .convictOnImpeachment)
#eval (art1_3_6.conclusions (Examples.impeachment 100 67)).contains
  (.norm .ban .senate .convictOnImpeachment)
```

## Index of provisions

The 139 text units follow the National Archives transcription. They comprise the Preamble, 84 units from the original Articles, and 54 from the Amendments. The identifiers track articles or amendments, numbered sections, and clauses or paragraphs in those sections. A section number of `0` indicates that the source has no numbered section. For example, `am25_4_2` is the second paragraph of Section 4 of the Twenty-Fifth Amendment. A unit can contain several rules. The count excludes the signature list, scribal corrections, editorial notes, and unratified proposals.

| Original text | Subject | Text units |
|---|---|---:|
| [Preamble](USConstitution/Articles/Preamble.lean) | Enactment and purposes | 1 |
| [Article I](USConstitution/Articles/ArticleI.lean) | Congress, legislation, powers, and limits | 53 |
| [Article II](USConstitution/Articles/ArticleII.lean) | Presidential elections, powers, and duties | 13 |
| [Article III](USConstitution/Articles/ArticleIII.lean) | Judicial power, trials, and treason | 6 |
| [Article IV](USConstitution/Articles/ArticleIV.lean) | Interstate relations and federal guarantees | 7 |
| [Article V](USConstitution/Articles/ArticleV.lean) | Amendment procedures | 1 |
| [Article VI](USConstitution/Articles/ArticleVI.lean) | Debts, the supreme law, and oaths | 3 |
| [Article VII](USConstitution/Articles/ArticleVII.lean) | Ratification and establishment | 1 |

| Amendments I–IX | Amendments X–XVIII | Amendments XIX–XXVII |
|---|---|---|
| [I · Religion, expression, assembly, and petition](USConstitution/Amendments/AmendmentI.lean) | [X · Reserved powers](USConstitution/Amendments/AmendmentX.lean) | [XIX · Voting rights and sex](USConstitution/Amendments/AmendmentXIX.lean) |
| [II · Keeping and bearing arms](USConstitution/Amendments/AmendmentII.lean) | [XI · Certain suits against states](USConstitution/Amendments/AmendmentXI.lean) | [XX · Terms of office, congressional sessions, and succession](USConstitution/Amendments/AmendmentXX.lean) |
| [III · Quartering soldiers](USConstitution/Amendments/AmendmentIII.lean) | [XII · Election of the President and Vice President](USConstitution/Amendments/AmendmentXII.lean) | [XXI · Repeal of Prohibition](USConstitution/Amendments/AmendmentXXI.lean) |
| [IV · Searches, seizures, and warrants](USConstitution/Amendments/AmendmentIV.lean) | [XIII · Abolition of slavery and involuntary servitude](USConstitution/Amendments/AmendmentXIII.lean) | [XXII · Presidential election limits](USConstitution/Amendments/AmendmentXXII.lean) |
| [V · Criminal procedure, due process, and takings](USConstitution/Amendments/AmendmentV.lean) | [XIV · Citizenship, rights, apportionment, and public debt](USConstitution/Amendments/AmendmentXIV.lean) | [XXIII · Electoral votes for the District of Columbia](USConstitution/Amendments/AmendmentXXIII.lean) |
| [VI · Rights of the accused in criminal trials](USConstitution/Amendments/AmendmentVI.lean) | [XV · Voting rights, race, color, and previous servitude](USConstitution/Amendments/AmendmentXV.lean) | [XXIV · Poll taxes and other taxes in federal elections](USConstitution/Amendments/AmendmentXXIV.lean) |
| [VII · Civil juries and reexamination of facts](USConstitution/Amendments/AmendmentVII.lean) | [XVI · Income taxes](USConstitution/Amendments/AmendmentXVI.lean) | [XXV · Presidential succession, vacancies, and inability](USConstitution/Amendments/AmendmentXXV.lean) |
| [VIII · Bail, fines, and punishments](USConstitution/Amendments/AmendmentVIII.lean) | [XVII · Direct election of senators](USConstitution/Amendments/AmendmentXVII.lean) | [XXVI · Voting rights and age](USConstitution/Amendments/AmendmentXXVI.lean) |
| [IX · Rights retained by the people](USConstitution/Amendments/AmendmentIX.lean) | [XVIII · Prohibition](USConstitution/Amendments/AmendmentXVIII.lean) | [XXVII · Changes to congressional compensation](USConstitution/Amendments/AmendmentXXVII.lean) |

## How the model works

Each `Provision` has a citation and a set of rules. A rule evaluates its premises in a given `Context` and can yield a duty, prohibition, power, exclusive power, right, reserved power, institutional fact, stated purpose, numeric value, or scheduled event. `p.conclusions c` evaluates a single provision. `conclusions c` evaluates the whole catalogue and returns the citations alongside its results. `Provision.Satisfied` states what it means for a given interpretation of conduct and institutions to satisfy a provision. For example, `noConvictionBelowThreshold` proves that any interpretation satisfying the applicable clause rules out conviction when an impeachment trial is under way and the vote falls short. [Semantics](USConstitution/Model.lean) · [Facts, vote counts, and procedure](USConstitution/Context.lean) · [Catalogue and queries](USConstitution/Catalogue.lean)

- **Case facts.** The caller supplies the relevant person, state, proceeding, and date. Vote counts distinguish members present, members voting, full membership, and electors appointed. The model assumes a valid sitting where the rule itself does not test for a quorum. For procedures with several stages, the caller supplies facts and counts for the relevant stage. For example, under Section 4 of the Twenty-Fifth Amendment, the 21-day clock starts either when Congress receives the declaration or when Congress is required to assemble, depending on whether it is in session. Dates are valid Gregorian dates encoded as eight-digit integers in `YYYYMMDD` format. Callers supply internally consistent dates, counts, and event sequences. The examples use synthetic facts.
- **Open legal concepts.** The caller supplies determinations such as whether a search was unreasonable, whether due process was afforded, or whether a law was necessary and proper. The modules combine the acts, conditions, and exceptions stated in the text. Rules can share facts across provisions. For example, citizenship under the Fourteenth Amendment can inform voting-rights protections under the Fifteenth Amendment. A Boolean value of `false` represents an affirmative determination that a fact does not hold. When a fact is unknown, keep it as a variable and derive the result conditionally.
- **Historical applicability.** The model treats the original text as binding on ratifying states from the date of the ninth ratification. This allows queries about elections held before the first federal government convened. Individual rules account for provisions superseded by later amendments, delayed effective dates, and repeals. For example, the Seventeenth Amendment supersedes the original method of selecting senators, Sections 1 and 2 of the Twentieth Amendment took effect on October 15, 1933, and Section 1 of the Eighteenth Amendment applies from January 17, 1920 until its repeal on December 5, 1933. Whether a given state had ratified the Constitution and whether the relevant institution or case existed are facts of the case. [National Archives constitutional Q&A](https://www.archives.gov/founding-docs/constitution-q-and-a) · [Constitution Annotated on the Eighteenth Amendment](https://constitution.congress.gov/static/files/GPO-CONAN-2024-SUPP.pdf#page=328)
- **Explicit interpretive choices.** For proposals by Congress under Article V, the model requires a quorum in each chamber and a two-thirds vote of those present in each chamber. For the apportionment reduction in Section 2 of the Fourteenth Amendment, the model defaults to the text's age threshold of 21 and provides an explicit option to use 18 after the Twenty-Sixth Amendment took effect. A person whose voting rights were denied or abridged in multiple elections is counted once. Restrictions based on participation in rebellion or other crime are excluded. The verification module includes both readings. The reduced apportionment basis is represented by an exact numerator and denominator. [Article V threshold and case law](https://constitution.congress.gov/static/files/GPO-CONAN-2024-SUPP.pdf#page=323) · [Fourteenth and Twenty-Sixth Amendments with National Archives notes](https://www.archives.gov/founding-docs/amendments-11-27)

## Sources and verification

The transcription follows the National Archives and preserves the original wording and spelling with normalized whitespace. Square brackets or asterisks embedded in the Archives' text of the Twelfth and Fourteenth Amendments are retained. Use the same identifier in the transcription table and the Lean source to compare them. [Transcription table](USConstitution/Transcription.tsv) · [Preamble and original Articles](https://www.archives.gov/founding-docs/constitution-transcript) · [Bill of Rights](https://www.archives.gov/founding-docs/bill-of-rights-transcript) · [Amendments XI–XXVII](https://www.archives.gov/founding-docs/amendments-11-27)

The build checks the identifiers, ordering, uniqueness, unit counts, and presence of rules for every unit. Theorems and scenario tests verify consequences of the model. The correspondence between the legal text and its Lean representation remains subject to legal review. Case law, state implementing legislation, and adjudication of disputed facts are outside the scope of the model.
