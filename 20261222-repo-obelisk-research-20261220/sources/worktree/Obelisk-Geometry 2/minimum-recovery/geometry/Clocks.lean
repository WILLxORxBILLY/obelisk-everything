import Pauli

/-! A directional derivative calculation. The two projector fields are
(e0+e1) and (e0+e3) in the anti-Hermitian chart. -/
namespace CellGeometry
open Focus Real
noncomputable section

def kX : V := ⟨1,1,0,0⟩
def kZ : V := ⟨1,0,0,1⟩
def kM : V := ⟨1,0,0,-1⟩

theorem null_clocks : g kX kX = 0 ∧ g kZ kZ = 0 ∧ g kM kM = 0 := by
  norm_num [g,kX,kZ,kM]

/-- L is the derivative of log scale, represented by a covector. -/
def pair (l v : V) := l.t*v.t + l.x*v.x + l.y*v.y + l.z*v.z

/-- The change of acceleration for exp(2f)g, where l=df. -/
def change (l v : V) :=
  sub (sm (2 * pair l v) v) (sm (g v v) ⟨-l.t,l.x,l.y,l.z⟩)

theorem null_clock (l v : V) (hn : g v v = 0) (ht : v.t = 1) :
    change l v = o ↔ pair l v = 0 := by
  constructor
  · intro h
    have e := congrArg V.t h
    simp [change,hn,sub,sm,add,o,ht] at e
    exact e
  · intro h
    simp [change,hn,h,sub,sm,add,o]

theorem central_clock (l : V) : change l e0 = o ↔ l = o := by
  cases l
  simp [change,pair,g,e0,o,sub,sm,add]
  grind

/-- A class of real functions with left-invariant differentiation.
The 'bracket' field is the differential operator commutator identity. -/
structure Fields (U : Type) where
  diff : V → (U → ℝ) → U → ℝ
  cov : (U → ℝ) → U → V
  dual : ∀ v f p, diff v f p = pair (cov f p) v
  zero : ∀ v, diff v 0 = 0
  bracket : ∀ v w f, diff (B e0 v w) f = diff v (diff w f) - diff w (diff v f)

variable {U : Type} (L : Fields U) (f : U → ℝ)

theorem generate (v w : V) (hv : L.diff v f = 0) (hw : L.diff w f = 0) :
    L.diff (B e0 v w) f = 0 := by
  rw [L.bracket,hv,hw,L.zero,L.zero,sub_zero]

theorem two_clocks (hx : ∀ p, change (L.cov f p) kX = o)
    (hz : ∀ p, change (L.cov f p) kZ = o) (p : U) : L.cov f p = o := by
  have x : L.diff kX f = 0 := by
    funext q
    rw [L.dual]
    exact (null_clock _ _ null_clocks.1 rfl).mp (hx q)
  have z : L.diff kZ f = 0 := by
    funext q
    rw [L.dual]
    exact (null_clock _ _ null_clocks.2.1 rfl).mp (hz q)
  have y := generate L f _ _ z x
  have w := generate L f _ _ x y
  have test (v : V) (h : L.diff v f = 0) : pair (L.cov f p) v = 0 := by
    rw [← L.dual,h]; rfl
  have a := test _ x
  have b := test _ z
  have c := test _ y
  have d := test _ w
  generalize L.cov f p = l at a b c d ⊢
  cases l
  simp [B,e0,kX,kZ,pair,o] at a b c d ⊢
  grind

/-- One projector clock alone leaves a scale freedom. The conformal
factor at U is exp(c (1 - Re U22)). For the Z projector only column 1 moves. -/
def logScale (c : ℝ) (A : Forcing.Quantum.M) : ℝ := c*(1-(A 1 1).re)
def phase (s : ℝ) : Forcing.Quantum.M :=
  !![Complex.exp (-Complex.I * s),0;0,1]
def opposite (s : ℝ) : Forcing.Quantum.M :=
  !![1,0;0,Complex.exp (-Complex.I * s)]

theorem invisible (c s : ℝ) (A : Forcing.Quantum.M) :
    logScale c (A * phase s) = logScale c A := by
  simp [logScale,phase,Matrix.mul_apply,Fin.sum_univ_two]

theorem changed (c s : ℝ) :
    logScale c (opposite s) = c*(1 - cos s) := by
  simp [logScale,opposite,Complex.exp_re]

theorem opposite_second (c : ℝ) :
    deriv (deriv (fun s => logScale c (opposite s))) 0 = c := by
  simp_rw [changed]
  have h : deriv (fun s => c*(1 - cos s)) = fun s => c*sin s := by
    funext s
    refine (((hasDerivAt_cos s).const_sub 1).const_mul c).congr_deriv ?_ |>.deriv
    ring
  rw [h,((hasDerivAt_sin (0:ℝ)).const_mul c).deriv]
  simp

end
end CellGeometry
#print axioms CellGeometry.central_clock
#print axioms CellGeometry.two_clocks
#print axioms CellGeometry.invisible
#print axioms CellGeometry.opposite_second
