/-
OneRun.lean -- two additions to OneMark.lean. Lean 4.15.0 core only. No `sorry`. Imports OneMark.
-/
import OneMark
namespace OneRun
open Finite (Item Allowed)
open Past (mean2 B2 XY oth)
open OneMark
/-- **One endless run leaves nothing out.** (`OneMark.one_mark` gives a run for each thing; this gives one run for all.) -/
theorem one_run : ∃ f : Nat → St, f 0 = init ∧ (∀ n, Reach (f n) (f (n+1))) ∧ ∀ w, XY w → Allowed mean2 B2 w → ∃ n, w ∈ (f n).L := by
  let Ok := fun s : St => ∀ i, i < 2 → Item.start i ∈ s.L
  have nxt : ∀ (s : {s : St // Ok s}) (w : Item), ∃ t : {s : St // Ok s}, Reach s.1 t.1 ∧ (XY w → Allowed mean2 B2 w → w ∈ t.1.L) := by
    rintro ⟨s, ok⟩ w; by_cases h : XY w ∧ Allowed mean2 B2 w
    · obtain ⟨t, r, g, a⟩ := all_made w h.1 h.2 s ok
      have ok' : Ok t := fun i hi => g _ (ok i hi)
      exact ⟨⟨t, ok'⟩, r, fun _ _ => on_list ok' w h.1 a⟩
    · exact ⟨⟨s, ok⟩, .refl s, fun a b => absurd ⟨a, b⟩ h⟩
  have ok0 : Ok init := by intro i h; rcases (by omega : i = 0 ∨ i = 1) with e | e <;> subst e <;> simp [init]
  let f : Nat → {s : St // Ok s} := fun n => Nat.rec ⟨init, ok0⟩ (fun n s => Classical.choose (nxt s (Past.one n))) n
  have hf : ∀ n, Reach (f n).1 (f (n+1)).1 ∧ (XY (Past.one n) → Allowed mean2 B2 (Past.one n) → Past.one n ∈ (f (n+1)).1.L) := fun n => Classical.choose_spec (nxt (f n) (Past.one n))
  refine ⟨fun n => (f n).1, rfl, fun n => (hf n).1, fun w a b => ?_⟩
  obtain ⟨n, e⟩ := Past.a_run_makes_all.2 w a b
  exact ⟨n+1, by have := (hf n).2 (by rw [e]; exact a) (by rw [e]; exact b); rw [e] at this; exact this⟩
/-- the same step, but the hand may also take the thing at the mark -/
inductive Take : St → St → Prop where
  | hold (s : St) (a : Item) : a ∈ s.L → Take s ⟨s.L, a⟩
  | act (s : St) (b : Item) : b ∈ s.L → oth s.h b = true → Take s ⟨s.L ++ [.made s.h b], s.h⟩
/-- **Then nothing needs to be made again:** if a and b are on the list and other, two steps put [a, b] at the end, and nothing else is added. -/
theorem no_repeat_needed (s : St) (a b : Item) (ha : a ∈ s.L) (hb : b ∈ s.L) (o : oth a b = true) : ∃ t, Take s t ∧ Take t ⟨s.L ++ [.made a b], a⟩ :=
  ⟨⟨s.L, a⟩, .hold s a ha, .act ⟨s.L, a⟩ b hb o⟩
#print axioms one_run
#print axioms no_repeat_needed
end OneRun
