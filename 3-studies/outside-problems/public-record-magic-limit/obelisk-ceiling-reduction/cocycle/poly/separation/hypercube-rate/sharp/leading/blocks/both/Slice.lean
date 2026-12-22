import Game
open Finset Filter Topology
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube.Both
variable {k : ℕ}
def ins (b : Bool) (x : X (Fin k)) : X (Fin (k+1)) := Fin.cons b x
def cut (x : X (Fin (k+1))) : X (Fin k) := fun i => x i.succ
lemma cutIns (b : Bool) (x : X (Fin k)) : cut (ins b x) = x := by
  funext i; simp [cut,ins]
lemma insCut (x : X (Fin (k+1))) : ins (x 0) (cut x) = x := by
  funext i; cases i using Fin.cases <;> simp [cut,ins]

lemma insFlip (x : X (Fin k)) (i : Fin k) :
    flip (ins false x) i.succ = ins false (flip x i) := by
  funext j
  cases j using Fin.cases with
  | zero => simp [flip,ins]
  | succ j => simp [flip,ins]

lemma zeroFlip (x : X (Fin k)) : flip (ins false x) 0 = ins true x := by
  funext j; cases j using Fin.cases <;> simp [flip,ins]; exact Ne.symm (Fin.succ_ne_zero _)
lemma insInj (b c : Bool) (x y : X (Fin k)) :
    ins b x = ins c y ↔ b = c ∧ x = y := by
  constructor
  · intro h
    exact ⟨by simpa [ins] using congrFun h 0,by simpa only [cutIns] using congrArg cut h⟩
  · rintro ⟨rfl,rfl⟩; rfl

lemma nearIns (b : Bool) (x y : X (Fin k)) :
    ins b x ∈ hood (ins false y) ↔ if b then x=y else x ∈ hood y := by
  simp only [hood,mem_image,mem_univ,true_and,Fin.exists_fin_succ,zeroFlip,insFlip,insInj]
  cases b <;> simp [eq_comm]

def mask (z : Bits (Fin k)) (x : X (Fin k)) := decide (bit z x = -1)
lemma bitSign (z : Bits (Fin k)) (x : X (Fin k)) :
    bit z x = 1 ∨ bit z x = -1 := by
  have t : bit z x * bit z x = 1 := by simp [bit,← prod_mul_distrib,phaseSq]
  exact mul_self_eq_one_iff.mp t
lemma shiftMask (odd : Odd (Fintype.card (Fin k))) (z : Bits (Fin k)) (y x : X (Fin k)) :
    mask (shift y z) x = if x=y then !mask z x else mask z x := by
  rcases bitSign z x with h|h <;> by_cases e : x=y <;> unfold mask <;>
    rw [toggle odd,h] <;> norm_num [e]

def pack (p : Bits (Fin k) × Bits (Fin k)) : Bits (Fin (k+1)) :=
  fun x => if x 0 then (p.1 (cut x) ^^ mask p.2 (cut x)) else p.2 (cut x)
def unpack (z : Bits (Fin (k+1))) : Bits (Fin k) × Bits (Fin k) :=
  (fun x => z (ins true x) ^^ mask (fun y => z (ins false y)) x,fun y => z (ins false y))
lemma packZero (w z : Bits (Fin k)) (x : X (Fin k)) :
    pack (w,z) (ins false x) = z x := by simp [pack,cutIns,show ins false x 0 = false by rfl]
lemma packOne (w z : Bits (Fin k)) (x : X (Fin k)) :
    pack (w,z) (ins true x) = (w x ^^ mask z x) := by simp [pack,cutIns,show ins true x 0 = true by rfl]
def sheets (k : ℕ) : Bits (Fin k) × Bits (Fin k) ≃ Bits (Fin (k+1)) where
  toFun := pack
  invFun := unpack
  left_inv := by rintro ⟨w,z⟩; ext x <;> simp [unpack,packZero,packOne]
  right_inv := by
    intro z; funext x
    have e := insCut x
    unfold pack unpack
    cases h : x 0 <;> rw [h] at e <;> simp [e]
lemma packShift (odd : Odd (Fintype.card (Fin k))) (y : X (Fin k)) (w z : Bits (Fin k)) :
    shift (ins false y) (pack (w,z)) = pack (w,shift y z) := by
  funext x
  suffices ∀ b t, shift (ins false y) (pack (w,z)) (ins b t) =
      pack (w,shift y z) (ins b t) by simpa only [insCut] using this (x 0) (cut x)
  intro b t
  cases b
  · simp only [shift,nearIns,Bool.false_eq_true,ite_false,packZero]
  · rw [packOne,shiftMask odd]
    by_cases e : t=y <;> simp [shift,nearIns,packOne,e]

def slice (u : Ket (Fin (k+1))) (w : Bits (Fin k)) : Ket (Fin k) :=
  WithLp.toLp 2 fun z => u (pack (w,z))
lemma sliceDot (u v : Ket (Fin (k+1))) :
    ⟪u,v⟫_ℂ = ∑ w, ⟪slice u w,slice v w⟫_ℂ := by
  simp only [dot]
  rw [← Equiv.sum_comp (sheets k),Fintype.sum_prod_type]; rfl

lemma mass (u : Ket (Fin (k+1))) (h : ‖u‖ = 1) : ∑ w, ‖slice u w‖^2 = 1 := by
  have q := sliceDot u u
  simp only [inner_self_eq_norm_sq_to_K,h] at q
  exact_mod_cast q.symm

lemma alignedSlice (odd : Odd (Fintype.card (Fin k))) (u : Ket (Fin (k+1)))
    (x y : X (Fin k)) :
    corr u (false,ins false x) (true,ins false y) ≤
      ∑ w, corr (slice u w) (false,x) (true,y) := by
  have e (w) : slice (P (false,ins false x) u) w = P (false,x) (slice u w) := by
    ext z; simp [slice,P,packZero]
  have f (w) : slice (P (true,ins false y) u) w = P (true,y) (slice u w) := by
    ext z; simp [slice,P,packShift odd]
  unfold corr
  rw [sliceDot]
  simp only [e,f]
  exact norm_sum_le _ _

lemma normalized {D : Type} [DecidableEq D] [Fintype D] (w : Law D) (v : Ket D) :
    payoff w v ≤ ‖v‖^2 * g w := by
  by_cases z : v = 0
  · rw [z,show (0 : Ket D) = (0:ℂ) • v by simp,payScale]; simp
  have p := norm_pos_iff.mpr z
  let c : ℂ := (‖v‖:ℂ)⁻¹
  have nc : ‖c‖ = ‖v‖⁻¹ := by simp [c]
  have a := valueBound w (c • v) (by rw [norm_smul,nc,inv_mul_cancel₀ p.ne'])
  rwa [payScale,nc,inv_pow,inv_mul_le_iff₀ (by positivity)] at a

def sectionSum (k : ℕ) (u : Ket (Fin (k+1))) :=
  ∑ e : Edge (Fin k), corr u (false,ins false (tip e)) (true,ins false e.1)
lemma sectionBound [Nonempty (Fin k)] (odd : Odd (Fintype.card (Fin k)))
    (u : Ket (Fin (k+1))) (h : ‖u‖ = 1) :
    sectionSum k u ≤ count (Fin k) * g (edges (Fin k)) := by
  have e (w) : energy (slice u w) ≤ ‖slice u w‖^2 * (count (Fin k) * g (edges (Fin k))) := by
    rw [total,mul_left_comm _ (count _)]
    exact mul_le_mul_of_nonneg_left (normalized _ _) (by unfold count; positivity)
  unfold sectionSum
  refine (sum_le_sum (s := univ) fun e _ => alignedSlice odd u (tip e) e.1).trans ?_
  rw [sum_comm]
  exact (sum_le_sum (s := univ) fun w _ => e w).trans (by rw [← sum_mul,mass u h,one_mul])

theorem drop [Nonempty (Fin k)] (odd : Odd (Fintype.card (Fin k))) :
    g (edges (Fin (k+1))) ≤ g (edges (Fin k)) := by
  obtain ⟨x,_,hx,_⟩ := axes (D := Fin (k+1))
  refine csSup_le ⟨_,x,hx,rfl⟩ ?_
  rintro _ ⟨u,hu,rfl⟩
  have h (e : Edge (Fin k)) : (true,ins false e.1) ∈ nb (false,ins false (tip e)) := by
    rw [support]
    exact ⟨by simp,(near _ _).mp ((nearIns false _ _).mpr (inside e))⟩
  have v := sum_le_sum (s := univ) fun a _ => sectionBound odd _ (rotUnit u hu a)
  unfold sectionSum at v
  rw [sum_comm] at v
  simp only [fun e => uniformEdge u _ _ (h e),sum_const,card_univ,nsmul_eq_mul] at v
  have c : 0 < count (Fin k) := by unfold count; positivity
  have q : 0 < (Fintype.card (Act (Fin (k+1))):ℝ) := by positivity
  apply le_of_mul_le_mul_left _ q
  apply le_of_mul_le_mul_left _ c
  rw [mul_left_comm (count _) _ (g _)]
  exact v
end Cube.Both

namespace Cube.Both
lemma adjacentDimensions (n : ℕ) (even : Even n) :
    root (n+1)*uniform (n+1) ≤ root n*uniform n + Real.sqrt 3 / root n := by
  have odd : Odd (Fintype.card (Dim n)) := by simpa [Dim] using even.add_one
  have h : uniform (n+1) ≤ uniform n := drop odd
  have h0 : 0 < root n := by unfold root; positivity
  have h1 : 0 < root (n+1) := by unfold root; positivity
  have z (m : ℕ) : (root m)^2 = (m:ℝ)+1 := by
    rw [root,Real.sq_sqrt (by positivity)]; simp [Dim]
  have e : root (n+1) ≤ root n + 1 := by
    have u := z (n+1)
    push_cast at u
    nlinarith [z n]
  have hn : 0 ≤ uniform n := (le_trans (by positivity) (everyLaw (edges (Dim n))))
  have q : uniform n ≤ Real.sqrt 3 / root n := by
    rw [le_div_iff₀ h0,mul_comm]
    exact improved n
  exact (mul_le_mul_of_nonneg_left h h1.le).trans
    ((mul_le_mul_of_nonneg_right e hn).trans (by linarith only [q]))

theorem oddSuffices :
    Tendsto (fun n => root n * signedG (Dim n)) atTop (𝓝 benchmark) ↔
    ∀ a : ℝ, benchmark < a → ∀ᶠ n in atTop, Even n → root n * uniform n < a := by
  simp only [signedTransfer,sameLimit]
  constructor
  · intro h a ha
    filter_upwards [h.eventually (gt_mem_nhds ha)] with n hn
    exact fun _ => hn
  · intro h
    apply tendsto_order.2
    constructor
    · intro a ha
      filter_upwards [productLimit.eventually (lt_mem_nhds ha)] with n hn
      exact lt_of_lt_of_le hn (lowerEdge n)
    · intro a ha
      let b := (a+benchmark)/2
      have hb : benchmark < b := by unfold b; linarith
      have hc : 0 < a-b := by unfold b; linarith
      obtain ⟨N,nN⟩ := eventually_atTop.1 ((h b hb).and
        ((roots.const_div_atTop (Real.sqrt 3)).eventually (gt_mem_nhds hc)))
      filter_upwards [eventually_ge_atTop (N+1)] with n hn
      by_cases e : Even n
      · exact lt_trans ((nN n (by omega)).1 e) (by linarith)
      · obtain ⟨k,hk⟩ := Nat.not_even_iff_odd.mp e
        rw [hk] at hn ⊢
        have m := nN (2*k) (by omega)
        have ev : Even (2*k) := even_two_mul _
        have t : Real.sqrt 3 / root (2*k) < a-b := m.2
        exact lt_of_le_of_lt (adjacentDimensions _ ev) (by linarith only [m.1 ev,t])
end Cube.Both
