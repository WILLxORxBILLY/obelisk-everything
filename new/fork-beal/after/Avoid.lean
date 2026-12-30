import Count

namespace Passage.Count
open ForkBeal Fintype
open scoped Classical
set_option autoImplicit false

variable {X I R Y U : Type} [Fintype X] [Fintype R] [Fintype Y] [Fintype U]
         {A : Bank X} {s n w : Nat}

/-- For a fixed record map, a failure has a forbidden word at each record.
    Even with arbitrary free choices of those words, failures must fit here. -/
theorem cover (Q : U → X → R) (fail : ∀ f : X → Y, ∃ p, ¬Full (Q p) f) :
    card Y ^ card X ≤ card U * card Y ^ card R * (card Y - 1) ^ card X := by
  let D := U × (R → Y)
  let options (p : D) (x : X) := {y : Y // y ≠ p.2 (Q p.1 x)}
  let emit : (Σ p : D, ∀ x : X, options p x) → (X → Y) :=
    fun t x => (t.2 x).val
  have onto : Function.Surjective emit := by
    intro f
    obtain ⟨p,h⟩ := fail f
    obtain ⟨d,m⟩ := not_not.mp ((noAvoid (Q p) f).not.mp h)
    exact ⟨⟨(p,d),fun x => ⟨f x,m x⟩⟩,rfl⟩
  have size (p : D) (x : X) : card (options p x) = card Y - 1 := by
    change card {y : Y // ¬ y = p.2 (Q p.1 x)} = _
    rw [card_subtype_compl]
    simp
  have h := card_le_of_surjective _ onto
  rw [card_fun,card_sigma] at h
  simpa only [card_pi,size,Finset.prod_const,Finset.card_univ,Finset.sum_const,
    smul_eq_mul,D,card_prod,card_fun] using h

def record (O : I → Wire X) (x : X) := fun i => O i x

omit [Fintype X] in
theorem pad {O : I → Wire X} (p : Can A n O) (h : n ≤ s) : Can A s O := by
  induction s,h using Nat.le_induction with
  | base => exact p
  | succ m _ ih =>
    apply Can.pay (.bit false) (.bit false)
    exact ih.sub id id (fun _ t => .raw (.inl t))

/-- One table, chosen before all programs and allowed omission decoders. -/
theorem hard [DecidableEq X] (V : List (Wire X))
    (gap : 2^budget (V.length+1) s w * card Y ^ (2^w) * (card Y - 1) ^ card X <
      card Y ^ card X) :
    ∃ f : X → Y, ∀ (O : Fin w → Wire X) (t : Nat), t ≤ s →
      Can (inputs V) t O → Full (record O) f := by
  let Q := fun p : Outputs (inputs V) s (Fin w) => record p.val
  by_contra no
  push Not at no
  have fail (f : X → Y) : ∃ p, ¬Full (Q p) f := by
    obtain ⟨O,t,le,c,h⟩ := no f
    exact ⟨⟨O,pad c le⟩,h⟩
  have e := cover (R:=Fin w → Bool) (Y:=Y) (X:=X) Q fail
  rw [card_fun,card_bool,card_fin] at e
  have u := panels (I:=Fin w) (s:=s) (start V)
  rw [card_fin] at u
  apply (not_lt_of_ge _) gap
  exact e.trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ u))

#print axioms cover
#print axioms pad
#print axioms hard
end Passage.Count
