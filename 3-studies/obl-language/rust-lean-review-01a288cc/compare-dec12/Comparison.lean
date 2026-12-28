import Capacity
import Diagonal
import Fan

/- A bridge between the December 12 Wire and Term languages, and a limit
   on compressing ports. All dependencies come from the historical sources. -/
namespace CompareDec12
open Obelisk.One Obelisk.Execution Obelisk.Composition
open Obelisk.Computation (nandBit)
abbrev Formula := Obelisk.Computation.Wire
variable {P X : Type} {H : Op P} {i o e : P}
def encode (i o : P) (b : Bool) : P := if b then i else o

/-- Use the same term as Diagonal.switchTerm with any variable type. -/
def flipAt (i o e : P) (t : Term P X) : Term P X :=
  .op (.fixed e)
    (.op t (.op (.fixed i) (.op (.fixed o) t (.fixed i)) (.fixed o)) (.fixed e))
    (.fixed i)

theorem sameSwitch (i o e : P) (t : Term P Unit) :
    flipAt i o e t = Diagonal.switchTerm i o e t := rfl

def gate (i o e : P) (u v : Term P X) : Term P X :=
  flipAt i o e (.op u (.fixed e) v)

def lower (i o e : P) : Formula X → Term P X
  | .input x => .var x
  | .ref b => .fixed (encode i o b)
  | .join u v => gate i o e (lower i o e u) (lower i o e v)

variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

open Classical
theorem flip_eval (t : Term P X) (v : X → P) :
    eval H (flipAt i o e t) v = (if eval H t v = i then o else i) := by
  classical
  change s H e (reply H i o e (eval H t v)) i = _
  obtain ⟨first,other⟩ := two_values h io ie oe
  by_cases eq : eval H t v = i
  · rw [ite_eq_left eq,eq,first]
    exact (h.fourth i o e io ie oe).2.2.2.2.1
  · rw [ite_eq_right eq,other _ eq,diag]; rfl

theorem gate_eval (u v : Term P X) (ρ : X → P) (a b : Bool)
    (hu : eval H u ρ = encode i o a) (hv : eval H v ρ = encode i o b) :
    eval H (gate i o e u v) ρ = encode i o (nandBit a b) := by
  have law := (axiom_iff H).mp h
  have room := of_triple io ie oe
  have a0 := law.anchor room o e oe
  have a1 := law.anchor room i e ie
  have ab := (h.fourth o e i oe io.symm ie.symm).2.2.1
  have ba := (h.fourth i e o ie io oe.symm).1
  rw [gate,flip_eval h io ie oe,eval,hu,hv,eval]
  cases a <;> cases b <;> simp [encode,nandBit,a0,a1,ab,ba,io.symm]

theorem lower_correct (w : Formula X) (x : X → Bool) :
    eval H (lower i o e w) (encode i o ∘ x) =
      encode i o (Obelisk.Computation.Wire.value x w) := by
  induction w with
  | input => rfl
  | ref => rfl
  | join u v hu hv => exact gate_eval h io ie oe _ _ _ _ _ hu hv

/-- Both semantics give identical Boolean results for all valid frames.
    The private charge witnesses need not be supplied as port inputs. -/
theorem same_answer {f t b : ObeliskV6.Cocycles.Z2xZ2.G}
    (fr : Obelisk.Computation.frame f t b = true) (w : Formula X) (x : X → Bool) (y : Bool) :
    Obelisk.Computation.Wire.admits f t b (Obelisk.Computation.bit f t ∘ x) w
      (Obelisk.Computation.bit f t y) ↔
      eval H (lower i o e w) (encode i o ∘ x) = encode i o y := by
  rw [Obelisk.Computation.Wire.exact_output fr,lower_correct h io ie oe]
  rw [(Obelisk.Computation.distinct f t b fr).eq_iff]
  cases y <;> cases Obelisk.Computation.Wire.value x w <;> simp [encode,io,io.symm]

/-- One Boolean output of any fixed-width state transition. The same formula
    can be interpreted by the charge network or translated to clean port code. -/
theorem clean_bit {A : P → Prop} (yes : ∃ p, A p) (n : ℕ) (g : (Fin n → Bool) → Bool) :
    ∃ F : (Fin n → P) → P, Clean H A i o e F ∧
      ∀ x : Fin n → Bool, F (encode i o ∘ x) = encode i o (g x) := by
  let w := Obelisk.Computation.Wire.compile n g
  refine ⟨eval H (lower i o e w), (complete h io ie oe yes _).mpr ⟨_,rfl⟩, ?_⟩
  intro x
  unfold w
  rw [lower_correct h io ie oe,Obelisk.Computation.Wire.correct]

/-- A single nonconstant observation plus all fixed-anchor exchanges
    prevents any nontrivial state identification, even for one step. -/
theorem no_merge {R : Type} (q : P → R) (Q : P → Prop) (live : Informative Q)
    (sound : ∀ u v, q u = q v → ∀ a b, a ≠ b →
      (Q (s H a b u) ↔ Q (s H a b v))) : Function.Injective q := by
  intro u v eq
  by_contra ne
  obtain ⟨a,b,ab,no,yes⟩ := orient h (of_triple io ie oe) ne live
  exact no ((sound u v eq a b ab).mpr yes)

theorem no_finite_record {R : Type} [Finite R] (q : P → R) (Q : P → Prop)
    (live : Informative Q) :
    ∃ u v a b, q u = q v ∧ a ≠ b ∧ ¬ Q (s H a b u) ∧ Q (s H a b v) := by
  have : Infinite P := h.infinite io ie oe
  have notinj : ¬ Function.Injective q := fun inj =>
by
      have : Finite P := Finite.of_injective q inj
      exact not_finite P
  unfold Function.Injective at notinj
  push Not at notinj
  obtain ⟨u,v,eq,ne⟩ := notinj
  obtain ⟨a,b,ab,no,yes⟩ := orient h (of_triple io ie oe) ne live
  exact ⟨u,v,a,b,eq,ab,no,yes⟩
#print axioms same_answer
#print axioms clean_bit
#print axioms lower_correct
#print axioms no_merge
#print axioms no_finite_record
end CompareDec12
