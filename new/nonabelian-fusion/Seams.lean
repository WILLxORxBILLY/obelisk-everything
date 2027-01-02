import Global
import Recover

/- Moving-point degeneration. F0 denotes the normalized highest
summand in the all-active rank-two case. At an inactive vertex the
whole fixed sector has rank at most one and fifth degree -1. -/
set_option autoImplicit false
noncomputable section
open GlobalDegree
namespace Seams

/-- A nonpositive degree test using a section of the fifth power.
No trivialization on the coarse sphere of the original line is used. -/
def Degree (n : ℤ) (v : Option ℂ → ℂ) : Prop :=
  ∃ s : Sphere n, ∀ x, s.val x = 0 ↔ v x = 0

theorem negative {n : ℤ} {v : Option ℂ → ℂ} (h : Degree n v)
    (hn : n < 0) (x : Option ℂ) : v x = 0 := by
  obtain ⟨s,e⟩ := h
  by_contra a
  exact hn.ne (s.rigid hn.le ⟨x,mt (e _).mp a⟩).1

theorem equalZero {v : Option ℂ → ℂ} (h : Degree 0 v)
    (x y : Option ℂ) : v x = 0 ↔ v y = 0 := by
  obtain ⟨s,e⟩ := h
  rw [← e,← e]
  constructor
  · intro z
    by_contra ne
    exact (s.rigid le_rfl ⟨y,ne⟩).2 x z
  · intro z
    by_contra ne
    exact (s.rigid le_rfl ⟨x,ne⟩).2 y z

variable {V E : Type}
/-- True is tau. Edges connect the components carrying the moving mark. -/
structure Curve (V E : Type) where
  meet : V → V → E → Prop
  symm : ∀ {v w e}, meet v w e → meet w v e
  point : V → E → Option ℂ
  used : ∀ e, ∃ v w, meet v w e
  reach : ∀ v w, Relation.ReflTransGen (fun i j => ∃ e, meet i j e) v w

variable {T : Curve V E}
def active (T : Curve V E) (v : V) (p : E → Bool) :=
  ∀ w e, T.meet v w e → p e = true

/-- The two rows of a local triangular frame. Use the high row for
a rank-one sector, and pad absent rows by zero. -/
structure Section (T : Curve V E) where
  high : V → (E → Bool) → Option ℂ → ℂ
  low : V → (E → Bool) → Option ℂ → ℂ
  quotient : ∀ v p, Degree (-2) (low v p)
  line : (∀ v p x, low v p x = 0) →
    ∀ v p, (active T v p → Degree 0 (high v p)) ∧
           (¬ active T v p → Degree (-1) (high v p))
  glue : ∀ {v w e}, T.meet v w e → ∀ p, p e = true →
    (high v p (T.point v e) = 0 ↔ high w p (T.point w e) = 0)

namespace Section
variable (s : Section T)
theorem lower (v : V) (p : E → Bool) (x) : s.low v p x = 0 :=
  negative (s.quotient v p) (by decide) x

theorem persists {v : V} {p : E → Bool} {x} (h : s.high v p x ≠ 0) :
    active T v p ∧ ∀ y, s.high v p y ≠ 0 := by
  have g := s.line s.lower v p
  have ac : active T v p := by
    by_contra ne
    exact h (negative (g.2 ne) (by decide) x)
  exact ⟨ac,fun y => mt (equalZero (g.1 ac) y x).mp h⟩

theorem follow {v : V} {p : E → Bool} {x} (h : s.high v p x ≠ 0) (w : V) :
    ∀ y, s.high w p y ≠ 0 := by
  induction T.reach v w with
  | refl => exact (s.persists h).2
  | @tail u t _ step ih =>
    obtain ⟨e,g⟩ := step
    have live := ih (T.point u e)
    have k := (s.persists live).1 t e g
    exact (s.persists (mt (s.glue g p k).mpr live)).2

theorem only {v : V} {p : E → Bool} {x} (h : s.high v p x ≠ 0) : p = fun _ => true := by
  funext e
  obtain ⟨i,j,g⟩ := T.used e
  exact (s.persists (s.follow h i none)).1 j e g

theorem inject (v : V) (x) (h : s.high v (fun _ => true) x = 0) :
    ∀ w p y, s.high w p y = 0 := by
  intro w p y
  by_contra a
  have eq := s.only a
  subst p
  exact s.follow a v x h
end Section

/-- Injectivity of one point evaluation gives the dimension bound even
when the high coefficients are read only after killing the quotient. -/
structure Model (T : Curve V E) (S : Type) [AddCommGroup S] [Module ℂ S] where
  data : S → Section T
  faithful : ∀ s, (∀ v p x, (data s).high v p x = 0) → s = 0
  v : V
  x : Option ℂ
  ev : S →ₗ[ℂ] ℂ
  read : ∀ s, ev s = (data s).high v (fun _ => true) x

theorem rigidity {S : Type} [AddCommGroup S] [Module ℂ S] (m : Model T S)
    {v : S} (nz : v ≠ 0) (w : S) : ∃ c : ℂ, w = c • v := by
  have inj (s : S) (h : m.ev s = 0) : s = 0 :=
    m.faithful s ((m.data s).inject m.v m.x ((m.read s).symm.trans h))
  have live : m.ev v ≠ 0 := fun e => nz (inj _ e)
  refine ⟨m.ev w / m.ev v,sub_eq_zero.mp (inj _ ?_)⟩
  rw [map_sub,map_smul,smul_eq_mul,div_mul_cancel₀ _ live,sub_self]

variable {H W : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    [NormedAddCommGroup W] [NormedSpace ℂ W]

/-- Comparison after specialization. A dimension-preserving injection is
needed on the section space, not on each evaluation fiber. -/
theorem period (r : ℕ → H) (ev : H →L[ℂ] W) {S : Type} [AddCommGroup S]
    [Module ℂ S] (m : Model T S) (sp : H →ₗ[ℂ] S)
    (inj : ∀ w, Recover.valid r w → sp w = 0 → w = 0)
    {v : H} (sol : Recover.valid r v) (live : ev v ≠ 0) :
    Recover.result r ev = ↑(ℂ ∙ ev v) := by
  have nz : sp v ≠ 0 := fun e => live (by rw [inj v sol e,map_zero])
  apply Recover.identifies _ _ _ sol
  intro x h
  obtain ⟨c,q⟩ := rigidity m nz (sp x)
  refine ⟨c,sub_eq_zero.mp (inj _ ?_ ?_)⟩
  · intro j
    rw [inner_sub_right,inner_smul_right,sol j,h j,mul_zero,sub_zero]
  · rw [map_sub,map_smul,q,sub_self]

#print axioms negative
#print axioms equalZero
#print axioms Section.only
#print axioms Section.inject
#print axioms rigidity
#print axioms period
end Seams
