import Cyclic
import Atlas
/- Local horizontal holomorphic frames on the actual comb. -/
set_option autoImplicit false
open Filter Topology Fibers Polar Grading
noncomputable section
namespace Germ
variable {d : ℕ}

def support (a : Ch d) := Finset.univ.filter (fun i => label a i = false)
@[simp] theorem mem (a : Ch d) (i : Fin d) : i ∈ support a ↔ label a i = false := by
  simp [support]
theorem inj : Function.Injective (support (d := d)) := by
  intro a b e
  apply distinguish
  intro i
  have h : (label a i = false) ↔ label b i = false := by rw [← mem,← mem,e]
  cases x : label a i <;> cases y : label b i <;> simp_all

theorem size (a : Ch d) : (support a).card = vacua a.val := by
  have step (b c : Ch d) (lo : Lower b c) :
      -(↑(support c).card : ℚ) = -(↑(support b).card : ℚ) - 1 := by
    obtain ⟨i,hi,hc,g⟩ := lowerEdge lo
    have e : support c = insert i (support b) := by
      ext j
      by_cases h : j = i
      · simp [h,hc]
      · simp [h,g j h]
    rw [e,Finset.card_insert_of_notMem (by simp [hi])]
    push_cast; ring
  have h := type_value (fun b : Ch d => -(↑(support b).card : ℚ)) step a
  have zero : support (top d) = ∅ := by
    ext i
    simp [show label (top d) i = true from List.getElem_replicate _]
  simp [zero] at h
  exact h

def col (s : Base d) (b : Finset (Fin d)) : Fiber d := fun a =>
  if b ⊆ support a then ∏ i ∈ support a \ b, s i else 0

theorem origin (a : Ch d) : col 0 (support a) = ket a := by
  funext b
  by_cases e : b = a
  · simp [e,col,ket]
  simp only [ket,ite_eq_right e,col]
  split
  next h =>
    obtain ⟨i,hi⟩ := Finset.sdiff_nonempty.mpr
      (fun k => e (inj (Finset.Subset.antisymm k h)))
    exact Finset.prod_eq_zero hi rfl
  · rfl

theorem hol (s : Base d) (b : Finset (Fin d)) :
    AnalyticAt ℂ (fun t => col t b) s := by
  apply AnalyticAt.pi
  intro a
  by_cases e : b ⊆ support a
  · simp only [col,ite_eq_left e]
    induction support a \ b using Finset.induction_on with
    | empty => simp only [Finset.prod_empty]; exact analyticAt_const
    | @insert i u hi ih =>
      simp only [Finset.prod_insert hi]
      exact ((ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin d => ℂ) i).analyticAt s).mul ih
  · simp only [col,ite_eq_right e]; exact analyticAt_const

theorem action (g : Inertia d) (s : Base d) (a : Ch d) :
    rotate g (col s (support a)) = phase g a • col (baseAct g s) (support a) := by
  funext b
  change phase g b * col s (support a) b = phase g a * col (baseAct g s) (support a) b
  have k (v : Ch d) : phase g v = ∏ i ∈ support v, coeff g i := (Finset.prod_filter _ _).symm
  rw [k,k]
  by_cases e : support a ⊆ support b
  · simp only [col,ite_eq_left e,baseAct,Finset.prod_mul_distrib]
    rw [← Finset.prod_sdiff (f := coeff g) e,mul_comm _ (∏ i ∈ support a, coeff g i),mul_assoc]
  · simp [col,e]

def nextCol (s : Base d) (i : Fin d) (b : Finset (Fin d)) : Fiber d :=
  if i ∈ b then 0 else col s (insert i b)

theorem affine (s : Base d) (i : Fin d) (b : Finset (Fin d)) (t : ℂ) :
    col (s + t • axis i) b = col s b + t • nextCol s i b := by
  funext a
  have change (S : Finset (Fin d)) (h : i ∉ S) :
      ∏ k ∈ S, (s + t • axis i) k = ∏ k ∈ S, s k := by
    apply Finset.prod_congr rfl
    intro k hk
    have ne : k ≠ i := by rintro rfl; contradiction
    simp [axis,ne]
  change col (s + t • axis i) b a = col s b a + t * nextCol s i b a
  simp only [nextCol,col]
  by_cases sub : b ⊆ support a
  · by_cases m : i ∈ support a ∧ i ∉ b
    · have hm := Finset.mem_sdiff.mpr m
      simp only [ite_eq_left sub,ite_eq_right m.2,col,ite_eq_left (Finset.insert_subset_iff.mpr (And.intro m.1 sub)),Finset.sdiff_insert]
      rw [← Finset.mul_prod_erase _ (s + t • axis i) hm, ← Finset.mul_prod_erase _ s hm,
        change _ (Finset.notMem_erase _ _)]
      simp [axis,add_mul]
    · have h : i ∉ support a \ b := fun e => m (Finset.mem_sdiff.mp e)
      rw [change _ h]
      by_cases e : i ∈ b
      · simp [e]
      simp [e,show i ∉ support a from fun q => m ⟨q,e⟩,col,Finset.insert_subset_iff]
  · by_cases e : i ∈ b <;> simp [sub,e,col,Finset.insert_subset_iff]

theorem horizontal (s : Base d) (i : Fin d) (b : Finset (Fin d)) :
    HasDerivAt (fun t : ℂ => col (s + t • axis i) b) (nextCol s i b) 0 := by
  simp_rw [affine]
  simpa using (((hasDerivAt_id' (0:ℂ)).smul_const (nextCol s i b)).const_add (col s b))

theorem down {b : Finset (Fin d)} {a : Ch d} (sub : b ⊆ support a) :
    ∃ z : Ch d, support z = b := by
  have lift (l m : List Bool) (u v : Bool) (e : l.length = m.length)
      (uv : v = false → u = false)
      (f : ∀ (i : ℕ) h k, m[i]'k = false → l[i]'h = false) (hl : separated u l) :
      separated v m := by
    induction l generalizing m u v with
    | nil => cases m with
      | nil => rfl
      | cons t m => simp at e
    | cons c l ih =>
      cases m with
      | nil => simp at e
      | cons t m =>
        have q : t = false → c = false := f 0 (by simp) (by simp)
        simp only [separated,Bool.and_eq_true_iff] at hl ⊢
        refine ⟨?_,ih m c t (by simpa using e) q
          (fun i h k => f (i+1) (by simpa using h) (by simpa using k)) hl.2⟩
        cases v
        · cases t
          · rw [uv rfl,q rfl] at hl; simp at hl
          · rfl
        · rfl
  let m := List.ofFn (fun i : Fin d => decide (i ∉ b))
  have lenm : m.length = d := List.length_ofFn
  have hm : separated true m := by
    refine lift a.val m true true ((len a).trans lenm.symm) id ?_ ((Fibers.mem _).mp a.property).2
    intro i h k hi
    let j : Fin d := ⟨i,by omega⟩
    have p : j ∈ b := by simpa [m,j] using hi
    exact (mem a j).mp (sub p)
  refine ⟨⟨m,(Fibers.mem _).mpr ⟨lenm,hm⟩⟩,?_⟩
  ext i
  simp [label,m]

theorem transverse (s : Base d) (i : Fin d) (a : Ch d) :
    nextCol s i (support a) = 0 ∨ ∃ b : Ch d,
      vacua b.val = vacua a.val + 1 ∧ nextCol s i (support a) = col s (support b) := by
  unfold nextCol
  split
  · exact Or.inl rfl
  next h =>
    by_cases e : ∃ b : Ch d, support b = insert i (support a)
    · obtain ⟨b,hb⟩ := e
      right
      exact ⟨b,by rw [← size,← size,hb,Finset.card_insert_of_notMem h],by rw [hb]⟩
    left
    funext b
    exact ite_eq_right (fun m => e (down (a := b) m))

def frame (s : Base d) (v : Fiber d) : Fiber d :=
  ∑ a, v a • col s (support a)

theorem start (v : Fiber d) : frame 0 v = v := by
  unfold frame
  simp_rw [origin]
  exact (ket_expand _).symm

theorem cont : Continuous (fun p : Base d × Fiber d => frame p.1 p.2) := by
  have c (a : Ch d) : Continuous (fun s => col s (support a)) :=
    continuous_iff_continuousAt.mpr fun s => (hol s _).continuousAt
  exact continuous_finsetSum _ fun a _ =>
    ((continuous_apply a).comp continuous_snd).smul ((c a).comp continuous_fst)

theorem formCont : Continuous (fun p : Fiber d × Fiber d => H p.1 p.2) := by
  unfold H
  exact continuous_finsetSum _ fun a _ =>
    (continuous_const.mul (Complex.continuous_conj.comp
      ((continuous_apply a).comp continuous_fst))).mul ((continuous_apply a).comp continuous_snd)

def signature (j : ℕ) (x : Fiber d) : ℝ := (((-1:ℂ)^j) * H x x).re

def Pure (s : Base d) (j : ℕ) (v : Fiber d) :=
  (∀ a, j < vacua a.val → v a = 0) ∧
  ∀ a : Ch d, vacua a.val < j → H (col s (support a)) (frame s v) = 0

theorem positiveZero (j : ℕ) (x : Fiber d) (h : Pure 0 j x) (n : x ≠ 0) :
    0 < signature j (frame 0 x) := by
  have member : x ∈ E d j := by
    intro a ha
    rcases lt_or_gt_of_ne ha with h'|h'
    · have e := h.2 a h'
      rw [origin,start,eval] at e
      exact (mul_eq_zero.mp e).resolve_left (pow_ne_zero _ (by simp))
    · exact h.1 a h'
  let u : E d j := ⟨x,member⟩
  have z : u ≠ 0 := fun e => n (congrArg Subtype.val e)
  have e : H x x = _ := definite u
  rw [signature,start,e,← mul_assoc,← mul_pow]
  rw [neg_mul_neg,one_mul,one_pow,one_mul,Complex.ofReal_re]
  exact positive u z

set_option maxHeartbeats 600000 in
theorem positiveOpen (j : ℕ) :
    ∀ᶠ s in 𝓝 (0 : Base d), ∀ x ∈ Metric.sphere (0 : Fiber d) 1, Pure s j x →
      0 < signature j (frame s x) := by
  apply (isCompact_sphere (0 : Fiber d) 1).eventually_forall_of_forall_eventually
  intro x hx
  have n : x ≠ 0 := by rintro rfl; simp at hx
  by_cases h : Pure (0 : Base d) j x
  · have t := (cont (d := d)).prodMk (cont (d := d))
    have v := (formCont (d := d)).comp t
    have u := (continuous_const (y := (-1:ℂ)^j)).mul v
    have c : Continuous (fun p : Base d × Fiber d => signature j (frame p.1 p.2)) := Complex.continuous_re.comp u
    exact ((c.continuousAt (x := (0,x))).eventually (lt_mem_nhds (positiveZero j x h n))).mono
      fun _ q _ => q
  unfold Pure at h
  rw [not_and_or] at h
  rcases h with h|h
  · push Not at h
    obtain ⟨a,ha,ne⟩ := h
    have c : Continuous (fun p : Base d × Fiber d => p.2 a) :=
      (continuous_apply a).comp continuous_snd
    filter_upwards [c.continuousAt (x := (0,x)) |>.eventually_ne ne] with p hp h'
    exact False.elim (hp (h'.1 _ ha))
  · push Not at h
    obtain ⟨a,ha,ne⟩ := h
    have c : Continuous (fun p : Base d × Fiber d =>
        H (col p.1 (support a)) (frame p.1 p.2)) := by
      have t : Continuous (fun s => col s (support a)) :=
        continuous_iff_continuousAt.mpr fun s => (hol s _).continuousAt
      have k := (t.comp (continuous_fst (Y := Fiber d))).prodMk (cont (d := d))
      have r := (formCont (d := d)).comp k
      exact r
    filter_upwards [c.continuousAt (x := (0,x)) |>.eventually_ne ne] with p hp h'
    exact False.elim (hp (h'.2 _ ha))

theorem polarized (d : ℕ) :
    ∀ᶠ s in 𝓝 (0 : Base d), ∀ j : Fin (d+1), ∀ x : Fiber d, x ≠ 0 →
      Pure s j x → 0 < signature j (frame s x) := by
  refine eventually_all.mpr fun j => ?_
  filter_upwards [positiveOpen (d := d) j.val] with s hs v ne hp
  let c : ℂ := (‖v‖ : ℂ)⁻¹
  have m : c • v ∈ Metric.sphere (0 : Fiber d) 1 := by
    rw [Metric.mem_sphere,dist_zero_right]
    exact norm_smul_inv_norm (𝕜 := ℂ) ne
  have f : frame s (c • v) = c • frame s v := by
    simp only [frame,Finset.smul_sum,Pi.smul_apply,smul_eq_mul,smul_smul]
  have hz : Pure s j (c • v) := by
    constructor
    · intro a h
      simp [hp.1 a h]
    · intro a h
      rw [f,← one_smul ℂ (col s (support a)),Polar.scale,hp.2 a h,mul_zero]
  have b := hs _ m hz
  rw [signature,f,Polar.scale,← Complex.normSq_eq_conj_mul_self,
    Complex.normSq_eq_norm_sq,mul_left_comm,Complex.re_ofReal_mul] at b
  exact pos_of_mul_pos_right b (sq_nonneg _)

#print axioms size
#print axioms origin
#print axioms hol
#print axioms action
#print axioms horizontal
#print axioms transverse
#print axioms positiveOpen
#print axioms polarized

theorem independent (d : ℕ) : ∀ᶠ s in 𝓝 (0 : Base d), Function.Injective (frame s) := by
  filter_upwards [polarized d] with s h v w e
  have zero : frame s (v-w) = 0 := by
    simp only [frame, Pi.sub_apply,sub_smul,Finset.sum_sub_distrib]
    exact sub_eq_zero.mpr e
  by_contra ne
  have p : Pure s d (v-w) := by
    constructor
    · intro a ha
      exact False.elim ((Nat.not_lt.mpr (Nat.le_of_lt_succ (depth a))) ha)
    · intro a _
      rw [zero]
      simp [H]
  have b := h (Fin.last d) (v-w) (sub_ne_zero.mpr ne) p
  simp [zero,signature,H] at b

#print axioms independent
end Germ
