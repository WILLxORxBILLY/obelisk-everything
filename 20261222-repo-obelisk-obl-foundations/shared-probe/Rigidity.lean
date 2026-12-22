import Std

/-! Two complete comparison tables can use unrelated label types. An admissible
correspondence preserves every comparison. It asserts no physical fact about
which probes two runs actually used. -/
namespace SharedProbe.Rigidity
set_option autoImplicit false

abbrev Table (X : Type) := X → X → Bool

structure Iso {X Y : Type} (A : Table X) (B : Table Y) where
  send : X → Y
  back : Y → X
  left : ∀ x, back (send x) = x
  right : ∀ y, send (back y) = y
  keep : ∀ x p, B (send x) (send p) = A x p

variable {X Y Z : Type} {A : Table X} {B : Table Y} {C : Table Z}

def identity (A : Table X) : Iso A A :=
  ⟨id,id,fun _ => rfl,fun _ => rfl,fun _ _ => rfl⟩

def inverse (f : Iso A B) : Iso B A where
  send := f.back
  back := f.send
  left := f.right
  right := f.left
  keep := by intro x y; rw [← f.keep, f.right, f.right]

def chain (f : Iso A B) (g : Iso B C) : Iso A C where
  send x := g.send (f.send x)
  back z := f.back (g.back z)
  left := by intro x; rw [g.left, f.left]
  right := by intro z; rw [f.right, g.right]
  keep := by intro x y; rw [g.keep, f.keep]

def Rigid (A : Table X) := ∀ s : Iso A A, ∀ x, s.send x = x
def Fixed (A : Table X) (x : X) := ∀ s : Iso A A, s.send x = x
def UniqueMatch (A : Table X) (B : Table Y) :=
  ∀ f g : Iso A B, ∀ p, f.send p = g.send p

/-- One reference correspondence suffices to describe every possible match.
The same automorphism must work simultaneously for all probes. -/
theorem all_matches (f : Iso A B) (h : X → Y) :
    (∃ g : Iso A B, ∀ p, g.send p = h p) ↔
    ∃ s : Iso B B, ∀ p, s.send (f.send p) = h p := by
  constructor
  · rintro ⟨g,e⟩
    refine ⟨chain (inverse f) g, ?_⟩
    intro p
    change g.send (f.back (f.send p)) = h p
    rw [f.left, e]
  · rintro ⟨s,e⟩
    exact ⟨chain f s,e⟩

theorem orbit (f : Iso A B) (p : X) (y : Y) :
    (∃ g : Iso A B, g.send p = y) ↔ ∃ s : Iso B B, s.send (f.send p) = y := by
  constructor
  · rintro ⟨g,e⟩
    obtain ⟨s,k⟩ := (all_matches f g.send).mp ⟨g,fun _ => rfl⟩
    exact ⟨s,(k p).trans e⟩
  · rintro ⟨s,e⟩
    exact ⟨chain f s,e⟩

/-- Existence of one correspondence is essential to avoid vacuous uniqueness. -/
theorem unique_iff (f : Iso A B) : UniqueMatch A B ↔ Rigid B := by
  constructor
  · intro h s y
    have e : s.send (f.send (f.back y)) = f.send (f.back y) :=
      h (chain f s) f (f.back y)
    rwa [f.right] at e
  · intro h g k p
    obtain ⟨s,e⟩ := (orbit g p (k.send p)).mp ⟨k,rfl⟩
    exact (h s _).symm.trans e

/-- A query can be determined even when the correspondence is ambiguous. -/
theorem query_iff (f : Iso A B) (p : X) (q : Y → Z) :
    (∀ g : Iso A B, q (g.send p) = q (f.send p)) ↔
    ∀ s : Iso B B, q (s.send (f.send p)) = q (f.send p) := by
  constructor
  · exact fun h s => h (chain f s)
  · intro h g
    obtain ⟨s,e⟩ := (orbit f p (g.send p)).mp ⟨g,rfl⟩
    rw [← e, h]

def Separated (A : Table X) := ∀ x y, (∀ p, A x p = A y p) → x = y

def disagreement (f : Iso A B) (x : X) (y : Y) (p : X) :=
  xor (A x p) (B y (f.send p))

private theorem cancel (a b c : Bool) (h : xor a b = xor a c) : b = c := by
  cases a <;> cases b <;> cases c <;> first | rfl | contradiction

/-- For separated rows, uniqueness of a whole disagreement profile for x,y
is equivalent to the destination object y being fixed by all its symmetries. -/
theorem profile_iff (f : Iso A B) (sep : Separated B) (x : X) (y : Y) :
    (∀ g : Iso A B, ∀ p, disagreement g x y p = disagreement f x y p) ↔ Fixed B y := by
  constructor
  · intro h s
    apply sep
    intro z
    have e : B y (s.send (f.send (f.back (s.back z)))) = B y (f.send (f.back (s.back z))) :=
      cancel _ _ _ (h (chain f s) (f.back (s.back z)))
    rw [f.right, s.right] at e
    exact (congrArg (B (s.send y)) (s.right z).symm).trans
      ((s.keep y (s.back z)).trans e.symm)
  · intro h g p
    obtain ⟨s,e⟩ := (orbit f p (g.send p)).mp ⟨g,rfl⟩
    have k := s.keep y (f.send p)
    rw [h s, e] at k
    unfold disagreement
    rw [k]

/-- Distinct intrinsic signatures supply a positive rigidity certificate. -/
theorem rigid_of_signature (q : X → Z) (injective : ∀ x y, q x = q y → x = y)
    (invariant : ∀ s : Iso A A, ∀ x, q (s.send x) = q x) : Rigid A :=
  fun s x => injective _ _ (invariant s x)

def unequal : Table Bool := fun x y => x != y
def flip : Iso unequal unequal :=
  ⟨Bool.not,Bool.not,fun x => by cases x <;> rfl,fun x => by cases x <;> rfl,
   fun x y => by cases x <;> cases y <;> rfl⟩

/-- Both tables separate their rows. The two matches give opposite answers. -/
theorem inequality_example :
    Separated unequal ∧ ¬ UniqueMatch unequal unequal ∧
    disagreement (identity unequal) false false false = false ∧
    disagreement flip false false false = true := by
  refine ⟨?_,?_,rfl,rfl⟩
  · intro x y h
    have e := h false
    cases x <;> cases y <;> first | rfl | contradiction
  · intro h
    have e : false = true := h (identity unequal) flip false
    contradiction

end SharedProbe.Rigidity
#print axioms SharedProbe.Rigidity.all_matches
#print axioms SharedProbe.Rigidity.orbit
#print axioms SharedProbe.Rigidity.unique_iff
#print axioms SharedProbe.Rigidity.query_iff
#print axioms SharedProbe.Rigidity.profile_iff
#print axioms SharedProbe.Rigidity.rigid_of_signature
#print axioms SharedProbe.Rigidity.inequality_example
