import Cost
open Filter Topology Finset
open scoped InnerProductSpace
noncomputable section
namespace Cube.Both
variable {D : Type} [DecidableEq D] [Fintype D]

def costs (w : Law D) (K : ℝ) : Set ℝ := {a | ∃ u : Ket D,
    ‖u‖ = 1 ∧ fits K u ∧ payoff w u = a}
def ceiling (K : ℝ) (w : Law D) := sSup (costs w K)
def optimizedCost (n : ℕ) (K : ℝ) := sInf (Set.range (ceiling (D := Dim n) K))

lemma single (K : ℝ) (hk : 1 ≤ K) (v : Ket D) (h : branch v) : fits K v :=
  ⟨Unit,inferInstance,fun _ => v,fun _ => 1,fun _ => h,by simp,by simpa⟩

lemma admissibleProduct (w : Law D) (K : ℝ) (hk : 1 ≤ K)
    (v : X D → Spin) (h : ‖tens v‖ = 1) (unit : ∀ x, ip (v x) (v x) = 1) : payoff w (tens v) ≤ ceiling K w := by
  have up : BddAbove (costs w K) := by
    refine ⟨g w,?_⟩
    rintro _ ⟨u,hu,_,rfl⟩
    exact valueBound w u hu
  exact le_csSup up ⟨_,h,single K hk _ (primalBranch v unit),rfl⟩

theorem pureSeeds : ∃ u : Seed D → Ket D, (∀ s, ‖u s‖ = 1) ∧ (∀ s, ∃ v, u s = tens v ∧ (∀ x, ip (v x) (v x) = 1)) ∧
    ∀ x y, ¬inc x y → (Fintype.card (Seed D) : ℝ) ≤
      18 * ∑ s, corr (u s) (false,x) (true,y) := by
  let f : Spin := fun b => if b then 0 else 1
  let h : Spin := fun _ => (Real.sqrt 2 : ℂ) / 2
  have hf : ip f f = 1 := by simp [ip,f]
  have hh : ip h h = 1 := by
    have q : (Real.sqrt 2 : ℂ)^2 = 2 := by exact_mod_cast Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
    simp [ip,h,map_ofNat]
    linear_combination q / 2
  let v (s : Seed D) (x : X D) := if label s.1 x = s.2 then f else h
  let u (s : Seed D) := tens (v s)
  have unit (s : Seed D) : ‖u s‖ = 1 := by
    have e := tensorDot (v s) (v s)
    have a (k : X D) : ip (v s k) (v s k) = 1 := by unfold v; split <;> assumption
    rw [inner_self_eq_norm_sq_to_K] at e
    simp only [a,prod_const_one] at e
    have b : ‖u s‖^2 = 1 := by
      have w := congrArg (fun z : ℂ => ‖z‖) e
      simpa [u,norm_pow,abs_of_nonneg] using w
    nlinarith [norm_nonneg (u s)]
  have l (s : Seed D) (x : X D) (e : label s.1 x = s.2) : P (false,x) (u s) = u s := by
    ext z
    simp only [P,PiLp.toLp_apply,u,tens,Bool.false_eq_true,ite_false]
    rw [← mul_prod_erase _ _ (mem_univ x)]
    cases b : z x <;> simp [signZ,v,e,f]
  have r (s : Seed D) (y : X D) (e : label s.1 y = s.2) : P (true,y) (u s) = u s := by
    ext z
    simp only [P,PiLp.toLp_apply,u,tens,ite_true]
    apply prod_congr rfl
    intro k _
    by_cases a : k ∈ hood y
    · have b : label s.1 k ≠ s.2 := e ▸ separate s.1 k y ((near _ _).mp a)
      simp [v,b,h]
    · simp [shift,a]
  refine ⟨u,unit,fun s => ⟨v s,rfl,fun _ => by unfold v; split <;> assumption⟩,?_⟩
  intro x y n
  have t : (Fintype.card (Seed D) : ℝ) ≤ 18 * (bucket x y).card := by exact_mod_cast freq x y n
  refine t.trans (mul_le_mul_of_nonneg_left ?_ (by norm_num))
  calc
    _ = ∑ _ ∈ bucket x y, (1:ℝ) := by simp
    _ ≤ ∑ s ∈ bucket x y, corr (u s) (false,x) (true,y) := by
      refine sum_le_sum fun s hs => ?_
      obtain ⟨_,a,b⟩ := mem_filter.mp hs
      simp [corr,l s x a,r s y b,inner_self_eq_norm_sq_to_K,unit]
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun _ _ _ => norm_nonneg _)

theorem pureAxes : ∃ a b : Ket D, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ (∃ v, a = tens v ∧ (∀ x, ip (v x) (v x) = 1)) ∧ (∃ v, b = tens v ∧ (∀ x, ip (v x) (v x) = 1)) ∧
    (∀ x y, corr a (false,x) (false,y) = 1) ∧
    (∀ x y, corr b (true,x) (true,y) = 1) := by
  let f : Spin := fun b => if b then 0 else 1
  let g : Spin := fun _ => (Real.sqrt 2 : ℂ) / 2
  have e : zz f = f := by funext b; cases b <;> simp [zz,f,signZ]
  have a := unitTensor (D := D) f (by simp [ip,f])
  have ig : ip g g = 1 := by
    have q : (Real.sqrt 2 : ℂ)^2 = 2 := by exact_mod_cast Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)
    simp [ip,g,map_ofNat]
    linear_combination q / 2
  have b := unitTensor (D := D) g ig
  refine ⟨_,_,a,b,⟨_,rfl,fun _ => by simp [ip,f]⟩,⟨_,rfl,fun _ => ig⟩,?_,?_⟩
  · intro x y
    simp [corr,actL,e,inner_self_eq_norm_sq_to_K,a]
  · intro x y
    have eq : xx g = g := rfl
    simp [corr,actR,eq,inner_self_eq_norm_sq_to_K,b]

lemma blockIntegral {K : Type} [Fintype K] (N₀ : ℝ) (hk : 1 ≤ N₀) (w : Law D) (u : K → Ket D) (hu : ∀ k, ‖u k‖ = 1)
    (pure : ∀ k, ∃ v, u k = tens v ∧ (∀ x, ip (v x) (v x) = 1)) :
    (∑ i, ∑ j, w.q i j * (∑ k, corr (u k) i j)) ≤ Fintype.card K * ceiling N₀ w := by
  have t := sum_le_sum (s := univ) (fun k _ => show payoff w (u k) ≤ ceiling N₀ w by
    obtain ⟨v,hv,z⟩ := pure k
    rw [hv]
    exact admissibleProduct w N₀ hk _ (hv ▸ hu k) z)
  simp only [sum_const,card_univ,nsmul_eq_mul,payoff] at t
  simp only [mul_sum]
  rw [sum_comm] at t
  simpa only [sum_comm (s := (univ : Finset K)) (t := (univ : Finset (Site D)))] using t

lemma blockRest (N₀ : ℝ) (hk : 1 ≤ N₀) (w : Law D) : 1 - edgeMass w ≤ 20 * ceiling N₀ w := by
  obtain ⟨u,hu,pure,z⟩ := pureSeeds (D := D)
  obtain ⟨a,b,ha,hb,⟨v,rfl,hv⟩,⟨d,rfl,hd⟩,l,r⟩ := pureAxes (D := D)
  let a := tens v
  let b := tens d
  let N := (Fintype.card (Seed D) : ℝ)
  have hn : 0 < N := by unfold N; positivity
  have pt (i j : Site D) : N * (w.q i j - (if j ∈ nb i then w.q i j else 0)) ≤
      N * (w.q i j * corr a i j) + N * (w.q i j * corr b i j) +
      18 * (w.q i j * (∑ s, corr (u s) i j)) := by
    have aa : 0 ≤ corr a i j := norm_nonneg _
    have bb : 0 ≤ corr b i j := norm_nonneg _
    have cc : 0 ≤ ∑ s, corr (u s) i j := sum_nonneg fun _ _ => norm_nonneg _
    have qw := w.nn i j
    split_ifs with e
    · rw [sub_self,mul_zero]; positivity
    have p : N ≤ N * corr a i j + N * corr b i j + 18 * ∑ s, corr (u s) i j := by
      obtain ⟨s,x⟩ := i
      obtain ⟨t,y⟩ := j
      cases s <;> cases t
      · rw [l,mul_one]; exact (le_add_of_nonneg_right (by positivity)).trans (le_add_of_nonneg_right (by positivity))
      · have c : ¬inc x y := by simpa [support] using e
        exact (z x y c).trans (le_add_of_nonneg_left (by positivity))
      · have c : ¬inc y x := by simpa [support,incSym x y] using e
        simp_rw [corrSym _ (true,x) (false,y)]
        exact (z y x c).trans (le_add_of_nonneg_left (by
          have v : 0 ≤ corr a (false,y) (true,x) := norm_nonneg _
          have d : 0 ≤ corr b (false,y) (true,x) := norm_nonneg _
          positivity))
      · rw [r,mul_one]; exact (le_add_of_nonneg_left (by positivity)).trans (le_add_of_nonneg_right (by positivity))
    linarith only [mul_le_mul_of_nonneg_left p qw]
  have t := sum_le_sum (s := univ) (fun i _ => sum_le_sum (s := univ) (fun j _ => pt i j))
  simp only [sum_add_distrib,← mul_sum,sum_sub_distrib,w.total,← sum_filter,
    filter_mem_eq_inter,univ_inter] at t
  apply le_of_mul_le_mul_left _ hn
  have k : N * (1-edgeMass w) ≤ N * payoff w a + N * payoff w b +
      18 * ∑ i, ∑ j, w.q i j * ∑ s, corr (u s) i j := t
  have m : (∑ i, ∑ j, w.q i j * ∑ s, corr (u s) i j) ≤ N*ceiling N₀ w := blockIntegral N₀ hk w u hu pure
  linarith only [k,m,mul_le_mul_of_nonneg_left (admissibleProduct w N₀ hk v ha hv) hn.le,
    mul_le_mul_of_nonneg_left (admissibleProduct w N₀ hk d hb hd) hn.le]

lemma productEvery (n : ℕ) (K : ℝ) (hk : 1 ≤ K) (w : Law (Dim n)) :
    productValue n / (root n + 20*productValue n) ≤ ceiling K w := by
  let r := (n:ℝ)+1
  have h : 0 < r := by unfold r; positivity
  have z : 0 ≤ 1-1/r := sub_nonneg.mpr ((div_le_iff₀ h).mpr (by unfold r; linarith))
  have e : (Real.sqrt (1-1/r))^2 + (1/Real.sqrt r)^2 = 1 := by
    rw [Real.sq_sqrt z,div_pow,Real.sq_sqrt h.le]
    ring
  obtain ⟨v,hv,a,b⟩ := edgeSpin _ _ (Real.sqrt_nonneg _) (by positivity) e
  let u : Ket (Dim n) := tens (fun _ => v)
  have hr : 0 < root n := by unfold root; positivity
  have nn : 0 ≤ productValue n := by unfold productValue; positivity
  have ed (x y : X (Dim n)) (hxy : inc x y) :
      corr u (false,x) (true,y) = productValue n / root n := by
    unfold u
    rw [edgeFactor _ hv _ _ hxy,a,b,show root n = Real.sqrt r by simp [root,r,Dim]]
    simp [Dim,productValue,r,div_eq_mul_inv,mul_comm]
  have p : edgeMass w * (productValue n / root n) ≤ ceiling K w := by
    refine le_trans ?_ (admissibleProduct w K hk _ (unitTensor v hv) (fun _ => hv))
    unfold edgeMass payoff
    rw [sum_mul]
    refine sum_le_sum fun i _ => ?_
    rw [sum_mul]
    refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg (subset_univ (nb i))
      (fun j _ _ => mul_nonneg (w.nn i j) (norm_nonneg _)))
    apply le_of_eq
    apply sum_congr rfl
    intro j hj
    obtain ⟨s,x⟩ := i
    obtain ⟨t,y⟩ := j
    obtain ⟨ne,inc⟩ := (support _ _).mp hj
    cases s <;> cases t <;> try exact (ne rfl).elim
    · exact congrArg (w.q _ _ * ·) (ed x y inc).symm
    · rw [corrSym]
      exact congrArg (w.q _ _ * ·) (ed y x ((incSym _ _).mp inc)).symm
  rw [← mul_div_assoc,div_le_iff₀ hr] at p
  rw [div_le_iff₀ (by positivity)]
  linarith only [p,mul_le_mul_of_nonneg_right (blockRest K hk w) nn]

theorem sharpCoherent (L : ℕ → ℝ) (hL : ∀ n, 1 ≤ L n)
    (slow : Tendsto (fun n => scale n * Real.log (L n)) atTop (𝓝 0)) :
    Tendsto (fun n => root n * optimizedCost n (L n)) atTop (𝓝 benchmark) := by
  have p : Tendsto productValue atTop (𝓝 benchmark) := productLimit
  have low (n : ℕ) : ∀ x ∈ Set.range (ceiling (D := Dim n) (L n)),
      productValue n / (root n+20*productValue n) ≤ x := by
    rintro _ ⟨w,rfl⟩
    exact productEvery _ _ (hL n) w
  apply tendsto_order.2
  constructor
  · intro a ha
    have h : Tendsto (fun n => 1+20*productValue n/root n) atTop (𝓝 1) := by
      simpa using (tendsto_const_nhds (x := (1:ℝ))).add ((p.const_mul 20).div_atTop roots)
    have m : Tendsto (fun n => productValue n / (1+20*productValue n/root n))
        atTop (𝓝 benchmark) := by simpa using! p.div h one_ne_zero
    filter_upwards [m.eventually (lt_mem_nhds ha)] with n hn
    have hr : 0 < root n := by unfold root; positivity
    refine lt_of_lt_of_le hn (le_trans (le_of_eq ?_)
      (mul_le_mul_of_nonneg_left (le_csInf ⟨_,edges (Dim n),rfl⟩ (low n)) hr.le))
    field_simp
  · intro a ha
    let s := (a-benchmark)/6
    have hs : 0 < s := by unfold s; linarith
    have z : benchmark < a-3*s := by unfold s; linarith
    filter_upwards [eventualBound L slow s hs,p.eventually (gt_mem_nhds z)] with n ub hn
    have hr : 0 < root n := by unfold root; positivity
    have w := csInf_le ⟨_,low n⟩ (Set.mem_range_self (f := ceiling (L n)) (edges (Dim n)))
    refine lt_of_le_of_lt (mul_le_mul_of_nonneg_left w hr.le)
      (lt_of_le_of_lt (b := productValue n + 3*s) ?_ (by linarith))
    rw [mul_comm,← le_div_iff₀ hr]
    obtain ⟨x,_,hx,_,⟨v,rfl,unit⟩,_⟩ := pureAxes (D := Dim n)
    refine csSup_le ⟨_,_,hx,single _ (hL n) _ (primalBranch v unit),rfl⟩ ?_
    rintro _ ⟨y,hy,c,rfl⟩
    rw [le_div_iff₀ hr,mul_comm]
    exact (ub y hy c).le

def residual (L : ℕ → ℝ) (n : ℕ) := root n * (optimum n - optimizedCost n (L n))

theorem exactReduction (L : ℕ → ℝ) (hL : ∀ n, 1 ≤ L n)
    (slow : Tendsto (fun n => scale n * Real.log (L n)) atTop (𝓝 0)) (c : ℝ) :
    Tendsto (fun n => root n * signedG (Dim n)) atTop (𝓝 c) ↔
    Tendsto (residual L) atTop (𝓝 (c-benchmark)) := by
  simp only [signedTransfer]
  have t := sharpCoherent L hL slow
  unfold residual
  simp only [mul_sub]
  constructor
  · exact fun h => h.sub t
  · intro h
    simpa only [sub_add_cancel] using! h.add t
end Cube.Both
