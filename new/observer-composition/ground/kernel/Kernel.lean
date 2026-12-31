import Std
set_option autoImplicit false
namespace Joint

-- One implementation per delivered type, including overlapping obligations.
def Fits {W D A : Type} (view : W → D) (ok : W → A → Prop) :=
  ∃ choose : D → A, ∀ w, ok w (choose (view w))

theorem allAtOnce {W D A : Type} (view : W → D) (ok : W → A → Prop) :
    Fits view ok ↔ ∀ d, ∃ a, ∀ w, view w = d → ok w a := by
  constructor
  · rintro ⟨c,h⟩ d
    refine ⟨c d,?_⟩
    rintro w rfl
    exact h w
  · intro h
    exact ⟨fun d => (h d).choose, fun w => (h (view w)).choose_spec w rfl⟩

-- Extra memory computed from old data cannot repair an empty intersection.
theorem noPostprocess {W D A Y : Type} (view : W → D) (ok : W → A → Prop)
    (g : D → Y) (h : Fits (g ∘ view) ok) : Fits view ok := by
  obtain ⟨c,H⟩ := h
  exact ⟨c ∘ g,H⟩

-- Exclusion model. A common action may omit a single axis.
theorem omittedAxis {D A : Type} (v : A → D) :
    Fits v (fun i j => j ≠ i) ↔ ∀ d, ∃ j, v j ≠ d := by
  rw [allAtOnce]
  constructor
  · intro h d
    obtain ⟨j,H⟩ := h d
    exact ⟨j,fun e => H j e rfl⟩
  · intro h d
    obtain ⟨j,H⟩ := h d
    exact ⟨j,fun w e hw => H (hw ▸ e)⟩

-- Three-axis rational dual. e is the actual mass sent to the desired sector.
-- x_i are signed correlations in that sector for the three axis pairs.
theorem sector (p q e x y z loss eps : Rat)
    (w : x+y+z ≤ e+2*p)
    (s : e-q ≤ loss) (r : q-e ≤ loss)
    (a : q-x+loss ≤ 2*eps) (b : q-y+loss ≤ 2*eps)
    (c : q-z+loss ≤ 2*eps) : q-p ≤ 3*eps := by
  grind

theorem saturate (p q : Rat) :
    let x := p+(q-p)/3
    x+x+x = q+2*p ∧ q-x = 2*((q-p)/3) := by
  dsimp
  constructor <;> grind

structure Inputs where
  x : Bool
  y : Bool
  z : Bool

def diag (l m r a b c t : Bool) (v : Inputs) :=
  (l && v.x) ^^ (m && v.y) ^^ (r && v.z) ^^ (a && v.x && v.y) ^^
  (b && v.x && v.z) ^^ (c && v.y && v.z) ^^ (t && v.x && v.y && v.z)

def pairTests (f : Inputs → Bool) :=
  f ⟨true,false,false⟩ = false ∧ f ⟨false,true,false⟩ = false ∧
  f ⟨false,false,true⟩ = false ∧ f ⟨true,true,false⟩ = false ∧
  f ⟨true,false,true⟩ = false ∧ f ⟨false,true,true⟩ = false

theorem closure (l m r a b c t : Bool) (h : pairTests (diag l m r a b c t)) :
    ∀ v, diag l m r a b c t v = (t && v.x && v.y && v.z) := by
  simp [pairTests,diag] at h
  obtain ⟨rfl,rfl,rfl,h1,h2,h3⟩ := h
  simp at h1 h2 h3
  simp [diag,h1,h2,h3]

-- The six-slot symmetrization is the exponent of the slant commutator.
def symm (f : Inputs → Inputs → Inputs → Bool) (u v w : Inputs) :=
  f u v w ^^ f v w u ^^ f w u v ^^ f u w v ^^ f v u w ^^ f w v u

theorem invisible (u v w : Inputs) :
    symm (fun a b c => a.x && b.y && c.y) u v w = false := by
  simp [symm, Bool.and_comm, Bool.and_left_comm,
        Bool.xor_comm, Bool.xor_left_comm]

-- Diagonal specialization to an order-two label in the support.
-- The product coefficient is cancellable in the phase group.
theorem diagonalBlock {A : Type} (mul : A → A → A) (one sign coeff : A)
    (rightUnit : ∀ a, mul a one = a) (leftUnit : ∀ a, mul one a = a)
    (cancel : ∀ a b, mul a coeff = mul b coeff → a = b)
    (coherent : mul coeff one = mul sign (mul coeff one))
    (twisted : sign ≠ one) : False := by
  rw [rightUnit] at coherent
  exact twisted (cancel sign one (coherent.symm.trans (leftUnit coeff).symm))

#print axioms allAtOnce
#print axioms noPostprocess
#print axioms omittedAxis
#print axioms sector
#print axioms saturate
#print axioms closure
#print axioms invisible
#print axioms diagonalBlock
end Joint
