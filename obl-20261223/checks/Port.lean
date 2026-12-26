/- Agent-written, 2026-12-26. Steps 22 and 23 of DERIVATION.md, rebuilt from counting. A joint batch on several wires gives a
net count to each joint input. The acts, as counts: `other` from wire i onto wire j relabels the joint inputs; a wire that asks
Z and keeps reply r keeps the part of the batch where it said r; a wire that asks X adds its two parts, or takes their
difference; two wires asked together weigh the batch along one of the four linked pairs. -/
import Init
set_option autoImplicit false
namespace Port
/-! ## Step 22: a port with many wires. A port: one free answer on every wire: count 1 where all say no, 1 where all say yes -/
def allSame (b : Bool) : List Bool → Bool | [] => true | x :: l => (x == b) && allSame b l
def port (l : List Bool) : Int := if allSame false l || allSame true l then 1 else 0
theorem not_both (c : List Bool) (h : c ≠ []) : ¬ (allSame false c = true ∧ allSame true c = true) := by
  cases c with
  | nil => exact absurd rfl h
  | cons x l => cases x <;> simp [allSame]
theorem port_f (c : List Bool) : port (false :: c) = if allSame false c = true then 1 else 0 := by simp [port, allSame]
theorem port_t (c : List Bool) : port (true :: c) = if allSame true c = true then 1 else 0 := by simp [port, allSame]
theorem port_c (c : List Bool) : port c = if (allSame false c || allSame true c) = true then 1 else 0 := rfl
/-- **One wire asks Z, and the port ends**: with reply r, every other wire is forced to r (ask_Z_ends_port) -/
theorem ask_Z_ends_port (r : Bool) (c : List Bool) : port (r :: c) = if allSame r c = true then 1 else 0 := by
  cases r
  · exact port_f c
  · exact port_t c
/-- **One wire asks X: the rest are still one port.** One reply gives the port on the rest; the other gives it with a mark,
a sign where the first remaining wire says yes (ask_X_keeps_port, ask_X_other_reply) -/
theorem ask_X_keeps_port (c : List Bool) (h : c ≠ []) : port (false :: c) + port (true :: c) = port c := by
  have nb := not_both c h
  rw [port_f, port_t, port_c]
  rcases Bool.eq_false_or_eq_true (allSame false c) with h1 | h1 <;>
    rcases Bool.eq_false_or_eq_true (allSame true c) with h2 | h2 <;> simp_all
theorem ask_X_other_reply (x : Bool) (c : List Bool) :
    port (false :: x :: c) - port (true :: x :: c) = (if x then -1 else 1) * port (x :: c) := by
  rw [port_f, port_t]
  cases x
  · rw [port_f]; simp [allSame]
  · rw [port_t]; simp [allSame]
/-- **One more wire joins by one more other** (wire_joins): other from the first wire onto a blank new wire -/
def joinWire (f : List Bool → Int) (x : Bool) (c : List Bool) (y : Bool) : Int := if y = x then f (x :: c) else 0
theorem allSame_append (b y : Bool) (l : List Bool) : allSame b (l ++ [y]) = (allSame b l && (y == b)) := by
  induction l with
  | nil => simp [allSame]
  | cons z l ih => simp only [List.cons_append, allSame, ih, Bool.and_assoc]
theorem wire_joins (x y : Bool) (c : List Bool) : joinWire port x c y = port (x :: (c ++ [y])) := by
  simp only [joinWire]
  rw [show x :: (c ++ [y]) = (x :: c) ++ [y] from rfl]
  cases x <;> cases y <;> simp [port, allSame, allSame_append]
/-- **With three wires or more, any two agree, and hold no link** (counted for 3 to 8 wires in the earlier text; here for
every number): for each case c of the other wires, the two never differ, and their link is 0 -/
theorem two_agree (c : List Bool) (h : c ≠ []) : port (false :: true :: c) = 0 ∧ port (true :: false :: c) = 0 ∧
    port (false :: false :: c) * port (true :: true :: c) - port (false :: true :: c) * port (true :: false :: c) = 0 := by
  have nb := not_both c h
  rw [port_f, port_t, port_f, port_t]
  simp only [allSame]
  rcases Bool.eq_false_or_eq_true (allSame false c) with h1 | h1 <;>
    rcases Bool.eq_false_or_eq_true (allSame true c) with h2 | h2 <;> simp_all
/-- **A free answer can not be copied** (no_copy). Other onto a blank wire from a wire with amounts p, q gives the link p q:
two copies side by side only when p q = 0, that is, when one of the two answers has no amount: a forced answer -/
def copied (p q : Int) (a b : Bool) : Int := if b = a then (if a then q else p) else 0
theorem no_copy (p q : Int) :
    copied p q false false * copied p q true true - copied p q false true * copied p q true false = p * q := by
  simp [copied]

/-! ## Step 23: links compose, and questions cross. A linked pair with charge u = (ux, uz): count where the second wire is the
first turned by ux, with sign -1 where uz and the first wire say yes. Four charges, the four linked pairs -/
def sg (b : Bool) : Int := if b then -1 else 1
def bell (ux uz a b : Bool) : Int := if b = xor a ux then sg (uz && a) else 0
/-- **Links compose** (links_compose): A-B linked with charge u, B-C with charge v. B asks its two wires together and finds
w. What is left between A and C is the link with charge u + v + w, up to one sign -/
def left (ux uz vx vz wx wz a c : Bool) : Int :=
  bell wx wz false false * bell ux uz a false * bell vx vz false c + bell wx wz false true * bell ux uz a false * bell vx vz true c
  + bell wx wz true false * bell ux uz a true * bell vx vz false c + bell wx wz true true * bell ux uz a true * bell vx vz true c
theorem links_compose : ∀ ux uz vx vz wx wz : Bool,
    (∀ a c, left ux uz vx vz wx wz a c = bell (xor (xor ux vx) wx) (xor (xor uz vz) wz) a c) ∨
    (∀ a c, left ux uz vx vz wx wz a c = - bell (xor (xor ux vx) wx) (xor (xor uz vz) wz) a c) := by decide
/-- **Until w crosses, A and C see nothing new** (no_link_without_the_message): over the four findings, what A and C hold
together is even: the four linked pairs, each once -/
theorem no_link_without_the_message : ∀ ux uz vx vz a c a' c' : Bool,
    (left ux uz vx vz false false a c * left ux uz vx vz false false a' c' + left ux uz vx vz false true a c * left ux uz vx vz false true a' c'
     + left ux uz vx vz true false a c * left ux uz vx vz true false a' c' + left ux uz vx vz true true a c * left ux uz vx vz true true a' c')
    = if a = a' ∧ c = c' then 2 else 0 := by decide
/-- **A free question crosses whole** (crosses_whole). Side 1 holds any amounts q = (p0, p1) on one wire, and one end of a
link with charge u. It asks the two together and finds w. Side 2 then holds q turned by u + w, up to one sign -/
def q' (p0 p1 : Int) (s : Bool) : Int := if s then p1 else p0
def crossed (p0 p1 : Int) (ux uz wx wz b : Bool) : Int :=
  bell wx wz false false * q' p0 p1 false * bell ux uz false b + bell wx wz false true * q' p0 p1 false * bell ux uz true b
  + bell wx wz true false * q' p0 p1 true * bell ux uz false b + bell wx wz true true * q' p0 p1 true * bell ux uz true b
/-- q turned by the charge (cx, cz): its two inputs swapped where cx, and the sign of its second turned where cz -/
def turned (p0 p1 : Int) (cx cz b : Bool) : Int := sg (cz && b) * q' p0 p1 (xor b cx)
theorem crosses_whole (p0 p1 : Int) : ∀ ux uz wx wz : Bool,
    (∀ b, crossed p0 p1 ux uz wx wz b = turned p0 p1 (xor ux wx) (xor uz wz) b) ∨
    (∀ b, crossed p0 p1 ux uz wx wz b = - turned p0 p1 (xor ux wx) (xor uz wz) b) := by
  intro ux uz wx wz
  cases ux <;> cases uz <;> cases wx <;> cases wz <;> simp [crossed, turned, bell, q', sg]
/-- **Side 1 learns nothing of q** (finding_tells_nothing): each of the four findings has the same weight, p0 p0 + p1 p1 -/
theorem finding_tells_nothing (p0 p1 : Int) : ∀ ux uz wx wz : Bool,
    crossed p0 p1 ux uz wx wz false * crossed p0 p1 ux uz wx wz false + crossed p0 p1 ux uz wx wz true * crossed p0 p1 ux uz wx wz true
    = p0 * p0 + p1 * p1 := by
  intro ux uz wx wz
  cases ux <;> cases uz <;> cases wx <;> cases wz <;> simp [crossed, bell, q', sg] <;> grind
/-- **When w arrives, side 2 turns back by the same charge**, and has q again, up to one sign (carry_back) -/
theorem carry_back (p0 p1 : Int) : ∀ cx cz : Bool,
    (∀ b, turned (turned p0 p1 cx cz false) (turned p0 p1 cx cz true) cx cz b = q' p0 p1 b) ∨
    (∀ b, turned (turned p0 p1 cx cz false) (turned p0 p1 cx cz true) cx cz b = - q' p0 p1 b) := by
  intro cx cz; cases cx <;> cases cz <;> simp [turned, q', sg]
end Port
#print axioms Port.ask_Z_ends_port
#print axioms Port.ask_X_keeps_port
#print axioms Port.ask_X_other_reply
#print axioms Port.wire_joins
#print axioms Port.two_agree
#print axioms Port.no_copy
#print axioms Port.links_compose
#print axioms Port.no_link_without_the_message
#print axioms Port.crosses_whole
#print axioms Port.finding_tells_nothing
#print axioms Port.carry_back
