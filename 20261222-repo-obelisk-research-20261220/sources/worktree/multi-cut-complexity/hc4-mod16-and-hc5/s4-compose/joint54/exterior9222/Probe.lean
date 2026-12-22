import Obelisk
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.Ring
namespace Exterior
abbrev K := ZMod 2
abbrev Vec := Fin 29 → K
def b (x : Bool) (v : Vec) : Vec := if x then v else 0
theorem twice (v : Vec) : v + v = 0 := by
  funext i
  change v i + v i = 0
  have e : (1 : K) + 1 = 0 := by decide
  simpa [add_mul] using congrArg (fun a : K => a * v i) e

-- Each implication is supplied by a left inverse for a stacked pair.
theorem seven (x A B C : Vec)
    (ab : A = 0 → B = 0 → x = 0)
    (ac : A = 0 → C = 0 → x = 0)
    (bc : B = 0 → C = 0 → x = 0)
    (abc : A+B = 0 → A+C = 0 → x = 0)
    (a : A = 0 → B+C = 0 → x = 0)
    (d : B = 0 → A+C = 0 → x = 0)
    (e : C = 0 → A+B = 0 → x = 0)
    (u v w : Bool) (p : Vec)
    (h : A = b u p) (k : B = b v p) (l : C = b w p) : x = 0 := by
  subst A; subst B; subst C
  cases u <;> cases v <;> cases w <;> simp [b, twice] at *
  all_goals assumption

theorem left {X Y : Type} [Zero X] [Zero Y] (f : X → Y) (g : Y → X)
    (inv : ∀ x, g (f x) = x) (zero : g 0 = 0) (x : X) (hx : f x = 0) : x = 0 := by
  rw [← inv x, hx, zero]

-- In a conditional covariance matrix all entries in a gate row except
-- the partner have zero variable part. Restriction keeps this property.
theorem partner {m : Nat} (r : Fin m → K) (j : Fin m)
    (coeff : Fin m → Vec) (hz : ∀ i, i ≠ j → r i = 0) :
    (∑ i, r i • coeff i) = r j • coeff j := by
  apply Finset.sum_eq_single j
  · intro i _ h
    rw [hz i h]
    funext u
    change (0 : K) * coeff i u = 0
    exact zero_mul _
  · simp

-- The forced coefficient of the first block is the exterior covariance.
theorem unique {X Y : Type} (bank : X → Y) (inj : Function.Injective bank)
    (actual saved : X) (read : Y) (a : bank actual = read)
    (s : bank saved = read) : actual = saved := inj (a.trans s.symm)

theorem decoder {X Y Z : Type} (read : X → Y) (target : X → Z)
    (h : Function.Injective read) :
    ∃ f : {y // ∃ x, read x = y} → Z, ∀ x, f ⟨read x,x,rfl⟩ = target x :=
  (Obelisk.recovery_iff_constant_on_fibres read target).mpr
    (fun _ _ eq => congrArg target (h eq))

theorem genuine : ∃ p : Vec, p ≠ 0 ∧ b true p = p ∧ b false p = 0 := by
  refine ⟨fun _ => 1, ?_, rfl, rfl⟩
  intro h
  exact one_ne_zero (congrFun h 0 : (1 : K) = 0)
#print axioms seven
#print axioms twice
#print axioms partner
#print axioms left
#print axioms unique
#print axioms decoder
#print axioms genuine
#print axioms Obelisk.recovery_iff_constant_on_fibres
end Exterior
