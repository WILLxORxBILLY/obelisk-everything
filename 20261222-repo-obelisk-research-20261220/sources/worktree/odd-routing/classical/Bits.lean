import Proper
/-! Additional preparation and readout choices. Fix one proper reduction
per trial and sample a fair binary nuisance variable. No joint readout
or switching between reductions is allowed in this variant. -/
namespace Joint
open Shared Spare ObeliskV6.Bridges.ReturnRecovery

def lowBit (i : V) := decide (i.val % 2 = 1)
def seed (x coin : Bool) : V :=
  if coin then (if x then 3 else 2) else (if x then 1 else 0)
def encode (x y coin : Bool) := mix (x ^^ y) (seed x coin)
def answer1 (x : Cell) := lowBit x.2
def answer2 (x : Half) := lowBit x.1.2

theorem questions : ∀ x y coin, answer1 (plain (encode x y coin)) = x ∧
    answer2 (twist (encode x y coin)) = y := by decide +kernel

theorem balanced : (∀ i : V, seed (lowBit i) (decide (i.val ≥ 2)) = i) ∧
    (∀ p x c, encode x (x ^^ p) c = mix p (seed x c)) ∧
    (∀ x c, (lowBit (seed x c), decide ((seed x c).val ≥ 2)) = (x,c)) := by
  decide +kernel

theorem properFirst : Proper first := by
  exact ⟨pt 0 0,pt 0 1,by decide,rfl⟩
theorem properOther : Proper other := by
  exact ⟨pt 0 0,pt 1 2,by decide,rfl⟩
theorem sharedTest : Strong Q ∧ Strong second ∧ Proper first ∧ Proper other :=
  ⟨qs,secondStrong,properFirst,properOther⟩

abbrev Input := Bool × V
def parityOf (i : Input) := i.1
def record {Z : Type} {m : Device Z} (r : Reduction (enlarged 3) m) (i : Input) (w : W) :=
  r.get (run (write 3) (mix i.1 i.2) w)

theorem noParity {Z : Type} {m : Device Z} (r : Reduction (enlarged 3) m)
    (h : Strong m) (p : Proper r) : ¬ Decode (record r) parityOf := by
  obtain ⟨z,_,e⟩ := sameEnsembles r h p
  intro d
  have g := (Obelisk.recovery_iff_constant_on_fibres _ _).mp d (false,0) (true,z ^^^ 0) (funext (e 0))
  exact Bool.noConfusion g

theorem needTwo {Z Y : Type} {m : Device Z} (r : Reduction (enlarged 3) m)
    (h : Strong m) (p : Proper r) (extra : Input → Y)
    (d : Decode (fun i => (record r i, extra i)) parityOf) :
    ∃ i j, extra i ≠ extra j := by
  obtain ⟨z,_,e⟩ := sameEnsembles r h p
  refine ⟨(false,0),(true,z ^^^ 0),fun g => ?_⟩
  exact Bool.noConfusion ((Obelisk.recovery_iff_constant_on_fibres _ _).mp d
    (false,0) (true,z ^^^ 0) (Prod.ext (funext (e 0)) g))

def bit1 (i : Input) := answer1 (plain (mix i.1 i.2))
def bit2 (i : Input) := answer2 (twist (mix i.1 i.2))
theorem twoAnswers : ∀ p i, (bit1 (p,i) ^^ bit2 (p,i)) = p := by decide
theorem binaryRepair : Decode (fun i => (record first i,bit2 i)) parityOf := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j h
  have a : bit1 i = bit1 j := congrArg answer1 (congrFun (congrArg Prod.fst h) [])
  have b : bit2 i = bit2 j := congrArg (fun p : (W → Cell) × Bool => p.2) h
  unfold parityOf
  rw [← twoAnswers i.1 i.2,← twoAnswers j.1 j.2]
  change (bit1 i ^^ bit2 i) = (bit1 j ^^ bit2 j)
  rw [a,b]

/-- With perfect decoding, any hidden variable that fixes both answers
already fixes parity. Equal supports for the two parity mixtures fail.
This statement uses supports, without a probability library. -/
theorem differentSupports {Z : Type} (can : Input → Z → Prop)
    (existsState : ∀ i, ∃ z, can i z) (a b : Z → Bool)
    (correct : ∀ i z, can i z → a z = bit1 i ∧ b z = bit2 i) :
    ∃ z, (∃ i, can (false,i) z) ∧ ¬ ∃ j, can (true,j) z := by
  obtain ⟨z,h⟩ := existsState (false,0)
  refine ⟨z,⟨0,h⟩,?_⟩
  rintro ⟨j,t⟩
  have e (p : Bool) (i : V) (u : can (p,i) z) : (a z ^^ b z) = p := by
    rw [(correct _ _ u).1,(correct _ _ u).2,twoAnswers]
  exact Bool.noConfusion ((e false 0 h).symm.trans (e true j t))
end Joint
