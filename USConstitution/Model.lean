import USConstitution.Context

namespace USConstitution

/-- A zero section identifies an undivided article or amendment. Paragraphs are
    numbered within their section, or within the whole article when undivided. -/
inductive Citation where
  | preamble
  | article (article sectionNo paragraph : Nat)
  | amendment (amendment sectionNo paragraph : Nat)
  deriving BEq, DecidableEq, Repr

def Citation.key : Citation → String
  | .preamble => "preamble"
  | .article a s p => s!"art{a}_{s}_{p}"
  | .amendment a s p => s!"am{a}_{s}_{p}"

/-- Historical ratifications, not dates of proposal, certification or first application. -/
def ratifiedOn : Nat → Option Nat
  | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 => some 17911215
  | 11 => some 17950207
  | 12 => some 18040615
  | 13 => some 18651206
  | 14 => some 18680709
  | 15 => some 18700203
  | 16 => some 19130203
  | 17 => some 19130408
  | 18 => some 19190116
  | 19 => some 19200818
  | 20 => some 19330123
  | 21 => some 19331205
  | 22 => some 19510227
  | 23 => some 19610329
  | 24 => some 19640123
  | 25 => some 19670210
  | 26 => some 19710701
  | 27 => some 19920507
  | _ => none

/-- Day-level window for an entire unit; partial supersessions are tested in
    its individual rules. The original text binds ratifiers from the ninth
    ratification. This includes elections preceding the first federal session.
    The two stages of ratification and operation are discussed in the README. -/
def Citation.activeOn (id : Citation) (date : Nat) : Bool :=
  match id with
  | .preamble | .article 7 .. => date ≥ 17870917
  | .article 2 1 3 => date ≥ 17880621 && date < 18040615
  | .article 4 2 3 => date ≥ 17880621 && date < 18651206
  | .article .. => date ≥ 17880621
  | .amendment 18 3 _ => date ≥ 19171218 && date < 19331205
  | .amendment 20 6 _ => date ≥ 19320302
  | .amendment 21 3 _ => date ≥ 19330220
  | .amendment 22 2 _ => date ≥ 19470321
  | .amendment 18 1 _ => date ≥ 19200117 && date < 19331205
  | .amendment 18 _ _ => date ≥ 19190116 && date < 19331205
  | .amendment 20 1 _ | .amendment 20 2 _ => date ≥ 19331015
  | .amendment a .. => (ratifiedOn a).any fun start => date ≥ start

inductive Mode where
  | duty | ban | power | exclusive | right | reserved | constitutes | purpose
  deriving BEq, DecidableEq, Repr

/-- Civil time within the year identified by the provision and case. -/
structure AnnualTime where
  month : Nat
  day : Nat
  hour : Nat
  minute : Nat
  deriving BEq, DecidableEq, Repr

inductive Effect where
  | norm (mode : Mode) (holder : Actor) (subject : Act)
  | atTime (holder : Actor) (event : Act) (time : AnnualTime)
  | quantity (holder : Actor) (measure : Measure) (value : Nat)
  deriving BEq, DecidableEq, Repr

structure Rule where
  condition : Context → Bool
  conclusion : Context → Effect

def norm (mode : Mode) (who : Actor) (what : Act)
    (condition : Context → Bool := fun _ => true) : Rule :=
  ⟨condition, fun _ => .norm mode who what⟩

def duty (who : Actor) (what : Act) (when_ : Context → Bool := fun _ => true) : Rule :=
  norm .duty who what when_

def ban (who : Actor) (what : Act) (when_ : Context → Bool := fun _ => true) : Rule :=
  norm .ban who what when_

def power (who : Actor) (what : Act) (when_ : Context → Bool := fun _ => true) : Rule :=
  norm .power who what when_

def exclusive (who : Actor) (what : Act) (when_ : Context → Bool := fun _ => true) : Rule :=
  norm .exclusive who what when_

def right (who : Actor) (what : Act) (when_ : Context → Bool := fun _ => true) : Rule :=
  norm .right who what when_

def reserved (who : Actor) (what : Act) (when_ : Context → Bool := fun _ => true) : Rule :=
  norm .reserved who what when_

def constitutes (who : Actor) (what : Act) (when_ : Context → Bool := fun _ => true) : Rule :=
  norm .constitutes who what when_

def purpose (who : Actor) (what : Act) (when_ : Context → Bool := fun _ => true) : Rule :=
  norm .purpose who what when_

def assign (who : Actor) (what : Measure) (value : Context → Nat)
    (condition : Context → Bool := fun _ => true) : Rule :=
  ⟨condition, fun c => .quantity who what (value c)⟩

def schedule (who : Actor) (event : Act) (time : AnnualTime)
    (condition : Context → Bool := fun _ => true) : Rule :=
  ⟨condition, fun _ => .atTime who event time⟩

structure Provision where
  citation : Citation
  rules : List Rule

def Provision.conclusions (p : Provision) (c : Context) : List Effect :=
  if p.citation.activeOn c.date then
    p.rules.filterMap fun r => if r.condition c then some (r.conclusion c) else none
  else []

/-- A legal interpretation can distinguish actual conduct from competence, entitlement,
    institutional status, and declared purpose. Roles may overlap in one person. -/
structure Interpretation where
  performed : Actor → Act → Prop
  empowered : Actor → Act → Prop
  actingFor : Actor → Actor → Prop
  entitled : Actor → Act → Prop
  retained : Actor → Act → Prop
  holds : Actor → Act → Prop
  declaredPurpose : Actor → Act → Prop
  measured : Actor → Measure → Nat
  scheduled : Actor → Act → AnnualTime → Prop

/-- Collective addressees include their named constituent institutions. -/
def Actor.covers (scope actor : Actor) : Prop :=
  actor = scope ∨ match scope with
    | .allActors => True
    | .federalOrStateGovernment => actor = .unitedStates ∨ actor = .state
    | .eachHouse => actor = .house ∨ actor = .senate
    | _ => False

def Effect.Satisfied (i : Interpretation) : Effect → Prop
  | .norm .duty a x => ∀ b, a.covers b → i.performed b x
  | .norm .ban a x => ∀ b, a.covers b → ¬ i.performed b x
  | .norm .power a x => i.empowered a x
  | .norm .exclusive a x => i.empowered a x ∧
      ∀ b, i.empowered b x → b = a ∨ i.actingFor b a
  | .norm .right a x => i.entitled a x
  | .norm .reserved a x => i.retained a x
  | .norm .constitutes a x => i.holds a x
  | .norm .purpose a x => i.declaredPurpose a x
  | .quantity a m n => i.measured a m = n
  | .atTime a event time => i.scheduled a event time

def Provision.Satisfied (p : Provision) (c : Context) (i : Interpretation) : Prop :=
  ∀ e ∈ p.conclusions c, e.Satisfied i

end USConstitution
