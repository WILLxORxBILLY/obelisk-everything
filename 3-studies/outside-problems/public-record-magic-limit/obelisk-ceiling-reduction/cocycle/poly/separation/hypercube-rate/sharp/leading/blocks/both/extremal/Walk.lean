import Peak
open Finset
open scoped InnerProductSpace
noncomputable section
namespace Cube.Walk
variable {D E : Type} [DecidableEq D] [Fintype D]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E]

lemma pairRotation (a b : E) (c t : ℝ) (h : c^2+t^2=1) :
    ‖c • a + t • b‖^2 + ‖c • b - t • a‖^2 = ‖a‖^2 + ‖b‖^2 := by
  rw [norm_add_sq_real, norm_sub_sq_real]
  simp only [real_inner_smul_left,real_inner_smul_right,norm_smul,mul_pow,Real.norm_eq_abs,
    sq_abs,real_inner_comm b a]
  linear_combination (‖a‖^2+‖b‖^2)*h

def turn (L : X D → E) (R : X D → E) (i : D) (c : ℝ) (t : X D → ℝ) :=
  fun x => c • L x + t x • R (flip x i)
def back (L : X D → E) (R : X D → E) (i : D) (c : ℝ) (t : X D → ℝ) :=
  fun x => c • R x - t (flip x i) • L (flip x i)

lemma normBalance (A B : X D → E) (i : D) (c : ℝ) (t : X D → ℝ)
    (h : ∀ x, c^2+(t x)^2=1) :
    ∑ x, (‖turn A B i c t x‖^2 + ‖back A B i c t x‖^2) =
      ∑ x, (‖A x‖^2 + ‖B x‖^2) := by
  let p : X D ≃ X D := ⟨fun x => flip x i,fun x => flip x i,fun x => twice x i,fun x => twice x i⟩
  rw [sum_add_distrib,sum_add_distrib,← Equiv.sum_comp p (fun x => ‖back A B i c t x‖^2),
    ← Equiv.sum_comp p (fun x => ‖B x‖^2),← sum_add_distrib,← sum_add_distrib]
  apply sum_congr rfl
  intro x _
  simpa only [turn,back,p,Equiv.coe_fn_mk,twice] using pairRotation (A x) (B (flip x i)) c (t x) (h x)

omit [Fintype D] in
lemma apart (x y : X D) (i : D) (eq : x i = y i) : x ≠ flip y i := by
  intro t
  have z := congrFun t i
  cases b : y i <;> simp [flip,eq,b] at z

omit [Fintype D] in
lemma notEdge (x y : X D) (i : D) (eq : x i = y i) (ne : x ≠ y) :
    ¬ inc x (flip y i) := by
  rintro ⟨j,h⟩
  by_cases a : j=i
  · subst j; exact ne (by simpa using congrArg (fun w => flip w i) h)
  have z := congrFun h i
  cases b : y i <;> simp [flip,a,eq,b] at z

theorem sweep (L R : X D → E) (supp : ∀ x y, ¬inc x y → ⟪L x,R y⟫_ℝ = 0)
    (c : ℝ) (t : D → X D → ℝ) (unit : ∀ i x, c^2+(t i x)^2=1) (s : Finset D) :
    ∃ A B : X D → E,
      (∑ x, (‖A x‖^2+‖B x‖^2)) = ∑ x, ‖R x‖^2 ∧
      (∀ x y, (∀ j ∈ s, x j = y j) → x ≠ y → ⟪L x,A y⟫_ℝ = 0) ∧
      (∀ x y, (∀ j ∈ s, x j = y j) → ⟪L x,B y⟫_ℝ = c^s.card * ⟪L x,R y⟫_ℝ) ∧
      ∀ x, ⟪L x,A x⟫_ℝ = c^(s.card-1) * ∑ i ∈ s, t i x * ⟪L x,R (flip x i)⟫_ℝ := by
  induction s using Finset.induction_on with
  | empty => exact ⟨0,R,by simp,by simp,by simp,by simp⟩
  | @insert i s hi ih =>
    obtain ⟨A,B,n,a,b,q⟩ := ih
    have atFlip (x y : X D) (e : ∀ j ∈ insert i s, x j = y j) :
        ∀ j ∈ s, x j = flip y i j := by
      intro j hj
      have ne : i ≠ j := by rintro rfl; contradiction
      simpa [flip,ne] using e j (mem_insert_of_mem hj)
    refine ⟨turn A B i c (t i),back A B i c (t i),(normBalance A B i c _ (unit i)).trans n,?_,?_,?_⟩
    · intro x y e ne
      rw [turn,inner_add_right,real_inner_smul_right,real_inner_smul_right,
        a x y (fun j hj => e j (mem_insert_of_mem hj)) ne,b x _ (atFlip x y e),
        supp _ _ (notEdge _ _ _ (e i (mem_insert_self ..)) ne)]
      ring
    · intro x y e
      rw [back,inner_sub_right,real_inner_smul_right,real_inner_smul_right,
        b x y (fun j hj => e j (mem_insert_of_mem hj)),a x _ (atFlip x y e)
        (apart _ _ _ (e i (mem_insert_self ..))),card_insert_of_notMem hi,pow_succ]
      ring
    · intro x
      rw [turn,inner_add_right,real_inner_smul_right,real_inner_smul_right,q,
        b x _ (atFlip x x (fun _ _ => rfl)),card_insert_of_notMem hi,Nat.add_sub_cancel,sum_insert hi]
      by_cases z : s = ∅
      · simp [z]
      have p : c*c^(s.card-1) = c^s.card := by
        rw [← pow_succ',Nat.sub_add_cancel (card_pos.mpr (nonempty_iff_ne_empty.mpr z))]
      linear_combination (∑ j ∈ s, t j x * ⟪L x,R (flip x j)⟫_ℝ)*p
end Cube.Walk
