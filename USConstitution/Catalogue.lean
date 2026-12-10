import USConstitution.Articles.Preamble
import USConstitution.Articles.ArticleI
import USConstitution.Articles.ArticleII
import USConstitution.Articles.ArticleIII
import USConstitution.Articles.ArticleIV
import USConstitution.Articles.ArticleV
import USConstitution.Articles.ArticleVI
import USConstitution.Articles.ArticleVII
import USConstitution.Amendments.AmendmentI
import USConstitution.Amendments.AmendmentII
import USConstitution.Amendments.AmendmentIII
import USConstitution.Amendments.AmendmentIV
import USConstitution.Amendments.AmendmentV
import USConstitution.Amendments.AmendmentVI
import USConstitution.Amendments.AmendmentVII
import USConstitution.Amendments.AmendmentVIII
import USConstitution.Amendments.AmendmentIX
import USConstitution.Amendments.AmendmentX
import USConstitution.Amendments.AmendmentXI
import USConstitution.Amendments.AmendmentXII
import USConstitution.Amendments.AmendmentXIII
import USConstitution.Amendments.AmendmentXIV
import USConstitution.Amendments.AmendmentXV
import USConstitution.Amendments.AmendmentXVI
import USConstitution.Amendments.AmendmentXVII
import USConstitution.Amendments.AmendmentXVIII
import USConstitution.Amendments.AmendmentXIX
import USConstitution.Amendments.AmendmentXX
import USConstitution.Amendments.AmendmentXXI
import USConstitution.Amendments.AmendmentXXII
import USConstitution.Amendments.AmendmentXXIII
import USConstitution.Amendments.AmendmentXXIV
import USConstitution.Amendments.AmendmentXXV
import USConstitution.Amendments.AmendmentXXVI
import USConstitution.Amendments.AmendmentXXVII

namespace USConstitution

def constitution : List Provision := [
  preambleProvisions,
  articleIProvisions,
  articleIIProvisions,
  articleIIIProvisions,
  articleIVProvisions,
  articleVProvisions,
  articleVIProvisions,
  articleVIIProvisions,
  amendmentIProvisions,
  amendmentIIProvisions,
  amendmentIIIProvisions,
  amendmentIVProvisions,
  amendmentVProvisions,
  amendmentVIProvisions,
  amendmentVIIProvisions,
  amendmentVIIIProvisions,
  amendmentIXProvisions,
  amendmentXProvisions,
  amendmentXIProvisions,
  amendmentXIIProvisions,
  amendmentXIIIProvisions,
  amendmentXIVProvisions,
  amendmentXVProvisions,
  amendmentXVIProvisions,
  amendmentXVIIProvisions,
  amendmentXVIIIProvisions,
  amendmentXIXProvisions,
  amendmentXXProvisions,
  amendmentXXIProvisions,
  amendmentXXIIProvisions,
  amendmentXXIIIProvisions,
  amendmentXXIVProvisions,
  amendmentXXVProvisions,
  amendmentXXVIProvisions,
  amendmentXXVIIProvisions].flatten

/-- Every finding retains its source citation. Multiple provisions may support one effect. -/
def conclusions (c : Context) : List (Citation × Effect) :=
  constitution.flatMap fun p => (p.conclusions c).map fun e => (p.citation, e)

/-- Read the normalized National Archives transcription for the specified legal unit. -/
def transcript : List (String × String) :=
  ((include_str "Transcription.tsv").splitOn "\n").filterMap fun row =>
    match row.splitOn "\t" with
    | [key, wording] => some (key, wording)
    | _ => none

def wording (citation : Citation) : Option String :=
  transcript.lookup citation.key

end USConstitution
