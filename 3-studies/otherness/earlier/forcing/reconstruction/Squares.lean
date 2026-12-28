import Frame
import Mathlib.Tactic.LinearCombination

/-!
On the four real coordinates of Frame, preserving the pairing and commuting
with X and Z already force a repeated orthogonal two-by-two block.
No linearity or surjectivity of the unknown function is assumed.
-/
namespace Forcing.Reconstruction
noncomputable section

def block (p r q s : ℝ) (u : V) : V :=
  ⟨p*u.a+r*u.c, p*u.b+r*u.d, q*u.a+s*u.c, q*u.b+s*u.d⟩

/-- α id + β K. -/
def turn (α β : ℝ) := block α (-β) β α

private theorem fixed_shape (v : V) (h : v = Z v) : v = ⟨v.a,0,v.c,0⟩ := by
  have hb := congrArg V.b h
  have hd := congrArg V.d h
  simp only [Z] at hb hd
  ext <;> simp <;> linarith

private theorem coordinates {T : V → V} (h : Blind T) :
    ∃ p r q s : ℝ, p^2+r^2 = 1 ∧ q^2+s^2 = 1 ∧ p*q+r*s = 0 ∧
      ∀ u, block p r q s (T u) = u := by
  have a := fixed_shape (T e₁) (h.2.2 e₁)
  have b := fixed_shape (T e₃) (h.2.2 e₃)
  have c : T e₂ = X (T e₁) := h.2.1 e₁
  have d : T e₄ = X (T e₃) := h.2.1 e₃
  refine ⟨(T e₁).a,(T e₁).c,(T e₃).a,(T e₃).c, ?_, ?_, ?_, ?_⟩
  · have hx := h.1 e₁ e₁
    rw [a] at hx
    simpa [dot,e₁,sq] using hx
  · have hx := h.1 e₃ e₃
    rw [b] at hx
    simpa [dot,e₃,sq] using hx
  · have hx := h.1 e₁ e₃
    rw [a,b] at hx
    simpa [dot,e₁,e₃] using hx
  · intro u
    have h₁ := h.1 e₁ u
    have h₂ := h.1 e₂ u
    have h₃ := h.1 e₃ u
    have h₄ := h.1 e₄ u
    rw [c] at h₂
    rw [d] at h₄
    rw [a] at h₁ h₂
    rw [b] at h₃ h₄
    ext
    · simpa [dot,e₁,block] using h₁
    · simpa [dot,e₂,block,X] using h₂
    · simpa [dot,e₃,block] using h₃
    · simpa [dot,e₄,block,X] using h₄

private theorem reflect_twice (p r : ℝ) (h : p^2+r^2 = 1) (u : V) :
    block p r r (-p) (block p r r (-p) u) = u := by
  ext <;> simp only [block]
  · linear_combination u.a * h
  · linear_combination u.b * h
  · linear_combination u.c * h
  · linear_combination u.d * h

private theorem turn_inverse (p r : ℝ) (h : p^2+r^2 = 1) (u : V) :
    turn p r (block p r (-r) p u) = u := by
  ext <;> simp only [turn,block]
  · linear_combination u.a * h
  · linear_combination u.b * h
  · linear_combination u.c * h
  · linear_combination u.d * h

theorem blind_classify {T : V → V} (h : Blind T) :
    ∃ p r : ℝ, p^2+r^2 = 1 ∧ (T = turn p r ∨ T = block p r r (-p)) := by
  obtain ⟨p,r,q,s,hp,hq,hc,hu⟩ := coordinates h
  refine ⟨p,r,hp,?_⟩
  have hd : (p*s-r*q)^2 = 1 := by
    linear_combination (q^2+s^2)*hp + hq - (p*q+r*s)*hc
  have eq : q = -(p*s-r*q)*r := by linear_combination -q*hp + p*hc
  have es : s = (p*s-r*q)*p := by linear_combination -s*hp + r*hc
  rcases sq_eq_one_iff.mp hd with he | he
  · rw [he] at eq es
    simp only [neg_mul,one_mul] at eq es
    rw [eq,es] at hu
    left
    funext u
    exact (turn_inverse p r hp (T u)).symm.trans (congrArg (turn p r) (hu u))
  · rw [he] at eq es
    simp only [neg_neg,neg_mul,one_mul] at eq es
    rw [eq,es] at hu
    right
    funext u
    exact (reflect_twice p r hp (T u)).symm.trans (congrArg (block p r r (-p)) (hu u))

theorem turn_square (p r : ℝ) :
    turn p r ∘ turn p r = turn (p^2-r^2) (2*p*r) := by
  funext u
  ext <;> simp only [Function.comp_apply,turn,block] <;> ring

/-- Every square is a rotation, with the identity included as turn 1 0. -/
theorem blind_square {T : V → V} (h : Blind T) :
    ∃ α β : ℝ, α^2+β^2 = 1 ∧ T ∘ T = turn α β := by
  obtain ⟨p,r,hp,rfl|rfl⟩ := blind_classify h
  · refine ⟨_,_,?_,turn_square p r⟩
    linear_combination (p^2+r^2+1)*hp
  · refine ⟨1,0,by norm_num,?_⟩
    funext u
    rw [Function.comp_apply,reflect_twice p r hp]
    simp [turn,block]

theorem turn_blind (p r : ℝ) (hp : p^2+r^2 = 1) : Blind (turn p r) := by
  refine ⟨?_,?_,?_⟩
  · intro u v
    simp only [turn,block,dot]
    linear_combination (u.a*v.a+u.b*v.b+u.c*v.c+u.d*v.d)*hp
  · intro u; ext <;> rfl
  · intro u; ext <;> simp [turn,block,Z] <;> ring

def halfTurnK := turn (Real.sqrt 2 / 2) (Real.sqrt 2 / 2)

theorem blind_root : Blind halfTurnK ∧ halfTurnK ∘ halfTurnK = K := by
  have hx : (Real.sqrt 2 / 2)^2 + (Real.sqrt 2 / 2)^2 = 1 := by
    nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 2 by norm_num)]
  refine ⟨turn_blind _ _ hx,?_⟩
  rw [halfTurnK,turn_square,sub_self,show 2*(Real.sqrt 2/2)*(Real.sqrt 2/2) = 1 by nlinarith]
  funext u
  simp [turn,block,K]

#print axioms blind_classify
#print axioms blind_square
#print axioms turn_blind
#print axioms blind_root

end
end Forcing.Reconstruction
