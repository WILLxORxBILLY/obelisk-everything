import ObeliskV6.Bridges.Games.ThreeCellBoundaries
import ObeliskV6.Bridges.PairingTemperleyLieb
import ObeliskV6.Bridges.PairingSelection
import Obelisk.Readings.Pairing.PairingIsingPathCoordinates

/-! The choice is a labelled family of minimum covers and the indicated pairing coordinates. -/

/-! All seven operators, on arbitrary vectors in the actual eight-endpoint
vacuum sector. The normalization test is over a variable ordered field. -/
namespace CoverFusion
open Obelisk.Readings.Pairing.PairingIsing
open Scalar Charges PathMaps PathCoordinates
open ObeliskV6.Bridges.PairingTemperleyLieb
open ObeliskV6.Bridges.PairingSelection
open Lean.Grind

set_option maxHeartbeats 3000000
set_option maxRecDepth 5000

abbrev Wave := Vec 8 .one .one
def p (x y z : Bool) : Path 8 .one .one := evenFrom 3 false false (x,y,z,())
def keep (a b : Bool) (v : Scalar) : Scalar := if a=b then delta*v else 0
def pool (a b : Scalar) := invDelta*(a+b)
def binaryAction (i : Fin 7) (f : Wave) (x y z : Bool) : Scalar :=
  match i.val with
  | 0 => keep false x (f (p x y z))
  | 1 => pool (f (p false y z)) (f (p true y z))
  | 2 => keep x y (f (p x y z))
  | 3 => pool (f (p x false z)) (f (p x true z))
  | 4 => keep y z (f (p x y z))
  | 5 => pool (f (p x y false)) (f (p x y true))
  | _ => keep z false (f (p x y z))

theorem onto (r : Path 8 .one .one) : ∃ x y z, r=p x y z := by
  have h := evenFrom_evenWord 3 false false r
  generalize evenWord 3 false false r = t at h
  change Bool × Bool × Bool × Unit at t
  obtain ⟨x,y,z,⟨⟩⟩ := t
  exact ⟨x,y,z,h.symm⟩

def raw (i : Fin 7) (f : Wave) (x y z : Bool) : Scalar :=
  match i.val with
  | 0 => keep false x (1 * f (p x y z))
  | 1 => 1 * pool (f (p false y z)) (f (p true y z))
  | 2 => keep x y (1 * f (p x y z))
  | 3 => 1 * pool (f (p x false z)) (f (p x true z))
  | 4 => keep y z (1 * f (p x y z))
  | 5 => 1 * pool (f (p x y false)) (f (p x y true))
  | _ => keep z false (1 * f (p x y z))

theorem binary_matches (i : Fin 7) (f : Wave) (x y z : Bool) :
    e i f (p x y z) = binaryAction i f x y z := by
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 := by omega
  calc
    _ = raw i f x y z := by
       rcases hi with h|h|h|h|h|h|h <;> subst i <;> cases x <;> cases y <;> cases z <;> rfl
    _ = _ := by
       have unit (u : Scalar) : 1 * u = u := by grind
       unfold raw binaryAction
       simp only [unit]

/-- An equality filter and the sum of all routes through a single
    erased bit. These unweighted rules are over an arbitrary ring. -/
def retain {R : Type} [CommRing R] (a : Bool) (f : Bool → R) (b : Bool) :=
  if b = a then f b else 0
def merge {R : Type} [CommRing R] (f : Bool → R) (_ : Bool) :=
  f false + f true

theorem raw_binary {R : Type} [CommRing R] (a : Bool) (f : Bool → R) :
    retain a (retain a f) = retain a f ∧
    merge (merge f) = (fun b => 2 * merge f b) ∧
    retain a (merge (retain a f)) = retain a f ∧
    merge (retain a (merge f)) = merge f := by
  refine ⟨?_,?_,?_,?_⟩ <;> funext b <;> cases a <;> cases b <;>
     simp [retain, merge] <;> grind

/-- alpha multiplies the equality filter, beta the sum over two routes.
    Equal loop weights and a nonzero zigzag force the square of the loop. -/
theorem common_loop {R : Type} [CommRing R] (a b d : R)
    (zigzag : a*b = 1) (even : d = a) (odd : d = 2*b) :
    d^2 = 2 := by
  have h : d*d = a*(2*b) := by rw [even, show a = 2*b from even.symm.trans odd]
  grind

/-- Even allowing different weights for the two routes, the two outer
    comparisons test both branches and force the same normalization. -/
theorem branches {R : Type} [Field R] (a b c : R)
    (left : a*b = 1) (right : a*c = 1) (common : a = b+c) :
    b=c ∧ a^2 = 2 := by
  have h : (b-c) = (a*b)*b - (a*b)*c := by rw [left]; grind
  have e : b=c := by grind
  exact ⟨e, common_loop a b a left rfl (by grind)⟩

end CoverFusion

namespace CoverFusion
open ObeliskV6.Bridges.Games.ThreeCellBoundaries
open Obelisk.Readings.Pairing.PairingIsing
open ObeliskV6.Bridges.PairingTemperleyLieb
set_option maxHeartbeats 4000000
abbrev Bits := Bool × Bool × Bool
def addB (u v : Bits) : Bits :=
  (xor u.1 v.1, xor u.2.1 v.2.1, xor u.2.2 v.2.2)
def pick (x : Bool) (u : Bits) : Bits := if x then u else (false,false,false)
def probe (x y : Nat) := xor (xor (q3 x) (q3 y)) (q3 (x ^^^ y))
def report (x : Nat) : Bits := (probe x 1,probe x 2,probe x 4)

theorem hits_all :
    ((List.range 64).filter q3).length = 28 ∧
    ((List.range 64).filter q3).all (fun x => report x != (false,false,false)) = true :=
  by decide +kernel

/-- Consecutive differences of the four independent anchors 1,3,5,7
    in the original eight-port labeling. Low bit first. -/
def encode (x y z : Bool) :=
  addB (pick x (report 53)) (addB (pick y (report 60)) (pick z (report 23)))
def decode (r : Bits) : Bits := (xor r.2.2 r.1, r.1, xor r.2.1 r.2.2)

theorem lossless (x y z : Bool) : decode (encode x y z) = (x,y,z) := by
  cases x <;> cases y <;> cases z <;> rfl

theorem reaches (r : Bits) : encode (decode r).1 (decode r).2.1 (decode r).2.2 = r := by
  obtain ⟨x,y,z⟩ := r
  cases x <;> cases y <;> cases z <;> rfl

def atReport (r : Bits) := p (decode r).1 (decode r).2.1 (decode r).2.2

theorem all_reports (i : Fin 7) (f : Wave) (r : Bits) :
    e i f (atReport r) =
      binaryAction i f (decode r).1 (decode r).2.1 (decode r).2.2 :=
  binary_matches i f _ _ _

theorem reports_exhaust_paths (w : Charges.Path 8 .one .one) :
    ∃ r, atReport r = w := by
  obtain ⟨x,y,z,rfl⟩ := onto w
  exact ⟨encode x y z, by unfold atReport; rw [lossless]⟩

open Obelisk.Readings.Pairing.PairingIsing.Scalar in
theorem normalization_witness :
    delta * invDelta = 1 ∧ delta = 2 * invDelta ∧ delta^2 = 2 :=
  ⟨delta_inv, twice_invDelta.symm, common_loop delta invDelta delta delta_inv rfl twice_invDelta.symm⟩

end CoverFusion
