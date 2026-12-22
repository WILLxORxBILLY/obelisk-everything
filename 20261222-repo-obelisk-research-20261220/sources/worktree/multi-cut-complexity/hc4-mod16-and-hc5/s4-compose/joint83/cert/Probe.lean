import Obelisk
open Obelisk
namespace Joint83
set_option maxHeartbeats 12000000
set_option maxRecDepth 16000
#print axioms Obelisk.recovery_iff_constant_on_fibres

def odd (t : Nat) : Bool :=
  let t := t ^^^ (t >>> 16)
  let t := t ^^^ (t >>> 8)
  let t := t ^^^ (t >>> 4)
  let t := t ^^^ (t >>> 2)
  (t ^^^ (t >>> 1)) % 2 == 1

def mix (x : List Nat) (a : Nat) : Nat :=
  match x with
  | [] => 0
  | r::xs => (if a % 2 == 1 then r else 0) ^^^ mix xs (a >>> 1)

def black : List Nat := [16843009,33687560,67633696,134480960,270540802,537935876,1077940240,2155905152]
def white : List Nat := [16908802,33620996,67371280,134744192,269488129,539000840,1082138656,2151694400]
def partition (R : List Nat) : Bool :=
  (R.foldl (fun x y => x ||| y) 0 == 4294967295) && (R.sum == 4294967295)
theorem colors : partition black && partition white := by decide
#print axioms colors
def H : List Nat := [4294967062, 4294967081, 4294967113, 4294967174, 4294967137, 4294967186, 4294967188, 4294967144, 4294907647, 4294912511, 4294920703, 4294936319, 4294926847, 4294939391, 4294939903, 4294928639, 4279697407, 4280942591, 4283039743, 4287037439, 4284612607, 4287823871, 4287954943, 4285071359, 385875967, 704643071, 1241513983, 2264924159, 1644167167, 2466250751, 2499805183, 1761607679]
def lane (i : Nat) :=
  (((2^32-1 : Nat) <<< (32*i)) ||| (((2^1024-1 : Nat) / (2^32-1)) <<< i))
def clear (w : Nat) : Nat :=
  (List.range 32).foldl (fun s i =>
    if w.testBit i then s ||| ((2^1024-1) ^^^ lane i) else s) 0
def whiteMasks (m : Nat) :=
  white.foldl (fun s w => s &&& clear (m &&& w)) (2^1024-1)
def coverParity : List Nat → Nat → Nat
  | [], m => whiteMasks m
  | b::bs, m => coverParity bs m ^^^ coverParity bs (m ||| b)
def packed (R : List Nat) := R.foldr (fun r p => r ||| (p <<< 32)) 0
set_option maxHeartbeats 60000000 in
theorem starPairs : coverParity black 0 = packed H := by decide +kernel
#print axioms starPairs
theorem involution :
  H.map (mix H) = (List.range 32).map (fun i => (1 : Nat) <<< i) := by decide +kernel
#print axioms involution
def axes : List Nat := [43690,52428,61680,65280]
def kill (v : List Nat) (y j witness : Nat) : Bool :=
  let p := y ^^^ mix v j
  if axes.any (fun r => odd (r &&& p)) then true else
    let u := mix axes witness
    u != 0 && witness < 16 && v.all (fun x =>
      !(odd (x &&& u)) && !(odd (p &&& x &&& u)))
def whole (a b c d e f : Nat) (ws : List Nat) :=
  let raw := axes ++ [0,0]
  let h := mix raw a &&& mix raw b
  let g := mix (raw ++ [h]) c &&& mix (raw ++ [h]) d
  let z := mix (raw ++ [h,g]) e &&& mix (raw ++ [h,g]) f
  ws.length == 128 &&
    ((List.range 128).zip ws).all (fun v => kill (65535::(axes ++ [h,g])) z v.1 v.2)

theorem incompatible {X Y : Type} (read : X → Y → Bool) (zero : X)
    (sep : ∀ u, (∀ z, read u z = false) → u = zero)
    (u : X) (nz : u ≠ zero) (silent : ∀ z, read u z = false) : False :=
  nz (sep u silent)
#print axioms incompatible

theorem vanishing {X : Type} (pair : X → Bool)
    (add : X → X → X) (lin : ∀ x y, pair (add x y) = (pair x ^^ pair y))
    (a b : X) (A : pair a = false) (B : pair b = false) : pair (add a b) = false := by
  rw [lin,A,B]
  rfl
#print axioms vanishing
theorem pattern40 : whole 1 2 4 67 8 199 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] := by decide +kernel
#print axioms pattern40
theorem pattern41 : whole 1 2 4 67 8 198 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] := by decide +kernel
#print axioms pattern41
theorem pattern48 : whole 1 2 4 67 72 199 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] := by decide +kernel
#print axioms pattern48
theorem pattern49 : whole 1 2 4 67 72 198 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] := by decide +kernel
#print axioms pattern49
theorem pattern162 : whole 1 2 68 8 67 204 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 3, 3, 3, 3, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3, 3, 3, 3, 2, 2, 1, 1, 1, 1, 3, 3, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3, 3, 3, 3, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3, 3] := by decide +kernel
#print axioms pattern162
theorem pattern163 : whole 1 2 68 8 67 205 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 3, 3, 2, 2, 2, 2, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 2, 2, 2, 2, 3, 3, 1, 1, 1, 1, 2, 2, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 2, 2, 2, 2, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 3, 3, 2, 2] := by decide +kernel
#print axioms pattern163
theorem pattern182 : whole 1 2 68 8 7 204 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 3, 3, 3, 3, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3, 3, 3, 3, 2, 2, 1, 1, 1, 1, 3, 3, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3, 3, 3, 3, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3, 3] := by decide +kernel
#print axioms pattern182
theorem pattern197 : whole 1 2 68 8 75 204 [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 3, 3, 3, 3, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3, 3, 3, 3, 2, 2, 1, 1, 1, 1, 3, 3, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3, 3, 3, 3, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3, 3] := by decide +kernel
#print axioms pattern197
theorem face :
    [false,false,true,true].foldr Bool.xor false = false ∧
    [false,true,false,true].foldr Bool.xor false = false ∧
    ([(false,false),(false,true),(true,false),(true,true)].map
     (fun z => BinarySign.crossing z.1 z.2)).foldr Bool.xor false = true := by
  simp only [BinarySign.crossing_eq_and]
  decide
#print axioms face

def rec0 (_ : Bool) := (0 : Nat)
theorem lostBit : ¬ ∃ d : {r // ∃ x, rec0 x = r} → Bool,
    ∀ x, d ⟨rec0 x,x,rfl⟩ = x := by
  intro hd
  exact Bool.false_ne_true ((recovery_iff_constant_on_fibres rec0 id).mp hd false true rfl)
#print axioms lostBit
theorem oneBit (x : Bool) : (rec0 x,x).2 = x := rfl
#print axioms oneBit
def edge (i : Nat) (j : Nat) : Prop := i = j
theorem allFuture (s t : Nat → Prop) :
    ObeliskSearch.SameFuture edge s t ↔ (∀ i, s i ↔ t i) := by
  have irr : ObeliskSearch.Irredundant edge := by
    intro i j ne
    exact ⟨j, rfl, ne⟩
  rw [ObeliskSearch.memory_iff irr]
  simp [ObeliskSearch.Hit, edge]
#print axioms allFuture
def sign (b : Bool) : Int := if b then -1 else 1
theorem characterSum (base a b c d : Bool) :
    (sign base * (1 + sign a) * (1 + sign b) * (1 + sign c) *
      (1 + sign d)) % 16 = 0 := by
  revert base a b c d
  decide
#print axioms characterSum

theorem fourthDigit (a b c d : Bool) :
    -((sign a - 1) * (sign b - 1) * (sign c - 1) * (sign d - 1)) =
    (if a && b && c && d then (-16 : Int) else 0) := by
  revert a b c d
  decide
#print axioms fourthDigit
theorem digitRecovers (n : Int) : (-16 * n) % 32 = 16 * (n % 2) := by
  omega
#print axioms digitRecovers
end Joint83
