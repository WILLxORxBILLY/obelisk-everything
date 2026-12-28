import Squares
import Axes

/-!
Compare doing two changes in the opposite orders. Each change preserves
the pairing of vectors and the two named questions X and Z. No probability
rule or preferred imaginary unit occurs in the comparison.
-/
namespace Forcing.Reconstruction
noncomputable section

def score (A : V → V) (v : V) := dot (A v) v
def NoOrder (A : V → V) : Prop :=
  ∀ F G, Blind F → Blind G → ∀ v, score A (F (G v)) = score A (G (F v))
def NoChange (A : V → V) : Prop :=
  ∀ F, Blind F → ∀ v, score A (F v) = score A v

def mirror (v : V) : V := ⟨v.a,v.b,-v.c,-v.d⟩

theorem mirror_blind : Blind mirror := by
  refine ⟨?_,?_,?_⟩
  · intro u v; simp [dot,mirror]
  · intro u; rfl
  · intro u; rfl

theorem reverse_turn (u : V) : mirror (halfTurnK (mirror (halfTurnK u))) = u := by
  have h : (Real.sqrt 2/2)^2+(Real.sqrt 2/2)^2=1 := by
    nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 2 by norm_num)]
  ext <;> simp only [halfTurnK,turn,block,mirror]
  · linear_combination u.a * h
  · linear_combination u.b * h
  · linear_combination u.c * h
  · linear_combination u.d * h

theorem necessary {A : V → V} (ord : NoOrder A) (v : V) : score A (K v) = score A v := by
  have e := ord _ _ blind_root.1 mirror_blind (mirror (halfTurnK v))
  have m : ∀ u, mirror (mirror u) = u := fun u => by simp [mirror]
  rwa [m,show halfTurnK (halfTurnK v) = K v from congrFun blind_root.2 v,reverse_turn] at e

def together (u v : V) : V := ⟨u.a+v.a,u.b+v.b,u.c+v.c,u.d+v.d⟩

theorem polar {A : V → V} (h : Sym A) (v w : V) :
    score A (together v w) = score A v + score A w + 2*dot (A v) w := by
  have split (u : V) : dot u (together v w) = dot u v + dot u w := by
    simp only [dot,together]; ring
  have split' (u : V) : dot (together v w) u = dot v u + dot w u := by
    simp only [dot,together]; ring
  have comm (u t : V) : dot u t = dot t u := by simp only [dot]; ring
  unfold score
  rw [split,h _ v,h _ w,split',split',← h v,← h w v,comm (A w) v,← h v w,← h w w]
  ring

theorem comm_of_score {A : V → V} (h : Sym A) (eq : ∀ v, score A (K v) = score A v) :
    Function.Commute A K := by
  have same (v w : V) : dot (A (K v)) (K w) = dot (K (A v)) (K w) := by
    have e := eq (together v w)
    have k : K (together v w) = together (K v) (K w) := by ext <;> simp only [K,together] <;> ring
    rw [k,polar h,polar h,eq v,eq w] at e
    rw [show dot (K (A v)) (K w) = dot (A v) w by simp only [dot,K]; ring]
    linarith
  intro v
  have a := same v e₁
  have b := same v e₂
  have c := same v e₃
  have d := same v e₄
  simp [dot,e₁,e₂,e₃,e₄,K] at a b c d
  ext <;> simp only [K] <;> linarith only [a,b,c,d]

theorem obs_turn {p q x y α β : ℝ} (h : α^2+β^2=1) (u : V) :
    score (obs p q x y) (turn α β u) = score (obs p q x y) u := by
  have c : obs p q x y (turn α β u) = turn α β (obs p q x y u) := by
    ext <;> simp only [obs,turn,block] <;> ring
  unfold score
  rw [c,(turn_blind α β h).1]

theorem obs_mirror (p q x y : ℝ) (u : V) :
    score (obs p q x y) (mirror u) = score (obs p q x (-y)) u := by
  simp only [score,dot,obs,mirror]
  ring

theorem sign_of_blind {T : V → V} (h : Blind T) :
    ∃ s : ℝ, ∀ p q x y : ℝ, ∀ v, score (obs p q x y) (T v) = score (obs p q x (s*y)) v := by
  obtain ⟨α,β,hα,rfl|rfl⟩ := blind_classify h
  · refine ⟨1,fun p q x y v => ?_⟩
    rw [one_mul,obs_turn hα]
  · refine ⟨-1,fun p q x y v => ?_⟩
    have f : block α β β (-α) v = turn α β (mirror v) := by
      ext <;> simp only [block,turn,mirror] <;> ring
    rw [f,obs_turn hα,obs_mirror,neg_one_mul]

theorem complex_iff {A : V → V} (h : Sym A) :
    NoOrder A ↔ ∃ p q x y : ℝ, A = obs p q x y := by
  constructor
  · intro ord
    exact (all_obs h).mp (comm_of_score h (necessary ord))
  · rintro ⟨p,q,x,y,rfl⟩ F G f g v
    obtain ⟨s,r⟩ := sign_of_blind f
    obtain ⟨t,w⟩ := sign_of_blind g
    rw [r,w,w,r,mul_left_comm t s y]

theorem real_iff {A : V → V} (h : Sym A) :
    NoChange A ↔ ∃ p q x : ℝ, A = obs p q x 0 := by
  constructor
  · intro c
    have ord : NoOrder A := by
      intro F G hf hg v
      rw [c F hf,c G hg,c G hg,c F hf]
    obtain ⟨p,q,x,y,rfl⟩ := (complex_iff h).mp ord
    have e := c _ mirror_blind ⟨1,0,0,1⟩
    simp only [score,dot,obs,mirror] at e
    have yz : y = 0 := by linarith
    exact ⟨p,q,x,by rw [yz]⟩
  · rintro ⟨p,q,x,rfl⟩ F f v
    obtain ⟨s,r⟩ := sign_of_blind f
    rw [r,mul_zero]

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.complex_iff
#print axioms Forcing.Reconstruction.real_iff
