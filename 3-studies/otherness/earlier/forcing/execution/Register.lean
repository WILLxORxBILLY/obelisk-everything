import Terms
import Threshold
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card

/-! The old reversible register model. Inputs may supply parameters and
data. A fixed register circuit produces a term in those inputs. -/
namespace Obelisk.Execution
open Obelisk.One Obelisk.Duplication.Machine Function
variable {I P X : Type} [DecidableEq I] {H : Op P} {A : P → Prop}

/-- Reversal is available inside the very same machine class. -/
theorem reverse_built (h : Axiom H) {f : (I → P) → (I → P)} (hf : Built H A f) :
    ∃ g, Built H A g ∧ LeftInverse g f ∧ RightInverse g f := by
  induction hf with
  | route d =>
    refine ⟨_,.route d.symm,?_,?_⟩ <;> intro v <;> funext j <;> simp
  | fixed a b =>
    refine ⟨_,.fixed a b,?_,?_⟩ <;> intro v <;> funext j <;>
      exact ((axiom_iff H).mp h).twice _ _ _
  | live a ha r t ne =>
    have inv := gate_twice (H:=H) h a ne
    exact ⟨_,.live a ha r t ne,inv,inv⟩
  | seq _ _ m n =>
    obtain ⟨u,hu,l,r⟩ := m
    obtain ⟨w,hw,p,q⟩ := n
    exact ⟨_,.seq hw hu,fun x => by simp only [comp_apply,p _,l _],fun x => by simp only [comp_apply,r _,q _]⟩

/-- No machine instruction adds a new term operation. -/
theorem reify {f : (I → P) → (I → P)} (hf : Built H A f)
    (args : I → Term P X) :
    ∃ out : I → Term P X, ∀ v j, eval H (out j) v = f (fun k => eval H (args k) v) j := by
  induction hf generalizing args with
  | route d => exact ⟨fun j => args (d j),fun _ _ => rfl⟩
  | fixed a b => exact ⟨fun j => .op (.fixed (a j)) (.fixed (b j)) (args j),fun _ _ => rfl⟩
  | live a _ r t _ =>
    refine ⟨fun j => if j = t then .op (.fixed a) (args r) (args t) else args j, ?_⟩
    intro v j
    by_cases jt : j = t <;> simp [gate,jt,eval]
  | @seq f g _ _ hf hg =>
    obtain ⟨u,hu⟩ := hf args
    obtain ⟨w,hw⟩ := hg u
    exact ⟨w,fun v j => by rw [hw,comp_apply,show (fun k => eval H (u k) v) =
      f (fun k => eval H (args k) v) from funext (hu v)]⟩

/-- A chosen label can be prepared by one fixed exchange on a blank. -/
theorem write_fixed (h : Axiom H) (room : Room P) (z : I) (o p : P) :
    ∃ f, Built H A f ∧ ∀ v : I → P, v z = o → f v = update v z p := by
  obtain ⟨a,b,hit⟩ : ∃ a b, s H a b o = p := by
    by_cases eq : o = p
    · exact ⟨o,o,by simp [eq]⟩
    obtain ⟨a,oa,pa⟩ := room o p eq
    exact ⟨a,_,(h.fourth o p a eq oa pa).2.2.2.2.1⟩
  refine ⟨_,.fixed (fun _ => a) (fun j => if j = z then b else a),?_⟩
  intro v blank
  funext j
  by_cases jz : j = z <;> simp [jz,blank,hit]

/-- A layout reserves three registers for the old copying word.
Input labels need not be distinct. -/
structure Layout (I X : Type) where
  input : X → I
  c : I
  b : I
  d : I
  cb : c ≠ b
  cd : c ≠ d
  bd : b ≠ d
  clean : ∀ x, input x ≠ c ∧ input x ≠ b ∧ input x ≠ d

namespace Layout

def Spare (L : Layout I X) (z : I) :=
  z ≠ L.c ∧ z ≠ L.b ∧ z ≠ L.d ∧ ∀ x, L.input x ≠ z

structure Ready (L : Layout I X) (i o e : P) (M : Finset I) (v : I → P) : Prop where
  atC : v L.c = i
  atB : v L.b = o
  atD : v L.d = e
  blank : ∀ y ∈ M, v y = o

variable {L : Layout I X} {i o e : P} {M : Finset I} {z : I} {v : I → P}

theorem Ready.change (r : L.Ready i o e M v) (s : L.Spare z) (free : z ∉ M) (p : P) :
    L.Ready i o e M (update v z p) := by
  refine ⟨?_,?_,?_,?_⟩
  · rw [update_of_ne s.1.symm,r.atC]
  · rw [update_of_ne s.2.1.symm,r.atB]
  · rw [update_of_ne s.2.2.1.symm,r.atD]
  · intro y hy
    rw [update_of_ne (show y ≠ z from fun eq => free (eq ▸ hy)),r.blank y hy]

theorem Spare.read (s : L.Spare z) (v : I → P) (p : P) :
    update v z p ∘ L.input = v ∘ L.input := by
  funext x
  exact update_of_ne (s.2.2.2 x) p v

def Writes (L : Layout I X) (H : Op P) (A : P → Prop) (i o e : P)
    (M : Finset I) (z : I) (t : Term P X) : Prop :=
  ∃ f, Built H A f ∧ ∀ v, L.Ready i o e M v → v z = o →
    f v = update v z (eval H t (v ∘ L.input))

end Layout
end Obelisk.Execution
#print axioms Obelisk.Execution.reverse_built
#print axioms Obelisk.Execution.reify
#print axioms Obelisk.Execution.write_fixed
