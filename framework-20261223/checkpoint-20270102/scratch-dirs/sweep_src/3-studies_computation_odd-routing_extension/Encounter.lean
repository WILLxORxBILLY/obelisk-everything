import Sensors
namespace Continuing
open Compatibility
open Moving (active axis compose Good Legal Pure)
open ObeliskV6.Bridges.QuaternionFourClass (G gmul)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 60000000
set_option maxRecDepth 8000

-- u and v are never targets in the eight writes. a and b start vacant.
def applyAt (k : Bool) (f : Law) (x u v : G) := compose k x (f u v)
def can (k : Bool) (f : Law) (x u v : G) :=
  active u v && (axis (applyAt k f x u v) != 0 || applyAt k f x u v == 0)
def first (k : Bool) (f : Law) (u v : G) :=
  applyAt k f (f u v) u (f v u)
def retires (k : Bool) (f : Law) (u v : G) :=
  can k f (f v u) v (first k f u v)
def original (k : Bool) (f : Law) (u v : G) :=
  can k f v (f v u) (first k f u v)

theorem crossed : ∀ u v, active u v → ∀ k r,
    first k (compose r) u v = (if k == r then minus u else u) ∧
    retires k (compose r) u v = (k == r) ∧
    original k (compose r) u v = !(k == r) ∧
    applyAt k (compose r) (compose r v u) v (first k (compose r) u v) =
      (if k == r then 0 else 4) ∧
    applyAt k (compose r) v (compose r v u) (first k (compose r) u v) =
      (if k == r then 4 else 0) := by decide +kernel

def cleanTest (k r : Bool) (u v : G) :=
  let put := applyAt k (compose r)
  let ok := can k (compose r)
  let a := put 0 u v
  let b := put 0 v u
  let c := put a u b
  let d := put c u b
  let e := put b v d
  let j := put e v d
  ok 0 u v && ok 0 v u && ok a u b && ok c u b && ok b v d && ok e v d &&
  ok d u v && ok j v u && (put d u v == 0) && (put j v u == 0) &&
  (c == first k (compose r) u v) && (a == compose r u v) && (b == compose r v u) &&
  (ok d u e == (k == r)) && (ok u d e == !(k == r))

theorem restored : ∀ u v, active u v → ∀ k r, cleanTest k r u v = true := by decide +kernel

theorem restrictTest {f : Law} {r : Bool} (m : Matches f r)
    (u v : G) (h : active u v) (k : Bool) :
    retires k f u v = (k == r) ∧ original k f u v = !(k == r) := by
  have tab : ∀ x y, active x y → ∀ i j,
      active y x ∧ active x (compose i y x) ∧ active y (first j (compose i) x y) ∧
      active (compose i y x) (first j (compose i) x y) := by decide +kernel
  obtain ⟨a,b,c,d⟩ := tab u v h r k
  have e : first k f u v = first k (compose r) u v := by
    unfold first applyAt
    rw [m u v h,m v u a,m _ _ b]
  have t := crossed u v h k r
  unfold retires original
  rw [e,m v u a]
  unfold can applyAt
  rw [m _ _ c,m _ _ d]
  exact ⟨t.2.1,t.2.2.1⟩

-- The same single local condition, for any active seed, determines all
-- active pairs. This does not ask the device to read a central sign.
theorem order {f : Law} (l : Legal f) (p : Pure f) (g : Good f)
    (u v : G) (h : active u v) (k : Bool) :
    retires k f u v = true ↔ Matches f k := by
  constructor
  · intro e
    obtain ⟨r,a⟩ := (Moving.uniform l p).mp g
    rw [(restrictTest a u v h k).1] at e
    have t : k = r := eq_of_beq e
    rw [t];exact a
  · intro m
    rw [(restrictTest m u v h k).1];simp

theorem roleMeaning {f : Law} (l : Legal f) (p : Pure f) (g : Good f)
    (u v : G) (h : active u v) :
    (retires true f u v = true ↔ Returns f) ∧
    (retires true f u v = true ↔ SameCut f bundle) := by
  rw [order l p g u v h true,allLoops l p g,grouping l p g]
  exact ⟨Iff.rfl,Iff.rfl⟩
