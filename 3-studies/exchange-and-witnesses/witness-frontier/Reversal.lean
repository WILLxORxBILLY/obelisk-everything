import Std

/-!
An involution with the same order-agreement tests as a square root
of J exists exactly when a central square root of J exists.
The operations are functions. No group, field, or free action of J
is assumed. Products act from right to left.
-/
set_option autoImplicit false
namespace Frontier.Reversal
variable {X : Type} {H : (X → X) → Prop} {J R Y I : X → X}

def Commute (f g : X → X) : Prop := ∀ t, f (g t) = g (f t)
def Opposite (J f g : X → X) : Prop := ∀ t, f (g t) = J (g (f t))
def Involution (f : X → X) : Prop := ∀ t, f (f t) = t
def Square (f J : X → X) : Prop := ∀ t, f (f t) = J t
def Central (H : (X → X) → Prop) (f : X → X) : Prop :=
  ∀ g, H g → Commute f g
def SameProfile (H : (X → X) → Prop) (f g : X → X) : Prop :=
  ∀ k, H k → (Commute f k ↔ Commute g k)

structure Laws (H : (X → X) → Prop) (J : X → X) : Prop where
  closed : ∀ {f g}, H f → H g → H (f ∘ g)
  twice : Involution J
  central : Central H J
  orders : ∀ {f g}, H f → H g → Commute f g ∨ Opposite J f g

/-- The two involutions already supply R = XZ. -/
theorem product_square {x z : X → X} (hx : Involution x) (hz : Involution z)
    (anti : Opposite J x z) : Square (x ∘ z) J := by
  intro t
  change x (z (x (z t))) = J t
  rw [anti,hx,hz]

/-- With matching tests, either both operations pass the given test
or the two partner reversals cancel in their product. -/
theorem product_central (L : Laws H J) (hy : H Y) (hr : H R)
    (same : SameProfile H Y R) : Central H (Y ∘ R) := by
  intro g hg t
  change Y (R (g t)) = g (Y (R t))
  have pos (rg : Commute R g) : Y (R (g t)) = g (Y (R t)) := by
    rw [rg,(same g hg).mpr rg]
  rcases L.orders hr hg with rg | rg
  · exact pos rg
  rcases L.orders hy hg with yg | yg
  · exact pos ((same g hg).mp yg)
  · rw [rg,← L.central Y hy,yg,L.twice]

/-- A matching involution constructs the central root I = YR. -/
theorem to_scalar (L : Laws H J) (hr : H R) (sq : Square R J)
    (hy : H Y) (inv : Involution Y) (same : SameProfile H Y R) :
    H (Y ∘ R) ∧ Central H (Y ∘ R) ∧ Square (Y ∘ R) J := by
  have yr : Commute Y R := (same R hr).mpr (fun _ => rfl)
  refine ⟨L.closed hy hr,product_central L hy hr same,?_⟩
  intro t
  change Y (R (Y (R t))) = J t
  rw [← yr,inv,sq]

/-- Left multiplication by an injective central operation preserves
every order-agreement test. -/
theorem keep_profile (R : X → X) (cent : Central H I) (inj : Function.Injective I) :
    SameProfile H (I ∘ R) R := by
  intro g hg
  constructor
  · intro h t
    apply inj
    rw [cent g hg]
    exact h t
  · intro h t
    change I (R (g t)) = g (I (R t))
    rw [h,cent g hg]

/-- The central root constructs the matching involution Y = IR.
Its injectivity follows from I⁴ = id. -/
theorem to_involution (L : Laws H J) (hr : H R) (sq : Square R J)
    (hi : H I) (cent : Central H I) (root : Square I J) :
    H (I ∘ R) ∧ Involution (I ∘ R) ∧ SameProfile H (I ∘ R) R := by
  have inj : Function.Injective I := by
    intro t u eq
    have ee : J t = J u := (root t).symm.trans ((congrArg I eq).trans (root u))
    exact (L.twice t).symm.trans ((congrArg J ee).trans (L.twice u))
  refine ⟨L.closed hi hr,?_,keep_profile R cent inj⟩
  intro t
  change I (R (I (R t))) = t
  rw [← cent R hr,root,sq,L.twice]

theorem reversal_iff (L : Laws H J) (hr : H R) (sq : Square R J) :
    (∃ Y, H Y ∧ Involution Y ∧ SameProfile H Y R) ↔
    (∃ I, H I ∧ Central H I ∧ Square I J) := by
  constructor
  · rintro ⟨Y,hy,inv,same⟩
    exact ⟨Y ∘ R,to_scalar L hr sq hy inv same⟩
  · rintro ⟨I,hi,cent,root⟩
    exact ⟨I ∘ R,to_involution L hr sq hi cent root⟩

theorem axes_iff (L : Laws H J) {x z : X → X} (mx : H x) (mz : H z)
    (hx : Involution x) (hz : Involution z) (anti : Opposite J x z) :
    (∃ Y, H Y ∧ Involution Y ∧ SameProfile H Y (x ∘ z)) ↔
    (∃ I, H I ∧ Central H I ∧ Square I J) :=
  reversal_iff L (L.closed mx mz) (product_square hx hz anti)

end Frontier.Reversal
#print axioms Frontier.Reversal.product_square
#print axioms Frontier.Reversal.product_central
#print axioms Frontier.Reversal.to_scalar
#print axioms Frontier.Reversal.keep_profile
#print axioms Frontier.Reversal.to_involution
#print axioms Frontier.Reversal.reversal_iff
#print axioms Frontier.Reversal.axes_iff
