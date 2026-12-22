import Mathlib.Logic.Equiv.Basic

/-!
A relation, a comparison and four predicates. A permutation here is a renaming.
Variables carry no metric, probability, order, propagation or physical action.
-/
namespace Otherness
open Equiv

variable {A B : Type}

/-- With symmetry and irreflexivity, co-transitivity is exactly the condition
under which "not other" is an equivalence relation. -/
theorem quotient_condition (D : A → A → Prop) (irr : ∀ a, ¬ D a a)
    (symm : ∀ a b, D a b → D b a) :
    Equivalence (fun a b => ¬ D a b) ↔
      ∀ a b c, D a c → D a b ∨ D b c := by
  classical
  constructor
  · intro h a b c hac
    by_cases hab : D a b
    · exact Or.inl hab
    · exact Or.inr (Classical.byContradiction fun hbc => h.trans hab hbc hac)
  · intro h
    exact ⟨irr, fun {a b} hab hba => hab (symm b a hba),
      fun {a b c} hab hbc hac => (h a b c hac).elim hab hbc⟩

/-- A common other is a static incidence condition. -/
def common (D : A → A → Prop) (a b : A) : Prop := ∃ u, D a u ∧ D b u

/-- The existence of a partner is an extra assumption. With no two distinct
points sharing a partner, symmetry then forces uniqueness. -/
theorem matching_iff (D : A → A → Prop) (symm : ∀ a b, D a b → D b a) :
    (∀ a b, common D a b ↔ a = b) ↔ (∀ a, ∃! b, D a b) := by
  constructor
  · intro h a
    obtain ⟨b, hab, _⟩ := (h a a).mpr rfl
    exact ⟨b, hab, fun c hc => (h c b).mp ⟨a, symm a c hc, symm a b hab⟩⟩
  · intro h a b
    constructor
    · rintro ⟨c,hac,hbc⟩
      exact (h c).unique (symm a c hac) (symm b c hbc)
    · rintro rfl
      obtain ⟨c,hc,_⟩ := h a
      exact ⟨c,hc,hc⟩

theorem match_involutive (D : A → A → Prop) (symm : ∀ a b, D a b → D b a)
    (s : A → A) (graph : ∀ a b, D a b ↔ s a = b) (a : A) : s (s a) = a :=
  (graph (s a) a).mp (symm a (s a) ((graph a (s a)).mpr rfl))

/-- Here otherness means inequality. "Unique other" is stronger than inequality. -/
theorem two_iff (a b : A) (hab : a ≠ b) :
    (∀ x : A, ∃! y, x ≠ y) ↔ (∀ x, x = a ∨ x = b) := by
  constructor
  · intro h x
    by_cases hxa : x = a
    · exact Or.inl hxa
    · exact Or.inr ((h a).unique (Ne.symm hxa) hab)
  · intro h x
    rcases h x with ha | hb
    · subst x
      exact ⟨b,hab, fun y hy => (h y).resolve_left (Ne.symm hy)⟩
    · subst x
      exact ⟨a,Ne.symm hab, fun y hy => (h y).resolve_right (Ne.symm hy)⟩

/-- If a third distinct value exists, every pair has a common other. -/
theorem three_full (a b c : A) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (x y : A) :
    common (fun u v => u ≠ v) x y := by
  classical
  by_cases xa : x = a
  · subst x
    by_cases yb : y = b
    · subst y; exact ⟨c, ac, bc⟩
    · exact ⟨b, ab, yb⟩
  · by_cases ya : y = a
    · subst y
      by_cases xb : x = b
      · subst x; exact ⟨c, bc, ac⟩
      · exact ⟨b, xb, ab⟩
    · exact ⟨a, xa, ya⟩

/-- If every name is exchangeable, no invariant unary statistic sees a distinction. -/
theorem unary_constant (f : A → B) (inv : ∀ (e : Perm A) x, f (e x) = f x)
    (x y : A) : f x = f y := by
  classical
  simpa using inv (swap x y) y

def neutral (f : A → A → B) : Prop := ∀ (e : Perm A) x y, f (e x) (e y) = f x y

/-- No strict orientation can be recovered by a name-invariant binary rule. -/
theorem mirror (f : A → A → B) (inv : neutral f) (x y : A) :
    f x y = f y x := by
  classical
  simpa using inv (swap x y) y x

theorem no_direction (R : A → A → Prop) (inv : neutral R)
    (asymm : ∀ x y, R x y → ¬ R y x) (x y : A) : ¬ R x y :=
  fun h => asymm x y h ((mirror R inv x y).mp h)

/-- Any two ordered unequal pairs have the same value under a neutral rule. -/
theorem unequal_constant (f : A → A → B) (inv : neutral f)
    {a b x y : A} (ab : a ≠ b) (xy : x ≠ y) : f x y = f a b := by
  classical
  have h₁ := inv (swap a x) a b
  rw [swap_apply_left] at h₁
  have hne : x ≠ swap a x b := by
    have hs := (swap a x).injective.ne ab
    rw [swap_apply_left] at hs
    exact hs
  have h₂ := inv (swap (swap a x b) y) x (swap a x b)
  rw [swap_apply_of_ne_of_ne hne xy, swap_apply_left] at h₂
  exact h₂.trans h₁

open Classical in
noncomputable def interpret (p : B × B) (x y : A) : B := if x = y then p.1 else p.2

theorem interpret_neutral (p : B × B) : neutral (A := A) (interpret p) := by
  classical
  intro e x y
  simp [interpret, e.injective.eq_iff]

/-- No choice of two labels in A is retained. For any output type B, the whole
space of neutral binary rules is exactly two values of B, uniquely. -/
theorem pair_classification {a b : A} (ab : a ≠ b) (f : A → A → B) :
    neutral f ↔ ∃! p : B × B, f = interpret p := by
  classical
  constructor
  · intro inv
    refine ⟨(f a a, f a b), ?_, ?_⟩
    · funext x y
      by_cases h : x = y
      · subst y
        have ht := unary_constant (fun z => f z z) (fun e z => inv e z z) x a
        simpa [interpret] using ht
      · simpa [interpret, h] using unequal_constant f inv ab h
    · intro q hq
      rw [hq]
      simp [interpret, ab]
  · rintro ⟨q,rfl,_⟩
    exact interpret_neutral q

/-- A label-free selector of "the other", if total, forces uniqueness.
Even an infinite collection with no extra structure has no such selector. -/
theorem selector_rigid (s : A → A) (apart : ∀ x, x ≠ s x)
    (natural : ∀ (e : Perm A) x, s (e x) = e (s x)) (x y : A) (h : x ≠ y) :
    s x = y := by
  classical
  have he := natural (swap (s x) y) x
  rw [swap_apply_of_ne_of_ne (apart x) h, swap_apply_left] at he
  exact he

/-- Equivalent answers capture exactly the least sufficient distinction for
any family of specified predicates. A statement about factorization only. -/
theorem exact_classes {Q V : Type} (f : A → Q → V) (code : A → B) :
    (∀ x y, code x = code y → f x = f y) ↔
    ∃ decode : {v : B // ∃ z, code z = v} → Q → V, ∀ x, decode ⟨code x, x, rfl⟩ = f x := by
  classical
  constructor
  · intro h
    refine ⟨fun r => f (Classical.choose r.property), fun x => ?_⟩
    exact h _ _ (Classical.choose_spec (show ∃ z, code z = code x from ⟨x,rfl⟩))
  · rintro ⟨d,hd⟩ x y he
    rw [← hd x, ← hd y]
    exact congrArg d (Subtype.ext he)

end Otherness
#print axioms Otherness.quotient_condition
#print axioms Otherness.matching_iff
#print axioms Otherness.match_involutive
#print axioms Otherness.two_iff
#print axioms Otherness.three_full
#print axioms Otherness.unary_constant
#print axioms Otherness.mirror
#print axioms Otherness.no_direction
#print axioms Otherness.unequal_constant
#print axioms Otherness.interpret_neutral
#print axioms Otherness.pair_classification
#print axioms Otherness.selector_rigid
#print axioms Otherness.exact_classes
