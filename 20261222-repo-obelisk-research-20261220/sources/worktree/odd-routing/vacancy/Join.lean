import Limits
import SeparateLift

namespace Separate
open Obelisk.Readings.MixedWrites.Persistent (V F)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
open Site
set_option maxHeartbeats 3000000

-- Correctness for every opening and every persistent register law under study.
-- The Boolean b describes the receiver that actually fired at the fork.
-- No rule sees this Boolean.
def terminals (a b : V) (across : Bool) :=
  let l := Vacancy.pair a b (if across then [true,false,false,true] else [true,true])
  let m := Vacancy.pair a b (if across then [true,false,true] else [true,true,true,true])
  Vacancy.comparePair l m
def verdict (s : Board) := view s p == view s q1
theorem experiment (k : Law) (a b : V) (ok : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b)
    (s : Board) (startOK : view s = ink a b ∘ start) (across : Bool) :
    let endState := run k s (allWrites across)
    Forced k (ink a b) (readyAt k s across) (route across) ∧
    (view endState p,view endState q1) = terminals a b across ∧
    view endState r1 = F (view endState p) (view endState q1) ∧
    verdict endState = !across ∧
    (∀ i, i ≠ p → i ≠ q1 → i ≠ r1 → endState i = s i) := by
  obtain ⟨clean,p1,p2,p3⟩ := result k (palette _ _ ok) s startOK across
  have g : ∀ i j : V, i ≠ 0 → j ≠ 0 → i ≠ j → ∀ z : Bool,
      let a1 := ink i j (if z then 1 else 3)
      let b1 := ink i j (if z then 2 else 3)
      (a1,b1) = terminals i j z ∧ ink i j 3 = F a1 b1 ∧ (a1 == b1) = !z := by
    decide +kernel
  have g0 := g a b ok.1 ok.2.1 ok.2.2 across
  refine ⟨(dispatch k (palette _ _ ok) s startOK across).2.2.2.1,?_,?_,?_,clean⟩
  · rw [p1,p2]; exact g0.1
  · rw [p1,p2,p3]; exact g0.2.1
  · rw [verdict,p1,p2]; exact g0.2.2

-- Two admissible futures from the very same complete board. One more
-- actual event identifies the branch. This is information about a choice,
-- not a resource consulted by the completion.
theorem forkInformation (k : Law) (a b : V) (ok : a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b)
    (s : Board) (h : view s = ink a b ∘ start) :
    let before := fun _ : Bool => fire k (fire k s first) retire
    let answer := fun v => verdict (run k s (allWrites v))
    ¬ Reads before answer ∧
    Reads (fun v => occ (view (readyAt k s v)) u) answer ∧
    ∀ (Z : Type) (extra : Bool → Z), Reads (fun v => (before v,extra v)) answer →
      extra true ≠ extra false := by
  intro before answer
  have resp (v : Bool) : answer v = !v := (experiment k a b ok s h v).2.2.2.1
  have d : answer true ≠ answer false := by rw [resp,resp]; decide
  have cutValue (v : Bool) : occ (view (readyAt k s v)) u = v := by
    have c := palette a b ok
    have h1 := (stepView k c s start first 3 h (by decide)).2
    have h2 := (stepView k c _ born retire 1 h1 (by decide)).2
    have h3 := (stepView k c _ hole (fork v) 1 h2 (by cases v <;> decide)).2
    unfold readyAt
    rw [h3]
    cases v
    · rfl
    · change (a != 0) = true
      exact bne_iff_ne.mpr ok.1
  refine ⟨fun h0 => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h0 true false rfl),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h0
    rw [cutValue,cutValue] at h0
    exact congrArg answer h0
  · intro Z extra h0 z
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h0 true false (Prod.ext rfl z))
