import Obelisk
import Obelisk.Readings.Continuations

namespace Ceiling
-- A bijection of Boolean function spaces preserving zero and AND sends
-- singletons to singletons. Pull one output coordinate back to the input.
theorem evalPoint {X : Type} (T : (X → Prop) → (X → Prop))
    (onto : Function.Surjective T) (inj : Function.Injective T)
    (zero : T (fun _ => False) = (fun _ => False))
    (prod : ∀ f g, T (fun i => f i ∧ g i) = fun i => T f i ∧ T g i)
    (x : X) : ∃ y, ∀ f, T f x ↔ f y := by
  obtain ⟨u, hu⟩ := onto (fun i => i = x)
  have ex : ∃ y, u y := by
    apply Classical.byContradiction; intro h
    have uz : u = fun _ => False := funext fun i => propext
      ⟨fun hi => h ⟨i,hi⟩,False.elim⟩
    have hh : T u x := by rw [hu]
    rw [uz,zero] at hh
    exact hh
  obtain ⟨y, hy⟩ := ex
  refine ⟨y, fun f => ⟨fun hf => ?_, fun hf => ?_⟩⟩
  · have h : (fun i => u i ∧ f i) = u := by
      apply inj
      rw [prod,hu]
      exact funext fun i => propext ⟨And.left,fun e => ⟨e,e.symm ▸ hf⟩⟩
    exact ((congrFun h y).mpr hy).2
  · apply Classical.byContradiction; intro hn
    have h : (fun i => u i ∧ f i) = fun _ => False := by
      apply inj
      rw [prod,hu,zero]
      exact funext fun i => propext ⟨fun ⟨e,hi⟩ => hn (e ▸ hi),False.elim⟩
    exact (congrFun h y).mp ⟨hy,hf⟩

theorem decode {X Y Z : Type} (read : X → Y) (goal : X → Z)
    (h : ∀ x y, read x = read y → goal x = goal y) :
    ∃ d : {y // ∃ x, read x = y} → Z, ∀ x, d ⟨read x,x,rfl⟩ = goal x :=
  (Obelisk.recovery_iff_constant_on_fibres read goal).mpr h

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms evalPoint
#print axioms decode
end Ceiling
