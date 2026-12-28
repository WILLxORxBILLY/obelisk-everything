import Std
/-!
A finite model over two specified orthogonal binary planes, using one shared sign.
A bit true in the centre means minus. Plane coordinates are (Z exponent, X exponent)
as in ObeliskV6.Bridges.RefinementTable. Every theorem here uses only Lean and Std.
-/
namespace SixLift

set_option maxHeartbeats 4000000
set_option maxRecDepth 10000

-- Finite universal tests reduce to Bool decisions in the kernel.
local instance pairForall {α β : Type} (p : α × β → Prop) [Decidable (∀ a b, p (a,b))] :
    Decidable (∀ t, p t) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h t => h t.1 t.2, fun h a b => h (a,b)⟩

abbrev P := Bool × Bool
abbrev V := P × P
abbrev SignedPlane := Bool × P
abbrev E := Bool × V

def O : P := (false,false)
def X : P := (false,true)
def Z : P := (true,false)
def Y : P := (true,true)
def zero : V := (O,O)
def plus (u v : P) : P := (u.1 ^^ v.1, u.2 ^^ v.2)
def add (x y : V) : V := (plus x.1 y.1, plus x.2 y.2)
def omega (u v : P) : Bool := (u.1 && v.2) ^^ (u.2 && v.1)
def B (x y : V) : Bool := omega x.1 y.1 ^^ omega x.2 y.2

-- The parameters are the freely specified square bits of X and Z, in that order.
def q (r u : P) : Bool := (r.1 && u.2) ^^ (r.2 && u.1) ^^ (u.1 && u.2)
def c (r u v : P) : Bool :=
  (u.1 && v.2) ^^ (r.1 && u.2 && v.2) ^^ (r.2 && u.1 && v.1)
def Q (r x : V) : Bool := q r.1 x.1 ^^ q r.2 x.2
def C (r x y : V) : Bool := c r.1 x.1 y.1 ^^ c r.2 x.2 y.2
def bothQ : V := (Y,Y)
def bothD : V := (O,O)

theorem cone_formula : ∀ a b : Bool, q Y (a,b) = (a ^^ b ^^ (a && b)) := by decide
theorem words_formula : ∀ a b : Bool, q O (a,b) = (a && b) := by decide
theorem cone_support : ∀ u : P, q Y u = true ↔ u ≠ O := by decide
theorem six_labels : ∀ x : V, Q bothQ x = true ↔
    (x.1 ≠ O ∧ x.2 = O) ∨ (x.1 = O ∧ x.2 ≠ O) := by decide
theorem mixed_square_positive : ∀ u v : P, u ≠ O → v ≠ O → Q bothQ (u,v) = false := by
  decide

private theorem xswap : ∀ a b c d : Bool, ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  decide
private theorem norm : ∀ r x : P, c r O x = false ∧ c r x O = false := by decide
private theorem diag : ∀ r x : P, c r x x = q r x := by decide
private theorem skew : ∀ r x y : P, (c r x y ^^ c r y x) = omega x y := by decide
private theorem cocycle : ∀ r x y z : P,
    (c r x y ^^ c r (plus x y) z) = (c r y z ^^ c r x (plus y z)) := by decide
theorem polarPlane : ∀ r u v : P, q r (plus u v) = (q r u ^^ q r v ^^ omega u v) := by decide

theorem polar (r x y : V) : Q r (add x y) = (Q r x ^^ Q r y ^^ B x y) := by
  simp only [Q, add, B, polarPlane]
  rw [xswap (_ ^^ _) _ (_ ^^ _) _, xswap (q _ x.1) (q _ y.1)]

theorem cocycleV (r x y z : V) :
    (C r x y ^^ C r (add x y) z) = (C r y z ^^ C r x (add y z)) := by
  simp only [C, add]
  rw [xswap, cocycle, cocycle, xswap]

theorem diagonal (r x : V) : C r x x = Q r x := by simp only [C, Q, diag]
theorem antisym (r x y : V) : (C r x y ^^ C r y x) = B x y := by
  unfold C B
  rw [xswap, skew, skew]

-- Concrete group laws. A single sign is retained when labels add.
def one : E := (false,zero)
def central (s : Bool) : E := (s,zero)
def minus : E := central true
def mul (r : V) (g h : E) : E := (g.1 ^^ h.1 ^^ C r g.2 h.2, add g.2 h.2)
def inv (r : V) (g : E) : E := (g.1 ^^ Q r g.2, g.2)
def actSign (s : Bool) (g : E) : E := (s ^^ g.1, g.2)

private theorem plusAssoc : ∀ x y z : P, plus (plus x y) z = plus x (plus y z) := by decide
private theorem addAssoc (x y z : V) : add (add x y) z = add x (add y z) := by
  simp only [add, plusAssoc]
private theorem addComm : ∀ x y : V, add x y = add y x := by decide
private theorem addSelf : ∀ x : V, add x x = zero := by decide
private theorem addZero : ∀ x : V, add zero x = x ∧ add x zero = x := by decide
private theorem regroup : ∀ a b c d e f g : Bool,
    (d ^^ e) = (f ^^ g) → (a ^^ b ^^ d ^^ c ^^ e) = (a ^^ (b ^^ c ^^ f) ^^ g) := by decide

theorem mul_assoc (r : V) (g h k : E) :
    mul r (mul r g h) k = mul r g (mul r h k) :=
  Prod.ext (regroup _ _ _ _ _ _ _ (cocycleV r g.2 h.2 k.2)) (addAssoc _ _ _)

theorem sign_action (r : V) (g : E) (s : Bool) :
    mul r (central s) g = actSign s g ∧ mul r g (central s) = actSign s g := by
  simp only [mul, central, actSign, (addZero _).1, (addZero _).2]
  simp only [C, zero, (norm _ _).1, (norm _ _).2, Bool.xor_false, Bool.xor_comm g.1 s]
  exact ⟨trivial, trivial⟩

theorem identity (r : V) (g : E) : mul r one g = g ∧ mul r g one = g := by
  simpa [central, actSign, one] using sign_action r g false

theorem inverse (r : V) (g : E) : mul r (inv r g) g = one ∧ mul r g (inv r g) = one := by
  simp only [mul, inv, diagonal, addSelf, one]
  generalize Q r g.2 = b
  cases g.1 <;> cases b <;> decide

theorem square (r : V) (g : E) : mul r g g = central (Q r g.2) := by
  simp [mul, central, diagonal, addSelf]

theorem projection (r : V) (g h : E) : (mul r g h).2 = add g.2 h.2 := rfl
theorem onto (x : V) : ∃ g : E, g.2 = x := ⟨(false,x),rfl⟩
theorem kernel (g : E) : g.2 = zero ↔ g = one ∨ g = minus := by
  obtain ⟨s,x⟩ := g
  cases s <;> simp [one, minus, central]
theorem nontrivial : minus ≠ one := by decide

private theorem swap_bits : ∀ a b c d : Bool,
    (a ^^ b ^^ c) = ((c ^^ d) ^^ (b ^^ a ^^ d)) := by decide

theorem swap (r : V) (g h : E) :
    mul r g h = mul r (central (B g.2 h.2)) (mul r h g) := by
  rw [(sign_action _ _ _).1, ← antisym r]
  exact Prod.ext (swap_bits _ _ _ _) (addComm _ _)

theorem commutator (r : V) (g h : E) :
    mul r (mul r (mul r g h) (inv r g)) (inv r h) = central (B g.2 h.2) := by
  rw [swap r g h, mul_assoc r (central _) (mul r h g) (inv r g), mul_assoc r h g, (inverse r g).2, (identity r h).2,
      mul_assoc, (inverse r h).2, (identity _ _).2]

theorem commute_iff (r : V) (g h : E) : mul r g h = mul r h g ↔ B g.2 h.2 = false := by
  rw [swap r g h, (sign_action _ _ _).1]
  generalize B g.2 h.2 = b
  generalize mul r h g = t
  obtain ⟨s,x⟩ := t
  cases b <;> cases s <;> simp [actSign]

theorem center_exact (r : V) (g : E) :
    (∀ h, mul r g h = mul r h g) ↔ g = one ∨ g = minus := by
  rw [← kernel]
  constructor
  · intro h
    have nd : ∀ x : V, (∀ y : V, B x y = false) → x = zero := by decide
    exact nd g.2 fun y => (commute_iff r g (false,y)).mp (h _)
  · intro h k
    rw [commute_iff, h]
    exact (show ∀ x : V, B zero x = false by decide) k.2

-- Two eight-element subgroups, with a common sign and no other overlap.
def pOne : SignedPlane := (false,O)
def pMinus : SignedPlane := (true,O)
def pmul (r : P) (g h : SignedPlane) : SignedPlane :=
  (g.1 ^^ h.1 ^^ c r g.2 h.2, plus g.2 h.2)
def pinv (r : P) (g : SignedPlane) : SignedPlane := (g.1 ^^ q r g.2,g.2)
def left (u : SignedPlane) : E := (u.1,(u.2,O))
def right (u : SignedPlane) : E := (u.1,(O,u.2))
theorem left_injective : Function.Injective left := fun _ _ h =>
  congrArg (fun g : E => (g.1,g.2.1)) h
theorem right_injective : Function.Injective right := fun _ _ h =>
  congrArg (fun g : E => (g.1,g.2.2)) h

theorem embeds (r : V) (u v : SignedPlane) :
    mul r (left u) (left v) = left (pmul r.1 u v) ∧
    mul r (right u) (right v) = right (pmul r.2 u v) := by
  have z : plus O O = O := rfl
  simp [mul, left, right, pmul, C, add, z, (norm _ _).1]

theorem plane_group (r : P) (u v w : SignedPlane) :
    pmul r (pmul r u v) w = pmul r u (pmul r v w) ∧
    pmul r pOne u = u ∧ pmul r u pOne = u ∧
    pmul r (pinv r u) u = pOne ∧ pmul r u (pinv r u) = pOne := by
  refine ⟨left_injective ?_, ?_⟩
  · have h := mul_assoc (r,O) (left u) (left v) (left w)
    simp only [(embeds _ _ _).1] at h
    exact h
  · revert r u
    decide

theorem plane_square : ∀ r : P, ∀ u : SignedPlane, pmul r u u = (q r u.2,O) := by decide
theorem plane_compare : ∀ r : P, ∀ u v : SignedPlane,
    pmul r u v = pmul r v u ↔ omega u.2 v.2 = false := by decide

theorem intersection : ∀ u v : SignedPlane, left u = right v ↔
    (u = pOne ∧ v = pOne) ∨ (u = pMinus ∧ v = pMinus) := by decide
theorem shared_sign : left pMinus = minus ∧ right pMinus = minus := by decide

theorem cross_product (r : V) (u v : SignedPlane) :
    mul r (left u) (right v) = (u.1 ^^ v.1,(u.2,v.2)) ∧
    mul r (right v) (left u) = (u.1 ^^ v.1,(u.2,v.2)) := by
  have e : ∀ a : P, plus O a = a ∧ plus a O = a := by decide
  simp [mul, left, right, C, add, (norm _ _).1, (norm _ _).2, (e _).1, (e _).2,
        Bool.xor_comm v.1 u.1]

theorem cross_commute (r : V) (u v : SignedPlane) :
    mul r (left u) (right v) = mul r (right v) (left u) :=
  (cross_product _ _ _).1.trans (cross_product _ _ _).2.symm

theorem generated (r : V) (g : E) :
    mul r (left (g.1,g.2.1)) (right (false,g.2.2)) = g := by
  rw [(cross_product _ _ _).1, Bool.xor_false]

-- Kernel of (u,v) ↦ left(u)right(v) is precisely the diagonal copy of ±1.
theorem diagonal_kernel (r : V) (u v : SignedPlane) :
    mul r (left u) (right v) = one ↔
    (u = pOne ∧ v = pOne) ∨ (u = pMinus ∧ v = pMinus) := by
  rw [(cross_product _ _ _).1]
  revert u v
  decide

theorem product_hom (r : V) (u v w z : SignedPlane) :
    mul r (mul r (left u) (right v)) (mul r (left w) (right z)) =
      mul r (left (pmul r.1 u w)) (right (pmul r.2 v z)) := by
  rw [mul_assoc, ← mul_assoc r (right v), ← cross_commute, mul_assoc r (left w),
      ← mul_assoc r (left u), (embeds _ _ _).1, (embeds _ _ _).2]

def i : SignedPlane := (false,X)
def j : SignedPlane := (false,Z)
def k : SignedPlane := (false,Y)
def neg (u : SignedPlane) : SignedPlane := (!u.1,u.2)
def eight : List SignedPlane := [pOne,pMinus,i,neg i,j,neg j,k,neg k]

theorem eight_exact : eight.length = 8 ∧ eight.Nodup ∧ ∀ u : SignedPlane, u ∈ eight := by decide

-- Q8 multiplication on {±1, ±i, ±j, ±k}.
theorem quaternion :
    pmul Y i i = pMinus ∧ pmul Y j j = pMinus ∧ pmul Y k k = pMinus ∧
    pmul Y i j = k ∧ pmul Y j k = i ∧ pmul Y k i = j ∧
    pmul Y j i = neg k ∧ pmul Y k j = neg i ∧ pmul Y i k = neg j ∧
    ∀ u v, pmul Y (neg u) v = neg (pmul Y u v) ∧ pmul Y u (neg v) = neg (pmul Y u v) := by
  decide

-- D8 (order eight, also written D4). Rotation k, reflection i.
theorem dihedral :
    pmul O i i = pOne ∧ pmul O j j = pOne ∧ pmul O i j = k ∧
    pmul O k k = pMinus ∧ pmul O pMinus pMinus = pOne ∧ pMinus ≠ pOne ∧
    pmul O (pmul O i k) i = pinv O k ∧
    [pOne,k,pmul O k k,pmul O (pmul O k k) k] = [pOne,k,pMinus,neg k] ∧
    [pOne,k,pMinus,neg k].map (pmul O i) = [i,j,neg i,neg j] := by decide

-- The alternating comparison alone fixes neither squares nor the named factors.
theorem same_comparison_different_square :
    (∀ u v : SignedPlane, pmul O u v = pmul O v u ↔ pmul Y u v = pmul Y v u) ∧
    pmul O i i ≠ pmul Y i i := by decide

-- Exhaustion of the square functions for this B. No choice of a group section
-- is singled out by this calculation.
def Refines (f : V → Bool) : Prop :=
  ∀ x y, f (add x y) = (f x ^^ f y ^^ B x y)
def onLeft (f : V → Bool) (a : P) : Bool := f (a,O)
def onRight (f : V → Bool) (b : P) : Bool := f (O,b)
def readSquares (f : V → Bool) : V :=
  ((onLeft f X,onLeft f Z),(onRight f X,onRight f Z))

private theorem plane_classify (f : P → Bool)
    (h : ∀ x y, f (plus x y) = (f x ^^ f y ^^ omega x y)) :
    ∀ u, f u = q (f X,f Z) u := by
  have h0 : f O = false := by
    have e : f O = (f O ^^ f O ^^ false) := h O O
    simpa using e
  have hy : f Y = (f X ^^ f Z ^^ true) := h X Z
  have hq : ∀ a b : Bool, q (a,b) O = false ∧ q (a,b) X = a ∧ q (a,b) Z = b ∧
      q (a,b) Y = (a ^^ b ^^ true) := by decide
  obtain ⟨eo,ex,ez,ey⟩ := hq (f X) (f Z)
  rintro ⟨(_|_),(_|_)⟩
  · exact h0.trans eo.symm
  · exact ex.symm
  · exact ez.symm
  · exact hy.trans ey.symm

theorem classify (f : V → Bool) (h : Refines f) (x : V) : f x = Q (readSquares f) x := by
  have hl : ∀ u, onLeft f u = q (onLeft f X,onLeft f Z) u := by
    apply plane_classify
    intro u v
    simpa [onLeft, add, B, show omega O O = false by decide, show plus O O = O by decide]
      using h (u,O) (v,O)
  have hr : ∀ u, onRight f u = q (onRight f X,onRight f Z) u := by
    apply plane_classify
    intro u v
    simpa [onRight, add, B, show omega O O = false by decide, show plus O O = O by decide]
      using h (O,u) (O,v)
  have e : ∀ a b : P, add (a,O) (O,b) = (a,b) ∧ B (a,O) (O,b) = false := by decide
  have t := h (x.1,O) (O,x.2)
  rw [(e _ _).1, (e _ _).2, Bool.xor_false] at t
  change f x = (onLeft f x.1 ^^ onRight f x.2) at t
  rw [hl, hr] at t
  exact t

theorem all_parameters_distinct : ∀ r, readSquares (Q r) = r := by decide

-- With a specified splitting, no preferred nonzero direction in *each*
-- plane can be stated by asking its square function to respect the 3-cycle.
def cycle (u : P) : P := (u.2, u.1 ^^ u.2)
def cycleSym (f : V → Bool) : Prop :=
  (∀ u, onLeft f (cycle u) = onLeft f u) ∧ (∀ v, onRight f (cycle v) = onRight f v)

theorem cycle_action : cycle X = Y ∧ cycle Y = Z ∧ cycle Z = X ∧
    (∀ u v : P, cycle (plus u v) = plus (cycle u) (cycle v) ∧
      omega (cycle u) (cycle v) = omega u v) := by decide

theorem local_symmetry_iff (f : V → Bool) :
    (Refines f ∧ cycleSym f) ↔ f = Q bothQ := by
  constructor
  · rintro ⟨h,hc⟩
    have eq : f = Q (readSquares f) := funext (classify f h)
    rw [eq] at hc
    have only : ∀ r, cycleSym (Q r) → r = bothQ := by unfold cycleSym; decide
    exact eq.trans (congrArg Q (only _ hc))
  · rintro rfl
    exact ⟨polar _, by unfold cycleSym; decide⟩

-- In dimension four, no refinement can assign -1 to every nonzero label.
theorem not_all_negative (f : V → Bool) (h : Refines f) :
    ¬ ∀ x, x ≠ zero → f x = true := by
  intro all
  have e := h (X,O) (O,X)
  rw [all _ (by decide), all (X,O) (by decide), all (O,X) (by decide)] at e
  contradiction

-- Isometry from the two quaternionic planes to two hyperbolic planes.
-- T adds (1,1,1,1) when the four input bits have odd parity.
def T (x : V) : V :=
  let p := x.1.1 ^^ x.1.2 ^^ x.2.1 ^^ x.2.2
  ((x.1.1 ^^ p, x.1.2 ^^ p),(x.2.1 ^^ p, x.2.2 ^^ p))
theorem involutive : ∀ x, T (T x) = x := by decide
theorem linear : ∀ x y, T (add x y) = add (T x) (T y) := by decide
theorem symplectic : ∀ x y, B (T x) (T y) = B x y := by decide
theorem isometry : ∀ x, Q bothD (T x) = Q bothQ x := by decide
theorem changes_planes : T (X,O) = (Z,Y) ∧ T (O,X) = (Y,Z) ∧
    Q bothD (X,O) ≠ Q bothQ (X,O) := by decide

-- At the group level the section needs a sign correction h(a,b,c,d)=ac+bd.
def shift (x : V) : Bool := (x.1.1 && x.2.1) ^^ (x.1.2 && x.2.2)
theorem section_correction : ∀ x y,
    (C bothQ x y ^^ shift (add x y)) =
      (shift x ^^ shift y ^^ C bothD (T x) (T y)) := by decide

def toWords (g : E) : E := (g.1 ^^ shift g.2,T g.2)
def toCone (g : E) : E := (g.1 ^^ shift (T g.2),T g.2)
theorem inverse_maps : ∀ g, toCone (toWords g) = g ∧ toWords (toCone g) = g := by decide
theorem fixes_center : ∀ s, toWords (central s) = central s := by decide

private theorem signCorrection : ∀ s t a b c d e : Bool,
    (a ^^ b) = (c ^^ d ^^ e) → (s ^^ t ^^ a ^^ b) = (s ^^ c ^^ (t ^^ d) ^^ e) := by decide

theorem toWords_mul (g h : E) :
    toWords (mul bothQ g h) = mul bothD (toWords g) (toWords h) :=
  Prod.ext (signCorrection _ _ _ _ _ _ _ (section_correction g.2 h.2)) (linear _ _)

-- "Split" for the global quadratic form does not split the central extension.
theorem no_homomorphic_section (r : V) :
    ¬ ∃ s : V → E, (∀ x, (s x).2 = x) ∧ ∀ x y, s (add x y) = mul r (s x) (s y) := by
  rintro ⟨s,p,h⟩
  have c0 : mul r (s (X,O)) (s (Z,O)) = mul r (s (Z,O)) (s (X,O)) := by
    rw [← h, addComm, h]
  rw [commute_iff, p, p] at c0
  contradiction


-- A global condition that no nonzero vector is universally fixed is weaker
-- than preserving the chosen two planes separately.
def simultaneous (x : V) : V := (cycle x.1,cycle x.2)
def transported (x : V) : V := T (simultaneous (T x))
def freeTurn (f : V → Bool) (A : V → V) : Prop :=
  (∀ x y, A (add x y) = add (A x) (A y)) ∧
  ∀ x, A (A (A x)) = x ∧ f (A x) = f x ∧ (A x = x ↔ x = zero)

theorem free_cone : freeTurn (Q bothQ) simultaneous := by unfold freeTurn; decide
theorem free_words : freeTurn (Q bothD) transported := by
  constructor
  · intro x y
    simp only [transported, linear, free_cone.1]
  · intro x
    obtain ⟨order3,keep,move⟩ := free_cone.2 (T x)
    have inject : Function.Injective T := by
      intro a b h
      rw [← involutive a, h, involutive]
    refine ⟨?_,?_,?_⟩
    · simp only [transported, involutive, order3]
    · unfold transported
      rw [isometry, keep, ← isometry, involutive]
    · rw [show transported x = x ↔ T (transported x) = T x from ⟨congrArg T, @inject _ _⟩]
      unfold transported
      rw [involutive, move]
      exact (show ∀ u, T u = zero ↔ u = zero by decide) x

theorem global_symmetry_insufficient :
    freeTurn (Q bothD) transported ∧ ¬ cycleSym (Q bothD) ∧ Q bothD ≠ Q bothQ := by
  refine ⟨free_words, by unfold cycleSym; decide, ?_⟩
  exact fun h => changes_planes.2.2 (congrFun h _)

-- The prescribed square bits on the two pairs of generators already suffice.
theorem selected_squares_iff (f : V → Bool) (h : Refines f) :
    (f (X,O) = true ∧ f (Z,O) = true ∧ f (O,X) = true ∧ f (O,Z) = true) ↔ f = Q bothQ := by
  constructor
  · rintro ⟨a,b,c,d⟩
    have e : readSquares f = bothQ := by
      simp [readSquares,onLeft,onRight,a,b,c,d,bothQ,Y]
    exact (funext (classify f h)).trans (congrArg Q e)
  · rintro rfl
    decide


-- The preceding classification also applies to an arbitrary normalized sign
-- cocycle (no bilinearity hypothesis) with the specified commutator.
structure SignLaw (b : V → V → Bool) : Prop where
  normL : ∀ x, b zero x = false
  normR : ∀ x, b x zero = false
  coc : ∀ x y z, (b x y ^^ b (add x y) z) = (b y z ^^ b x (add y z))
  comm : ∀ x y, (b x y ^^ b y x) = B x y

theorem models (r : V) : SignLaw (C r) where
  normL x := by simp [C,zero,(norm _ _).1]
  normR x := by simp [C,zero,(norm _ _).2]
  coc := cocycleV r
  comm := antisym r

private theorem solveBits : ∀ a b c d e f g : Bool,
    (a ^^ g) = (c ^^ d) → (b ^^ e) = (a ^^ c) → (a ^^ e) = f →
    g = (d ^^ f ^^ (a ^^ b)) := by decide

theorem forced_polar {b : V → V → Bool} (h : SignLaw b) :
    Refines (fun x => b x x) := by
  intro x y
  have e₁ := h.coc x y (add x y)
  have e₂ := h.coc y x y
  have e₃ := h.coc x y y
  rw [show add y (add x y) = x from (show ∀ u v, add v (add u v) = u by decide) x y] at e₁
  rw [addComm y x] at e₂
  rw [addSelf, h.normR, Bool.xor_false] at e₃
  rw [← h.comm]
  exact solveBits _ _ _ _ _ _ _ e₁ e₂ e₃

-- Plane-level condition of ConstitutiveDistinctions.noPreferred_forces_q8:
-- every nonzero label can be moved by some square-preserving automorphism.
def movable (f : P → Bool) : Prop :=
  ∀ a, a ≠ O → ∃ A : P → P, Function.Injective A ∧
    (∀ u v, A (plus u v) = plus (A u) (A v)) ∧
    (∀ u, f (A u) = f u) ∧ A a ≠ a

theorem movable_iff : ∀ r : P, movable (q r) ↔ r = Y := by
  intro r
  constructor
  · intro move
    have alt : ∀ s : P, s = Y ∨
        (∀ u, q s u = true ↔ u = X) ∨
        (∀ u, q s u = true ↔ u = Z) ∨
        (∀ u, q s u = true ↔ u = Y) := by decide
    have fixed (a : P) (hn : a ≠ O) (uniq : ∀ u, q r u = true ↔ u = a) : False := by
      obtain ⟨A,_,_,keep,changed⟩ := move a hn
      exact changed ((uniq _).mp ((keep a).trans ((uniq a).mpr rfl)))
    rcases alt r with e | ex | ez | ey
    · exact e
    · exact (fixed X (by decide) ex).elim
    · exact (fixed Z (by decide) ez).elim
    · exact (fixed Y (by decide) ey).elim
  · rintro rfl a ha
    exact ⟨cycle, by unfold Function.Injective; decide,
      fun u v => (cycle_action.2.2.2 u v).1,
      by decide, (show ∀ x, x ≠ O → cycle x ≠ x by decide) a ha⟩

theorem local_no_preferred (f : V → Bool) (h : Refines f) :
    (movable (onLeft f) ∧ movable (onRight f)) ↔ f = Q bothQ := by
  have restrict : ∀ r, onLeft (Q r) = q r.1 ∧ onRight (Q r) = q r.2 := by
    intro r
    constructor <;> funext x <;> simp [onLeft,onRight,Q,show ∀ t, q t O = false by decide]
  constructor
  · intro m
    have e := funext (classify f h)
    rw [e,(restrict _).1,(restrict _).2,movable_iff,movable_iff] at m
    exact e.trans (congrArg Q (Prod.ext m.1 m.2))
  · rintro rfl
    rw [(restrict _).1,(restrict _).2,movable_iff,movable_iff]
    exact ⟨rfl,rfl⟩

theorem square_selection {b : V → V → Bool} (h : SignLaw b) :
    (movable (fun u => b (u,O) (u,O)) ∧ movable (fun v => b (O,v) (O,v))) ↔
       (fun x => b x x) = Q bothQ :=
  local_no_preferred _ (forced_polar h)


def labels : List V :=
  [O,X,Z,Y].flatMap fun u => [O,X,Z,Y].map fun v => (u,v)
def elements : List E := [false,true].flatMap fun s => labels.map fun x => (s,x)
theorem count_labels : labels.length = 16 ∧ labels.Nodup ∧
    (∀ x : V, x ∈ labels) ∧ (labels.filter (Q bothQ)).length = 6 ∧
    (labels.filter (Q bothD)).length = 6 := by decide
theorem count_elements : elements.length = 32 ∧ elements.Nodup ∧
    (∀ g : E, g ∈ elements) ∧
    (elements.filter (fun g => Q bothQ g.2)).length = 12 := by decide

end SixLift

#print axioms SixLift.cone_formula
#print axioms SixLift.words_formula
#print axioms SixLift.cone_support
#print axioms SixLift.six_labels
#print axioms SixLift.mixed_square_positive
#print axioms SixLift.polarPlane
#print axioms SixLift.polar
#print axioms SixLift.cocycleV
#print axioms SixLift.diagonal
#print axioms SixLift.antisym
#print axioms SixLift.mul_assoc
#print axioms SixLift.sign_action
#print axioms SixLift.identity
#print axioms SixLift.inverse
#print axioms SixLift.square
#print axioms SixLift.projection
#print axioms SixLift.onto
#print axioms SixLift.kernel
#print axioms SixLift.nontrivial
#print axioms SixLift.swap
#print axioms SixLift.commutator
#print axioms SixLift.commute_iff
#print axioms SixLift.center_exact
#print axioms SixLift.left_injective
#print axioms SixLift.right_injective
#print axioms SixLift.embeds
#print axioms SixLift.plane_group
#print axioms SixLift.plane_square
#print axioms SixLift.plane_compare
#print axioms SixLift.intersection
#print axioms SixLift.shared_sign
#print axioms SixLift.cross_product
#print axioms SixLift.cross_commute
#print axioms SixLift.generated
#print axioms SixLift.diagonal_kernel
#print axioms SixLift.product_hom
#print axioms SixLift.eight_exact
#print axioms SixLift.quaternion
#print axioms SixLift.dihedral
#print axioms SixLift.same_comparison_different_square
#print axioms SixLift.classify
#print axioms SixLift.all_parameters_distinct
#print axioms SixLift.cycle_action
#print axioms SixLift.local_symmetry_iff
#print axioms SixLift.not_all_negative
#print axioms SixLift.involutive
#print axioms SixLift.linear
#print axioms SixLift.symplectic
#print axioms SixLift.isometry
#print axioms SixLift.changes_planes
#print axioms SixLift.section_correction
#print axioms SixLift.inverse_maps
#print axioms SixLift.fixes_center
#print axioms SixLift.toWords_mul
#print axioms SixLift.no_homomorphic_section
#print axioms SixLift.free_cone
#print axioms SixLift.free_words
#print axioms SixLift.global_symmetry_insufficient
#print axioms SixLift.selected_squares_iff
#print axioms SixLift.models
#print axioms SixLift.forced_polar
#print axioms SixLift.movable_iff
#print axioms SixLift.local_no_preferred
#print axioms SixLift.square_selection
#print axioms SixLift.count_labels
#print axioms SixLift.count_elements
