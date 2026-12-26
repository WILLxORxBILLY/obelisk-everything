/- Agent-written, 2026-12-26. Step 28 of DERIVATION.md, rebuilt from counting for groups of two and three sides. A number
p + qE is a pair of whole numbers, with E E = -1. A side alone with number z has amounts z(0) = Re z, z(1) = Re(z E) = -Im z.
A group with number Z and hands all + gives each joint case the amount Re(Z E^k), k the number of members that say yes.
The meeting question of two members is both quarter turns at once, with the shared i: Y Y = - J J. Its reply + keeps
(f - J J f)/2 and its reply - keeps (f + J J f)/2. Halves are kept whole here by doubling. -/
import Init
set_option autoImplicit false
namespace Groups
structure C where (re im : Int)
def mul (z w : C) : C := ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩
def conj (w : C) : C := ⟨w.re, -w.im⟩
def size (z : C) : Int := z.re * z.re + z.im * z.im
/-- A side alone (alone_is_a_group): amounts (Re z, -Im z) -/
def one (z : C) : Int × Int := (z.re, -z.im)
/-- Four amounts on two sides, in the order 00 01 10 11 -/
structure Four where (a b c d : Int)
def prod (u v : Int × Int) : Four := ⟨u.1*v.1, u.1*v.2, u.2*v.1, u.2*v.2⟩
/-- A group of two with number Z: hands (+,+), and hands (+,-) -/
def two (Z : C) : Four := ⟨Z.re, -Z.im, -Z.im, -Z.re⟩
def two' (Z : C) : Four := ⟨Z.re, Z.im, -Z.im, Z.re⟩
/-- Both quarter turns at once, on two wires -/
def JJ (f : Four) : Four := ⟨f.d, -f.c, -f.b, f.a⟩
def keepPlus (f : Four) : Four := ⟨f.a - (JJ f).a, f.b - (JJ f).b, f.c - (JJ f).c, f.d - (JJ f).d⟩   -- twice (f - JJ f)/2
def keepMinus (f : Four) : Four := ⟨f.a + (JJ f).a, f.b + (JJ f).b, f.c + (JJ f).c, f.d + (JJ f).d⟩
theorem fext {f g : Four} (h1 : f.a = g.a) (h2 : f.b = g.b) (h3 : f.c = g.c) (h4 : f.d = g.d) : f = g := by
  cases f; cases g; simp_all
/-- **Two groups meet, one reply: they become one group with number z w** (groups_join) -/
theorem groups_join (z w : C) : keepPlus (prod (one z) (one w)) = two (mul z w) := by
  obtain ⟨p, q⟩ := z; obtain ⟨r, s⟩ := w
  apply fext <;> simp only [keepPlus, JJ, prod, one, two, mul] <;> grind
/-- **The other reply: the same, with the hands of the second turned over, and number z times w turned over** (groups_join_over) -/
theorem groups_join_over (z w : C) : keepMinus (prod (one z) (one w)) = two' (mul z (conj w)) := by
  obtain ⟨p, q⟩ := z; obtain ⟨r, s⟩ := w
  apply fext <;> simp only [keepMinus, JJ, prod, one, two', mul, conj] <;> grind
def weight (f : Four) : Int := f.a*f.a + f.b*f.b + f.c*f.c + f.d*f.d
/-- **Every real step is one whole bit** (always_balanced): the two replies have the same weight -/
theorem always_balanced (z w : C) : weight (keepPlus (prod (one z) (one w))) = weight (keepMinus (prod (one z) (one w))) := by
  obtain ⟨p, q⟩ := z; obtain ⟨r, s⟩ := w
  simp only [weight, keepPlus, keepMinus, JJ, prod, one]; grind
/-- **Two of the same group meet: nothing happens** (forced_inside): in a group, the meeting question is forced, reply + -/
theorem forced_inside (Z : C) : keepPlus (two Z) = ⟨2*Z.re, -2*Z.im, -2*Z.im, -2*Z.re⟩ ∧ keepMinus (two Z) = ⟨0, 0, 0, 0⟩ := by
  obtain ⟨p, q⟩ := Z; constructor <;> apply fext <;> simp only [keepPlus, keepMinus, JJ, two] <;> grind
/-- **A member asks itself along w, and leaves with w; the rest stay one group, with number Z w turned over** (member_leaves):
member 2 of a group of two is weighed along w's amounts -/
def leave (F : Four) (w : C) : Int × Int := (F.a * (one w).1 + F.b * (one w).2, F.c * (one w).1 + F.d * (one w).2)
theorem member_leaves (Z w : C) : leave (two Z) w = one (mul Z (conj w)) := by
  obtain ⟨p, q⟩ := Z; obtain ⟨r, s⟩ := w; simp only [leave, two, one, mul, conj, Prod.mk.injEq]; constructor <;> grind
/-- **Nothing is lost** (number_kept): what stayed, times what left, is the number again, up to size -/
theorem number_kept (Z w : C) : mul (mul Z (conj w)) w = ⟨size w * Z.re, size w * Z.im⟩ := by
  obtain ⟨p, q⟩ := Z; obtain ⟨r, s⟩ := w; simp only [mul, conj, size, C.mk.injEq]; constructor <;> grind
/-- **The turn of any one member is the turn of the whole group** (one_turn): its own quarter turn, on member 1 or on
member 2, makes the group with number E Z -/
def J1 (f : Four) : Four := ⟨f.c, f.d, -f.a, -f.b⟩
def J2 (f : Four) : Four := ⟨f.b, -f.a, f.d, -f.c⟩
theorem one_turn (Z : C) : J1 (two Z) = two (mul ⟨0, 1⟩ Z) ∧ J2 (two Z) = two (mul ⟨0, 1⟩ Z) := by
  obtain ⟨p, q⟩ := Z; constructor <;> apply fext <;> simp only [J1, J2, two, mul] <;> grind

/-! Three sides: the order of joining -/
structure Eight where (f000 f001 f010 f011 f100 f101 f110 f111 : Int)
  deriving DecidableEq
def JJ12 (f : Eight) : Eight := ⟨f.f110, f.f111, -f.f100, -f.f101, -f.f010, -f.f011, f.f000, f.f001⟩
def JJ23 (f : Eight) : Eight := ⟨f.f011, -f.f010, -f.f001, f.f000, f.f111, -f.f110, -f.f101, f.f100⟩
def sub (f g : Eight) : Eight := ⟨f.f000 - g.f000, f.f001 - g.f001, f.f010 - g.f010, f.f011 - g.f011, f.f100 - g.f100, f.f101 - g.f101, f.f110 - g.f110, f.f111 - g.f111⟩
def P12 (f : Eight) : Eight := sub f (JJ12 f)
def P23 (f : Eight) : Eight := sub f (JJ23 f)
theorem eext {f g : Eight} (h : f.f000 = g.f000 ∧ f.f001 = g.f001 ∧ f.f010 = g.f010 ∧ f.f011 = g.f011 ∧ f.f100 = g.f100 ∧ f.f101 = g.f101 ∧ f.f110 = g.f110 ∧ f.f111 = g.f111) : f = g := by
  cases f; cases g; simp_all
/-- **The order in which groups join does not change the number** (joining_order): the two meeting questions never disturb
each other, though they share side 2 -/
theorem joining_order (f : Eight) : P12 (P23 f) = P23 (P12 f) := by
  apply eext; simp only [P12, P23, sub, JJ12, JJ23]; refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind
/-- Three sides alone, joined: one group with number z w v (groups_join, twice) -/
def prod3 (u v x : Int × Int) : Eight := ⟨u.1*v.1*x.1, u.1*v.1*x.2, u.1*v.2*x.1, u.1*v.2*x.2, u.2*v.1*x.1, u.2*v.1*x.2, u.2*v.2*x.1, u.2*v.2*x.2⟩
def three (Z : C) : Eight := ⟨Z.re, -Z.im, -Z.im, -Z.re, -Z.im, -Z.re, -Z.re, Z.im⟩
theorem three_join (z w v : C) : P23 (P12 (prod3 (one z) (one w) (one v))) = three (mul (mul z w) v) := by
  obtain ⟨p, q⟩ := z; obtain ⟨r, s⟩ := w; obtain ⟨t, u⟩ := v
  apply eext; simp only [P12, P23, sub, JJ12, JJ23, prod3, one, three, mul]; refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind
/-- **Order is local** (order_is_local): side 2's own question (keep reply 0 on its wire) and its meeting with side 3 are
other: here the two orders give different results -/
def keep2 (f : Eight) : Eight := ⟨f.f000, f.f001, 0, 0, f.f100, f.f101, 0, 0⟩
theorem order_is_local : keep2 (P23 ⟨1, 0, 0, 0, 0, 0, 0, 0⟩) ≠ P23 (keep2 ⟨1, 0, 0, 0, 0, 0, 0, 0⟩) := by decide
end Groups
#print axioms Groups.groups_join
#print axioms Groups.groups_join_over
#print axioms Groups.always_balanced
#print axioms Groups.forced_inside
#print axioms Groups.member_leaves
#print axioms Groups.number_kept
#print axioms Groups.one_turn
#print axioms Groups.joining_order
#print axioms Groups.three_join
#print axioms Groups.order_is_local
