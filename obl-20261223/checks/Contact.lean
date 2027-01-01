/- Agent-written, 2027-01-01. Two contacts and the order of their lifts (DERIVATION step 35; contact/CONTACT.md).
A contact is a pair of parents that are other: x, y on one side, z, w on the other. Its line is their fusion. The peer proofs
(coherent contact cover and mixed-sign concurrency, pinned at 32e210f9) use the lift (x + y)/√2, a sum of two words, and the
table M of the four cross comparisons. Here:
1. In any ring: the lift is the parent times the quarter turn by the line (lift_factor). When each side's line is silent to
   the other side's parents, the two orders of the lifts differ exactly by the parents' sign (orders_by_parents), and the two
   orders put in two branches are the branch-conditioned parents times turns that need no branch (rooted_factor). A global
   sign changes no reading (global_sign_hidden).
2. For any charges where `other` adds (the setting of Ports.lean): both lines private iff the four cross comparisons are
   equal (private_iff_constant); the lines are other iff M has odd parity (lines_other); turns by two charges commute iff they
   are silent (turns_commute, turns_differ); the fusion of the two lines is silent to all four parents exactly on the
   checkerboards (delta_silent); for ends of one chart, after one port is taken off, everything left is silent, for any
   ends e, f, so for sides of any size (ends_one_port; with step 32's count, Ports.ports_count, that is one port), and their
   lines are silent (ends_lines_silent); a meeting adds a go-between's comparisons (meeting), a go-between other to both
   parents that acts on one breaks the pair (pair_breaks), and from silence, in one meeting, the table is 1111 exactly when
   the go-between acts on both and is other to z and w (from_silence); silent sides stay silent under any turns by their
   own charges (no_sign_from_silence, as Obl.lean's no_port_from_silence).
3. The 16 tables, by `decide`. These classify tables; what each class means is checked in contact_checks.py (line 4) and in
   Report 20. The counts of the classes (level_counts, rank_counts; rank here is the binary rank of the table; that it is step
   32's number of ports is by hand: Ports.ports_max gives "at least", contact_checks.py line 5 checks "exactly"); 1111 is the one table of rank one with both lines private (one_port_sign); the tables of
   determinant one (joint_side); tables of rank at most one are exactly the go-between tables S βᵀ (one_meeting); adding
   one changes the rank by at most one (meeting_rank). Each side may take any two of its three charges as parents (what its
   own turns reach): that never changes the rank (own_rank), 1111 can be reached exactly at rank one (sign_needs_one_port),
   and at rank two the table is never constant (two_ports_not_constant). So, for contacts with independent parent grades (where
   the lines always differ in grade), whether some choice of parents makes the orders differ by −1 depends on the number
   of ports alone. Also in any commutative ring: a branch-conditioned word is three signed quarter turns (three_turns).
With ../obl/55-Contact.obl and contact_checks.py. Report 20 of the Codex .obl lane (b2f02922) proves the general relative
return and the criterion in its Contact20.lean and Echo.lean; they are not repeated here. -/
set_option autoImplicit false
set_option linter.unusedSimpArgs false
open Lean.Grind
namespace Contact

/-! ## 1. Lifts, in any ring -/
section Lift
variable {R : Type} [Ring R]

theorem one_add_comm (L q : R) (h : L * q = q * L) : (1 + L) * q = q * (1 + L) := by
  rw [Semiring.right_distrib, Semiring.left_distrib, Semiring.one_mul, Semiring.mul_one, h]

/-- **The lift is the parent times the quarter turn by the line.** p + p' = p (1 + p p'), when p p = 1. -/
theorem lift_factor (p p' : R) (h : p * p = 1) : p + p' = p * (1 + p * p') := by
  rw [Semiring.left_distrib, Semiring.mul_one, ← Semiring.mul_assoc, h, Semiring.one_mul]

/-- Both lines private: each order of the lifts is the parents in that order, times the same two line turns. -/
theorem orders_factor (p p' q q' : R) (hp : p * p = 1) (hq : q * q = 1)
    (Lq : (p * p') * q = q * (p * p')) (Lq' : (p * p') * q' = q' * (p * p')) (Mp : (q * q') * p = p * (q * q')) :
    (p + p') * (q + q') = (p * q) * ((1 + p * p') * (1 + q * q')) ∧
    (q + q') * (p + p') = (q * p) * ((1 + p * p') * (1 + q * q')) := by
  have LM : (p * p') * (q * q') = (q * q') * (p * p') := by
    rw [← Semiring.mul_assoc, Lq, Semiring.mul_assoc, Lq', ← Semiring.mul_assoc]
  have swap : (1 + q * q') * (1 + p * p') = (1 + p * p') * (1 + q * q') := by
    have h1 : (p * p') * (1 + q * q') = (1 + q * q') * (p * p') := (one_add_comm _ _ LM.symm).symm
    rw [one_add_comm _ _ h1]
  rw [lift_factor p p' hp, lift_factor q q' hq]
  constructor
  · rw [Semiring.mul_assoc p, ← Semiring.mul_assoc (1 + p * p') q, one_add_comm _ _ Lq, Semiring.mul_assoc q,
      ← Semiring.mul_assoc p q]
  · rw [Semiring.mul_assoc q, ← Semiring.mul_assoc (1 + q * q') p, one_add_comm _ _ Mp, Semiring.mul_assoc p,
      ← Semiring.mul_assoc q p, swap]

/-- **Both lines private: the two orders differ exactly by the parents' sign.** If p q = ε q p, then
(p + p')(q + q') = ε (q + q')(p + p'). No independence of grades is needed in this direction. -/
theorem orders_by_parents (p p' q q' ε : R) (hp : p * p = 1) (hq : q * q = 1)
    (Lq : (p * p') * q = q * (p * p')) (Lq' : (p * p') * q' = q' * (p * p')) (Mp : (q * q') * p = p * (q * q'))
    (e : p * q = ε * (q * p)) : (p + p') * (q + q') = ε * ((q + q') * (p + p')) := by
  obtain ⟨h1, h2⟩ := orders_factor p p' q q' hp hq Lq Lq' Mp
  rw [h1, h2, e, Semiring.mul_assoc]

/-- **The rooted comparison needs a branch only on the parents.** With e0, e1 the two branches, the two orders of the lifts
put in the two branches are the two orders of the parents put in the branches, times the two line turns for both. -/
theorem rooted_factor (e0 e1 p p' q q' : R) (hp : p * p = 1) (hq : q * q = 1)
    (Lq : (p * p') * q = q * (p * p')) (Lq' : (p * p') * q' = q' * (p * p')) (Mp : (q * q') * p = p * (q * q')) :
    e0 * ((p + p') * (q + q')) + e1 * ((q + q') * (p + p')) =
      (e0 * (p * q) + e1 * (q * p)) * ((1 + p * p') * (1 + q * q')) := by
  obtain ⟨h1, h2⟩ := orders_factor p p' q q' hp hq Lq Lq' Mp
  rw [h1, h2, ← Semiring.mul_assoc e0, ← Semiring.mul_assoc e1, ← Semiring.right_distrib]

/-- **A global sign changes no reading.** Acting by -U instead of U, on anything, gives the same result. -/
theorem global_sign_hidden (U U' a : R) : (-U) * a * (-U') = U * a * U' := by grind
end Lift

/-- **A branch-conditioned word is three signed quarter turns.** With i, the root's Z and a word v that commute, i i = -1,
Z Z = 1, v v = 1: (1 + i Z)(1 + i v)(1 - i Z v) = (1 + i)((1 + Z) + (1 - Z) v), which is 2(1 + i) times the branch-
conditioned v, P0 + P1 v with P0 = (1 + Z)/2, P1 = (1 - Z)/2. -/
theorem three_turns {R : Type} [CommRing R] (i Z v : R) (hi : i * i = -1) (hZ : Z * Z = 1) (hv : v * v = 1) :
    (1 + i * Z) * (1 + i * v) * (1 - i * Z * v) = (1 + i) * ((1 + Z) + (1 - Z) * v) := by grind

/-! ## 2. Charges where `other` adds (as Ports.Bil, with `other` of a charge to itself silent) -/
structure Bil (V : Type) where
  add : V → V → V
  zero : V
  B : V → V → Bool
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  add_self : ∀ a, add a a = zero
  B_add : ∀ a b c, B (add a b) c = xor (B a c) (B b c)
  B_symm : ∀ a b, B a b = B b a
  B_self : ∀ a, B a a = false
namespace Bil
variable {V : Type} (S : Bil V)
theorem B_add_r (a b c : V) : S.B a (S.add b c) = xor (S.B a b) (S.B a c) := by
  rw [S.B_symm, S.B_add, S.B_symm b, S.B_symm c]
/-- The turn by a: adds a to what it is other to, and leaves the rest. -/
def turn (a x : V) : V := if S.B a x then S.add x a else x

/-- **Both lines private iff the four cross comparisons are equal.** -/
theorem private_iff_constant (x y z w : V) :
    (S.B (S.add x y) z = false ∧ S.B (S.add x y) w = false ∧ S.B (S.add z w) x = false ∧ S.B (S.add z w) y = false) ↔
    (S.B x z = S.B x w ∧ S.B x w = S.B y z ∧ S.B y z = S.B y w) := by
  rw [S.B_add, S.B_add, S.B_add, S.B_add, S.B_symm z x, S.B_symm w x, S.B_symm z y, S.B_symm w y]
  cases S.B x z <;> cases S.B x w <;> cases S.B y z <;> cases S.B y w <;> decide

/-- **The two lines are other exactly when M has odd parity.** -/
theorem lines_other (x y z w : V) :
    S.B (S.add x y) (S.add z w) = xor (xor (S.B x z) (S.B x w)) (xor (S.B y z) (S.B y w)) := by
  rw [S.B_add, S.B_add_r, S.B_add_r]

/-- **Turns by two silent charges commute.** -/
theorem turns_commute (a b x : V) (h : S.B a b = false) : S.turn a (S.turn b x) = S.turn b (S.turn a x) := by
  have hb : S.B b a = false := by rw [S.B_symm]; exact h
  unfold turn
  cases p : S.B b x <;> cases q : S.B a x <;>
    simp [S.B_add_r, p, q, h, hb, S.assoc, S.comm a b]

/-- **Turns by two other charges do not commute** (on a itself), as long as a is not zero. -/
theorem turns_differ (a b : V) (h : S.B a b = true) (ha : a ≠ S.zero) :
    S.turn a (S.turn b a) ≠ S.turn b (S.turn a a) := by
  have hb : S.B b a = true := by rw [S.B_symm]; exact h
  unfold turn
  simp only [hb, S.B_self, S.B_add_r, h, ite_true, ite_false, Bool.false_eq_true]
  simp only [Bool.xor_true, Bool.not_false, ite_true]
  intro e
  rw [S.comm a b, S.assoc, S.add_self, S.comm, S.zero_add] at e
  apply ha
  have := congrArg (S.add b) e
  rwa [S.add_self, ← S.assoc, S.add_self, S.zero_add, eq_comm] at this

/-- **The fusion of the two lines is silent to all four parents exactly on the checkerboards**, for pairs (x, y other;
z, w other). (By hand, one parent at a time: it is silent to x exactly when x's two cross comparisons differ.) -/
theorem delta_silent (x y z w : V) (xy : S.B x y = true) (zw : S.B z w = true) :
    let δ := S.add (S.add x y) (S.add z w)
    (S.B δ x = false ∧ S.B δ y = false ∧ S.B δ z = false ∧ S.B δ w = false) ↔
    (S.B x z = S.B y w ∧ S.B x w = S.B y z ∧ S.B x z ≠ S.B x w) := by
  intro δ
  have yx : S.B y x = true := by rw [S.B_symm]; exact xy
  have wz : S.B w z = true := by rw [S.B_symm]; exact zw
  simp only [δ, S.B_add, S.B_self, xy, yx, zw, wz, S.B_symm z x, S.B_symm w x, S.B_symm z y, S.B_symm w y]
  cases S.B x z <;> cases S.B x w <;> cases S.B y z <;> cases S.B y w <;> decide

/-- **Sides holding ends of one chart: after one port, nothing is left.** e, a on one side and f, b on the other, all four
cross pairs other. Take the port a, b off: what is left, e + a and f + b, is silent to b, to a and to each other. This holds
for every e and f, so for sides of any size; with step 32's count (Ports.ports_count) the sides share exactly one port. -/
theorem ends_one_port (e a f b : V) (ef : S.B e f = true) (eb : S.B e b = true) (af : S.B a f = true)
    (ab : S.B a b = true) :
    S.B (S.add e a) b = false ∧ S.B a (S.add f b) = false ∧ S.B (S.add e a) (S.add f b) = false := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [S.B_add, S.B_add_r, ef, eb, af, ab]

/-- **The lines of disjoint ends are silent** (step 29, no_shared_port_is_silent, read on ends of a chart). -/
theorem ends_lines_silent (e a f b : V) (ef : S.B e f = true) (eb : S.B e b = true) (af : S.B a f = true)
    (ab : S.B a b = true) : S.B (S.add e a) (S.add f b) = false := (S.ends_one_port e a f b ef eb af ab).2.2

/-- **A meeting adds the go-between's comparisons**: after b acts on x, x compares to z as x did, plus b. -/
theorem meeting (x b z : V) : S.B (S.add x b) z = xor (S.B x z) (S.B b z) := S.B_add x b z

/-- **A go-between other to both parents that acts on one breaks the pair.** -/
theorem pair_breaks (x y b : V) (xy : S.B x y = true) (by_ : S.B b y = true) : S.B (S.add x b) y = false := by
  rw [S.B_add, xy, by_]; rfl

/-- **From silence, in one meeting, 1111 comes only this way**: the go-between acts on both parents of one side and is other
to both parents of the other side. sx, sy say whether it acts on x, on y (it acts only on what it is other to, so then it
is other to all four). Later own turns can change the table, not the number of ports (own_rank). -/
theorem from_silence (x y z w b : V) (sx sy : Bool)
    (h1 : S.B x z = false) (h2 : S.B x w = false) (h3 : S.B y z = false) (h4 : S.B y w = false) :
    let x' := if sx then S.add x b else x
    let y' := if sy then S.add y b else y
    (S.B x' z && S.B x' w && S.B y' z && S.B y' w) = (sx && sy && S.B b z && S.B b w) := by
  intro x' y'
  cases sx <;> cases sy <;> simp [x', y', S.B_add, h1, h2, h3, h4] <;> cases S.B b z <;> cases S.B b w <;> rfl

/-- x can become y by turns by members of H or of G (as in Obl.lean). -/
inductive Becomes (H G : V → Prop) (x : V) : V → Prop
  | start : Becomes H G x x
  | byH (y a : V) : Becomes H G x y → H a → Becomes H G x (S.turn a y)
  | byG (y a : V) : Becomes H G x y → G a → Becomes H G x (S.turn a y)
theorem B_turn (a x y : V) : S.B (S.turn a x) y = xor (S.B x y) (S.B a x && S.B a y) := by
  unfold turn; cases h : S.B a x <;> simp [S.B_add, h]
/-- **No sign from silence.** If everything side 1 holds is silent to everything side 2 holds, then a parent of side 1,
turned any number of times by either side's charges, stays silent to side 2. Applied to each parent (and to side 2's with
the roles swapped, the sets closed under their own turns), the table stays 0000, so the orders stay equal. (The same
proof as Obl.lean's no_port_from_silence.) -/
theorem no_sign_from_silence (H G : V → Prop) (hg : ∀ a, H a → ∀ g, G g → S.B a g = false) (x : V)
    (hx : ∀ g, G g → S.B x g = false) : ∀ y, S.Becomes H G x y → ∀ g, G g → S.B y g = false := by
  intro y h
  induction h with
  | start => exact hx
  | byH y a _ ha ih => intro g gg; rw [S.B_turn, ih g gg, hg a ha g gg]; simp
  | byG y a _ ga ih =>
    intro g gg
    have : S.B a y = false := by rw [S.B_symm]; exact ih a ga
    rw [S.B_turn, ih g gg, this]; rfl
end Bil

/-! ## 3. The 16 tables. A table is (B x z, B x w, B y z, B y w). -/
abbrev Table := Bool × Bool × Bool × Bool
def tables : List Table :=
  [false, true].flatMap fun a => [false, true].flatMap fun b => [false, true].flatMap fun c => [false, true].map
    fun d => (a, b, c, d)
def det (m : Table) : Bool := (m.1 && m.2.2.2) != (m.2.1 && m.2.2.1)
def rank (m : Table) : Nat := if m = (false, false, false, false) then 0 else if det m then 2 else 1
def parity (m : Table) : Bool := xor (xor m.1 m.2.1) (xor m.2.2.1 m.2.2.2)
def const (m : Table) : Bool := m.1 == m.2.1 && m.2.1 == m.2.2.1 && m.2.2.1 == m.2.2.2
def checker (m : Table) : Bool := m.1 == m.2.2.2 && m.2.1 == m.2.2.1 && m.1 != m.2.1
/-- Where the difference of the two orders lives, for lines of different grade: 4 in the grades (lines other), 3 in a
parent's sign (stripe), 2 on a bare port of the joint side (checkerboard), 1 in the scalar (1111), 0 nowhere (0000). -/
def level (m : Table) : Nat :=
  if parity m then 4 else if !const m then (if checker m then 2 else 3) else if m.1 then 1 else 0
def count (f : Table → Bool) : Nat := (tables.filter f).length

theorem level_counts : count (level · == 4) = 8 ∧ count (level · == 3) = 4 ∧ count (level · == 2) = 2 ∧
    count (level · == 1) = 1 ∧ count (level · == 0) = 1 := by decide
theorem rank_counts : count (rank · == 0) = 1 ∧ count (rank · == 1) = 9 ∧ count (rank · == 2) = 6 := by decide
/-- **1111 is the one table with one port and both lines private.** -/
theorem one_port_sign : ∀ m ∈ tables, (rank m = 1 ∧ const m = true) ↔ m = (true, true, true, true) := by decide
/-- Six tables have determinant one, the checkerboards among them. (By hand, for independent grades: the form of x, y, z, w
has Pfaffian 1 + det M,
so the joint side holds two inner pairs when det M = 0, and one inner pair and two bare ports otherwise; contact_checks.py
line 5 checks this on the fixtures.) -/
theorem joint_side : count (det · == true) = 6 ∧ ∀ m ∈ tables, checker m = true → det m = true := by decide
/-- **The tables of rank at most one are exactly the go-between tables S βᵀ** (S: which parents it acts on; β: its
comparisons with z, w). That a go-between realizes each is contact_checks.py line 8. -/
theorem one_meeting : ∀ m ∈ tables, rank m ≤ 1 ↔
    ∃ sx sy bz bw : Bool, m = (sx && bz, sx && bw, sy && bz, sy && bw) := by decide
/-- **A meeting adds at most one port.** -/
theorem meeting_rank : ∀ m ∈ tables, ∀ sx sy bz bw : Bool,
    rank (xor m.1 (sx && bz), xor m.2.1 (sx && bw), xor m.2.2.1 (sy && bz), xor m.2.2.2 (sy && bw)) ≤ rank m + 1 := by
  decide
/-- The comparison of side 1's charge i (x, y or x + y) with side 2's charge j (z, w or z + w). -/
def ent (m : Table) (i j : Fin 3) : Bool :=
  let r : Bool × Bool := if i = 0 then (m.1, m.2.1) else if i = 1 then (m.2.2.1, m.2.2.2)
    else (xor m.1 m.2.2.1, xor m.2.1 m.2.2.2)
  if j = 0 then r.1 else if j = 1 then r.2 else xor r.1 r.2
/-- The table when side 1 takes charges i1, i2 as parents and side 2 takes j1, j2. -/
def reparent (m : Table) (i1 i2 j1 j2 : Fin 3) : Table := (ent m i1 j1, ent m i1 j2, ent m i2 j1, ent m i2 j2)
/-- **Own choices of parents never change the number of ports.** -/
theorem own_rank : ∀ m ∈ tables, ∀ i1 i2 j1 j2 : Fin 3, i1 ≠ i2 → j1 ≠ j2 →
    rank (reparent m i1 i2 j1 j2) = rank m := by decide
/-- **1111 needs exactly one port**: some choice of parents gives table 1111 exactly when the two contacts, taken as
sides, share one port. (That the orders then differ by −1 is `orders_by_parents`; for lines of one grade see CONTACT.md.) -/
theorem sign_needs_one_port : ∀ m ∈ tables, (∃ i1 i2 j1 j2 : Fin 3, i1 ≠ i2 ∧ j1 ≠ j2 ∧
    reparent m i1 i2 j1 j2 = (true, true, true, true)) ↔ rank m = 1 := by decide
/-- **Two ports never give a constant table**, whatever the parents. (With lines of different grade the orders are then never
equal up to a sign; for contacts that share a charge they can be, see CONTACT.md §4.) -/
theorem two_ports_not_constant : ∀ m ∈ tables, rank m = 2 → ∀ i1 i2 j1 j2 : Fin 3, i1 ≠ i2 → j1 ≠ j2 →
    const (reparent m i1 i2 j1 j2) = false := by decide
end Contact
#print axioms Contact.lift_factor
#print axioms Contact.orders_factor
#print axioms Contact.orders_by_parents
#print axioms Contact.rooted_factor
#print axioms Contact.global_sign_hidden
#print axioms Contact.three_turns
#print axioms Contact.Bil.private_iff_constant
#print axioms Contact.Bil.lines_other
#print axioms Contact.Bil.turns_commute
#print axioms Contact.Bil.turns_differ
#print axioms Contact.Bil.delta_silent
#print axioms Contact.Bil.ends_one_port
#print axioms Contact.Bil.ends_lines_silent
#print axioms Contact.Bil.meeting
#print axioms Contact.Bil.pair_breaks
#print axioms Contact.Bil.from_silence
#print axioms Contact.Bil.no_sign_from_silence
#print axioms Contact.level_counts
#print axioms Contact.rank_counts
#print axioms Contact.one_port_sign
#print axioms Contact.joint_side
#print axioms Contact.one_meeting
#print axioms Contact.meeting_rank
#print axioms Contact.own_rank
#print axioms Contact.sign_needs_one_port
#print axioms Contact.two_ports_not_constant
