import Std

/-! Two independent one-bit encoders and one fixed, unrestricted Boolean decoder.
The assumptions concern the computed relation. Neither a shared probe nor a
choice of sign convention is part of the factorization. -/
namespace SharedProbe.Ports
set_option autoImplicit false

variable {A : Type} {D : A → A → Bool} {L R : A → Bool} {f : Bool → Bool → Bool}

private theorem flip (x y : Bool) (h : x ≠ y) : y = !x := by
  cases x <;> cases y <;> first | rfl | contradiction

private theorem eitherBit (x a : Bool) : x = a ∨ x = !a := by
  cases x <;> cases a <;> first | exact Or.inl rfl | exact Or.inr rfl

private theorem reconstruct (a b : Bool)
    (aa : f a b = false) (ab : f a (!b) = true)
    (ba : f (!a) b = true) (bb : f (!a) (!b) = false) (u v : Bool) :
    f u v = xor (xor u v) (xor a b) := by
  rcases eitherBit u a with hu | hu <;> rcases eitherBit v b with hv | hv
  · rw [hu, hv, aa]; cases a <;> cases b <;> rfl
  · rw [hu, hv, ab]; cases a <;> cases b <;> rfl
  · rw [hu, hv, ba]; cases a <;> cases b <;> rfl
  · rw [hu, hv, bb]; cases a <;> cases b <;> rfl

private theorem align (x y k : Bool) (h : xor (xor x y) k = false) :
    y = xor x k := by
  cases x <;> cases y <;> cases k <;> first | rfl | contradiction

private theorem cancel (x y k : Bool) : xor (xor x (xor y k)) k = xor x y := by
  cases x <;> cases y <;> cases k <;> rfl

/-- A single positive edge forces the full decoder table. Its parity bit
selects XOR (false) or its complement (true). Both inputs induce one partition. -/
theorem classification (diag : ∀ x, D x x = false)
    (symm : ∀ x y, D x y = D y x) (edge : ∃ x y, D x y = true)
    (computes : ∀ x y, D x y = f (L x) (R y)) :
    ∃ k : Bool, (∀ x, R x = xor (L x) k) ∧
      (∀ u v, f u v = xor (xor u v) k) ∧
      (∀ x y, L x = L y ↔ R x = R y) ∧
      (∀ x y, D x y = xor (L x) (L y)) := by
  obtain ⟨a,b,h⟩ := edge
  have aa := (computes a a).symm.trans (diag a)
  have bb := (computes b b).symm.trans (diag b)
  have ab := (computes a b).symm.trans h
  have ba := (computes b a).symm.trans ((symm b a).trans h)
  have left : L b = !L a := flip _ _ (by
    intro e
    rw [← e] at ba
    exact Bool.false_ne_true (aa.symm.trans ba))
  have right : R b = !R a := flip _ _ (by
    intro e
    rw [← e] at ab
    exact Bool.false_ne_true (aa.symm.trans ab))
  rw [left] at ba bb
  rw [right] at ab bb
  have decode := reconstruct _ _ aa ab ba bb
  let k := xor (L a) (R a)
  have same (x : A) : R x = xor (L x) k :=
    align _ _ _ ((decode _ _).symm.trans ((computes x x).symm.trans (diag x)))
  refine ⟨k, same, decode, ?_, ?_⟩
  · intro x y
    rw [same x, same y]
    generalize L x = i, L y = j
    cases i <;> cases j <;> cases k <;> constructor <;> intro h <;> first | rfl | contradiction
  · intro x y
    rw [computes, decode, same y]
    exact cancel _ _ k

/-- When the encoders are actual probe columns, the offset is precisely
the comparison of the two probes. -/
theorem probe_offset (p q : A) (diag : ∀ x, D x x = false)
    (symm : ∀ x y, D x y = D y x) (edge : ∃ x y, D x y = true)
    (computes : ∀ x y, D x y = f (D x p) (D y q)) :
    (∀ x, D x q = xor (D x p) (D p q)) ∧
    (∀ u v, f u v = xor (xor u v) (D p q)) := by
  obtain ⟨k, same, decode, _, _⟩ := classification diag symm edge
    (L := fun x => D x p) (R := fun x => D x q) computes
  have h : D p q = k := by
    have e : D p q = xor (D p p) k := same p
    rw [diag] at e
    cases k <;> exact e
  rw [h]
  exact ⟨same, decode⟩

/-- Explicit separated carrier. The two different physical probes work
with the complemented decoder, and fail with uncorrected XOR. -/
theorem opposite_ports :
    false ≠ true ∧
    (∀ x y : Bool, xor x y = !(xor (xor x false) (xor y true))) ∧
    xor false false ≠ xor (xor false false) (xor false true) := by
  refine ⟨Bool.false_ne_true, ?_, Bool.false_ne_true⟩
  intro x y
  cases x <;> cases y <;> rfl

end SharedProbe.Ports
#print axioms SharedProbe.Ports.classification
#print axioms SharedProbe.Ports.probe_offset
#print axioms SharedProbe.Ports.opposite_ports
