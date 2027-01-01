import Mathlib.Tactic

namespace R47
noncomputable section

@[ext] structure E where
  a : ℝ
  b : ℝ
  c : ℝ

def K (x y : E) : E := ⟨
  2*((x.a+x.c)*(y.a+y.b)-(x.a+x.b)*(y.a+y.c)),
  2*((x.a+x.b)*(y.b+y.c)-(x.b+x.c)*(y.a+y.b)),
  2*((x.b+x.c)*(y.a+y.c)-(x.a+x.c)*(y.b+y.c))⟩

def P : E := ⟨1,0,0⟩
def Y : E := ⟨0,1,0⟩
def Z : E := ⟨0,0,1⟩
def Q : E := ⟨20/21,5/21,-4/21⟩
def S (a b : ℝ) : E := ⟨a,b,-b⟩
def B (s : ℝ) := S (18/21*s) (2/21*s)

theorem start : K P Q = B 1 := by
  ext <;> norm_num [B,S,K,P,Q]

theorem reverse (x y : E) : K x y = ⟨-(K y x).a,-(K y x).b,-(K y x).c⟩ := by
  ext <;> simp only [K] <;> ring

theorem pump (a b : ℝ) : K (K Y (S a b)) P = S (8*a) (8*b) := by
  ext <;> simp only [S,K,Y,P] <;> ring

theorem shrink (a b : ℝ) : K (K Q (S a b)) P = S (8/21*a) (8/21*b) := by
  ext <;> simp only [S,K,Q,P] <;> ring

theorem branch1 (s : ℝ) : K Q (K (B s) Y) = B (128/21*s) := by
  ext <;> simp only [B,S,K,Y,Q] <;> ring

theorem branch2 (s : ℝ) : K P (K (B s) Y) = B (8*s) := by
  ext <;> simp only [B,S,K,Y,P] <;> ring

theorem branch3 (s : ℝ) : K (K Z (B s)) Q = B (200/21*s) := by
  ext <;> simp only [B,S,K,Z,Q] <;> ring

theorem word (a b : ℝ) :
    K P (K Z (K Y (K Q (K Z (K Y (S a b)))))) =
    S (512/21*(4*a-20*b)) (512/21*(21*a-5*b)) := by
  ext <;> simp only [K,P,Q,Y,Z,S] <;> ring

theorem ellipse (a b : ℝ) :
    let u := 4*a-20*b
    let v := 21*a-5*b
    21*u^2-9*u*v+20*v^2 = 400*(21*a^2-9*a*b+20*b^2) := by
  dsimp; ring

def step (x y : ℝ) := 1024/9261 ≤ y ∧ y ≤ 1 ∧
    (y=8/21*x ∨ y=128/21*x ∨ y=8*x ∨ y=200/21*x)

theorem upper (x y : ℝ) (lo : 16/21 ≤ x) (hi : x ≤ 1) :
    step x y ↔ y=8/21*x := by
  unfold step
  constructor
  · rintro ⟨_,h,t|t|t|t⟩ <;> linarith
  · intro e
    exact ⟨by linarith,by linarith,Or.inl e⟩

theorem middle (x y : ℝ) (lo : 16/21 ≤ x) (hi : x ≤ 1) :
    step (8/21*x) y ↔ y=(8/21)^2*x := by
  unfold step
  constructor
  · rintro ⟨_,h,t|t|t|t⟩ <;> linarith
  · intro e
    exact ⟨by linarith,by linarith,Or.inl (by linarith)⟩

theorem bottom (x y : ℝ) (lo : 16/21 ≤ x) (hi : x ≤ 1) :
    step ((8/21)^2*x) y ↔ y=8192/9261*x ∨ (x ≤ 441/512 ∧ y=512/441*x) := by
  unfold step
  constructor
  · rintro ⟨u,h,t|t|t|t⟩
    · linarith
    · left; linarith
    · right; constructor <;> linarith
    · linarith
  · rintro (e|⟨h,e⟩)
    · exact ⟨by linarith,by linarith,Or.inr (Or.inl (by linarith))⟩
    · exact ⟨by linarith,by linarith,Or.inr (Or.inr (Or.inl (by linarith)))⟩

theorem forced_top (y u v : ℝ) (lo : 128/21*(1024/9261) ≤ y)
    (h : step y u) (g : step u v) : 16/21 ≤ y := by
  unfold step at h g
  obtain ⟨_,hu,t|t|t|t⟩ := h
  · rcases g with ⟨l,hv,w|w|w|w⟩ <;> linarith
  · linarith
  · linarith
  · linarith

theorem viable (x y : ℝ) (lo : 16/21 ≤ x) (hi : x ≤ 1) :
    (step ((8/21)^2*x) y ∧ ∃ u v, step y u ∧ step u v) ↔
    (441/512 ≤ x ∧ y=8192/9261*x) ∨ (x ≤ 441/512 ∧ y=512/441*x) := by
  rw [bottom x y lo hi]
  constructor
  · rintro ⟨e|e,u,v,f,h⟩
    · have : 16/21 ≤ y := forced_top y u v (by linarith) f h
      left; exact ⟨by linarith,e⟩
    · exact Or.inr e
  · intro k
    have a : 16/21 ≤ y := by rcases k with ⟨_,_⟩|⟨_,_⟩ <;> linarith
    have b : y ≤ 1 := by rcases k with ⟨_,_⟩|⟨_,_⟩ <;> linarith
    exact ⟨k.imp And.right id,8/21*y,(8/21)^2*y,
      (upper _ _ a b).mpr rfl,(middle _ _ a b).mpr rfl⟩

theorem root (t u : ℝ) (l : 16*t ≤ 1) (eq : 1-u=16*t)
    (unit : t-t^2+u*(t-u)=0) : t=1/21 ∧ u=5/21 := by
  have h : (21*t-1)*(13*t-1)=0 := by
    rw [show u = 1-16*t by linarith] at unit
    linear_combination -unit
  rcases mul_eq_zero.mp h with a|a <;> constructor <;> linarith

theorem ratio : (8192/9261:ℝ)/(512/441)=16/21 := by norm_num


def det3 (x y z : E) : ℝ :=
  x.a*(y.b*z.c-y.c*z.b)+x.b*(y.c*z.a-y.a*z.c)+x.c*(y.a*z.b-y.b*z.a)

def scale (r : ℝ) (b : E) : E := ⟨r*b.a,r*b.b,r*b.c⟩

theorem twoRounds (x y z : E) :
    K (K x y) (K y z) = scale (32*det3 x y z) y := by
  ext <;> simp only [K,scale,det3] <;> ring

theorem feedback (x : ℕ → E) (h : ∀ n : ℕ, x (n+5) = K (x (n+4)) (x n)) (n : ℕ) :
    x (n+10) = scale (32*det3 (x (n+8)) (x (n+4)) (x n)) (x (n+4)) := by
  calc
    x (n+10) = K (x (n+9)) (x (n+5)) := h (n+5)
    _ = K (K (x (n+8)) (x (n+4))) (K (x (n+4)) (x n)) :=
      congrArg₂ K (h (n+4)) (h n)
    _ = _ := twoRounds _ _ _

theorem spectrum (x : ℝ) :
    x^5-x^4-1 = (x^2-x+1)*(x^3-x-1) := by ring

end
end R47
#print axioms R47.start
#print axioms R47.reverse
#print axioms R47.pump
#print axioms R47.shrink
#print axioms R47.branch1
#print axioms R47.branch2
#print axioms R47.branch3
#print axioms R47.word
#print axioms R47.ellipse
#print axioms R47.upper
#print axioms R47.middle
#print axioms R47.bottom
#print axioms R47.forced_top
#print axioms R47.viable
#print axioms R47.root
#print axioms R47.ratio
#print axioms R47.twoRounds
#print axioms R47.feedback
#print axioms R47.spectrum
