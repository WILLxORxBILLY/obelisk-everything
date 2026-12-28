import Obelisk.Recovery
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Cancellation of paired words in a marked anticommutation graph. -/
namespace Collapse
open Finset
variable {I : Type} [DecidableEq I]

def cross (B : I → I → Bool) (i : I) : List I → ℤ
  | [] => 1
  | j::w => if i = j then 1 else (if B i j then -1 else 1) * cross B i w

def tally (B : I → I → Bool) : ℕ → List I → ℤ
  | 0, [] => 1
  | 0, _::_ => 0
  | _+1, [] => 1
  | n+1, i::w => if i ∈ w then cross B i w * tally B n (w.erase i) else 0

variable [Fintype I]
def words (B : I → I → Bool) (a : I → ℕ) : ℕ → List I → ℤ
  | 0, w => tally B w.length w
  | n+1, w => ∑ i, (a i : ℤ) * words B a n (i::w)

noncomputable section
variable {A : Type} [CStarAlgebra A] [Nontrivial A]
structure System (B : I → I → Bool) (A : Type) [CStarAlgebra A] where
  U : I → A
  self : ∀ i, star (U i) = U i
  invol : ∀ i, U i * U i = 1
  comm : ∀ i j, U i * U j = if B i j then -(U j * U i) else U j * U i

variable {B : I → I → Bool} (T : System B A)
abbrev Sign (I : Type) := I → Bool
def letter (s : Sign I) (i : I) := if s i then -(T.U i) else T.U i
def prod (s : Sign I) : List I → A
  | [] => 1
  | i::w => letter T s i * prod s w

omit [Fintype I] [DecidableEq I] [Nontrivial A] in
lemma commute (s : Sign I) (i j : I) :
    letter T s i * letter T s j =
      if B i j then -(letter T s j * letter T s i) else letter T s j * letter T s i := by
  unfold letter
  cases s i <;> cases s j <;> simp [T.comm i j] <;> split <;> simp

omit [Fintype I] [Nontrivial A] in
lemma remove (s : Sign I) (i : I) (w : List I) (h : i ∈ w) :
    letter T s i * prod T s w = (cross B i w : ℝ) • prod T s (w.erase i) := by
  induction w with
  | nil => simp at h
  | cons j w ih =>
    by_cases e : i = j
    · subst j
      have l : letter T s i * letter T s i = 1 := by
        unfold letter; split <;> simp [T.invol]
      simp [prod,cross,← mul_assoc,l]
    · have hw : i ∈ w := by simpa [e] using h
      rw [prod,← mul_assoc,commute]
      simp only [List.erase_cons_tail (show ¬(j == i) = true by simp [Ne.symm e]),prod,
        cross,ite_eq_right e]
      cases B i j <;> simp [mul_assoc,ih hw]

omit [Fintype I] [Nontrivial A] [DecidableEq I] in
lemma absent (s t : Sign I) (w : List I) (h : ∀ i ∈ w, s i = t i) :
    prod T s w = prod T t w := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    simp only [List.forall_mem_cons] at h
    simp [prod,letter,h.1,ih h.2]

def flip (i : I) : Equiv.Perm (Sign I) :=
  let f := fun (s : Sign I) j => if j = i then !s j else s j
  have inv : Function.Involutive f := by
    intro s
    funext j
    by_cases e : j = i <;> simp [f,e]
  ⟨f,f,inv,inv⟩

omit [Nontrivial A] in
lemma odd (i : I) (w : List I) (h : i ∉ w) :
    (∑ s : Sign I, prod T s (i::w)) = 0 := by
  have e (s : Sign I) : prod T (flip i s) (i::w) = -prod T s (i::w) := by
    have r := absent T (flip i s) s w (by
      intro j hj
      have ne : j ≠ i := fun eq => h (eq ▸ hj)
      simp [flip,ne])
    rw [prod,prod,r]
    cases e : s i <;> simp [letter,flip,e]
  have t := Equiv.sum_comp (flip i) (fun s => prod T s (i::w))
  simp only [e,sum_neg_distrib] at t
  have z : (2:ℝ) • (∑ s : Sign I, prod T s (i::w)) = 0 := by
    rw [two_smul]
    exact neg_eq_iff_add_eq_zero.mp t
  exact (smul_eq_zero.mp z).resolve_left (by norm_num)

omit [Nontrivial A] in
lemma cancel (n : ℕ) (w : List I) (h : w.length ≤ n) :
    (∑ s : Sign I, prod T s w) =
      (tally B n w : ℝ) • ∑ _s : Sign I, (1:A) := by
  induction n generalizing w with
  | zero => have := List.eq_nil_of_length_eq_zero (by omega : w.length = 0)
            simp [this,tally,prod]
  | succ n ih =>
    cases w with
    | nil => simp [tally,prod]
    | cons i w =>
      by_cases e : i ∈ w
      · have r : (w.erase i).length ≤ n :=
          (List.length_erase_le ..).trans (by simpa using h)
        simp only [prod,remove T _ i w e,← smul_sum,ih _ r,tally,ite_eq_left e,
          Int.cast_mul,mul_smul]
      · simp [tally,e,odd T i w e]

def H (p : I → ℝ) (s : Sign I) := ∑ i, p i • letter T s i

omit [Nontrivial A] in
theorem identity (a : I → ℕ) (n : ℕ) (w : List I) :
    (∑ s : Sign I, (H T (fun i => a i) s)^n * prod T s w) =
      (words B a n w : ℝ) • ∑ _s : Sign I, (1:A) := by
  induction n generalizing w with
  | zero => simpa [words] using cancel T w.length w le_rfl
  | succ n ih =>
    have step (s : Sign I) :
        H T (fun i => a i) s ^ (n+1) * prod T s w =
        ∑ i, (a i : ℝ) • (H T (fun i => a i) s ^ n * prod T s (i::w)) := by
      rw [pow_succ,mul_assoc]
      unfold H
      simp [sum_mul,mul_sum,prod]
    simp only [step]
    rw [sum_comm]
    simp only [← smul_sum,ih,words,Int.cast_sum,Int.cast_natCast,Int.cast_mul,sum_smul,mul_smul]

omit [Nontrivial A] [DecidableEq I] in
lemma herm (p : I → ℝ) (s : Sign I) : IsSelfAdjoint (H T p s) := by
  change star _ = _
  simp [H,letter,star_sum,T.self,apply_ite star]

omit [Nontrivial A] [Fintype I] [DecidableEq I] in
lemma powerNorm (x : A) (hx : IsSelfAdjoint x) (n : ℕ) :
    ‖x^(2^n)‖ = ‖x‖^(2^n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ,pow_mul,pow_mul,← ih,sq,sq,← CStarRing.norm_star_mul_self,
        (hx.pow (2^n)).star_eq]

variable [PartialOrder A] [StarOrderedRing A]
omit [Nontrivial A] [Fintype I] [DecidableEq I] in
lemma powerPos (x : A) (hx : IsSelfAdjoint x) (n : ℕ) :
    0 ≤ x^(2^(n+1)) := by
  rw [pow_succ,pow_mul,sq]
  have h := star_mul_self_nonneg (x^(2^n))
  rw [(hx.pow (2^n)).star_eq] at h
  exact h

def lengthAt (n : ℕ) := 2^(n+1)
def count (B : I → I → Bool) (a : I → ℕ) (n : ℕ) :=
  (words B a (lengthAt n) []).natAbs

omit [PartialOrder A] [StarOrderedRing A] in
lemma countNorm (a : I → ℕ) (n : ℕ) :
    ‖∑ s, (H T (fun i => a i) s)^(lengthAt n)‖ =
      (Fintype.card (Sign I) : ℝ) * count B a n := by
  have t := identity T a (lengthAt n) []
  simp only [prod,mul_one] at t
  rw [t,sum_const,card_univ,← Nat.cast_smul_eq_nsmul ℝ,norm_smul,norm_smul,norm_one]
  simp [count,Real.norm_eq_abs,mul_comm]

theorem lower (a : I → ℕ) (n : ℕ) (s : Sign I) :
    ‖H T (fun i => a i) s‖^(lengthAt n) ≤
      (Fintype.card (Sign I) : ℝ) * count B a n := by
  rw [← countNorm T,lengthAt,← powerNorm _ (herm T _ _)]
  exact CStarAlgebra.norm_le_norm_of_le_of_nonneg
    (single_le_sum (f := fun s => H T (fun i => a i) s ^ (2^(n+1)))
      (fun s _ => powerPos _ (herm T _ s) n) (mem_univ s)) (powerPos _ (herm T _ s) n)

omit [PartialOrder A] [StarOrderedRing A] in
theorem upper (a : I → ℕ) (n : ℕ) (r : ℝ)
    (h : ∀ s, ‖H T (fun i => a i) s‖ ≤ r) :
    (count B a n : ℝ) ≤ r^(lengthAt n) := by
  apply le_of_mul_le_mul_left _ (show 0 < (Fintype.card (Sign I) : ℝ) by positivity)
  rw [← countNorm T]
  apply (norm_sum_le ..).trans
  simpa using sum_le_card_nsmul univ (fun s => ‖H T (fun i => a i) s ^ (lengthAt n)‖)
    (r^(lengthAt n)) (fun s _ => (norm_pow_le ..).trans (pow_le_pow_left₀ (norm_nonneg _) (h s) _))

#print axioms identity
#print axioms lower
#print axioms upper

/-- The spectral threshold uses the same probability vector for every signing. -/
def Spectral (k : ℕ) : Prop := ∃ p : I → ℝ, (∀ i, 0 ≤ p i) ∧ (∑ i, p i) = 1 ∧
  ∀ s, (k:ℝ) * ‖H T p s‖ ≤ 1

/-- A bounded, integer-only test. No matrices and no sign assignment search. -/
def Test (B : I → I → Bool) (n k : ℕ) : Prop :=
  ∃ a : I → ℕ, 0 < ∑ i, a i ∧ (∑ i, a i) ≤ (2*k+1)*Fintype.card I ∧
    k^(lengthAt n) * count B a n ≤ (∑ i, a i)^(lengthAt n)

theorem backwards (n k : ℕ) (enough : Fintype.card I ≤ lengthAt n)
    (ok : Test B n (2*k)) : Spectral T k := by
  obtain ⟨a,ha,_,test⟩ := ok
  let d : ℝ := ∑ i, (a i : ℝ)
  have hd : 0 < d := by unfold d; exact_mod_cast ha
  have ht : (2*(k:ℝ))^lengthAt n * count B a n ≤ d^lengthAt n := by
    unfold d
    exact_mod_cast test
  refine ⟨fun i => d⁻¹ * a i,fun i => by positivity,?_,?_⟩
  · rw [← mul_sum]
    exact inv_mul_cancel₀ hd.ne'
  intro s
  have card : (Fintype.card (Sign I) : ℝ) ≤ 2^lengthAt n := by
    simp only [Sign,Fintype.card_fun,Fintype.card_bool,Nat.cast_pow,Nat.cast_ofNat]
    exact pow_le_pow_right₀ (by norm_num) enough
  let x := H T (fun i => a i) s
  have u : ‖x‖ ^ lengthAt n ≤ 2^lengthAt n * (count B a n : ℝ) :=
    (lower T a n s).trans (mul_le_mul_of_nonneg_right card (by positivity))
  have b : ((k:ℝ)*‖x‖)^lengthAt n ≤ d^lengthAt n := by
    rw [mul_pow]
    apply (mul_le_mul_of_nonneg_left u (by positivity : 0 ≤ (k:ℝ)^lengthAt n)).trans
    rw [← mul_assoc,← mul_pow,mul_comm (k:ℝ)]
    exact ht
  have small : (k:ℝ)*‖x‖ ≤ d := le_of_pow_le_pow_left₀
    (n := lengthAt n) (by unfold lengthAt; positivity) hd.le b
  have eq : H T (fun i => d⁻¹ * a i) s = d⁻¹ • x := by
    simp only [x,H,mul_smul,smul_sum]
  rw [eq,norm_smul,Real.norm_of_nonneg (by positivity : 0 ≤ d⁻¹),
    mul_left_comm,inv_mul_le_iff₀ hd,mul_one]
  exact small

omit [PartialOrder A] [StarOrderedRing A] [Fintype I] [DecidableEq I] in
lemma unitLetter (s : Sign I) (i : I) : ‖letter T s i‖ = 1 := by
  have h := CStarRing.norm_star_mul_self (x := T.U i)
  rw [T.self,T.invol,norm_one] at h
  have u : ‖T.U i‖ = 1 := by nlinarith [norm_nonneg (T.U i)]
  unfold letter
  split <;> simp [u]

omit [PartialOrder A] [StarOrderedRing A] in
theorem forwards (n k : ℕ) (hk : 0 < k) (ok : Spectral T (2*k)) :
    Test B n k := by
  obtain ⟨p,hp,total,small⟩ := ok
  let m := Fintype.card I
  have hm : 0 < (m : ℝ) := by
    have ne : Nonempty I := by
      by_contra! bad
      simp at total
    exact_mod_cast Fintype.card_pos
  let d := 2*(k : ℝ)*m
  have hd : 0 < d := by unfold d; positivity
  let a := fun i => ⌈d*p i⌉₊
  have lo (i : I) : d*p i ≤ a i := Nat.le_ceil _
  have high (i : I) : (a i : ℝ) ≤ d*p i + 1 :=
    (Nat.ceil_lt_add_one (mul_nonneg hd.le (hp i))).le
  have sumP : (∑ i, d*p i) = d := by rw [← mul_sum,total,mul_one]
  have lowA : d ≤ (∑ i, a i : ℕ) := by
    push_cast
    exact sumP.symm.le.trans (sum_le_sum fun i _ => lo i)
  have highA : ((∑ i, a i : ℕ) : ℝ) ≤ d + m := by
    push_cast
    simpa [sum_add_distrib,sumP,m] using sum_le_sum (s := univ) fun i _ => high i
  refine ⟨a,?_,?_,?_⟩
  · exact_mod_cast hd.trans_le lowA
  · have u : ((∑ i, a i : ℕ) : ℝ) ≤ (2*(k:ℝ)+1)*m := by
      rw [add_mul,one_mul]
      exact highA
    exact_mod_cast u
  have h (s : Sign I) : ‖H T (fun i => a i) s‖ ≤ 2*(m:ℝ) := by
    have b : ‖d • H T p s‖ ≤ m := by
      rw [norm_smul,Real.norm_of_nonneg hd.le]
      have r := small s
      push_cast at r
      unfold d
      rw [mul_right_comm]
      exact (mul_le_mul_of_nonneg_right r hm.le).trans (by simp)
    have e : ‖H T (fun i => a i) s - d • H T p s‖ ≤ m := by
      simp only [H,smul_sum,← mul_smul,← sum_sub_distrib,← sub_smul]
      apply (norm_sum_le ..).trans
      have per (i : I) : ‖((a i : ℝ) - d * p i) • letter T s i‖ ≤ 1 := by
        rw [norm_smul,Real.norm_of_nonneg (sub_nonneg.mpr (lo i)),unitLetter,mul_one]
        linarith [high i]
      simpa [m] using sum_le_card_nsmul univ
        (fun i => ‖((a i : ℝ) - d * p i) • letter T s i‖) 1 (fun i _ => per i)
    have z := norm_add_le (H T (fun i => a i) s - d • H T p s) (d • H T p s)
    rw [sub_add_cancel] at z
    linarith
  have z := mul_le_mul_of_nonneg_left (upper T a n _ h)
    (show 0 ≤ (k:ℝ)^lengthAt n by positivity)
  rw [← mul_pow,show (k:ℝ)*(2*m) = d by unfold d; ring] at z
  exact_mod_cast z.trans (pow_le_pow_left₀ hd.le lowA (lengthAt n))

#print axioms forwards
#print axioms backwards

/-- A sequence may have different numbers of letters and different
operator algebras at every index. -/
theorem collapse_iff {J : ℕ → Type} [∀ r, Fintype (J r)] [∀ r, DecidableEq (J r)]
    {D : ℕ → Type} [∀ r, CStarAlgebra (D r)] [∀ r, Nontrivial (D r)]
    [∀ r, PartialOrder (D r)] [∀ r, StarOrderedRing (D r)]
    (G : ∀ r, J r → J r → Bool) (U : ∀ r, System (G r) (D r))
    (n : ℕ → ℕ) (size : ∀ r, Fintype.card (J r) ≤ lengthAt (n r)) :
    (∀ k : ℕ, 0 < k → ∃ N : ℕ, ∀ r ≥ N, Spectral (U r) k) ↔
    (∀ k : ℕ, 0 < k → ∃ N : ℕ, ∀ r ≥ N, Test (G r) (n r) k) := by
  constructor
  · intro h k hk
    obtain ⟨N,hN⟩ := h (2*k) (by omega)
    exact ⟨N,fun r hr => forwards (U r) (n r) k hk (hN r hr)⟩
  · intro h k hk
    obtain ⟨N,hN⟩ := h (2*k) (by omega)
    exact ⟨N,fun r hr => backwards (U r) (n r) k (size r) (hN r hr)⟩
#print axioms collapse_iff

/-- No constant loss at a fixed multiset: the counts characterize every
closed threshold, including a tie and the zero threshold. -/
theorem exactThreshold (a : I → ℕ) (t : ℝ) (ht : 0 ≤ t) :
    (∀ s, ‖H T (fun i => a i) s‖ ≤ t) ↔
    ∀ n, (count B a n : ℝ) ≤ t ^ lengthAt n := by
  refine ⟨fun b n => upper T a n t b, ?_⟩
  intro b s
  let x := ‖H T (fun i => a i) s‖
  change x ≤ t
  by_contra! bad
  have hx : 0 < x := ht.trans_lt bad
  let C : ℝ := Fintype.card (Sign I)
  have hc : 0 < C := by unfold C; positivity
  have htx : t/x < 1 := (div_lt_one hx).mpr bad
  obtain ⟨n,hn⟩ := exists_pow_lt_of_lt_one (inv_pos.mpr hc) htx
  have nl : n ≤ lengthAt n := by
    unfold lengthAt
    have := (n+1).lt_two_pow_self
    omega
  have u := (pow_le_pow_of_le_one (div_nonneg ht hx.le) htx.le nl).trans_lt hn
  rw [div_pow,inv_eq_one_div,div_lt_div_iff₀ (by positivity) hc,one_mul,mul_comm _ C] at u
  have y : x ^ lengthAt n ≤ C * t ^ lengthAt n :=
    (lower T a n s).trans (mul_le_mul_of_nonneg_left (b n) hc.le)
  exact (not_lt_of_ge y) u

#print axioms exactThreshold
end
end Collapse
