import Obelisk
import Obelisk.SharedPorts
import ObeliskV6.Bridges.ToricDatum
open Obelisk.ExteriorField Obelisk.Distinctions Obelisk.SharedPorts
open ObeliskV6.Bridges.FourStates
namespace Typing
set_option maxHeartbeats 2400000
abbrev Bit := Bool
abbrev State := Bit × Bit
abbrev Triple := State × State × State
def col (u : State) : Nat := (if u.1 then 0 else 1) + (if u.2 then 2 else 0)
def port (u : State) : Port Int := if u.1 then (if u.2 then isNot else is)
  else (if u.2 then both else neither)
def det (a b : State) := (a.1 && b.2) ^^ (a.2 && b.1)
def sig (t : Triple) : State :=
  (t.1.1 ^^ t.2.1.1 ^^ t.2.2.1,t.1.2 ^^ t.2.1.2 ^^ t.2.2.2 ^^ t.2.1.1)
def compare3 (a b : Triple) := det a.1 b.1 ^^ det a.2.1 b.2.1 ^^ det a.2.2 b.2.2
def mid (c : State) : State := (c.1,c.2 ^^ c.1)
def turn (a b : State) : State := if det a b then (a.1 ^^ b.1,a.2 ^^ b.2) else b
def rail (a : State) : S := (a.1 ^^ a.2,a.2)
def plus (a b : State) : State := (a.1 ^^ b.1,a.2 ^^ b.2)
def num (t : Triple) := (col t.1,col t.2.1,col t.2.2)
def rho (x y : State) : State := (y.1,y.2 ^^ x.1 ^^ y.1)
theorem frame : ∀ a : State, bracket (exchIs (port a)) (port (mid a)) = 0 ∧
    rail (mid a) = d1 (rail a) := by
  rintro ⟨a,b⟩
  revert a b
  decide +kernel
theorem braid : ∀ a b : State, Bq (col a,col b) = (col (rho a b),col a) ∧
    rail (plus a b) = fuse (rail a) (rail b) := by
  rintro ⟨x,y⟩ ⟨z,w⟩
  revert x y z w
  decide +kernel
theorem on_wall (a b : State) : norm (⟨port a, port b⟩ : Excitation Int) = 0 ↔ a = b := by
  rw [norm_eq_zero_iff]
  unfold Coincide
  rcases a with ⟨x,y⟩
  rcases b with ⟨z,w⟩
  revert x y z w
  decide +kernel
theorem local_test : ∀ p q s u v : Bool,
    let l : Triple := ((p,s),(p,u),(!p,v))
    let c : Triple := ((q,false),(q,false),(q,false))
    det (sig l) (sig c) = (compare3 l c ^^ q) := by decide +kernel
-- Repeated surface in positions 1,2 with distinct surface in position 3.
theorem left : ∀ p q a b c d e f : Bool,
    let x : Triple := ((p,a),(p,b),(!p,c))
    let y : Triple := ((q,d),(q,e),(q,f))
    (compare3 x y ^^ det (sig x) (sig y)) = (d ^^ e ^^ q) := by decide +kernel
theorem right : ∀ p q a b c d e f : Bool,
    let x : Triple := ((!p,a),(p,b),(p,c))
    let y : Triple := ((q,d),(q,e),(q,f))
    (compare3 x y ^^ det (sig x) (sig y)) = (e ^^ f ^^ q) := by decide +kernel
theorem outside : ∀ p q a b c d e f : Bool,
    let x : Triple := ((p,a),(!p,b),(p,c))
    let y : Triple := ((q,d),(q,e),(q,f))
    (compare3 x y ^^ det (sig x) (sig y)) = (d ^^ f) := by decide +kernel
theorem discrepancy (a b : State) :
    (a.1 = b.1) → (norm (⟨port a,port b⟩ : Excitation Int) = 0 ↔ (a.2 ^^ b.2) = false) := by
  rw [on_wall]
  rcases a with ⟨x,y⟩
  rcases b with ⟨z,w⟩
  revert x y z w
  decide +kernel
theorem interior (w : Port Int) :
    cross isPair bothPair w = -(2 * Obelisk.Distinctions.unit w) :=
  cross_distinctions w
theorem shared (a q c w : Port Int) :
    cross ⟨a,q⟩ ⟨q,c⟩ w = 2 * bracket a c * (bracket q w * bracket q w) :=
  cross_shared a q c w
def sample (q : Bool) : Triple := ((true,false),(true,q),(true,true))
def leaf : Triple := ((false,false),(false,false),(true,false))
theorem witness : ∀ q, compare3 leaf (sample q) = true ∧ det (sig leaf) (sig (sample q)) = q :=
  by decide +kernel
theorem repair : ∀ a : Bool,
    let x := (true,a)
    let y := (false,true)
    det x y = true ∧ col (rho x y) = 1 ∧ turn x y = mid x ∧
    plus (turn x y) (rho x y) = mid x := by decide +kernel
theorem independent : ∀ a : Bool,
    det (mid (true,a)) (mid (true,!a)) = true := by decide +kernel
end Typing
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Typing.frame
#print axioms Typing.braid
#print axioms Typing.on_wall
#print axioms Typing.local_test
#print axioms Typing.left
#print axioms Typing.right
#print axioms Typing.outside
#print axioms Typing.discrepancy
#print axioms Typing.interior
#print axioms Typing.shared
#print axioms Typing.witness
#print axioms Typing.repair
#print axioms Typing.independent
namespace Typing
def first (t : Triple) : Triple := (rho t.1 t.2.1,t.1,t.2.2)
def last (t : Triple) : Triple := (t.1,rho t.2.1 t.2.2,t.2.1)
def middle (t : Triple) := t.2.1
def delta (x y : State) := plus y (turn x y)
def manufacture (t : Triple) : State × State :=
  let h := middle t
  let u := plus h (middle (first t))
  let v := plus h (middle (last t))
  let d := plus h (middle (first (first t)))
  let e := plus h (middle (last (last t)))
  let b := delta v e
  (plus (delta u d) (plus b (delta b d)),plus d (plus e (delta d v)))
def mixed (t : Triple) := (t.1.1 != t.2.1.1) || (t.2.1.1 != t.2.2.1)
theorem extract : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    let z := manufacture t
    (mixed t = true → z.1.1 = true ∧ z.2 = (false,true) ∧ det z.1 z.2 = true) ∧
    (mixed t = false → z = ((false,false),(false,false))) := by
  decide +kernel
theorem word_lifts : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    num (first t) = B12 (num t) ∧ num (last t) = B23 (num t) := by decide +kernel
theorem split (p q a b c d e f : Bool)
    (pos : compare3 ((p,a),(p,b),(!p,c)) ((q,d),(q,e),(q,f)) = true) :
    det (sig ((p,a),(p,b),(!p,c))) (sig ((q,d),(q,e),(q,f))) = true ↔
    norm (⟨port (q,d),port (mid (q,e))⟩ : Excitation Int) = 0 := by
  rw [on_wall]
  revert p q a b c d e f
  decide +kernel
theorem stable : ∀ d e : Bool,
    let x : Triple := ((false,false),(false,false),(true,false))
    let y : Triple := ((true,d),(true,e),(true,true))
    let A : Excitation Int := ⟨neither,both⟩
    let C : Excitation Int := ⟨port (true,d),port (true,e)⟩
    det (sig x) (sig y) = true ↔ resultant A C < 0 := by decide +kernel
end Typing
#print axioms Typing.extract
#print axioms Typing.word_lifts
#print axioms Typing.split
#print axioms Typing.stable
namespace Typing
def cyc (v : Triple) := last (first v)
def h (v : Triple) := cyc (cyc v)
def add3 (x y : Triple) : Triple := (plus x.1 y.1,plus x.2.1 y.2.1,plus x.2.2 y.2.2)
def project (v : Triple) := add3 v (add3 (h v) (h (h v)))
def diag (v : State) : Triple := (v,v,v)
theorem project_formula : ∀ p a q b r c : Bool,
    let v : Triple := ((p,a),(q,b),(r,c))
    project v = diag (mid (sig v)) := by decide +kernel
theorem symmetries : ∀ p a q b r c : Bool,
    let v : Triple := ((p,a),(q,b),(r,c))
    project (first v) = project v ∧ project (last v) = project v ∧
    project (project v) = project v ∧ h (h (h v)) = v := by decide +kernel
def acted (l c : State) (a b : Bool) := plus (if a then l else (false,false)) (if b then c else (false,false))
theorem descended : ∀ p a q b : Bool,
    let l := (p,a)
    let c := (q,b)
    det l c = true →
    ∀ i j : Bool, delta c (acted l c i j) = if i then c else (false,false) := by
  decide +kernel
theorem obstruction : ∀ p a q b : Bool,
    let l := (p,a)
    let c := (q,b)
    c ≠ (false,false) → det l c = false → l = (false,false) ∨ l = c := by
  decide +kernel
theorem cannot_descend (l c : State) (pos : c ≠ (false,false)) (fail : det l c = false)
    (f : State → State) (z : f (false,false) = (false,false)) (k : f c = (false,false)) :
    f l ≠ c := by
  rcases l with ⟨p,a⟩
  rcases c with ⟨q,b⟩
  rcases obstruction p a q b pos fail with u|u
  · rw [u,z]
    exact Ne.symm pos
  · rw [u,k]
    exact Ne.symm pos
end Typing
#print axioms Typing.project_formula
#print axioms Typing.symmetries
#print axioms Typing.descended
#print axioms Typing.obstruction
#print axioms Typing.cannot_descend

namespace Typing
open ObeliskV6.Bridges.ToricDatum
open ObeliskV6.Bridges.LadderSurface
def linking (v : Triple) : State := (v.1.1 ^^ v.2.1.1, v.2.1.1 ^^ v.2.2.1)
theorem link_from_datum : ∀ p a q b : Bool,
    let x := col (p,a)
    let y := col (q,b)
    ((chi (over x) (over y) == 1) = (p ^^ q)) ∧
    ((Bq (Bq (x,y)) != (x,y)) = (p ^^ q)) := by decide +kernel
theorem shared_kernel : ∀ p a q b r c : Bool,
    let t : Triple := ((p,a),(q,b),(r,c))
    let u := cyc (cyc (cyc t))
    (u = t ↔ linking t = (false,false)) ∧
    project (add3 u t) = diag (false,false) := by decide +kernel
theorem link_paths : ∀ p q r : Bool,
    let t : Triple := ((p,false),(q,false),(r,false))
    mixed t = true → ∀ x y : Bool, (x || y) = true →
    (x,y) = linking t ∨ (x,y) = linking (first t) ∨ (x,y) = linking (last t) ∨
    (x,y) = linking (first (last t)) ∨ (x,y) = linking (last (first t)) := by decide +kernel
end Typing
#print axioms Typing.link_from_datum
#print axioms Typing.shared_kernel
#print axioms Typing.link_paths
