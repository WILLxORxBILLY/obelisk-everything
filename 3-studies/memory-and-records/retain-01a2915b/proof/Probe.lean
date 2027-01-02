import Obelisk
open ObeliskV6.Bridges.FourStates
open ObeliskV6.Bridges.ToricDatum (over)
open ObeliskV6.Bridges.LadderSurface (chi)
open Obelisk.Readings.PortRecovery (square square_law wireOf)
namespace Socket
set_option maxHeartbeats 10000000
set_option maxRecDepth 100000
def rail : Nat → S
  | 0 => isS
  | 1 => neitherS
  | 2 => isNotS
  | _ => bothS
abbrev PairN := Nat × Nat
abbrev P := Nat × Nat × Nat
def crossing (p : PairN) := Bq (Bq p)
def total (p : PairN) := fuse (rail p.1) (rail p.2)
def joinBit (p : PairN) := (total p).2
def lead (p : PairN) := (rail p.2).2
def delta (p : PairN) := lead p && joinBit p
theorem actualSquare (p : PairN) (s r : Bool) :
    square (wireOf (joinBit p)) (lead p,s) (lead p,r) ↔ r = (s ^^ delta p) := by
  rw [square_law]
  unfold delta
  cases lead p <;> cases joinBit p <;> cases s <;> cases r <;> decide
theorem invariant : pairs4.all (fun p =>
    (total (crossing p) == total p) &&
    ((crossing p != p) == (chi (over p.1) (over p.2) == 1))) = true := by decide +kernel
def code (x : Bool) := 2*x.toNat
def sector (x y : Bool) : P := (code x, 1+code (x ^^ y), code y)
abbrev State := P × Bool
def F (a : State) : State :=
  let (x,m,y) := a.1
  let d := crossing (x,m)
  ((d.1,d.2,y), a.2 ^^ delta (x,m))
def C (a : State) : State :=
  let (x,m,y) := a.1
  let d := crossing (m,y)
  ((x,d.1,d.2), a.2 ^^ delta (m,y))
theorem cells : ∀ x y s : Bool,
    F (sector x y,s) = (sector (!x) y,s ^^ (y && !x)) ∧
    C (sector x y,s) = (sector x (!y),s ^^ (x && y)) := by decide +kernel
def probe (a : State) := (a.2,(F (F a)).2,(C (C a)).2)
def recover (p : Bool × Bool × Bool) : State :=
  (sector (p.1 ^^ p.2.2) (p.1 ^^ p.2.1),p.1)
theorem all_live : ∀ x y s : Bool, recover (probe (sector x y,s)) = (sector x y,s) := by
  decide +kernel
def inner (w : State) := F (F (F (C (C (C (F (C w)))))))
def nested (w : State) := inner (C (C (C (inner (C w)))))
theorem hidden : ∀ x y s : Bool, nested (sector x y,s) = (sector x y,!s) := by decide +kernel
def forget (w : State) := w.1
theorem collision : ¬ (∃ f : {p // ∃ w, forget w = p} → Bool, ∀ w, f ⟨forget w,w,rfl⟩ = w.2) := by
  intro k
  have z := (Obelisk.recovery_iff_constant_on_fibres forget Prod.snd).mp k
    (sector false false,false) (nested (sector false false,false)) rfl
  exact (by decide : false ≠ true) z
def check (a : State) :=
  let (x,m,y) := a.1
  let h := chi (over x) (over m) == 1
  let k := chi (over m) (over y) == 1
  nested a == (a.1, a.2 ^^ (h && k))
theorem linkingProduct : L4.all (fun x => L4.all fun m => L4.all fun y =>
   check ((x,m,y),false) && check ((x,m,y),true)) = true := by decide +kernel
#print axioms actualSquare
#print axioms invariant
#print axioms cells
#print axioms all_live
#print axioms hidden
#print axioms collision
#print axioms linkingProduct
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.SharedPorts.cross_distinctions
#print axioms Obelisk.Readings.Dynamics.Closure.ising_stochastic
end Socket

namespace Socket
open Obelisk.ExteriorField Obelisk.Distinctions Obelisk.SharedPorts
def pairOf (i : Nat) : Excitation Rat := if i%2 = 0 then isPair else bothPair
def inside (a b : Excitation Rat) : Prop :=
  0 < 4 * crossA a b * crossC a b - crossH a b * crossH a b
theorem interior (x y : Fin 4) :
    inside (pairOf x.val) (pairOf y.val) ↔ chi (over x.val) (over y.val) = 1 := by
  rw [inside, cross_interior_iff]
  exact (by decide +kernel : ∀ i j : Fin 4, resultant (pairOf i.val) (pairOf j.val) < 0 ↔
    chi (over i.val) (over j.val) = 1) x y
theorem noCommon (a b : Excitation Rat) (h : Shares a b) : ¬ inside a b := by
  unfold inside
  rw [(cross_boundary_iff a b).mpr h]
  decide
def oriented (p : PairN) := (p.1 % 2 == 0) && delta p
def FF (a : State) : State :=
  let (x,m,y) := a.1
  let d := crossing (x,m)
  ((d.1,d.2,y), a.2 ^^ oriented (x,m))
def CC (a : State) : State :=
  let (x,m,y) := a.1
  let d := crossing (m,y)
  ((x,d.1,d.2), a.2 ^^ oriented (m,y))
def ll (w : State) := FF (FF (FF (CC (CC (CC (FF (CC w)))))))
def tag (w : State) := ll (CC (CC (CC (ll (CC w)))))
def other (w : State) := ll (FF (FF (FF (ll (FF w)))))
theorem split : ∀ i j k : Fin 4, ∀ s : Bool,
    let a : State := ((i.val,j.val,k.val),s)
    (other a).2 = (s ^^ (i.val%2 == 0 && j.val%2 == 1 && k.val%2 == 0)) ∧
    (tag a).2 = (s ^^ (i.val%2 == 1 && j.val%2 == 0 && k.val%2 == 1)) := by
  decide +kernel
#print axioms interior
#print axioms noCommon
#print axioms split
end Socket
