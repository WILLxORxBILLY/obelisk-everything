import SeparableBlocks
import InternalFold

/-! A matrix unit from sheet i to sheet j has transport qᵢ − qⱼ.
Only sheets over a common point may be joined. We give equations
on every basis path, including the phase of the inserted index.
No lifting of a fixed site is presumed. -/
namespace Resolve
open Cross Junction Med Lean.Grind
variable {X : Type} (T : X → X) (x : X)

theorem turnEquiv (a : Fourth T) (i j : K4) :
    act T x (turn i) = act T x (turn j) ↔ act T x i = act T x j := by
  rw [next T a,next T a]
  refine ⟨fun h => ?_,congrArg T⟩
  have e := congrArg (fun y => T (T (T y))) h
  simpa only [a _] using e

def wire (p : K4 → Arrow) (i j : K4) : Arrow :=
  fun a b => p i a b - p j a b

structure Algebra (R : Obj) (f : K4 → X) (d : K4 → K4 → Arrow) : Prop where
  entry : ∀ i j, f i = f j → ArrowLaw (row R i) (row R j) (d i j)
  move : ∀ i j, d (turn i) (turn j) = rotL (d i j)
  unit : ∀ i, d i i = nil
  add : ∀ i j l, f i = f j → f j = f l → plus (d i j) (d j l) = d i l
  support : ∀ i j, f (turn i) = f (turn j) ↔ f i = f j
  colour : ∀ i, bit (turn i) = !bit i

theorem wires (four : Fourth T) {R : Obj} {F : X → Obj} {p : K4 → Arrow}
    (h : Transport T R x F p) : Algebra R (act T x) (wire p) := by
  refine ⟨?_,?_,?_,?_,turnEquiv T x four,bitNext⟩
  · intro i j eq a b c
    have l := h.line i a b c
    have k := h.line j a b c
    rw [eq] at l
    unfold wire
    omega
  · intro i j
    funext a b
    simp only [wire,h.equiv,rotL,restrictLine]
  · intro i
    funext a b
    unfold wire nil
    omega
  · intro i j l _ _
    funext a b
    unfold plus wire
    omega

structure Separable (f : K4 → X) : Prop where
  closed : ∀ A B, Block f A → Block f B → Block f (mul A B) ∧ Block f ident
  assoc : ∀ A B C, mul (mul A B) C = mul A (mul B C)
  unital : ∀ A, mul ident A = A ∧ mul A ident = A
  supported : ∀ A, Block f A → ∀ i j k l, split f A i j k l ≠ 0 →
    j = k ∧ f i = f j ∧ f k = f l
  sectionLaw : ∀ A, product (split f A) = A
  bimoduleLaw : ∀ A B, Block f A → Block f B →
    left A (split f B) = split f (mul A B) ∧ right (split f A) B = split f (mul A B)
  invariant : ∀ i j, weight f (turn i) (turn j) = weight f i j
  average : ∀ i, sum (weight f i) = 1

theorem separable (four : Fourth T) : Separable (act T x) :=
  ⟨fun _ _ => closed _,associative,units,fun _ => internal _,retract _,
    fun _ B a _ => bimodule _ a B,invariantWeight _ (turnEquiv T x four),normalized _⟩

/-- A splitting through the output object. Entries of the two
rectangular maps are supported over f and carry opposite phases.
The other composite contracts to the identity at the output by
summing its diagonal with the displayed weights. -/
structure Splits (R : Obj) (F : X → Obj) (p : K4 → Arrow) : Prop where
  forward : Transport T R x F p
  backward : ∀ i, ArrowLaw (F (act T x i)) (row R i) (neg (p i))
  backMove : ∀ i, neg (p (turn i)) = rotL (neg (p i))
  units : Algebra R (act T x) (wire p)
  separable : Separable (act T x)
  around : ∀ i, plus (neg (p i)) (p i) = nil
  leg : ∀ i j, plus (wire p i j) (p j) = p i
  reverseLeg : ∀ i j, plus (neg (p i)) (wire p i j) = neg (p j)

theorem splitLaw (four : Fourth T) {R : Obj} {F : X → Obj} {p : K4 → Arrow}
    (h : Transport T R x F p) : Splits T x R F p := by
  refine ⟨h,?_,?_,wires T x four h,separable T x four,?_,?_,?_⟩
  · intro i a b c
    have k := h.line i a b c
    unfold neg
    omega
  · intro i
    rw [h.equiv]
    rfl
  · intro i
    funext a b
    unfold plus neg nil
    omega
  · intro i j
    funext a b
    unfold plus wire
    omega
  · intro i j
    funext a b
    unfold plus wire neg
    omega

variable {t : Fin 2} (B : Box t) (s r : Bool)

theorem allOrbits (four : Fourth T) (F : X → Obj) (h : Realized B s T F) :
    Splits T x (route B s r) F (frame B s r x F) :=
  splitLaw T x four (transport T B s r x F h four)

theorem both (w : Contact.Window) :
    ∀ b : Fin 2, Coherent (exampleBox b) w ∧
      ∀ (Y : Type) (U : Y → Y) (D : Y → Obj), Fourth U → Realized (exampleBox b) s U D →
      ∀ y, ∃ p, Splits U y (route (exampleBox b) s r) D p := by
  intro b
  refine ⟨Cross.all _ w,?_⟩
  intro Y U D h a y
  exact ⟨_,allOrbits U y _ s r h D a⟩

end Resolve
#print axioms Resolve.turnEquiv
#print axioms Resolve.wires
#print axioms Resolve.separable
#print axioms Resolve.splitLaw
#print axioms Resolve.allOrbits
#print axioms Resolve.both
