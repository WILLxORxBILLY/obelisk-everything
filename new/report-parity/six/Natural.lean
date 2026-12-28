import Gauge

/-!
The sign-valued cocycle is given. No commutator is prescribed.
The symmetry test concerns its diagonal and permits rechoosing representatives.
-/
namespace SixLift.Natural
open Gauge
set_option maxHeartbeats 5000000
set_option maxRecDepth 20000
local instance forallProd {α β : Type} (p : α × β → Prop) [Decidable (∀ a b, p (a,b))] :
    Decidable (∀ t, p t) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h t => h t.1 t.2, fun h a b => h (a,b)⟩

structure Central (b : Coc) : Prop where
  left : ∀ x, b zero x = false
  right : ∀ x, b x zero = false
  coc : ∀ x y z, (b x y ^^ b (add x y) z) = (b y z ^^ b x (add y z))

def skew (b : Coc) (x y : V) := b x y ^^ b y x
def sq (b : Coc) (x : V) := b x x
def ringSix (x : V) := Q bothQ x
def Symmetry (L : V → V) : Prop :=
  Function.Injective L ∧ (∀ x y, L (add x y) = add (L x) (L y)) ∧
    ∀ x, ringSix (L x) = ringSix x
def Invariant (f : V → Bool) : Prop := ∀ L, Symmetry L → ∀ x, f (L x) = f x

variable {b : Coc}

theorem polar_any (h : Central b) (x y : V) :
    sq b (add x y) = (sq b x ^^ sq b y ^^ skew b x y) := by
  have e₁ := h.coc x y (add x y)
  have e₂ := h.coc y x y
  have e₃ := h.coc x y y
  rw [show add y (add x y) = x from (show ∀ u v, add v (add u v) = u by decide) x y] at e₁
  rw [show add y x = add x y from (show ∀ u v, add v u = add u v by decide) x y] at e₂
  rw [(show ∀ u, add u u = zero by decide) y, h.right, Bool.xor_false] at e₃
  exact (show ∀ a b c d e f g : Bool,
    (a ^^ g) = (c ^^ d) → (b ^^ e) = (a ^^ c) → (a ^^ e) = f →
    g = (d ^^ f ^^ (a ^^ b)) by decide) _ _ _ _ _ _ _ e₁ e₂ e₃

theorem right_add (h : Central b) (x y z : V) :
    skew b x (add y z) = (skew b x y ^^ skew b x z) := by
  have a := h.coc x y z
  have c := h.coc y x z
  have d := h.coc y z x
  have cm : ∀ u v, add v u = add u v := by decide
  rw [cm x y] at c
  rw [cm x z] at d
  exact (show ∀ a b c d e f g i j : Bool,
    (a ^^ b) = (c ^^ d) → (e ^^ b) = (f ^^ g) → (c ^^ i) = (j ^^ g) →
    (d ^^ i) = ((a ^^ e) ^^ (f ^^ j)) by decide) _ _ _ _ _ _ _ _ _ a c d

-- A transposition of rays in a binary plane.
def align (r u : P) : P :=
  if r = O then u else if u = Z then r else if u = r then Z else u

def normalize (v x : V) : V :=
  let p := (align v.1 x.1, align v.2 x.2)
  if v.1 = O then p.swap else p

theorem normal_sym (v : V) : Symmetry (normalize v) := by
  have twice : ∀ r a, align r (align r a) = a := by decide
  have ap : ∀ r a b, align r (plus a b) = plus (align r a) (align r b) := by decide
  constructor
  · intro x y eq
    have e : (align v.1 x.1,align v.2 x.2) = (align v.1 y.1,align v.2 y.2) := by
      unfold normalize at eq
      dsimp only at eq
      split at eq
      · exact congrArg Prod.swap eq
      · exact eq
    exact Prod.ext (by simpa only [twice] using congrArg (fun t => align v.1 t.1) e)
      (by simpa only [twice] using congrArg (fun t => align v.2 t.2) e)
  constructor
  · intro x y
    unfold normalize
    dsimp only
    split <;> simp [add,ap]
  · exact (show ∀ r x, ringSix (normalize r x) = ringSix x by decide) v

theorem orbits {f : V → Bool} (inv : Invariant f) (x : V) (nx : x ≠ zero) :
    f x = if ringSix x then f (Z,O) else f (Z,Z) := by
  have key : ∀ v, v ≠ zero → normalize v v = if ringSix v then (Z,O) else (Z,Z) := by decide
  calc
    f x = f (normalize x x) := (inv _ (normal_sym x) x).symm
    _ = _ := by rw [key x nx]; split <;> rfl

theorem mixed_zero (h : Central b) (inv : Invariant (sq b)) : sq b (Z,Z) = false := by
  have val (y : P) (hy : y ≠ O) : skew b (Z,O) (O,y) = sq b (Z,Z) := by
    have e := polar_any h (Z,O) (O,y)
    rw [orbits inv _ ((show ∀ r, add (Z,O) (O,r) ≠ zero by decide) y),
        orbits inv (O,y) (by intro ew; exact hy (congrArg Prod.snd ew)),
        show ringSix (add (Z,O) (O,y)) = false from
          (show ∀ r, r ≠ O → ringSix (add (Z,O) (O,r)) = false by decide) _ hy,
        show ringSix (O,y) = true from
          (show ∀ r, r ≠ O → ringSix (O,r) = true by decide) _ hy] at e
    simpa using e.symm
  have e := right_add h (Z,O) (O,Z) (O,X)
  rw [show add (O,Z) (O,X) = (O,Y) by decide,val Y (by decide),val Z (by decide),
      val X (by decide), Bool.xor_self] at e
  exact e

theorem alternatives (h : Central b) :
    Invariant (sq b) ↔ (sq b = fun _ => false) ∨ sq b = ringSix := by
  constructor
  · intro inv
    have eq (x : V) : sq b x = (ringSix x && sq b (Z,O)) := by
      by_cases hx : x = zero
      · rw [hx]; exact h.left zero
      rw [orbits inv x hx,mixed_zero h inv]
      cases ringSix x <;> rfl
    cases e : sq b (Z,O)
    · exact .inl (funext fun x => by simp [eq x,e])
    · exact .inr (funext fun x => by simp [eq x,e])
  · rintro (e|e) L hl x
    · rw [e]
    · rw [e]; exact hl.2.2 x

theorem forced (h : Central b) (inv : Invariant (sq b))
    (nc : ∃ x y, b x y ≠ b y x) : sq b = ringSix ∧ SignLaw b := by
  have eq : sq b = ringSix := by
    rcases (alternatives h).mp inv with flat|sel
    · obtain ⟨x,y,ne⟩ := nc
      have e := polar_any h x y
      rw [flat] at e
      exact False.elim (ne ((show ∀ a b : Bool, false = (false ^^ false ^^ (a ^^ b)) →
        a = b by decide) _ _ e))
    · exact sel
  refine ⟨eq,h.left,h.right,h.coc,?_⟩
  intro x y
  have e := polar_any h x y
  rw [eq] at e
  unfold ringSix at e
  rw [polar] at e
  exact ((show ∀ a b c : Bool, (a ^^ b) = (a ^^ c) → c = b by decide) _ _ _ e)

theorem forced_class (h : Central b) (inv : Invariant (sq b))
    (nc : ∃ x y, b x y ≠ b y x) : ∃ t, gauge b (C bothQ) t := by
  obtain ⟨sqEq,law⟩ := forced h inv nc
  exact (canonical_iff law bothQ).mp (fun x => congrFun sqEq x)

-- An invariant class does not imply a symmetric choice of section.
def swapXZ (v : V) : V := (v.1.swap, v.2)
theorem no_fixed_table (h : Central b) (nc : ∃ x y, b x y ≠ b y x) :
    ¬ ∀ L, Symmetry L → ∀ x y, b (L x) (L y) = b x y := by
  intro table
  have inv : Invariant (sq b) := fun L hl x => table L hl x x
  have law := (forced h inv nc).2
  have hs : Symmetry swapXZ :=
    ⟨fun {x y} e => congrArg swapXZ e, by intro x y; rfl, by decide⟩
  have e : b (X,O) (Z,O) = b (Z,O) (X,O) := table _ hs (Z,O) (X,O)
  have bad := law.comm (X,O) (Z,O)
  rw [e,Bool.xor_self] at bad
  contradiction

#print axioms polar_any
#print axioms right_add
#print axioms normal_sym
#print axioms orbits
#print axioms mixed_zero
#print axioms alternatives
#print axioms forced
#print axioms forced_class
#print axioms no_fixed_table
end SixLift.Natural
