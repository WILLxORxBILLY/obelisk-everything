import Obelisk
import Controller

namespace Succession
open ReturnClock AutonomousReturn
open Obelisk.Readings.PortRecovery (slip slip_law)
set_option maxHeartbeats 80000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096

/-- Every edge incident on the chosen gate persists, even though the full report changes. -/
theorem elsewhere (i : Scene) (a : Port) (ha : a ∈ allowed i) (b : Port) :
    pairView (atSite (along i)) a b = pairView (atSite i) a b := by
  rw [← (commonSuccessor i).2.2.2.1 a ha]
  have h := (slip_law _ _ _).mp (stationarySlip (atSite i) a b)
  rw [h]
  generalize pairView (atSite i) a b = p
  exact (by decide : ∀ u v, Obelisk.Readings.PortRecovery.plusR (u,v) (false,false) = (u,v)) p.1 p.2

def six : List Port := [0,4,5,6,11,13]
def internal (i : Scene) :=
  six.flatMap fun a => (six.filter (fun b => a < b)).map (edgeBit (atSite i) a)
def hue : Nat → Fin 3
  | 0 | 1 | 15 => 1
  | 2 | 3 | 4 | 7 => 2
  | _ => 0
def side (i : Scene) := hue (cross (atSite i))
def coreBits (i : Scene) := inner (atSite i)
def extra (i : Scene) := shade (cross (atSite i))
def triad (j : Fin 3) : Scene := if j == 0 then 0 else if j == 1 then 3 else 8
def quartet (j : Fin 4) : Scene := if j == 0 then 1 else if j == 1 then 2 else if j == 2 then 13 else 15

theorem necessary {X Y : Type} {n : Nat} (obs : Scene → X) (k : Scene → Y)
    (f : Fin n → Scene) (same : ∀ a b, obs (f a) = obs (f b))
    (distinct : ∀ a b, allowed (f a) = allowed (f b) → a = b)
    (adequate : Recover (fun i => (obs i,k i)) allowed) :
    Function.Injective (fun j => k (f j)) := by
  intro a b e
  exact distinct a b ((Obelisk.recovery_iff_constant_on_fibres _ _).mp adequate
    (f a) (f b) (Prod.ext (same a b) e))

/-- All fifteen internal answers need at least a trit of additional information. -/
theorem threeWay : ¬ Recover internal allowed ∧
    Recover (fun i => (internal i,side i)) allowed ∧
    ∀ {Y : Type} (k : Scene → Y), Recover (fun i => (internal i,k i)) allowed →
      Function.Injective (fun j => k (triad j)) := by
  refine ⟨?_,?_,?_⟩
  · intro h
    exact (by decide +kernel : allowed 0 ≠ allowed 3)
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h 0 3 (by decide +kernel))
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    decide +kernel
  · intro Y k h
    exact necessary internal k triad (by decide +kernel) (by decide +kernel) h

theorem fourWay : ¬ Recover coreBits allowed ∧
    Recover (fun i => (coreBits i,extra i)) allowed ∧
    ∀ {Y : Type} (k : Scene → Y), Recover (fun i => (coreBits i,k i)) allowed →
      Function.Injective (fun j => k (quartet j)) := by
  refine ⟨?_,?_,?_⟩
  · intro h
    exact (by decide +kernel : allowed 1 ≠ allowed 2)
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h 1 2 (by decide +kernel))
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j e
    exact congrArg (fun p => resolve p.1 p.2) e
  · intro Y k h
    exact necessary coreBits k quartet (by decide +kernel) (by decide +kernel) h

def event (i : Scene) := decide (atSite i = z 3 0 3 2)
def mark (i : Scene) := edgeBit (atSite i) 0 13
def two (i : Scene) := (observe i,observe (along i))
def three (i : Scene) := (two i, observe (along (along i)))

theorem localChoice : Recover observe allowed ∧
    (∀ i, observe i ≠ observe (along i)) := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j e
    exact congrArg (fun p : Nat × Nat => resolve p.1 (shade p.2)) e
  · decide +kernel

theorem actionBit : ¬ Recover observe event ∧
    Recover (fun i => (observe i,mark i)) event ∧
    ∀ {Y : Type} (k : Scene → Y), Recover (fun i => (observe i,k i)) event →
      k 16 ≠ k 18 := by
  have e : observe 16 = observe 18 := by decide +kernel
  have ne : event 16 ≠ event 18 := by decide +kernel
  refine ⟨fun h => ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h 16 18 e),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    decide +kernel
  · intro Y k h he
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h 16 18 (Prod.ext e he))

theorem horizon : ¬ Recover two (fun i => i) ∧ Recover three (fun i => i) ∧
    ∀ {Y : Type} (k : Scene → Y), Recover (fun i => (two i,k i)) (fun i => i) →
      k 0 ≠ k 4 := by
  have e : two 0 = two 4 := by decide +kernel
  have ne : (0 : Scene) ≠ 4 := by decide
  refine ⟨fun h => ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h 0 4 e),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    decide +kernel
  · intro Y k h he
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h 0 4 (Prod.ext e he))


def far (i : Scene) :=
  let s := atSite i
  bit s 0 8 + 2 * bit s 5 8 + 4 * bit s 6 8 + 8 * bit s 8 13
def pigment : Nat → Fin 5
  | 2 | 6 | 12 => 1
  | 14 | 15 => 2
  | 1 | 4 => 3
  | 7 => 4
  | _ => 0
def clique (j : Fin 5) : Nat := ([0,1,2,7,15] : List Nat)[j.val]?.getD 0

/-- A single encoder for the other four order tests has a five-vertex clique.
Each pair can use a different common value of the three shared tests. -/
theorem fiveWay :
    Recover (fun i => (coreBits i,pigment (far i))) allowed ∧
    ∀ {Y : Type} (code : Nat → Y), Recover (fun i => (coreBits i,code (far i))) allowed →
      Function.Injective (fun j => code (clique j)) := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    decide +kernel
  · intro Y code h a b e
    have pairs : ∀ x y, x ≠ y → ∃ i j, coreBits i = coreBits j ∧
        far i = clique x ∧ far j = clique y ∧ allowed i ≠ allowed j := by decide +kernel
    apply Classical.byContradiction
    intro ne
    obtain ⟨i,j,c,u,v,g⟩ := pairs a b ne
    exact g ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h i j
      (Prod.ext c (by rw [u,v]; exact e)))


def withoutFirst (i : Scene) := (coreBits i, cross (atSite i) / 2)
def first (i : Scene) := edgeBit (atSite i) 0 2

/-- The first pulse transition changes one remote test. This test is indispensable
even with the other six reports and is sufficient as their only supplement. -/
theorem handoff : (allowed 9 = [5] ∧ allowed 10 = [4] ∧
    withoutFirst 9 = withoutFirst 10 ∧ first 9 = true ∧ first 10 = false) ∧
    ¬ Recover withoutFirst allowed ∧
    Recover (fun i => (withoutFirst i, first i)) allowed ∧
    ∀ {Y : Type} (k : Scene → Y), Recover (fun i => (withoutFirst i,k i)) allowed →
      k 9 ≠ k 10 := by
  have e : withoutFirst 9 = withoutFirst 10 := by decide +kernel
  have ne : allowed 9 ≠ allowed 10 := by decide +kernel
  refine ⟨by decide +kernel,fun h => ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h 9 10 e),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    decide +kernel
  · intro Y k h he
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h 9 10 (Prod.ext e he))

#print axioms handoff
#print axioms fiveWay
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms elsewhere
#print axioms necessary
#print axioms threeWay
#print axioms fourWay
#print axioms localChoice
#print axioms actionBit
#print axioms horizon
end Succession
