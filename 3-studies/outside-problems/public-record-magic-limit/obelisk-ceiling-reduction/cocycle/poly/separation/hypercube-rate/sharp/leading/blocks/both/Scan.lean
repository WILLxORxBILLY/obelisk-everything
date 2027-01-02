import Depth
open Finset
noncomputable section
namespace Cube.Both
variable {I : Type} [Fintype I] [DecidableEq I]
variable (N : I → Finset I) (μ : I → ℝ) (t : ℝ)
def later {n : ℕ} (w : Fin n → I) (i : Fin n) : Prop := ∃ j, i < j ∧ w i ∈ N (w j)
def earlier {n : ℕ} (w : Fin n → I) (i : Fin n) : Prop := ∃ j, j < i ∧ w i ∈ N (w j)
def lonely {n : ℕ} (w : Fin n → I) (i : Fin n) : Prop := ∀ j, j ≠ i → w i ∉ N (w j)
open scoped Classical
def toll (x : I) (p : Prop) := μ x + t + if p then t⁻¹ else 0
def sweep {n : ℕ} (w : Fin n → I) := ∏ i, toll μ t (w i) (later N w i)
def weight {n : ℕ} (w : Fin n → I) :=
  ∏ i, if lonely N w i then μ (w i) else 1
def charge (n d : ℕ) := (∑ i, μ i) + Fintype.card I*t + n*(d:ℝ)*t⁻¹
omit [DecidableEq I] [Fintype I] in
lemma tollpos (h : ∀ i, 0 ≤ μ i) (ht : 0 < t) (x : I) (p : Prop) :
    0 ≤ toll μ t x p := by unfold toll; split <;> have := h x <;> positivity

omit [DecidableEq I] [Fintype I] in
lemma sweepPair {n : ℕ} (w : Fin n → I) (h : ∀ i, 0 ≤ μ i) (ht : 0 < t) :
    2*weight N μ w ≤ sweep N μ t w + sweep N μ t (w ∘ Fin.rev) := by
  have r : sweep N μ t (w ∘ Fin.rev) = ∏ i, toll μ t (w i) (earlier N w i) := by
    unfold sweep
    apply Fintype.prod_equiv Fin.revPerm
    intro i
    change toll _ _ (w i.rev) _ = toll _ _ (w i.rev) _
    have e : later N (w ∘ Fin.rev) i ↔ earlier N w i.rev := by
      constructor
      · rintro ⟨j,a,b⟩; exact ⟨j.rev,Fin.rev_lt_rev.mpr a,b⟩
      · rintro ⟨j,a,b⟩
        refine ⟨j.rev,?_,by simpa using b⟩
        simpa using Fin.rev_lt_rev.mpr a
    rw [e]; rfl
  rw [r]
  let F := fun i => toll μ t (w i) (later N w i)
  let B := fun i => toll μ t (w i) (earlier N w i)
  have fp (i) : 0 ≤ F i := tollpos _ _ h ht _ _
  have bp (i) : 0 ≤ B i := tollpos _ _ h ht _ _
  have pt (i) : (if lonely N w i then μ (w i) else 1)^2 ≤ F i * B i := by
    have l : t ≤ F i := by unfold F toll; split <;> linarith [h (w i),inv_pos.mpr ht]
    have b : t ≤ B i := by unfold B toll; split <;> linarith [h (w i),inv_pos.mpr ht]
    split_ifs with c
    · rw [sq]
      exact mul_le_mul (by unfold F toll; split <;> linarith [inv_pos.mpr ht])
        (by unfold B toll; split <;> linarith [inv_pos.mpr ht]) (h _) (fp _)
    · unfold lonely at c
      push Not at c
      obtain ⟨j,ne,p⟩ := c
      rw [one_pow,← inv_mul_cancel₀ ht.ne']
      rcases lt_or_gt_of_ne ne with a|a
      · rw [mul_comm t⁻¹]
        exact mul_le_mul l (by unfold B toll; rw [ite_eq_left (show earlier N w i from ⟨j,a,p⟩)]
                               linarith [h (w i)]) (inv_pos.mpr ht).le (fp _)
      · exact mul_le_mul (by unfold F toll; rw [ite_eq_left (show later N w i from ⟨j,a,p⟩)]
                             linarith [h (w i)]) b ht.le (fp _)
  have b : weight N μ w ^ 2 ≤ (∏ i, F i) * (∏ i, B i) := by
    rw [weight,← prod_pow,← prod_mul_distrib]
    exact prod_le_prod₀ (fun _ _ => sq_nonneg _) (fun i _ => pt i)
  have a : 0 ≤ ∏ i, F i := prod_nonneg fun i _ => fp i
  have c : 0 ≤ ∏ i, B i := prod_nonneg fun i _ => bp i
  change 2 * _ ≤ (∏ i, F i)+(∏ i, B i)
  nlinarith only [b,a,c,sq_nonneg ((∏ i, F i)-(∏ i, B i))]

lemma sweepSum (d m : ℕ) (cap : ∀ i, (N i).card ≤ d) (h : ∀ i, 0 ≤ μ i)
    (ht : 0 < t) (n : ℕ) (hn : n ≤ m) :
    (∑ w : Fin n → I, sweep N μ t w) ≤ charge μ t m d ^ n := by
  induction n with
  | zero => simp [sweep]
  | succ n ih =>
    let e := Fin.consEquiv (fun _ : Fin (n+1) => I)
    have one (x : I) (w : Fin n → I) :
        sweep N μ t (e (x,w)) =
          (μ x+t+(if x ∈ univ.biUnion (fun i => N (w i)) then t⁻¹ else 0))*sweep N μ t w := by
      have a : later N (e (x,w)) 0 ↔ x ∈ univ.biUnion (fun i => N (w i)) := by
        simp only [mem_biUnion,mem_univ,true_and]
        constructor
        · rintro ⟨j,z,b⟩
          obtain ⟨k,rfl⟩ := Fin.exists_succ_eq_of_ne_zero z.ne'
          exact ⟨k,b⟩
        · rintro ⟨j,b⟩; exact ⟨j.succ,Fin.succ_pos _,b⟩
      have r (i : Fin n) : later N (e (x,w)) i.succ ↔ later N w i := by
        constructor
        · rintro ⟨j,z,b⟩
          obtain ⟨k,rfl⟩ := Fin.exists_succ_eq_of_ne_zero ((Fin.succ_pos i).trans z).ne'
          exact ⟨k,Fin.succ_lt_succ_iff.mp z,b⟩
        · rintro ⟨j,z,b⟩; exact ⟨j.succ,Fin.succ_lt_succ_iff.mpr z,b⟩
      unfold sweep
      rw [Fin.prod_univ_succ]
      congr 1
      · unfold toll
        simp only [a]
        rfl
      · exact prod_congr rfl fun i _ => by rw [r]; rfl
    rw [← Equiv.sum_comp e,Fintype.sum_prod_type,sum_comm,pow_succ']
    have p : 0 ≤ charge μ t m d := by
      have z : 0 ≤ ∑ i, μ i := sum_nonneg fun i _ => h i
      unfold charge; positivity
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (ih (by omega)) p)
    rw [mul_sum]
    apply sum_le_sum
    intro w _
    simp only [one,← sum_mul]
    apply mul_le_mul_of_nonneg_right _ (prod_nonneg fun i _ => tollpos _ _ h ht _ _)
    rw [sum_add_distrib,sum_add_distrib,sum_const,card_univ,nsmul_eq_mul,
      ← sum_filter,filter_mem_eq_inter,univ_inter,sum_const,nsmul_eq_mul]
    have q := card_biUnion_le (s := univ) (t := fun i => N (w i))
    have v : (univ.biUnion fun i => N (w i)).card ≤ m*d := by
      refine q.trans ((sum_le_card_nsmul _ _ d (fun i _ => cap (w i))).trans ?_)
      simpa using Nat.mul_le_mul_right d (show n ≤ m by omega)
    unfold charge
    have c : ((univ.biUnion fun i => N (w i)).card : ℝ) ≤ m*(d:ℝ) := by exact_mod_cast v
    gcongr

theorem wordBound (d n : ℕ) (cap : ∀ i, (N i).card ≤ d) (h : ∀ i, 0 ≤ μ i)
    (ht : 0 < t) : (∑ w : Fin n → I, weight N μ w) ≤ charge μ t n d ^ n := by
  let e : Equiv.Perm (Fin n → I) :=
    ⟨fun w => w ∘ Fin.rev,fun w => w ∘ Fin.rev,fun w => by ext; simp,fun w => by ext; simp⟩
  have a := sum_le_sum (s := univ) fun w _ => sweepPair N μ t (n := n) w h ht
  rw [← mul_sum,sum_add_distrib,show (∑ w : Fin n → I, sweep N μ t (w ∘ Fin.rev)) =
    ∑ w : Fin n → I, sweep N μ t w from Equiv.sum_comp e (sweep N μ t)] at a
  linarith only [a,sweepSum N μ t d n cap h ht n le_rfl]
end Cube.Both
