/-
TwoForward.lean -- on a list of events, a hand is never needed: a second mark that only goes forward does its work, told meanings only. Lean 4.15.0 core only. No `sorry`. Imports One.
The idea: what the hand took last is the last place where the mind said "take". The mind's rule reads meanings only. So a second mark that reads the same list with a copy of the same rule finds that place by itself: it walks on until its copy says "take". Nobody has to tell it "same place".
-/
import One
namespace TwoForward
open Finite (Item Allowed)
open Past (mean2 B2 add2 XY)
open One (Ch Who thing act Fine Good Mind World run tick)
/-- A mind with two marks and no hand: from its state and the MEANINGS at the two marks (first mark, second mark) it says: next state, which pairs act (`here` is the thing at the first mark, `held` the thing at the second), does the first mark go on by one, does the second. It is told nothing else, not even whether the two marks are at one place. -/
structure Mind2 (Q : Type) where
  start : Q
  next : Q → Ch → Ch → Q × List (Who × Who) × Bool × Bool
structure World2 (Q : Type) where
  q : Q
  list : List Item
  p1 : Nat
  p2 : Nat
/-- One tick. Neither mark ever goes back. There is no hand. -/
def tick2 {Q : Type} (M : Mind2 Q) (w : World2 Q) : World2 Q :=
  match w.list[w.p1]?, w.list[w.p2]? with
  | some u, some h => ⟨(M.next w.q (mean2 u) (mean2 h)).1, w.list ++ (M.next w.q (mean2 u) (mean2 h)).2.1.flatMap (act h u),
      if (M.next w.q (mean2 u) (mean2 h)).2.2.1 then w.p1 + 1 else w.p1, if (M.next w.q (mean2 u) (mean2 h)).2.2.2 then w.p2 + 1 else w.p2⟩
  | _, _ => w
def run2 {Q : Type} (M : Mind2 Q) : Nat → World2 Q | 0 => ⟨M.start, [Finite.X, Finite.Y], 0, 0⟩ | n+1 => tick2 M (run2 M n)
inductive S2 (Q : Type) | first | go (q c : Q) | walk (q c : Q)
/-- The same mind with a mark in place of its hand. c is the copy: the state the mind was in just after the second mark's place.
go: do what M does; if M takes, the first mark waits and the second starts to walk. walk: the copy reads on, until it says "take"; then the first mark goes on. -/
def noHand {Q : Type} (M : Mind Q) : Mind2 (S2 Q) where
  start := .first
  next s u h := match s with
    | .first => (.go (M.next M.start u).1 (M.next M.start u).1, (M.next M.start u).2.1, true, false)
    | .go q c => if (M.next q u).2.2 then (.walk q c, (M.next q u).2.1, false, true) else (.go (M.next q u).1 c, (M.next q u).2.1, true, false)
    | .walk q c => if (M.next c h).2.2 then (.go (M.next q u).1 (M.next c h).1, [], true, false) else (.walk q (M.next c h).1, [], false, true)
theorem fine {Q : Type} (f : Fine Q) : Fine (S2 Q) := by
  obtain ⟨l, h⟩ := f
  refine ⟨.first :: (l.flatMap (fun q => l.map (.go q)) ++ l.flatMap (fun q => l.map (.walk q))), fun s => ?_⟩
  cases s with
  | first => exact List.mem_cons_self _ _
  | go q c => exact List.mem_cons_of_mem _ (List.mem_append.2 (.inl (List.mem_flatMap.2 ⟨q, h q, List.mem_map.2 ⟨c, h c, rfl⟩⟩)))
  | walk q c => exact List.mem_cons_of_mem _ (List.mem_append.2 (.inr (List.mem_flatMap.2 ⟨q, h q, List.mem_map.2 ⟨c, h c, rfl⟩⟩)))
/-- reading the places a, a+1, ..., b-1 of L takes the mind from c to q, and it takes nothing on the way -/
inductive Quiet {Q : Type} (M : Mind Q) (L : List Item) : Q → Nat → Nat → Q → Prop
  | nil {c : Q} {a : Nat} : Quiet M L c a a c
  | cons {c q : Q} {a b : Nat} {u : Item} : L[a]? = some u → (M.next c (mean2 u)).2.2 = false → Quiet M L (M.next c (mean2 u)).1 (a+1) b q → Quiet M L c a b q
theorem old {L N : List Item} {a : Nat} {u : Item} (h : L[a]? = some u) : (L ++ N)[a]? = some u := by
  have : a < L.length := by
    apply Classical.byContradiction; intro k; rw [List.getElem?_eq_none (Nat.le_of_not_lt k)] at h; cases h
  rw [List.getElem?_append_left this]; exact h
theorem Quiet.more {Q : Type} {M : Mind Q} {L N : List Item} {c q : Q} {a b : Nat} (h : Quiet M L c a b q) : Quiet M (L ++ N) c a b q := by
  induction h with
  | nil => exact .nil
  | cons e t _ ih => exact .cons (old e) t ih
theorem Quiet.snoc {Q : Type} {M : Mind Q} {L : List Item} {c q : Q} {a b : Nat} {u : Item} (h : Quiet M L c a b q) (e : L[b]? = some u) (t : (M.next q (mean2 u)).2.2 = false) :
    Quiet M L c a (b+1) (M.next q (mean2 u)).1 := by
  induction h with
  | nil => exact .cons e t .nil
  | cons e' t' _ ih => exact .cons e' t' (ih e t)
/-- the walk: the second mark goes on to the first mark's place and stops there by itself -/
theorem walks {Q : Type} (M : Mind Q) {L : List Item} {q : Q} {b : Nat} {u : Item} (e : L[b]? = some u) (t : (M.next q (mean2 u)).2.2 = true) :
    ∀ {c : Q} {a : Nat}, Quiet M L c a b q → ∀ m, run2 (noHand M) m = ⟨.walk q c, L, b, a⟩ → ∃ m', run2 (noHand M) m' = ⟨.go (M.next q (mean2 u)).1 (M.next q (mean2 u)).1, L, b+1, b⟩ := by
  intro c a h; induction h with
  | nil =>
    intro m r; refine ⟨m+1, ?_⟩; show tick2 _ (run2 _ m) = _; rw [r]; unfold tick2; simp only [e, noHand, t, if_true, List.flatMap_nil, List.append_nil]; simp
  | @cons c q a b v ev tv _ ih =>
    intro m r; refine ih e t (m+1) ?_
    show tick2 _ (run2 _ m) = _; rw [r]; unfold tick2; simp only [e, ev, noHand, tv, List.flatMap_nil, List.append_nil]; simp
/-- **Any mind with one forward mark and one hand can do without the hand**, if it gets a second forward mark. Whatever stands on its list after n ticks stands, in the same order, on the list of the mind without a hand. -/
theorem hand_is_a_mark {Q : Type} (M : Mind Q) : ∀ n, ∃ m, (run2 (noHand M) m).list = (run M n).list := by
  have main : ∀ n, ∃ m p c, run2 (noHand M) m = ⟨.go (run M (n+1)).q c, (run M (n+1)).list, (run M (n+1)).place, p⟩ ∧ (run M (n+1)).list[p]? = some (run M (n+1)).hand ∧
      Quiet M (run M (n+1)).list c (p+1) (run M (n+1)).place (run M (n+1)).q := by
    intro n; induction n with
    | zero =>
      refine ⟨1, 0, (M.next M.start (mean2 Finite.X)).1, ?_, ?_, ?_⟩
      · rfl
      · show ([Finite.X, Finite.Y] ++ _)[0]? = some (if _ then Finite.X else Finite.X); rw [ite_self]; rfl
      · exact .nil
    | succ n ih =>
      obtain ⟨m, p, c, r, hp, qt⟩ := ih
      show ∃ m p c, run2 (noHand M) m = ⟨.go (tick M (run M (n+1))).q c, (tick M (run M (n+1))).list, (tick M (run M (n+1))).place, p⟩ ∧ (tick M (run M (n+1))).list[p]? = some (tick M (run M (n+1))).hand ∧
        Quiet M (tick M (run M (n+1))).list c (p+1) (tick M (run M (n+1))).place (tick M (run M (n+1))).q
      generalize run M (n+1) = w at r hp qt; obtain ⟨q, H, L, b⟩ := w
      cases e : L[b]? with
      | none =>
        have : tick M ⟨q, H, L, b⟩ = ⟨q, H, L, b⟩ := by unfold tick; simp only [e]
        rw [this]; exact ⟨m, p, c, r, hp, qt⟩
      | some u =>
        cases t : (M.next q (mean2 u)).2.2 with
        | false =>
          have k : tick M ⟨q, H, L, b⟩ = ⟨(M.next q (mean2 u)).1, H, L ++ (M.next q (mean2 u)).2.1.flatMap (act H u), b+1⟩ := by unfold tick; simp only [e, t]; rfl
          rw [k]; refine ⟨m+1, p, c, ?_, old hp, (Quiet.more qt).snoc (old e) t⟩
          show tick2 _ (run2 _ m) = _; rw [r]; have hp : L[p]? = some H := hp
          unfold tick2; simp only [e, hp, noHand, t]; simp
        | true =>
          have k : tick M ⟨q, H, L, b⟩ = ⟨(M.next q (mean2 u)).1, u, L ++ (M.next q (mean2 u)).2.1.flatMap (act H u), b+1⟩ := by unfold tick; simp only [e, t]; rfl
          rw [k]; have hp : L[p]? = some H := hp
          have s : run2 (noHand M) (m+1) = ⟨.walk q c, L ++ (M.next q (mean2 u)).2.1.flatMap (act H u), b, p+1⟩ := by
            show tick2 _ (run2 _ m) = _; rw [r]; unfold tick2; simp only [e, hp, noHand, t]; simp
          obtain ⟨m', r'⟩ := walks M (old e) t (Quiet.more qt) (m+1) s
          exact ⟨m', b, _, r', old e, .nil⟩
  intro n; cases n with
  | zero => exact ⟨0, rfl⟩
  | succ n => obtain ⟨m, p, c, r, _⟩ := main n; exact ⟨m, by rw [r]⟩
/-- nothing is made that the law does not allow -/
theorem only_allowed {Q : Type} (M : Mind2 Q) : ∀ n x, x ∈ (run2 M n).list → Good x := by
  intro n; induction n with
  | zero =>
    intro x hx; have hx : x = Finite.X ∨ x = Finite.Y := by simpa [run2] using hx
    rcases hx with e | e <;> subst e
    · exact ⟨(by decide : 0 < 2), trivial⟩
    · exact ⟨(by decide : 1 < 2), trivial⟩
  | succ n ih =>
    intro x hx; have hx : x ∈ (tick2 M (run2 M n)).list := hx; unfold tick2 at hx; split at hx
    · next u h eu eh =>
      rcases List.mem_append.1 hx with hx | hx
      · exact ih x hx
      · obtain ⟨p, _, hx⟩ := List.mem_flatMap.1 hx
        have g : ∀ s, Good (thing h u s) := fun s => by
          cases s with
          | x => exact ⟨(by decide : 0 < 2), trivial⟩
          | y => exact ⟨(by decide : 1 < 2), trivial⟩
          | held => exact ih _ (List.mem_of_getElem? eh)
          | here => exact ih _ (List.mem_of_getElem? eu)
        unfold act at hx; split at hx
        · next b => rw [List.mem_singleton.1 hx]; exact ⟨⟨(g p.1).1, (g p.2).1⟩, (g p.1).2, (g p.2).2, b⟩
        · exact absurd hx (List.not_mem_nil _)
    · exact ih x hx
/-- **Two marks that only go forward, no hand, a finite mind told only the two meanings at the marks: nothing is left out.** x and y are always at hand; things may be made again. -/
theorem two_forward_marks : ∃ (Q : Type) (M : Mind2 Q), Fine Q ∧ (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (run2 M n).list) ∧ ∀ n x, x ∈ (run2 M n).list → XY x ∧ Allowed mean2 B2 x := by
  obtain ⟨Q, M, f, all, _⟩ := One.one_mark
  refine ⟨S2 Q, noHand M, fine f, fun x a b => ?_, only_allowed _⟩
  obtain ⟨n, h⟩ := all x a b; obtain ⟨m, e⟩ := hand_is_a_mark M n; exact ⟨m, by rw [e]; exact h⟩
#print axioms hand_is_a_mark
#print axioms only_allowed
#print axioms two_forward_marks
end TwoForward
