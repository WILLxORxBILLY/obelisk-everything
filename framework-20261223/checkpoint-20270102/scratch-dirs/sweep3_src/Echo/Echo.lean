import Std

/-!
Four sequential answers and repeatability suffice to recover the static
pair and a two-step return. No names, operations or symmetry of the states
are assumed. Only the transition for the first question is constrained.
-/
set_option autoImplicit false
namespace ChangeQuestion.Echo
open Function

variable {P Q : Type}

/-- A cardinality bound with no chosen coordinates on the states. -/
def AtMostFour (S : Type) : Prop :=
  ∀ p q r s t : S, p = q ∨ p = r ∨ p = s ∨ p = t ∨ q = r ∨
    q = s ∨ q = t ∨ r = s ∨ r = t ∨ s = t

theorem small_of_cover {e : Bool × Bool → P} (cover : Surjective e) : AtMostFour P := by
  have four : AtMostFour (Bool × Bool) := by
    simp only [AtMostFour, Prod.forall]
    decide +kernel
  intro p q r s t
  obtain ⟨a,rfl⟩ := cover p
  obtain ⟨b,rfl⟩ := cover q
  obtain ⟨c,rfl⟩ := cover r
  obtain ⟨d,rfl⟩ := cover s
  obtain ⟨f,rfl⟩ := cover t
  have bound := four a b c d f
  grind

theorem injective_of_onto (small : AtMostFour P) {f : P → Bool × Bool}
    (full : Surjective f) : Injective f := by
  intro p q eq
  obtain ⟨u,v,h⟩ : ∃ u v, f p = (u,v) := ⟨_,_,rfl⟩
  obtain ⟨r,hr⟩ := full (!u,v)
  obtain ⟨s,hs⟩ := full (u,!v)
  obtain ⟨t,ht⟩ := full (!u,!v)
  have bound := small p q r s t
  grind

variable (a : Q → P → Bool) (F : Q → P → P) (x y : Q)

def staticPair (p : P) := (a x p, a y p)
def sequential (p : P) := (a x p, a y (F x p))

private theorem two_steps (u v w : Bool) (uv : u ≠ v) (vw : v ≠ w) : u = w := by
  cases u <;> cases v <;> cases w <;> first | rfl | contradiction

/-- The first question may disturb the second. Asking it twice must
restore the entire state if the four ordered answer pairs are attainable. -/
theorem echo (small : AtMostFour P) (repeatable : ∀ p, a x (F x p) = a x p)
    (full : Surjective (sequential a F x y)) :
    Injective (sequential a F x y) ∧
    Surjective (staticPair a x y) ∧ Injective (staticPair a x y) ∧
    ∀ p, F x (F x p) = p := by
  have factor (p : P) : staticPair a x y (F x p) = sequential a F x y p := by
    simp only [staticPair, sequential, repeatable]
  have seqInj := injective_of_onto small full
  have statOnto : Surjective (staticPair a x y) := by
    intro pair
    obtain ⟨p,hp⟩ := full pair
    exact ⟨F x p, (factor p).trans hp⟩
  have statInj := injective_of_onto small statOnto
  have update : Injective (F x) := by
    intro p q eq
    apply seqInj
    rw [← factor, ← factor, eq]
  refine ⟨seqInj, statOnto, statInj, ?_⟩
  intro p
  by_cases e : a y (F x p) = a y p
  · have fix : F x p = p := statInj (Prod.ext (repeatable p) e)
    rw [fix, fix]
  have changed : a y (F x (F x p)) ≠ a y (F x p) := by
    intro same
    have fix : F x (F x p) = F x p := statInj (Prod.ext (repeatable _) same)
    exact e (congrArg (a y) (update fix))
  exact statInj (Prod.ext ((repeatable _).trans (repeatable p)) (two_steps _ _ _ changed e))

private theorem parity_step (u v w i j k : Bool)
    (xy : u = i → v = j → False) (xz : u = i → w = k → False)
    (yz : v = j → w = k → False) (same : u = i ∨ v = j) :
    xor (xor u v) w = xor (xor i j) k := by
  revert u v w i j k
  decide +kernel

/-- If every pair of three static questions realizes all four answers,
the third question is XOR of the first two or its complement. The value
on the state answering no to both first questions selects the polarity. -/
theorem third (z : Q) (small : AtMostFour P)
    (xy : Surjective (staticPair a x y)) (xz : Surjective (staticPair a x z))
    (yz : Surjective (staticPair a y z)) :
    ∃ b : Bool, ∀ p, a z p = xor (xor (a x p) (a y p)) b := by
  have left := injective_of_onto small xy
  have mid := injective_of_onto small xz
  have right := injective_of_onto small yz
  let parity (p : P) := xor (xor (a x p) (a y p)) (a z p)
  have step (p q : P) (same : a x p = a x q ∨ a y p = a y q) : parity p = parity q := by
    by_cases e : p = q
    · rw [e]
    exact parity_step _ _ _ _ _ _ (fun u v => e (left (Prod.ext u v)))
      (fun u w => e (mid (Prod.ext u w))) (fun v w => e (right (Prod.ext v w))) same
  obtain ⟨o,ho⟩ := xy (false,false)
  refine ⟨a z o, ?_⟩
  intro p
  obtain ⟨q,hq⟩ := xy (a x p,false)
  simp only [staticPair, Prod.mk.injEq] at ho hq
  have path := (step p q (.inl hq.1.symm)).trans (step q o (.inr (hq.2.trans ho.2.symm)))
  simp only [parity, ho.1, ho.2, Bool.false_xor] at path
  rw [← path]
  cases xor (a x p) (a y p) <;> cases a z p <;> rfl

end ChangeQuestion.Echo

#print axioms ChangeQuestion.Echo.small_of_cover
#print axioms ChangeQuestion.Echo.injective_of_onto
#print axioms ChangeQuestion.Echo.echo
#print axioms ChangeQuestion.Echo.third
