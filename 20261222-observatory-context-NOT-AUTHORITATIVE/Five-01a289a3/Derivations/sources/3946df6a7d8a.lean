import Obelisk
import Obelisk.Readings.Continuations
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Linarith

namespace Excess

/-- Surjectivity passes to every coarsened observation, for arbitrary rows. -/
theorem compress {X W U : Type} (read : X → W) (test : W → U)
    (h : Function.Surjective read) (g : Function.Surjective test) :
    Function.Surjective (test ∘ read) := by
  intro u
  obtain ⟨w,rfl⟩ := g u
  obtain ⟨x,rfl⟩ := h w
  exact ⟨x,rfl⟩

/-- Each missed compressed word destroys a full fibre, regardless of multiplicities. -/
theorem missing_cylinder {X W U : Type} [Fintype W]
    (read : X → W) (test : W → U) (u : U)
    [DecidablePred fun w => test w = u]
    [DecidablePred fun w => ¬ ∃ x, read x = w]
    (h : ¬ ∃ x, test (read x) = u) :
    Fintype.card {w // test w = u} ≤ Fintype.card {w // ¬ ∃ x, read x = w} := by
  let f : {w // test w = u} → {w // ¬ ∃ x, read x = w} :=
    fun w => ⟨w.val, by
      rintro ⟨x,hx⟩
      exact h ⟨x, (congrArg test hx).trans w.property⟩⟩
  exact Fintype.card_le_of_injective f (fun _ _ e => Subtype.ext (congrArg (fun z : {w // ¬ ∃ x, read x = w} => z.val) e))

/-- A conditional parity that can be decoded from a constant read prevents coverage. -/
theorem parity_loss {X W : Type} (word : X → W) (p : X → Bool) (w : W)
    (d : {b // ∃ _ : {x // word x = w}, () = b} → Bool)
    (h : ∀ x : {x // word x = w}, d ⟨(),x,rfl⟩ = p x.val) :
    ¬ Function.Surjective (fun x => (word x,p x)) := by
  intro sur
  obtain ⟨i,hi⟩ := sur (w,true)
  obtain ⟨j,hj⟩ := sur (w,false)
  have e := (Obelisk.recovery_iff_constant_on_fibres
    (fun _ : {x // word x = w} => ()) (fun x => p x.val)).mp ⟨d,h⟩
  have eq : p i = p j := e ⟨i,congrArg Prod.fst hi⟩ ⟨j,congrArg Prod.fst hj⟩ rfl
  have a : p i = true := congrArg Prod.snd hi
  have b : p j = false := congrArg Prod.snd hj
  simp [a,b] at eq

/-- A cover costs as many distinct probes as there are exclusive obligations. -/
theorem private_lower {A P : Type} [Fintype A] [Fintype P]
    (reject : A → P → Prop) (hits : ∀ a, ∃ p, reject a p)
    (separate : ∀ a b p, reject a p → reject b p → a = b) :
    Fintype.card A ≤ Fintype.card P := by
  let pick := fun a => Classical.choose (hits a)
  have hp : ∀ a, reject a (pick a) := fun a => Classical.choose_spec (hits a)
  apply Fintype.card_le_of_injective pick
  intro a b e
  exact separate a b (pick b) (e ▸ hp a) (hp b)

/-- Either rounding breaks a balanced singleton, or the rounded tuple loses
    at least 2^25 full words on a smaller cut. The rational bound 1881 is
    above 252 / (1 - sqrt 3 / 2). -/
theorem scaled_bound (t : ℤ) (a b c d : ℤ)
    (ha : a ≤ 1881*t) (hb : b ≤ 1881*t) (hc : c ≤ 1881*t) (hd : d ≤ 1881*t)
    (loss : 16777216 ≤ a+t ∨ 33554432 ≤ a+b+c+d+t) :
    4460 ≤ t := by
  rcases loss with h|h <;> omega

open ObeliskSearch
theorem future {I P : Type} (E : I → P → Prop) (h : Irredundant E)
    (s t : P → Prop) (same : ∀ i, Hit (E i) s ↔ Hit (E i) t) :
    SameFuture E s t := (memory_iff h s t).mpr same

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms compress
#print axioms missing_cylinder
#print axioms parity_loss
#print axioms private_lower
#print axioms scaled_bound
#print axioms future
end Excess
