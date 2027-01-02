import Std
set_option autoImplicit false
namespace Slow

-- A parity variable records reversal of an ordered triple.
theorem oddWalk {X : Type} (flip : X → X) (a b : X)
    (h : a = b) (g : a = flip b) : flip b = b := g.symm.trans h

-- Odd-parity equations on the four faces, including two repeated faces.
theorem faces (a b c : Bool) (h : xor (xor a b) (xor b c) = false) : a = c := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem gauge (u v w : Bool) (h : xor (xor u v) w = false) : v = xor u w := by
  cases u <;> cases v <;> cases w <;> simp_all

theorem rankPlane (image kernel : Nat) (h : image + kernel ≤ 4) (e : 1 ≤ kernel) :
    image ≤ 3 := by omega

theorem support (m : Nat) (h : 2 ≤ m) : 8 ≤ 4*m := by omega

theorem rowBound (n : Nat) (h : n ≤ 5) : 204 + n*24 < 540 := by omega

theorem survival (r losses d : Nat) (h : r + losses ≥ 84) (e : losses ≤ 3)
    (le : r ≤ d) (budget : d ≤ 50) : False := by omega

theorem onlyBlind (a b : Bool) (h : (if a then 1 else 0) + (if b then 50 else 0) ≤ (50 : Nat))
    (hb : b = true) : a = false := by
  subst b
  cases a <;> simp_all

-- Local braid acting on a common sign line forces the signs to agree.
theorem braidSign (a b : Bool)
    (h : xor a (xor b a) = xor b (xor a b)) : a = b := by
  cases a <;> cases b <;> simp_all

-- Finite elimination stage uses only rank bounds on nested kernels.
theorem survives (r tested stronger : Nat)
    (lo : r ≤ tested) (inc : tested ≤ stronger) (hi : stronger ≤ r) : tested = stronger := by omega

theorem cut (n k : Nat) (rank : 50 ≤ n + k) (rel : k ≤ 6) : 44 ≤ n := by omega

variable {S V : Type}
theorem propagate (act : S → S) (u : V → S) (x y : V)
    (w : S → S) (law : ∀ z, act (u z) = w (u z)) (h : act (u x) = u y) :
    w (u x) = u y := (law x).symm.trans h

-- A private discrepancy cannot be detected after an equal intermediate readout.
theorem invisible {W : Type} (m : V → S) (branch : S → W) (x y : V)
    (e : m x = m y) : branch (m x) = branch (m y) := congrArg branch e

#print axioms oddWalk
#print axioms faces
#print axioms gauge
#print axioms rankPlane
#print axioms support
#print axioms rowBound
#print axioms survival
#print axioms onlyBlind
#print axioms braidSign
#print axioms survives
#print axioms cut
#print axioms propagate
#print axioms invisible
end Slow
