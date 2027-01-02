import Selection

/-! One four-setting experiment. Keep d nonzero to ensure the questions
are always different. This changes a question label, not a probe. -/
set_option autoImplicit false
namespace SharedProbe.Charge
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

def batch (d p q : G) := (allG.filter fun x => read p q x (add x d)).length

theorem distinct (x d : G) (hd : d ≠ zero) : x ≠ add x d := never_shared d hd x

theorem split_bit (d p q x : G) :
    read p q x (add x d) = xor (chiB x (add p q)) (chiB d q) := by
  revert d p q x
  decide +kernel

theorem split (d p q : G) :
    batch d p q = if p = q then 4 * (chiB d p).toNat else 2 := by
  revert d p q
  decide +kernel

def hits (d : G) (w : Table) := (w.map (fun z => batch d z.1 z.2)).sum

theorem shift_bounds (d : G) (w : Table) :
    2 * w.length ≤ hits d w + 2 * matched w ∧
    hits d w ≤ 2 * w.length + 2 * matched w := by
  induction w with
  | nil => exact ⟨Nat.le_refl _,Nat.le_refl _⟩
  | cons z w ih =>
    unfold matched hits at ih ⊢
    simp only [List.map_cons,List.sum_cons,List.length_cons,List.filter_cons,split d z.1 z.2,
      decide_eq_true_eq]
    split
    · cases h : chiB d z.1 <;> simp only [List.length_cons,Bool.toNat_false,
        Bool.toNat_true] <;> omega
    · omega

theorem shift_forces (d : G) (w : Table) (bias : hits d w ≠ 2 * w.length) :
    0 < matched w := by
  have h := shift_bounds d w
  omega

theorem contrast (d : G) (hd : d ≠ zero) :
    hits d exampleA = 8 ∧ hits d exampleB = 8 := by
  revert d
  decide +kernel

/-- Both extremes are attained for every population size and number
of matches, by a choice of which probe is matched. -/
theorem sharp_shift (d : G) (hd : d ≠ zero) (m n : Nat) (b : Bool) :
    ∃ w : Table, w.length = m + n ∧ matched w = m ∧ hits d w = 4 * b.toNat * m + 2 * n := by
  obtain ⟨p,hp⟩ : ∃ p, chiB d p = b := by
    revert d b
    decide
  refine ⟨List.replicate m (p,p) ++ List.replicate n (zero,gX),by simp,?_,?_⟩
  · simp [matched,List.filter_append,show zero ≠ gX by decide]
  · simp [hits,split,hp,show zero ≠ gX by decide,Nat.mul_comm]

end SharedProbe.Charge
#print axioms SharedProbe.Charge.distinct
#print axioms SharedProbe.Charge.split_bit
#print axioms SharedProbe.Charge.split
#print axioms SharedProbe.Charge.shift_bounds
#print axioms SharedProbe.Charge.shift_forces
#print axioms SharedProbe.Charge.contrast
#print axioms SharedProbe.Charge.sharp_shift
