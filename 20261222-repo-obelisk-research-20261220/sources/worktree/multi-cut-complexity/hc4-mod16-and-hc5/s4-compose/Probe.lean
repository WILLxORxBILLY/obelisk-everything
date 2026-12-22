import Obelisk
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
open Obelisk Finset
namespace Compose
#print axioms Obelisk.recovery_iff_constant_on_fibres
theorem paid (x y : Bool) : BinarySign.crossing x y = (x && y) :=
  BinarySign.crossing_eq_and x y
#print axioms paid
theorem noRecovery {X R Y : Type} (read : X → R) (target : X → Y)
    (a b : X) (same : read a = read b) (diff : target a ≠ target b) :
    ¬ ∃ d : {r // ∃ x, read x = r} → Y, ∀ x, d ⟨read x,x,rfl⟩ = target x :=
  fun hd => diff ((recovery_iff_constant_on_fibres read target).mp hd a b same)
#print axioms noRecovery
theorem bitsNeeded {X : Type} [Fintype X] (k : ℕ) (encode : X → Fin k → Bool)
    (hk : Fintype.card X = 8290687) (inj : Function.Injective encode) : 23 ≤ k := by
  have h := Fintype.card_le_of_injective encode inj
  rw [hk, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] at h
  by_contra! hh
  have hi : (2:ℕ)^k ≤ 2^22 := Nat.pow_le_pow_right (by decide) (by omega)
  omega
#print axioms bitsNeeded
abbrev F := ZMod 2
variable {A B S : Type} [Fintype A] [Fintype B]
theorem vanish (h : A → S → F) (g : B → S) (a : A → F)
    (kill : ∀ s, ∑ x, h x s * a x = 0) (u v : B → F) :
    ∑ y, ∑ x, h x (g y) * a x * (u y * v y) = 0 := by
  apply sum_eq_zero
  intro y _
  rw [← sum_mul, kill, zero_mul]
#print axioms vanish

theorem rowBound {X Y : Type} [Fintype X] [Fintype Y] [DecidableEq Y] (row : X → Y)
    (r : ℕ) (read : X → Fin r → Bool)
    (factors : ∀ x x', read x = read x' → row x = row x') :
    (univ.image row).card ≤ 2^r := by
  classical
  obtain ⟨d,h⟩ := (recovery_iff_constant_on_fibres read row).mpr factors
  let A := {y // ∃ x, read x = y}
  have small : Fintype.card A ≤ 2^r := by
    simpa [Fintype.card_fun] using
      (Fintype.card_le_of_injective (Subtype.val : A → Fin r → Bool) Subtype.val_injective)
  have sub : univ.image row ⊆ univ.image d := by
    intro y hy
    obtain ⟨x,_,rfl⟩ := mem_image.mp hy
    exact mem_image.mpr ⟨⟨read x,x,rfl⟩,mem_univ _,h x⟩
  exact le_trans (card_le_card sub) (le_trans card_image_le (by simpa using small))
#print axioms rowBound

def foldBit (x : Nat) : Nat :=
  let a := x ^^^ (x >>> 512)
  let b := a ^^^ (a >>> 256)
  let c := b ^^^ (b >>> 128)
  let d := c ^^^ (c >>> 64)
  let e := d ^^^ (d >>> 32)
  let f := e ^^^ (e >>> 16)
  let g := f ^^^ (f >>> 8)
  let h := g ^^^ (g >>> 4)
  let i := h ^^^ (h >>> 2)
  (i ^^^ (i >>> 1)) &&& 1

def y0 : Nat := 77194726158210796949047323339125271902179989777093709359638389338608753093290
def y1 : Nat := 92633671389852956338856788006950326282615987732512451231566067206330503711948
def y2 : Nat := 108980789870415242751596221184647442685430573802955824978313020242741769072880
def y3 : Nat := 115341536360906404779899502576747487978354537254490211650198994186870666100480
def y4 : Nat := 115790322417210952336529717160220497262186272106556906860092653394915770695680
def y5 : Nat := 115792089210356248762697446947946071893095522863849111501270640965525260206080
def y6 : Nat := 115792089237316195417293883273301227089774477609353836086800156426807153786880
def y7 : Nat := 115792089237316195423570985008687907852929702298719625575994209400481361428480
def ones : Nat := 115792089237316195423570985008687907853269984665640564039457584007913129639935
def x0_0 : Nat := (y0 ^^^ y2 ^^^ y4 ^^^ y7 ^^^ ones)
def x0_1 : Nat := (y1 ^^^ y2 ^^^ y4 ^^^ y6)
def x0_2 : Nat := (y2 ^^^ y3 ^^^ y4 ^^^ y7)
def x0_3 : Nat := (y2 ^^^ y3 ^^^ y4 ^^^ y6 ^^^ y7)
def x0_4 : Nat := (y1 ^^^ y2 ^^^ y5 ^^^ y6)
def x0_5 : Nat := (y1 ^^^ y4 ^^^ y6)
def x0_6 : Nat := (y1 ^^^ y4 ^^^ y6 ^^^ y7 ^^^ ones)
def x0_7 : Nat := (y5 ^^^ y7 ^^^ ones)
def g0_0 : Nat := (x0_1 ^^^ x0_2 ^^^ x0_3 ^^^ x0_5 ^^^ x0_6 ^^^ x0_7) &&& (x0_0 ^^^ x0_2 ^^^ x0_4 ^^^ x0_6)
def g0_1 : Nat := (x0_0 ^^^ x0_4 ^^^ x0_7 ^^^ g0_0) &&& (x0_0 ^^^ x0_3 ^^^ x0_5 ^^^ x0_7)
def g0_2 : Nat := (x0_1 ^^^ x0_3 ^^^ x0_4 ^^^ x0_7) &&& (x0_0 ^^^ x0_1 ^^^ x0_4 ^^^ x0_7)
def g0_3 : Nat := (x0_2 ^^^ x0_6 ^^^ g0_2) &&& (x0_0 ^^^ x0_1 ^^^ x0_2 ^^^ x0_5 ^^^ x0_7 ^^^ g0_1)
def g0_4 : Nat := (x0_3 ^^^ x0_4 ^^^ x0_5 ^^^ g0_1 ^^^ g0_3) &&& (x0_1 ^^^ x0_2 ^^^ x0_3 ^^^ x0_5 ^^^ x0_6 ^^^ x0_7 ^^^ g0_2 ^^^ g0_3)
def g0_5 : Nat := (x0_0 ^^^ x0_1 ^^^ x0_2 ^^^ x0_3 ^^^ x0_5 ^^^ g0_1 ^^^ g0_2) &&& (x0_0 ^^^ x0_1 ^^^ x0_2 ^^^ x0_4 ^^^ x0_6 ^^^ x0_7 ^^^ g0_0)
def g0_6 : Nat := (x0_2 ^^^ x0_3 ^^^ x0_7 ^^^ g0_2 ^^^ g0_3 ^^^ g0_4 ^^^ g0_5) &&& (x0_0 ^^^ x0_1 ^^^ x0_2 ^^^ x0_4 ^^^ x0_7 ^^^ g0_0 ^^^ g0_2 ^^^ g0_3 ^^^ g0_5)
def out0 : Nat := (g0_3 ^^^ g0_6)
def switchWire : Nat := (x0_1 ^^^ x0_2 ^^^ x0_3 ^^^ x0_5 ^^^ x0_6 ^^^ g0_0 ^^^ g0_1 ^^^ g0_5)
theorem odd0 : foldBit out0 = 1 := by decide +kernel
#print axioms odd0
def x1_0 : Nat := (y0 ^^^ y2 ^^^ y7)
def x1_1 : Nat := (y2 ^^^ y3 ^^^ y4 ^^^ y6 ^^^ y7)
def x1_2 : Nat := (y3)
def x1_3 : Nat := (y1 ^^^ y3 ^^^ y4 ^^^ y5 ^^^ y6)
def x1_4 : Nat := (y1 ^^^ y4 ^^^ y5 ^^^ y7 ^^^ ones)
def x1_5 : Nat := (y3 ^^^ y5 ^^^ y6 ^^^ y7)
def x1_6 : Nat := (y1 ^^^ y3 ^^^ y5 ^^^ y7 ^^^ ones)
def x1_7 : Nat := (y1 ^^^ y6 ^^^ y7)
def g1_0 : Nat := (x1_2 ^^^ x1_5) &&& (x1_0 ^^^ x1_1 ^^^ x1_3 ^^^ x1_4 ^^^ x1_6)
def g1_1 : Nat := (x1_1 ^^^ x1_2 ^^^ x1_5) &&& (x1_0 ^^^ x1_2 ^^^ x1_5 ^^^ x1_6 ^^^ x1_7)
def g1_2 : Nat := (x1_1 ^^^ x1_2 ^^^ x1_5 ^^^ x1_6) &&& (x1_2 ^^^ x1_3 ^^^ x1_4 ^^^ x1_5 ^^^ x1_6 ^^^ x1_7 ^^^ g1_0)
def g1_3 : Nat := (x1_0 ^^^ x1_2 ^^^ x1_5 ^^^ g1_1) &&& (x1_0 ^^^ x1_1 ^^^ x1_2 ^^^ x1_3 ^^^ x1_6 ^^^ g1_1)
def g1_4 : Nat := (x1_1 ^^^ x1_2 ^^^ x1_3 ^^^ x1_5 ^^^ x1_6 ^^^ x1_7 ^^^ g1_0 ^^^ g1_2) &&& (x1_0 ^^^ x1_1 ^^^ x1_4 ^^^ x1_6 ^^^ g1_0)
def g1_5 : Nat := (x1_5 ^^^ x1_7 ^^^ g1_1 ^^^ g1_3) &&& (x1_1 ^^^ x1_4 ^^^ x1_6 ^^^ x1_7 ^^^ g1_0 ^^^ g1_4)
def g1_6 : Nat := (x1_1 ^^^ x1_2 ^^^ x1_7 ^^^ g1_0) &&& (x1_3 ^^^ x1_4 ^^^ x1_5 ^^^ x1_7 ^^^ g1_0 ^^^ g1_3 ^^^ g1_4 ^^^ g1_5)
def out1 : Nat := (g1_1 ^^^ g1_3 ^^^ g1_6)
theorem odd1 : foldBit out1 = 1 := by decide +kernel
#print axioms odd1
def c0 : Nat := (((y4 ^^^ y6 ^^^ y7 ^^^ switchWire) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y6 ^^^ y7) &&& out1) <<< 256) + (((y1) &&& out1) <<< 512) + (((y0 ^^^ y1 ^^^ y2 ^^^ y6 ^^^ y7) &&& out1) <<< 768)
def c1 : Nat := (((y3) &&& out0) <<< 0) + (((y2) &&& out1) <<< 256) + (((y0 ^^^ y3 ^^^ y4 ^^^ y5) &&& out1) <<< 512) + (((y0 ^^^ y4 ^^^ y7) &&& out1) <<< 768)
def c2 : Nat := (((y2 ^^^ y5 ^^^ y6 ^^^ switchWire) &&& out0) <<< 0) + (((y0 ^^^ y2 ^^^ y3 ^^^ y5 ^^^ y7) &&& out1) <<< 256) + (((y1 ^^^ y4 ^^^ y6 ^^^ y7) &&& out1) <<< 512) + (((y2 ^^^ y4 ^^^ y7) &&& out1) <<< 768)
def c3 : Nat := (((y1 ^^^ y4 ^^^ y6) &&& out0) <<< 0) + (((y0 ^^^ y3 ^^^ y5 ^^^ y7) &&& out1) <<< 256) + (((y0 ^^^ y1 ^^^ y3 ^^^ y5) &&& out1) <<< 512) + (((y0 ^^^ y3 ^^^ y4 ^^^ y5 ^^^ y6 ^^^ y7) &&& out1) <<< 768)
def c4 : Nat := (((y6) &&& out0) <<< 0) + (((y0 ^^^ y2 ^^^ y4 ^^^ y7) &&& out1) <<< 256) + (((y1 ^^^ y2 ^^^ y4) &&& out1) <<< 512) + (((y0 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y5) &&& out1) <<< 768)
def c5 : Nat := (((y1 ^^^ y3 ^^^ y6 ^^^ switchWire) &&& out0) <<< 0) + (((y0 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y7) &&& out1) <<< 256) + (((y0 ^^^ y1 ^^^ y5 ^^^ y6 ^^^ y7) &&& out1) <<< 512) + (((y0 ^^^ y1 ^^^ y2 ^^^ y3 ^^^ y5 ^^^ y7) &&& out1) <<< 768)
def c6 : Nat := (((y1 ^^^ y2 ^^^ y4 ^^^ y6 ^^^ y7) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y3 ^^^ y6 ^^^ y7) &&& out1) <<< 256) + (((y2 ^^^ y4 ^^^ y5) &&& out1) <<< 512) + (((y0 ^^^ y2 ^^^ y5 ^^^ y7) &&& out1) <<< 768)
def c7 : Nat := (((y0) &&& out0) <<< 0) + ((0 &&& out1) <<< 256) + ((0 &&& out1) <<< 512) + ((0 &&& out1) <<< 768)
def c8 : Nat := (((y1 ^^^ y2 ^^^ y4 ^^^ y5 ^^^ y7 ^^^ switchWire) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y2 ^^^ y4 ^^^ y6 ^^^ y7) &&& out1) <<< 256) + (((y0 ^^^ y4) &&& out1) <<< 512) + (((y2 ^^^ y3 ^^^ y5 ^^^ y7) &&& out1) <<< 768)
def c9 : Nat := (((y1 ^^^ y3 ^^^ y5) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y6) &&& out1) <<< 256) + (((y0 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y5 ^^^ y6) &&& out1) <<< 512) + (((y0 ^^^ y1 ^^^ y2 ^^^ y5 ^^^ y6 ^^^ y7) &&& out1) <<< 768)
def c10 : Nat := (((y1 ^^^ y2 ^^^ y3 ^^^ y6 ^^^ y7 ^^^ switchWire) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y2 ^^^ y3 ^^^ y6 ^^^ y7) &&& out1) <<< 256) + ((0 &&& out1) <<< 512) + (((y0 ^^^ y2 ^^^ y4 ^^^ y5) &&& out1) <<< 768)
def c11 : Nat := (((y1 ^^^ y3 ^^^ y4 ^^^ y5 ^^^ y6 ^^^ switchWire) &&& out0) <<< 0) + (((y4 ^^^ y6) &&& out1) <<< 256) + (((y0 ^^^ y1 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y6 ^^^ y7) &&& out1) <<< 512) + (((y1 ^^^ y3 ^^^ y6) &&& out1) <<< 768)
def c12 : Nat := (((y1 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y6) &&& out0) <<< 0) + (((y3 ^^^ y4 ^^^ y5 ^^^ y7) &&& out1) <<< 256) + (((y5 ^^^ y6) &&& out1) <<< 512) + (((y0 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y5 ^^^ y6) &&& out1) <<< 768)
def c13 : Nat := (((y1 ^^^ y3 ^^^ y4) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y3 ^^^ y5 ^^^ y6 ^^^ y7) &&& out1) <<< 256) + (((y0 ^^^ y1 ^^^ y2 ^^^ y3 ^^^ y6) &&& out1) <<< 512) + (((y1 ^^^ y2 ^^^ y3 ^^^ y6 ^^^ y7) &&& out1) <<< 768)
def c14 : Nat := (((y1 ^^^ y6 ^^^ y7 ^^^ switchWire) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y3 ^^^ y7) &&& out1) <<< 256) + (((y0 ^^^ y4 ^^^ y5 ^^^ y6 ^^^ y7) &&& out1) <<< 512) + (((y0 ^^^ y1 ^^^ y2 ^^^ y3 ^^^ y5) &&& out1) <<< 768)
def c15 : Nat := (((y1 ^^^ y4 ^^^ y7) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y4 ^^^ y5 ^^^ y6 ^^^ y7) &&& out1) <<< 256) + (((y0 ^^^ y2 ^^^ y3 ^^^ y5 ^^^ y7) &&& out1) <<< 512) + (((y2 ^^^ y5 ^^^ y7) &&& out1) <<< 768)
def c16 : Nat := (((y1 ^^^ y2 ^^^ y4 ^^^ y7 ^^^ switchWire) &&& out0) <<< 0) + (((y5 ^^^ y7) &&& out1) <<< 256) + (((y0 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y5 ^^^ y6 ^^^ y7) &&& out1) <<< 512) + (((y1 ^^^ y3) &&& out1) <<< 768)
def c17 : Nat := (((y1 ^^^ switchWire) &&& out0) <<< 0) + (((y2 ^^^ y4 ^^^ y7) &&& out1) <<< 256) + (((y0 ^^^ y1 ^^^ y5 ^^^ y7) &&& out1) <<< 512) + (((y0 ^^^ y3 ^^^ y4 ^^^ y5 ^^^ y7) &&& out1) <<< 768)
def c18 : Nat := (((y1 ^^^ y2) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y3 ^^^ y4 ^^^ y5 ^^^ y6) &&& out1) <<< 256) + (((y2 ^^^ y3 ^^^ y7) &&& out1) <<< 512) + (((y1 ^^^ y3 ^^^ y4 ^^^ y5) &&& out1) <<< 768)
def c19 : Nat := (((y1 ^^^ y3 ^^^ y4) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y5 ^^^ y6 ^^^ y7) &&& out1) <<< 256) + (((y0 ^^^ y1 ^^^ y4 ^^^ y5 ^^^ y7) &&& out1) <<< 512) + ((0 &&& out1) <<< 768)
def c20 : Nat := (((y1 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y6) &&& out0) <<< 0) + (((y4 ^^^ y5 ^^^ y7) &&& out1) <<< 256) + (((y0 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y6 ^^^ y7) &&& out1) <<< 512) + (((y1 ^^^ y2 ^^^ y4 ^^^ y5 ^^^ y7) &&& out1) <<< 768)
def c21 : Nat := (((y1 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y5 ^^^ y7 ^^^ switchWire) &&& out0) <<< 0) + (((y2 ^^^ y5) &&& out1) <<< 256) + (((y0 ^^^ y4) &&& out1) <<< 512) + (((y2 ^^^ y3 ^^^ y6) &&& out1) <<< 768)
def c22 : Nat := (((y1 ^^^ y2 ^^^ y4 ^^^ y5 ^^^ y7) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y3 ^^^ y4 ^^^ y5 ^^^ y6 ^^^ y7) &&& out1) <<< 256) + (((y1 ^^^ y2 ^^^ y3) &&& out1) <<< 512) + (((y0 ^^^ y1 ^^^ y2 ^^^ y3) &&& out1) <<< 768)
def c23 : Nat := (((y1 ^^^ y4) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y4 ^^^ y5) &&& out1) <<< 256) + (((y4 ^^^ y6) &&& out1) <<< 512) + (((y0 ^^^ y1 ^^^ y4 ^^^ y5 ^^^ y7) &&& out1) <<< 768)
def c24 : Nat := (((y1 ^^^ y3 ^^^ y6 ^^^ y7) &&& out0) <<< 0) + (((y0 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y5) &&& out1) <<< 256) + (((y0 ^^^ y5 ^^^ y6) &&& out1) <<< 512) + (((y0 ^^^ y1 ^^^ y2 ^^^ y3 ^^^ y4) &&& out1) <<< 768)
def c25 : Nat := (((y1 ^^^ y3 ^^^ y4 ^^^ y7) &&& out0) <<< 0) + (((y0 ^^^ y7) &&& out1) <<< 256) + (((y3 ^^^ y4) &&& out1) <<< 512) + (((y5 ^^^ y6 ^^^ y7) &&& out1) <<< 768)
def c26 : Nat := (((y1 ^^^ y5 ^^^ switchWire) &&& out0) <<< 0) + (((y3 ^^^ y4 ^^^ y5 ^^^ y6 ^^^ y7) &&& out1) <<< 256) + (((y1 ^^^ y7) &&& out1) <<< 512) + (((y1 ^^^ y3) &&& out1) <<< 768)
def c27 : Nat := (((y1 ^^^ y3 ^^^ y5 ^^^ y7 ^^^ switchWire) &&& out0) <<< 0) + (((y1 ^^^ y2 ^^^ y4 ^^^ y7) &&& out1) <<< 256) + (((y0 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y5 ^^^ y7) &&& out1) <<< 512) + (((y0 ^^^ y3 ^^^ y4) &&& out1) <<< 768)
def c28 : Nat := (((y1 ^^^ y2 ^^^ y3 ^^^ y4 ^^^ y5 ^^^ y7) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y3 ^^^ y7) &&& out1) <<< 256) + (((y3 ^^^ y4 ^^^ y5) &&& out1) <<< 512) + (((y1 ^^^ y3) &&& out1) <<< 768)
def c29 : Nat := (((y1 ^^^ y2 ^^^ y6 ^^^ y7) &&& out0) <<< 0) + (((y0 ^^^ y2 ^^^ y5) &&& out1) <<< 256) + (((y3 ^^^ y6 ^^^ y7) &&& out1) <<< 512) + (((y0 ^^^ y3 ^^^ y4) &&& out1) <<< 768)
def c30 : Nat := (((y1 ^^^ y4 ^^^ y5 ^^^ y7 ^^^ switchWire) &&& out0) <<< 0) + (((y0 ^^^ y1 ^^^ y4 ^^^ y7) &&& out1) <<< 256) + (((y0 ^^^ y2 ^^^ y3 ^^^ y5 ^^^ y7) &&& out1) <<< 512) + (((y2 ^^^ y3 ^^^ y6 ^^^ y7) &&& out1) <<< 768)
def c31 : Nat := (((y1 ^^^ y2 ^^^ y3 ^^^ y5 ^^^ switchWire) &&& out0) <<< 0) + (((y2 ^^^ y3 ^^^ y4 ^^^ y6 ^^^ y7) &&& out1) <<< 256) + (((y2 ^^^ y4 ^^^ y6 ^^^ y7) &&& out1) <<< 512) + (((y0 ^^^ y1) &&& out1) <<< 768)
def cols : List Nat := [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,c30,c31]
def pack (f : Nat → Nat) : Nat := cols.foldr (fun x r => f x + 2*r) 0
def par : Nat := cols.foldl (fun x y => x ^^^ y) 0
def quad : Nat := (cols.foldl (fun (p : Nat × Nat) y =>
  (p.1 ^^^ y, p.2 ^^^ (p.1 &&& y))) (0,0)).2
def row (x : Nat) : Nat := pack (fun y => foldBit (x &&& y))
set_option maxRecDepth 50000
set_option maxHeartbeats 5000000
theorem centered : pack foldBit = 0 := by decide +kernel
#print axioms centered
theorem pair0 : row c0 = 4294967062 := by decide +kernel
#print axioms pair0
theorem contract0 : row (par &&& c0) = 1 := by decide +kernel
#print axioms contract0
theorem pair1 : row c1 = 4294967081 := by decide +kernel
#print axioms pair1
theorem contract1 : row (par &&& c1) = 2 := by decide +kernel
#print axioms contract1
theorem pair2 : row c2 = 4294967113 := by decide +kernel
#print axioms pair2
theorem contract2 : row (par &&& c2) = 4 := by decide +kernel
#print axioms contract2
theorem pair3 : row c3 = 4294967174 := by decide +kernel
#print axioms pair3
theorem contract3 : row (par &&& c3) = 8 := by decide +kernel
#print axioms contract3
theorem pair4 : row c4 = 4294967137 := by decide +kernel
#print axioms pair4
theorem contract4 : row (par &&& c4) = 16 := by decide +kernel
#print axioms contract4
theorem pair5 : row c5 = 4294967186 := by decide +kernel
#print axioms pair5
theorem contract5 : row (par &&& c5) = 32 := by decide +kernel
#print axioms contract5
theorem pair6 : row c6 = 4294967188 := by decide +kernel
#print axioms pair6
theorem contract6 : row (par &&& c6) = 64 := by decide +kernel
#print axioms contract6
theorem pair7 : row c7 = 4294967144 := by decide +kernel
#print axioms pair7
theorem contract7 : row (par &&& c7) = 128 := by decide +kernel
#print axioms contract7
theorem pair8 : row c8 = 4294907647 := by decide +kernel
#print axioms pair8
theorem contract8 : row (par &&& c8) = 256 := by decide +kernel
#print axioms contract8
theorem pair9 : row c9 = 4294912511 := by decide +kernel
#print axioms pair9
theorem contract9 : row (par &&& c9) = 512 := by decide +kernel
#print axioms contract9
theorem pair10 : row c10 = 4294920703 := by decide +kernel
#print axioms pair10
theorem contract10 : row (par &&& c10) = 1024 := by decide +kernel
#print axioms contract10
theorem pair11 : row c11 = 4294936319 := by decide +kernel
#print axioms pair11
theorem contract11 : row (par &&& c11) = 2048 := by decide +kernel
#print axioms contract11
theorem pair12 : row c12 = 4294926847 := by decide +kernel
#print axioms pair12
theorem contract12 : row (par &&& c12) = 4096 := by decide +kernel
#print axioms contract12
theorem pair13 : row c13 = 4294939391 := by decide +kernel
#print axioms pair13
theorem contract13 : row (par &&& c13) = 8192 := by decide +kernel
#print axioms contract13
theorem pair14 : row c14 = 4294939903 := by decide +kernel
#print axioms pair14
theorem contract14 : row (par &&& c14) = 16384 := by decide +kernel
#print axioms contract14
theorem pair15 : row c15 = 4294928639 := by decide +kernel
#print axioms pair15
theorem contract15 : row (par &&& c15) = 32768 := by decide +kernel
#print axioms contract15
theorem pair16 : row c16 = 4279697407 := by decide +kernel
#print axioms pair16
theorem contract16 : row (par &&& c16) = 65536 := by decide +kernel
#print axioms contract16
theorem pair17 : row c17 = 4280942591 := by decide +kernel
#print axioms pair17
theorem contract17 : row (par &&& c17) = 131072 := by decide +kernel
#print axioms contract17
theorem pair18 : row c18 = 4283039743 := by decide +kernel
#print axioms pair18
theorem contract18 : row (par &&& c18) = 262144 := by decide +kernel
#print axioms contract18
theorem pair19 : row c19 = 4287037439 := by decide +kernel
#print axioms pair19
theorem contract19 : row (par &&& c19) = 524288 := by decide +kernel
#print axioms contract19
theorem pair20 : row c20 = 4284612607 := by decide +kernel
#print axioms pair20
theorem contract20 : row (par &&& c20) = 1048576 := by decide +kernel
#print axioms contract20
theorem pair21 : row c21 = 4287823871 := by decide +kernel
#print axioms pair21
theorem contract21 : row (par &&& c21) = 2097152 := by decide +kernel
#print axioms contract21
theorem pair22 : row c22 = 4287954943 := by decide +kernel
#print axioms pair22
theorem contract22 : row (par &&& c22) = 4194304 := by decide +kernel
#print axioms contract22
theorem pair23 : row c23 = 4285071359 := by decide +kernel
#print axioms pair23
theorem contract23 : row (par &&& c23) = 8388608 := by decide +kernel
#print axioms contract23
theorem pair24 : row c24 = 385875967 := by decide +kernel
#print axioms pair24
theorem contract24 : row (par &&& c24) = 16777216 := by decide +kernel
#print axioms contract24
theorem pair25 : row c25 = 704643071 := by decide +kernel
#print axioms pair25
theorem contract25 : row (par &&& c25) = 33554432 := by decide +kernel
#print axioms contract25
theorem pair26 : row c26 = 1241513983 := by decide +kernel
#print axioms pair26
theorem contract26 : row (par &&& c26) = 67108864 := by decide +kernel
#print axioms contract26
theorem pair27 : row c27 = 2264924159 := by decide +kernel
#print axioms pair27
theorem contract27 : row (par &&& c27) = 134217728 := by decide +kernel
#print axioms contract27
theorem pair28 : row c28 = 1644167167 := by decide +kernel
#print axioms pair28
theorem contract28 : row (par &&& c28) = 268435456 := by decide +kernel
#print axioms contract28
theorem pair29 : row c29 = 2466250751 := by decide +kernel
#print axioms pair29
theorem contract29 : row (par &&& c29) = 536870912 := by decide +kernel
#print axioms contract29
theorem pair30 : row c30 = 2499805183 := by decide +kernel
#print axioms pair30
theorem contract30 : row (par &&& c30) = 1073741824 := by decide +kernel
#print axioms contract30
theorem pair31 : row c31 = 1761607679 := by decide +kernel
#print axioms pair31
theorem contract31 : row (par &&& c31) = 2147483648 := by decide +kernel
#print axioms contract31
theorem allVertices : row quad = 0 := by decide +kernel
#print axioms allVertices
theorem miss : foldBit (c0 &&& c1 &&& c4) = 0 := by decide +kernel
#print axioms miss
def small0g0 : Nat := (6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 450552876409790643671482431940419874915447411150352389258589821042463539455 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ 6277101735386680763495507056286727952657427581105975853055) &&& (23158417847463239084714197001737581570653996933128112807891516801582625927987 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ 340282366920938463463374607431768211455)
def small0g1 : Nat := (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 450552876409790643671482431940419874915447411150352389258589821042463539455 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ 6277101735386680763495507056286727952657427581105975853055 ^^^ small0g0) &&& (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ 6277101735386680763495507056286727952657427581105975853055 ^^^ 340282366920938463463374607431768211455)
def small0g2 : Nat := (6811299366900952671974763824040465167839410862684739061144563765171360567055) &&& (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 450552876409790643671482431940419874915447411150352389258589821042463539455 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 6277101735386680763495507056286727952657427581105975853055 ^^^ 340282366920938463463374607431768211455)
def small0g3 : Nat := (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ small0g2 ^^^ ones) &&& (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 450552876409790643671482431940419874915447411150352389258589821042463539455 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ small0g1 ^^^ ones)
def small0g4 : Nat := (450552876409790643671482431940419874915447411150352389258589821042463539455 ^^^ 340282366920938463463374607431768211455 ^^^ small0g1 ^^^ small0g3) &&& (6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 450552876409790643671482431940419874915447411150352389258589821042463539455 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ 6277101735386680763495507056286727952657427581105975853055 ^^^ small0g2 ^^^ small0g3)
def small0g5 : Nat := (23158417847463239084714197001737581570653996933128112807891516801582625927987 ^^^ 6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ small0g1 ^^^ small0g2 ^^^ ones) &&& (450552876409790643671482431940419874915447411150352389258589821042463539455 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ 6277101735386680763495507056286727952657427581105975853055 ^^^ 340282366920938463463374607431768211455 ^^^ small0g0 ^^^ ones)
def small0g6 : Nat := (23158417847463239084714197001737581570653996933128112807891516801582625927987 ^^^ 6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 340282366920938463463374607431768211455 ^^^ small0g2 ^^^ small0g3 ^^^ small0g4 ^^^ small0g5) &&& (6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ 6277101735386680763495507056286727952657427581105975853055 ^^^ small0g0 ^^^ small0g2 ^^^ small0g3 ^^^ small0g5)
def small0 : Nat := (small0g3 ^^^ small0g6)
theorem small0Odd : foldBit small0 = 1 := by decide +kernel
#print axioms small0Odd
def small0Cols : List Nat := [(y0 &&& small0),(y1 &&& small0),(y2 &&& small0),(y3 &&& small0),(y4 &&& small0),(y5 &&& small0),(y6 &&& small0),(y7 &&& small0)]
def small0Row (x : Nat) : Nat := small0Cols.foldr (fun y r => foldBit (x &&& y) + 2*r) 0
def small0Par : Nat := small0Cols.foldl (fun x y => x ^^^ y) 0
def small0Quad : Nat := (small0Cols.foldl (fun (p : Nat × Nat) y => (p.1 ^^^ y,p.2 ^^^ (p.1 &&& y))) (0,0)).2
theorem small0First : small0Row ones = 0 := by decide +kernel
#print axioms small0First
theorem small0Pair0 : small0Row y0 = 42 := by decide +kernel
#print axioms small0Pair0
theorem small0Contraction0 : small0Row (small0Par &&& y0) = 1 := by decide +kernel
#print axioms small0Contraction0
theorem small0Pair1 : small0Row y1 = 133 := by decide +kernel
#print axioms small0Pair1
theorem small0Contraction1 : small0Row (small0Par &&& y1) = 2 := by decide +kernel
#print axioms small0Contraction1
theorem small0Pair2 : small0Row y2 = 50 := by decide +kernel
#print axioms small0Pair2
theorem small0Contraction2 : small0Row (small0Par &&& y2) = 4 := by decide +kernel
#print axioms small0Contraction2
theorem small0Pair3 : small0Row y3 = 193 := by decide +kernel
#print axioms small0Pair3
theorem small0Contraction3 : small0Row (small0Par &&& y3) = 8 := by decide +kernel
#print axioms small0Contraction3
theorem small0Pair4 : small0Row y4 = 196 := by decide +kernel
#print axioms small0Pair4
theorem small0Contraction4 : small0Row (small0Par &&& y4) = 16 := by decide +kernel
#print axioms small0Contraction4
theorem small0Pair5 : small0Row y5 = 69 := by decide +kernel
#print axioms small0Pair5
theorem small0Contraction5 : small0Row (small0Par &&& y5) = 32 := by decide +kernel
#print axioms small0Contraction5
theorem small0Pair6 : small0Row y6 = 56 := by decide +kernel
#print axioms small0Pair6
theorem small0Contraction6 : small0Row (small0Par &&& y6) = 64 := by decide +kernel
#print axioms small0Contraction6
theorem small0Pair7 : small0Row y7 = 26 := by decide +kernel
#print axioms small0Pair7
theorem small0Contraction7 : small0Row (small0Par &&& y7) = 128 := by decide +kernel
#print axioms small0Contraction7
theorem small0Vertices : small0Row small0Quad = 0 := by decide +kernel
#print axioms small0Vertices
def small1g0 : Nat := (23158417847463239084714197001737581570653996933128112807891516801582625927987 ^^^ 6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 340282366920938463463374607431768211455 ^^^ ones) &&& (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 23158417847463239084714197001737581570653996933128112807891516801582625927987 ^^^ 6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 450552876409790643671482431940419874915447411150352389258589821042463539455 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ 340282366920938463463374607431768211455 ^^^ ones)
def small1g1 : Nat := (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 23158417847463239084714197001737581570653996933128112807891516801582625927987 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 6277101735386680763495507056286727952657427581105975853055) &&& (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 23158417847463239084714197001737581570653996933128112807891516801582625927987 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 6277101735386680763495507056286727952657427581105975853055 ^^^ 340282366920938463463374607431768211455)
def small1g2 : Nat := (23158417847463239084714197001737581570653996933128112807891516801582625927987 ^^^ 6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 340282366920938463463374607431768211455 ^^^ ones) &&& (6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 450552876409790643671482431940419874915447411150352389258589821042463539455 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ 6277101735386680763495507056286727952657427581105975853055 ^^^ small1g0 ^^^ ones)
def small1g3 : Nat := (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ small1g1) &&& (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ 6277101735386680763495507056286727952657427581105975853055 ^^^ 340282366920938463463374607431768211455 ^^^ small1g1 ^^^ ones)
def small1g4 : Nat := (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 450552876409790643671482431940419874915447411150352389258589821042463539455 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ 6277101735386680763495507056286727952657427581105975853055 ^^^ 340282366920938463463374607431768211455 ^^^ small1g0 ^^^ small1g2 ^^^ ones) &&& (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 23158417847463239084714197001737581570653996933128112807891516801582625927987 ^^^ 6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 6277101735386680763495507056286727952657427581105975853055 ^^^ 340282366920938463463374607431768211455 ^^^ small1g0)
def small1g5 : Nat := (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 23158417847463239084714197001737581570653996933128112807891516801582625927987 ^^^ 6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 450552876409790643671482431940419874915447411150352389258589821042463539455 ^^^ 340282366920938463463374607431768211455 ^^^ small1g1 ^^^ small1g3 ^^^ ones) &&& (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 23158417847463239084714197001737581570653996933128112807891516801582625927987 ^^^ 6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 6277101735386680763495507056286727952657427581105975853055 ^^^ small1g0 ^^^ small1g4)
def small1g6 : Nat := (6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 450552876409790643671482431940419874915447411150352389258589821042463539455 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 6277101735386680763495507056286727952657427581105975853055 ^^^ 340282366920938463463374607431768211455 ^^^ small1g0 ^^^ ones) &&& (38597363079105398474523661669562635951089994888546854679819194669304376546645 ^^^ 23158417847463239084714197001737581570653996933128112807891516801582625927987 ^^^ 6811299366900952671974763824040465167839410862684739061144563765171360567055 ^^^ 1766820105243087041267848467410591083712559083657179364930612997358944255 ^^^ 26959946660873538060741835960174461801791452538186943042387869433855 ^^^ 340282366920938463463374607431768211455 ^^^ small1g0 ^^^ small1g3 ^^^ small1g4 ^^^ small1g5 ^^^ ones)
def small1 : Nat := (small1g1 ^^^ small1g3 ^^^ small1g6)
theorem small1Odd : foldBit small1 = 1 := by decide +kernel
#print axioms small1Odd
def small1Cols : List Nat := [(y0 &&& small1),(y1 &&& small1),(y2 &&& small1),(y3 &&& small1),(y4 &&& small1),(y5 &&& small1),(y6 &&& small1),(y7 &&& small1)]
def small1Row (x : Nat) : Nat := small1Cols.foldr (fun y r => foldBit (x &&& y) + 2*r) 0
def small1Par : Nat := small1Cols.foldl (fun x y => x ^^^ y) 0
def small1Quad : Nat := (small1Cols.foldl (fun (p : Nat × Nat) y => (p.1 ^^^ y,p.2 ^^^ (p.1 &&& y))) (0,0)).2
theorem small1First : small1Row ones = 0 := by decide +kernel
#print axioms small1First
theorem small1Pair0 : small1Row y0 = 42 := by decide +kernel
#print axioms small1Pair0
theorem small1Contraction0 : small1Row (small1Par &&& y0) = 1 := by decide +kernel
#print axioms small1Contraction0
theorem small1Pair1 : small1Row y1 = 133 := by decide +kernel
#print axioms small1Pair1
theorem small1Contraction1 : small1Row (small1Par &&& y1) = 2 := by decide +kernel
#print axioms small1Contraction1
theorem small1Pair2 : small1Row y2 = 50 := by decide +kernel
#print axioms small1Pair2
theorem small1Contraction2 : small1Row (small1Par &&& y2) = 4 := by decide +kernel
#print axioms small1Contraction2
theorem small1Pair3 : small1Row y3 = 193 := by decide +kernel
#print axioms small1Pair3
theorem small1Contraction3 : small1Row (small1Par &&& y3) = 8 := by decide +kernel
#print axioms small1Contraction3
theorem small1Pair4 : small1Row y4 = 196 := by decide +kernel
#print axioms small1Pair4
theorem small1Contraction4 : small1Row (small1Par &&& y4) = 16 := by decide +kernel
#print axioms small1Contraction4
theorem small1Pair5 : small1Row y5 = 69 := by decide +kernel
#print axioms small1Pair5
theorem small1Contraction5 : small1Row (small1Par &&& y5) = 32 := by decide +kernel
#print axioms small1Contraction5
theorem small1Pair6 : small1Row y6 = 56 := by decide +kernel
#print axioms small1Pair6
theorem small1Contraction6 : small1Row (small1Par &&& y6) = 64 := by decide +kernel
#print axioms small1Contraction6
theorem small1Pair7 : small1Row y7 = 26 := by decide +kernel
#print axioms small1Pair7
theorem small1Contraction7 : small1Row (small1Par &&& y7) = 128 := by decide +kernel
#print axioms small1Contraction7
theorem small1Vertices : small1Row small1Quad = 0 := by decide +kernel
#print axioms small1Vertices
def minSet : List Nat := [24,36,66,129,6144,9216,16896,26214,33024,39321,1572864,2359296,4325376,5921280,6684762,8454144,10027173,10855680,402653184,603979776,1010565120,1107296256,1509964800,1711276092,2164260864,2566914243,2768290560,3284336640]
theorem sumFree : (minSet.all fun x => minSet.all fun y => !(minSet.contains (x ^^^ y))) = true := by decide +kernel
#print axioms sumFree
end Compose
