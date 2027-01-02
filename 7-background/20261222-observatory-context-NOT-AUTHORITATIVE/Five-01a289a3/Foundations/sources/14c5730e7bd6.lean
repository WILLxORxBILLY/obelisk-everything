import Orders

namespace OneRun
open TwistStudy.Circuit
open TwistStudy.Circuit.Op

-- 0,1 subalphabet. The four inputs in order are low, high, pivot, zero-site.
def bit (b : Bool) : V := if b then 1 else 0
def low (l h p : Bool) : Bool := l ^^ (h && !p)
def code (l h p : Bool) : Bool := h ^^ (p && low l h p)
-- xry: low ^= high * unit. xrd: low ^= high * pivot.
-- rxd: high ^= updatedLow * pivot.
theorem actual_writes : ∀ l h p : Bool,
    play [xry,xrd,rxd] (bit l,bit h,bit p,1) =
      (bit (low l h p),bit (code l h p),bit p,1) := by decide +kernel

abbrev valid (l h p : Bool) : Prop :=
  (p = true → l = h) ∧ (p = false → ¬ (l = true ∧ h = true))

theorem projection : ∀ l h p : Bool, valid l h p →
    low l h p = (l || h) ∧ code l h p = (h && !p) := by decide +kernel

theorem decoder : ∀ l h p a : Bool, valid l h p →
    (if a then h else l) = (low l h p && (p || (a == code l h p))) := by decide +kernel

theorem reverse_gate : ∀ l h p : Bool,
    play [rxd,xrd,xry] (bit (low l h p),bit (code l h p),bit p,1) =
      (bit l,bit h,bit p,1) := by decide +kernel

-- Uniform finite-dimensional proof, with XOR closure written for one head and its tail.
def Closed {T : Type} (add : T → T → T) (w : Bool → T → Bool) : Prop :=
  ∀ i j x y, w i x = true → w j y = true → w (i ^^ j) (add x y) = true

theorem slice {T : Type} (add : T → T → T) (z : T)
    (right : ∀ x, add x z = x) (cancel : ∀ x, add x x = z)
    (w : Bool → T → Bool) (hw : Closed add w) (t : T) :
    valid (w false t) (w true t) (w true z) := by
  constructor
  · intro p
    have f := fun i => fun (h : w i t = true) => hw i true t z h p
    have a := f false
    have b := f true
    rw [right] at a b
    change (w false t = true → w true t = true) at a
    change (w true t = true → w false t = true) at b
    exact Bool.eq_iff_iff.mpr ⟨a,b⟩
  · rintro p ⟨l,h⟩
    have c := hw false true t t l h
    rw [cancel] at c
    exact Bool.noConfusion (p.symm.trans c)

theorem closed_next {T : Type} (add : T → T → T)
    (w : Bool → T → Bool) (hw : Closed add w) (x y : T)
    (hx : (w false x || w true x) = true) (hy : (w false y || w true y) = true) :
    (w false (add x y) || w true (add x y)) = true := by
  rw [Bool.or_eq_true] at hx hy ⊢
  rcases hx with a|a <;> rcases hy with b|b
  · exact Or.inl (hw false false x y a b)
  · exact Or.inr (hw false true x y a b)
  · exact Or.inr (hw true false x y a b)
  · exact Or.inl (hw true true x y a b)

#print axioms actual_writes
#print axioms reverse_gate
#print axioms projection
#print axioms decoder
#print axioms slice
#print axioms closed_next
end OneRun

namespace OneRun
-- A blind first merge cannot be repaired by arbitrary downstream computation.
theorem blind {X Y Z : Type} (merge : X → Y) (future : Y → Z) (decode : Z → X)
    (x y : X) (different : x ≠ y) (same : merge x = merge y) :
    ¬ (∀ u, decode (future (merge u)) = u) := by
  intro h
  exact different ((h x).symm.trans ((congrArg (fun v => decode (future v)) same).trans (h y)))
#print axioms blind
end OneRun

namespace OneRun
open TwistStudy.Circuit
theorem product_write : ∀ a b c : Bool, ∀ y : V,
    step (bit a, bit b, bit c, y) Op.xrd =
      (bit (a ^^ (b && c)),bit b,bit c,y) := by decide +kernel

theorem borrowed : ∀ t u p q : Bool,
    ((t ^^ (u && q)) ^^ ((u ^^ p) && q)) = (t ^^ (p && q)) := by decide +kernel
#print axioms product_write
#print axioms borrowed
end OneRun
