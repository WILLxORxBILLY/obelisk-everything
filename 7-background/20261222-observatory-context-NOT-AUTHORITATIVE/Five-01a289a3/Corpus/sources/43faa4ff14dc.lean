import Obelisk.Recovery
import ObeliskV6.Bridges.DefectShadowAll

namespace MonitoredSchedule
open Obelisk Obelisk.Readings.CellPermanent Obelisk.Readings.ProductChannel
open Obelisk.Readings.Dynamics

def column (n : Nat) (a : ChanceTable) (x y : Fin n) := a y x
def Recovers {X Y Z : Type} (f : X → Y) (g : X → Z) :=
  ∃ d : {y // ∃ x, f x = y} → Z, ∀ x, d ⟨f x,x,rfl⟩ = g x

-- Every observed row determines the entire probability column of its input.
-- Unused rows may be assigned any representative.
def Separated (n : Nat) (a : ChanceTable) :=
  ∃ rep : Nat → Nat, (∀ j, j < n → rep j < n) ∧
    ∀ j x, j < n → x < n → a j x ≠ 0 →
      ∀ i, i < n → a i (rep j) = a i x

theorem pairIff (n : Nat) (a b : ChanceTable) (sa : Stochastic n a)
    (sb : Stochastic n b) (ha : Separated n a) :
    DividesFrom n a b ↔ Recovers (column n a) (column n b) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨d,_,h⟩ x y eq
    funext i
    exact (h _ _ i.isLt x.isLt).trans ((joins_equal_columns n d a x y
      (fun j hj => congrFun eq ⟨j,hj⟩) i).trans (h _ _ i.isLt y.isLt).symm)
  · intro recov
    obtain ⟨rep,lt,e⟩ := ha
    refine ⟨fun i j => b i (rep j), ⟨fun i j hi hj => sb.1 _ _ hi (lt j hj),
      fun j hj => sb.2 _ (lt j hj)⟩, ?_⟩
    intro i x hi hx
    unfold tmul
    calc
      b i x = b i x * sumTo n (fun j => a j x) := by rw [sa.2 _ hx]; simp
      _ = _ := by
        rw [← sumTo_mul]
        apply sumTo_congr
        intro j hj
        by_cases h : a j x = 0
        · simp [h]
        have eq : b i (rep j) = b i x :=
          congrFun (recov ⟨_,lt j hj⟩ ⟨x,hx⟩ (funext fun k => e j x hj hx h k k.isLt)) ⟨i,hi⟩
        exact congrArg (fun v => v * a j x) eq.symm

theorem scheduleIff (n : Nat) (t : Nat → ChanceTable)
    (st : ∀ s, Stochastic n (t s)) (sep : ∀ s, Separated n (t s)) :
    Divisible n t ↔ ∀ s, Recovers (column n (t s)) (column n (t (s+1))) := by
  constructor
  · exact fun h s => (pairIff n _ _ (st s) (st _) (sep s)).mp (h s _ (Nat.le_succ s))
  · intro h s u le
    apply (pairIff n _ _ (st s) (st u) (sep s)).mpr
    simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres] at *
    intro x y eq
    induction le with
    | refl => exact eq
    | step _ ih => exact h _ x y ih

open ObeliskV6.Bridges.DefectShadow ObeliskV6.Bridges.DefectShadowAll
open ObeliskV6.Fusion.KramersWannier
def flipAll (N j : Nat) := (2^N - 1) ^^^ j

theorem rotateFlip (N j : Nat) (hj : j < 2^N) :
    shiftState N (flipAll N j) = flipAll N (shiftState N j) := by
  have hs := (shift_bits N j 0).1
  apply eq_of_bits N _ _ (shift_bits N _ 0).1 (comp_bits N _ hs 0).1
  intro k hk
  unfold flipAll
  rw [(shift_bits N _ k).2,(comp_bits N _ hs k).2,(shift_bits N j k).2,
      (comp_bits N j hj ((k+1)%N)).2]
  simp [hk,Nat.mod_lt (k+1) (show N > 0 by omega)]

-- In the output coordinates shiftState ∘ R⁻¹, a sampled sign kick either
-- leaves the input alone or complements all N bits before rotation.
def kick (N : Nat) : ChanceTable := fun i j =>
  ((if i = shiftState N j then 1 else 0) +
    (if i = shiftState N (flipAll N j) then 1 else 0)) / 2

theorem kick_eq (N : Nat) (hn : 1 ≤ N) :
    TEq (2^N) (kick N) (shadowTwice N) := by
  intro i j hi hj
  have neq : shiftState N j ≠ flipAll N (shiftState N j) := by
    have hs := (shift_bits N j 0).1
    intro h
    have k := congrArg (fun x => bit x 0) h
    dsimp only [flipAll] at k
    rw [(comp_bits N _ hs 0).2,ite_eq_left (by omega)] at k
    omega
  unfold kick
  rw [rotateFlip N j hj,shadowTwice_eq N hn i j hi]
  unfold flipAll at *
  split <;> split <;> split <;> first | contradiction | grind | decide

theorem kick_no_divider (N : Nat) (hn : 2 ≤ N) :
    ¬ DividesFrom (2^N) (shadow N) (kick N) := by
  rintro ⟨d,_,h⟩
  exact no_join_all N hn ⟨d,fun i j hi hj =>
    ((kick_eq N (by omega)) i j hi hj).symm.trans (h i j hi hj)⟩

end MonitoredSchedule
#print axioms MonitoredSchedule.scheduleIff
#print axioms MonitoredSchedule.kick_eq
#print axioms MonitoredSchedule.kick_no_divider
