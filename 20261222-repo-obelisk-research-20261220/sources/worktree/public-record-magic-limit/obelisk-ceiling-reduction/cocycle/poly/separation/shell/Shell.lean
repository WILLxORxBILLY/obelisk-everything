import Separate
open Finset
namespace Shell
noncomputable section
variable {J : Type} [Fintype J] [DecidableEq J]

def cross (H : Lift.Walsh J) (x y : J × J) : ℝ :=
  H.h x.1 y.2 * H.h y.1 x.2

def swap (H : Lift.Walsh J) : Lift.Walsh (J × J) where
  h := cross H
  pm x y := by
    unfold cross
    rcases H.pm x.1 y.2 with h|h <;> rcases H.pm y.1 x.2 with g|g <;> simp [h,g]
  sym x y := mul_comm _ _
  orth := by
    rintro ⟨a,b⟩ ⟨c,d⟩
    rw [Fintype.sum_prod_type]
    have e (i j : J) : cross H (a,b) (i,j) * cross H (c,d) (i,j) =
        (H.h b i * H.h d i) * (H.h a j * H.h c j) := by
      simp only [cross,H.sym i b,H.sym i d]
      ring
    simp_rw [e,← mul_sum,← sum_mul,H.orth]
    by_cases h : a = c <;> by_cases g : b = d <;> simp [h,g]

theorem hadamard (H : Lift.Walsh J) (f : J → ℝ) :
    ∑ i, (∑ j, H.h i j * f j)^2 =
    (Fintype.card J : ℝ) * ∑ i, (f i)^2 := by
  have e (i a b : J) : H.h i a * f a * (H.h i b * f b) =
      H.h a i * H.h b i * (f a * f b) := by
    rw [H.sym i a,H.sym i b]
    ring
  simp only [sq,sum_mul_sum,e]
  rw [sum_comm,mul_sum]
  apply sum_congr rfl
  intro a _
  rw [sum_comm]
  simp only [← sum_mul,H.orth,ite_mul,zero_mul]
  simp

theorem ray (H : Lift.Walsh J) (f : J × J → ℝ) :
    ∑ i, ∑ j, cross H i j * (f i * f j) ≤
      (Fintype.card J : ℝ) * ∑ i, (f i)^2 := by
  let g := fun i => ∑ j, cross H i j * f j
  have p : ∑ i, g i ^2 = (Fintype.card J : ℝ)^2 * ∑ i, (f i)^2 := by
    simpa [g,swap,sq] using hadamard (swap H) f
  have h := sum_mul_sq_le_sq_mul_sq univ f g
  rw [p] at h
  have e : (∑ i, ∑ j, cross H i j * (f i * f j)) = ∑ i, f i * g i := by
    unfold g
    simp only [mul_sum]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  rw [e]
  apply le_of_sq_le_sq _ (by positivity)
  exact h.trans_eq (by ring)

theorem meanBound {D : Type} [Fintype D] (H : Lift.Walsh J)
    (v : J × J → D → ℝ) (unit : ∀ i, ∑ k, (v i k)^2 = 1)
    (orth : ∀ i j, cross H i j = -1 → ∑ k, v i k * v j k = 0) :
    ∑ k, (∑ i, v i k)^2 ≤ (Fintype.card J : ℝ)^3 := by
  have e (i j : J × J) : ∑ k, v i k * v j k =
      ∑ k, cross H i j * (v i k * v j k) := by
    rw [← mul_sum]
    rcases (swap H).pm i j with h|h
    · rw [show cross H i j = 1 from h,one_mul]
    · rw [orth i j h,mul_zero]
  have step (k : D) : (∑ i, v i k)^2 = ∑ i, ∑ j, v i k * v j k := by
    rw [sq,sum_mul_sum]
  simp_rw [step]
  rw [sum_comm]
  simp_rw [show ∀ i, ∑ k, ∑ j, v i k * v j k = ∑ j, ∑ k, v i k * v j k from
    fun i => sum_comm,e]
  have r := sum_le_sum (s := univ) fun k _ => ray H (fun i => v i k)
  rw [sum_comm,← mul_sum,sum_comm (f := fun k i => (v i k)^2)] at r
  simp_rw [show ∀ i, ∑ k, ∑ j, cross H i j * (v i k * v j k) =
    ∑ j, ∑ k, cross H i j * (v i k * v j k) from fun i => sum_comm,unit] at r
  exact r.trans_eq (by simp; ring)
#print axioms meanBound

variable {V : Type} [DecidableEq V]
def menu (V : Type) (d : ℕ) := {s : Finset V // s.card = d}
def cmp (B : V → V → ℝ) (s t : Finset V) : ℝ := ∏ i ∈ s, ∏ j ∈ t, B i j

structure Patch (H : Lift.Walsh J) (B : V → V → ℝ) where
  L : J → V
  R : J → V
  disjoint : ∀ i j, L i ≠ R j
  left : ∀ i j, B (L i) (L j) = 1
  right : ∀ i j, B (R i) (R j) = 1
  edge : ∀ i j, B (L i) (R j) = H.h i j
  rev : ∀ i j, B (R j) (L i) = H.h i j

variable {H : Lift.Walsh J} {B : V → V → ℝ}
def tests (P : Patch H B) (c : Finset V) (hL : ∀ i, P.L i ∉ c)
    (hR : ∀ i, P.R i ∉ c) (i : J × J) : menu V (c.card+2) :=
  ⟨insert (P.L i.1) (insert (P.R i.2) c), by
    rw [card_insert_of_notMem (by simp [P.disjoint,hL]),card_insert_of_notMem (hR _)]⟩

lemma compare (P : Patch H B) (c : Finset V) (hL : ∀ i, P.L i ∉ c)
    (hR : ∀ i, P.R i ∉ c) (z : ∀ i ∈ c, ∀ j, B i j = 1 ∧ B j i = 1)
    (i j : J × J) :
    cmp B (tests P c hL hR i).val (tests P c hL hR j).val = cross H i j := by
  have f (a : V) : ∏ b ∈ c, B a b = 1 := prod_eq_one fun b hb => (z b hb a).2
  have g (u v : V) : (∏ a ∈ c, B a u * B a v) = 1 :=
    prod_eq_one fun a ha => by rw [(z a ha u).1,(z a ha v).1,one_mul]
  have u (a b : J) : P.L a ∉ insert (P.R b) c := by simp [P.disjoint,hL]
  simp only [tests,cmp,prod_insert (u _ _),prod_insert (hR _),g,f,
    P.edge,P.left,P.right,P.rev,one_mul,mul_one,cross]

theorem full (P : Patch H B) (c : Finset V) (hL : ∀ i, P.L i ∉ c)
    (hR : ∀ i, P.R i ∉ c) (z : ∀ i ∈ c, ∀ j, B i j = 1 ∧ B j i = 1)
    {D : Type} [Fintype D] (v : menu V (c.card+2) → D → ℝ)
    (unit : ∀ i, ∑ k, (v i k)^2 = 1)
    (orth : ∀ i j, cmp B i.val j.val = -1 → ∑ k, v i k * v j k = 0) :
    ∑ k, (∑ i, v (tests P c hL hR i) k)^2 ≤ (Fintype.card J : ℝ)^3 :=
  meanBound H _ (fun i => unit (tests P c hL hR i)) (fun i j e => orth _ _
    ((compare P c hL hR z i j).trans e))
#print axioms full
lemma specialRay (H : Lift.Walsh J) (o : J) (ho : ∀ i, H.h o i = 1)
    (n : ℝ) (hn : n = Fintype.card J) (f : J × J → ℝ) (hf : f (o,o) = 0) (a : ℝ) :
    (∑ i, ∑ j, cross H i j * (f i * f j)) +
     2*a*(∑ i, f i) + a^2 ≤ n*((∑ i, (f i)^2) + a^2) := by
  let g := fun i : J × J => if i = (o,o) then a else 0
  have e (i j : J × J) : cross H i j * ((f i + g i)*(f j + g j)) =
      cross H i j * (f i*f j) + cross H i j * (f i*g j) +
      cross H i j * (g i*f j) + cross H i j * (g i*g j) := by ring
  have row (i : J × J) : cross H i (o,o) = 1 := by simp [cross,H.sym i.1 o,ho]
  have col (i : J × J) : cross H (o,o) i = 1 := by simp [cross,H.sym i.1 o,ho]
  have b := ray H (fun i => f i + g i)
  have q (i : J × J) : (f i + g i)^2 = f i^2 + (if i=(o,o) then a^2 else 0) := by
    by_cases h : i=(o,o) <;> simp [h,g,hf]
  simp only [q,e,sum_add_distrib] at b
  have r : ∑ i, ∑ j, cross H i j * (g i * f j) = a * ∑ i, f i := by
    rw [sum_comm]
    simp [g,col,mul_ite,ite_mul,mul_sum]
  rw [r] at b
  simp [g,row,← sum_mul] at b
  rw [hn]
  linarith

lemma improvedRay (H : Lift.Walsh J) (o : J) (ho : ∀ i, H.h o i = 1)
    (n : ℝ) (hn : n = Fintype.card J) (hp : 1 < n)
    (f : J × J → ℝ) (hf : f (o,o) = 0) :
    (n-1)*(∑ i, ∑ j, cross H i j * (f i * f j)) + (∑ i, f i)^2 ≤
      (n-1)*n*(∑ i, (f i)^2) := by
  let t := (∑ i, f i)/(n-1)
  have e : ∑ i, f i = t*(n-1) := (div_mul_cancel₀ _ (by linarith : n-1 ≠ 0)).symm
  have h := specialRay H o ho n hn f hf t
  rw [e] at h ⊢
  linarith only [mul_le_mul_of_nonneg_left h (sub_nonneg.mpr hp.le)]

theorem sharp {D : Type} [Fintype D] (H : Lift.Walsh J) (o : J)
    (ho : ∀ i, H.h o i = 1) (n : ℝ) (hn : n = Fintype.card J) (hp : 1 < n)
    (v : J × J → D → ℝ) (unit : ∀ i, ∑ k, (v i k)^2 = 1)
    (orth : ∀ i j, cross H i j = -1 → ∑ k, v i k * v j k = 0) :
    (n+1) * ∑ k, (∑ i ∈ univ.erase (o,o), v i k)^2 ≤ (n^2-1)^2 := by
  let w := fun (i : J × J) (k : D) => if i = (o,o) then 0 else v i k
  have e (i j : J × J) : ∑ k, cross H i j * (w i k * w j k) =
      ∑ k, w i k * w j k := by
    rw [← mul_sum]
    rcases (swap H).pm i j with h|h
    · rw [show cross H i j = 1 from h,one_mul]
    · by_cases hi : i = (o,o)
      · simp [w,hi]
      by_cases hj : j = (o,o)
      · simp [w,hj]
      simp [w,hi,hj,orth i j h]
  have r := sum_le_sum (s := univ) fun k _ =>
    improvedRay H o ho n hn hp (fun i => w i k) (by simp [w])
  rw [sum_add_distrib,← mul_sum,← mul_sum,sum_comm (f := fun k i => (w i k)^2),
    sum_comm (f := fun k i => ∑ j, cross H i j * (w i k * w j k))] at r
  have t : ∑ i, ∑ k, ∑ j, cross H i j * (w i k * w j k) = ∑ k, (∑ i, w i k)^2 := by
    simp_rw [show ∀ i, ∑ k, ∑ j, cross H i j * (w i k * w j k) =
      ∑ j, ∑ k, cross H i j * (w i k * w j k) from fun i => sum_comm,e]
    simp only [sq,sum_mul_sum]
    rw [sum_comm (s := (univ : Finset D))]
    exact sum_congr rfl fun i _ => sum_comm
  have u : ∑ i, ∑ k, w i k ^ 2 = n^2-1 := by
    rw [← add_sum_erase _ _ (mem_univ (o,o))]
    have b : ∑ i ∈ univ.erase (o,o), ∑ k, w i k ^2 =
        ∑ _i ∈ univ.erase (o,o), (1 : ℝ) :=
      sum_congr rfl fun i hi => by simpa [w,(mem_erase.mp hi).1] using unit i
    rw [b,sum_const,card_erase_of_mem (mem_univ _),card_univ,Fintype.card_prod,
      nsmul_eq_mul,mul_one,Nat.cast_sub (by exact Nat.one_le_iff_ne_zero.mpr (by
        have h : 0 < Fintype.card J := by exact_mod_cast (show 0 < (Fintype.card J:ℝ) by linarith)
        positivity))]
    simp [w,hn,sq]
  have z (k : D) : ∑ i, w i k = ∑ i ∈ univ.erase (o,o), v i k := by
    rw [← add_sum_erase _ _ (mem_univ (o,o))]
    simp only [w,ite_true,zero_add]
    exact sum_congr rfl fun i hi => by rw [ite_eq_right (mem_erase.mp hi).1]
  rw [t,u] at r
  simp_rw [z] at r
  apply le_of_mul_le_mul_left _ (show 0 < n by linarith)
  linarith only [mul_le_mul_of_nonneg_left r (show 0 ≤ n+1 by linarith)]
#print axioms sharp

section Transfer
variable {I D R : Type} [Fintype I] [Fintype D] [Fintype R]
lemma detect (M : I → I → ℝ) (pm : ∀ i, M i i * M i i = 1)
    (even : Even (Fintype.card I)) (bad : (∏ i, ∏ j, M i j) = -1) :
    ∃ i j, i ≠ j ∧ M i i * M i j * (M j i * M j j) ≠ 1 := by
  classical
  by_contra! h
  let f := fun p : I × I => M p.1 p.1 * M p.1 p.2
  have one : ∏ p, f p = 1 := by
    apply prod_involution (fun p _ => p.swap)
    · rintro ⟨i,j⟩ _
      by_cases e : i = j
      · subst j; simp [f,pm]
      · unfold f
        simpa only [Prod.swap,mul_comm (M j i) (M j j)] using h i j e
    · rintro ⟨i,j⟩ _ ne e
      have a : j = i := congrArg Prod.fst e
      subst j
      exact ne (pm i)
    · intros; rfl
    · intros; apply mem_univ
  have t (i : I) : (M i i)^Fintype.card I = 1 := by
    obtain ⟨n,e⟩ := even
    rw [e,← two_mul,pow_mul,sq,pm,one_pow]
  rw [Fintype.prod_prod_type] at one
  simp only [f,prod_mul_distrib,prod_const,card_univ,t,one_mul,bad] at one
  norm_num at one

def tensor (v : I → D → ℝ) (w : I → D) := ∏ i, v i (w i)
lemma tensorDot [DecidableEq I] (v u : I → D → ℝ) :
    ∑ w, tensor v w * tensor u w = ∏ i, ∑ k, v i k * u i k := by
  simp only [tensor,← prod_mul_distrib]
  exact (Fintype.prod_sum (fun i k => v i k * u i k)).symm

lemma bessel (v : R → D → ℝ) (h : D → ℝ)
    (hu : ∑ k, h k * h k = 1)
    (unit : ∀ i, ∑ k, v i k * v i k = 1)
    (orth : ∀ i j, i ≠ j → ∑ k, v i k * v j k = 0) :
    ∑ i, (∑ k, h k * v i k)^2 ≤ 1 := by
  classical
  let b := fun i => ∑ k, h k * v i k
  let x := fun k => ∑ i, b i * v i k
  have s : ∑ k, h k * x k = ∑ i, b i ^ 2 := by
    simp only [x,mul_sum]
    rw [sum_comm]
    exact sum_congr rfl fun i _ => by
      simp_rw [← mul_assoc,mul_comm (h _) (b i),mul_assoc,← mul_sum]
      simp [b,sq]
  have d : ∑ k, x k * x k = ∑ i, b i ^ 2 := by
    have step (i j : R) (k : D) : b i * v i k * (b j * v j k) =
        b i * b j * (v i k * v j k) := by ring
    simp only [x,sum_mul_sum,step]
    rw [sum_comm]
    apply sum_congr rfl
    intro i _
    rw [sum_comm]
    simp only [← mul_sum]
    rw [sum_eq_single i]
    · rw [unit,mul_one,sq]
    · intro j _ ne; rw [orth _ _ ne.symm,mul_zero]
    · simp
  have z := sum_nonneg (s := univ) fun k _ => sq_nonneg (h k - x k)
  simp only [sub_sq] at z
  simp only [sq, mul_assoc (2:ℝ),sum_add_distrib,sum_sub_distrib,← mul_sum,hu,s,d] at z
  change ∑ i, b i ^ 2 ≤ 1
  simp only [sq]
  linarith

theorem transfer [DecidableEq I] (v : R → I → I → D → ℝ) (h : D → ℝ) (c : ℝ) (hc : 0 ≤ c)
    (hu : ∑ k, h k * h k = 1)
    (unit : ∀ r i j, ∑ k, v r i j k * v r i j k = 1)
    (handle : ∀ r i j, c ≤ ∑ k, h k * v r i j k)
    (even : Even (Fintype.card I))
    (M : R → R → I → I → ℝ)
    (pm : ∀ r s i, M r s i i * M r s i i = 1)
    (clique : ∀ r s, r ≠ s → (∏ i, ∏ j, M r s i j) = -1)
    (orth : ∀ r s i j, i ≠ j →
      M r s i i * M r s i j * (M r s j i * M r s j j) ≠ 1 →
      ∑ k, v r i j k * v s i j k = 0) :
    (Fintype.card R : ℝ) * (c^(Fintype.card (I × I)))^2 ≤ 1 := by
  classical
  let u := fun r => tensor (fun p : I × I => v r p.1 p.2)
  let g := tensor (fun _ : I × I => h)
  have ug : ∑ k, g k * g k = 1 := by simp [g,tensorDot,hu]
  have uv (r : R) : ∑ k, u r k * u r k = 1 := by simp [u,tensorDot,unit]
  have o (r s : R) (ne : r ≠ s) : ∑ k, u r k * u s k = 0 := by
    obtain ⟨i,j,n,e⟩ := detect _ (pm r s) even (clique r s ne)
    unfold u
    rw [tensorDot]
    exact prod_eq_zero (mem_univ (i,j)) (orth r s i j n e)
  have a (r : R) : c^(Fintype.card (I × I)) ≤ ∑ k, g k * u r k := by
    unfold g u
    rw [tensorDot,← card_univ,← prod_const]
    exact prod_le_prod₀ (fun _ _ => hc) fun _ _ => handle _ _ _
  rw [← nsmul_eq_mul,← card_univ,← sum_const]
  exact (sum_le_sum fun r _ => pow_le_pow_left₀ (by positivity) (a r) 2).trans
    (bessel u g ug uv o)
#print axioms transfer
end Transfer
end
end Shell

namespace Shell
noncomputable section
variable {J V D : Type} [Fintype J] [DecidableEq J] [DecidableEq V] [Fintype D]
theorem sharpFull {H : Lift.Walsh J} {B : V → V → ℝ}
    (o : J) (ho : ∀ i, H.h o i = 1) (hp : 1 < (Fintype.card J : ℝ))
    (P : Patch H B) (c : Finset V) (hL : ∀ i, P.L i ∉ c)
    (hR : ∀ i, P.R i ∉ c) (z : ∀ i ∈ c, ∀ j, B i j = 1 ∧ B j i = 1)
    (v : menu V (c.card+2) → D → ℝ) (unit : ∀ i, ∑ k, (v i k)^2 = 1)
    (orth : ∀ i j, cmp B i.val j.val = -1 → ∑ k, v i k * v j k = 0) :
    ((Fintype.card J : ℝ)+1) * ∑ k, (∑ i ∈ univ.erase (o,o), v (tests P c hL hR i) k)^2 ≤
       ((Fintype.card J : ℝ)^2-1)^2 :=
  sharp H o ho _ rfl hp _ (fun i => unit (tests P c hL hR i)) (fun i j e => orth _ _
    ((compare P c hL hR z i j).trans e))
#print axioms sharpFull
end
end Shell

namespace Shell
noncomputable section
variable {V I D : Type} [DecidableEq V] [Fintype I] [DecidableEq I] [Fintype D]
def component (h : D → ℝ) (v : menu V 2 → D → ℝ) (a b : V) : D → ℝ :=
  if e : a = b then h else v ⟨{a,b}, by simp [e]⟩

def handles {R : Type} (s : R → R → ℝ) (h : D → ℝ) (v : R → D → ℝ) (c : ℝ) :=
  (∑ k, h k*h k = 1) ∧ (∀ x, ∑ k, v x k*v x k = 1) ∧
  (∀ x, c ≤ ∑ k, h k*v x k) ∧
  (∀ x y, s x y = -1 → ∑ k, v x k*v y k = 0)

theorem pairToLists (B : V → V → ℝ) (pm : ∀ a b, B a b = 1 ∨ B a b = -1)
    (even : Even (Fintype.card I)) (h : D → ℝ) (v : menu V 2 → D → ℝ)
    (c : ℝ) (hc : 0 ≤ c) (hc1 : c ≤ 1)
    (data : handles (fun x y => cmp B x.val y.val) h v c) :
    handles (fun x y : I → V => ∏ i, ∏ j, B (x i) (y j))
      (tensor (fun _ : I × I => h))
      (fun x => tensor (fun p : I × I => component h v (x p.1) (x p.2)))
      (c^(Fintype.card (I × I))) := by
  obtain ⟨hu,unit,hand,orth⟩ := data
  refine ⟨by rw [tensorDot]; simp [hu],?_,?_,?_⟩
  · intro x
    rw [tensorDot]
    apply prod_eq_one
    intro p _
    unfold component
    split
    · exact hu
    · exact unit _
  · intro x
    rw [tensorDot,← card_univ,← prod_const]
    apply prod_le_prod₀ (fun _ _ => hc)
    intro p _
    unfold component
    split
    · rwa [hu]
    · exact hand _
  · intro x y bad
    have sqr (a b : V) : B a b * B a b = 1 := by
      rcases pm a b with e|e <;> simp [e]
    obtain ⟨i,j,_,e⟩ := detect (fun i j => B (x i) (y j)) (fun _ => sqr _ _) even bad
    have ne : x i ≠ x j := by
      intro eq
      apply e
      rw [eq,mul_mul_mul_comm,sqr,sqr,one_mul]
    have nf : y i ≠ y j := by
      intro eq
      apply e
      rw [eq,sqr,sqr,one_mul]
    rw [tensorDot]
    apply prod_eq_zero (mem_univ (i,j))
    simp only [component,dite_eq_right ne,dite_eq_right nf]
    apply orth
    simp only [cmp,prod_pair ne,prod_pair nf]
    rcases pm (x i) (y i) with a|a <;> rcases pm (x i) (y j) with b|b <;>
      rcases pm (x j) (y i) with d|d <;> rcases pm (x j) (y j) with f|f <;>
      norm_num [a,b,d,f] at e <;> norm_num [a,b,d,f]
#print axioms pairToLists
end
end Shell
