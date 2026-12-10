import USConstitution.Model

namespace USConstitution

/-- Amendment XI ¶1. Certain suits against states.

The Judicial power of the United States shall not be construed to extend to any suit in law or
equity, commenced or prosecuted against one of the United States by Citizens of another State,
or by Citizens or Subjects of any Foreign State.
-/
def am11_0_1 : Provision where
  citation := .amendment 11 0 1
  rules := [
    ban .federalJudiciary .hearCase
      (fun c => eleventhSuit c)]

def amendmentXIProvisions : List Provision := [
  am11_0_1]

end USConstitution
