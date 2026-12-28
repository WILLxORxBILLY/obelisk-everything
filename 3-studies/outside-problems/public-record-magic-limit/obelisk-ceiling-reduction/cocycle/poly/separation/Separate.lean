import Collapse
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Data.Fintype.BigOperators
open Finset
namespace Separate
noncomputable section
variable {I A : Type} [CStarAlgebra A] [Nontrivial A]
variable (X : I → A) (E : I → I → Prop) (δ : ℝ)
def word (l : List I) := (l.map X).prod
omit [Nontrivial A] in
lemma cons (i : I) (l : List I) : word X (i::l) = X i * word X l := rfl
variable (unit : ∀ i, ‖X i‖ ≤ 1)
include unit
lemma bound (l : List I) : ‖word X l‖ ≤ 1 := by
  induction l with
  | nil => simp [word]
  | cons i l ih =>
    rw [cons]
    exact (norm_mul_le ..).trans ((mul_le_of_le_one_left (norm_nonneg _) (unit i)).trans ih)

variable (comm : ∀ i j, ¬E i j → X i * X j = X j * X i)
  (small : ∀ i j, E i j → ‖X i * X j‖ ≤ δ)
include comm small
lemma meet (i j : I) (e : E i j) (l : List I) (hj : j ∈ l) :
    ‖X i * word X l‖ ≤ δ := by
  induction l with
  | nil => simp at hj
  | cons a l ih =>
    rw [cons, ← mul_assoc]
    by_cases h : E i a
    · exact (norm_mul_le ..).trans ((mul_le_of_le_one_right (norm_nonneg _)
        (bound X unit l)).trans (small _ _ h))
    rw [comm i a h,mul_assoc]
    exact (norm_mul_le ..).trans ((mul_le_of_le_one_left (norm_nonneg _) (unit a)).trans
      (ih ((List.mem_cons.mp hj).resolve_left (fun eq => h (eq ▸ e)))))

variable (sym : ∀ i j, E i j → E j i) (irr : ∀ i, ¬E i i)
include sym irr
lemma avoid (l : List I) (h : δ < ‖word X l‖) :
    ∀ i ∈ l, ∀ j ∈ l, ¬E i j := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [cons] at h
    have b := ih (h.trans_le ((norm_mul_le ..).trans
      (mul_le_of_le_one_left (norm_nonneg _) (unit a))))
    have f (j : I) (hj : j ∈ l) (e : E a j) := h.not_ge (meet X E δ unit comm small a j e l hj)
    intro i hi j hj e
    rcases List.mem_cons.mp hi with rfl|hi2 <;> rcases List.mem_cons.mp hj with rfl|hj
    · exact irr _ e
    · exact f _ hj e
    · exact f _ hi2 (sym _ _ e)
    · exact b _ hi2 _ hj e

variable [DecidableEq I] [Fintype I] (hd : 0 ≤ δ) (a : ℕ)
  (ha : ∀ t : Finset I, (∀ i ∈ t, ∀ j ∈ t, ¬E i j) → t.card ≤ a)
include hd ha
theorem expand (n : ℕ) (l : List I) :
    ‖(∑ i, X i)^n * word X l‖ ≤ (Fintype.card I : ℝ)^n * δ +
       ∑ t ∈ univ.filter (fun t : Finset I => t.card ≤ a),
         if l.toFinset ⊆ t then (t.card : ℝ)^n else 0 := by
  induction n generalizing l with
  | zero =>
    simp only [pow_zero,one_mul]
    rw [sum_boole]
    by_cases h : δ < ‖word X l‖
    · have b := avoid X E δ unit comm small sym irr l h
      have u := ha l.toFinset (by simpa using b)
      apply (bound X unit l).trans
      apply le_add_of_nonneg_of_le hd
      norm_cast
      exact card_pos.mpr ⟨l.toFinset, by simp [u]⟩
    · exact (le_of_not_gt h).trans (le_add_of_nonneg_right (by positivity))
  | succ n ih =>
    rw [pow_succ,mul_assoc,sum_mul,mul_sum]
    refine (norm_sum_le ..).trans ((sum_le_sum fun i _ => ih (i::l)).trans ?_)
    rw [sum_add_distrib,sum_const,card_univ,nsmul_eq_mul,pow_succ',mul_assoc,sum_comm]
    apply add_le_add le_rfl
    apply sum_le_sum
    intro t _
    by_cases h : l.toFinset ⊆ t
    · simp only [List.toFinset_cons,insert_subset_iff,h,and_true,ite_true]
      rw [← sum_filter,sum_const]
      simp [pow_succ']
    · simp [insert_subset_iff,h]

theorem spectralPower (self : ∀ i, IsSelfAdjoint (X i)) (r : ℕ) :
    ‖∑ i, X i‖^(2^r) ≤ (Fintype.card I : ℝ)^(2^r) * δ +
       2^(Fintype.card I) * (a : ℝ)^(2^r) := by
  have h := expand X E δ unit comm small sym irr hd a ha (2^r) []
  have hs : IsSelfAdjoint (∑ i, X i) := by
    change star _ = _
    rw [star_sum]
    exact sum_congr rfl fun i _ => (self i).star_eq
  simp only [word,List.map_nil,List.prod_nil,mul_one,List.toFinset_nil,empty_subset,ite_true,
    Collapse.powerNorm _ hs] at h
  refine h.trans (add_le_add le_rfl ?_)
  calc
    _ ≤ ∑ _t ∈ univ.filter (fun t : Finset I => t.card ≤ a), (a : ℝ)^(2^r) :=
      sum_le_sum fun t ht => pow_le_pow_left₀ (by positivity)
        (by exact_mod_cast (mem_filter.mp ht).2) _
    _ ≤ ∑ _t : Finset I, (a : ℝ)^(2^r) :=
      sum_le_sum_of_subset_of_nonneg (subset_univ _) (by intros; positivity)
    _ = _ := by simp [Fintype.card_finset]
end
end Separate
namespace Separate
noncomputable section
variable {J A : Type} [Fintype J] [CStarAlgebra A] [PartialOrder A] [StarOrderedRing A]
lemma cs (f : J → A) :
    star (∑ j, f j) * (∑ j, f j) ≤ Fintype.card J • ∑ j, star (f j) * f j := by
  have step (x y : A) : star x * y + star y * x ≤ star x * x + star y * y := by
    have h := star_mul_self_nonneg (x-y)
    rw [star_sub,sub_mul,mul_sub,mul_sub] at h
    exact sub_nonneg.mp (by convert h using 1; abel)
  have h := sum_le_sum (s := univ) fun i _ =>
    sum_le_sum (s := univ) fun j _ => step (f i) (f j)
  simp only [sum_add_distrib,← mul_sum,← sum_mul,← star_sum,sum_const,card_univ,
    mul_smul_comm,Finset.sum_nsmul] at h
  have t := smul_le_smul_of_nonneg_left h (show (0:ℝ) ≤ 1/2 by norm_num)
  simpa only [← two_smul ℝ,smul_smul,show (1:ℝ)/2*2=1 by norm_num,one_smul] using t

variable [DecidableEq J] [Nontrivial A]
theorem block (U V : J → A) (H : J → J → ℝ)
    (u : ∀ i, star (U i) * U i = 1) (v : ∀ i, star (V i) * V i = 1)
    (rel : ∀ i j, U i * V j = H i j • (V j * U i))
    (orth : ∀ i k, ∑ j, H i j * H k j = if i = k then (Fintype.card J : ℝ) else 0) :
    ‖(∑ i, U i) * ∑ j, V j‖ ^ 2 ≤ (Fintype.card J : ℝ)^3 := by
  let D := fun j => ∑ i, H i j • U i
  have e : (∑ i, U i) * (∑ j, V j) = ∑ j, V j * D j := by
    simp only [D,mul_sum,sum_mul,rel,mul_smul_comm]
  have parseval : ∑ j, star (V j * D j) * (V j * D j) =
      Fintype.card J • (Fintype.card J • (1:A)) := by
    have eq (j : J) : star (V j * D j) * (V j * D j) = star (D j) * D j := by
      rw [star_mul,mul_assoc,← mul_assoc (star (V j)),v,one_mul]
    simp_rw [eq]
    simp only [D,star_sum,star_smul,star_trivial,sum_mul_sum,
      smul_mul_assoc,mul_smul_comm,smul_smul]
    rw [sum_comm]
    have row (i : J) :
        ∑ j, ∑ k, (H k j * H i j) • (star (U i) * U k) =
          Fintype.card J • (1:A) := by
      rw [sum_comm]
      simp only [← sum_smul,orth,ite_smul,zero_smul]
      simp [u,Nat.cast_smul_eq_nsmul]
    simp_rw [row]
    simp
  rw [e,sq,← CStarRing.norm_star_mul_self]
  have h := cs (fun j => V j * D j)
  rw [parseval] at h
  refine (CStarAlgebra.norm_le_norm_of_le_of_nonneg h (star_mul_self_nonneg _)).trans ?_
  simp only [← Nat.cast_smul_eq_nsmul ℝ,norm_smul,Real.norm_eq_abs,Nat.abs_cast,norm_one]
  exact le_of_eq (by ring)
#print axioms spectralPower
#print axioms block
end
end Separate
namespace Host
open Module
noncomputable section
variable {I : Type} [DecidableEq I] [Fintype I]
def bit (x y : Finset I) (i : I) : ℕ :=
  if i ∈ x then (if i ∈ y then 0 else 1) else (if i ∈ y then 1 else 0)
def dist (x y : Finset I) := ∑ i, bit x y i

lemma zero (x y : Finset I) : dist x y = 0 ↔ x = y := by
  constructor
  · intro h
    ext i
    have e := (sum_eq_zero_iff_of_nonneg (fun i _ => Nat.zero_le (bit x y i))).mp h i (mem_univ i)
    unfold bit at e
    split_ifs at e <;> simp_all
  · rintro rfl
    exact sum_eq_zero fun i _ => by by_cases h : i ∈ x <;> simp [bit,h]
lemma parity (x y : Finset I) : dist x y + 2*(x ∩ y).card = x.card + y.card := by
  have step (i : I) : bit x y i + 2 * (if i ∈ x ∩ y then 1 else 0) =
      (if i ∈ x then 1 else 0) + (if i ∈ y then 1 else 0) := by
    by_cases a : i ∈ x <;> by_cases b : i ∈ y <;> simp [bit,a,b]
  have e := sum_congr (s₁ := univ) rfl (fun i _ => step i)
  simp only [sum_add_distrib,← mul_sum,sum_boole] at e
  simpa only [filter_mem_eq_inter,univ_inter,Nat.cast_id,dist] using e
lemma cap (x y : Finset I) : dist x y ≤ Fintype.card I := by
  unfold dist
  simpa using sum_le_card_nsmul univ (bit x y) 1 (fun i _ => by unfold bit; split_ifs <;> decide)

variable {p : ℕ} [Fact p.Prime]
def mon (p : ℕ) (t : Finset (Finset I)) (s : Finset I) (y : ↥t) : ZMod p :=
  if s ⊆ y.val then 1 else 0
def low (I : Type) [DecidableEq I] [Fintype I] (p : ℕ) :=
  univ.filter fun s : Finset I => s.card < p
def space (p : ℕ) (t : Finset (Finset I)) :=
  Submodule.span (ZMod p) (Set.range fun s : ↥(low I p) => mon p t s.val)
lemma poly (t : Finset (Finset I)) (x s : Finset I) (n : ℕ) (h : s.card+n < p) :
    (fun y : ↥t => mon p t s y * (dist x y.val : ZMod p)^n) ∈ space p t := by
  induction n generalizing s with
  | zero =>
    simp only [pow_zero,mul_one]
    exact Submodule.subset_span ⟨⟨s,mem_filter.mpr ⟨mem_univ _,by omega⟩⟩,rfl⟩
  | succ n ih =>
    let f := fun i => fun y : ↥t =>
      (bit x y.val i : ZMod p) * (mon p t s y * (dist x y.val : ZMod p)^n)
    have step (i : I) : f i ∈ space p t := by
      have b := ih (insert i s) (by have := card_insert_le i s; omega)
      by_cases hi : i ∈ x
      · convert (space p t).sub_mem (ih s (by omega)) b using 1
        funext y
        by_cases hj : i ∈ y.val <;> simp [f,mon,bit,hi,hj,insert_subset_iff]
      · convert b using 1
        funext y
        by_cases hj : i ∈ y.val <;> simp [f,mon,bit,hi,hj,insert_subset_iff]
    convert (space p t).sum_mem (t := univ) (fun i _ => step i) using 1
    funext y
    simp only [Finset.sum_apply,f,← sum_mul,← Nat.cast_sum,dist,pow_succ]
    ring
theorem rank (t : Finset (Finset I)) (size : Fintype.card I = 3*p)
    (odd : p%2 = 1) (par : ∀ x ∈ t, ∀ y ∈ t, x.card%2 = y.card%2)
    (ind : ∀ x ∈ t, ∀ y ∈ t, dist x y ≠ 2*p) :
    t.card ≤ (low I p).card := by
  have pp : p.Prime := Fact.out
  have hp := pp.two_le
  have delta (x : ↥t) : (fun y : ↥t => if x = y then (1 : ZMod p) else 0) ∈ space p t := by
    have h0 := poly (p := p) t x.val ∅ 0 (by simp; omega)
    have h1 := poly (p := p) t x.val ∅ (p-1) (by simp; omega)
    convert (space p t).sub_mem h0 h1 using 1
    funext y
    by_cases e : x = y
    · subst y
      simp [mon,(zero x.val x.val).mpr rfl,zero_pow (show p-1 ≠ 0 by omega)]
    have ne : (dist x.val y.val : ZMod p) ≠ 0 := by
      rw [Ne,ZMod.natCast_eq_zero_iff]
      rintro ⟨k,hk⟩
      have lim := cap x.val y.val
      have b : k ≤ 3 := by
        apply le_of_mul_le_mul_left _ pp.pos
        rw [← hk,mul_comm p 3,← size]
        exact lim
      have e0 : dist x.val y.val ≠ 0 := fun h => e (Subtype.ext ((zero _ _).mp h))
      have e2 := ind _ x.property _ y.property
      have eq := parity x.val y.val
      have ep := par _ x.property _ y.property
      interval_cases k <;> norm_num at hk <;> omega
    simp [mon,e,ZMod.pow_card_sub_one_eq_one ne]
  have full : space p t = ⊤ := by
    apply top_unique
    intro f _
    convert (space p t).sum_mem (t := univ) (fun x _ => (space p t).smul_mem (f x) (delta x)) using 1
    funext y
    simp [Finset.sum_apply]
  have b : finrank (ZMod p) (space p t) ≤ Fintype.card ↥(low I p) :=
    finrank_range_le_card (fun s : ↥(low I p) => mon p t s.val)
  rw [full] at b
  simpa [finrank_pi] using b

theorem independence (t : Finset (Finset I)) (size : Fintype.card I = 3*p)
    (odd : p%2 = 1) (ind : ∀ x ∈ t, ∀ y ∈ t, dist x y ≠ 2*p) :
    t.card ≤ 2*(low I p).card := by
  have a := rank (t.filter fun x => x.card%2 = 0) size odd
    (fun _ hx _ hy => (mem_filter.mp hx).2.trans (mem_filter.mp hy).2.symm)
    (fun _ hx _ hy => ind _ (mem_filter.mp hx).1 _ (mem_filter.mp hy).1)
  have b := rank (t.filter fun x => ¬ x.card%2 = 0) size odd
    (fun _ hx _ hy => by have := (mem_filter.mp hx).2; have := (mem_filter.mp hy).2; omega)
    (fun _ hx _ hy => ind _ (mem_filter.mp hx).1 _ (mem_filter.mp hy).1)
  have e := card_filter_add_card_filter_not (s := t) (fun x => x.card%2 = 0)
  omega
#print axioms independence
end
end Host
namespace Host
noncomputable section
variable {I : Type} [DecidableEq I] [Fintype I] {p : ℕ}

def sign (x : Finset I) (i : I) : ℝ := if i ∈ x then -1 else 1
theorem gram (size : Fintype.card I = 3*p) (x y : Finset I) :
    (p : ℝ) + ∑ i, sign x i * sign y i = 4*p - 2*(dist x y : ℝ) := by
  have eq (i : I) : sign x i * sign y i = 1 - 2 * (bit x y i : ℝ) := by
    by_cases a : i ∈ x <;> by_cases b : i ∈ y <;> norm_num [a,b,sign,bit]
  simp only [eq,sum_sub_distrib,← mul_sum,← Nat.cast_sum,sum_const,card_univ,
    size,nsmul_eq_mul,Nat.cast_mul,Nat.cast_ofNat,dist]
  ring
theorem vectorFloor {J : Type} [Fintype J] (w : Finset I × J → ℝ)
    (hw : ∑ v, w v = 1) :
    (4*(p:ℝ))*(1/2)^2 ≤ (p:ℝ)*(∑ v, w v)^2 +
      ∑ i, (∑ v, w v * sign v.1 i)^2 := by
  rw [hw]
  linarith [sum_nonneg (s := univ) (fun i _ => sq_nonneg (∑ v, w v * sign v.1 i))]

theorem tailBound (size : Fintype.card I = 3*p) :
    (low I p).card * 4^p ≤ 27^p := by
  have all : ∑ s : Finset I, (1/2:ℝ)^s.card = (3/2:ℝ)^(3*p) := by
    have e := prod_one_add (f := fun _ : I => (1/2:ℝ)) univ
    rw [show (univ : Finset I).powerset = univ by ext; simp] at e
    simpa only [prod_const,card_univ,size,show (1:ℝ)+1/2 = 3/2 by norm_num] using e.symm
  have b : (low I p).card * (1/2:ℝ)^p ≤ (3/2:ℝ)^(3*p) := by
    rw [← all,← nsmul_eq_mul,← sum_const]
    exact (sum_le_sum fun i hi => pow_le_pow_of_le_one (by norm_num) (by norm_num)
      (mem_filter.mp hi).2.le).trans
      (sum_le_sum_of_subset_of_nonneg (subset_univ _) (by intros; positivity))
  have h := mul_le_mul_of_nonneg_right b (show (0:ℝ) ≤ 8^p by positivity)
  rw [mul_assoc,← mul_pow,pow_mul,← mul_pow,show (1/2:ℝ)*8=4 by norm_num,
    show (3/2:ℝ)^3*8=27 by norm_num] at h
  exact_mod_cast h
#print axioms tailBound
#print axioms vectorFloor
#print axioms gram
end
end Host
namespace Lift
noncomputable section
structure Walsh (J : Type) [Fintype J] [DecidableEq J] where
  h : J → J → ℝ
  pm : ∀ i j, h i j = 1 ∨ h i j = -1
  sym : ∀ i j, h i j = h j i
  orth : ∀ i k, ∑ j, h i j * h k j = if i = k then (Fintype.card J : ℝ) else 0

variable {J : Type} [Fintype J] [DecidableEq J]
def double (B : Walsh J) : Walsh (Bool × J) where
  h i j := if i.1 && j.1 then -B.h i.2 j.2 else B.h i.2 j.2
  pm := by
    rintro ⟨a,i⟩ ⟨b,j⟩
    rcases B.pm i j with h|h <;> cases a <;> cases b <;> simp [h]
  sym := by
    rintro ⟨a,i⟩ ⟨b,j⟩
    simp only [Bool.and_comm a b, B.sym i j]
  orth := by
    rintro ⟨a,i⟩ ⟨b,k⟩
    rw [Fintype.sum_prod_type]
    cases a <;> cases b <;>
      simp [B.orth,sum_neg_distrib, two_mul];
      split <;> ring

theorem existsWalsh (r : ℕ) :
    ∃ J : Type, ∃ _ : Fintype J, ∃ _ : DecidableEq J,
      Fintype.card J = 2^r ∧ Nonempty (Walsh J) := by
  induction r with
  | zero =>
    exact ⟨Unit,inferInstance,inferInstance,by simp,⟨⟨fun _ _ => 1,by simp,by simp,by simp⟩⟩⟩
  | succ r ih =>
    obtain ⟨J,f,d,h,⟨B⟩⟩ := ih
    exact ⟨Bool × J,inferInstance,inferInstance,by simp [h,pow_succ'],⟨double B⟩⟩
#print axioms existsWalsh
end
end Lift
namespace Lift
noncomputable section
open Host
variable {I J A : Type} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
  [CStarAlgebra A] [Nontrivial A] [PartialOrder A] [StarOrderedRing A] {p : ℕ}
def graph (p : ℕ) (B : Walsh J) (x y : Finset I × J) : Bool := by
  classical
  exact decide (dist x.1 y.1 = 2*p ∧ B.h x.2 y.2 = -1)

theorem finite [Fact p.Prime] (size : Fintype.card I = 3*p) (odd : p%2 = 1)
    (B : Walsh J) (m : ℕ) (hm : Fintype.card (Finset I) = m)
    (hn : Fintype.card J = (m^m)^2)
    (T : Collapse.System (graph (I := I) p B) A)
    (s : Collapse.Sign (Finset I × J)) :
    ‖∑ x : Finset I, (Fintype.card J : ℝ)⁻¹ • ∑ j, Collapse.letter T s (x,j)‖ ≤
       6 * (low I p).card := by
  have mp : 0 < (m:ℝ) := by rw [← hm]; positivity
  have nn : 0 < (Fintype.card J : ℝ) := by rw [hn]; push_cast; positivity
  let U := fun (x : Finset I) (j : J) => Collapse.letter T s (x,j)
  let X := fun x => (Fintype.card J : ℝ)⁻¹ • ∑ j, U x j
  let E := fun (x y : Finset I) => dist x y = 2*p
  have inv (x : Finset I) (j : J) : star (U x j) * U x j = 1 := by
    unfold U Collapse.letter
    split <;> simp [T.self,T.invol]
  have un (x : Finset I) : ‖X x‖ ≤ 1 := by
    have u (j : J) : ‖U x j‖ ≤ 1 := by
      have h := congrArg norm (inv x j)
      rw [CStarRing.norm_star_mul_self,norm_one] at h
      nlinarith
    unfold X
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr nn),inv_mul_le_iff₀ nn,mul_one]
    refine (norm_sum_le ..).trans ?_
    simpa using sum_le_card_nsmul univ (fun j => ‖U x j‖) 1 (fun j _ => u j)
  have comm (x y : Finset I) (e : ¬ E x y) : X x * X y = X y * X x := by
    unfold E at e
    have r (i j : J) : U x i * U y j = U y j * U x i := by
      simpa [graph,e,U] using Collapse.commute T s (x,i) (y,j)
    unfold X
    simp only [smul_mul_assoc,mul_smul_comm,sum_mul_sum,r]
    rw [sum_comm]
  have small (x y : Finset I) (e : E x y) : ‖X x * X y‖ ≤ ((m:ℝ)^m)⁻¹ := by
    unfold E at e
    have r (i j : J) : U x i * U y j = B.h i j • (U y j * U x i) := by
      rcases B.pm i j with h|h <;>
        simpa [graph,e,h,U,show (1:ℝ) ≠ -1 by norm_num] using Collapse.commute T s (x,i) (y,j)
    have b := Separate.block (U x) (U y) B.h (inv x) (inv y) r B.orth
    unfold X
    rw [smul_mul_assoc,mul_smul_comm,norm_smul,norm_smul,Real.norm_eq_abs,
      abs_of_pos (inv_pos.mpr nn),inv_mul_le_iff₀ nn,inv_mul_le_iff₀ nn]
    apply le_of_sq_le_sq _ (by positivity)
    refine b.trans (le_of_eq ?_)
    rw [hn]
    push_cast
    field_simp
  have sy (x y : Finset I) (e : E x y) : E y x := by
    unfold E at *
    have a := parity x y
    have b := parity y x
    rw [inter_comm y x] at b
    omega
  have pp := (Fact.out : p.Prime).pos
  have ir (x : Finset I) : ¬ E x x := by
    unfold E
    rw [(zero x x).mpr rfl]
    omega
  have self (x : Finset I) : IsSelfAdjoint (X x) := by
    change star _ = _
    simp [X,U,Collapse.letter,star_sum,apply_ite star,T.self]
  have card : 2^(Fintype.card I) = m := by simpa only [Fintype.card_finset] using hm
  have h := Separate.spectralPower X E _ un comm small sy ir (by positivity)
    (2*(low I p).card) (fun t => independence t size odd) self (Fintype.card I)
  rw [card,hm,mul_inv_cancel₀ (by positivity),← mul_pow] at h
  have al : (1:ℝ) ≤ (low I p).card := by
    exact_mod_cast (show 1 ≤ (low I p).card from card_pos.mpr ⟨∅,by simp [low,pp]⟩)
  change ‖∑ x, X x‖ ≤ _
  have mm : m ≠ 0 := by exact_mod_cast mp.ne'
  apply le_of_pow_le_pow_left₀ mm (by positivity)
  refine h.trans ?_
  push_cast
  rw [← one_pow m]
  exact (pow_add_pow_le (by norm_num) (by positivity) mm).trans
    (pow_le_pow_left₀ (by positivity) (by linarith) _)
#print axioms finite
end
end Lift

namespace Lift
noncomputable section
open Host
variable {V : Type} [Fintype V]

/-- A scaled Euclidean realization, with a common first coordinate of length √p. -/
def Floor (G : V → V → Bool) : Prop :=
  ∃ (n p : ℕ) (v : V → Fin n → ℝ), 0 < p ∧
    (∀ x, (p:ℝ) + ∑ i, v x i * v x i = 4*p) ∧
    (∀ x y, G x y = true → (p:ℝ) + ∑ i, v x i * v y i = 0) ∧
    ∀ w : V → ℝ, ∑ x, w x = 1 →
      (4*(p:ℝ))*(1/2)^2 ≤ (p:ℝ)*(∑ x, w x)^2 + ∑ i, (∑ x, w x * v x i)^2

def Ceiling (G : V → V → Bool) (k : ℕ) : Prop :=
  ∀ (A : Type) [CStarAlgebra A] [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
    (T : Collapse.System G A), Collapse.Spectral T k

variable {J : Type} [Fintype J] [DecidableEq J] {p : ℕ}
abbrev Words (p : ℕ) := Finset (Fin (3*p))

theorem floorLift (B : Walsh J) (hp : 0 < p) :
    Floor (graph (I := Fin (3*p)) p B) := by
  refine ⟨3*p,p,fun v => sign v.1,hp,?_,?_,fun w hw => vectorFloor w hw⟩
  · intro x
    rw [gram (Fintype.card_fin (3*p)), (zero _ _).mpr rfl]
    simp
  · intro x y e
    simp only [graph,decide_eq_true_eq] at e
    rw [gram (Fintype.card_fin (3*p)),e.1]
    push_cast
    ring

theorem upperLift [Fact p.Prime] (odd : p%2 = 1) (B : Walsh J)
    (hn : Fintype.card J = ((8^p)^(8^p))^2) (k : ℕ)
    (hk : 6*k*27^p ≤ 32^p) :
    Ceiling (graph (I := Fin (3*p)) p B) k := by
  have hm : Fintype.card (Words p) = 8^p := by
    unfold Words
    rw [Fintype.card_finset,Fintype.card_fin,pow_mul]
    norm_num
  have h : k*(6*(low (Fin (3*p)) p).card) ≤ 8^p := by
    apply le_of_mul_le_mul_right _ (show 0 < 4^p by positivity)
    calc
      _ = 6*k*((low (Fin (3*p)) p).card*4^p) := by ring
      _ ≤ 6*k*27^p := Nat.mul_le_mul_left _ (tailBound (Fintype.card_fin (3*p)))
      _ ≤ 32^p := hk
      _ = 8^p * 4^p := by rw [← mul_pow]; norm_num
  intro A _ _ _ _ T
  let m := ((8:ℝ)^p)
  let n := (Fintype.card J : ℝ)
  have mp : 0 < m := by unfold m; positivity
  have np : 0 < n := by unfold n; rw [hn]; positivity
  refine ⟨fun _ => m⁻¹*n⁻¹,fun _ => by positivity,?_,?_⟩
  · rw [sum_const,card_univ,Fintype.card_prod,nsmul_eq_mul,Nat.cast_mul,hm]
    change ((↑(8^p : ℕ) : ℝ)*n)*(m⁻¹*n⁻¹) = 1
    rw [show ((8^p : ℕ) : ℝ) = m by simp [m]]
    field_simp
  · intro s
    have b := finite (Fintype.card_fin (3*p)) odd B _ hm hn T s
    rw [Collapse.H,Fintype.sum_prod_type]
    simp only [← smul_sum]
    rw [← smul_smul,norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr mp),
      ← mul_assoc,mul_comm (k:ℝ),mul_assoc,inv_mul_le_iff₀ mp,mul_one]
    simp only [← smul_sum] at b
    exact (mul_le_mul_of_nonneg_left b (Nat.cast_nonneg k)).trans (by
      unfold m
      exact_mod_cast h)

def Simple (G : V → V → Bool) : Prop :=
  Nonempty V ∧ (∀ x, G x x = false) ∧ ∀ x y, G x y = G y x

theorem simpleLift (B : Walsh J) (hp : 0 < p) (hj : 0 < Fintype.card J) :
    Simple (graph (I := Fin (3*p)) p B) := by
  obtain ⟨j⟩ := Fintype.card_pos_iff.mp hj
  refine ⟨⟨(∅,j)⟩,fun x => ?_,fun x y => ?_⟩
  · simp [graph,(zero x.1 x.1).mpr rfl,show 0 ≠ 2*p by omega]
  · have h : dist x.1 y.1 = dist y.1 x.1 := by
      have a := parity x.1 y.1
      have b := parity y.1 x.1
      rw [inter_comm y.1 x.1] at b
      omega
    simp only [graph,h,B.sym x.2 y.2]

theorem separation (k : ℕ) (hk : 0 < k) :
    ∃ V : Type, ∃ _ : Fintype V, ∃ G : V → V → Bool, Simple G ∧ Floor G ∧ Ceiling G k := by
  obtain ⟨r,hr⟩ := exists_pow_lt_of_lt_one (show (0:ℝ) < 1/(6*k) by positivity)
    (show (27:ℝ)/32 < 1 by norm_num)
  obtain ⟨p,lp,pp⟩ := Nat.exists_infinite_primes (r+3)
  have hp : 6*k*27^p ≤ 32^p := by
    have h := (pow_le_pow_of_le_one (show (0:ℝ) ≤ 27/32 by norm_num)
      (by norm_num) (show r ≤ p by omega)).trans hr.le
    rw [div_pow,div_le_div_iff₀ (by positivity) (by positivity),one_mul,mul_comm] at h
    exact_mod_cast h
  let : Fact p.Prime := ⟨pp⟩
  obtain ⟨J,f,d,c,⟨B⟩⟩ := existsWalsh ((3*p)*8^p*2)
  have hn : Fintype.card J = ((8^p)^(8^p))^2 := by
    rw [c,pow_mul,pow_mul,pow_mul]
    norm_num
  exact ⟨Words p × J,inferInstance,graph p B,simpleLift B pp.pos (by rw [hn]; positivity),floorLift B pp.pos,
    upperLift (pp.eq_two_or_odd.resolve_left (by omega)) B hn k hp⟩
#print axioms separation
end
end Lift
