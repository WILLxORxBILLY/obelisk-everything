import Reconstruct

/-! Eliminate quantification over all hidden transformations.
The comparisons refer only to preparations for the two original exchanges. -/
namespace Forcing.Reconstruction
noncomputable section
open Pooling

def Flat (w : V → ℝ) (Q : V → V) : Prop :=
  ∃ t : ℝ, ∀ v, Q v = v → w v = t * n v

def Settled (w : V → ℝ) : Prop :=
  Flat w Z ∧ Flat w (revV ∘ Z) ∧ Flat w X

def CheckPair (w : V → ℝ) (u v : V) : Prop :=
  w u = w v ∧ w (plus u v) = 2 * w u

def Six (w : V → ℝ) : Prop :=
  CheckPair w e₁ e₃ ∧ CheckPair w e₂ e₄ ∧
    CheckPair w (plus e₁ e₂) (plus e₃ e₄)

theorem six_of_settled {w : V → ℝ} (h : Settled w) : Six w := by
  obtain ⟨⟨p,a⟩,⟨q,b⟩,⟨r,c⟩⟩ := h
  have f (Q : V → V) (t : ℝ) (ht : ∀ v, Q v = v → w v = t * n v)
      (u v : V) (s : Q u = u) (j : Q v = v) (k : Q (plus u v) = plus u v)
      (eq : n u = n v) (sum : n (plus u v) = 2 * n u) : CheckPair w u v := by
    unfold CheckPair
    rw [ht _ s,ht _ j,ht _ k,sum,eq]
    constructor <;> ring
  refine ⟨f _ p a _ _ ?_ ?_ ?_ ?_ ?_, f _ q b _ _ ?_ ?_ ?_ ?_ ?_,
    f _ r c _ _ ?_ ?_ ?_ ?_ ?_⟩
  all_goals norm_num [Z,X,revV,plus,e₁,e₂,e₃,e₄,n,dot]

theorem settled_of_form (p q x y : ℝ) : Settled (score (obs p q x y)) := by
  refine ⟨⟨p,?_⟩,⟨q,?_⟩,⟨(p+q+2*x)/2,?_⟩⟩
  · rintro ⟨a,b,c,d⟩ h
    simp only [Z,V.mk.injEq] at h
    have b0 : b = 0 := by linarith [h.2.1]
    have d0 : d = 0 := by linarith [h.2.2.2]
    simp only [score,obs,n,dot,b0,d0]; ring
  · rintro ⟨a,b,c,d⟩ h
    simp only [Function.comp_apply,revV,Z,V.mk.injEq] at h
    have a0 : a = 0 := by linarith [h.1]
    have c0 : c = 0 := by linarith [h.2.2.1]
    simp only [score,obs,n,dot,a0,c0]; ring
  · rintro ⟨a,b,c,d⟩ h
    simp only [X,V.mk.injEq] at h
    simp only [score,obs,n,dot,h.1,h.2.2.1]; ring

private theorem expand_score {A : V → V} (s : Sym A) (v : V) :
    score A v =
    (A e₁).a * v.a^2 + (A e₂).b * v.b^2 + (A e₃).c * v.c^2 + (A e₄).d * v.d^2 +
    2*((A e₁).b*v.a*v.b + (A e₁).c*v.a*v.c + (A e₁).d*v.a*v.d +
       (A e₂).c*v.b*v.c + (A e₂).d*v.b*v.d + (A e₃).d*v.c*v.d) := by
  obtain ⟨a,b,c,d⟩ := rows s v
  have ab := s e₁ e₂
  have ac := s e₁ e₃
  have ad := s e₁ e₄
  have bc := s e₂ e₃
  have bd := s e₂ e₄
  have cd := s e₃ e₄
  simp [dot,e₁,e₂,e₃,e₄] at ab ac ad bc bd cd
  simp only [score,dot,a,b,c,d,e₁,e₂,e₃,e₄,← ab,← ac,← ad,← bc,← bd,← cd]
  ring

theorem form_of_six {A : V → V} (s : Sym A) (h : Six (score A)) :
    score A = score (obs (A e₁).a (A e₂).b (A e₁).b (A e₁).d) := by
  obtain ⟨⟨a,b⟩,⟨c,d⟩,⟨e,f⟩⟩ := h
  norm_num only [expand_score s,zero_mul,mul_zero,one_mul,mul_one,zero_add,add_zero,plus,e₁,e₂,e₃,e₄] at a b c d e f
  have ac : (A e₁).c = 0 := by unfold e₁; linarith only [a,b]
  have bd : (A e₂).d = 0 := by unfold e₂; linarith only [c,d]
  have cd : (A e₃).d = (A e₁).b := by unfold e₁ e₃; linarith only [a,c,e]
  have bc : (A e₂).c = -(A e₁).d := by unfold e₁ e₂; linarith only [a,b,c,d,e,f]
  funext v
  have aa : (A e₁).a = (A e₃).c := by unfold e₁ e₃; linarith only [a]
  have bb : (A e₂).b = (A e₄).d := by unfold e₂ e₄; linarith only [c]
  rw [expand_score s v,ac,bd,cd,bc,← aa,← bb]
  simp only [score,dot,obs]
  ring

theorem six_iff {w : V → ℝ} (b : BoundedWeight w) (p : Parallelogram w) :
    Six w ↔ OrderTest w := by
  constructor
  · intro six
    obtain ⟨A,⟨s,r⟩,_⟩ := unique b p
    have e : w = score A := funext r
    rw [e] at six ⊢
    rw [form_of_six s six]
    exact (complex_iff (sym_obs _ _ _ _)).mpr ⟨_,_,_,_,rfl⟩
  · intro ord
    obtain ⟨u,v,x,y,rfl⟩ := weight_form b p ord
    exact six_of_settled (settled_of_form u v x y)

theorem settled_iff {w : V → ℝ} (b : BoundedWeight w) (p : Parallelogram w) :
    Settled w ↔ OrderTest w := by
  refine ⟨fun h => (six_iff b p).mp (six_of_settled h),?_⟩
  intro ord
  obtain ⟨u,v,x,y,rfl⟩ := weight_form b p ord
  exact settled_of_form u v x y

theorem six_rule {u : V} (hu : n u = 1) {w : V → ℝ} :
    (BoundedWeight w ∧ Parallelogram w ∧ Six w ∧ w u = 1 ∧
      (∃ v, n v = 1 ∧ w v = 0)) ↔
    ∀ v, w v = ‖ComplexForm.braket (ComplexForm.encode u) (ComplexForm.encode v)‖^2 := by
  rw [← complex_rule hu]
  exact ⟨fun ⟨b,p,s,y,z⟩ => ⟨b,p,(six_iff b p).mp s,y,z⟩,
    fun h => ⟨h.bound,h.pool,(six_iff h.bound h.pool).mpr h.compare,h.yes,h.no⟩⟩

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.six_iff
#print axioms Forcing.Reconstruction.settled_iff
#print axioms Forcing.Reconstruction.six_rule
