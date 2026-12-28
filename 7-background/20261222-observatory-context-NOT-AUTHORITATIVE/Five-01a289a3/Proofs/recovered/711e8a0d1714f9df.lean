import Obelisk.Recovery
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/- Scalar and finite-record lemmas for the trine argument. -/
namespace TrineFloor
noncomputable section

-- p = joint eigenbasis weights of the input, q = weights of the reference
-- restricted to the input support. Omit zero overlaps.
theorem supportBit {I : Type} [Fintype I] (p q : I → ℝ)
    (hp : ∀ i, 0 < p i) (hq : ∀ i, 0 < q i)
    (mass : ∑ i, p i = 1) (cap : ∑ i, q i ≤ 1/2) :
    Real.log 2 ≤ ∑ i, p i * Real.log (p i / q i) := by
  have f (i : I) : p i * Real.log 2 + p i - 2*q i ≤
      p i * Real.log (p i / q i) := by
    have h := mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos
      (div_pos (mul_pos (show (0:ℝ) < 2 by norm_num) (hq i)) (hp i))) (hp i).le
    rw [Real.log_div (mul_ne_zero (by norm_num) (hq i).ne') (hp i).ne',Real.log_mul (by norm_num) (hq i).ne',
      mul_sub,mul_sub,mul_div_cancel₀ _ (hp i).ne'] at h
    rw [Real.log_div (hp i).ne' (hq i).ne']
    linarith
  have h := Finset.sum_le_sum (s := Finset.univ) (fun i _ => f i)
  rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.sum_mul,
    ← Finset.mul_sum,mass] at h
  linarith

theorem trineBit {I : Type} [Fintype I] (p q : I → ℝ)
    (hp : ∀ i, 0 < p i) (hq : ∀ i, 0 < q i) (mass : ∑ i, p i = 1)
    (u v : ℝ) (hu : u ≤ 1/4) (hv : v ≤ 1/4)
    (cover : ∑ i, q i ≤ (1+u+v)/3) :
    Real.log 2 ≤ ∑ i, p i * Real.log (p i / q i) :=
  supportBit p q hp hq mass (by linarith)

theorem errorFloor (dist tv : ℝ) (contract : tv ≤ dist)
    (arcs : dist ≤ Real.sqrt 3 / 2 + 1/32 + 1/32) :
    1/32 ≤ (1-tv)/2 := by
  have h : Real.sqrt 3 ≤ 7/4 := by
    nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num)]
  linarith

theorem noAtom (m : ℝ) (nonneg : 0 ≤ m) (bound : m ≤ 2*m/3) : m = 0 := by
  linarith

-- Conditional projective action of diag(1,t) in a real ray chart.
def squash (t : ℝ) (u : ℝ × ℝ) := (u.1,t*u.2)
def wedge (u v : ℝ × ℝ) := u.1*v.2 - u.2*v.1

theorem noMerge (u v : ℝ × ℝ) (t : ℝ) (ht : 0 < t) :
    wedge (squash t u) (squash t v) = 0 ↔ wedge u v = 0 := by
  have a : wedge (squash t u) (squash t v) = t * wedge u v := by
    unfold wedge squash
    dsimp
    ring
  rw [a,mul_eq_zero,or_iff_right ht.ne']

theorem shrink (d m t a b : ℝ) (hd : 0 ≤ d) (hm : 0 < m)
    (ha : m ≤ a) (hb : m ≤ b) (ht : t ≤ m*m/4) :
    t*d/(a*b) ≤ d/4 := by
  have eq : m*m ≤ a*b := mul_le_mul ha hb hm.le (hm.le.trans ha)
  rw [div_le_iff₀ (mul_pos (hm.trans_le ha) (hm.trans_le hb))]
  nlinarith [mul_le_mul_of_nonneg_right (ht.trans (by linarith : m*m/4 ≤ a*b/4)) hd]

-- Flat display on a circle. First two nonparallel trine responses suffice.
abbrev Point := ℝ × ℝ
def two (z : Point) := (z.1, -z.1/2 + Real.sqrt 3*z.2/2)

theorem separates : Function.Injective two := by
  intro a b e
  have h := congrArg Prod.fst e
  have k := congrArg Prod.snd e
  simp only [two] at h k
  exact Prod.ext h (mul_left_cancel₀ (Real.sqrt_pos.mpr (by norm_num : (0:ℝ) < 3)).ne'
    (by linarith))

theorem fullRepair {X Y : Type} (state : X → Point) (f : X → Y) :
    (∃ g : {y // ∃ x, f x = y} → Point, ∀ x, g ⟨f x,x,rfl⟩ = two (state x)) ↔
    ∀ a b, f a = f b → state a = state b := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h a b e => separates (h a b e),fun h a b e => congrArg two (h a b e)⟩

def oneProbe (i : Fin 3) : ℕ := if i = 0 then 1 else 0
theorem minRepair {Y : Type} (f : Fin 3 → Y) :
    (∃ g : {y // ∃ i, (oneProbe i,f i) = y} → Fin 3,
       ∀ i, g ⟨(oneProbe i,f i),i,rfl⟩ = i) ↔ f 1 ≠ f 2 := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by decide : (1 : Fin 3) ≠ 2) (h 1 2 (Prod.ext rfl e))
  · intro h i j e
    have a := congrArg Prod.fst e
    have b : f i = f j := congrArg Prod.snd e
    change oneProbe i = oneProbe j at a
    have hi : i = 0 ∨ i = 1 ∨ i = 2 := by omega
    have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
    rcases hi with rfl|rfl|rfl <;> rcases hj with rfl|rfl|rfl <;>
      first | rfl | exact False.elim (h b) | exact False.elim (h b.symm) | revert a; decide

theorem attain :
    ∃ g : {y // ∃ i, (oneProbe i,decide (i = 1)) = y} → Fin 3,
       ∀ i, g ⟨(oneProbe i,decide (i = 1)),i,rfl⟩ = i :=
  (minRepair (fun i => decide (i = 1))).mpr (by decide)

-- If the baseline response is always 1/2 and the own-state response
-- tends to one, the reference weight of its support is at most 1/2.
theorem supportCap (w : ℝ)
    (limit : ∀ ε : ℝ, 0 < ε → ∃ t : ℝ, w ≤ t ∧ t ≤ 1/2 + ε) :
    w ≤ 1/2 := by
  by_contra! h
  obtain ⟨t,a,b⟩ := limit ((w-1/2)/2) (by linarith)
  linarith

theorem uniformGap (p : ℝ) (h : p ≤ Real.sqrt 3 / 2 + 1/32 + 1/32) :
    (1+p)/2 ≤ 31/32 := by linarith [errorFloor p p le_rfl h]

-- Four pointwise conditional means at the vertices of a trine test.
theorem trineMean (a b c : ℝ) (h : a+b+c=0) :
    ((1+a)/2+(1+b)/2+(1+c)/2)/3 = 1/2 := by linarith

end
end TrineFloor
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms TrineFloor.supportBit
#print axioms TrineFloor.trineBit
#print axioms TrineFloor.errorFloor
#print axioms TrineFloor.noAtom
#print axioms TrineFloor.noMerge
#print axioms TrineFloor.shrink
#print axioms TrineFloor.separates
#print axioms TrineFloor.fullRepair
#print axioms TrineFloor.minRepair
#print axioms TrineFloor.attain
#print axioms TrineFloor.supportCap
#print axioms TrineFloor.uniformGap
#print axioms TrineFloor.trineMean
