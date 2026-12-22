import Carry
import Residue

namespace Universal.Native
open ObeliskV6.Bridges.DistinctionGroup
open ObeliskV6.Cocycles.Z2xZ2

def unlabel : G → Name
  | (true,false) => .is
  | (false,true) => .isNot
  | (false,false) => .neither
  | (true,true) => .both

def s (a b x : Name) :=
  if x = a ∨ x = b then x else unlabel (add (toG a) (add (toG b) (toG x)))

theorem forced (a b c d : Name) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (ad : a ≠ d) (bd : b ≠ d) (cd : c ≠ d) : s a b c = d := by
  revert ab ac bc ad bd cd
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem unique (L : Exchange Name) (a b x : Name) (ab : a ≠ b) :
    L.s a b x = s a b x := by
  have h := L.fixed a b ab
  by_cases k : x = a ∨ x = b
  · rw [(h x).mpr k, s, ite_eq_left k]
  have ne (u : Name) (hu : u = a ∨ u = b) : u ≠ L.s a b x := by
    intro e
    have r := L.twice a b x
    rw [← e,(h u).mpr hu] at r
    exact k (r ▸ hu)
  exact (forced a b x _ ab (fun e => k (.inl e.symm)) (fun e => k (.inr e.symm))
    (ne a (.inl rfl)) (ne b (.inr rfl)) (fun e => k ((h x).mp e.symm))).symm

theorem actual (x : Name) :
    s .is .isNot x = onBoth x ∧ s .both .neither x = onIs x := by cases x <;> decide

set_option maxHeartbeats 1600000 in
def model : Exchange Name where
  s := s
  sym := by intro a b x; cases a <;> cases b <;> cases x <;> decide
  fixed := by
    intro a b h x
    revert h
    cases a <;> cases b <;> cases x <;> decide
  twice := by intro a b x; cases a <;> cases b <;> cases x <;> decide
  carry := by
    intro a b c d x
    cases a <;> cases b <;> cases c <;> cases d <;> cases x <;> decide

theorem collapsed :
    model.s .isNot .is .both = .neither ∧
    model.s .isNot .both .is = .neither ∧
    model.s .is .both .isNot = .neither := by decide

end Universal.Native
#print axioms Universal.Native.unique
#print axioms Universal.Native.model
#print axioms Universal.Native.collapsed

