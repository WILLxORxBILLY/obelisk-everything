import Terms

/-! A comparison table, possible joint settings, and the answers to a
composite test are different data. All sharing conditions are explicit. -/
namespace SharedProbe
open Recursive
set_option autoImplicit false
variable {A : Type} {D : A → A → Bool}

/-- One endpoint already witnesses the mathematical difference. -/
theorem witness (zero : Diag D) {a b : A} (edge : D a b = true) :
    ∃ t, D a t ≠ D b t := by
  exact ⟨b, by rw [edge,zero]; decide⟩

def twin (D : A → A → Bool) (p q : A) := ∀ x, D x p = D x q
def full (S : A → A → Prop) :=
  (∀ p, ∃ q, S p q) ∧ (∀ q, ∃ p, S p q)
def neutral (S : A → A → Prop) :=
  ∀ f : A → A, Function.Injective f → ∀ p q, S (f p) (f q) ↔ S p q
def canShare (D : A → A → Bool) (S : A → A → Prop) :=
  ∃ p q, S p q ∧ twin D p q

/-- Keep D fixed, allow every probe on either side, and respect every
renaming. Even access to one pair of matching profiles can differ. -/
theorem independent (zero : Diag D) {a b : A} (edge : D a b = true)
    (sep : ∀ p q, twin D p q → p = q) :
    ∃ S T : A → A → Prop, full S ∧ full T ∧ neutral S ∧ neutral T ∧
      canShare D S ∧ ¬ canShare D T := by
  have h : a ≠ b := by intro e; subst b; rw [zero] at edge; contradiction
  have away (p : A) : ∃ q, p ≠ q := by
    by_cases e : p = a
    · exact ⟨b,e.symm ▸ h⟩
    · exact ⟨a,e⟩
  refine ⟨Eq,Ne,⟨fun p => ⟨p,rfl⟩,fun p => ⟨p,rfl⟩⟩,
    ⟨away,?_⟩,?_,?_,⟨a,a,rfl,fun _ => rfl⟩,?_⟩
  · intro q
    obtain ⟨p,hp⟩ := away q
    exact ⟨p,Ne.symm hp⟩
  · exact fun f hf _ _ => ⟨fun e => hf e, congrArg f⟩
  · exact fun f hf _ _ => ⟨fun ne e => ne (congrArg f e),fun ne e => ne (hf e)⟩
  · rintro ⟨p,q,hpq,h'⟩
    exact hpq (sep _ _ h')

/-- One test per side. p and q are unrelated parameters. -/
def cross (D : A → A → Bool) (p q x y : A) := xor (D x p) (D y q)

/-- The diagonal test is logically equivalent to matching profiles.
It would be circular to assume it as evidence of physical access. -/
theorem diagonal_iff (D : A → A → Bool) (p q : A) :
    Diag (cross D p q) ↔ twin D p q := by
  have bit (i j : Bool) : xor i j = false ↔ i = j := by cases i <;> cases j <;> decide
  exact ⟨fun h x => (bit _ _).mp (h x),fun h x => (bit _ _).mpr (h x)⟩

/-- Swapping the two questions with both probe positions fixed forces
the two columns to agree everywhere or disagree everywhere. -/
theorem reciprocity (D : A → A → Bool) (p q : A) :
    Sym (cross D p q) ↔ twin D p q ∨ ∀ x, D x p ≠ D x q := by
  have bit (i j k l : Bool) : xor i l = xor k j ↔ (i = j ↔ k = l) := by
    cases i <;> cases j <;> cases k <;> cases l <;> decide
  constructor
  · intro h
    have e (x : A) := (bit _ _ _ _).mp (h x p)
    by_cases z : D p p = D p q
    · exact .inl (fun x => (e x).mpr z)
    · exact .inr (fun x hx => z ((e x).mp hx))
  · rintro (h|h) x y
    · exact (bit _ _ _ _).mpr ⟨fun _ => h y, fun _ => h x⟩
    · exact (bit _ _ _ _).mpr ⟨fun hx => (h x hx).elim,fun hy => (h y hy).elim⟩

theorem aligned_of_agreement {p q : A} (sym : Sym (cross D p q))
    (agree : ∃ z, D z p = D z q) : twin D p q := by
  obtain ⟨z,hz⟩ := agree
  exact ((reciprocity _ _ _).mp sym).resolve_right (fun h => h z hz)

/-- Take ordinary otherness on two objects. Opposite probes give a
symmetric derived test, so symmetry of the derived test alone is weaker. -/
theorem opposite :
    Sym (cross xor false true) ∧ ¬twin xor false true ∧ ¬Diag (cross xor false true) := by
  unfold Sym Diag twin
  decide

/-- Even on two objects, two joint sources expose identical complete
one-sided response lists up to a permutation, for every question,
while every paired output bit is reversed. -/
theorem swapped :
    (∀ y : Bool, [xor y false,xor y true].Perm [xor y true,xor y false]) ∧
    ∀ x y t : Bool, cross xor t (!t) x y = !(cross xor t t x y) := by
  refine ⟨fun y => List.Perm.swap _ _ [],?_⟩
  decide
end SharedProbe
#print axioms SharedProbe.witness
#print axioms SharedProbe.independent
#print axioms SharedProbe.diagonal_iff
#print axioms SharedProbe.reciprocity
#print axioms SharedProbe.aligned_of_agreement
#print axioms SharedProbe.opposite
#print axioms SharedProbe.swapped
