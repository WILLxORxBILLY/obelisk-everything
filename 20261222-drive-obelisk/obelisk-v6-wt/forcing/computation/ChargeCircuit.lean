import ChargeGate
import Mathlib.Data.Fin.Tuple.Basic

/-! Formulas here are instructions for wiring copies of the very same
otherness network. All private ports are fresh at every occurrence.
A leaf connects to an input terminal or to one of the reference ports. -/
namespace Obelisk.Computation
open ObeliskV6.Cocycles.Z2xZ2

inductive Wire (I : Type) where
  | input (i : I)
  | ref (b : Bool)
  | join (u v : Wire I)

namespace Wire
variable {I J : Type}

def value (x : I → Bool) : Wire I → Bool
  | .input i => x i
  | .ref b => b
  | .join u v => nandBit (value x u) (value x v)

/-- Definitions use reference and input wires, conjunction and private
ports. No Boolean gate is used in this relation. -/
def admits (f t s : G) (inputs : I → G) : Wire I → G → Prop
  | .input i, out => out = inputs i
  | .ref b, out => out = bit f t b
  | .join u v, out => ∃ a b : G, admits f t s inputs u a ∧
      admits f t s inputs v b ∧ Gate f t s a b out

theorem exact_output {f t s : G} (h : frame f t s = true) (w : Wire I)
    (x : I → Bool) (out : G) :
    admits f t s (bit f t ∘ x) w out ↔ out = bit f t (value x w) := by
  induction w generalizing out with
  | input i => rfl
  | ref b => rfl
  | join u v hu hv =>
    simp only [admits,hu,hv,value]
    constructor
    · rintro ⟨a,b,rfl,rfl,ok⟩
      exact (gate_iff h _ _ _).mp ok
    · intro e
      exact ⟨_,_,rfl,rfl,(gate_iff h _ _ _).mpr e⟩

def rename (r : I → J) : Wire I → Wire J
  | .input i => .input (r i)
  | .ref b => .ref b
  | .join u v => .join (rename r u) (rename r v)

theorem rename_value (r : I → J) (x : J → Bool) (w : Wire I) :
    value x (rename r w) = value (x ∘ r) w := by
  induction w with
  | input i => rfl
  | ref b => rfl
  | join u v hu hv => simp only [rename,value,hu,hv]

def mux (c u v : Wire I) : Wire I :=
  .join (.join c u) (.join (.join c c) v)

private theorem mux_bool : ∀ c u v : Bool,
    nandBit (nandBit c u) (nandBit (nandBit c c) v) = if c then u else v := by
  decide

theorem mux_value (x : I → Bool) (c u v : Wire I) :
    value x (mux c u v) = if value x c then value x u else value x v := by
  simp only [mux,value,mux_bool]

/-- Split on the first free terminal until there are no inputs left. -/
def compile : (n : ℕ) → ((Fin n → Bool) → Bool) → Wire (Fin n)
  | 0, g => .ref (g Fin.elim0)
  | n+1, g =>
    mux (.input 0)
      (rename Fin.succ (compile n (fun xs => g (Fin.cons true xs))))
      (rename Fin.succ (compile n (fun xs => g (Fin.cons false xs))))

theorem correct (n : ℕ) (g : (Fin n → Bool) → Bool) (x : Fin n → Bool) :
    value x (compile n g) = g x := by
  induction n with
  | zero =>
    rw [compile,value]
    exact congrArg g (funext fun i => Fin.elim0 i)
  | succ n ih =>
    rw [compile,mux_value,value,rename_value,rename_value,ih,ih]
    have eta : Fin.cons (x 0) (x ∘ Fin.succ) = x := Fin.cons_self_tail x
    cases e : x 0 <;> rw [e] at eta <;> exact congrArg g eta

/-- A single wiring per truth table, valid in every choice of charge frame.
This is a finite expressivity theorem with no bound on formula size. -/
theorem universal (n : ℕ) (g : (Fin n → Bool) → Bool) :
    ∃ w : Wire (Fin n), ∀ f t s : G, frame f t s = true →
      ∀ (x : Fin n → Bool) (out : G),
      admits f t s (bit f t ∘ x) w out ↔ out = bit f t (g x) := by
  refine ⟨compile n g,?_⟩
  intro f t s h x out
  rw [exact_output h, correct]

end Wire
end Obelisk.Computation
#print axioms Obelisk.Computation.Wire.exact_output
#print axioms Obelisk.Computation.Wire.correct
#print axioms Obelisk.Computation.Wire.universal
