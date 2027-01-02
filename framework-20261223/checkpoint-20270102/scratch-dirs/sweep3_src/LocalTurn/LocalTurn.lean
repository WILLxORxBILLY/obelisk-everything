import Frames
namespace Succession
open ObeliskV6.Bridges.QuaternionClass (Q mul)
open Obelisk.Readings.MixedWrites.Persistent (F V)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X)
set_option maxHeartbeats 12000000

-- Any rule that sees only its two sources cannot turn itself off.
def sourceOnly (d : Bool → X → X → Prop) (s : Meet) (i : Bool) :=
  d i (selected s (!i)) s.b

theorem remains (k : Separate.Law) (d : Bool → X → X → Prop) (s : Meet) (i : Bool) :
    sourceOnly d (fire k i s) i ↔ sourceOnly d s i := by cases i <;> rfl

theorem stuck (k : Separate.Law) (d : Bool → X → X → Prop) (s : Meet) (i j : Bool)
    (a : sourceOnly d s i) (u : ∀ w, sourceOnly d (fire k i s) w → w = j) :
    i = j := u i ((remains k d s i).mpr a)

-- One test for either address, only the target and the two incident values.
def accepts (x y z : Q) : Prop :=
  F (axis y) (axis z) ≠ 0 ∧ x ≠ neg (mul y z)
def offer (s : Meet) (i : Bool) :=
  accepts (q (selected s i)) (q (selected s (!i))) (q s.b)

theorem onFull : ∀ x y z : Q,
    (axis x ≠ 0 ∧ axis y ≠ 0 ∧ axis z ≠ 0 ∧ F (axis x) (axis z) = axis y ∧ axis x ≠ axis y) →
    ((F (axis y) (axis z) ≠ 0 ∧ x ≠ neg (mul y z)) ↔ true = ordered x y z) ∧
    ((F (axis x) (axis z) ≠ 0 ∧ y ≠ neg (mul x z)) ↔ false = ordered x y z) := by decide +kernel

theorem onHole : ∀ x y z : Q,
    axis x = 0 → F (axis y) (axis z) ≠ 0 → axis y ≠ axis z →
    (F (axis y) (axis z) ≠ 0 ∧ x ≠ neg (mul y z)) ∧
    ¬ (F (axis x) (axis z) ≠ 0 ∧ y ≠ neg (mul x z)) := by decide +kernel

theorem oneFull {s : Meet} (t : Triangle s) (i : Bool) :
    offer s i ↔ i = next hand s := by
  rw [fullNext hand t.1]
  have a := onFull _ _ _ (crossed t)
  cases i
  · exact a.2
  · exact a.1

theorem oneHole {s : Meet} (t : Triangle s) (i j : Bool) :
    offer (fire regular i s) j ↔ j = next hand (fire regular i s) := by
  rw [refills regular hand t.1]
  obtain ⟨z,n⟩ := (fork regular t.1 i).2.1
  have v : ∀ a b c : V, F a c = b → a ≠ b → a ≠ 0 → b ≠ 0 → a ≠ c ∧ b ≠ c := by decide
  obtain ⟨l,r⟩ := v _ _ _ t.1.2 t.2 t.1.1.1 t.1.1.2.1
  have h := onHole (q (selected (fire regular i s) i))
    (q (selected (fire regular i s) (!i))) (q (fire regular i s).b)
  simp only [projects] at h
  have a := h z (by cases i <;> exact n) (by cases i;exact l;exact r)
  simp only [offer,accepts,projects]
  cases i <;> cases j
  · exact iff_of_true a.1 rfl
  · exact iff_of_false a.2 (by decide)
  · exact iff_of_false a.2 (by decide)
  · exact iff_of_true a.1 rfl
