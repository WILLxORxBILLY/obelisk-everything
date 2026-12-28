import Parity
open Finset Filter Topology
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Cube.Both
variable {D : Type} [DecidableEq D] [Fintype D]

lemma commute (i j : Site D) (e : i.1 = j.1) (u : Ket D) :
    P j (P i u) = P i (P j u) := by
  ext z
  cases k : j.1
  · simp [P,e,k,mul_left_comm]
  · have h : shift i.2 (shift j.2 z) = shift j.2 (shift i.2 z) := by
      funext x
      by_cases a : x ∈ hood i.2 <;> by_cases b : x ∈ hood j.2 <;> simp [shift,a,b]
    simp [P,e,k,h]

lemma contP (i : Site D) : Continuous (P i) := by
  apply Isometry.continuous
  apply Isometry.of_dist_eq
  intro u v
  rw [dist_eq_norm,dist_eq_norm,← normP i (u-v),sub_eq_add_neg u,pAdd,pNeg,sub_eq_add_neg]

lemma contCorr (i j : Site D) : Continuous (fun u => corr u i j) :=
  ((contP i).inner (𝕜 := ℂ) (contP j)).norm

lemma contPay (w : Law D) : Continuous (payoff w) := by
  unfold payoff
  exact continuous_finsetSum _ fun i _ => continuous_finsetSum _ fun j _ =>
    continuous_const.mul (contCorr i j)

def active (u : Ket D) : Prop := (∀ i : Site D, ⟪u,P i u⟫_ℂ = 0) ∧
    (∀ i j : Site D, i.1 = j.1 → 0 < corr u i j)

lemma center (a : D) (s : ℂ) (hs : s = 1 ∨ s = -1) (u : Ket D)
    (hu : rev a u = s • u) (i : Site D) : ⟪u,P i u⟫_ℂ = 0 := by
  have e := revIsom a u (P i u)
  have t : rev a (P i u) = -P i (rev a u) := by rw [anti,neg_neg]
  rw [t,hu] at e
  rcases hs with rfl|rfl <;> simp only [one_smul,neg_one_smul,pNeg,neg_neg,
    inner_neg_right,inner_neg_left] at e <;> linear_combination -e / 2

lemma perturb (i j : Site D) (e : i.1 = j.1) (u : Ket D) (nz : u ≠ 0)
    (zero : ¬ 0 < corr u i j) (t : ℝ) (ht : 0 < t) :
    0 < corr (u + (t:ℂ) • P i (P j u)) i j := by
  have z : ⟪P i u,P j u⟫_ℂ = 0 :=
    norm_eq_zero.mp (le_antisymm (le_of_not_gt zero) (norm_nonneg _))
  have z' : ⟪P j u,P i u⟫_ℂ = 0 := by rw [← inner_conj_symm,z,map_zero]
  unfold corr
  rw [pAdd,pAdd,pScale,pScale,pp,commute _ _ e,pp]
  simp only [inner_add_left,inner_add_right,inner_smul_left,inner_smul_right,z,z',
    inner_self_eq_norm_sq_to_K,normP,Complex.conj_ofReal,mul_zero,add_zero,zero_add]
  have p := norm_pos_iff.mpr nz
  apply norm_pos_iff.mpr
  intro h
  have k : t*‖u‖^2+t*‖u‖^2=0 := by
    apply Complex.ofReal_injective
    simpa only [Complex.ofReal_add,Complex.ofReal_mul,Complex.ofReal_pow,Complex.ofReal_zero] using! h
  linarith [show 0 < t*‖u‖^2 by positivity]

lemma fill (a : D) (s : ℂ) (I : Finset (Site D × Site D)) (U : Set (Ket D)) (o : IsOpen U)
    (u : Ket D) (hu : u ∈ U) (nz : u ≠ 0) (h : rev a u = s • u) :
    ∃ v ∈ U, v ≠ 0 ∧ rev a v = s • v ∧ ∀ ij ∈ I, ij.1.1 = ij.2.1 → 0 < corr v ij.1 ij.2 := by
  induction I using Finset.induction_on generalizing U u with
  | empty => exact ⟨u,hu,nz,h,by simp⟩
  | @insert ij I _ ih =>
    obtain ⟨i,j⟩ := ij
    by_cases eq : i.1 = j.1
    · let V := U ∩ {v | 0 < corr v i j}
      have ov : IsOpen V := o.inter (isOpen_lt continuous_const (contCorr i j))
      have w : ∃ v ∈ V, v ≠ 0 ∧ rev a v = s • v := by
        by_cases z : 0 < corr u i j
        · exact ⟨u,⟨hu,z⟩,nz,h⟩
        let g := fun t : ℝ => u + (t:ℂ) • P i (P j u)
        have c : Continuous g := by unfold g; fun_prop
        have a0 : g 0 ∈ U ∩ {v | v ≠ 0} := by simpa [g] using And.intro hu nz
        have op : IsOpen (U ∩ {v : Ket D | v ≠ 0}) := o.inter (isOpen_ne_fun continuous_id continuous_const)
        have m : ∀ᶠ t in 𝓝[>] (0:ℝ), g t ∈ U ∩ {v | v ≠ 0} :=
          ((c.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).eventually (op.mem_nhds a0))
        obtain ⟨t,⟨ht,nt⟩,pt⟩ := (m.and self_mem_nhdsWithin).exists
        refine ⟨g t,⟨ht,perturb _ _ eq u nz z t pt⟩,nt,?_⟩
        have b (k) (v : Ket D) : rev a (P k v) = -P k (rev a v) := by rw [anti,neg_neg]
        unfold g
        rw [revAdd,revScale,b,b,h,pNeg,neg_neg,pScale,pScale,smul_add,smul_comm s (t:ℂ)]
      obtain ⟨v,hv,nv,d⟩ := w
      obtain ⟨x,hx,nx,h1,h2⟩ := ih V ov v hv nv d
      refine ⟨x,hx.1,nx,h1,?_⟩
      intro ij hi
      rcases mem_insert.mp hi with rfl|hl
      · exact fun _ => hx.2
      · exact h2 _ hl
    · obtain ⟨v,hv,nv,d,b⟩ := ih U o u hu nz h
      refine ⟨v,hv,nv,d,?_⟩
      intro ij hi
      rcases mem_insert.mp hi with rfl|hl
      · exact fun e => (eq e).elim
      · exact b _ hl

lemma payScale (w : Law D) (u : Ket D) (c : ℂ) :
    payoff w (c • u) = ‖c‖^2 * payoff w u := by
  unfold payoff
  simp only [corr,pScale,inner_smul_left,inner_smul_right,norm_mul,
    Complex.norm_conj,mul_sum]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring

lemma clean (a : D) (w : Law D) (u : Ket D) (hu : ‖u‖ = 1) (b : ℝ)
    (h : b < payoff w u) :
    ∃ v : Ket D, ‖v‖ = 1 ∧ active v ∧ b < payoff w v := by
  let U := {v : Ket D | b*‖v‖^2 < payoff w v}
  have o : IsOpen U := isOpen_lt (by fun_prop) (contPay w)
  obtain ⟨s,x,hs,hx,z⟩ := signSector a w u b (by simpa [hu])
  have nz : x ≠ 0 := by
    intro e
    rw [e,show (0 : Ket D) = (0:ℂ) • u by simp,payScale] at z
    simp at z
  obtain ⟨v,hv,nv,d,k⟩ := fill a s univ U o x z nz hx
  let c : ℂ := (‖v‖ : ℂ)⁻¹
  have nc : ‖c‖ = ‖v‖⁻¹ := by simp [c]
  have p := norm_pos_iff.mpr nv
  refine ⟨c • v,by rw [norm_smul,nc,inv_mul_cancel₀ p.ne'],⟨?_,?_⟩,?_⟩
  · intro i
    exact center a s hs _ (by rw [revScale,d,smul_comm]) i
  · intro i j e
    have m : 0 < ‖⟪P i v,P j v⟫_ℂ‖ := k (i,j) (mem_univ _) e
    simp only [corr,pScale,inner_smul_left,inner_smul_right,norm_mul,Complex.norm_conj,nc]
    positivity
  · rw [payScale,nc,inv_pow,inv_mul_eq_div,lt_div_iff₀ (by positivity)]
    exact hv

def chosen (w : Law D) := {v | ∃ u : Ket D, ‖u‖ = 1 ∧ active u ∧ payoff w u = v}
variable [Nonempty D]
theorem unchanged (w : Law D) : sSup (chosen w) = g w := by
  obtain ⟨a⟩ := ‹Nonempty D›
  obtain ⟨u,_,hu,_⟩ := axes (D := D)
  obtain ⟨v,hv,hact,_⟩ := clean a w u hu (payoff w u - 1) (by linarith)
  have m : (chosen w).Nonempty := ⟨_,v,hv,hact,rfl⟩
  have bound : ∀ z ∈ chosen w, z ≤ g w := by
    rintro _ ⟨x,hx,_,rfl⟩
    exact valueBound _ _ hx
  refine le_antisymm (csSup_le m bound) (csSup_le ⟨_,u,hu,rfl⟩ ?_)
  rintro _ ⟨x,hx,rfl⟩
  by_contra! bad
  obtain ⟨y,hy,hc,p⟩ := clean a w x hx _ bad
  exact (not_lt_of_ge (le_csSup ⟨_,bound⟩ (show payoff w y ∈ chosen w from ⟨y,hy,hc,rfl⟩))) p

theorem fullShell : sInf (Set.range (fun w : Law D => sSup (chosen w))) = G₂ D := by
  simp only [unchanged,G₂]

end Cube.Both
