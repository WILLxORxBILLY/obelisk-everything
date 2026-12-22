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

/-- Appending the ternary digits 10 and a two-digit bin multiplies the
    previous prefix by 81 and then adds 27 and the bin number. -/
def prefixAt (i : Start) : ℕ → ℕ
  | 0 => 0
  | n+1 => 81 * prefixAt i n + 27 + pairBin ⟨n%7,Nat.mod_lt n (by decide)⟩ i

def word (i : Start) : ℕ :=
  let tagged := (prefixAt i 7 * 9 + 3) * 9 + i.val
  3 * tagged + tagged % 2

theorem encoding : ∀ i, word i = 2 * start i := by decide +kernel

theorem injective_exact (n : ℕ) : Function.Injective (exactWire n) := by
  intro x y eq
  have cop : Nat.Coprime D 3 := by decide +kernel
  have cong : Nat.ModEq D (signedStart n x) (signedStart n y) :=
    Nat.ModEq.cancel_left_of_coprime (m := D) (c := 3^n) (cop.pow_right n) eq
  have hx := starts.2.1 x
  have hy := starts.2.1 y
  have small (v : Start) : signedStart n v < D := by
    have h := starts.2.1 v
    unfold signedStart
    split <;> omega
  unfold Nat.ModEq at cong
  rw [Nat.mod_eq_of_lt (small x),Nat.mod_eq_of_lt (small y)] at cong
  apply starts.2.2.1
  unfold signedStart at cong
  split at cong <;> omega

/-- With the exact first wire, the backup can be constant even if the
    requested time is selected from every natural number. -/
theorem exact_cost :
    Admits univ exactWire (fun f : ℕ → Start => f) Set.univ 1 := by
  refine ⟨fun _ => 0, ?_⟩
  intro n _
  exact ⟨fun _ => Function.invFun (exactWire n), fun x =>
    Function.leftInverse_invFun (injective_exact n) x.val⟩

theorem paired (j : Time) (x : Start) :
    ∃! y, y ≠ x ∧ bins j x = bins j y := by
  obtain ⟨y, ne, same⟩ := classes.2.1 j x
  refine ⟨y, ⟨ne, (same_bin _ _ _).mpr same⟩, ?_⟩
  rintro z ⟨zx, eq⟩
  have sz := (same_bin _ _ _).mp eq
  have ny : side j y ≠ side j x := fun e => ne (classes.1 j y x same.symm e)
  have nz : side j z ≠ side j x := fun e => zx (classes.1 j z x sz.symm e)
  apply classes.1 j z y (sz.symm.trans same)
  omega

theorem once (x y : Start) (ne : x ≠ y) : ∃! j, bins j x = bins j y := by
  obtain ⟨j,eq,solo⟩ := classes.2.2 x y ne
  exact ⟨j, (same_bin _ _ _).mpr eq, fun k h => solo k ((same_bin _ _ _).mp h)⟩

abbrev decoder := fun f : Signature → Start => f

theorem individual (j : Time) (k : ℕ) :
    Feasible univ (bins j) decoder k ↔ 2 ≤ k := by
  constructor
  · rintro ⟨bank, label, good⟩
    let lab (i : Start) := label ⟨i,mem_univ _⟩
    have decode (i : Start) : bank (lab i) (bins j i) = i := good ⟨i,mem_univ _⟩
    obtain ⟨y, ⟨ne,eq⟩,_⟩ := paired j 0
    have nh : lab 0 ≠ lab y := by
      intro e
      have f := decode 0
      rw [eq,e,decode] at f
      exact ne f
    omega
  · intro enough
    apply Feasible.mono _ enough
    let combined (x : Start) := (side j x, bins j x)
    have inj : Function.Injective combined := by
      intro x y eq
      exact classes.1 j x y ((same_bin _ _ _).mp (congrArg Prod.snd eq)) (congrArg Prod.fst eq)
    exact ⟨fun bit value => Function.invFun combined (bit,value), fun x => side j x.val,
      fun x => Function.leftInverse_invFun inj x.val⟩

theorem joint (k : ℕ) : Admits univ bins decoder Set.univ k ↔ 8 ≤ k := by
  constructor
  · rintro ⟨label, banks⟩
    let code (x : Start) := label ⟨x,mem_univ _⟩
    have inj : Function.Injective code := by
      intro x y eq
      by_contra ne
      obtain ⟨j, same, _⟩ := once x y ne
      obtain ⟨bank, good⟩ := banks j (Set.mem_univ _)
      have f : bank (code x) (bins j x) = x := good ⟨x,mem_univ _⟩
      rw [eq,same] at f
      exact ne (f.symm.trans (good ⟨y,mem_univ _⟩))
    simpa [Start] using Fintype.card_le_of_injective code inj
  · intro enough
    apply Admits.widen _ enough
    exact ⟨fun x => x.val,fun _ _ => ⟨fun i _ => i, fun _ => rfl⟩⟩

theorem quantized_pairings (b : ℕ) :
    (∀ j, Feasible univ (bins j) decoder (2^b) ↔ 1 ≤ b) ∧
    (Admits univ bins decoder Set.univ (2^b) ↔ 3 ≤ b) := by
  constructor
  · intro j
    rw [individual]
    constructor
    · intro le
      by_contra h
      obtain rfl : b = 0 := by omega
      omega
    · exact fun le => Nat.pow_le_pow_right (n := 2) (i := 1) (by decide) le
  · rw [joint]
    constructor
    · intro le
      by_contra h
      have bad : 2^b ≤ (2:ℕ)^2 := Nat.pow_le_pow_right (by decide) (by omega)
      omega
    · exact fun le => Nat.pow_le_pow_right (n := 2) (i := 3) (by decide) le

end ExchangeMemory.Persistent.Precision
#print axioms ExchangeMemory.Persistent.Precision.starts
#print axioms ExchangeMemory.Persistent.Precision.encoding
#print axioms ExchangeMemory.Persistent.Precision.readings
#print axioms ExchangeMemory.Persistent.Precision.margins
#print axioms ExchangeMemory.Persistent.Precision.injective_exact
#print axioms ExchangeMemory.Persistent.Precision.exact_cost
#print axioms ExchangeMemory.Persistent.Precision.paired
#print axioms ExchangeMemory.Persistent.Precision.once
#print axioms ExchangeMemory.Persistent.Precision.individual
#print axioms ExchangeMemory.Persistent.Precision.joint
#print axioms ExchangeMemory.Persistent.Precision.quantized_pairings
