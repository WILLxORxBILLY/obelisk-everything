/-
AuditInside.lean -- second check, round 54. Lean 4.15.0, core only. No `sorry`. Imports Inside.
1. `smaller_hides`, `in_step_alone`  claim 1 does not need "all of it" among the laws: fewer laws, more worlds, so still no thing finds "in step" wrong.
2. `same_things_either_way`  more than claim 1: two worlds in which all of it is made hold the same things in the end, whatever their orders. So without a weight on things AT A MOMENT nothing that a thing holds makes "in step" even unlikely.
3. `newest_found_wrong`      against claim 4: "each act uses the thing made last" is a rule on the order, and a thing finds it wrong. (It leaves things out in every world. A rule that leaves all of it possible is hidden: `all_hides_it`.)
   `stopping_is_hidden`      and the other way: "it stops" leaves things out in every world, and no thing finds it wrong.
4. `once_just_twins`         claim 3 made exact: a thing that can be made is there in some world of "each two once, in step" just if it has no twins behind it.
5. `all_there_went_in`       `Start.all_went_in` asks that all start items that there COULD be went into z. What the page says needs this: T, the start items there are, went into z and no others could; then z is sure of all that is less deep in its world, and it does not know T.
-/
import Inside
namespace AuditInside
open Audit44 Th Happen OneLine Clock Sure SureOnce AuditTwins AuditSure Inside
variable {S K : Type}
/-! ## 1. Fewer laws -/
theorem smaller_hides (N : Net S K) {L L' : World (List (Act S)) → Prop} (sub : ∀ W, L W → L' W) (n : ¬ FoundWrong N L) : ¬ FoundWrong N L' := fun ⟨z, r, no⟩ => n ⟨z, r, fun W h l => no W h (sub W l)⟩
theorem in_step_alone (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) : ¬ FoundWrong N fun W => W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ Always (InStep N) W :=
  smaller_hides N (fun _ l => ⟨l.1.1, l.1.2.1, l.1.2.2.1, l.2⟩) (in_step_never N all every)
/-! ## 2. The same things -/
theorem same_things_either_way (N : Net S K) {W W' : World (List (Act S))} (p : Plain N W) (p' : Plain N W') (z : Th S) : (∃ h, W.shows h ∧ There h z) ↔ ∃ h, W'.shows h ∧ There h z :=
  ⟨fun ⟨h, s, t⟩ => p'.2.2.2 z (lawful_right N (p.2.2.1 h s) z t), fun ⟨h, s, t⟩ => p.2.2.2 z (lawful_right N (p'.2.2.1 h s) z t)⟩
/-! ## 3. A rule on the order that a thing finds wrong -/
/-- each act but the first uses what was made last -/
def Newest : List (Act S) → Prop | [] => True | [_] => True | e :: f :: h => (e.1 = made f ∨ e.2 = made f) ∧ Newest (f :: h)
/-- an act of two start items is the first -/
theorem two_starts_first {x y : S} : ∀ {h : List (Act S)}, Newest h → (st x, st y) ∈ h → h.getLast? = some (st x, st y)
  | [], _, m => nomatch m
  | [e], _, m => by rw [List.mem_singleton.1 m]; rfl
  | e :: f :: h, n, m => by
    rcases List.mem_cons.1 m with c | c
    · rw [← c] at n; exact n.1.elim (fun a => nomatch a) fun a => nomatch a
    · have := two_starts_first n.2 c; rw [List.getLast?_cons_cons]; exact this
theorem newest_found_wrong : FoundWrong Clock.bn fun W => Always (Lawful Clock.bn) W ∧ Always Newest W := by
  obtain ⟨r, a, b, _⟩ := such_a_thing
  refine ⟨has_twins, r, fun W h L s t => ?_⟩
  have m := it_tells Clock.bn (L.1 h s) has_twins t
  have p := two_starts_first (L.2 h s) (m _ a); have q := two_starts_first (L.2 h s) (m _ b)
  rw [p] at q; injection q with q; injection q with q _; injection q with q; cases q
theorem stopping_is_hidden (N : Net S K) : ¬ FoundWrong N fun W => Always (Lawful N) W ∧ ∃ h, W.shows h ∧ ∀ e, ¬ W.shows (e :: h) := fun ⟨z, r, no⟩ => by
  obtain ⟨g, _, l, t, _⟩ := just_that N z r [] trivial
  refine no ⟨fun k => k <:+ g, fun a b => List.IsSuffix.trans a b⟩ g ⟨fun k ⟨j, q⟩ => lawful_part N (k := j) (by rw [q]; exact l), g, List.suffix_refl _, fun e s => ?_⟩ (List.suffix_refl _) t
  have := s.length_le; simp at this; omega
/-! ## 4. Once: just the things with twins -/
theorem once_just_twins (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {z : Th S} (r : Right N z) : (∃ W h, Once1 N W ∧ W.shows h ∧ There h z) ↔ ∀ p q, (p, q) ∈ into z → (q, p) ∉ into z := by
  constructor
  · rintro ⟨W, h, L, s, t⟩ p q a b
    have l := L.2.2.1 h s; have m := it_tells N l z t _ a
    exact not_both N L (lawful_right N l (two p q) m).2.2 ⟨h, s, m⟩ ⟨h, s, it_tells N l z t _ b⟩
  · intro free
    obtain ⟨sel, good, p⟩ := twin_free_is_a_pick N r free
    obtain ⟨W, L, d⟩ := once_by_choice N all every good
    cases z with
    | st s => exact ⟨W, [], L, L.1, trivial⟩
    | two u v => obtain ⟨h, s, m⟩ := (d u v).2 p; exact ⟨W, h, L, s, m⟩
/-! ## 5. All the start items there are -/
theorem all_there_went_in (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {T : S → Prop} {u v : Th S} (r : Right N (two u v)) (used : ∀ x, uses (two u v) x ↔ T x) (e : Act S) :
    Sure (Somewhere N) (two u v) e ↔ (Right N (two e.1 e.2) ∧ From T (two e.1 e.2) ∧ deep e < deep (u, v)) ∨ e = (u, v) := by
  rw [sure_without_the_start N all every r e]
  exact or_congr ⟨fun h => ⟨h.1, fun x m => (used x).1 (h.2.1 x m), h.2.2⟩, fun h => ⟨h.1, fun x m => (used x).2 (h.2.1 x m), h.2.2⟩⟩ Iff.rfl
end AuditInside
#print axioms AuditInside.in_step_alone
#print axioms AuditInside.same_things_either_way
#print axioms AuditInside.newest_found_wrong
#print axioms AuditInside.stopping_is_hidden
#print axioms AuditInside.once_just_twins
#print axioms AuditInside.all_there_went_in
