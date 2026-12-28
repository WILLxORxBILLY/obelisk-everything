import Std

/-!
The 30 minimum readings. Use the nonzero four-bit masks in order 1 through
15. The high two bits are X, the low two Z, as in the two-wire word checks.
A table c has one answer bit on each ordered pair of incident gaps.
-/
namespace Turns
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 50000

abbrev G := Fin 15
abbrev X := Bool × G
abbrev Table := G → G → Bool

local instance forallProd {α β : Type} {p : α × β → Prop}
    [Decidable (∀ a b, p (a,b))] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h x => by cases x; exact h _ _,fun h a b => h (a,b)⟩

def raw (g : G) := g.val + 1
def b (g : G) (j : Nat) := (raw g).testBit j
def phase (g h : G) := (b g 1 && b h 3) ^^ (b g 0 && b h 2)
def B (g h : G) := phase g h ^^ phase h g
-- Only used on distinct gaps. The equal-input value is immaterial.
def plus (g h : G) : G := ⟨(((raw g ^^^ raw h) - 1) % 15),Nat.mod_lt _ (by decide)⟩
def T (a g : G) : G := if B g a then plus g a else g

abbrev Active (x a : X) := B x.2 a.2 = true
def flip (x : X) : X := (!x.1,x.2)
def offset (c : Table) (a : X) (g : G) := if B g a.2 then a.1 ^^ c g a.2 else false
def R (c : Table) (a x : X) : X := (x.1 ^^ offset c a x.2, T a.2 x.2)
def Order (c : Table) := ∀ g h, B g h = true → (c g h ^^ c h g) = true

theorem b_sym (g h : G) : B g h = B h g := Bool.xor_comm _ _
theorem self : ∀ g, B g g = false := by decide +kernel
theorem invol : ∀ g a, T a (T a g) = g := by decide +kernel
theorem move : ∀ g a, T a g = g ↔ B g a = false := by decide +kernel
theorem peer : ∀ g a, B (T a g) a = B g a := by decide +kernel
theorem together : ∀ a g h, B (T a g) (T a h) = B g h := by decide +kernel
theorem join : ∀ g h, B g h = true → B g (plus g h) = true ∧ T (plus g h) g = h ∧
    T h g = T g h ∧ T (T h g) g = h := by decide +kernel
theorem common : ∀ g h, ∃ a, B g a = true ∧ B h a = true := by decide +kernel
theorem separate : ∀ g h, g ≠ h → ∃ a, B g a = true ∧ B h a = false := by decide +kernel

variable {c : Table}

theorem projection (c : Table) (x a : X) : (R c a x).2 = T a.2 x.2 := rfl

theorem fixed (c : Table) (a x : X) : R c a x = x ↔ ¬Active x a := by
  constructor
  · intro eq h
    have e : T a.2 x.2 = x.2 := congrArg Prod.snd eq
    exact Bool.noConfusion (h.symm.trans ((move _ _).mp e))
  · intro e
    simp [R,offset,T,Active] at e ⊢
    simp [e]

theorem four (c : Table) (a x : X) : R c a (R c a (R c a (R c a x))) = x := by
  simp only [R,invol]
  exact Prod.ext ((show ∀ z p q : Bool, (z ^^ p ^^ q ^^ p ^^ q) = z by decide) _ _ _) rfl

theorem inj (c : Table) (a : X) : Function.Injective (R c a) := by
  intro x y e
  rw [← four c a x,← four c a y,e]

theorem flipped (c : Table) (a x : X) : R c a (flip x) = flip (R c a x) := by
  exact Prod.ext ((show ∀ s t : Bool, ((!s) ^^ t) = !(s ^^ t) by decide) _ _) rfl

theorem actor_flip (c : Table) (a x : X) (h : Active x a) :
    R c (flip a) x = flip (R c a x) := by
  unfold Active at h
  simp only [R,offset,flip,h,↓reduceIte]
  exact Prod.ext ((show ∀ s t u : Bool, (s ^^ ((!t) ^^ u)) = !(s ^^ (t ^^ u))
    by decide) _ _ _) rfl

theorem order_flip (o : Order c) (x a : X) (h : Active x a) :
    R c x a = flip (R c a x) := by
  have e := o _ _ h
  have z := (join _ _ h).2.2.1
  have p : B a.2 x.2 = true := (b_sym _ _).trans h
  unfold Active at h
  simp only [R,offset,flip,h,p,↓reduceIte]
  exact Prod.ext ((show ∀ r s u v : Bool, (u ^^ v) = true →
    (s ^^ (r ^^ v)) = !(r ^^ (s ^^ u)) by decide) _ _ _ _ e) z.symm

theorem recover_actor (o : Order c) {x a y : X} (h : Active x a) (k : Active x y)
    (eq : R c a x = R c y x) : a = y := by
  apply inj c x
  rw [order_flip o x a h,order_flip o x y k,eq]

theorem onto_neighbor (c : Table) (x y : X) (a : Active x y) :
    ∃ z : X, R c z x = y := by
  obtain ⟨p,q,_⟩ := join _ _ a
  refine ⟨(x.1 ^^ y.1 ^^ c x.2 (plus x.2 y.2),plus x.2 y.2),?_⟩
  simp only [R,offset,p,↓reduceIte,q]
  exact Prod.ext ((show ∀ r s t : Bool, (r ^^ (r ^^ s ^^ t ^^ t)) = s by decide) _ _ _) rfl

theorem two_steps (c : Table) (x y : X) : ∃ a b, R c b (R c a x) = y := by
  obtain ⟨g,h,k⟩ := common x.2 y.2
  obtain ⟨a,e⟩ := onto_neighbor c x (false,g) h
  obtain ⟨b,f⟩ := onto_neighbor c (false,g) y ((b_sym g y.2).trans k)
  exact ⟨a,b,by rw [e,f]⟩

#print axioms self
#print axioms invol
#print axioms move
#print axioms peer
#print axioms together
#print axioms join
#print axioms common
#print axioms separate
#print axioms fixed
#print axioms four
#print axioms inj
#print axioms flipped
#print axioms actor_flip
#print axioms order_flip
#print axioms recover_actor
#print axioms onto_neighbor
#print axioms two_steps
end Turns
