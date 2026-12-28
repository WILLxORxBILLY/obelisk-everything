import Obelisk
import Leading

/- Geometry -/
section
open Finset
open scoped ComplexConjugate InnerProductSpace
noncomputable section
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]

def change (s : Finset (X D)) (z : Bits D) : Bits D :=
  fun i => if i ∈ s then !z i else z i
omit [DecidableEq D] in
lemma twicePartial (s : Finset (X D)) (z : Bits D) : change s (change s z) = z := by
  funext i
  by_cases h : i ∈ s <;> simp [change,h]
def perm (s : Finset (X D)) : Bits D ≃ Bits D := ⟨_,_,twicePartial s,twicePartial s⟩
def parity (s : Finset (X D)) (u : Ket D) : Ket D :=
  WithLp.toLp 2 fun z => u (change s z)
def leftZ (u : Ket D) (i : X D) := P (false,i) u
def bias (u : Ket D) (s : Finset (X D)) := |⟪u, parity s u⟫_ℝ|
def response (u : Ket D) (s : Finset (X D)) (i : X D) :=
  |⟪leftZ u i, Complex.I • parity s u⟫_ℝ|

lemma reDot (u v : Ket D) : ⟪u,v⟫_ℝ = (⟪u,v⟫_ℂ).re := by
  rw [PiLp.inner_apply,PiLp.inner_apply,Complex.re_sum]
  exact sum_congr rfl fun _ _ => rfl

lemma parityNorm (s : Finset (X D)) (u : Ket D) : ‖parity s u‖ = ‖u‖ := by
  have t : ⟪parity s u,parity s u⟫_ℂ = ⟪u,u⟫_ℂ := by
    rw [dot,dot]
    exact Fintype.sum_equiv (perm s) _ _ fun _ => rfl
  rw [inner_self_eq_norm_sq_to_K,inner_self_eq_norm_sq_to_K] at t
  have q : ‖parity s u‖^2 = ‖u‖^2 := by exact_mod_cast t
  nlinarith [norm_nonneg (parity s u),norm_nonneg u]

lemma biasCap (u : Ket D) (hu : ‖u‖ = 1) (s : Finset (X D)) : bias u s ≤ 1 := by
  simpa [bias,parityNorm,hu] using abs_real_inner_le_norm u (parity s u)

lemma residual {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (a b : E) (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) :
    ‖b - ⟪a,b⟫_ℝ • a‖^2 = 1 - |⟪a,b⟫_ℝ|^2 := by
  rw [norm_sub_sq_real,real_inner_smul_right,real_inner_comm a b,norm_smul,
    Real.norm_eq_abs,ha,hb,mul_one,sq_abs]
  ring

lemma separatedGram (u : Ket D) (hu : ‖u‖ = 1) (s : Finset (X D)) (i j : X D)
    (hi : i ∈ s) (hj : j ∉ s) :
    |⟪leftZ u i,leftZ u j⟫_ℝ|^2 ≤ 1 - bias u s ^ 2 := by
  let v := leftZ (leftZ u j) i
  have nv : ‖v‖ = 1 := by simp [v,leftZ,normP,hu]
  have a : ⟪v,u⟫_ℝ = ⟪leftZ u i,leftZ u j⟫_ℝ := by
    rw [reDot,reDot,dot,dot]
    congr 1
    apply sum_congr rfl
    intro z _
    cases e : z i <;> cases f : z j <;> simp [v,leftZ,P,signZ,e,f]
  have b : conj ⟪v,parity s u⟫_ℂ = -⟪v,parity s u⟫_ℂ := by
    rw [dot,map_sum,← sum_neg_distrib]
    apply Fintype.sum_equiv (perm s)
    intro z
    simp only [v,leftZ,P,PiLp.toLp_apply,parity,perm,Equiv.coe_fn_mk,twicePartial]
    cases e : z i <;> cases f : z j <;> simp [change,hi,hj,signZ,e,f,mul_comm]
  have c : ⟪v,parity s u⟫_ℝ = 0 := by
    rw [reDot]
    have t := congrArg Complex.re b
    simp only [Complex.conj_re,Complex.neg_re] at t
    linarith
  have p := (parityNorm s u).trans hu
  have w := pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm v
    (u - ⟪parity s u,u⟫_ℝ • parity s u)) 2
  rw [inner_sub_right,real_inner_smul_right,c,mul_zero,sub_zero,a,nv,one_mul,
    residual _ _ p hu,real_inner_comm u (parity s u)] at w
  exact w

lemma tangent (u : Ket D) (hu : ‖u‖ = 1) (s : Finset (X D)) :
    ∃ v : Ket D, ‖v‖^2 = 1 - bias u s ^ 2 ∧
    ∀ i, response u s i = |⟪leftZ u i,v⟫_ℝ| := by
  let a := Complex.I • u
  let b := Complex.I • parity s u
  have eq : ⟪a,b⟫_ℝ = ⟪u,parity s u⟫_ℝ := by
    rw [reDot,reDot]
    simp [a,b,inner_smul_left,inner_smul_right,← mul_assoc]
  refine ⟨b - ⟪a,b⟫_ℝ • a,?_,?_⟩
  · rw [residual _ _ (by simp [a,norm_smul,hu]) (by simp [b,norm_smul,parityNorm,hu]),eq]
    rfl
  · intro i
    have z : ⟪leftZ u i,a⟫_ℝ = 0 := by
      rw [reDot,dot,Complex.re_sum]
      apply sum_eq_zero
      intro w _
      cases e : w i <;> simp [leftZ,a,P,signZ,e] <;> ring
    rw [inner_sub_right,real_inner_smul_right,z,mul_zero,sub_zero]
    rfl

lemma gram {I E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (s : Finset I) (w : I → E) (v : E) (η : ℝ) (hp : 0 ≤ η)
    (h : ∀ i ∈ s, ‖w i‖ = 1)
    (off : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → |⟪w i,w j⟫_ℝ| ≤ η) :
    (∑ i ∈ s, |⟪w i,v⟫_ℝ|)^2 ≤ (s.card:ℝ) * (1 + η * s.card) * ‖v‖^2 := by
  classical
  let f := fun i => if 0 ≤ ⟪w i,v⟫_ℝ then w i else -w i
  have e (i) : ⟪f i,v⟫_ℝ = |⟪w i,v⟫_ℝ| := by
    unfold f
    split
    · exact (abs_of_nonneg ‹_›).symm
    · rw [inner_neg_left,abs_of_neg (lt_of_not_ge ‹_›)]
  have b (i) (hi : i ∈ s) (j) (hj : j ∈ s) :
      ⟪f i,f j⟫_ℝ ≤ (if i = j then 1 else 0) + η := by
    by_cases a : i = j
    · subst j
      unfold f
      split <;> simp [h i hi,hp]
    · rw [ite_eq_right a,zero_add]
      obtain ⟨l,r⟩ := abs_le.mp (off i hi j hj a)
      unfold f
      split_ifs <;> first | exact r | (simp only [inner_neg_left,inner_neg_right]; linarith)
  have t := sum_le_sum (s := s) fun i hi => sum_le_sum (s := s) fun j hj => b i hi j hj
  simp only [← inner_sum,← sum_inner,sum_add_distrib,sum_ite_eq,sum_const,
    nsmul_eq_mul] at t
  have q := pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm (∑ i ∈ s, f i) v) 2
  rw [sq_abs,sum_inner,mul_pow,← real_inner_self_eq_norm_sq] at q
  simp only [e] at q
  refine q.trans (mul_le_mul_of_nonneg_right ?_ (sq_nonneg _))
  refine t.trans ?_
  simp [mul_add,mul_comm,mul_left_comm]
end Cube
end
end

/- Prices -/
section
open Finset
noncomputable section
namespace Cube
variable {B : Type} [Fintype B] [DecidableEq B]

def other (b : B → ℝ) (l : B) := ∏ j ∈ univ.erase l, b j
def fee (d : B → ℝ) (t : ℝ) (l : B) := d l * Real.exp (t - ∑ j, d j)
omit [DecidableEq B] in
lemma totalFee (d : B → ℝ) (t : ℝ) : (∑ l, fee d t l) ≤ Real.exp (t-1) := by
  unfold fee
  rw [← sum_mul]
  refine (mul_le_mul_of_nonneg_right (show (∑ j, d j) ≤ Real.exp ((∑ j, d j)-1) by
    linarith [Real.add_one_le_exp ((∑ j, d j)-1)]) (Real.exp_pos _).le).trans ?_
  rw [← Real.exp_add]
  exact le_of_eq (by ring_nf)

lemma price (b : B → ℝ) (nn : ∀ l, 0 ≤ b l) (t : ℝ) (l : B)
    (h : 1 - b l ≤ t) : other b l ≤ Real.exp (t - ∑ j, (1-b j)) := by
  have a (j : B) (_ : j ∈ univ.erase l) : b j ≤ Real.exp (-(1-b j)) := by
    linarith [Real.add_one_le_exp (-(1-b j))]
  refine (prod_le_prod₀ (fun i _ => nn i) a).trans ?_
  rw [← Real.exp_sum,Real.exp_le_exp,sum_neg_distrib,
    ← sum_erase_add univ (fun j => 1-b j) (mem_univ l)]
  linarith

lemma smallPrice (b : B → ℝ) (cap : ∀ l, 0 ≤ b l ∧ b l ≤ 1) (t : ℝ) (l : B)
    (h : 1 - b l ^ 2 ≤ t) :
    (1 - b l ^ 2) * other b l ^ 2 ≤ fee (fun j => 1-b j^2) t l := by
  have a := price (fun j => b j^2) (fun _ => sq_nonneg _) t l h
  simp only [other,prod_pow] at a
  refine mul_le_mul_of_nonneg_left a ?_
  linarith [h,show b l ^ 2 ≤ 1 by nlinarith [(cap l).1,(cap l).2]]

lemma highPrice (b : B → ℝ) (cap : ∀ l, 0 ≤ b l ∧ b l ≤ 1)
    (t : ℝ) (ht : 0 < t) (l : B) (h : t ≤ 1 - b l ^ 2) :
    other b l ≤ 2/t * fee (fun j => 1-b j) 1 l := by
  refine (price b (fun j => (cap j).1) 1 l (by linarith [(cap l).1])).trans ?_
  unfold fee
  rw [← mul_assoc]
  apply le_mul_of_one_le_left (Real.exp_pos _).le
  rw [div_mul_eq_mul_div,le_div_iff₀ ht]
  nlinarith [sq_nonneg (1-b l)]

lemma young (s k p d A F q : ℝ) (hk : 0 ≤ k) (ha : 0 ≤ A) (hf : 0 ≤ F)
    (hq : 0 < q) (h : s^2 ≤ k*A*d) (b : d*p^2 ≤ F) :
    s*p ≤ q*k/2 + A*F/(2*q) := by
  have e : (s*p)^2 ≤ k*A*F := by
    rw [mul_pow]
    refine (mul_le_mul_of_nonneg_right h (sq_nonneg p)).trans ?_
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left b (mul_nonneg hk ha)
  have m : 2*q*(s*p) ≤ q^2*k+A*F := by
    by_cases z : k = 0
    · rw [z] at e ⊢
      nlinarith [mul_nonneg ha hf,show s*p ≤ 0 by nlinarith]
    · apply le_of_mul_le_mul_left _ (lt_of_le_of_ne hk (Ne.symm z))
      nlinarith only [e,sq_nonneg (q*k-s*p)]
  field_simp
  linarith
end Cube
end
end

/- Counts -/
section
open Finset
noncomputable section
namespace Cube
variable {D B : Type} [Fintype D] [DecidableEq D] [DecidableEq B]
def part (f : X D → B) (y : X D) (l : B) := (hood y).filter (fun x => f x = l)
def friends (f : X D → B) (x : X D) := univ.filter fun i => f i = f x

lemma revH {x y : X D} (h : x ∈ hood y) : y ∈ hood x :=
  (near _ _).mpr ((incSym _ _).mp ((near _ _).mp h))

def quiet (f : X D → B) (b : X D → B → ℝ) (t : ℝ) (x : X D) :=
  (hood x).filter fun y => 1 - b y (f x)^2 ≤ t

def discarded (f : X D → B) (b : X D → B → ℝ) (t : ℝ) (L : ℕ) (y : X D) :=
  (hood y).filter fun x => L < (part f y (f x)).card ∨
    (y ∈ quiet f b t x ∧ (quiet f b t x).card ≤ 2)

theorem discardedBound (f : X D → B) (b : X D → B → ℝ) (t : ℝ) (L K : ℕ)
    (cap : ∀ x, (friends f x).card ≤ K) :
    L * loss (discarded f b t L) ≤ (2*(K:ℝ)+2*L)*Fintype.card (X D) := by
  let bad := discarded f b t L
  let mates := fun x => (friends f x).erase x
  let few := fun x => if (quiet f b t x).card ≤ 2 then quiet f b t x else ∅
  have pt (x y : X D) : (if x ∈ bad y then L else 0) ≤
      (∑ z ∈ mates x, if y ∈ hood x ∩ hood z then 1 else 0) +
      (if y ∈ few x then L else 0) := by
    split_ifs with h h' <;> try omega
    obtain ⟨a,d⟩ := mem_filter.mp h
    rcases d with d|⟨d,e⟩
    · have m : (part f y (f x)).erase x ⊆
          (mates x).filter (fun z => y ∈ hood x ∩ hood z) := by
        intro z hz
        obtain ⟨ne,hz⟩ := mem_erase.mp hz
        obtain ⟨c,e⟩ := mem_filter.mp hz
        exact mem_filter.mpr ⟨mem_erase.mpr ⟨ne,mem_filter.mpr ⟨mem_univ _,e⟩⟩,
          mem_inter.mpr ⟨revH a,revH c⟩⟩
      have p := card_le_card m
      rw [card_erase_of_mem (show x ∈ part f y (f x) from mem_filter.mpr ⟨a,rfl⟩)] at p
      simp only [sum_boole,Nat.cast_id]
      omega
    · exact (h' (by simp [few,e,d])).elim
  have total (x : X D) : (∑ y, if x ∈ bad y then L else 0) ≤ 2*K+2*L := by
    refine (sum_le_sum (s := univ) (fun y _ => pt x y)).trans ?_
    rw [sum_add_distrib,sum_comm]
    apply Nat.add_le_add
    · simp only [sum_boole,filter_mem_eq_inter,univ_inter,Nat.cast_id]
      have z := sum_le_card_nsmul (mates x) (fun i => (hood x ∩ hood i).card) 2
        (fun i hi => hoodOverlap x i (Ne.symm (mem_erase.mp hi).1))
      simp only [smul_eq_mul] at z
      exact z.trans (by rw [mul_comm]; exact Nat.mul_le_mul_left _ ((card_le_card (erase_subset _ _)).trans (cap x)))
    · rw [← sum_filter,filter_mem_eq_inter,univ_inter,sum_const,smul_eq_mul]
      exact Nat.mul_le_mul_right _ (by unfold few; split; assumption; simp)
  have z := sum_le_sum (s := univ) fun x _ => total x
  rw [sum_comm] at z
  simp only [← sum_filter,filter_mem_eq_inter,univ_inter,sum_const,smul_eq_mul,card_univ,
    ← sum_mul] at z
  unfold loss
  rw [mul_comm, mul_comm (2*(K:ℝ)+2*L)]
  exact_mod_cast z
end Cube
end
end

/- StarBlock -/
section
open Finset
open scoped InnerProductSpace
noncomputable section
namespace Cube
variable {D B : Type} [Fintype D] [DecidableEq D] [Fintype B] [DecidableEq B]

def biases (u : Ket D) (f : X D → B) (y : X D) (l : B) := bias u (part f y l)
def factors (u : Ket D) (f : X D → B) : Prop :=
  ∀ y, ∀ i ∈ hood y, corr u (false,i) (true,y) =
    response u (part f y (f i)) i * other (biases u f y) (f i)
def keep (u : Ket D) (f : X D → B) (η : ℝ) (L : ℕ) (y : X D) :=
  hood y \ discarded f (biases u f) (η^2) L y
def groupK (u : Ket D) (f : X D → B) (η : ℝ) (L : ℕ) (y : X D) (l : B) :=
  (keep u f η L y).filter fun x => f x = l

omit [Fintype B] in
lemma sizeK (u : Ket D) (f : X D → B) (η : ℝ) (L : ℕ) (y : X D) (l : B) :
    (groupK u f η L y l).card ≤ L := by
  by_cases z : (groupK u f η L y l).Nonempty
  · obtain ⟨x,hx⟩ := z
    obtain ⟨h0,rfl⟩ := mem_filter.mp hx
    obtain ⟨a,d⟩ := mem_sdiff.mp h0
    have m : groupK u f η L y (f x) ⊆ part f y (f x) := filter_subset_filter _ sdiff_subset
    exact (card_le_card m).trans (le_of_not_gt (fun t => d (mem_filter.mpr ⟨a,Or.inl t⟩)))
  · simp [not_nonempty_iff_eq_empty.mp z]

omit [Fintype B] in
lemma quietGram (u : Ket D) (hu : ‖u‖ = 1) (f : X D → B)
    (η : ℝ) (hp : 0 < η) (L : ℕ) (y : X D) (l : B)
    (low : 1 - biases u f y l ^ 2 ≤ η^2)
    (i : X D) (hi : i ∈ groupK u f η L y l) (j : X D) (_ : j ∈ groupK u f η L y l)
    (ne : i ≠ j) : |⟪leftZ u i,leftZ u j⟫_ℝ| ≤ η := by
  obtain ⟨a,rfl⟩ := mem_filter.mp hi
  obtain ⟨a,b⟩ := mem_sdiff.mp a
  have q : y ∈ quiet f (biases u f) (η^2) i := mem_filter.mpr ⟨revH a,low⟩
  have fail : ¬ quiet f (biases u f) (η^2) i ⊆ hood i ∩ hood j := by
    intro sub
    exact b (mem_filter.mpr ⟨a,Or.inr ⟨q,(card_le_card sub).trans (hoodOverlap i j ne)⟩⟩)
  obtain ⟨z,hz,nz⟩ := not_subset.mp fail
  obtain ⟨m,r⟩ := mem_filter.mp hz
  have p := separatedGram u hu (part f z (f i)) i j (mem_filter.mpr ⟨revH m,rfl⟩)
    (fun h => nz (mem_inter.mpr ⟨m,revH (mem_filter.mp h).1⟩))
  exact (sq_le_sq₀ (abs_nonneg _) hp.le).mp (p.trans r)

theorem oneGroup (u : Ket D) (hu : ‖u‖ = 1) (f : X D → B) (fac : factors u f)
    (η q : ℝ) (hp : 0 < η) (hq : 0 < q) (L : ℕ) (y : X D) (l : B) :
    (∑ i ∈ groupK u f η L y l, corr u (false,i) (true,y)) ≤
    q * (groupK u f η L y l).card / 2 +
    (1+η*L) * fee (fun j => 1-biases u f y j ^ 2) (η^2) l / (2*q) +
    (L * (2/η^2)) * fee (fun j => 1-biases u f y j) 1 l := by
  let b := biases u f y
  let s := groupK u f η L y l
  have cap (j) : 0 ≤ b j ∧ b j ≤ 1 := ⟨abs_nonneg _,biasCap u hu _⟩
  have lim : (s.card:ℝ) ≤ L := by exact_mod_cast sizeK u f η L y l
  have eq : (∑ i ∈ s, corr u (false,i) (true,y)) =
      (∑ i ∈ s, response u (part f y l) i) * other b l := by
    rw [sum_mul]
    apply sum_congr rfl
    intro i hi
    obtain ⟨hi,e⟩ := mem_filter.mp hi
    rw [fac y i (mem_sdiff.mp hi).1,e]
  have up : 0 ≤ fee (fun j => 1-b j^2) (η^2) l :=
    mul_nonneg (by nlinarith [(cap l).1,(cap l).2]) (Real.exp_pos _).le
  have up' : 0 ≤ fee (fun j => 1-b j) 1 l :=
    mul_nonneg (by linarith [(cap l).2]) (Real.exp_pos _).le
  change (∑ i ∈ s, _) ≤ q*s.card/2+(1+η*L)*fee (fun j => 1-b j^2) (η^2) l/(2*q) +
    (L*(2/η^2))*fee (fun j => 1-b j) 1 l
  rw [eq]
  by_cases low : 1-b l^2 ≤ η^2
  · refine le_trans ?_ (le_add_of_nonneg_right (by positivity))
    obtain ⟨v,hv,e⟩ := tangent u hu (part f y l)
    simp_rw [e]
    refine young _ _ _ _ _ _ _ (by positivity) (by positivity) up hq ?_ (smallPrice b cap _ l low)
    have m := gram s (leftZ u) v η hp.le (fun i _ => (normP _ _).trans hu)
      (quietGram u hu f η hp L y l low)
    refine m.trans ?_
    change ‖v‖^2 = 1 - b l ^ 2 at hv
    rw [← hv]
    gcongr
  · refine le_trans ?_ (le_add_of_nonneg_left (by positivity))
    have t : (∑ i ∈ s, response u (part f y l) i) ≤ L := by
      have a := sum_le_card_nsmul s (response u (part f y l)) 1 (fun i _ => by
        simpa [response,leftZ,normP,norm_smul,parityNorm,hu] using
          abs_real_inner_le_norm (leftZ u i) (Complex.I • parity (part f y l) u))
      simpa only [nsmul_eq_mul,mul_one] using a.trans (by simpa using lim : s.card • (1:ℝ) ≤ L)
    rw [mul_assoc (L:ℝ)]
    exact mul_le_mul t (highPrice b cap _ (by positivity) l (le_of_not_ge low))
      (prod_nonneg fun i _ => (cap i).1) (by positivity)

theorem starBlock (u : Ket D) (hu : ‖u‖ = 1) (f : X D → B) (fac : factors u f)
    (η q : ℝ) (hp : 0 < η) (hq : 0 < q) (L : ℕ) (y : X D) :
    (∑ i ∈ keep u f η L y, corr u (false,i) (true,y)) ≤
    q * Fintype.card D / 2 + (1+η*L) * Real.exp (η^2-1) / (2*q) + L*(2/η^2) := by
  have h := sum_le_sum (s := univ) fun l _ => oneGroup u hu f fac η q hp hq L y l
  have e : (∑ l, ((groupK u f η L y l).card:ℝ)) ≤ Fintype.card D := by
    have t := sum_fiberwise (keep u f η L y) f (fun _ => (1:ℝ))
    simp only [sum_const,nsmul_eq_mul,mul_one] at t
    rw [show (∑ l, ((groupK u f η L y l).card:ℝ)) = _ from t]
    exact_mod_cast (card_le_card (show keep u f η L y ⊆ hood y from sdiff_subset)).trans_eq (deg y)
  conv_lhs at h => unfold groupK; rw [sum_fiberwise]
  simp only [sum_add_distrib,← sum_div,← mul_sum] at h
  refine h.trans (add_le_add (add_le_add ?_ ?_) ?_)
  · gcongr
  · exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (totalFee _ _) (by positivity))
      (by positivity)
  · have z := totalFee (fun j => 1-biases u f y j) 1
    rw [sub_self,Real.exp_zero] at z
    exact mul_le_of_le_one_right (by positivity) z
end Cube
end
end

/- Tensor -/
section
open Finset
open scoped ComplexConjugate InnerProductSpace
noncomputable section
namespace Cube
variable {D B : Type} [Fintype D] [DecidableEq D] [DecidableEq B]
def splice (f : X D → B) (l : B) (z w : Bits D) : Bits D :=
  fun i => if f i = l then w i else z i
def blockState (u : Ket D) (f : X D → B) : Prop :=
  ∀ l z w, u (splice f l z w) * u (splice f l w z) = u z * u w

theorem pureTensor (a : X D → Spin) (f : X D → B) : blockState (tens a) f := by
  intro l z w
  simp only [tens,PiLp.toLp_apply,← prod_mul_distrib]
  apply prod_congr rfl
  intro i _
  by_cases e : f i = l <;> simp [splice,e,mul_comm]

def exchangeBits (f : X D → B) (l : B) : Bits D × Bits D ≃ Bits D × Bits D :=
  let g := fun p : Bits D × Bits D => (splice f l p.1 p.2,splice f l p.2 p.1)
  have h : Function.Involutive g := by
    intro p
    ext i <;> by_cases e : f i = l <;> simp [g,splice,e]
  ⟨g,g,h,h⟩

def localDot (u : Ket D) (i : X D) (s : Finset (X D)) :=
  ⟪leftZ u i,parity s u⟫_ℂ

lemma splitDot (u : Ket D) (hu : ‖u‖ = 1) (f : X D → B) (h : blockState u f)
    (i : X D) (l : B) (ne : f i ≠ l) (s t : Finset (X D))
    (a : ∀ j ∈ s, f j ≠ l) (b : ∀ j ∈ t, f j = l) :
    localDot u i (s ∪ t) = localDot u i s * ⟪u,parity t u⟫_ℂ := by
  have unit : ⟪u,u⟫_ℂ = 1 := by rw [inner_self_eq_norm_sq_to_K,hu]; simp
  unfold localDot
  conv_lhs => rw [← mul_one ⟪_,_⟫_ℂ,← unit]
  simp only [dot,sum_mul,mul_sum,← Fintype.sum_prod_type']
  apply Fintype.sum_equiv (exchangeBits f l)
  rintro ⟨w,z⟩
  have e : change s (splice f l z w) = splice f l (change (s ∪ t) z) w := by
    funext j
    by_cases k : f j = l
    · simp [change,splice,k,show j ∉ s from fun m => a j m k]
    · simp [change,splice,k,show j ∉ t from fun m => k (b j m)]
  have d : change t (splice f l w z) = splice f l w (change (s ∪ t) z) := by
    funext j
    by_cases k : f j = l
    · simp [change,splice,k,show j ∉ s from fun m => a j m k]
    · simp [change,splice,k,show j ∉ t from fun m => k (b j m)]
  simp only [exchangeBits,Equiv.coe_fn_mk,parity,PiLp.toLp_apply,leftZ,P,
    Bool.false_eq_true,ite_false,e,d,show splice f l z w i = z i from ite_eq_right ne,map_mul]
  have hc := congrArg (fun x : ℂ => conj x) (h l z w)
  simp only [map_mul] at hc
  linear_combination (conj (signZ (z i)) * conj (u z) * conj (u w)) * (h l (change (s ∪ t) z) w).symm + (conj (signZ (z i)) * u (splice f l (change (s ∪ t) z) w) * u (splice f l w (change (s ∪ t) z))) * hc.symm

lemma biasNorm (u : Ket D) (s : Finset (X D)) :
    ‖⟪u,parity s u⟫_ℂ‖ = bias u s := by
  have k : conj ⟪u,parity s u⟫_ℂ = ⟪u,parity s u⟫_ℂ := by
    rw [dot,map_sum]
    apply Fintype.sum_equiv (perm s)
    intro z
    simp [perm,parity,twicePartial,mul_comm]
  have t := congrArg Complex.im k
  simp only [Complex.conj_im] at t
  have v : ⟪u,parity s u⟫_ℂ = ((⟪u,parity s u⟫_ℂ).re:ℂ) := by
    apply Complex.ext
    · rw [Complex.ofReal_re]
    · rw [Complex.ofReal_im]; linarith
  unfold bias
  rw [reDot]
  conv_lhs => rw [v]
  simp

lemma responseNorm (u : Ket D) (i : X D) (s : Finset (X D)) (hi : i ∈ s) :
    ‖localDot u i s‖ = response u s i := by
  let a := localDot u i s
  have k : conj a = -a := by
    unfold a localDot
    rw [dot,map_sum,← sum_neg_distrib]
    apply Fintype.sum_equiv (perm s)
    intro z
    simp only [P,leftZ,PiLp.toLp_apply,parity,perm,Equiv.coe_fn_mk,twicePartial]
    cases e : z i <;> simp [change,hi,e,signZ,mul_comm]
  have t := congrArg Complex.re k
  simp only [Complex.conj_re,Complex.neg_re] at t
  have c := Complex.sq_norm a
  rw [Complex.normSq_apply,show a.re = 0 by linarith] at c
  unfold response
  rw [reDot,inner_smul_right,Complex.mul_re]
  simp only [Complex.I_re,Complex.I_im,zero_mul,one_mul,zero_sub,abs_neg]
  change ‖a‖ = |a.im|
  nlinarith [sq_abs a.im,norm_nonneg a,abs_nonneg a.im]

variable [Fintype B]
theorem factorization (u : Ket D) (hu : ‖u‖ = 1) (f : X D → B) (h : blockState u f) :
    factors u f := by
  intro y i hi
  let S := fun (s : Finset B) => (hood y).filter fun x => f x = f i ∨ f x ∈ s
  have split (s : Finset B) (hs : f i ∉ s) :
      ‖localDot u i (S s)‖ = response u (part f y (f i)) i * ∏ j ∈ s, biases u f y j := by
    induction s using Finset.induction_on with
    | empty =>
      rw [show S ∅ = part f y (f i) by simp [S,part],responseNorm u i (part f y (f i)) (mem_filter.mpr ⟨hi,rfl⟩)]
      simp
    | @insert l s hl ih =>
      simp only [mem_insert,not_or] at hs
      have eq : S (insert l s) = S s ∪ part f y l := by
        ext x
        simp only [S,part,mem_filter,mem_union,mem_insert]
        tauto
      have m (j) (hj : j ∈ S s) : f j ≠ l := by
        rcases (mem_filter.mp hj).2 with a|a
        · exact a ▸ hs.1
        · exact fun e => hl (e ▸ a)
      rw [eq,splitDot u hu f h i l hs.1 (S s) (part f y l) m (fun _ h => (mem_filter.mp h).2),
        norm_mul,ih hs.2,biasNorm,prod_insert hl]
      unfold biases
      ring
  have eq : S (univ.erase (f i)) = hood y := by
    ext x
    by_cases e : f x = f i <;> simp [S,e]
  have a := split (univ.erase (f i)) (notMem_erase _ _)
  rw [eq] at a
  exact a
end Cube
end
end

/- Density -/
section
open Finset
noncomputable section
namespace Cube
variable {D : Type} [DecidableEq D] [Fintype D]

def twoStep (x : X D) := (hood x).biUnion hood
def mass2 (s t : Finset (X D)) := ∑ x ∈ s, (t ∩ twoStep x).card
lemma stepSym (x z : X D) : z ∈ twoStep x ↔ x ∈ twoStep z := by
  simp only [twoStep,mem_biUnion]
  exact ⟨fun ⟨y,a,b⟩ => ⟨y,revH b,revH a⟩,fun ⟨y,a,b⟩ => ⟨y,revH b,revH a⟩⟩

lemma massSym (s t : Finset (X D)) : mass2 s t = mass2 t s := by
  unfold mass2
  have q (a : Finset (X D)) (x : X D) : (a ∩ twoStep x).card =
      ∑ z ∈ a, if z ∈ twoStep x then (1:ℕ) else 0 := by simp
  simp only [q]
  rw [sum_comm]
  exact sum_congr rfl fun x _ => sum_congr rfl fun z _ => by simp only [stepSym z x]

lemma cutMass (s t : Finset (X D)) (i : D) (h : ∀ x ∈ s, ∀ z ∈ t, x i ≠ z i) :
    mass2 s t ≤ s.card * Fintype.card D := by
  unfold mass2
  rw [← smul_eq_mul,← sum_const]
  refine sum_le_sum fun x hx => ?_
  rw [← deg (flip x i)]
  apply card_le_card
  intro z hz
  obtain ⟨hz,w⟩ := mem_inter.mp hz
  obtain ⟨y,hy,hz'⟩ := mem_biUnion.mp w
  obtain ⟨a,_,rfl⟩ := mem_image.mp hy
  obtain ⟨b,_,rfl⟩ := mem_image.mp hz'
  have ne := h x hx _ hz
  by_cases e : a = i
  · subst a; exact mem_image.mpr ⟨b,mem_univ _,rfl⟩
  by_cases d : b = i
  · subst b; exact mem_image.mpr ⟨a,mem_univ _,swap _ _ _⟩
  simp [flip,e,d] at ne

lemma splitMass (s t : Finset (X D)) (h : Disjoint s t) :
    mass2 (s ∪ t) (s ∪ t) = mass2 s s + mass2 t t + 2*mass2 s t := by
  have e (x : X D) : ((s ∪ t) ∩ twoStep x).card =
      (s ∩ twoStep x).card + (t ∩ twoStep x).card := by
    rw [union_inter_distrib_right,card_union_of_disjoint (h.mono inter_subset_left inter_subset_left)]
  have z : mass2 (s ∪ t) (s ∪ t) = mass2 s s + mass2 s t + (mass2 t s + mass2 t t) := by
    simp only [mass2,sum_union h,e,sum_add_distrib]
  rw [z,massSym t s]; omega

omit [DecidableEq D] in
lemma bisect (s : Finset (X D)) (h : 1 < s.card) :
    ∃ a b : Finset (X D), ∃ i : D, a ∪ b = s ∧ Disjoint a b ∧
      0 < a.card ∧ a.card ≤ b.card ∧ (∀ x ∈ a, ∀ z ∈ b, x i ≠ z i) := by
  obtain ⟨x,hx,z,hz,ne⟩ := one_lt_card.mp h
  obtain ⟨i,hi⟩ := Function.ne_iff.mp ne
  let a := s.filter (fun w => w i = x i)
  let b := s.filter (fun w => w i ≠ x i)
  have u : a ∪ b = s := by ext w; by_cases t : w i = x i <;> simp [a,b,t]
  have d : Disjoint a b := by exact disjoint_left.mpr (fun _ v w => (mem_filter.mp w).2 (mem_filter.mp v).2)
  have p : 0 < a.card := card_pos.mpr ⟨x,mem_filter.mpr ⟨hx,rfl⟩⟩
  have q : 0 < b.card := card_pos.mpr ⟨z,mem_filter.mpr ⟨hz,Ne.symm hi⟩⟩
  have r (v) (hv : v ∈ a) (w) (hw : w ∈ b) : v i ≠ w i := by
    rw [(mem_filter.mp hv).2]
    exact Ne.symm (mem_filter.mp hw).2
  rcases le_total a.card b.card with e|e
  · exact ⟨a,b,i,u,d,p,e,r⟩
  · exact ⟨b,a,i,(union_comm _ _).trans u,d.symm,q,e,fun v hv w hw => Ne.symm (r w hw v hv)⟩

theorem density (s : Finset (X D)) (k : ℕ) (h : s.card ≤ 2^k) :
    mass2 s s ≤ s.card * (1+2*k*Fintype.card D) := by
  induction s using Finset.strongInductionOn generalizing k with
  | _ s ih =>
    by_cases hs : s.card ≤ 1
    · unfold mass2
      rw [← smul_eq_mul,← sum_const]
      exact sum_le_sum fun x _ => (card_le_card inter_subset_left).trans (by omega)
    obtain ⟨a,b,i,u,d,p,l,r⟩ := bisect s (by omega)
    have c := card_union_of_disjoint d
    rw [u] at c
    cases k with
    | zero => simp at h; omega
    | succ k =>
      rw [pow_succ] at h
      have ha : a ⊂ s := ssubset_iff_of_subset (by rw [← u]; exact subset_union_left) |>.mpr (by
        obtain ⟨x,hx⟩ := card_pos.mp (show 0 < b.card by omega)
        exact ⟨x,by rw [← u]; exact mem_union_right _ hx,disjoint_left.mp d.symm hx⟩)
      have hb : b ⊂ s := ssubset_iff_of_subset (by rw [← u]; exact subset_union_right) |>.mpr (by
        obtain ⟨x,hx⟩ := card_pos.mp p
        exact ⟨x,by rw [← u]; exact mem_union_left _ hx,disjoint_left.mp d hx⟩)
      have A := ih a ha k (by omega)
      have B := ih b hb (k+1) (by rw [pow_succ]; omega)
      have T := cutMass _ _ _ r
      rw [← u,splitMass _ _ d,card_union_of_disjoint d]
      nlinarith only [A,B,T]

variable {B : Type} [Fintype B] [DecidableEq B]

def budget (f : X D → B) (K : ℕ) : Prop :=
  (∑ x, (friends f x ∩ twoStep x).card) ≤ K * Fintype.card (X D)

omit [Fintype B] in
theorem sizeBudget (f : X D → B) (K : ℕ) (h : ∀ x, (friends f x).card ≤ K) :
    budget f K := by
  unfold budget
  rw [mul_comm,← card_univ,← smul_eq_mul,← sum_const]
  exact sum_le_sum fun x _ => (card_le_card inter_subset_left).trans (h x)

theorem logBudget (f : X D → B) (k : ℕ) (h : ∀ x, (friends f x).card ≤ 2^k) :
    budget f (1+2*k*Fintype.card D) := by
  let S := fun j => univ.filter (fun x => f x = j)
  let c := 1+2*k*Fintype.card D
  have b (j : B) : (∑ x ∈ S j, (friends f x ∩ twoStep x).card) ≤ ∑ _x ∈ S j, c := by
    by_cases z : (S j).Nonempty
    · obtain ⟨x,hx⟩ := z
      have a (i) (hi : i ∈ S j) : friends f i = S j := by
        unfold friends
        rw [(mem_filter.mp hi).2]
      have e := h x
      rw [a _ hx] at e
      rw [sum_const,smul_eq_mul]
      refine le_trans (le_of_eq ?_) (density (S j) k e)
      exact sum_congr rfl fun i hi => by rw [a i hi]
    · simp [not_nonempty_iff_eq_empty.mp z]
  have p := sum_le_sum (s := univ) fun j _ => b j
  unfold S at p
  rw [sum_fiberwise,sum_fiberwise,sum_const,smul_eq_mul,card_univ,mul_comm] at p
  exact p
end Cube
end
end

/- Budget -/
section
open Finset
noncomputable section
namespace Cube
variable {D B : Type} [Fintype D] [DecidableEq D] [DecidableEq B]
theorem budgetBound (f : X D → B) (b : X D → B → ℝ) (t : ℝ) (L K : ℕ)
    (cap : budget f K) :
    L * loss (discarded f b t L) ≤ (2*(K:ℝ)+2*L)*Fintype.card (X D) := by
  let bad := discarded f b t L
  let mates := fun x => (friends f x ∩ twoStep x).erase x
  let few := fun x => if (quiet f b t x).card ≤ 2 then quiet f b t x else ∅
  have pt (x y : X D) : (if x ∈ bad y then L else 0) ≤
      (∑ z ∈ mates x, if y ∈ hood x ∩ hood z then 1 else 0) +
      (if y ∈ few x then L else 0) := by
    split_ifs with h h' <;> try omega
    obtain ⟨a,d⟩ := mem_filter.mp h
    rcases d with d|⟨d,e⟩
    · have m : (part f y (f x)).erase x ⊆
          (mates x).filter (fun z => y ∈ hood x ∩ hood z) := by
        intro z hz
        obtain ⟨ne,hz⟩ := mem_erase.mp hz
        obtain ⟨c,e⟩ := mem_filter.mp hz
        exact mem_filter.mpr ⟨mem_erase.mpr ⟨ne,mem_inter.mpr ⟨mem_filter.mpr ⟨mem_univ _,e⟩,
          mem_biUnion.mpr ⟨y,revH a,c⟩⟩⟩,
          mem_inter.mpr ⟨revH a,revH c⟩⟩
      have p := card_le_card m
      rw [card_erase_of_mem (show x ∈ part f y (f x) from mem_filter.mpr ⟨a,rfl⟩)] at p
      simp only [sum_boole,Nat.cast_id]
      omega
    · exact (h' (by simp [few,e,d])).elim
  have total (x : X D) : (∑ y, if x ∈ bad y then L else 0) ≤ 2*(friends f x ∩ twoStep x).card+2*L := by
    refine (sum_le_sum (s := univ) (fun y _ => pt x y)).trans ?_
    rw [sum_add_distrib,sum_comm]
    apply Nat.add_le_add
    · simp only [sum_boole,filter_mem_eq_inter,univ_inter,Nat.cast_id]
      have z := sum_le_card_nsmul (mates x) (fun i => (hood x ∩ hood i).card) 2
        (fun i hi => hoodOverlap x i (Ne.symm (mem_erase.mp hi).1))
      simp only [smul_eq_mul] at z
      exact z.trans (by rw [mul_comm]; exact Nat.mul_le_mul_left _ (card_le_card (erase_subset _ _)))
    · rw [← sum_filter,filter_mem_eq_inter,univ_inter,sum_const,smul_eq_mul]
      exact Nat.mul_le_mul_right _ (by unfold few; split; assumption; simp)
  have z := sum_le_sum (s := univ) fun x _ => total x
  rw [sum_comm] at z
  simp only [← sum_filter,filter_mem_eq_inter,univ_inter,sum_const,smul_eq_mul,
    ← sum_mul] at z
  rw [sum_add_distrib,← mul_sum,sum_const,smul_eq_mul,card_univ] at z
  have w := z.trans (Nat.add_le_add_right (Nat.mul_le_mul_left 2 cap) _)
  have v : (∑ y, (bad y).card)*L ≤ Fintype.card (X D)*(2*K+2*L) := by
    refine w.trans (le_of_eq ?_)
    ring
  unfold loss
  rw [mul_comm, mul_comm (2*(K:ℝ)+2*L)]
  exact_mod_cast v
end Cube
end
end

/- Bound -/
section
open Finset Filter Topology
noncomputable section
namespace Cube

def baseCost (t : ℝ) := benchmark/2 + (1+t)*Real.exp (t^2-1)/(2*benchmark)
def cost (n K L : ℕ) (t : ℝ) :=
  baseCost t + (2/t^2)*((L:ℝ)^3/root n) +
    Real.sqrt (48*((K:ℝ)/(L*(root n)^2)+1/(root n)^2))

theorem obstruction {B : Type} [Fintype B] [DecidableEq B]
    (n K L : ℕ) (u : Ket (Dim n)) (hu : ‖u‖ = 1) (f : X (Dim n) → B)
    (cap : budget f K) (fac : factors u f)
    (t : ℝ) (ht : 0 < t) (hl : 0 < L) :
    root n * payoff (edges (Dim n)) u ≤ cost n K L t := by
  let R := root n
  let M := (Fintype.card (X (Dim n)):ℝ)
  have hm : 0 < M := by unfold M; positivity
  have hr : 0 < R := by unfold R root; positivity
  have hb : 0 < benchmark := by unfold benchmark; positivity
  have rr : (Fintype.card (Dim n):ℝ) = R^2 := (Real.sq_sqrt (by positivity)).symm
  let η := t / (L:ℝ)
  have hp : 0 < η := by unfold η; positivity
  have hL : (1:ℝ) ≤ L := by exact_mod_cast hl
  have he : η ≤ t := div_le_self ht.le hL
  let bad := discarded f (biases u f) (η^2) L
  let a := baseCost t + (2/t^2)*((L:ℝ)^3/R)
  let v := 48*((K:ℝ)/(L*R^2)+1/R^2)
  have sub (y) : bad y ⊆ hood y := filter_subset _ _
  have one (y : X (Dim n)) : (∑ x ∈ hood y, corr u (false,x) (true,y)) ≤
      R * a + ∑ x ∈ bad y, corr u (false,x) (true,y) := by
    rw [← sum_sdiff (sub y)]
    apply add_le_add_left
    refine (starBlock u hu f fac η (benchmark/R) hp (by positivity) L y).trans ?_
    rw [rr,show η*(L:ℝ) = t from div_mul_cancel₀ _ (by positivity)]
    have e := Real.exp_le_exp.mpr (show η^2-1 ≤ t^2-1 by linarith [pow_le_pow_left₀ hp.le he 2])
    apply le_trans (add_le_add_left (add_le_add_right
      (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left e
        (show 0 ≤ 1+t by positivity)) (show 0 ≤ 2*(benchmark/R) by positivity)) _) _)
    unfold a baseCost η
    exact le_of_eq (by field_simp)
  have ub := sum_le_sum (s := univ) fun y _ => one y
  rw [sum_add_distrib,sum_const,card_univ,nsmul_eq_mul] at ub
  have p : (∑ y, ∑ x ∈ bad y, corr u (false,x) (true,y)) ≤ M*R*Real.sqrt v := by
    have z : loss bad ≤ (2*(K:ℝ)+2*L)*M/L := by
      rw [le_div_iff₀ (by positivity),mul_comm]
      exact budgetBound _ _ _ _ _ cap
    have w := (exceptionBound u hu bad sub).trans
      (mul_le_mul_of_nonneg_right z (by positivity))
    have hv : 0 ≤ v := by unfold v; positivity
    apply (sq_le_sq₀ (by unfold corr; positivity) (by positivity)).mp
    refine w.trans (le_of_eq ?_)
    rw [mul_pow,Real.sq_sqrt hv]
    change (2*(K:ℝ)+2*L)*M/L*(24*M) = _
    unfold v
    field_simp
    ring
  rw [payoffEdges,profileByStar,← mul_div_assoc,div_le_iff₀ (by positivity),rr]
  apply le_trans (mul_le_mul_of_nonneg_left (ub.trans (add_le_add_right p _)) hr.le)
  change R * (M*(R*a)+M*R*Real.sqrt v) ≤ (a+Real.sqrt v)*(M*R^2)
  exact le_of_eq (by ring)
end Cube
end
end

/- Limit -/
section
open Finset Filter Topology
noncomputable section
namespace Cube
def attainable (n K : ℕ) : Set ℝ := {v | ∃ (u : Ket (Dim n))
    (f : X (Dim n) → X (Dim n)), ‖u‖ = 1 ∧
    (∀ x, (friends f x).card ≤ K) ∧ blockState u f ∧
    root n * payoff (edges (Dim n)) u = v}

theorem productIncluded (n K : ℕ) (hk : 1 ≤ K) : productValue n ∈ attainable n K := by
  obtain ⟨f,hf,e⟩ := (productSharp n).1
  have a : ‖tens f‖ = 1 := by
    have b := tensorDot f f
    rw [inner_self_eq_norm_sq_to_K] at b
    simp only [hf,prod_const_one] at b
    have q : ‖tens f‖^2 = 1 := by
      have w := congrArg (fun z : ℂ => ‖z‖) b
      simpa [norm_pow,abs_of_nonneg] using w
    nlinarith [norm_nonneg (tens f)]
  refine ⟨tens f,id,a,?_,pureTensor _ _,e⟩
  intro x
  rw [show friends (id : X (Dim n) → _) x = {x} by ext; simp [friends],card_singleton]
  exact hk

def depthCost (n K : ℕ) := ((K:ℝ)/(root n)^2+1)^3/root n
def envelope (n K J : ℕ) :=
  baseCost (1/(J:ℝ)) + 2*(J:ℝ)^5 * depthCost n K +
    Real.sqrt (48*(1/(J:ℝ)+1/(root n)^2))

theorem budgetRange (n K J N : ℕ) (hk : 1 ≤ N) (hj : 0 < J)
    (hcap : ∀ f : X (Dim n) → X (Dim n), (∀ x, (friends f x).card ≤ N) → budget f K) :
    productValue n ≤ sSup (attainable n N) ∧ sSup (attainable n N) ≤ envelope n K J := by
  have hr : 0 < root n := by unfold root; positivity
  let x := (K:ℝ)/(root n)^2
  have hx : 0 ≤ x := by unfold x; positivity
  let L := J * (⌊x⌋₊+1)
  have hl : 0 < L := Nat.mul_pos hj (Nat.succ_pos _)
  have small : (L:ℝ) ≤ J*(x+1) := by
    unfold L
    rw [Nat.cast_mul,Nat.cast_add,Nat.cast_one]
    exact mul_le_mul_of_nonneg_left (add_le_add_left (Nat.floor_le hx) 1) (by positivity)
  have big : J*x ≤ (L:ℝ) := by
    unfold L
    rw [Nat.cast_mul,Nat.cast_add,Nat.cast_one]
    exact mul_le_mul_of_nonneg_left (Nat.lt_floor_add_one x).le (by positivity)
  have h : ∀ v ∈ attainable n N, v ≤ envelope n K J := by
    rintro _ ⟨u,f,hu,cap,state,rfl⟩
    refine (obstruction n K L u hu f (hcap f cap) (factorization u hu f state) (1/(J:ℝ))
      (by positivity) hl).trans ?_
    unfold cost envelope
    apply add_le_add
    · apply add_le_add_right
      refine (mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right
        (pow_le_pow_left₀ (by positivity) small 3) hr.le) (by positivity)).trans ?_
      unfold depthCost x
      exact le_of_eq (by field_simp)
    · have w : (K:ℝ)/(L*(root n)^2) ≤ 1/(J:ℝ) := by
        unfold x at big
        rw [← mul_div_assoc,div_le_iff₀ (by positivity)] at big
        rw [div_le_div_iff₀ (by positivity) (by positivity),one_mul,mul_comm (K:ℝ)]
        exact big
      gcongr
  exact ⟨le_csSup ⟨_,h⟩ (productIncluded n N hk),csSup_le ⟨_,productIncluded n N hk⟩ h⟩

def terminal (J : ℕ) := baseCost (1/(J:ℝ)) + Real.sqrt (48*(1/(J:ℝ)))

theorem envelopeLimit (K : ℕ → ℕ) (hk : Tendsto (fun n => depthCost n (K n)) atTop (𝓝 0))
    (J : ℕ) : Tendsto (fun n => envelope n (K n) J) atTop (𝓝 (terminal J)) := by
  have h : Tendsto (fun n => 1/(root n)^2) atTop (𝓝 0) :=
    by simpa only [div_pow,one_pow,zero_pow (by decide : 2 ≠ 0)] using (roots.const_div_atTop 1).pow 2
  have a := (tendsto_const_nhds (x := baseCost (1/(J:ℝ)))).add (hk.const_mul (2*(J:ℝ)^5))
  have b := (((tendsto_const_nhds (x := 1/(J:ℝ))).add h).const_mul 48).sqrt
  simpa only [envelope,terminal,add_zero,mul_zero] using a.add b

theorem terminalLimit : Tendsto terminal atTop (𝓝 benchmark) := by
  have hb : 0 < benchmark := by unfold benchmark; positivity
  have bb : benchmark^2 = Real.exp (-1) := Real.sq_sqrt (by positivity)
  have e : baseCost 0 = benchmark := by
    unfold baseCost
    rw [zero_pow (by decide : 2 ≠ 0),zero_sub,← bb]
    field_simp
    ring
  have h : Tendsto (fun n : ℕ => 1/(n:ℝ)) atTop (𝓝 0) :=
    tendsto_natCast_atTop_atTop.const_div_atTop 1
  have c : Continuous baseCost := by unfold baseCost; fun_prop
  have t := ((c.tendsto _).comp h).add (h.const_mul 48).sqrt
  unfold terminal
  simpa only [Function.comp_def,e,mul_zero,Real.sqrt_zero,add_zero] using t

theorem sharpBudget (K N : ℕ → ℕ) (pos : ∀ n, 1 ≤ N n)
    (cap : ∀ n, ∀ f : X (Dim n) → X (Dim n), (∀ x, (friends f x).card ≤ N n) → budget f (K n))
    (hk : Tendsto (fun n => depthCost n (K n)) atTop (𝓝 0)) :
    Tendsto (fun n => sSup (attainable n (N n))) atTop (𝓝 benchmark) := by
  apply tendsto_order.2
  constructor
  · intro a ha
    filter_upwards [productLimit.eventually (lt_mem_nhds ha)] with n hn
    exact lt_of_lt_of_le hn (budgetRange n _ 1 _ (pos n) (by decide) (cap n)).1
  · intro a ha
    obtain ⟨J,hJ,h⟩ := ((eventually_gt_atTop 0).and
      (terminalLimit.eventually (gt_mem_nhds ha))).exists
    filter_upwards [(envelopeLimit K hk J).eventually (gt_mem_nhds h)] with n hn
    exact lt_of_le_of_lt (budgetRange n _ J _ (pos n) hJ (cap n)).2 hn

theorem sharpBlocks (K : ℕ → ℕ) (pos : ∀ n, 1 ≤ K n)
    (hk : Tendsto (fun n => depthCost n (K n)) atTop (𝓝 0)) :
    Tendsto (fun n => sSup (attainable n (K n))) atTop (𝓝 benchmark) :=
  sharpBudget K K pos (fun n f => sizeBudget f (K n)) hk

theorem sharpLinear (C : ℝ) (K : ℕ → ℕ) (pos : ∀ n, 1 ≤ K n)
    (cap : ∀ n, (K n:ℝ) ≤ C*((n:ℝ)+1)) :
    Tendsto (fun n => sSup (attainable n (K n))) atTop (𝓝 benchmark) := by
  apply sharpBlocks K pos
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (roots.const_div_atTop ((C+1)^3)) (fun n => by unfold depthCost root; positivity) ?_
  intro n
  have hr : 0 < root n := by unfold root; positivity
  have z : (root n)^2 = (n:ℝ)+1 := by
    rw [root,Real.sq_sqrt (by positivity)]
    simp [Dim]
  unfold depthCost
  have h : (K n:ℝ)/(root n)^2 ≤ C := (div_le_iff₀ (by positivity)).mpr (by rw [z]; exact cap n)
  dsimp only
  gcongr

theorem stretched (k N : ℕ → ℕ) (pos : ∀ n, 1 ≤ N n) (cap : ∀ n, N n ≤ 2^(k n))
    (small : Tendsto (fun n => ((k n : ℝ)+1)^3/root n) atTop (𝓝 0)) :
    Tendsto (fun n => sSup (attainable n (N n))) atTop (𝓝 benchmark) := by
  let K := fun n => 1+2*k n*Fintype.card (Dim n)
  apply sharpBudget K N pos (fun n f h => logBudget f (k n) (fun x => (h x).trans (cap n)))
  have lim : Tendsto (fun n => 8*(((k n:ℝ)+1)^3/root n)) atTop (𝓝 0) := by
    simpa only [mul_zero] using small.const_mul 8
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds lim
    (fun n => by unfold depthCost root; positivity) ?_
  intro n
  have hr : 0 < root n := by unfold root; positivity
  have z : (Fintype.card (Dim n):ℝ) = (root n)^2 := (Real.sq_sqrt (by positivity)).symm
  have m : 1 ≤ (root n)^2 := by rw [← z]; simp [Dim]
  have u : (K n:ℝ)/(root n)^2+1 ≤ 2*((k n:ℝ)+1) := by
    rw [← le_sub_iff_add_le, div_le_iff₀ (by positivity)]
    unfold K
    push_cast
    rw [z]
    linarith
  dsimp only [depthCost]
  refine (div_le_div_of_nonneg_right (pow_le_pow_left₀ (by positivity) u 3) hr.le).trans ?_
  exact le_of_eq (by ring)
end Cube
end
end

/- Probe -/
section
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Cube.hoodOverlap
#print axioms Cube.exceptionBound
#print axioms Cube.finiteComparison
#print axioms Cube.signedLeading
theorem sameSizeCollision : ¬ (∃ decode : {y : Unit // ∃ _x : Bool, () = y} → Bool,
    ∀ x : Bool, decode ⟨(),x,rfl⟩ = x) := by
  intro hd
  have h := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp hd
  exact Bool.false_ne_true (h false true rfl)

theorem partnerRepair : ∃ decode : Bool → Bool, ∀ x : Bool, decode x = x := ⟨id,fun _ => rfl⟩
#print axioms sameSizeCollision
#print axioms partnerRepair
#print axioms Cube.obstruction
#print axioms Cube.budgetBound
#print axioms Cube.revH
#print axioms Cube.discardedBound
#print axioms Cube.stepSym
#print axioms Cube.massSym
#print axioms Cube.cutMass
#print axioms Cube.splitMass
#print axioms Cube.bisect
#print axioms Cube.density
#print axioms Cube.sizeBudget
#print axioms Cube.logBudget
#print axioms Cube.twicePartial
#print axioms Cube.reDot
#print axioms Cube.parityNorm
#print axioms Cube.biasCap
#print axioms Cube.residual
#print axioms Cube.separatedGram
#print axioms Cube.tangent
#print axioms Cube.gram
#print axioms Cube.productIncluded
#print axioms Cube.budgetRange
#print axioms Cube.envelopeLimit
#print axioms Cube.terminalLimit
#print axioms Cube.sharpBudget
#print axioms Cube.sharpBlocks
#print axioms Cube.sharpLinear
#print axioms Cube.stretched
#print axioms Cube.totalFee
#print axioms Cube.price
#print axioms Cube.smallPrice
#print axioms Cube.highPrice
#print axioms Cube.young
#print axioms Cube.sizeK
#print axioms Cube.quietGram
#print axioms Cube.oneGroup
#print axioms Cube.starBlock
#print axioms Cube.pureTensor
#print axioms Cube.splitDot
#print axioms Cube.biasNorm
#print axioms Cube.responseNorm
#print axioms Cube.factorization
end
