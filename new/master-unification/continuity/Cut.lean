import Std

namespace Cut
-- The two right and left increments at a tested socket must remain distinct modulo 96.
def partner (a : Nat) := if a % 2 = 0 then a+1 else a-1
def axis (i : Nat) := 2^i
def cls (v : Nat) : Nat := min v (v ^^^ 96)
def labels (i : Nat) := [0, cls (axis i), cls (axis (partner i)), cls (axis i ^^^ axis (partner i))]
def weight (b : Nat) := ((List.range 8).filter (fun i => (labels i).contains b)).length
theorem inject : ∀ i : Fin 8, (labels i.val).Nodup := by decide +kernel
set_option maxHeartbeats 4000000 in
theorem limited : ∀ b : Fin 256, b.val ≠ 0 → weight b.val ≤ 4 := by decide +kernel

-- One missed choice suffices per bad path. Weights may denote arbitrary
-- rational mixtures, or integer coefficients after a common rescaling.
theorem telescope {ι : Type} (m : ι → Rat) (wins : ι → Nat)
    (pos : ∀ i, 0 ≤ m i) (hit : ∀ i, wins i ≤ 7) (l : List ι) :
    (l.map (fun i => m i * wins i)).sum ≤ 7 * (l.map m).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have a := hit x
    have b := pos x
    have c : (wins x : Rat) ≤ 7 := by
      have d : wins x = 0 ∨ wins x = 1 ∨ wins x = 2 ∨ wins x = 3 ∨ wins x = 4 ∨ wins x = 5 ∨ wins x = 6 ∨ wins x = 7 := by omega
      rcases d with h|h|h|h|h|h|h|h <;> rw [h] <;> norm_cast <;> decide
    have := Rat.mul_le_mul_of_nonneg_left c b
    grind

theorem leakage (a b : Rat) :
    8*(a^2+7*b^2) - (a+7*b)^2 = 7*(a-b)^2 := by grind

theorem joint (x y c s : Rat) :
    let t := x+y
    let r := x+c*y
    let r' := y+c*x
    let q := x+c^2*y
    let q' := y+c^2*x
    (2*t-r-r')*x = t*(t-r') ∧
    2*t-q-q'-s^2*y-s^2*x = (1-c^2-s^2)*t := by
  dsimp
  constructor <;> grind

theorem zeroDefect (t c s : Rat) (nz : t ≠ 0)
    (h : (1-c^2-s^2)*t = 0) : c^2+s^2 = 1 := by grind

theorem gramIndistinguishable :
    ¬ ∃ d : Rat → Rat → Rat → Bool, ∀ u v c s : Rat,
      c^2+s^2 ≤ 1 →
      (d (u^2+v^2) (u^2+c*v^2) (v^2+c*u^2) = true ↔ c^2+s^2 = 1) := by
  rintro ⟨d,h⟩
  have p := h 1 0 0 0 (by grind)
  have q := h 1 0 0 1 (by grind)
  grind

-- A shared latent sign makes the mean of products differ from the product of means.
theorem shared (x : Rat) : (x*x+(-x)*(-x)) - (x*(-x)+(-x)*x) = 4*x*x := by grind

#print axioms inject
#print axioms limited
#print axioms telescope
#print axioms leakage
#print axioms joint
#print axioms zeroDefect
#print axioms gramIndistinguishable
#print axioms shared
end Cut
