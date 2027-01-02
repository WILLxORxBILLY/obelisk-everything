import Frame

namespace Forcing.Reconstruction
noncomputable section

/-- The coordinates use (real first, real second, imaginary first, imaginary second).
Only real scalars are needed to define these operators. -/
def obs (p q x y : ℝ) (v : V) : V :=
  ⟨p*v.a+x*v.b+y*v.d, x*v.a+q*v.b-y*v.c,
   -y*v.b+p*v.c+x*v.d, y*v.a+x*v.c+q*v.d⟩

theorem axes : Sym X ∧ Sym Y ∧ Sym Z ∧
    Function.Involutive X ∧ Function.Involutive Y ∧ Function.Involutive Z ∧
    anti X Z ∧ anti X Y ∧ anti Z Y ∧ ∀ u, Z (X (Y u)) = K u := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · intro u v; simp only [dot,X]; ring
  · intro u v; simp only [dot,Y]; ring
  · intro u v; simp only [dot,Z]; ring
  all_goals intro u; ext <;> simp [X,Y,Z,K,revV]

theorem rows {A : V → V} (h : Sym A) (v : V) :
    (A v).a = dot (A e₁) v ∧ (A v).b = dot (A e₂) v ∧
    (A v).c = dot (A e₃) v ∧ (A v).d = dot (A e₄) v := by
  rw [h,h,h,h]
  simp [dot,e₁,e₂,e₃,e₄]

theorem sym_obs (p q x y : ℝ) : Sym (obs p q x y) := by
  intro u v; simp only [dot,obs]; ring

theorem commK (p q x y : ℝ) : Function.Commute (obs p q x y) K := by
  intro u; ext <;> simp only [obs,K] <;> ring

/-- Every symmetric operator compatible with the complex structure, exactly. -/
theorem all_obs {A : V → V} (h : Sym A) :
    Function.Commute A K ↔ ∃ p q x y, A = obs p q x y := by
  constructor
  · intro c
    have e3 : A e₃ = K (A e₁) := by simpa [K,e₁,e₃] using c e₁
    have e4 : A e₄ = K (A e₂) := by simpa [K,e₂,e₄] using c e₂
    have u := h e₁ e₃
    have v := h e₂ e₄
    have w := h e₁ e₂
    have r := h e₁ e₄
    rw [e3] at u
    rw [e4] at v r
    simp [dot,K,e₁,e₂,e₃,e₄] at u v w r
    have c1 : (A e₁).c = 0 := by unfold e₁; linarith
    have c2 : (A e₂).d = 0 := by unfold e₂; linarith
    have c3 : (A e₂).a = (A e₁).b := w.symm
    have c4 : (A e₂).c = -(A e₁).d := by unfold e₁ e₂; linarith
    refine ⟨(A e₁).a,(A e₂).b,(A e₁).b,(A e₁).d,?_⟩
    funext z
    obtain ⟨a,b,c',d⟩ := rows h z
    ext <;> simp only [obs,a,b,c',d,e3,e4,dot,K,c1,c2,c3,c4] <;> ring
  · rintro ⟨p,q,x,y,rfl⟩
    exact commK p q x y

/-- The only symmetric directions anticommuting with both X and Z
are real multiples of the same third observable. -/
theorem one_direction {A : V → V} (h : Sym A) (x : anti A X) (z : anti A Z) :
    ∃ t, A = obs 0 0 0 t := by
  have e2 : A e₂ = revV (X (A e₁)) := x e₁
  have e4 : A e₄ = revV (X (A e₃)) := x e₃
  have eq (u : V) (e : Z u = u) : (A u).a = 0 ∧ (A u).c = 0 := by
    have r := z u
    rw [e] at r
    have s := congrArg V.a r
    have t := congrArg V.c r
    simp only [revV,Z] at s t
    constructor <;> linarith
  obtain ⟨a1,c1⟩ := eq e₁ (by simp [Z,e₁])
  obtain ⟨a3,c3⟩ := eq e₃ (by simp [Z,e₃])
  have u := h e₁ e₂
  have v := h e₃ e₄
  have w := h e₁ e₄
  rw [e2] at u
  rw [e4] at v w
  simp [dot,X,revV,e₁,e₂,e₃,e₄] at u v w
  have b1 : (A e₁).b = 0 := by unfold e₁; linarith
  have d3 : (A e₃).d = 0 := by unfold e₃; linarith
  have b3 : (A e₃).b = -(A e₁).d := by unfold e₁ e₃; linarith
  refine ⟨(A e₁).d,?_⟩
  funext r
  obtain ⟨a,b,c,d⟩ := rows h r
  ext <;> simp only [obs,a,b,c,d,e2,e4,dot,X,revV,a1,c1,a3,c3,b1,d3,b3] <;> ring

theorem only_third {A : V → V} (h : Sym A) (x : anti A X) (z : anti A Z)
    (sharp : Function.Involutive A) : A = Y ∨ A = revV ∘ Y := by
  obtain ⟨t,rfl⟩ := one_direction h x z
  have t2 := congrArg V.a (sharp e₁)
  simp [obs,e₁] at t2
  have ht : (t-1)*(t+1)=0 := by nlinarith
  rcases mul_eq_zero.mp ht with e|e
  · left; rw [sub_eq_zero.mp e]; funext u; ext <;> simp [Y,obs]
  · right; rw [eq_neg_of_add_eq_zero_left e]; funext u; ext <;> simp [Y,obs,revV]

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.axes
#print axioms Forcing.Reconstruction.all_obs
#print axioms Forcing.Reconstruction.only_third
