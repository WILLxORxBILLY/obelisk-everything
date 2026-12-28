import Obelisk
open Obelisk
namespace DeficientRadical
set_option maxHeartbeats 6000000
set_option maxRecDepth 12000
#print axioms Obelisk.recovery_iff_constant_on_fibres
def A : List Nat := [24,12,18,3,5]
def B (good : Bool) : List Nat := if good then [20,20,3,0,3] else [12,0,1,1,0]
def vrank (R : List Nat) : Nat :=
  (R.foldl (fun (bs : List Nat) x =>
    let y := bs.foldl (fun a b => min a (a ^^^ b)) x
    if y = 0 then bs else bs ++ [y]) []).length
def masks (g : Bool) := [A, B g, List.zipWith (fun x y => x ^^^ y) A (B g)]
def record (g : Bool) := (masks g).map (fun M => (vrank M, vrank (M.take 2)))
theorem same : record false = [(4,2),(2,1),(4,2)] ∧ record true = record false := by decide
#print axioms same
def localV (g : Bool) := vrank (A.take 2 ++ (B g).take 2)
def localH (g : Bool) := vrank (List.zipWith (fun x y => x ||| (y <<< 5)) (A.take 2) ((B g).take 2))
def whole (g : Bool) := vrank (A ++ B g)
theorem gap : (whole false,localV false,localH false) = (5,2,2) ∧
    (whole true,localV true,localH true) = (4,2,2) := by decide
#print axioms gap
def bit (m : Nat) := (m % 2 == 1)
def par (x : Nat) :=
  let x := x ^^^ (x >>> 16)
  let x := x ^^^ (x >>> 8)
  let x := x ^^^ (x >>> 4)
  let x := x ^^^ (x >>> 2)
  bit (x ^^^ (x >>> 1))
def ev (M : List Nat) (u v : Nat) : Bool :=
  (M.zipIdx).foldl (fun t p => t ^^ BinarySign.crossing (u.testBit p.2) (par (v &&& p.1))) false
theorem rowBit (x y : Bool) : BinarySign.crossing x y = (x && y) :=
  BinarySign.crossing_eq_and x y
#print axioms rowBit
def lifts (j : Nat) := [4 + j % 4, 8 + (j / 4) % 4, 16 + (j / 16) % 4]
def passes (g : Bool) (j : Nat) :=
  [A, B g].all (fun M => (lifts j).all (fun u => (lifts j).all (fun v => !(ev M u v))))
def target (g : Bool) := (List.range 64).any (passes g)
theorem bad : target false = false := by decide +kernel
#print axioms bad
theorem good : target true = true ∧ passes true 48 = true ∧ lifts 48 = [4,8,19] := by decide +kernel
#print axioms good
theorem noDecoder : ¬ ∃ d : {r // ∃ g, record g = r} → Bool,
    ∀ g, d ⟨record g,g,rfl⟩ = target g := by
  intro h
  have hh := (recovery_iff_constant_on_fibres record target).mp h true false same.2
  rw [good.1,bad] at hh
  contradiction
#print axioms noDecoder
def repair (g : Bool) := whole g == 4
theorem decoder (g : Bool) : repair g = target g := by
  cases g
  · rw [bad]; decide
  · rw [good.1]; decide
#print axioms decoder
def edge (_ : Unit) (p : Bool) : Prop := target p = true
theorem future (s t : Bool → Prop) :
    ObeliskSearch.SameFuture edge s t ↔ (s true ↔ t true) := by
  have irr : ObeliskSearch.Irredundant edge := by
    intro i j ne
    exact (ne (Subsingleton.elim i j)).elim
  rw [ObeliskSearch.memory_iff irr]
  have eq : ∀ p, target p = p := by
    intro p
    cases p
    · exact bad
    · exact good.1
  simp [ObeliskSearch.Hit, edge, eq]
#print axioms future
def radical : List Nat := [2113537, 12599308, 12599344, 2113664, 16896, 14699520, 14708736, 12779520, 2359296, 1107296256]
def stacked : List Nat := [4294967062, 126, 55017, 27625, 1724933865, 7143657, 83918848, 134217728, 256, 268438528, 16780288, 536870912, 12544, 3119615, 3072, 1051648, 527360, 199682, 48, 14, 2, 13634624]
def altered : List Nat := [4294967062, 126, 55017, 27625, 1724933865, 7143657, 83918848, 134217728, 256, 268438528, 16780288, 536870912, 12544, 3119615, 3072, 1051648, 527360, 199682, 48, 14, 2, 13828162]
theorem commonTable : vrank radical = 10 ∧ vrank stacked = 22 ∧ vrank altered = 22 ∧
    radical.all (fun x => (stacked ++ altered).all (fun y => !(par (x &&& y)))) = true := by decide +kernel
#print axioms commonTable
end DeficientRadical
