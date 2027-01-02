import Std
namespace Temporal

-- Work on dual vectors. "proj (A x) = x" produces a left fixed vector
-- of the correction term. The actual invertible cut separates these inputs.
theorem cutInjects {V W : Type} (proj A : V → V) (actual err : V → W)
    (add : V → V → V) (zero : V) (cancel : ∀ v, add v v = zero)
    (mix : W → V → W) (neutral : ∀ w, mix w zero = w)
    (cut : ∀ v, actual v = mix (err v) (add v (proj (A v))))
    (inj : ∀ x y, actual x = actual y → x = y)
    (x y : V) (hx : proj (A x) = x) (hy : proj (A y) = y)
    (eq : err x = err y) : x = y := by
  apply inj
  rw [cut x, cut y, hx, hy, cancel, cancel, neutral, neutral, eq]

-- Simultaneous column outside two hyperplanes. If neither input works
-- directly then their sum does.
theorem twoForms {V : Type} (add : V → V → V) (f g : V → Bool)
    (linF : ∀ u v, f (add u v) = (f u ^^ f v))
    (linG : ∀ u v, g (add u v) = (g u ^^ g v))
    (x y : V) (hx : f x = true) (hy : g y = true) :
    ∃ v, f v = true ∧ g v = true := by
  cases a : g x with
  | true => exact ⟨x,hx,a⟩
  | false =>
    cases b : f y with
    | true => exact ⟨y,b,hy⟩
    | false =>
      exact ⟨add x y, by rw [linF,hx,b]; rfl, by rw [linG,a,hy]; rfl⟩

theorem room (t a j c : Nat) (small : a ≤ t) (early : j < t)
    (few : c < t) : a+j-j < 2*t+1-c ∧ a+j+1 < 2*t+1 := by omega

theorem protect (t a overlap : Nat) (large : t < a)
    (general : overlap ≤ (a+(t+1))-(2*t+1)) : a ≥ overlap+t := by omega

theorem pairRoom (t i e : Nat) (step : i < t/2) (few : e < t/2) :
    1+2*i+1 ≤ t ∧ 1+2*i+2 ≤ 2*t+1-e ∧ 1+2*i+3 ≤ 2*t+1 := by omega

theorem avoids (n a b c : Nat) (smallA : 2*a ≤ n)
    (smallB : 4*b ≤ n) (smallC : 8*c ≤ n) (pos : 0 < n) :
    a+b+c < n := by omega

theorem price (t k m r : Nat) (size : k = 2*t+1)
    (edges : m+1 = 2*(k+1)+(t+1)+4*(k+1)+k)
    (dim : r = 2*k+1) :
    m = 15*t+13 ∧ r = 4*t+3 ∧
    15*(2*(t/2))+28 ≥ m ∧ 4*(2*(t/2))+7 ≥ r := by omega

#print axioms cutInjects
#print axioms twoForms
#print axioms room
#print axioms protect
#print axioms pairRoom
#print axioms avoids
#print axioms price
end Temporal
