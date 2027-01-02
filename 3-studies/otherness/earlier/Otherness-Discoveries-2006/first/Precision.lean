import Persistent
import Mathlib.Data.Nat.ModEq

/-! Exact integer readouts and backup costs on eight rational multiples
of pi, seven observation times, with nine bins per wire. -/
set_option autoImplicit false
namespace ExchangeMemory.Persistent.Precision
open Finset
abbrev Start := Fin 8
abbrev Time := Fin 7
abbrev Signature := ℕ × ℕ × ℕ × ℕ
def D : ℕ := 2779530283277761

def start (i : Start) : ℕ :=
  match i.val with
  | 0 => 938525771385702
  | 1 => 972412021026704
  | 2 => 1007145558470145
  | 3 => 1041889556256827
  | 4 => 1042318494501108
  | 5 => 1008008601352550
  | 6 => 973269833742351
  | _ => 938091470606255

def time (j : Time) : ℕ := 2 + 4*j.val

/-- The sign of (-3)^n is included before modular reduction. -/
def signedStart (n : ℕ) (x : Start) : ℕ :=
  if n % 2 = 0 then start x else D - start x

def exactWire (n : ℕ) (x : Start) : ℕ := (3^n * signedStart n x) % D

/-- All wires expressed in units of pi/(2D), before reduction. -/
def raw (j : Time) (x : Start) : Signature :=
  let v := 2 * exactWire (time j) x
  (v, v+D, 2*D-v, 3*D-v)

def bin (z : ℕ) : ℕ := (9 * (z % (2*D))) / (2*D)
def bins (j : Time) (x : Start) : Signature :=
  let (a,b,c,d) := raw j x
  (bin a,bin b,bin c,bin d)

/-- Distance to either adjacent boundary strictly exceeds 1/18 bin. -/
def margin (z : ℕ) : Prop :=
  let f := (9 * (z % (2*D))) % (2*D)
  2*D < 18*f ∧ 18*f < 17*(2*D)

instance (z) : Decidable (margin z) := by unfold margin; infer_instance

def pairBin (j : Time) (x : Start) : ℕ :=
  if x.val = 7 then 0 else min ((x.val + 7 - j.val) % 7) ((j.val + 7 - x.val) % 7)

def expected (k : ℕ) : Signature := (k,k+4,8-k,4-k)

theorem starts :
    D = (3^33 - 1) / 2 ∧ (∀ x, 0 < start x ∧ start x < D) ∧
    (∀ x y, start x = start y → x = y) ∧
    (∀ j, time j % 2 = 0) ∧ (∀ j k, time j = time k → j = k) := by decide +kernel

theorem readings : ∀ j x, bins j x = expected (pairBin j x) := by decide +kernel

theorem margins : ∀ j x,
    margin (raw j x).1 ∧ margin (raw j x).2.1 ∧
    margin (raw j x).2.2.1 ∧ margin (raw j x).2.2.2 := by decide +kernel

theorem same_bin (j : Time) (x y : Start) :
    bins j x = bins j y ↔ pairBin j x = pairBin j y := by
  rw [readings,readings]
  exact ⟨fun h => congrArg Prod.fst h, congrArg expected⟩

def side (j : Time) (x : Start) : Fin 2 :=
  if x.val = 7 then 1 else if (x.val + 7 - j.val) % 7 < 4 then 0 else 1

theorem classes :
    (∀ j, ∀ x y, pairBin j x = pairBin j y → side j x = side j y → x = y) ∧
    (∀ j x, ∃ y, y ≠ x ∧ pairBin j x = pairBin j y) ∧
    (∀ x y, x ≠ y → ∃ j, pairBin j x = pairBin j y ∧
        ∀ k, pairBin k x = pairBin k y → k = j) := by decide +kernel

#check Nat.ModEq.cancel_left_of_coprime
#check Nat.Coprime.pow_right

end ExchangeMemory.Persistent.Precision
