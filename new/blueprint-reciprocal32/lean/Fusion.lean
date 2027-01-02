import Std
namespace Fusion
-- A displacement function fixed under one odd step is constant on the request ring.
theorem oddReach : ∀ i j s : Fin 8, s.val % 2 = 1 →
    ∃ k : Fin 8, (i.val + k.val * s.val) % 8 = j.val := by decide +kernel

theorem rigid {X : Type} (f : Nat → X) (s : Fin 8) (odd : s.val % 2 = 1)
    (per : ∀ x, f x = f (x % 8)) (inv : ∀ x, f (x + s.val) = f x) :
    ∀ i j : Fin 8, f i.val = f j.val := by
  intro i j
  have step : ∀ k : Nat, f (i.val + k * s.val) = f i.val := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [Nat.succ_mul, ← Nat.add_assoc, inv, ih]
  obtain ⟨k, hk⟩ := oddReach i j s odd
  calc
    _ = f (i.val + k.val * s.val) := (step _).symm
    _ = f ((i.val + k.val * s.val) % 8) := per _
    _ = _ := by rw [hk]

-- Any two offsets presenting the same phase have the same displacement modulo d.
theorem displacement (g : Nat → Nat) (s d : Nat)
    (transport : ∀ j, (g (j+s)) % d = (g j + s) % d) :
    ∀ j, (g (j+s) + d * (j+s) + 8 - (j+s)) % d =
           (g j + d * j + 8 - j) % d := by
  intro j
  by_cases zd : d = 0
  · subst d
    have h : g (j+s) = g j + s := by simpa using transport j
    simp [h]
    omega
  have hh : ∀ n x, (x + d * n + 8 - n) % d = ((x % d) + d * n + 8 - n) % d := by
    intro n x
    have le : n ≤ d * n := by simpa using Nat.mul_le_mul_right n (show 1 ≤ d by omega)
    rw [Nat.add_assoc, Nat.add_sub_assoc (by omega : n ≤ d*n + 8), Nat.add_mod x]
    rw [Nat.add_assoc, Nat.add_sub_assoc (by omega : n ≤ d*n + 8), Nat.add_mod (x % d) (d*n+8-n), Nat.mod_mod]
  rw [hh (j+s), transport, ← hh (j+s), Nat.mul_add]
  have he : j ≤ d * j := by simpa using Nat.mul_le_mul_right j (show 1 ≤ d by omega)
  rw [show g j + s + (d*j + d*s) + 8 - (j+s) = g j + d*j + 8 - j + d*s by omega]
  simp [Nat.add_mod]

theorem cube (x y p : Bool) :
    (p ^^ (x && (p ^^ (y && p)))) = (p && !(x && !y)) := by
  cases x <;> cases y <;> cases p <;> rfl

-- Intersection of two paired columns, one point in each of two fine phases.
theorem joinPairs (a b c z e f : Bool)
    (ab : (a || z) && (b || c || e || f) = false)
    (bc : (b || e) && (c || f) = false) :
    (((a ^^ z) ^^ (b ^^ e)) && ((a ^^ z) ^^ (c ^^ f))) = (a ^^ z) := by
  revert ab bc
  cases a <;> cases b <;> cases c <;> cases z <;> cases e <;> cases f <;> decide
#print axioms oddReach
#print axioms rigid
#print axioms displacement
#print axioms cube
#print axioms joinPairs
end Fusion
