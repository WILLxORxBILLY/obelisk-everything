import Evaluator

/-! When a reversible machine yields finitely many answers, its other
outputs must still attain infinitely many states on a nontrivial frame. -/
namespace Obelisk.Execution
open Obelisk.One Obelisk.Duplication.Machine Function
variable {P R I : Type} {H : Op P} {A : P → Prop} {i o e : P}

theorem separate_fiber {answer : P → P} {rest : P → R}
    (recover : Injective (fun x => (answer x,rest x))) (y : P) :
    Set.InjOn rest {x | answer x = y} := by
  intro x hx z hz eq
  exact recover (Prod.ext ((show answer x = y from hx).trans (Eq.symm hz)) eq)

variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem residual_infinite {answer : P → P} {rest : P → R}
    (recover : Injective (fun x => (answer x,rest x))) (small : (Set.range answer).Finite) :
    (Set.range rest).Infinite := by
  have inf := h.infinite io ie oe
  intro finite
  have a := Set.finite_coe_iff.mpr small
  have b := Set.finite_coe_iff.mpr finite
  let both : P → Set.range answer × Set.range rest :=
    fun x => (⟨answer x,x,rfl⟩,⟨rest x,x,rfl⟩)
  have unique : Injective both := fun x y eq => recover
    (congrArg (fun p : Set.range answer × Set.range rest => (p.1.val,p.2.val)) eq)
  have c := Finite.of_injective both unique
  exact not_finite P

/-- All registers except the designated answer, even when scratch is
allowed to finish in arbitrary states. -/
theorem register_trace [DecidableEq I] {f : (I → P) → (I → P)}
    (hf : Built H A f) {load : P → I → P} (distinct : Injective load)
    (out : I) (small : (Set.range (fun x => f (load x) out)).Finite) :
    (Set.range (fun x (j : {j : I // j ≠ out}) => f (load x) j.val)).Infinite := by
  apply residual_infinite h io ie oe _ small
  intro x y eq
  apply distinct
  apply (invertible h hf).injective
  funext j
  by_cases ne : j = out
  · subst j
    exact congrArg Prod.fst eq
  · exact congrFun (congrArg Prod.snd eq) ⟨j,ne⟩

/-- One retained port always suffices. It is unbounded as a set of
possible values, even when the output has just two possible values. -/
theorem bit_boundary (yes : ∃ a, A a) :
    ∃ t : Term P Unit, Clean H A i o e (eval H t) ∧
      (∀ x, eval H t (fun _ => x) = i ∨ eval H t (fun _ => x) = o) ∧
      (∀ x, eval H t (fun _ => x) ≠ x) ∧
      ∀ r : P → R, Injective (fun x => (eval H t (fun _ => x),r x)) →
        (Set.range r).Infinite := by
  let t := Diagonal.switchTerm i o e (.var ())
  have spec := (Diagonal.binary_optimal h io ie oe).2.1
  refine ⟨t,(complete h io ie oe yes _).mpr ⟨t,rfl⟩,fun x => (spec x).1,
    fun x => (spec x).2,fun r inj => residual_infinite h io ie oe inj ?_⟩
  apply (Set.finite_singleton o |>.insert i).subset
  rintro _ ⟨x,rfl⟩
  exact (spec x).1

end Obelisk.Execution
#print axioms Obelisk.Execution.separate_fiber
#print axioms Obelisk.Execution.residual_infinite
#print axioms Obelisk.Execution.register_trace
#print axioms Obelisk.Execution.bit_boundary
