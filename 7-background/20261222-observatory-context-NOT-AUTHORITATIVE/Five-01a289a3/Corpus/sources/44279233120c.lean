import BackAction

/-! Two tests on the raw transport classes. No permutation of the
letters, identification of orders, or lift is supplied. -/
namespace TwistStudy.Memory.Auxiliary
open Joint Return
set_option maxHeartbeats 50000000
set_option maxRecDepth 12000
set_option synthInstance.maxSize 4096
def hiddenOrigin (c : Kit) :=
  Equivalent c [2] [0,1] ∨ Equivalent c [2] [1,0]
def persists (c : Kit) (i : Key) := ¬Equivalent c [i,i] []
def twoLive (c : Kit) :=
  (persists c 0 ∧ persists c 1) ∨ (persists c 1 ∧ persists c 2) ∨ (persists c 2 ∧ persists c 0)
def splitOrder (c : Kit) (i j : Key) := ¬ Equivalent c [i,j] [j,i]
def allOrders (c : Kit) := splitOrder c 0 1 ∧ splitOrder c 1 2 ∧ splitOrder c 2 0
def sameRepeat (c : Kit) := Equivalent c [0,0] [1,1] ∧ Equivalent c [1,1] [2,2]

theorem readout {t : Bool} {s : Send} {c : Kit} (p : Models c t s) :
    (SameLaw c ↔ allOrders c ∧ twoLive c) ∧
    (SameLaw c ↔ splitOrder c 0 1 ∧ hiddenOrigin c ∧ sameRepeat c) ∧
    (allOrders c ↔ splitOrder c 0 1 ∧ hiddenOrigin c) ∧
    (allOrders c → ((persists c 0 ∧ persists c 1 ∧ persists c 2) ∨
      (¬ persists c 0 ∧ ¬ persists c 1 ∧ persists c 2) ∨
      (¬ persists c 0 ∧ persists c 1 ∧ ¬ persists c 2) ∨
      (persists c 0 ∧ ¬ persists c 1 ∧ ¬ persists c 2))) := by
  simp only [← seven_iff p,observed p,allOrders,twoLive,splitOrder,persists,hiddenOrigin,sameRepeat,p _ _]
  rw [tab s]
  generalize s 0 = x
  generalize s 1 = y
  generalize s 2 = z
  clear p
  cases t <;> revert x y z <;> decide +kernel
#print axioms readout
open ObeliskV6.Bridges.QuaternionFourClass Circuit.Routes
theorem outcome {m : Machine} {c : Kit} {A : Dec}
    (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x : X)
    (legal : Legal A c) (a : Sensitive c) :
    (allOrders c ∧ twoLive c ↔ Sufficient m x c) ∧
    (allOrders c ∧ twoLive c → Least m x c 16 ∧ Table A H ∧ Matches f twist ∧ Changes f d i) ∧
    (¬ (allOrders c ∧ twoLive c) → Least m x c 32) := by
  obtain ⟨t,tab⟩ := available f hf d hd oddD i l ha
  obtain ⟨s,p⟩ := (realizations tab).1 c legal
  obtain ⟨_,_,e,j,k,_⟩ := selection f hf d hd oddD i l ha ok x legal a
  have h := (e.trans (readout p).1).symm
  exact ⟨h,fun r => j (h.mp r),fun n => (k (fun r => n (h.mpr r))).1⟩
#print axioms outcome
end TwistStudy.Memory.Auxiliary
