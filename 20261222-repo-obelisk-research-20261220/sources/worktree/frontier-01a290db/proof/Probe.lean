import Obelisk

namespace Frontier
open Lean.Grind Obelisk Obelisk.ExteriorField Obelisk.SharedPorts
variable {R : Type} [CommRing R]

def symm (E : Excitation R) (w : Port R) : Port R :=
  ⟨E.p.u * bracket E.q w + E.q.u * bracket E.p w,
   E.p.v * bracket E.q w + E.q.v * bracket E.p w⟩

theorem crossPolar (E F : Excitation R) (w : Port R) :
    bracket (symm E w) (symm F w) = cross E F w := by
  simp only [symm, cross, bracket]
  grind

def pairing (E F : Excitation R) := bracket E.p F.p * bracket E.q F.q

theorem paired (E F : Excitation R) :
    pairing E F * pairing E ⟨F.q, F.p⟩ = resultant E F := by
  simp only [pairing, resultant, form, bracket]
  grind

#print axioms Frontier.crossPolar
#print axioms Frontier.paired
#print axioms Obelisk.recovery_iff_constant_on_fibres
end Frontier

namespace Relative
open Lean.Grind ObeliskV6.Bridges.Games.TwoCells
variable {R : Type} [CommRing R]

def capCup : M4 R := fun i j => if i.1 == i.2 && j.1 == j.2 then 1 else 0
def swap : M4 R := fun i j => if i.1 == j.2 && i.2 == j.1 then 1 else 0

theorem hidden (i j : Bool × Bool) :
    (Q : M4 R) i j = capCup i j - swap i j := by
  rcases i with ⟨_|_,_|_⟩ <;> rcases j with ⟨_|_,_|_⟩ <;>
    simp [Q,kron,J,capCup,swap] <;> grind

theorem parity (a b c d : Bool × Bool) :
    (Q : M4 R) a b * Q c d =
    (J a.1 b.1 * J c.1 d.1) *
      (capCup (a.2,c.2) (b.2,d.2) - swap (a.2,c.2) (b.2,d.2)) := by
  rw [← hidden]
  simp only [Q,kron]
  grind

theorem planar_obstruction (s t : Int) :
    ¬ ∀ i j, (Q : M4 Int) i j =
      s * kron I2 I2 i j + t * capCup i j := by
  intro h
  have he := h (true,false) (false,true)
  simp [Q,kron,J,I2,capCup] at he

#print axioms Relative.hidden
#print axioms Relative.parity
#print axioms Relative.planar_obstruction
end Relative

namespace Handoff
open Obelisk
-- Receiver sign action for an ordered block crossing, with no width bound.
variable {V : Type}
def deliver (flip : V → V) (x : V × Bool) := if x.2 then flip x.1 else x.1
theorem exact {Y : Type} (flip : V → V) (target : V → Y) :
    (∃ d : {r // ∃ x, deliver flip x = r} → Y, ∀ x,
      d ⟨deliver flip x, x, rfl⟩ = target x.1) ↔
    ∀ v, target (flip v) = target v := by
  rw [Obelisk.recovery_iff_constant_on_fibres (deliver flip) (fun x => target x.1)]
  constructor
  · intro h v
    exact h (flip v,false) (v,true) rfl
  · intro h x y eq
    have step (z : V × Bool) : target (deliver flip z) = target z.1 := by
      simp only [deliver]
      split
      · exact h _
      · rfl
    exact (step x).symm.trans ((congrArg target eq).trans (step y))

def signMask (src tgt : Bool × Bool) : Bool :=
  ((!src.1) ^^ (!src.2)) && (tgt.1 ^^ tgt.2)
theorem phase_preserved (x y : Bool × Bool) :
    (∀ t, signMask x t = signMask y t) ↔
      (x.1 ^^ x.2) = (y.1 ^^ y.2) := by
  constructor
  · intro h
    have h1 := h (false,true)
    rcases x with ⟨_|_,_|_⟩ <;> rcases y with ⟨_|_,_|_⟩ <;> simp [signMask] at h1 ⊢
  · intro h t
    rcases x with ⟨_|_,_|_⟩ <;> rcases y with ⟨_|_,_|_⟩ <;> simp [signMask] at h ⊢

#print axioms Handoff.exact
#print axioms Handoff.phase_preserved
end Handoff

namespace Crossing
-- All matrix elements in the X basis, false = +, true = -.
abbrev P := Bool × Bool
abbrev S := Bool × Bool × Bool × Bool × Bool
def act (a b : Bool) : Bool := (!a) && b
def one (s : S) : S := let (a,b,c,d,t) := s; (b,a,c,d,t ^^ act a b)
def two (s : S) : S := let (a,b,c,d,t) := s; (a,c,b,d,t ^^ act b c)
def three (s : S) : S := let (a,b,c,d,t) := s; (a,b,d,c,t ^^ act c d)
theorem block (a b c d t : Bool) :
   two (three (one (two (a,b,c,d,t)))) =
   (c,d,a,b,t ^^ Handoff.signMask (a,b) (c,d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases t <;> decide
theorem independent (s : S) : three (one s) = one (three s) := by
  rcases s with ⟨a,b,c,d,t⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases t <;> decide
theorem braid (s : S) : one (two (one s)) = two (one (two s)) := by
  rcases s with ⟨a,b,c,d,t⟩
  cases a <;> cases b <;> cases c <;> cases t <;> rfl
#print axioms Crossing.block
#print axioms Crossing.independent
#print axioms Crossing.braid
end Crossing

namespace Outside
-- The outside endpoint count is defined up to complement.
def samePair (n k s t : Nat) : Prop :=
  2*s+1 = 2*t+1 ∨ 2*s+1 = 2*(n-k-t)+1

theorem mirror {n k s t : Nat} (ht : k+t ≤ n) :
    samePair n k s t ↔ s = t ∨ s+t+k = n := by
  unfold samePair
  omega

theorem evenExcluded {n k s : Nat} :
    2*s+1 ≠ 0 ∧ 2*s+1 ≠ 2*(n-k)+2 := by omega

theorem originalObstruction : ¬ samePair 5 2 1 3 := by
  unfold samePair
  omega

#print axioms Outside.mirror
#print axioms Outside.evenExcluded
#print axioms Outside.originalObstruction
end Outside

namespace Renew
abbrev Label := Bool × Bool
def raw (x : Label) : Label := (x.1 ^^ x.2, true)
def left (x : Label) : Label := (x.1 ^^ x.2, !x.1)
def right (x : Label) : Label := (x.1 ^^ x.2, !x.2)
def advance (s f : Label) : Label := (s.1 ^^ f.1, s.2 ^^ f.2)
def decode (s t : Label) : Label :=
  let a := !(s.2 ^^ t.2)
  (a, a ^^ (s.1 ^^ t.1))
theorem blind (a b : Bool) : raw (a,b) = raw (!a,!b) := by
  cases a <;> cases b <;> rfl
theorem left_inverse (s x : Label) : decode s (advance s (left x)) = x := by
  rcases s with ⟨_|_,_|_⟩ <;> rcases x with ⟨_|_,_|_⟩ <;> rfl
theorem right_inverse (s x : Label) :
    (decode s (advance s (right x))).swap = x := by
  rcases s with ⟨_|_,_|_⟩ <;> rcases x with ⟨_|_,_|_⟩ <;> rfl
#print axioms Renew.blind
#print axioms Renew.left_inverse
#print axioms Renew.right_inverse
end Renew

namespace Renew
def guard (s x : Label) : Label :=
  advance s (if s.1 then right x else left x)
def pos (s : Label) : Nat :=
  (if s.1 then 1 else 0) + (if s.2 then 2 else 0)
def inc (x : Label) := pos (left x)
theorem cycle (s x : Label) : pos (guard s x) = (pos s + inc x) % 4 := by
  rcases s with ⟨_|_,_|_⟩ <;> rcases x with ⟨_|_,_|_⟩ <;> rfl
theorem half (s x : Label) :
    guard (guard s x) x = (s.1, s.2 ^^ (x.1 ^^ x.2)) := by
  rcases s with ⟨_|_,_|_⟩ <;> rcases x with ⟨_|_,_|_⟩ <;> rfl
theorem unique (x y : Label) (h : inc x = inc y) : x = y := by
  rcases x with ⟨_|_,_|_⟩ <;> rcases y with ⟨_|_,_|_⟩ <;> first | rfl | contradiction
#print axioms Renew.cycle
#print axioms Renew.half
#print axioms Renew.unique
end Renew
