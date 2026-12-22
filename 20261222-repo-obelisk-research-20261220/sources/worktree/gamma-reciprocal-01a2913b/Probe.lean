import Obelisk
import Obelisk.Readings.Reciprocity
set_option autoImplicit false
namespace ReciprocalStudy
variable {X C Z A : Type}
variable (E : X → X → Prop) (z : X → Z) (u : Z → Z)
def follows (f : X → X) := ∀ x, E x (f x)
def advances := ∀ x y, E x y → z y = u (z x)
def times (f : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => f (times f n x)
theorem blind (h : advances E z u) (f g : X → X)
    (hf : follows E f) (hg : follows E g) (n : Nat) (x : X) :
    z (times f n x) = z (times g n x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [times, times,
        h _ _ (hf _), h _ _ (hg _), ih]
-- Simultaneous composition and decoding commute for every class action.
theorem paired (h : advances E z u) (c : X → C) (f : X → X) (hf : follows E f)
    (v : C → C) (k : ∀ x, c (f x) = v (c x))
    (dec : C → Z → X) (decode : ∀ x, dec (c x) (z x) = x) (x : X) :
    dec (v (c x)) (u (z x)) = f x := by
  rw [← k x, ← h _ _ (hf x),decode]
open Obelisk.Readings.Reciprocity.Arrow
theorem permanentLoss (f : X → X) (x y : X) (e : f x = f y) (n : x ≠ y)
    (r : X → A) : ¬ Rec (fun t => r (f t)) id := by
  apply permanent f id r
  intro w
  exact n ((Obelisk.recovery_iff_constant_on_fibres f id).mp w x y e)
-- A three-source arrival cannot be decoded with two auxiliary values.
theorem price (f : X → X) (a : Fin 3 → X) (same : ∀ i j, f (a i) = f (a j))
    (dist : Inj a) {m : Nat} (aux : X → Fin m)
    (ok : Rec (fun x => (f x,aux x)) id) : 3 ≤ m :=
  floor f id a same dist aux ok
-- If a controller consults just one bit which updates by itself,
-- determinate opposite answers after an odd rotation force toggling.
theorem oddPair (b : Z → Bool) (s : Bool → Bool)
    (step : ∀ x, b (u x) = s (b x))
    (x : Z) (p : b x = true) (q : b (u x) = false)
    (y : Z) (r : b y = false) (t : b (u y) = false)
    (ret : u (u (u (u x))) = x) : False := by
  rw [step,p] at q
  rw [step,r] at t
  have a := congrArg b ret
  simp only [step,p,q,t] at a
  exact Bool.noConfusion a
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms blind
#print axioms paired
#print axioms permanentLoss
#print axioms price
#print axioms oddPair
end ReciprocalStudy
