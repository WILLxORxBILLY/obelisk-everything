import Joint

namespace Transfer
open Eight
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000

-- The sign pair takes four possible values. With three permitted disturbances
-- each demand forbids just one observation, any pair has common output.
theorem intersect (a b : Fin 4) : ∃ v : Fin 4, v ≠ a ∧ v ≠ b := by
  have all : ∀ x y : Fin 4, ∃ v : Fin 4, v ≠ x ∧ v ≠ y := by decide
  exact all a b

def terminalDemands := distinctDemands.filter fun d => d.1.length == 9
theorem terminalSize : terminalDemands.length = 88 ∧ terminalDemands.Nodup := by
  decide +kernel

-- Storage is a function of the demand alone. It cannot use the later observation.
theorem beforeNoise {m : Nat} (tag : Demand → Fin m)
    (excluded : Demand → Fin 4)
    (read : Fin 4 → Fin m → Demand)
    (valid : ∀ a ∈ terminalDemands, ∀ o, o ≠ excluded a → read o (tag a) = a) :
    88 ≤ m := by
  have inj (x y : Demand) (hx : x ∈ terminalDemands) (hy : y ∈ terminalDemands)
      (hne : x ≠ y) : tag x ≠ tag y := by
    intro e
    obtain ⟨o,p,q⟩ := intersect (excluded x) (excluded y)
    exact hne ((valid x hx o p).symm.trans ((congrArg (read o) e).trans (valid y hy o q)))
  have d : (terminalDemands.map tag).Nodup := by
    rw [List.Nodup,List.pairwise_map]
    exact List.Pairwise.imp_of_mem (fun {x y} => inj x y) terminalSize.2
  have le := d.length_le_of_subset (l₂ := List.finRange m) (fun {_} _ => List.mem_finRange _)
  simpa [terminalSize.1] using le

end Transfer
#print axioms Transfer.intersect
#print axioms Transfer.terminalSize
#print axioms Transfer.beforeNoise
