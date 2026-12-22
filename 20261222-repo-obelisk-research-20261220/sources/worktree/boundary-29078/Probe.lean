import Obelisk.Readings.BinaryRigidity
open Obelisk.Readings.BinaryRigidity
open Obelisk.Readings.BinaryRigidity.BinarySpace
namespace Emergence
variable {V : Type} [BinarySpace V] {B : V → V → Bool}
def prod (B : V → V → Bool) (a x : V) : V := if B x a then x+a else 0
def residual (B : V → V → Bool) (a x : V) := turn B a x + prod B a x
theorem invol (h : Pairing B) (a x : V) : turn B a (turn B a x) = x := by
  unfold turn
  cases he : B x a
  · simp [he]
  · simp [he,h.first,h.alt,assoc,twice,right]
theorem recover (h : Pairing B) (a x : V) :
    turn B a (residual B a x + prod B a x) = x := by
  rw [residual,assoc,twice,right,invol h]
theorem must (h : Pairing B) (a : V) {W : Type} (w : V → W)
    (dec : ∀ x y, prod B a x = prod B a y → w x = w y → x=y)
    (x y : V) (hx : B x a = false) (hy : B y a = false) (e : w x = w y) : x=y := by
  have _ := h.alt a
  exact dec x y (by simp [prod,hx,hy]) e
inductive Expr (I : Type)
  | leaf (i : I)
  | add (a x : Expr I)
  | act (a x : Expr I)
  | emit (a x : Expr I)
variable {I : Type}
def eval (B : V → V → Bool) (f : I → V) : Expr I → V
  | .leaf i => f i
  | .add a x => eval B f a + eval B f x
  | .act a x => turn B (eval B f a) (eval B f x)
  | .emit a x => prod B (eval B f a) (eval B f x)
theorem closed (h : Pairing B) (d : V) (f : I → V) (hf : ∀ i, B (f i) d = false)
    (e : Expr I) : B (eval B f e) d = false := by
  induction e with
  | leaf i => exact hf i
  | add a x ha hx => simp [eval,h.first,ha,hx]
  | act a x ha hx => simp only [eval,turn]; split <;> simp [h.first,ha,hx]
  | emit a x ha hx => simp only [eval,prod]; split <;> simp [h.first,ha,hx,zero h]
theorem hidden (h : Pairing B) (d x : V) (f : I → V) (hf : ∀ i, B (f i) d = false)
    (e : Expr I) : B (eval B f e) (x+d) = B (eval B f e) x := by
  rw [h.second,closed h d f hf];simp
theorem unavoidable {X R T W : Type} (r : X → R) (t : X → T) (w : X → W)
    (ok : ∃ decode : {z // ∃ x, (r x,w x) = z} → T,
      ∀ x, decode ⟨(r x,w x),x,rfl⟩ = t x) (x y : X) (same : r x = r y)
    (diff : t x ≠ t y) : w x ≠ w y := by
  intro e
  exact diff ((Obelisk.recovery_iff_constant_on_fibres (fun x => (r x,w x)) t).mp ok x y
    (Prod.ext same e))
#print axioms invol
#print axioms recover
#print axioms must
#print axioms closed
#print axioms hidden
#print axioms unavoidable
end Emergence
