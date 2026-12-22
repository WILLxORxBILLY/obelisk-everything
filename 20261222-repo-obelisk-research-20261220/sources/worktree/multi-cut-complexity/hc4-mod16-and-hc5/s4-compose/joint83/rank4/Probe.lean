import Obelisk
open Obelisk
namespace FibreFour
#print axioms Obelisk.recovery_iff_constant_on_fibres
set_option maxHeartbeats 10000000
set_option maxRecDepth 12000
theorem update (a b r : Bool) :
    (a && (BinarySign.crossing a b ^^ r)) = (a && (b ^^ r)) := by
  rw [BinarySign.crossing_eq_and]
  cases a <;> cases b <;> cases r <;> decide
#print axioms update
theorem repeated (a b c r : Bool) :
    ((a && b) && c && (r ^^ (a && b))) =
    (c && (r ^^ true) && (r ^^ (a && b))) := by
  revert a b c r
  decide
#print axioms repeated
def par (x : Nat) : Nat :=
  let x := x ^^^ (x >>> 16)
  let x := x ^^^ (x >>> 8)
  let x := x ^^^ (x >>> 4)
  let x := x ^^^ (x >>> 2)
  (x ^^^ (x >>> 1)) &&& 1
def add (bs : List Nat) (x : Nat) : List Nat :=
  let r := bs.foldl (fun a b => min a (a ^^^ b)) x
  if r = 0 then bs else bs ++ [r]
def piv (R : List Nat) := (R.foldl add []).length

def H : List Nat := [4294967062, 4294967081, 4294967113, 4294967174, 4294967137, 4294967186, 4294967188, 4294967144, 4294907647, 4294912511, 4294920703, 4294936319, 4294926847, 4294939391, 4294939903, 4294928639, 4279697407, 4280942591, 4283039743, 4287037439, 4284612607, 4287823871, 4287954943, 4285071359, 385875967, 704643071, 1241513983, 2264924159, 1644167167, 2466250751, 2499805183, 1761607679]
def H0 : List Nat := [5728, 2788, 8938, 8820, 10536, 2335, 2319, 6, 7280, 2063, 257, 13170, 2305, 2076, 32768, 16384, 131072, 65536, 524288, 262144, 2097152, 1048576, 8388608, 4194304, 33554432, 16777216, 134217728, 67108864, 536870912, 268435456, 2147483648, 1073741824]
def L : List Nat := [1, 32, 35, 11, 49, 4, 101, 133, 445, 668, 1754, 2933, 5788, 8498, 27291, 37018, 115709, 181245, 443389, 1164285, 2278397, 639997, 5817341, 10798077, 29606909, 46384125, 113492989, 298042365, 583255037, 163824637, 1489224701, 2764293117]
def X : List Nat := [4294967062, 4294967158, 18108, 4294956964, 4294939009, 4294967270, 18140, 4294956973, 18088, 4294949322, 10459, 30713, 41415, 40273, 238, 0, 0, 4294912721, 4294907917, 62418, 4294938904, 0, 52416, 4294949178, 0, 4294949332]
def lin (l : List Nat) (x : Nat) : Nat :=
  ((l.foldl (fun (p : Nat × Nat) r =>
    (p.1 >>> 1, p.2 ^^^ (r * (p.1 &&& 1)))) (x,0)).2)
def applyRows (l : List Nat) (x : Nat) : Nat :=
  l.foldr (fun r y => (y <<< 1) ||| par (r &&& x)) 0
theorem exactH : L.map (fun x => applyRows L (lin H0 x)) = H := by decide +kernel
#print axioms exactH
theorem dimensions : piv H = 32 ∧ piv X = 12 ∧ piv L = 32 := by decide +kernel
#print axioms dimensions

def response : List Nat := [2720, 18624, 16624, 19200, 37352, 56516, 7179, 13794, 29358, 57202, 44927, 53649, 44037, 15632]
def mass : Nat := 19441
def raw : List Nat := [43690, 52428, 61680, 65280]
def selected : List Nat := [43690, 52428, 30840, 65280, 4590, 43730]
def masks : List Nat := [1, 2, 4, 5, 6, 8, 9, 10, 16, 17, 18, 20, 21, 22, 24, 25, 26, 32, 33, 34, 36, 37, 38, 40, 41, 42]
def centered : List Nat := selected.map (fun r => r ^^^ (65535 * par (r &&& mass)))
def obs (m : Nat) : Nat :=
  (centered.foldl (fun (p : Nat × Nat) r =>
    (p.1 >>> 1, if p.1 &&& 1 == 1 then p.2 &&& r else p.2)) (m,65535)).2
def shift : Nat := 3860
def profile (u : Nat) : Nat :=
  let y := applyRows response u ^^^ (shift * par (u &&& mass))
  applyRows L y
theorem anova : masks.map (fun m => profile (obs m)) = X := by decide +kernel
#print axioms anova
end FibreFour
namespace FibreFour
set_option maxHeartbeats 50000000
set_option maxRecDepth 12000
def ones : Nat := (1 <<< 16384) - 1
def raw14 (j : Nat) := (ones / ((1 <<< (1 <<< j)) + 1)) <<< (1 <<< j)
def y0 : Nat := ((raw14 0)) &&& ((raw14 1))
def y1 : Nat := ((raw14 2) ^^^ y0) &&& ((raw14 3))
def y2 : Nat := ((raw14 0) ^^^ (raw14 1) ^^^ (raw14 3) ^^^ y0) &&& ((raw14 0) ^^^ (raw14 2) ^^^ y0 ^^^ y1)
def y3 : Nat := ((raw14 1) ^^^ y0 ^^^ y1 ^^^ (raw14 4) ^^^ (raw14 6) ^^^ (raw14 7) ^^^ (raw14 8) ^^^ (raw14 13)) &&& (y0 ^^^ (raw14 4) ^^^ (raw14 6) ^^^ (raw14 7) ^^^ (raw14 8) ^^^ (raw14 9) ^^^ (raw14 11))
def y4 : Nat := ((raw14 2) ^^^ y1 ^^^ (raw14 5) ^^^ (raw14 6) ^^^ (raw14 8) ^^^ (raw14 10) ^^^ (raw14 11) ^^^ (raw14 12) ^^^ (raw14 13) ^^^ y2) &&& ((raw14 0) ^^^ (raw14 2) ^^^ (raw14 3) ^^^ y1 ^^^ (raw14 5) ^^^ (raw14 6) ^^^ (raw14 7) ^^^ (raw14 9) ^^^ (raw14 11) ^^^ (raw14 12) ^^^ y2)
def y5 : Nat := ((raw14 0) ^^^ (raw14 1) ^^^ (raw14 3) ^^^ y1 ^^^ (raw14 6) ^^^ (raw14 11) ^^^ (raw14 13) ^^^ y4) &&& ((raw14 1) ^^^ (raw14 2) ^^^ (raw14 3) ^^^ y1 ^^^ (raw14 5) ^^^ (raw14 9) ^^^ (raw14 11) ^^^ (raw14 12) ^^^ (raw14 13) ^^^ y3)
def y6 : Nat := ((raw14 0) ^^^ (raw14 2) ^^^ (raw14 3) ^^^ y1 ^^^ (raw14 4) ^^^ (raw14 5) ^^^ (raw14 8) ^^^ (raw14 10) ^^^ (raw14 13) ^^^ y2 ^^^ y4) &&& ((raw14 0) ^^^ y1 ^^^ (raw14 5) ^^^ (raw14 6) ^^^ (raw14 7) ^^^ (raw14 9) ^^^ (raw14 10) ^^^ (raw14 12) ^^^ y4 ^^^ y5)
def y7 : Nat := ((raw14 1) ^^^ (raw14 2) ^^^ y0 ^^^ (raw14 4) ^^^ (raw14 5) ^^^ (raw14 6) ^^^ (raw14 9) ^^^ (raw14 13) ^^^ y4 ^^^ y6) &&& ((raw14 2) ^^^ (raw14 4) ^^^ (raw14 5) ^^^ (raw14 8) ^^^ (raw14 9) ^^^ (raw14 10) ^^^ (raw14 11) ^^^ (raw14 13) ^^^ y6)
def y8 : Nat := ((raw14 0) ^^^ y0 ^^^ y1 ^^^ (raw14 4) ^^^ (raw14 6) ^^^ (raw14 7) ^^^ (raw14 8) ^^^ (raw14 12) ^^^ (raw14 13) ^^^ y4 ^^^ y5 ^^^ y6) &&& ((raw14 0) ^^^ (raw14 1) ^^^ (raw14 2) ^^^ (raw14 5) ^^^ (raw14 7) ^^^ (raw14 8) ^^^ (raw14 10) ^^^ y2 ^^^ y4 ^^^ y6 ^^^ y7)
def y9 : Nat := ((raw14 0) ^^^ (raw14 3) ^^^ y0 ^^^ y1 ^^^ (raw14 4) ^^^ (raw14 6) ^^^ (raw14 8) ^^^ (raw14 12) ^^^ (raw14 13) ^^^ y6 ^^^ y8) &&& ((raw14 2) ^^^ (raw14 3) ^^^ y1 ^^^ (raw14 4) ^^^ (raw14 5) ^^^ (raw14 10) ^^^ (raw14 11) ^^^ (raw14 12) ^^^ (raw14 13) ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y6 ^^^ y8)
def y10 : Nat := ((raw14 0) ^^^ (raw14 3) ^^^ (raw14 4) ^^^ (raw14 8) ^^^ (raw14 9) ^^^ (raw14 11) ^^^ (raw14 12) ^^^ (raw14 13) ^^^ y4 ^^^ y6 ^^^ y8 ^^^ y9) &&& ((raw14 0) ^^^ (raw14 3) ^^^ y0 ^^^ y1 ^^^ (raw14 8) ^^^ (raw14 11) ^^^ (raw14 13) ^^^ y2 ^^^ y3 ^^^ y5 ^^^ y7)
def y11 : Nat := ((raw14 1) ^^^ (raw14 3) ^^^ y1 ^^^ (raw14 4) ^^^ (raw14 7) ^^^ (raw14 8) ^^^ (raw14 9) ^^^ (raw14 12) ^^^ (raw14 13) ^^^ y3 ^^^ y6) &&& ((raw14 0) ^^^ (raw14 5) ^^^ (raw14 7) ^^^ (raw14 9) ^^^ (raw14 10) ^^^ (raw14 11) ^^^ y3 ^^^ y4 ^^^ y7 ^^^ y8 ^^^ y9 ^^^ y10)
def y12 : Nat := (y0 ^^^ y1 ^^^ (raw14 4) ^^^ (raw14 5) ^^^ (raw14 6) ^^^ (raw14 12) ^^^ (raw14 13) ^^^ y3 ^^^ y4 ^^^ y6 ^^^ y8 ^^^ y10 ^^^ y11) &&& ((raw14 0) ^^^ y0 ^^^ y1 ^^^ (raw14 5) ^^^ (raw14 8) ^^^ (raw14 12) ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y6 ^^^ y8 ^^^ y11)
def truth : Nat := ((raw14 0) ^^^ y1 ^^^ (raw14 4) ^^^ (raw14 5) ^^^ (raw14 6) ^^^ (raw14 7) ^^^ (raw14 8) ^^^ (raw14 9) ^^^ (raw14 11) ^^^ (raw14 12) ^^^ (raw14 13) ^^^ y3 ^^^ y5 ^^^ y9 ^^^ y10 ^^^ y12)
def fold14 (x : Nat) : Nat :=
  let x := x ^^^ (x >>> 8192)
  let x := x ^^^ (x >>> 4096)
  let x := x ^^^ (x >>> 2048)
  let x := x ^^^ (x >>> 1024)
  let x := x ^^^ (x >>> 512)
  let x := x ^^^ (x >>> 256)
  let x := x ^^^ (x >>> 128)
  let x := x ^^^ (x >>> 64)
  let x := x ^^^ (x >>> 32)
  let x := x ^^^ (x >>> 16)
  x &&& 65535
theorem projected : fold14 truth = mass ∧
    (List.range 14).map (fun i => fold14 (truth &&& raw14 i)) = response := by decide +kernel
#print axioms projected
end FibreFour
namespace FibreFour
set_option maxHeartbeats 50000000
set_option maxRecDepth 12000
def cen (i : Nat) := raw14 i ^^^ (ones * ((shift >>> i) &&& 1))
def HM (i : Nat) :=
  (List.range 14).foldr
    (fun j r => (r <<< 1) ||| par (fold14 (truth &&& cen i &&& cen j))) 0
theorem pairMoments : ((List.range 14).map HM) ++
    ((List.range 18).map (fun i => 1 <<< ((14+i) ^^^ 1))) = H0 := by decide +kernel
#print axioms pairMoments
theorem center : (List.range 14).all (fun i => par (fold14 (truth &&& cen i)) == 0) = true ∧
    par mass = 1 := by decide +kernel
#print axioms center
end FibreFour
namespace FibreFour
def twinX : List Nat := [4294967062, 96, 3742, 4294967282, 4294915049, 4294967186, 19212, 35181, 144, 228, 4294914953, 4294954632, 0, 0, 24665, 35253, 9695, 25559, 35153, 59214, 4294963564, 0, 16356, 4294947998, 0, 18072]
theorem twinRank : piv twinX = 11 := by decide +kernel
#print axioms twinRank
def record (_ : Bool) := H
def full (x : Bool) := if piv (if x then X else twinX) = 12 then true else false
theorem collision : ¬ ∃ d : {r // ∃ x, record x = r} → Bool,
    ∀ x, d ⟨record x,x,rfl⟩ = full x := by
  intro h
  have e := (recovery_iff_constant_on_fibres record full).mp h false true rfl
  have l : full false = false := by simp [full,twinRank]
  have r : full true = true := by simp [full,dimensions.2.1]
  exact Bool.false_ne_true (l.symm.trans (e.trans r))
#print axioms collision
theorem repair (x : Bool) : (record x,full x).2 = full x := rfl
#print axioms repair
end FibreFour
