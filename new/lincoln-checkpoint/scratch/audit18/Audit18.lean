/-
Audit18.lean -- independent audit of APART.md / Apart.lean. Lean 4.15.0 core only. No `sorry`. Imports Apart (and so Finite, Past, GoBack).
1. news_at_rest_misses, capped_misses: told anything more that comes to rest (which meanings are present; counts up to a bound): still no.
2. odd_or_even, counts_enough, new_or_not: told one yes or no about the whole list that never comes to rest: one mark, one hand, plain moves are enough.
3. plain_moves_miss: told its place number, the whole thing there and where the list ends, but with plain moves and hands that take: no.
4. two_marks_one_mind: two marks and ONE finite mind told meanings only: enough.
5. told_nothing: unlimited memory, each thing once.  6. each_by_some_mind.  7. free_choice.  8. the "no" theorems are not empty.
-/
import Apart
namespace Audit18
open Finite (Item Allowed)
open Past (mean2 B2 add2 XY oth)
open Apart (Ch Who Src Mind World stt thing get told put acts tick put_all place_once ms' ms_ok lists)
open GoBack (Avail Now)
/-! ## 1. Told something more, if what is told comes to rest: still no -/
/-- `Apart.meanings_miss` from any starting state -/
theorem from_any {Q : Type} (l : List Q) (fin : ∀ q, q ∈ l) (m : Nat) (M : Mind Q) (w : Nat → World Q) (st : ∀ n, w (n+1) = tick m M (w n)) (nd0 : (w 0).list.Nodup) :
    ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ (w n).list := by
  have nd : ∀ n, (w n).list.Nodup := by
    intro n; induction n with
    | zero => exact nd0
    | succ n ih => rw [st]; unfold tick; split; exact ih; exact (put_all _ _ ih).1
  let Q' := {c : Q × List Ch // c.2.length = m}
  obtain ⟨lc, hc⟩ := lists m
  let S : Nat → Q' := fun n => ⟨((w n).q, told m (w n).hand), by simp [told]⟩
  let F : Q' → Nat → Item → Q' × Nat := fun c p u => (⟨((M.next c.1.1 (mean2 u) c.1.2).1, (List.range m).map (fun j => ms' c.1.2 (mean2 u) ((M.next c.1.1 (mean2 u) c.1.2).2.2.1 j))), by simp⟩, (M.next c.1.1 (mean2 u) c.1.2).2.2.2 p)
  have fin' : ∃ l' : List Q', ∀ q, q ∈ l' := by
    let all := l.flatMap (fun q => lc.map (fun c => (q, c)))
    refine ⟨all.filterMap (fun c => if h : c.2.length = m then some ⟨c, h⟩ else none), fun q => List.mem_filterMap.mpr ⟨q.1, List.mem_flatMap.mpr ⟨q.1.1, fin _, List.mem_map.mpr ⟨q.1.2, hc _ q.2, rfl⟩⟩, by rw [dif_pos q.2]⟩⟩
  have av : ∀ n u, (w n).list[(w n).place]? = some u → ∀ v, Avail 1 (w n).list ((List.range m).map (w n).hand) (fun _ => (w n).place) (thing m (w n).hand u v) := by
    intro n u e v; cases v with
    | st y => cases y; exact .inl ⟨0, by decide, rfl⟩; exact .inl ⟨1, by decide, rfl⟩
    | here => exact .inr (.inr ⟨0, by decide, e⟩)
    | hand j =>
      show Avail _ _ _ _ (if j < m then _ else _); split
      · next c => exact .inr (.inl (List.mem_map.mpr ⟨j, List.mem_range.mpr c, rfl⟩))
      · exact .inl ⟨0, by decide, rfl⟩
  obtain ⟨x, a, b, h⟩ := Apart.apart_misses 1 m (fun n => (w n).list) (fun n => (List.range m).map (w n).hand) (fun _ => Q') (fun _ => fin') (fun _ => F) (fun _ n => (S n, (w n).place))
    (fun _ _ n => by
      cases e : (w n).list[(w n).place]? with
      | none =>
        have t : w (n+1) = w n := by rw [st]; unfold tick; rw [e]
        refine .inl (Prod.ext (Subtype.ext ?_) (by show (w (n+1)).place = _; rw [t]))
        show ((w (n+1)).q, told m (w (n+1)).hand) = _; rw [t]
      | some u =>
        refine .inr ⟨u, rfl, ?_⟩
        have t : w (n+1) = ⟨(M.next (w n).q (mean2 u) (told m (w n).hand)).1, fun j => get m (w n).hand u ((M.next (w n).q (mean2 u) (told m (w n).hand)).2.2.1 j), (acts m (w n).hand u (M.next (w n).q (mean2 u) (told m (w n).hand)).2.1).foldl put (w n).list, (M.next (w n).q (mean2 u) (told m (w n).hand)).2.2.2 (w n).place⟩ := by
          rw [st]; unfold tick; rw [e]
        refine Prod.ext (Subtype.ext ?_) (by show (w (n+1)).place = _; rw [t])
        show ((w (n+1)).q, told m (w (n+1)).hand) = _; rw [t]
        refine Prod.ext rfl ?_
        show told m _ = (List.range m).map _; unfold told; exact List.map_congr_left (fun j _ => ms_ok m _ u _))
    (fun n => by
      show ∃ N, (w (n+1)).list = _ ∧ _
      rw [st]; unfold tick; split
      · exact ⟨[], by simp, fun w h => absurd h (List.not_mem_nil _)⟩
      · next u e =>
        obtain ⟨N, q, s⟩ := (put_all (acts m (w n).hand u (M.next (w n).q (mean2 u) (told m (w n).hand)).2.1) _ (nd n)).2
        refine ⟨N, q, fun v hv => ?_⟩
        obtain ⟨p, _, e'⟩ := List.mem_map.mp (s v hv); exact .inr ⟨_, _, av n u e _, av n u e _, e'.symm⟩)
    (fun n v hv => by
      obtain ⟨j, hj, hv⟩ := List.mem_map.mp hv
      revert hv; rw [st]; unfold tick; split
      · exact fun hv => .inl (.inr (.inl (List.mem_map.mpr ⟨j, hj, hv⟩)))
      · next u e =>
        intro hv; have hv : get m (w n).hand u ((M.next (w n).q (mean2 u) (told m (w n).hand)).2.2.1 j) = v := hv
        rw [← hv]; cases (M.next (w n).q (mean2 u) (told m (w n).hand)).2.2.1 j with
        | old v => exact .inl (av n u e v)
        | new v1 v2 => exact .inr ⟨_, _, av n u e v1, av n u e v2, rfl⟩)
    (fun n => by simp) (fun n p q v _ e1 e2 => place_once (nd n) e1 e2)
  exact ⟨x, a, b, fun n => (h n).1⟩
theorem tick_grows {Q : Type} (m : Nat) (M : Mind Q) (w : World Q) (nd : w.list.Nodup) : (tick m M w).list.Nodup ∧ ∃ N, (tick m M w).list = w.list ++ N := by
  unfold tick; split
  · exact ⟨nd, [], by simp⟩
  · exact ⟨(put_all _ _ nd).1, (put_all _ _ nd).2.imp fun _ h => h.1⟩
/-- **Any news that comes to rest does not help.** At each moment n the mind is told, besides the meanings at the mark and in its hands, a sign s n: anything at all, about anything at all (S may be endless). If from some moment on the sign stays the same, something allowed is never made. -/
theorem news_at_rest_misses {Q S : Type} (l : List Q) (fin : ∀ q, q ∈ l) (m : Nat) (M : S → Mind Q) (s : Nat → S) (w : Nat → World Q) (st : ∀ n, w (n+1) = tick m (M (s n)) (w n)) (nd0 : (w 0).list.Nodup)
    (T : Nat) (c : S) (rest : ∀ n, T ≤ n → s n = c) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ (w n).list := by
  have nd : ∀ n, (w n).list.Nodup := by
    intro n; induction n with
    | zero => exact nd0
    | succ n ih => rw [st]; exact (tick_grows m _ _ ih).1
  have gr : ∀ n k, ∃ N, (w (n+k)).list = (w n).list ++ N := by
    intro n k; induction k with
    | zero => exact ⟨[], by simp⟩
    | succ k ih => obtain ⟨N, e⟩ := ih; obtain ⟨N', e'⟩ := (tick_grows m (M (s (n+k))) _ (nd (n+k))).2; exact ⟨N ++ N', by rw [← Nat.add_assoc, st, e', e, List.append_assoc]⟩
  obtain ⟨x, a, b, h⟩ := from_any l fin m (M c) (fun n => w (T+n)) (fun n => by show w (T+(n+1)) = _; rw [← Nat.add_assoc, st, rest _ (Nat.le_add_right _ _)]) (nd T)
  refine ⟨x, a, b, fun n hn => ?_⟩
  obtain ⟨N, e⟩ := gr n T
  exact h n (by show x ∈ (w (T+n)).list; rw [Nat.add_comm, e]; exact List.mem_append.mpr (.inl hn))
/-- a run in which the mind is told σ of the present list -/
def runS {Q S : Type} (m : Nat) (σ : List Item → S) (q0 : Q) (M : S → Mind Q) : Nat → World Q | 0 => ⟨q0, fun _ => Finite.X, [Finite.X, Finite.Y], 0⟩ | n+1 => tick m (M (σ (runS m σ q0 M n).list)) (runS m σ q0 M n)
/-- a bounded number that never falls comes to rest -/
theorem rests (b : Nat) : ∀ f : Nat → Nat, (∀ n, f n ≤ f (n+1)) → (∀ n, f n ≤ b) → ∃ T, ∀ n, T ≤ n → f n = f T := by
  induction b with
  | zero => exact fun f _ h => ⟨0, fun n _ => by have := h n; have := h 0; omega⟩
  | succ b ih =>
    intro f mono h
    have mo : ∀ n k, f n ≤ f (n+k) := by intro n k; induction k with | zero => exact Nat.le_refl _ | succ k i => exact Nat.le_trans i (mono _)
    by_cases c : ∃ T, f T = b+1
    · obtain ⟨T, e⟩ := c; exact ⟨T, fun n hn => by obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn; have := mo T k; have := h (T+k); omega⟩
    · exact ih f mono (fun n => by have := h n; have : f n ≠ b+1 := fun e => c ⟨n, e⟩; omega)
/-- how many things of each meaning are on the list, counted up to b and no further. With b = 1: which meanings are present. -/
def capped (b : Nat) (L : List Item) : Nat × Nat × Nat × Nat := let f := fun c : Ch => min b (L.countP (fun w => mean2 w == c)); (f (true, false), f (false, true), f (true, true), f (false, false))
/-- **Told which meanings are present on the whole list (the least view of decision 4), or how many of each up to any fixed number: still no.** -/
theorem capped_misses {Q : Type} (l : List Q) (fin : ∀ q, q ∈ l) (m b : Nat) (q0 : Q) (M : Nat × Nat × Nat × Nat → Mind Q) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ (runS m (capped b) q0 M n).list := by
  have nd : ∀ n, (runS m (capped b) q0 M n).list.Nodup := by
    intro n; induction n with
    | zero => show [Finite.X, Finite.Y].Nodup; decide
    | succ n ih => exact (tick_grows m _ _ ih).1
  have r : ∀ c : Ch, ∃ T, ∀ n, T ≤ n → min b ((runS m (capped b) q0 M n).list.countP (fun w => mean2 w == c)) = min b ((runS m (capped b) q0 M T).list.countP (fun w => mean2 w == c)) := fun c =>
    rests b (fun n => min b ((runS m (capped b) q0 M n).list.countP (fun w => mean2 w == c))) (fun n => by
      obtain ⟨N, e⟩ := (tick_grows m (M (capped b (runS m (capped b) q0 M n).list)) _ (nd n)).2
      show min b _ ≤ min b ((tick m _ _).list.countP _); rw [e, List.countP_append]; omega) (fun n => Nat.min_le_left _ _)
  obtain ⟨T1, h1⟩ := r (true, false); obtain ⟨T2, h2⟩ := r (false, true); obtain ⟨T3, h3⟩ := r (true, true); obtain ⟨T4, h4⟩ := r (false, false)
  let T := max (max T1 T2) (max T3 T4)
  refine news_at_rest_misses l fin m M (fun n => capped b (runS m (capped b) q0 M n).list) _ (fun n => rfl) (nd 0) T (capped b (runS m (capped b) q0 M T).list) (fun n hn => ?_)
  show (min b _, min b _, min b _, min b _) = (min b _, min b _, min b _, min b _)
  rw [h1 n (by omega), h2 n (by omega), h3 n (by omega), h4 n (by omega), h1 T (by omega), h2 T (by omega), h3 T (by omega), h4 T (by omega)]
#print axioms news_at_rest_misses
#print axioms capped_misses
end Audit18
namespace Audit18
open Finite (Item Allowed)
open Past (mean2 B2 add2 XY oth)
open Apart (Ch Who Src Mind World stt thing get told put acts tick put_all place_once)
/-! ## 2. Told something about the whole list that never comes to rest: one mark, one hand, plain moves are enough -/
def pr (u : Item) : Item := .made (stt (mean2 u == (true, false))) u
/-- the hand, the list, the place -/
structure St where
  H : Item
  L : List Item
  p : Nat
def both (H u : Item) (L : List Item) : List Item := (acts 1 (fun _ => H) u [(.hand 0, .here), (.here, .hand 0)]).foldl put L
/-- two ticks of the machine: ask whether [x, u] (or [y, u]) is new. New: take u and go to the front. Not new: the hand acts with u both ways, and on by one. -/
def mac (w : St) : St := match w.L[w.p]? with
  | none => w
  | some u => if pr u ∈ w.L then ⟨w.H, both w.H u w.L, w.p+1⟩ else ⟨u, w.L ++ [pr u], 0⟩
def ms : Nat → St | 0 => ⟨Finite.X, [Finite.X, Finite.Y], 0⟩ | n+1 => mac (ms n)
def Fine (x : Item) : Prop := XY x ∧ Allowed mean2 B2 x
theorem not_zero : ∀ u, Allowed mean2 B2 u → mean2 u ≠ (false, false)
  | .start 0, _ => by decide
  | .start (n+1), _ => by show (false, true) ≠ (false, false); decide
  | .made a b, h => by
      have h := h.2.2; show add2 (mean2 a) (mean2 b) ≠ _
      generalize mean2 a = p at *; generalize mean2 b = q at *
      obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := q; revert h; cases a <;> cases b <;> cases c <;> cases d <;> decide
theorem pr_oth (u : Item) (h : Allowed mean2 B2 u) : oth (stt (mean2 u == (true, false))) u = true := by
  have := not_zero u h; unfold oth; generalize mean2 u = p at *; obtain ⟨a, b⟩ := p
  revert this; cases a <;> cases b <;> decide
theorem stt_fine (b : Bool) : Fine (stt b) := by cases b; exact ⟨(by decide : 0 < 2), trivial⟩; exact ⟨(by decide : 1 < 2), trivial⟩
theorem pr_fine (u : Item) (h : Fine u) : Fine (pr u) := ⟨⟨(stt_fine _).1, h.1⟩, (stt_fine _).2, h.2, pr_oth u h.2⟩
theorem mem_both {H u w : Item} (h : w ∈ acts 1 (fun _ => H) u [(.hand 0, .here), (.here, .hand 0)]) : (oth H u = true ∧ w = .made H u) ∨ (oth u H = true ∧ w = .made u H) := by
  obtain ⟨p, hp, e⟩ := List.mem_map.mp h; obtain ⟨hp, o⟩ := List.mem_filter.mp hp
  rcases List.mem_cons.mp hp with q | hp
  · subst q; exact .inl ⟨o, e.symm⟩
  · rw [List.mem_singleton.mp hp] at o e; exact .inr ⟨o, e.symm⟩
theorem put_has : ∀ (N L : List Item) (w : Item), w ∈ N ∨ w ∈ L → w ∈ N.foldl put L
  | [], _, _, h => h.elim (fun h => absurd h (List.not_mem_nil _)) id
  | a :: N, L, w, h => by
      refine put_has N (put L a) w ?_
      have k : ∀ v, v ∈ L ∨ v = a → v ∈ put L a := fun v hv => by
        unfold put; split
        · next c => exact hv.elim id (fun e => e ▸ c)
        · exact List.mem_append.mpr (hv.imp id (fun e => List.mem_singleton.mpr e))
      rcases h with h | h
      · rcases List.mem_cons.mp h with e | h
        · exact .inr (k w (.inr e))
        · exact .inl h
      · exact .inr (k w (.inl h))
theorem both_does (H u : Item) (L : List Item) (nd : L.Nodup) : (both H u L).Nodup ∧ (∃ M, both H u L = L ++ M ∧ ∀ w, w ∈ M → (oth H u = true ∧ w = .made H u) ∨ (oth u H = true ∧ w = .made u H)) ∧ (oth H u = true → .made H u ∈ both H u L) ∧ (oth u H = true → .made u H ∈ both H u L) := by
  obtain ⟨a, M, e, h⟩ := put_all (acts 1 (fun _ => H) u [(.hand 0, .here), (.here, .hand 0)]) L nd
  refine ⟨a, ⟨M, e, fun w hw => mem_both (h w hw)⟩, fun o => put_has _ _ _ (.inl ?_), fun o => put_has _ _ _ (.inl ?_)⟩
  · exact List.mem_map.mpr ⟨(.hand 0, .here), List.mem_filter.mpr ⟨by simp, o⟩, rfl⟩
  · exact List.mem_map.mpr ⟨(.here, .hand 0), List.mem_filter.mpr ⟨by simp, o⟩, rfl⟩
/-- what holds when k things have been in the hand -/
structure Inv (k : Nat) (L : List Item) : Prop where
  nd : L.Nodup
  len : k + 2 ≤ L.length
  x : L[0]? = some Finite.X
  y : L[1]? = some Finite.Y
  fine : ∀ w, w ∈ L → Fine w
  right : ∀ a b, .made a b ∈ L → ∃ j, j < k ∧ L[j]? = some b
  old : ∀ j u, j < k → L[j]? = some u → pr u ∈ L
theorem app {L M : List Item} {j : Nat} {u : Item} (h : L[j]? = some u) : (L ++ M)[j]? = some u := by
  obtain ⟨lt, _⟩ := List.getElem?_eq_some_iff.mp h; rw [List.getElem?_append_left lt, h]
theorem unapp {L M : List Item} {j : Nat} {u : Item} (lt : j < L.length) (h : (L ++ M)[j]? = some u) : L[j]? = some u := by rwa [List.getElem?_append_left lt] at h
/-- all pairs among the first k places are done -/
def Done (k : Nat) (L : List Item) : Prop := ∀ i j u v, i < k → j < k → L[i]? = some u → L[j]? = some v → oth u v = true → .made u v ∈ L
theorem phase : ∀ k, ∃ n, (ms n).p = 0 ∧ Inv k (ms n).L ∧ Done (k-1) (ms n).L ∧ (0 < k → (ms n).L[k-1]? = some (ms n).H)
  | 0 => ⟨0, rfl, ⟨by show [Finite.X, Finite.Y].Nodup; decide, by decide, rfl, rfl, fun w h => by
      have h : w = Finite.X ∨ w = Finite.Y := by simpa [ms] using h
      rcases h with e | e <;> subst e; exact stt_fine false; exact stt_fine true, fun a b h => by
      have h : Item.made a b = Finite.X ∨ Item.made a b = Finite.Y := by simpa [ms] using h
      exact h.elim (fun e => by cases e) (fun e => by cases e), fun j _ h => absurd h (Nat.not_lt_zero _)⟩, fun i _ _ _ h => absurd h (Nat.not_lt_zero _), fun h => absurd h (Nat.lt_irrefl _)⟩
  | k+1 => by
      obtain ⟨n, p0, inv, done, hH⟩ := phase k
      -- walk over the places before k
      have go : ∀ j, j ≤ k → (ms (n+j)).p = j ∧ (ms (n+j)).H = (ms n).H ∧ Inv k (ms (n+j)).L ∧ (∃ M, (ms (n+j)).L = (ms n).L ++ M) ∧
          ∀ i u, i < j → (ms n).L[i]? = some u → (oth (ms n).H u = true → .made (ms n).H u ∈ (ms (n+j)).L) ∧ (oth u (ms n).H = true → .made u (ms n).H ∈ (ms (n+j)).L) := by
        intro j; induction j with
        | zero => exact fun _ => ⟨p0, rfl, inv, ⟨[], by simp⟩, fun i _ h => absurd h (Nat.not_lt_zero _)⟩
        | succ j ih =>
          intro hj; obtain ⟨e1, e2, i1, ⟨M, e3⟩, d⟩ := ih (by omega)
          have lt : j < (ms (n+j)).L.length := by have := i1.len; omega
          obtain ⟨u, hu⟩ : ∃ u, (ms (n+j)).L[j]? = some u := ⟨_, List.getElem?_eq_getElem lt⟩
          have s : ms (n+j+1) = ⟨(ms n).H, both (ms n).H u (ms (n+j)).L, j+1⟩ := by
            show mac (ms (n+j)) = _; unfold mac; rw [e1, hu]; show (if _ then _ else _) = _; rw [if_pos (i1.old j u (by omega) hu), e2]
          obtain ⟨b1, ⟨M', b2, b3⟩, b4, b5⟩ := both_does (ms n).H u (ms (n+j)).L i1.nd
          have hk : (ms (n+j)).L[k-1]? = some (ms n).H := by rw [e3]; exact app (hH (by omega))
          have fu := i1.fine u (List.mem_of_getElem? hu); have fH := i1.fine _ (List.mem_of_getElem? hk)
          rw [← Nat.add_assoc, s]
          refine ⟨rfl, rfl, ⟨b1, by show _ ≤ (both _ _ _).length; rw [b2, List.length_append]; have := i1.len; omega, by show (both _ _ _)[0]? = _; rw [b2]; exact app i1.x, by show (both _ _ _)[1]? = _; rw [b2]; exact app i1.y, fun w hw => ?_, fun a b h => ?_, fun i v hi h => ?_⟩, ⟨M ++ M', by show both _ _ _ = _; rw [b2, e3, List.append_assoc]⟩, fun i v hi h => ?_⟩
          · have hw : w ∈ both (ms n).H u (ms (n+j)).L := hw
            rw [b2] at hw; rcases List.mem_append.mp hw with hw | hw
            · exact i1.fine w hw
            · rcases b3 w hw with ⟨o, e⟩ | ⟨o, e⟩ <;> subst e
              · exact ⟨⟨fH.1, fu.1⟩, fH.2, fu.2, o⟩
              · exact ⟨⟨fu.1, fH.1⟩, fu.2, fH.2, o⟩
          · have h : Item.made a b ∈ both (ms n).H u (ms (n+j)).L := h
            show ∃ i, i < k ∧ (both _ _ _)[i]? = _; rw [b2] at h ⊢; rcases List.mem_append.mp h with h | h
            · obtain ⟨i, hi, e⟩ := i1.right a b h; exact ⟨i, hi, app e⟩
            · rcases b3 _ h with ⟨_, e⟩ | ⟨_, e⟩ <;> cases e
              · exact ⟨j, by omega, app hu⟩
              · exact ⟨k-1, by omega, app hk⟩
          · have h : (both (ms n).H u (ms (n+j)).L)[i]? = some v := h
            show pr v ∈ both _ _ _; rw [b2] at h ⊢
            exact List.mem_append.mpr (.inl (i1.old i v hi (unapp (by have := i1.len; omega) h)))
          · rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | hi
            · obtain ⟨a, b⟩ := d i v hi h
              show (_ → _ ∈ both _ _ _) ∧ (_ → _ ∈ both _ _ _); rw [b2]
              exact ⟨fun o => List.mem_append.mpr (.inl (a o)), fun o => List.mem_append.mpr (.inl (b o))⟩
            · subst hi; have := app (M := M) h; rw [← e3, hu] at this; cases this; exact ⟨b4, b5⟩
      obtain ⟨e1, e2, i1, ⟨M, e3⟩, d⟩ := go k (Nat.le_refl _)
      have lt : k < (ms (n+k)).L.length := by have := i1.len; omega
      obtain ⟨u, hu⟩ : ∃ u, (ms (n+k)).L[k]? = some u := ⟨_, List.getElem?_eq_getElem lt⟩
      have new : pr u ∉ (ms (n+k)).L := fun h => by
        obtain ⟨j, hj, e⟩ := i1.right _ _ h; have := place_once i1.nd e hu; omega
      have s : ms (n+k+1) = ⟨u, (ms (n+k)).L ++ [pr u], 0⟩ := by
        show mac (ms (n+k)) = _; unfold mac; rw [e1, hu]; show (if _ then _ else _) = _; rw [if_neg new]
      have fu := i1.fine u (List.mem_of_getElem? hu)
      refine ⟨n+k+1, ?_⟩; rw [s]
      refine ⟨rfl, ⟨?_, by show _ ≤ (_ ++ [_]).length; rw [List.length_append]; have := i1.len; exact Nat.succ_le_succ this, app i1.x, app i1.y, fun w hw => ?_, fun a b h => ?_, fun j v hj h => ?_⟩, fun i j a b hi hj ha hb o => ?_, fun _ => app hu⟩
      · exact List.pairwise_append.mpr ⟨i1.nd, List.nodup_cons.mpr ⟨List.not_mem_nil _, List.nodup_nil⟩, fun x hx y hy q => new (by rw [← List.mem_singleton.mp hy, ← q]; exact hx)⟩
      · rcases List.mem_append.mp hw with hw | hw
        · exact i1.fine w hw
        · rw [List.mem_singleton.mp hw]; exact pr_fine u fu
      · rcases List.mem_append.mp h with h | h
        · obtain ⟨j, hj, e⟩ := i1.right a b h; exact ⟨j, by omega, app e⟩
        · have := List.mem_singleton.mp h; cases this; exact ⟨k, Nat.lt_succ_self _, app hu⟩
      · have h : ((ms (n+k)).L ++ [pr u])[j]? = some v := h
        have h := unapp (by omega) h
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | hj
        · exact List.mem_append.mpr (.inl (i1.old j v hj h))
        · subst hj; rw [hu] at h; cases h; exact List.mem_append.mpr (.inr (List.mem_singleton.mpr rfl))
      · -- all pairs among the first k places
        have hi : i < k := hi; have hj : j < k := hj
        have il := inv.len
        have ha' := unapp (by omega) ha; have hb' := unapp (by omega) hb; rw [e3] at ha' hb'
        have ha' := unapp (by omega) ha'; have hb' := unapp (by omega) hb'
        refine List.mem_append.mpr (.inl ?_)
        by_cases c1 : i = k-1
        · subst c1; rw [hH (by omega)] at ha'; cases ha'; exact (d j b hj hb').1 o
        · by_cases c2 : j = k-1
          · subst c2; rw [hH (by omega)] at hb'; cases hb'; exact (d i a hi ha').2 o
          · rw [e3]; exact List.mem_append.mpr (.inl (done i j a b (by omega) (by omega) ha' hb' o))
theorem ms_grows (n : Nat) : ∀ k, ∃ M, (ms (n+k)).L = (ms n).L ++ M
  | 0 => ⟨[], by simp⟩
  | k+1 => by
      obtain ⟨M, e⟩ := ms_grows n k
      have s : ∀ w, ∃ M, (mac w).L = w.L ++ M := fun w => by
        unfold mac; split
        · exact ⟨[], by simp⟩
        · split
          · have g : ∀ (N L : List Item), ∃ M, N.foldl put L = L ++ M := by
              intro N; induction N with
              | nil => exact fun L => ⟨[], by simp⟩
              | cons a N ih => intro L; obtain ⟨M, e⟩ := ih (put L a); show ∃ M, N.foldl put (put L a) = _; rw [e]; unfold put; split; exact ⟨M, rfl⟩; exact ⟨a :: M, by rw [List.append_assoc]; rfl⟩
            exact g _ _
          · exact ⟨_, rfl⟩
      obtain ⟨M', e'⟩ := s (ms (n+k)); exact ⟨M ++ M', by show (mac (ms (n+k))).L = _; rw [e', e, List.append_assoc]⟩
theorem ms_all : ∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (ms n).L
  | .start i, xy, _ => ⟨0, by have xy : i < 2 := xy; rcases (by omega : i = 0 ∨ i = 1) with e | e <;> subst e <;> decide⟩
  | .made a b, xy, al => by
      obtain ⟨n1, h1⟩ := ms_all a xy.1 al.1; obtain ⟨n2, h2⟩ := ms_all b xy.2 al.2.1
      obtain ⟨i, li, ei⟩ := List.getElem_of_mem h1; obtain ⟨j, lj, ej⟩ := List.getElem_of_mem h2
      have ei : (ms n1).L[i]? = some a := by rw [List.getElem?_eq_getElem li, ei]
      have ej : (ms n2).L[j]? = some b := by rw [List.getElem?_eq_getElem lj, ej]
      obtain ⟨n, _, inv, done, _⟩ := phase (i+j+2)
      have at' : ∀ {n1 p : Nat} {c : Item}, p < (ms n).L.length → (ms n1).L[p]? = some c → (ms n).L[p]? = some c := by
        intro n1 p c lt h
        rcases Nat.le_total n1 n with q | q <;> obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le q
        · obtain ⟨M, e⟩ := ms_grows n1 d; rw [e]; exact app h
        · obtain ⟨M, e⟩ := ms_grows n d; rw [e] at h; exact unapp lt h
      have := inv.len
      exact ⟨n, done i j a b (by omega) (by omega) (at' (by omega) ei) (at' (by omega) ej) al.2.2⟩
theorem ms_good (n : Nat) : (ms n).L.Nodup ∧ ∀ x, x ∈ (ms n).L → Fine x := by
  obtain ⟨n', _, inv, _⟩ := phase (ms n).L.length
  rcases Nat.le_total n n' with q | q <;> obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le q
  · obtain ⟨M, e⟩ := ms_grows n d; have a := inv.nd; have b := inv.fine; rw [e] at a b
    exact ⟨(List.pairwise_append.mp a).1, fun x hx => b x (List.mem_append.mpr (.inl hx))⟩
  · obtain ⟨M, e⟩ := ms_grows n' d; have := inv.len; have := congrArg List.length e; rw [List.length_append] at this; omega
end Audit18
namespace Audit18
open Finite (Item Allowed)
open Past (mean2 B2 add2 XY oth)
open Apart (Ch Who Src Mind World stt thing get told put acts tick put_all place_once)
/-- the plain moves: stay, on by one, back to the front -/
inductive Mv | stay | on | front
def Mv.go : Mv → Nat → Nat | .stay, p => p | .on, p => p+1 | .front, _ => 0
/-- is the number of things on the list odd? -/
def odd (L : List Item) : Bool := L.length % 2 == 1
/-- Three states. none: let x (or y, if u means x) act with the thing u at the mark, and remember "odd or even" from before. some r: if "odd or even" has changed, [x, u] was new: take u, go to the front. If not: the hand acts with u both ways, on by one. -/
def P (b : Bool) : Mind (Option Bool) where
  start := none
  next q c _ := match q with
    | none => (some b, [(.st (c == (true, false)), .here)], fun _ => .old (.hand 0), Mv.stay.go)
    | some r => if b = r then (none, [(.hand 0, .here), (.here, .hand 0)], fun _ => .old (.hand 0), Mv.on.go) else (none, [], fun _ => .old .here, Mv.front.go)
theorem P_same (r : Bool) (c : Ch) (h : List Ch) : (P r).next (some r) c h = (none, [(.hand 0, .here), (.here, .hand 0)], fun _ => .old (.hand 0), Mv.on.go) := if_pos rfl
theorem P_new {b r : Bool} (n : ¬ b = r) (c : Ch) (h : List Ch) : (P b).next (some r) c h = (none, [], fun _ => .old .here, Mv.front.go) := if_neg n
theorem tick_at {Q : Type} (m : Nat) (M : Mind Q) {W : World Q} {u : Item} (e : W.list[W.place]? = some u) {a : Q × List (Who × Who) × (Nat → Src) × (Nat → Nat)} (ha : M.next W.q (mean2 u) (told m W.hand) = a) :
    tick m M W = ⟨a.1, fun j => get m W.hand u (a.2.2.1 j), (acts m W.hand u a.2.1).foldl put W.list, a.2.2.2 W.place⟩ := by
  subst ha; unfold tick; rw [e]
/-- one act with a start thing -/
theorem act_pr (H u : Item) (L : List Item) (h : oth (stt (mean2 u == (true, false))) u = true) : (acts 1 (fun _ => H) u [(.st (mean2 u == (true, false)), .here)]).foldl put L = if pr u ∈ L then L else L ++ [pr u] := by
  have e : acts 1 (fun _ => H) u [(.st (mean2 u == (true, false)), .here)] = [pr u] := by
    unfold acts; rw [List.filter_cons, if_pos (by exact h)]; rfl
  rw [e]; rfl
theorem two_ticks (w : St) (g : ∀ u, w.L[w.p]? = some u → Allowed mean2 B2 u) (σ : List Item → Bool) (hσ : σ = odd) (W : World (Option Bool)) (hW : W = ⟨none, fun _ => w.H, w.L, w.p⟩) :
    let W1 := tick 1 (P (σ W.list)) W; tick 1 (P (σ W1.list)) W1 = ⟨none, fun _ => (mac w).H, (mac w).L, (mac w).p⟩ := by
  subst hσ; subst hW; intro W1
  cases hu : w.L[w.p]? with
  | none =>
    have t : W1 = ⟨none, fun _ => w.H, w.L, w.p⟩ := by show tick _ _ _ = _; unfold tick; rw [hu]
    rw [t]; unfold tick mac; rw [hu]
  | some u =>
    have o := pr_oth u (g u hu)
    have t : W1 = ⟨some (odd w.L), fun _ => w.H, if pr u ∈ w.L then w.L else w.L ++ [pr u], w.p⟩ := by
      show tick _ _ _ = _; unfold tick; rw [hu]; show World.mk _ _ (List.foldl put w.L _) _ = _; rw [← act_pr w.H u w.L o]; rfl
    rw [t]
    by_cases c : pr u ∈ w.L
    · have k : mac w = ⟨w.H, both w.H u w.L, w.p+1⟩ := by unfold mac; rw [hu]; exact if_pos c
      rw [if_pos c, k]; exact tick_at 1 (P (odd w.L)) (W := ⟨some (odd w.L), fun _ => w.H, w.L, w.p⟩) hu (P_same _ _ _)
    · have k : mac w = ⟨u, w.L ++ [pr u], 0⟩ := by unfold mac; rw [hu]; exact if_neg c
      rw [if_neg c, k]
      have e : (w.L ++ [pr u])[w.p]? = some u := app hu
      have ne : ¬ odd (w.L ++ [pr u]) = odd w.L := by
        unfold odd; rw [List.length_append]; show ¬ ((w.L.length + 1) % 2 == 1) = _
        rcases Nat.mod_two_eq_zero_or_one w.L.length with h | h
        · rw [h, show (w.L.length + 1) % 2 = 1 by omega]; decide
        · rw [h, show (w.L.length + 1) % 2 = 0 by omega]; decide
      exact tick_at 1 (P (odd (w.L ++ [pr u]))) (W := ⟨some (odd w.L), fun _ => w.H, w.L ++ [pr u], w.p⟩) e (P_new ne _ _)
theorem sim (n : Nat) : runS 1 odd none P (2*n) = ⟨none, fun _ => (ms n).H, (ms n).L, (ms n).p⟩ := by
  induction n with
  | zero => rfl
  | succ n ih => exact two_ticks (ms n) (fun u h => ((ms_good n).2 u (List.mem_of_getElem? h)).2) odd rfl _ ih
theorem runS_grows {Q S : Type} (m : Nat) (σ : List Item → S) (q0 : Q) (M : S → Mind Q) : ∀ n, (runS m σ q0 M n).list.Nodup ∧ ∃ N, (runS m σ q0 M (n+1)).list = (runS m σ q0 M n).list ++ N := by
  have nd : ∀ n, (runS m σ q0 M n).list.Nodup := by
    intro n; induction n with
    | zero => show [Finite.X, Finite.Y].Nodup; decide
    | succ n ih => exact (tick_grows m _ _ ih).1
  exact fun n => ⟨nd n, (tick_grows m _ _ (nd n)).2⟩
/-- **"Is the number of things on the list odd or even?" is enough.** One mark, one hand, three states; the moves are "stay", "on by one" and "to the front"; the mind is told the meaning at the mark (and in its hand) and that one yes or no about the whole list.
Every allowed thing is made, each once, and nothing else. No rule reads a place number, no two places or things are compared, and it is not told where the list ends. -/
theorem odd_or_even : (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (runS 1 odd none P n).list) ∧ (∀ n, (runS 1 odd none P n).list.Nodup ∧ ∀ x, x ∈ (runS 1 odd none P n).list → XY x ∧ Allowed mean2 B2 x) ∧
    ∀ b q c h, ∃ v : Mv, ((P b).next q c h).2.2.2 = v.go := by
  refine ⟨fun x xy a => ?_, fun n => ⟨(runS_grows 1 odd none P n).1, fun x hx => ?_⟩, fun b q c h => ?_⟩
  · obtain ⟨n, h⟩ := ms_all x xy a; exact ⟨2*n, by rw [sim]; exact h⟩
  · have g : ∀ k, x ∈ (runS 1 odd none P (n+k)).list := by
      intro k; induction k with
      | zero => exact hx
      | succ k ih => obtain ⟨N, e⟩ := (runS_grows 1 odd none P (n+k)).2; rw [← Nat.add_assoc, e]; exact List.mem_append.mpr (.inl ih)
    have := g n; rw [← Nat.two_mul, sim] at this; exact (ms_good n).2 x this
  · unfold P; cases q with
    | none => exact ⟨.stay, rfl⟩
    | some r => by_cases c : b = r <;> simp only [c, if_true, if_false]; exact ⟨.on, rfl⟩; exact ⟨.front, rfl⟩
/-- how many things of each meaning are on the list, not capped -/
def counts (L : List Item) : Nat × Nat × Nat × Nat := let f := fun c : Ch => L.countP (fun w => mean2 w == c); (f (true, false), f (false, true), f (true, true), f (false, false))
theorem counts_sum : ∀ L : List Item, (counts L).1 + (counts L).2.1 + (counts L).2.2.1 + (counts L).2.2.2 = L.length
  | [] => rfl
  | a :: L => by
      have ih := counts_sum L
      simp only [counts, List.countP_cons, List.length_cons] at ih ⊢
      generalize mean2 a = p; obtain ⟨a, b⟩ := p
      cases a <;> cases b <;> simp <;> omega
/-- **Told how many things of each meaning are present: enough**, with the same machine. -/
theorem counts_enough : ∃ M : Nat × Nat × Nat × Nat → Mind (Option Bool), (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (runS 1 counts none M n).list) ∧ ∀ n, (runS 1 counts none M n).list.Nodup ∧ ∀ x, x ∈ (runS 1 counts none M n).list → XY x ∧ Allowed mean2 B2 x := by
  refine ⟨fun c => P ((c.1 + c.2.1 + c.2.2.1 + c.2.2.2) % 2 == 1), ?_⟩
  have e : ∀ n, runS 1 counts none (fun c => P ((c.1 + c.2.1 + c.2.2.1 + c.2.2.2) % 2 == 1)) n = runS 1 odd none P n := by
    intro n; induction n with
    | zero => rfl
    | succ n ih =>
      show tick 1 (P (((counts _).1 + (counts _).2.1 + (counts _).2.2.1 + (counts _).2.2.2) % 2 == 1)) _ = tick 1 (P (odd _)) _
      rw [counts_sum, ih]; rfl
  exact ⟨fun x a b => (odd_or_even.1 x a b).imp fun n h => by rw [e]; exact h, fun n => by rw [e]; exact odd_or_even.2.1 n⟩
/-! ### The same with "was the thing just made new?" -/
/-- Two states, one yes or no: b says whether the last tick put anything on the list. -/
def G (b : Bool) : Mind Bool where
  start := false
  next q c _ := match q with
    | false => (true, [(.st (c == (true, false)), .here)], fun _ => .old (.hand 0), Mv.stay.go)
    | true => if b then (false, [], fun _ => .old .here, Mv.front.go) else (false, [(.hand 0, .here), (.here, .hand 0)], fun _ => .old (.hand 0), Mv.on.go)
/-- the world, and whether the last tick put anything on the list -/
def runG : Nat → World Bool × Bool | 0 => (⟨false, fun _ => Finite.X, [Finite.X, Finite.Y], 0⟩, false) | n+1 => let W := tick 1 (G (runG n).2) (runG n).1; (W, decide (W.list.length ≠ (runG n).1.list.length))
theorem simG (n : Nat) : (runG (2*n)).1 = ⟨false, fun _ => (ms n).H, (ms n).L, (ms n).p⟩ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have g : ∀ u, (ms n).L[(ms n).p]? = some u → Allowed mean2 B2 u := fun u h => ((ms_good n).2 u (List.mem_of_getElem? h)).2
    show tick 1 (G (decide ((tick 1 (G (runG (2*n)).2) (runG (2*n)).1).list.length ≠ (runG (2*n)).1.list.length))) (tick 1 (G (runG (2*n)).2) (runG (2*n)).1) = _
    generalize (runG (2*n)).2 = b0
    rw [ih]; show _ = World.mk false (fun _ => (mac (ms n)).H) (mac (ms n)).L (mac (ms n)).p
    generalize ms n = w at g ⊢
    cases hu : w.L[w.p]? with
    | none =>
      have t : tick 1 (G b0) ⟨false, fun _ => w.H, w.L, w.p⟩ = ⟨false, fun _ => w.H, w.L, w.p⟩ := by unfold tick; rw [hu]
      rw [t]; unfold tick mac; rw [hu]
    | some u =>
      have o := pr_oth u (g u hu)
      have t : tick 1 (G b0) ⟨false, fun _ => w.H, w.L, w.p⟩ = ⟨true, fun _ => w.H, if pr u ∈ w.L then w.L else w.L ++ [pr u], w.p⟩ := by
        unfold tick; rw [hu]; show World.mk _ _ (List.foldl put w.L _) _ = _; rw [← act_pr w.H u w.L o]; rfl
      rw [t]
      by_cases c : pr u ∈ w.L
      · have k : mac w = ⟨w.H, both w.H u w.L, w.p+1⟩ := by unfold mac; rw [hu]; exact if_pos c
        rw [if_pos c, k]
        have z : decide (w.L.length ≠ w.L.length) = false := by simp
        show tick 1 (G (decide (w.L.length ≠ w.L.length))) _ = _
        rw [z]; exact tick_at 1 _ hu rfl
      · have k : mac w = ⟨u, w.L ++ [pr u], 0⟩ := by unfold mac; rw [hu]; exact if_neg c
        rw [if_neg c, k]
        have e : (w.L ++ [pr u])[w.p]? = some u := app hu
        have z : decide ((w.L ++ [pr u]).length ≠ w.L.length) = true := by simp
        show tick 1 (G (decide ((w.L ++ [pr u]).length ≠ w.L.length))) _ = _
        rw [z]; exact tick_at 1 _ e rfl
/-- **"Was the thing just made new on the list?" is enough:** two states, one mark, one hand, plain moves. -/
theorem new_or_not : (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (runG n).1.list) ∧ ∀ n, (runG n).1.list.Nodup ∧ ∀ x, x ∈ (runG n).1.list → XY x ∧ Allowed mean2 B2 x := by
  have gr : ∀ n, (runG n).1.list.Nodup ∧ ∀ k, ∃ N, (runG (n+k)).1.list = (runG n).1.list ++ N := by
    have nd : ∀ n, (runG n).1.list.Nodup := by
      intro n; induction n with
      | zero => show [Finite.X, Finite.Y].Nodup; decide
      | succ n ih => exact (tick_grows 1 _ _ ih).1
    refine fun n => ⟨nd n, fun k => ?_⟩
    induction k with
    | zero => exact ⟨[], by simp⟩
    | succ k ih => obtain ⟨N, e⟩ := ih; obtain ⟨N', e'⟩ := (tick_grows 1 (G (runG (n+k)).2) _ (nd (n+k))).2; exact ⟨N ++ N', by rw [← List.append_assoc, ← e]; exact e'⟩
  refine ⟨fun x xy a => ?_, fun n => ⟨(gr n).1, fun x hx => ?_⟩⟩
  · obtain ⟨n, h⟩ := ms_all x xy a; exact ⟨2*n, by rw [simG]; exact h⟩
  · obtain ⟨N, e⟩ := (gr n).2 n
    have : x ∈ (runG (n+n)).1.list := by rw [e]; exact List.mem_append.mpr (.inl hx)
    rw [← Nat.two_mul, simG] at this; exact (ms_good n).2 x this
#print axioms odd_or_even
#print axioms counts_enough
#print axioms new_or_not
end Audit18
namespace Audit18
open Finite (Item Allowed)
open Past (mean2 B2 add2 XY oth)
open Apart (Ch Who Src Mind World stt thing get told put acts tick put_all place_once mw mw_ok lists)
open GoBack (Avail Now)
/-! ## 3. Told everything about its own place, and where the list ends, but with plain moves only: no -/
/-- A mind with m hands that take: a start thing, the thing at the mark, or what another hand holds. It is told its own place number, the whole thing there (none: the list ends here, so it also learns how long the list is) and the meanings in its hands. It may act also at the end. Its mark stays, goes on by one, or goes to the front. -/
structure Plain (Q : Type) where
  start : Q
  next : Q → Nat → Option Item → List Ch → Q × List (Who × Who) × (Nat → Who) × Mv
variable {Q : Type}
def ans (m : Nat) (M : Plain Q) (w : World Q) := M.next w.q w.place w.list[w.place]? (told m w.hand)
def here (w : World Q) : Item := w.list[w.place]?.getD Finite.X
def stepP (m : Nat) (M : Plain Q) (w : World Q) : World Q :=
  ⟨(ans m M w).1, fun j => thing m w.hand (here w) ((ans m M w).2.2.1 j), (acts m w.hand (here w) (ans m M w).2.1).foldl put w.list, (ans m M w).2.2.2.go w.place⟩
def runP (m : Nat) (M : Plain Q) : Nat → World Q | 0 => ⟨M.start, fun _ => Finite.X, [Finite.X, Finite.Y], 0⟩ | n+1 => stepP m M (runP m M n)
section
variable (m : Nat) (M : Plain Q)
local notation "w" => runP m M
theorem nd (n : Nat) : (w n).list.Nodup := by
  induction n with
  | zero => show [Finite.X, Finite.Y].Nodup; decide
  | succ n ih => exact (put_all _ _ ih).1
theorem gr (n k : Nat) : ∃ N, (w (n+k)).list = (w n).list ++ N := by
  induction k with
  | zero => exact ⟨[], by simp⟩
  | succ k ih => obtain ⟨N, e⟩ := ih; obtain ⟨N', e', _⟩ := (put_all (acts m (w (n+k)).hand (here (w (n+k))) (ans m M (w (n+k))).2.1) _ (nd m M (n+k))).2; exact ⟨N ++ N', by rw [← List.append_assoc, ← e]; exact e'⟩
theorem keep {n n' p : Nat} {u : Item} (le : n ≤ n') (h : (w n).list[p]? = some u) : (w n').list[p]? = some u := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le le; obtain ⟨N, e⟩ := gr m M n k; rw [e]; exact app h
theorem mono {n n' : Nat} {u : Item} (le : n ≤ n') (h : u ∈ (w n).list) : u ∈ (w n').list := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le le; obtain ⟨N, e⟩ := gr m M n k; rw [e]; exact List.mem_append.mpr (.inl h)
theorem lenm {n n' : Nat} (le : n ≤ n') : (w n).list.length ≤ (w n').list.length := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le le; obtain ⟨N, e⟩ := gr m M n k; rw [e, List.length_append]; omega
theorem same_place {n n' p p' : Nat} {u : Item} (h : (w n).list[p]? = some u) (h' : (w n').list[p']? = some u) : p = p' :=
  place_once (nd m M (max n n')) (keep m M (Nat.le_max_left _ _) h) (keep m M (Nat.le_max_right _ _) h')
theorem xy_in (n : Nat) (y : Bool) : stt y ∈ (w n).list := mono m M (Nat.zero_le n) (by show stt y ∈ [Finite.X, Finite.Y]; cases y <;> decide)
theorem here_in (n : Nat) : here (w n) ∈ (w n).list := by
  unfold here; cases e : (w n).list[(w n).place]? with
  | none => exact xy_in m M n false
  | some u => exact List.mem_of_getElem? e
/-- everything held is on the list, and so are both makers of everything on the list -/
theorem closed (n : Nat) : (∀ j, (w n).hand j ∈ (w n).list) ∧ ∀ a b, .made a b ∈ (w n).list → a ∈ (w n).list ∧ b ∈ (w n).list := by
  induction n with
  | zero => exact ⟨fun j => xy_in m M 0 false, fun a b h => by
      have h : Item.made a b = Finite.X ∨ Item.made a b = Finite.Y := by simpa [runP] using h
      exact h.elim (fun e => by cases e) (fun e => by cases e)⟩
  | succ n ih =>
    have t : ∀ v, thing m (w n).hand (here (w n)) v ∈ (w n).list := fun v => by
      cases v with
      | st y => exact xy_in m M n y
      | here => exact here_in m M n
      | hand j => show (if j < m then _ else _) ∈ _; split; exact ih.1 j; exact xy_in m M n false
    refine ⟨fun j => mono m M (Nat.le_succ n) (t _), fun a b h => ?_⟩
    obtain ⟨_, N, e, s⟩ := put_all (acts m (w n).hand (here (w n)) (ans m M (w n)).2.1) _ (nd m M n)
    have h : Item.made a b ∈ List.foldl put (w n).list (acts m (w n).hand (here (w n)) (ans m M (w n)).2.1) := h
    rw [e] at h; rcases List.mem_append.mp h with h | h
    · exact ⟨mono m M (Nat.le_succ n) (ih.2 a b h).1, mono m M (Nat.le_succ n) (ih.2 a b h).2⟩
    · obtain ⟨p, _, q⟩ := List.mem_map.mp (s _ h); cases q; exact ⟨mono m M (Nat.le_succ n) (t _), mono m M (Nat.le_succ n) (t _)⟩
/-- the thing that comes to be at a place -/
theorem exZ (p : Nat) : ∃ z : Item, ∀ (n : Nat) (u : Item), (w n).list[p]? = some u → u = z := by
  by_cases h : ∃ (n : Nat) (u : Item), (w n).list[p]? = some u
  · obtain ⟨n0, z, h⟩ := h
    exact ⟨z, fun n u e => by have a := keep m M (Nat.le_max_left n0 n) h; have b := keep m M (Nat.le_max_right n0 n) e; rw [a] at b; exact (Option.some.inj b).symm⟩
  · exact ⟨Finite.X, fun n u e => absurd ⟨n, u, e⟩ h⟩
noncomputable def Z (p : Nat) : Item := Classical.choose (exZ m M p)
theorem hZ {n p : Nat} {u : Item} (h : (w n).list[p]? = some u) : u = Z m M p := Classical.choose_spec (exZ m M p) n u h
theorem atZ {n p : Nat} (h : p < (w n).list.length) : (w n).list[p]? = some (Z m M p) := by
  have e := List.getElem?_eq_getElem h; rw [e, hZ m M e]
/-! ### The route from the front: fixed, as long as the end is not seen -/
/-- where a held thing comes from: held at the front by hand b, a start thing, or taken at a place -/
inductive Prov | fr (b : Nat) | st (y : Bool) | at (q : Nat)
structure Rt (Q : Type) where
  c : Q × List Ch
  p : Nat
  v : Nat → Prov
def pw (r : Rt Q) : Who → Prov | .st y => .st y | .hand j => if j < m then r.v j else .st false | .here => .at r.p
noncomputable def rans (r : Rt Q) := M.next r.c.1 r.p (some (Z m M r.p)) r.c.2
noncomputable def rt (s : Q × List Ch) : Nat → Rt Q
  | 0 => ⟨s, 0, .fr⟩
  | k+1 => let r := rt s k; ⟨((rans m M r).1, (List.range m).map (fun j => mw r.c.2 (mean2 (Z m M r.p)) ((rans m M r).2.2.1 j))), (rans m M r).2.2.2.go r.p, fun j => pw m r ((rans m M r).2.2.1 j)⟩
noncomputable def ev (H : Nat → Item) : Prov → Item | .fr b => H b | .st y => stt y | .at q => Z m M q
def ctl (n : Nat) : Q × List Ch := ((w n).q, told m (w n).hand)
/-- k ticks after the front at moment a, all is as the route says -/
structure Fol (a k : Nat) : Prop where
  c : ctl m M (a+k) = (rt m M (ctl m M a) k).c
  p : (w (a+k)).place = (rt m M (ctl m M a) k).p
  v : ∀ j, j < m → (w (a+k)).hand j = ev m M (w a).hand ((rt m M (ctl m M a) k).v j)
theorem fol0 {a : Nat} (h : (w a).place = 0) : Fol m M a 0 := ⟨rfl, h, fun _ _ => rfl⟩
/-- on the route the mind answers as the route says -/
theorem same_ans {a k : Nat} (f : Fol m M a k) (h : (w (a+k)).place < (w (a+k)).list.length) : ans m M (w (a+k)) = rans m M (rt m M (ctl m M a) k) ∧ here (w (a+k)) = Z m M (rt m M (ctl m M a) k).p := by
  have e := atZ m M h
  refine ⟨?_, by unfold here; rw [e, f.p]; rfl⟩
  unfold ans rans; rw [e, f.p]
  have := f.c; unfold ctl at this; rw [← show ((w (a+k)).q, told m (w (a+k)).hand).1 = (w (a+k)).q from rfl, ← show ((w (a+k)).q, told m (w (a+k)).hand).2 = told m (w (a+k)).hand from rfl, this]; rfl
theorem thing_pw {a k : Nat} (f : Fol m M a k) (h : (w (a+k)).place < (w (a+k)).list.length) (x : Who) : thing m (w (a+k)).hand (here (w (a+k))) x = ev m M (w a).hand (pw m (rt m M (ctl m M a) k) x) := by
  cases x with
  | st y => rfl
  | here => exact (same_ans m M f h).2
  | hand j =>
    show (if j < m then _ else _) = ev m M _ (if j < m then _ else _)
    by_cases c : j < m
    · rw [if_pos c, if_pos c]; exact f.v j c
    · rw [if_neg c, if_neg c]; rfl
theorem folS {a k : Nat} (f : Fol m M a k) (h : (w (a+k)).place < (w (a+k)).list.length) : Fol m M a (k+1) := by
  obtain ⟨ea, eh⟩ := same_ans m M f h
  refine ⟨?_, ?_, fun j _ => ?_⟩
  · show ((ans m M (w (a+k))).1, told m (fun j => thing m (w (a+k)).hand (here (w (a+k))) ((ans m M (w (a+k))).2.2.1 j))) = _
    rw [ea]; refine Prod.ext rfl ?_
    show (List.range m).map _ = (List.range m).map _
    refine List.map_congr_left (fun j _ => ?_)
    show mean2 (thing m _ _ _) = _; rw [mw_ok, eh, ← f.c]; rfl
  · show (ans m M (w (a+k))).2.2.2.go (w (a+k)).place = _; rw [ea, f.p]; rfl
  · show thing m (w (a+k)).hand (here (w (a+k))) ((ans m M (w (a+k))).2.2.1 j) = _
    rw [thing_pw m M f h, ea]; rfl
theorem fr_lt (s : Q × List Ch) : ∀ k j b, j < m → (rt m M s k).v j = .fr b → b < m
  | 0, j, b, h, e => by have e : Prov.fr j = .fr b := e; cases e; exact h
  | k+1, j, b, h, e => by
      have e : pw m (rt m M s k) ((rans m M (rt m M s k)).2.2.1 j) = .fr b := e
      revert e; cases (rans m M (rt m M s k)).2.2.1 j with
      | st y => intro e; cases e
      | here => intro e; cases e
      | hand j' =>
        intro e; have e : (if j' < m then _ else _) = _ := e; split at e
        · next c => exact fr_lt s k j' b c e
        · cases e
/-- what was taken was taken at a place the route had come to -/
theorem at_was (s : Q × List Ch) : ∀ k j q, (rt m M s k).v j = .at q → ∃ i, i < k ∧ (rt m M s i).p = q
  | 0, j, q, e => by have e : Prov.fr j = .at q := e; cases e
  | k+1, j, q, e => by
      have e : pw m (rt m M s k) ((rans m M (rt m M s k)).2.2.1 j) = .at q := e
      revert e; cases (rans m M (rt m M s k)).2.2.1 j with
      | st y => intro e; cases e
      | here => intro e; cases e; exact ⟨k, Nat.lt_succ_self _, rfl⟩
      | hand j' =>
        intro e; have e : (if j' < m then _ else _) = _ := e; split at e
        · obtain ⟨i, hi, h⟩ := at_was s k j' q e; exact ⟨i, by omega, h⟩
        · cases e
/-! ### Passes -/
theorem place_up {n : Nat} (h : (w (n+1)).place ≠ 0) : (w n).place ≤ (w (n+1)).place := by
  have e : (w (n+1)).place = (ans m M (w n)).2.2.2.go (w n).place := rfl
  rw [e] at h ⊢; revert h; cases (ans m M (w n)).2.2.2 with
  | stay => exact fun _ => Nat.le_refl _
  | on => exact fun _ => Nat.le_succ _
  | front => exact fun h => absurd rfl h
/-- the pass that moment n belongs to: it began at the front at moment a, k ticks ago; since then the mark follows the route, or has seen the end and is past all that was on the list at a -/
structure Pass (t n a k : Nat) : Prop where
  eq : n = a + k
  le : t ≤ a
  p0 : (w a).place = 0
  ne : ∀ i, 0 < i → i ≤ k → (w (a+i)).place ≠ 0
  alt : (∀ i, i ≤ k → Fol m M a i) ∨ (w a).list.length ≤ (w n).place
theorem pass {t : Nat} (h : (w t).place = 0) : ∀ d, ∃ a k, Pass m M t (t+d) a k
  | 0 => ⟨t, 0, rfl, Nat.le_refl _, h, fun i a b => by omega, .inl (fun i hi => by rw [Nat.le_zero.mp hi]; exact fol0 m M h)⟩
  | d+1 => by
      obtain ⟨a, k, P⟩ := pass h d
      by_cases c : (w (t+d+1)).place = 0
      · exact ⟨t+d+1, 0, rfl, by omega, c, fun i a b => by omega, .inl (fun i hi => by rw [Nat.le_zero.mp hi]; exact fol0 m M c)⟩
      · have up := place_up m M c; have e := P.eq
        refine ⟨a, k+1, by rw [← Nat.add_assoc, e]; rfl, P.le, P.p0, fun i a b => ?_, ?_⟩
        · by_cases q : i = k+1
          · subst q; rw [← Nat.add_assoc, ← e]; exact c
          · exact P.ne i a (by omega)
        · rcases P.alt with f | f
          · by_cases l : (w (a+k)).place < (w (a+k)).list.length
            · exact .inl (fun i hi => by
                by_cases q : i = k+1
                · subst q; exact folS m M (f k (Nat.le_refl _)) l
                · exact f i (by omega))
            · refine .inr (Nat.le_trans (Nat.le_trans (lenm m M (Nat.le_add_right a k)) (Nat.le_of_not_lt l)) ?_); rw [← e]; exact up
          · exact .inr (Nat.le_trans f up)
theorem pass_one {t t' n a k a' k' : Nat} (P : Pass m M t n a k) (P' : Pass m M t' n a' k') : a = a' ∧ k = k' := by
  have e := P.eq; have e' := P'.eq
  have : a = a' := by
    rcases Nat.lt_trichotomy a a' with l | l | l
    · exact absurd P'.p0 (by have := P.ne (a'-a) (by omega) (by omega); rwa [show a + (a'-a) = a' by omega] at this)
    · exact l
    · exact absurd P.p0 (by have := P'.ne (a-a') (by omega) (by omega); rwa [show a' + (a-a') = a by omega] at this)
  exact ⟨this, by omega⟩
theorem up_in {t n a k : Nat} (P : Pass m M t n a k) : ∀ i j, i + j ≤ k → (w (a+i)).place ≤ (w (a+(i+j))).place := by
  intro i j; induction j with
  | zero => exact fun _ => Nat.le_refl _
  | succ j ih => intro h; exact Nat.le_trans (ih (by omega)) (place_up m M (n := a+(i+j)) (P.ne (i+j+1) (by omega) (by omega)))
end
end Audit18
namespace Audit18
open Finite (Item Allowed isMade fits)
open Past (mean2 B2 add2 XY oth)
open Apart (Ch Who Src Mind World stt thing get told put acts tick put_all place_once mw mw_ok lists)
open GoBack (Avail Now)
variable {Q : Type}
section
variable (m : Nat) (M : Plain Q)
local notation "w" => runP m M
/-- the first k with P k (0 if there is none) -/
noncomputable def fk (P : Nat → Prop) : Nat := open Classical in if h : ∃ k, P k ∧ ∀ i, i < k → ¬ P i then Classical.choose h else 0
theorem fk_eq {P : Nat → Prop} {k : Nat} (h : P k) (f : ∀ i, i < k → ¬ P i) : fk P = k := by
  have e : ∃ k, P k ∧ ∀ i, i < k → ¬ P i := ⟨k, h, f⟩
  unfold fk; rw [dif_pos e]; obtain ⟨a, b⟩ := Classical.choose_spec e
  rcases Nat.lt_trichotomy (Classical.choose e) k with l | l | l
  · exact absurd a (f _ l)
  · exact l
  · exact absurd h (b _ l)
theorem fk_ex {P : Nat → Prop} (h : ∃ k, P k) : P (fk P) ∧ ∀ i, i < fk P → ¬ P i := by
  obtain ⟨k, h⟩ := h
  have : ∀ n, ∀ k, k ≤ n → P k → ∃ k, P k ∧ ∀ i, i < k → ¬ P i := by
    intro n; induction n with
    | zero => exact fun k l h => ⟨k, h, fun i hi => by omega⟩
    | succ n ih =>
      intro k l h; by_cases c : ∃ i, i < k ∧ P i
      · obtain ⟨i, a, b⟩ := c; exact ih i (by omega) b
      · exact ⟨k, h, fun i hi q => c ⟨i, hi, q⟩⟩
  have e := this k k (Nat.le_refl _) h
  unfold fk; rw [dif_pos e]; exact Classical.choose_spec e
noncomputable def of : Prov → Item | .at q => Z m M q | _ => Finite.X
/-- what the hands hold at the first moment P comes true on the route, for every way to start -/
noncomputable def gather (lc : List (Q × List Ch)) (P : Q × List Ch → Nat → Prop) : List Item :=
  lc.flatMap (fun s => (List.range m).map (fun j => of m M ((rt m M s (fk (P s))).v j)))
theorem flat_len {A B : Type} (f : A → List B) (c : Nat) : ∀ l : List A, (∀ a, a ∈ l → (f a).length = c) → (l.flatMap f).length = l.length * c
  | [], _ => by simp
  | a :: l, h => by rw [List.flatMap_cons, List.length_append, h a (List.mem_cons_self _ _), flat_len f c l (fun b hb => h b (List.mem_cons_of_mem _ hb)), List.length_cons, Nat.succ_mul, Nat.add_comm]
theorem gather_len (lc : List (Q × List Ch)) (P : Q × List Ch → Nat → Prop) : (gather m M lc P).length = lc.length * m := flat_len _ _ _ (fun _ _ => by simp)
theorem in_gather {lc : List (Q × List Ch)} {P : Q × List Ch → Nat → Prop} {s : Q × List Ch} {k j q : Nat} (hs : s ∈ lc) (hj : j < m) (h : P s k) (f : ∀ i, i < k → ¬ P s i) (e : (rt m M s k).v j = .at q) : Z m M q ∈ gather m M lc P :=
  List.mem_flatMap.mpr ⟨s, hs, List.mem_map.mpr ⟨j, List.mem_range.mpr hj, by rw [fk_eq h f, e]; rfl⟩⟩
/-- the things that are on the list at t and may still be in a hand at the front later -/
noncomputable def Bad (lc : List (Q × List Ch)) (t : Nat) : List Item :=
  (List.range m).map (w t).hand ++ gather m M lc (fun s k => 0 < k ∧ (rt m M s k).p = 0) ++ gather m M lc (fun s k => (w t).list.length ≤ (rt m M s k).p)
theorem bad_len (lc : List (Q × List Ch)) (t : Nat) : (Bad m M lc t).length = m + lc.length * m + lc.length * m := by
  unfold Bad; rw [List.length_append, List.length_append, gather_len, gather_len]; simp
/-- where a held made thing comes from -/
theorem held {a k j : Nat} {u : Item} (f : Fol m M a k) (hj : j < m) (mu : isMade u = true) (h : (w (a+k)).hand j = u) :
    (∃ b, b < m ∧ (rt m M (ctl m M a) k).v j = .fr b ∧ (w a).hand b = u) ∨ ∃ q, (rt m M (ctl m M a) k).v j = .at q ∧ Z m M q = u := by
  rw [f.v j hj] at h; cases e : (rt m M (ctl m M a) k).v j with
  | fr b => rw [e] at h; exact .inl ⟨b, fr_lt m M _ k j b hj e, rfl, h⟩
  | st y => rw [e] at h; rw [← h] at mu; cases y <;> cases mu
  | «at» q => rw [e] at h; exact .inr ⟨q, rfl, h⟩
/-- **Lost.** Take a moment t at the front. All that is on the list then, but for `Bad`, is held later only while the mark follows its route among the places that were filled at t; never at the front, never after the end was seen. -/
theorem lost (lc : List (Q × List Ch)) (hc : ∀ n, ctl m M n ∈ lc) {t : Nat} (p0 : (w t).place = 0) {u : Item} (mu : isMade u = true) (hu : u ∈ (w t).list) (nb : u ∉ Bad m M lc t) :
    ∀ d a k, Pass m M t (t+d) a k → ∀ j, j < m → (w (t+d)).hand j = u → 0 < k ∧ (∀ i, i ≤ k → Fol m M a i) ∧ (w (t+d)).place < (w t).list.length := by
  obtain ⟨pu, lu, eu⟩ := List.getElem_of_mem hu
  have eu : (w t).list[pu]? = some u := by rw [List.getElem?_eq_getElem lu, eu]
  intro d; induction d using Nat.strongRecOn with
  | _ d ih =>
    cases d with
    | zero =>
      intro a k P j hj h
      exact absurd (List.mem_append.mpr (.inl (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨j, List.mem_range.mpr hj, h⟩))))) nb
    | succ d =>
      intro a' k' P' j hj h
      obtain ⟨b, l, P⟩ := pass m M p0 d
      have en := P.eq
      have tb := P.le
      -- u is at hand at t + d
      have key : (∀ i, i ≤ l → Fol m M b i) ∧ (w (t+d)).place < (w t).list.length := by
        have h : thing m (w (t+d)).hand (here (w (t+d))) ((ans m M (w (t+d))).2.2.1 j) = u := h
        revert h; cases (ans m M (w (t+d))).2.2.1 j with
        | st y => intro h; rw [← h] at mu; cases y <;> cases mu
        | hand j' =>
          intro h; have h : (if j' < m then _ else _) = u := h; split at h
          · next c => exact (ih d (Nat.lt_succ_self _) b l P j' c h).2
          · rw [← h] at mu; cases mu
        | here =>
          intro h; have h : here (w (t+d)) = u := h
          have e : (w (t+d)).list[(w (t+d)).place]? = some u := by
            unfold here at h; cases e : (w (t+d)).list[(w (t+d)).place]? with
            | none => rw [e] at h; have h : Finite.X = u := h; rw [← h] at mu; cases mu
            | some v => rw [e] at h; have h : v = u := h; rw [h]
          have pe := same_place m M e eu
          refine ⟨P.alt.elim id (fun f => ?_), by omega⟩
          have := lenm m M tb; omega
      obtain ⟨f, lt⟩ := key
      have f' : Fol m M b (l+1) := folS m M (f l (Nat.le_refl _)) (by rw [← en]; exact Nat.lt_of_lt_of_le lt (lenm m M (Nat.le_add_right _ _)))
      have h2 : (w (b+(l+1))).hand j = u := by rw [show b+(l+1) = t+(d+1) by omega]; exact h
      have nohand : ∀ b', b' < m → (w b).hand b' ≠ u := fun b' hb' q => by
        obtain ⟨d', rfl⟩ := Nat.exists_eq_add_of_le tb
        exact absurd (ih d' (by omega) (t+d') 0 ⟨rfl, tb, P.p0, fun i _ _ => by omega, .inl (fun i hi => by rw [Nat.le_zero.mp hi]; exact fol0 m M P.p0)⟩ b' hb' q).1 (Nat.lt_irrefl _)
      obtain ⟨q, eq, zq⟩ : ∃ q, (rt m M (ctl m M b) (l+1)).v j = .at q ∧ Z m M q = u := (held m M f' hj mu h2).elim (fun ⟨b', hb', _, e⟩ => absurd e (nohand b' hb')) id
      have before : ∀ i, 0 < i → i ≤ l → (rt m M (ctl m M b) i).p ≠ 0 := fun i a c => by rw [← (f i c).p]; exact P.ne i a c
      have under : ∀ i, i ≤ l → (rt m M (ctl m M b) i).p < (w t).list.length := fun i hi => by
        rw [← (f i hi).p]; have := up_in m M P i (l-i) (by omega); rw [show i + (l-i) = l by omega, ← en] at this; omega
      by_cases c : (w (t+(d+1))).place = 0
      · refine absurd ?_ nb
        rw [← zq]; refine List.mem_append.mpr (.inl (List.mem_append.mpr (.inr (in_gather m M (hc b) hj ⟨Nat.succ_pos l, ?_⟩ (fun i hi q => before i q.1 (by omega) q.2) eq))))
        rw [← f'.p, show b+(l+1) = t+(d+1) by omega]; exact c
      · have P1 : Pass m M t (t+(d+1)) b (l+1) := ⟨by omega, tb, P.p0, fun i a c' => by
            by_cases q : i = l+1
            · subst q; rw [show b+(l+1) = t+(d+1) by omega]; exact c
            · exact P.ne i a (by omega), .inl (fun i hi => by
            by_cases q : i = l+1
            · subst q; exact f'
            · exact f i (by omega))⟩
        obtain ⟨rfl, rfl⟩ := pass_one m M P1 P'
        refine ⟨Nat.succ_pos _, fun i hi => ?_, Classical.byContradiction (fun q' => ?_)⟩
        · by_cases q : i = l+1
          · subst q; exact f'
          · exact f i (by omega)
        · refine absurd ?_ nb
          rw [← zq]; refine List.mem_append.mpr (.inr (in_gather m M (hc b) hj ?_ (fun i hi q => ?_) eq))
          · show _ ≤ (rt m M _ _).p; rw [← f'.p, show b+(l+1) = t+(d+1) by omega]; exact Nat.le_of_not_lt q'
          · have q : (w t).list.length ≤ (rt m M _ i).p := q
            have := under i (by omega); omega
end
end Audit18
namespace Audit18
open Finite (Item Allowed isMade fits lf)
open Past (mean2 B2 add2 XY oth)
open Apart (Ch Who Src Mind World stt thing get told put acts tick put_all place_once mw mw_ok lists)
open GoBack (Avail Now)
variable {Q : Type}
theorem split_len {A : Type} (p : A → Bool) : ∀ l : List A, l.length = (l.filter p).length + (l.filter (fun a => !p a)).length
  | [] => rfl
  | a :: l => by have := split_len p l; cases h : p a <;> simp [h] <;> omega
/-- pigeonholes -/
theorem php {A : Type} (f : A → Nat) (B : Nat) : ∀ (F : List Nat) (U : List A), (∀ u, u ∈ U → f u ∈ F) → (∀ a, a ∈ F → (U.filter (fun u => f u == a)).length ≤ B) → U.length ≤ F.length * B
  | [], U, h, _ => by cases U with | nil => simp | cons a U => exact absurd (h a (List.mem_cons_self _ _)) (List.not_mem_nil _)
  | a :: F, U, h, b => by
      have e := split_len (fun u => f u == a) U
      have r := php f B F (U.filter (fun u => !(f u == a))) (fun u hu => by
        obtain ⟨h1, h2⟩ := List.mem_filter.mp hu
        rcases List.mem_cons.mp (h u h1) with q | q
        · rw [q] at h2; simp at h2
        · exact q) (fun c hc => by
        refine Nat.le_trans ?_ (b c (List.mem_cons_of_mem _ hc))
        rw [List.filter_filter]
        have : ∀ l : List A, (l.filter (fun u => (f u == c) && !(f u == a))).length ≤ (l.filter (fun u => f u == c)).length := by
          intro l; induction l with
          | nil => simp
          | cons x l ih => simp only [List.filter_cons]; cases f x == c <;> cases f x == a <;> simp <;> omega
        exact this U)
      have := b a (List.mem_cons_self _ _)
      rw [List.length_cons, Nat.succ_mul]; omega
section
variable (m : Nat) (M : Plain Q)
local notation "w" => runP m M
theorem made_of {n : Nat} {a b : Item} (h0 : .made a b ∉ (w n).list) (h : .made a b ∈ (w (n+1)).list) :
    ∃ x y, (x, y) ∈ (ans m M (w n)).2.1 ∧ thing m (w n).hand (here (w n)) x = a ∧ thing m (w n).hand (here (w n)) y = b := by
  obtain ⟨_, N, e, s⟩ := put_all (acts m (w n).hand (here (w n)) (ans m M (w n)).2.1) _ (nd m M n)
  have h : Item.made a b ∈ List.foldl put (w n).list (acts m (w n).hand (here (w n)) (ans m M (w n)).2.1) := h
  rw [e] at h; rcases List.mem_append.mp h with h | h
  · exact absurd h h0
  · obtain ⟨⟨x, y⟩, hp, q⟩ := List.mem_map.mp (s _ h); injection q with q1 q2; exact ⟨x, y, (List.mem_filter.mp hp).1, q1, q2⟩
/-- a made thing pointed at is in a hand or at the mark -/
theorem pointed {n : Nat} {u : Item} {x : Who} (mu : isMade u = true) (h : thing m (w n).hand (here (w n)) x = u) : (∃ j, j < m ∧ x = .hand j ∧ (w n).hand j = u) ∨ x = .here ∧ (w n).list[(w n).place]? = some u := by
  cases x with
  | st y => rw [← h] at mu; cases y <;> cases mu
  | hand j =>
    have h : (if j < m then _ else _) = u := h; split at h
    · next c => exact .inl ⟨j, c, rfl, h⟩
    · rw [← h] at mu; cases mu
  | here =>
    refine .inr ⟨rfl, ?_⟩; have h : here (w n) = u := h; unfold here at h
    cases e : (w n).list[(w n).place]? with
    | none => rw [e] at h; have h : Finite.X = u := h; rw [← h] at mu; cases mu
    | some v => rw [e] at h; have h : v = u := h; rw [h]
theorem first {t n : Nat} {x : Item} (h0 : x ∉ (w t).list) (h : x ∈ (w n).list) : ∃ n, t ≤ n ∧ x ∉ (w n).list ∧ x ∈ (w (n+1)).list := by
  have : ∀ d, x ∈ (w (t+d)).list → ∃ n, t ≤ n ∧ x ∉ (w n).list ∧ x ∈ (w (n+1)).list := by
    intro d; induction d with
    | zero => exact fun h => absurd h h0
    | succ d ih => intro h; by_cases c : x ∈ (w (t+d)).list; exact ih c; exact ⟨t+d, Nat.le_add_right _ _, c, h⟩
  exact this n (mono m M (Nat.le_add_left n t) h)
theorem all_by (hAll : ∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (w n).list) : ∀ U : List Item, (∀ u, u ∈ U → XY u ∧ Allowed mean2 B2 u) → ∃ T, ∀ u, u ∈ U → u ∈ (w T).list
  | [], _ => ⟨0, fun u h => absurd h (List.not_mem_nil _)⟩
  | a :: U, h => by
      obtain ⟨T, i⟩ := all_by hAll U (fun u hu => h u (List.mem_cons_of_mem _ hu))
      obtain ⟨n, j⟩ := hAll a (h a (List.mem_cons_self _ _)).1 (h a (List.mem_cons_self _ _)).2
      exact ⟨max T n, fun u hu => (List.mem_cons.mp hu).elim (fun e => e ▸ mono m M (Nat.le_max_right _ _) j) (fun hu => mono m M (Nat.le_max_left _ _) (i u hu))⟩
/-- a thing pointed at, that was on the list at t and is not `Bad`: the mark still follows its route among the places filled at t, and the thing is not in a hand at the front -/
theorem lost' (lc : List (Q × List Ch)) (hc : ∀ n, ctl m M n ∈ lc) {t : Nat} (p0 : (w t).place = 0) {u : Item} (mu : isMade u = true) (hu : u ∈ (w t).list) (nb : u ∉ Bad m M lc t)
    {n a k : Nat} (P : Pass m M t n a k) {x : Who} (h : thing m (w n).hand (here (w n)) x = u) : (∀ i, i ≤ k → Fol m M a i) ∧ (w n).place < (w t).list.length ∧ ∀ b, b < m → (w a).hand b ≠ u := by
  have ta := P.le; have e := P.eq
  have front : ∀ b, b < m → (w a).hand b ≠ u := fun b hb q => by
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le ta
    exact absurd (lost m M lc hc p0 mu hu nb d (t+d) 0 ⟨rfl, ta, P.p0, fun i _ _ => by omega, .inl (fun i hi => by rw [Nat.le_zero.mp hi]; exact fol0 m M P.p0)⟩ b hb q).1 (Nat.lt_irrefl _)
  rcases pointed m M mu h with ⟨j, hj, _, q⟩ | ⟨_, q⟩
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_trans ta (by omega : a ≤ n))
    have := lost m M lc hc p0 mu hu nb d a k P j hj q; exact ⟨this.2.1, this.2.2, front⟩
  · obtain ⟨pu, lu, eu⟩ := List.getElem_of_mem hu
    have eu : (w t).list[pu]? = some u := by rw [List.getElem?_eq_getElem lu, eu]
    have pe := same_place m M q eu
    exact ⟨P.alt.elim id (fun f => by have := lenm m M ta; omega), by omega, front⟩
/-- a held thing that was put on the list later than another: when the mark first came to the later one, the earlier one was in a hand already -/
theorem arrive (lc : List (Q × List Ch)) (hc : ∀ n, ctl m M n ∈ lc) {t n a k : Nat} (P : Pass m M t n a k) (f : ∀ i, i ≤ k → Fol m M a i) {z : Item} (mz : isMade z = true) (nohand : ∀ b, b < m → (w a).hand b ≠ z)
    {j pz pv i1 n' : Nat} (hj : j < m) (hz : (w n).hand j = z) (ez : (w n').list[pz]? = some z) (lt : pz < pv) (hi1 : i1 ≤ k) (hp : (w (a+i1)).place = pv) : z ∈ gather m M lc (fun s k => (rt m M s k).p = pv) := by
  have en := P.eq
  obtain ⟨a1, a2⟩ := fk_ex (P := fun i => (rt m M (ctl m M a) i).p = pv) ⟨i1, by show _ = _; rw [← (f i1 hi1).p]; exact hp⟩
  revert a1 a2; generalize fk (fun i => (rt m M (ctl m M a) i).p = pv) = i0; intro a1 a2
  have l01 : i0 ≤ i1 := Nat.le_of_not_lt (fun q => a2 i1 q (by show _ = _; rw [← (f i1 hi1).p]; exact hp))
  have pi0 : (w (a+i0)).place = pv := by rw [(f i0 (by omega)).p]; exact a1
  have back : ∀ r, i0 + r ≤ k → (∃ j, j < m ∧ (w (a+(i0+r))).hand j = z) → ∃ j, j < m ∧ (w (a+i0)).hand j = z := by
    intro r; induction r with
    | zero => exact fun _ h => h
    | succ r ih =>
      rintro hr ⟨j, hj, h⟩
      have h : thing m (w (a+(i0+r))).hand (here (w (a+(i0+r)))) ((ans m M (w (a+(i0+r)))).2.2.1 j) = z := h
      rcases pointed m M mz h with ⟨j', hj', _, q⟩ | ⟨_, q⟩
      · exact ih (by omega) ⟨j', hj', q⟩
      · have := same_place m M q ez; have := up_in m M P i0 r (by omega); omega
  obtain ⟨j', hj', h⟩ := back (k-i0) (by omega) ⟨j, hj, by rw [show a+(i0+(k-i0)) = n by omega]; exact hz⟩
  rcases held m M (f i0 (by omega)) hj' mz h with ⟨b, hb, _, q⟩ | ⟨q, eq, zq⟩
  · exact absurd q (nohand b hb)
  · rw [← zq]; exact in_gather m M (hc a) hj' a1 a2 eq
/-- **First use.** v was not on the list at t (t at the front); u was, and is lost. When [v, u] is first made, the pass began at a front moment with v in some hand b and some way to start s, and it is the first such moment for (s, b). So there are few such moments, however many u there are. -/
theorem first_use (lc : List (Q × List Ch)) (hc : ∀ n, ctl m M n ∈ lc) {t : Nat} (p0 : (w t).place = 0) {u v : Item} (mu : isMade u = true) (hu : u ∈ (w t).list) (nb : u ∉ Bad m M lc t)
    (mv : isMade v = true) (hv : v ∉ (w t).list) (o : oth v u = true) {n : Nat} (tn : t ≤ n) (h0 : .made v u ∉ (w n).list) (h1 : .made v u ∈ (w (n+1)).list) :
    ∃ a k, Pass m M t n a k ∧ a ∈ lc.flatMap (fun s => (List.range m).map (fun b => fk (fun a => t ≤ a ∧ (w a).place = 0 ∧ ctl m M a = s ∧ (w a).hand b = v))) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le tn
  obtain ⟨a, k, P⟩ := pass m M p0 d
  refine ⟨a, k, P, ?_⟩
  obtain ⟨x, y, hxy, hx, hy⟩ := made_of m M h0 h1
  obtain ⟨f, lt, nohand⟩ := lost' m M lc hc p0 mu hu nb P hy
  have en := P.eq; have ta := P.le
  have under : ∀ i, i ≤ k → (rt m M (ctl m M a) i).p < (w t).list.length := fun i hi => by
    rw [← (f i hi).p]; have := up_in m M P i (k-i) (by omega); rw [show i + (k-i) = k by omega, ← en] at this; omega
  -- v is held, and was held at the front
  obtain ⟨j, hj, xj, hjv⟩ : ∃ j, j < m ∧ x = .hand j ∧ (w (t+d)).hand j = v := (pointed m M mv hx).elim id (fun ⟨_, q⟩ => by
    rw [keep m M tn (atZ m M lt)] at q; have q := Option.some.inj q
    exact absurd (by rw [← q]; exact List.mem_of_getElem? (atZ m M lt)) hv)
  obtain ⟨b, hb, eb, hbv⟩ : ∃ b, b < m ∧ (rt m M (ctl m M a) k).v j = .fr b ∧ (w a).hand b = v := (held m M (f k (Nat.le_refl _)) hj mv (by rw [← en]; exact hjv)).elim id (fun ⟨q, eq, zq⟩ => by
    obtain ⟨i, hi, e⟩ := at_was m M _ _ _ _ eq
    have := under i (by omega); rw [e] at this
    exact absurd (by rw [← zq]; exact List.mem_of_getElem? (atZ m M this)) hv)
  obtain ⟨⟨q1, q2, q3, q4⟩, first⟩ := fk_ex (P := fun a' => t ≤ a' ∧ (w a').place = 0 ∧ ctl m M a' = ctl m M a ∧ (w a').hand b = v) ⟨a, ta, P.p0, rfl, hbv⟩
  have mem : fk (fun a' => t ≤ a' ∧ (w a').place = 0 ∧ ctl m M a' = ctl m M a ∧ (w a').hand b = v) ∈ lc.flatMap (fun s => (List.range m).map (fun b => fk (fun a => t ≤ a ∧ (w a).place = 0 ∧ ctl m M a = s ∧ (w a).hand b = v))) :=
    List.mem_flatMap.mpr ⟨_, hc a, List.mem_map.mpr ⟨b, List.mem_range.mpr hb, rfl⟩⟩
  revert q1 q2 q3 q4 first mem; generalize fk (fun a' => t ≤ a' ∧ (w a').place = 0 ∧ ctl m M a' = ctl m M a ∧ (w a').hand b = v) = a1; intro first q1 q2 q3 q4 mem
  have le : a1 ≤ a := Nat.le_of_not_lt (fun l => first a l ⟨ta, P.p0, rfl, hbv⟩)
  -- the first pass of this kind makes [v, u] too, k ticks after its start
  have f1 : ∀ i, i ≤ k → Fol m M a1 i := by
    intro i; induction i with
    | zero => exact fun _ => fol0 m M q2
    | succ i ih => intro hi; have g := ih (by omega); exact folS m M g (by rw [g.p, q3]; exact Nat.lt_of_lt_of_le (under i (by omega)) (lenm m M (by omega)))
  have g := f1 k (Nat.le_refl _); have g' := f k (Nat.le_refl _)
  have l1 : (w (a1+k)).place < (w (a1+k)).list.length := by rw [g.p, q3]; exact Nat.lt_of_lt_of_le (under k (Nat.le_refl _)) (lenm m M (by omega))
  have l2 : (w (a+k)).place < (w (a+k)).list.length := by rw [g'.p]; exact Nat.lt_of_lt_of_le (under k (Nat.le_refl _)) (lenm m M (by omega))
  have ax : (x, y) ∈ (ans m M (w (a1+k))).2.1 := by rw [(same_ans m M g l1).1, q3, ← (same_ans m M g' l2).1, ← en]; exact hxy
  have tx : thing m (w (a1+k)).hand (here (w (a1+k))) x = v := by
    rw [thing_pw m M g l1, q3, xj]; show ev m M _ (if j < m then _ else _) = v; rw [if_pos hj, eb]; exact q4
  have ty : thing m (w (a1+k)).hand (here (w (a1+k))) y = u := by
    rw [thing_pw m M g l1, q3]; rw [en, thing_pw m M g' l2] at hy
    revert hy; cases e : pw m (rt m M (ctl m M a) k) y with
    | fr b' =>
      intro hy; refine absurd hy (nohand b' ?_)
      revert e; cases y with
      | st y => intro e; cases e
      | here => intro e; cases e
      | hand j' =>
        intro e; have e : (if j' < m then _ else _) = _ := e; split at e
        · next c => exact fr_lt m M _ k j' b' c e
        · cases e
    | st y => exact id
    | «at» q => exact id
  have made : .made v u ∈ (w (a1+k+1)).list := by
    refine put_has _ _ _ (.inl (List.mem_map.mpr ⟨(x, y), List.mem_filter.mpr ⟨ax, ?_⟩, ?_⟩))
    · show oth (thing m _ _ x) (thing m _ _ y) = true; rw [tx, ty]; exact o
    · show Item.made (thing m _ _ x) (thing m _ _ y) = _; rw [tx, ty]
  -- so it is this very pass
  have ge : a + k ≤ a1 + k := Nat.le_of_not_lt (fun l => h0 (mono m M (by omega) made))
  have : a = a1 := by
    by_cases c : a = a1
    · exact c
    · omega
  rw [this]; exact mem
end
end Audit18
namespace Audit18
open Finite (Item Allowed isMade fits lf)
open Past (mean2 B2 add2 XY oth)
open Apart (Ch Who Src Mind World stt thing get told put acts tick put_all place_once mw mw_ok lists)
open GoBack (Avail Now)
variable {Q : Type}
theorem lf_inj (a : Nat) {i j : Nat} (e : lf a i = lf a j) : i = j := by rw [← Finite.num_lf a i, e, Finite.num_lf]
theorem lf_isMade (a i : Nat) : isMade (lf a i) = true := by rw [Finite.lf_made]; rfl
/-- if more than there are places, one is outside -/
theorem outside (U B : List Item) (nd : U.Nodup) (h : B.length < U.length) : ∃ u, u ∈ U ∧ u ∉ B :=
  Classical.byContradiction (fun no => by have := fits U B nd (fun x hx => Classical.byContradiction (fun q => no ⟨x, hx, q⟩)); omega)
theorem nd_filter {l : List Item} (p : Item → Bool) (h : l.Nodup) : (l.filter p).Nodup := List.Pairwise.filter p h
section
variable (m : Nat) (M : Plain Q)
local notation "w" => runP m M
/-- the mark goes to the front again and again: something is left out -/
theorem returns_miss (l : List Q) (fin : ∀ q, q ∈ l) (inf : ∀ T, ∃ n, T ≤ n ∧ (w n).place = 0) (hAll : ∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (w n).list) : False := by
  obtain ⟨ls, hls⟩ := lists m
  let lc : List (Q × List Ch) := l.flatMap (fun q => ls.map (fun c => (q, c)))
  have hc : ∀ n, ctl m M n ∈ lc := fun n => List.mem_flatMap.mpr ⟨_, fin _, List.mem_map.mpr ⟨_, hls (told m (w n).hand) (by simp [told]), rfl⟩⟩
  generalize lc = lc at hc
  let c := lc.length * m
  let B := m + c + c
  let n0 := c * B + B + B + c + 1
  -- many things that mean x, all on the list at a front moment t, and lost
  obtain ⟨T, hT⟩ := all_by m M hAll ((List.range n0).map (lf 0)) (fun u hu => by obtain ⟨i, _, e⟩ := List.mem_map.mp hu; subst e; exact ⟨(GoBack.lf_fact i).1.1, (GoBack.lf_fact i).1.2.1⟩)
  obtain ⟨t, hTt, p0⟩ := inf T
  let U := ((List.range n0).map (lf 0)).filter (fun u => !decide (u ∈ Bad m M lc t))
  have ndU0 : ((List.range n0).map (lf 0)).Nodup := GoBack.nodup_map (fun a b ne q => ne (lf_inj 0 q)) (List.nodup_range _)
  have ndU : U.Nodup := nd_filter _ ndU0
  have hU : ∀ u, u ∈ U → isMade u = true ∧ u ∈ (w t).list ∧ u ∉ Bad m M lc t ∧ XY u ∧ Allowed mean2 B2 u ∧ mean2 u = (true, false) := fun u hu => by
    obtain ⟨a, b⟩ := List.mem_filter.mp hu
    have i := mono m M hTt (hT u a); obtain ⟨j, _, e⟩ := List.mem_map.mp a; subst e
    exact ⟨lf_isMade _ _, i, by simpa using b, (GoBack.lf_fact j).1.1, (GoBack.lf_fact j).1.2.1, (GoBack.lf_fact j).1.2.2⟩
  have lenU : c * B + B + c < U.length := by
    have e := split_len (fun u => decide (u ∈ Bad m M lc t)) ((List.range n0).map (lf 0))
    have b := fits (((List.range n0).map (lf 0)).filter (fun u => decide (u ∈ Bad m M lc t))) (Bad m M lc t) (nd_filter _ ndU0) (fun x hx => by simpa using (List.mem_filter.mp hx).2)
    rw [bad_len] at b; rw [List.length_map, List.length_range] at e
    show c * B + B + c < (((List.range n0).map (lf 0)).filter (fun u => !decide (u ∈ Bad m M lc t))).length
    have : n0 = c * B + B + B + c + 1 := rfl
    have : B = m + lc.length * m + lc.length * m := rfl
    omega
  -- v means y and is not there yet
  obtain ⟨v, hv0, hv⟩ := outside ((List.range ((w t).list.length+1)).map (lf 1)) (w t).list (GoBack.nodup_map (fun a b ne q => ne (lf_inj 1 q)) (List.nodup_range _)) (by simp)
  obtain ⟨i0, _, e0⟩ := List.mem_map.mp hv0
  have mv : isMade v = true := by rw [← e0]; exact lf_isMade _ _
  have fv : XY v ∧ Allowed mean2 B2 v ∧ mean2 v = (false, true) := by rw [← e0]; exact (GoBack.lf_fact i0).2
  have ovu : ∀ u, u ∈ U → oth v u = true := fun u hu => by unfold oth; rw [fv.2.2, (hU u hu).2.2.2.2.2]; rfl
  let F := lc.flatMap (fun s => (List.range m).map (fun b => fk (fun a => t ≤ a ∧ (w a).place = 0 ∧ ctl m M a = s ∧ (w a).hand b = v)))
  have lenF : F.length = c := flat_len _ _ _ (fun _ _ => by simp)
  have each : ∀ u, ∃ a, u ∈ U → a ∈ F ∧ ∃ n k, Pass m M t n a k ∧ .made v u ∉ (w n).list ∧ .made v u ∈ (w (n+1)).list := fun u => by
    by_cases hu : u ∈ U
    · obtain ⟨mu, iu, bu, xu, au, _⟩ := hU u hu
      obtain ⟨n', h'⟩ := hAll (.made v u) ⟨fv.1, xu⟩ ⟨fv.2.1, au, ovu u hu⟩
      obtain ⟨n, tn, h0, h1⟩ := first m M (t := t) (fun h => hv ((closed m M t).2 v u h).1) h'
      obtain ⟨a, k, P, ha⟩ := first_use m M lc hc p0 mu iu bu mv hv (ovu u hu) tn h0 h1
      exact ⟨a, fun _ => ⟨ha, n, k, P, h0, h1⟩⟩
    · exact ⟨0, fun h => absurd h hu⟩
  let f : Item → Nat := fun u => Classical.choose (each u)
  have hf : ∀ u, u ∈ U → f u ∈ F ∧ ∃ n k, Pass m M t n (f u) k ∧ .made v u ∉ (w n).list ∧ .made v u ∈ (w (n+1)).list := fun u => Classical.choose_spec (each u)
  -- so many [v, u] are first made in one and the same pass, which begins at a
  obtain ⟨a, ha⟩ : ∃ a, B < (U.filter (fun u => f u == a)).length := Classical.byContradiction (fun no => by
    have := php f B F U (fun u hu => (hf u hu).1) (fun a _ => Nat.le_of_not_lt (fun q => no ⟨a, q⟩)); rw [lenF] at this; omega)
  let V := U.filter (fun u => f u == a)
  have hV : ∀ u, u ∈ V → u ∈ U ∧ ∃ n k, Pass m M t n a k ∧ .made v u ∉ (w n).list ∧ .made v u ∈ (w (n+1)).list := fun u hu => by
    obtain ⟨h1, h2⟩ := List.mem_filter.mp hu; have h2 : f u = a := by simpa using h2
    refine ⟨h1, ?_⟩; rw [← h2]; exact (hf u h1).2
  -- the next front moment
  obtain ⟨⟨l1, p1⟩, next⟩ := fk_ex (P := fun k => a < k ∧ (w k).place = 0) (by obtain ⟨n, h, p⟩ := inf (a+1); exact ⟨n, h, p⟩)
  revert l1 p1 next; generalize fk (fun k => a < k ∧ (w k).place = 0) = t1; intro next l1 p1
  have ndV : (V.map (fun u => Item.made v u)).Nodup := GoBack.nodup_map (fun a b ne q => ne (by injection q)) (nd_filter _ ndU)
  -- one of them is lost
  obtain ⟨D, hD, nbD⟩ := outside (V.map (fun u => Item.made v u)) (Bad m M lc t1) ndV (by rw [bad_len, List.length_map]; exact ha)
  obtain ⟨u, hu, eD⟩ := List.mem_map.mp hD
  obtain ⟨uU, n1, k1, P1, d0, d1⟩ := hV u hu
  rw [eD] at d0 d1
  have mD : isMade D = true := by rw [← eD]; rfl
  have en1 := P1.eq
  have n1t : n1 < t1 := Nat.lt_of_not_le (fun q => P1.ne (t1-a) (by omega) (by omega) (by rw [show a+(t1-a) = t1 by omega]; exact p1))
  have Dt1 : D ∈ (w t1).list := mono m M n1t d1
  obtain ⟨pD, lD, ePD⟩ := List.getElem_of_mem Dt1
  have ePD : (w t1).list[pD]? = some D := by rw [List.getElem?_eq_getElem lD, ePD]
  have pDa : (w a).list.length ≤ pD := Nat.le_of_not_lt (fun q => d0 (by
    have e := atZ m M q; have := keep m M (Nat.le_of_lt l1) e; rw [ePD] at this; cases this
    exact mono m M (by omega) (List.mem_of_getElem? e)))
  have ta := P1.le
  have ltt := lenm m M ta
  -- and one of the old things is lost too, and was not in hand when the mark first came to D
  obtain ⟨z, hz, nbz⟩ := outside U (Bad m M lc t1 ++ gather m M lc (fun s k => (rt m M s k).p = pD)) ndU (by rw [List.length_append, bad_len, gather_len]; show B + c < _; omega)
  have nbz1 : z ∉ Bad m M lc t1 := fun h => nbz (List.mem_append.mpr (.inl h))
  have nbz2 := fun h => nbz (List.mem_append.mpr (.inr h))
  obtain ⟨mz, iz, bz, xz, az, mez⟩ := hU z hz
  obtain ⟨pz, lz, epz⟩ := List.getElem_of_mem iz
  have epz : (w t).list[pz]? = some z := by rw [List.getElem?_eq_getElem lz, epz]
  -- [D, z] is allowed, so it is made at some moment n
  obtain ⟨n', h'⟩ := hAll (.made D z) (by rw [← eD]; exact ⟨⟨fv.1, (hU u uU).2.2.2.1⟩, xz⟩) (by
    rw [← eD]; refine ⟨⟨fv.2.1, (hU u uU).2.2.2.2.1, ovu u uU⟩, az, ?_⟩
    show B2 (add2 (mean2 v) (mean2 u)) (mean2 z) = true; rw [fv.2.2, (hU u uU).2.2.2.2.2, mez]; rfl)
  obtain ⟨n, tn, h0, h1⟩ := first m M (t := n1) (fun h => d0 ((closed m M n1).2 D z h).1) h'
  obtain ⟨x, y, _, hx, hy⟩ := made_of m M h0 h1
  by_cases c1 : t1 ≤ n
  · -- after that pass: both are lost
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le c1
    obtain ⟨a', k', P⟩ := pass m M p1 d
    obtain ⟨g, _, nhD⟩ := lost' m M lc hc p1 mD Dt1 nbD P hx
    obtain ⟨_, _, nhz⟩ := lost' m M lc hc p1 mz (mono m M (by omega) iz) nbz1 P hy
    have e' := P.eq
    have key : ∃ i, i ≤ k' ∧ (w (a'+i)).place = pD := by
      rcases pointed m M mD hx with ⟨j, hj, _, q⟩ | ⟨_, q⟩
      · rcases held m M (g k' (Nat.le_refl _)) hj mD (by rw [← e']; exact q) with ⟨b, hb, _, q⟩ | ⟨q, eq, zq⟩
        · exact absurd q (nhD b hb)
        · obtain ⟨i, hi, ei⟩ := at_was m M _ _ _ _ eq
          refine ⟨i, by omega, ?_⟩
          have pi := (g i (by omega)).p
          have l' : (w (a'+i)).place < (w t1).list.length := by
            have := up_in m M P i (k'-i) (by omega); rw [show i + (k'-i) = k' by omega, ← e'] at this
            have := (lost' m M lc hc p1 mD Dt1 nbD P hx).2.1; omega
          exact same_place m M (n := t1) (n' := t1) (by rw [atZ m M l', pi, ei, zq]) ePD
      · exact ⟨k', Nat.le_refl _, by rw [← e']; exact same_place m M q ePD⟩
    obtain ⟨i, hi, ei⟩ := key
    rcases pointed m M mz hy with ⟨j, hj, _, q⟩ | ⟨_, q⟩
    · exact nbz2 (arrive m M lc hc P g mz nhz hj q epz (by omega) hi ei)
    · have := same_place m M q epz
      have := up_in m M P i (k'-i) (by omega); rw [show i + (k'-i) = k' by omega, ← e', ei] at this; omega
  · -- in that pass: z is at hand only before the mark is past the places filled at t, and D only after
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (show t ≤ n by omega)
    obtain ⟨a', k', P⟩ := pass m M p0 d
    have e' := P.eq
    have : a' = a := by
      rcases Nat.lt_trichotomy a' a with l | l | l
      · exact absurd P1.p0 (by have := P.ne (a-a') (by omega) (by omega); rwa [show a' + (a-a') = a by omega] at this)
      · exact l
      · exact absurd ⟨l, P.p0⟩ (next a' (by omega))
    subst this
    obtain ⟨g, lt, _⟩ := lost' m M lc hc p0 mz iz bz P hy
    rcases pointed m M mD hx with ⟨j, hj, _, q⟩ | ⟨_, q⟩
    · rcases held m M (g k' (Nat.le_refl _)) hj mD (by rw [← e']; exact q) with ⟨b, hb, _, q⟩ | ⟨q, eq, zq⟩
      · exact d0 (mono m M (n := a') (by omega) (by rw [← q]; exact (closed m M a').1 b))
      · obtain ⟨i, hi, ei⟩ := at_was m M _ _ _ _ eq
        have pi := (g i (by omega)).p
        have l' : (w (a'+i)).place < (w t).list.length := by
          have := up_in m M P i (k'-i) (by omega); rw [show i + (k'-i) = k' by omega, ← e'] at this; omega
        have eDt : (w t).list[(w (a'+i)).place]? = some D := by rw [atZ m M l', pi, ei, zq]
        exact d0 (mono m M (n := t) (by omega) (List.mem_of_getElem? eDt))
    · have := same_place m M q ePD; omega
end
/-- **Told everything about its own place and where the list ends: with plain moves it is still not enough.**
A finite mind, any fixed number of hands that take what is at the mark (or a start thing, or what another hand holds). It is told its own place number, the whole thing there, whether the list ends there (and so how long the list is at that moment), and the meanings in its hands. Its mark may stay, go on by one, or go to the front.
Something the law allows is never made. (`Apart.told_the_end`, told less, does everything, because its mark may jump to a place worked out from the place number.) -/
theorem plain_moves_miss (l : List Q) (fin : ∀ q, q ∈ l) (m : Nat) (M : Plain Q) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ (runP m M n).list := by
  by_cases inf : ∀ T, ∃ n, T ≤ n ∧ (runP m M n).place = 0
  · exact Classical.byContradiction (fun no => returns_miss m M l fin inf (fun x a b => Classical.byContradiction (fun q => no ⟨x, a, b, fun n h => q ⟨n, h⟩⟩)))
  · -- from some moment on the mark never goes back
    obtain ⟨T, hT⟩ : ∃ T, ∀ n, T ≤ n → (runP m M n).place ≠ 0 := Classical.byContradiction (fun no => inf (fun T => Classical.byContradiction (fun q => no ⟨T, fun n h e => q ⟨n, h, e⟩⟩)))
    have av : ∀ n x, Avail 1 (runP m M n).list ((List.range m).map (runP m M n).hand) (fun _ => (runP m M n).place) (thing m (runP m M n).hand (here (runP m M n)) x) := fun n x => by
      cases x with
      | st y => cases y; exact .inl ⟨0, by decide, rfl⟩; exact .inl ⟨1, by decide, rfl⟩
      | hand j =>
        show Avail _ _ _ _ (if j < m then _ else _); split
        · next c => exact .inr (.inl (List.mem_map.mpr ⟨j, List.mem_range.mpr c, rfl⟩))
        · exact .inl ⟨0, by decide, rfl⟩
      | here =>
        show Avail _ _ _ _ (here _); unfold here; cases e : (runP m M n).list[(runP m M n).place]? with
        | none => exact .inl ⟨0, by decide, rfl⟩
        | some u => exact .inr (.inr ⟨0, by decide, e⟩)
    obtain ⟨x, a, b, h⟩ := GoBack.list_once_misses 1 m (fun n => (runP m M (T+n)).list) (fun n => (List.range m).map (runP m M (T+n)).hand) (fun n _ => (runP m M (T+n)).place)
      (fun n => by
        obtain ⟨_, N, e, s⟩ := put_all (acts m (runP m M (T+n)).hand (here (runP m M (T+n))) (ans m M (runP m M (T+n))).2.1) _ (nd m M (T+n))
        exact ⟨N, e, fun v hv => by obtain ⟨p, _, e'⟩ := List.mem_map.mp (s v hv); exact .inr ⟨_, _, av _ _, av _ _, e'.symm⟩⟩)
      (fun n v hv => by obtain ⟨j, _, e⟩ := List.mem_map.mp hv; rw [← e]; exact .inl (av _ _))
      (fun n => by simp) (fun n k _ => place_up m M (hT (T+n+1) (by omega))) (fun n p q v _ e1 e2 => place_once (nd m M (T+n)) e1 e2)
    refine ⟨x, a, b, fun n hn => (h n).1 ?_⟩
    exact mono m M (Nat.le_add_left n T) hn
#print axioms plain_moves_miss
end Audit18
namespace Audit18
open Finite (Item Allowed isMade fits)
open Past (mean2 B2 add2 XY oth one)
open Apart (Ch Who Src Mind World stt thing get told put acts tick put_all place_once)
/-! ## 4. Two marks and ONE finite mind that is told meanings only: enough -/
/-- Told: the meaning at mark 1, the meaning at mark 2, the meanings in the hands. It says: next state, which pairs act, what the hands hold next, and where each mark goes (any rule of that mark's own place, as in `Apart.Mind`). "here" is the thing at mark 1. It is not told whether the marks are at one place, nor whether two things are the same, nor where the list ends. -/
structure Mind2 (Q : Type) where
  start : Q
  next : Q → Ch → Ch → List Ch → Q × List (Who × Who) × (Nat → Src) × (Nat → Nat) × (Nat → Nat)
structure World2 (Q : Type) where
  q : Q
  hand : Nat → Item
  list : List Item
  p : Nat
  r : Nat
/-- as `Apart.tick`: if one of the marks is at the end, nothing is told and nothing happens -/
def tick2 {Q : Type} (m : Nat) (M : Mind2 Q) (w : World2 Q) : World2 Q := match w.list[w.p]?, w.list[w.r]? with
  | some u, some v => let a := M.next w.q (mean2 u) (mean2 v) (told m w.hand); ⟨a.1, fun j => get m w.hand u (a.2.2.1 j), (acts m w.hand u a.2.1).foldl put w.list, a.2.2.2.1 w.p, a.2.2.2.2 w.r⟩
  | _, _ => w
def run2 {Q : Type} (m : Nat) (M : Mind2 Q) : Nat → World2 Q | 0 => ⟨M.start, fun _ => Finite.X, [Finite.X, Finite.Y], 0, 0⟩ | n+1 => tick2 m M (run2 m M n)
def zz : Ch := (true, true)
/-- Hand 1 makes a new throw-away thing at every tick, so the list always grows. Every second tick mark 2 is read: "x + y" says "now", anything else says "on". Mark 1 goes on by one, or, at "now", its thing is taken (or acts with hand 0) and it goes to the front. Mark 2 goes by the rule R. -/
def two (R : Nat → Nat) : Mind2 (Bool × Bool) where
  start := (false, true)
  next q _ c hs :=
    let s := Who.st (hs.getD 1 zz == (true, false))
    let h := fun (o : Src) (j : Nat) => if j = 1 then Src.new s (.hand 1) else o
    match q with
    | (false, a) => ((true, a), [(s, .hand 1)], h (.old (.hand 0)), id, id)
    | (true, a) => if c = zz then (if a then ((false, false), [(s, .hand 1), (.hand 0, .here)], h (.old (.hand 0)), fun _ => 0, R) else ((false, true), [(s, .hand 1)], h (.old .here), fun _ => 0, R))
        else ((false, a), [(s, .hand 1)], h (.old (.hand 0)), (· + 1), R)
/-! ### The plan -/
theorem mkIJ : ∀ n, ∃ i j, 2 ≤ n → i < n ∧ j < n ∧ oth (one i) (one j) = true ∧ one n = .made (one i) (one j) := fun n => by
  rcases Past.a_run_makes_all.1 n with ⟨i, hi, e⟩ | ⟨i, j, h⟩
  · refine ⟨0, 0, fun h => ?_⟩
    rcases (by omega : i = 0 ∨ i = 1) with q | q <;> subst q
    · have := Apart.one_inj (i := n) (j := 0) e; omega
    · have := Apart.one_inj (i := n) (j := 1) (e.trans (by decide)); omega
  · exact ⟨i, j, fun _ => h⟩
noncomputable def I (n : Nat) : Nat := Classical.choose (mkIJ n)
noncomputable def J (n : Nat) : Nat := Classical.choose (Classical.choose_spec (mkIJ n))
theorem hIJ {n : Nat} (h : 2 ≤ n) : I n < n ∧ J n < n ∧ oth (one (I n)) (one (J n)) = true ∧ one n = .made (one (I n)) (one (J n)) := Classical.choose_spec (Classical.choose_spec (mkIJ n)) h
noncomputable def plc (L : List Item) (x : Item) : Nat := fk (fun p => L[p]? = some x)
theorem plc_at {L : List Item} {x : Item} (h : x ∈ L) : L[plc L x]? = some x := by
  obtain ⟨p, l, e⟩ := List.getElem_of_mem h; exact (fk_ex (P := fun p => L[p]? = some x) ⟨p, by show L[p]? = some x; rw [List.getElem?_eq_getElem l, e]⟩).1
/-- the plan: is hand 0 filled; hand 0; hand 1; the list; mark 1; the number of the thing to make next; how many steps are left -/
structure D where
  a : Bool
  H : Item
  c : Item
  L : List Item
  p : Nat
  n : Nat
  r : Nat
def L1 (d : D) : List Item := d.L ++ [pr d.c]
def L2 (d : D) : List Item := L1 d ++ [pr (pr d.c)]
noncomputable def stepD (d : D) : D :=
  if d.r = 0 then
    if d.a then let L := put (L2 d) (.made d.H (one (J d.n))); ⟨false, d.H, pr (pr d.c), L, 0, d.n+1, plc L (one (I (d.n+1)))⟩
    else ⟨true, one (I d.n), pr (pr d.c), L2 d, 0, d.n, plc (L2 d) (one (J d.n))⟩
  else ⟨d.a, d.H, pr (pr d.c), L2 d, d.p+1, d.n, d.r-1⟩
noncomputable def plan : Nat → D | 0 => ⟨true, Finite.X, Finite.X, [Finite.X, Finite.Y], 0, 2, 1⟩ | k+1 => stepD (plan k)
structure Ok (d : D) : Prop where
  nd : d.L.Nodup
  fine : ∀ x, x ∈ d.L → Fine x
  cl : ∀ a b, .made a b ∈ d.L → a ∈ d.L ∧ b ∈ d.L
  cin : d.c ∈ d.L
  cnew : ∀ a, .made a d.c ∉ d.L
  cm : mean2 d.c = (true, false) ∨ mean2 d.c = (false, true)
  Hin : d.H ∈ d.L
  n2 : 2 ≤ d.n
  got : ∀ i, i < d.n → one i ∈ d.L
  goal : d.L[d.p + d.r]? = some (one (if d.a then J d.n else I d.n))
  Hg : d.a = true → d.H = one (I d.n)
  zero : d.L[0]? = some Finite.X
theorem one2 : I 2 = 0 ∧ J 2 = 1 := by
  obtain ⟨_, _, _, e⟩ := hIJ (n := 2) (by decide)
  have e' : one 2 = .made (one 0) (one 1) := by decide
  rw [e'] at e; injection e with a b; exact ⟨(Apart.one_inj a).symm, (Apart.one_inj b).symm⟩
theorem ok0 : Ok (plan 0) := by
  have mem : ∀ w, w ∈ [Finite.X, Finite.Y] → w = Finite.X ∨ w = Finite.Y := fun w h => by simpa using h
  refine ⟨by show [Finite.X, Finite.Y].Nodup; decide, fun x h => ?_, fun a b h => ?_, by show _ ∈ [Finite.X, Finite.Y]; decide, fun a h => ?_, .inl rfl, by show _ ∈ [Finite.X, Finite.Y]; decide, Nat.le_refl _, fun i h => ?_, ?_, fun _ => ?_, rfl⟩
  · rcases mem x h with e | e <;> subst e; exact stt_fine false; exact stt_fine true
  · rcases mem _ h with e | e <;> cases e
  · rcases mem _ h with e | e <;> cases e
  · have h : i < 2 := h; show _ ∈ [Finite.X, Finite.Y]; rcases (by omega : i = 0 ∨ i = 1) with e | e <;> subst e <;> decide
  · show [Finite.X, Finite.Y][1]? = some (one (J 2)); rw [one2.2]; decide
  · show Finite.X = one (I 2); rw [one2.1]; decide
/-- adding [s, c] for the newest c -/
theorem add_pr {L : List Item} {c : Item} (nd : L.Nodup) (fine : ∀ x, x ∈ L → Fine x) (cl : ∀ a b, .made a b ∈ L → a ∈ L ∧ b ∈ L) (cin : c ∈ L) (cnew : ∀ a, .made a c ∉ L) (st : ∀ y, stt y ∈ L) :
    let L' := L ++ [pr c]; pr c ∉ L ∧ L'.Nodup ∧ (∀ x, x ∈ L' → Fine x) ∧ (∀ a b, .made a b ∈ L' → a ∈ L' ∧ b ∈ L') ∧ pr c ∈ L' ∧ ∀ a, .made a (pr c) ∉ L' := by
  have n : pr c ∉ L := cnew _
  refine ⟨n, List.pairwise_append.mpr ⟨nd, List.nodup_cons.mpr ⟨List.not_mem_nil _, List.nodup_nil⟩, fun x hx y hy q => n (by rw [← List.mem_singleton.mp hy, ← q]; exact hx)⟩, fun x hx => ?_, fun a b h => ?_, List.mem_append.mpr (.inr (List.mem_singleton.mpr rfl)), fun a h => ?_⟩
  · exact (List.mem_append.mp hx).elim (fine x) (fun q => by rw [List.mem_singleton.mp q]; exact pr_fine c (fine c cin))
  · rcases List.mem_append.mp h with h | h
    · exact ⟨List.mem_append.mpr (.inl (cl a b h).1), List.mem_append.mpr (.inl (cl a b h).2)⟩
    · have := List.mem_singleton.mp h; cases this; exact ⟨List.mem_append.mpr (.inl (st _)), List.mem_append.mpr (.inl cin)⟩
  · rcases List.mem_append.mp h with h | h
    · exact n (cl _ _ h).2
    · have := List.mem_singleton.mp h; injection this with _ q
      have : Finite.size (pr c) = Finite.size c := by rw [q]
      have h : Finite.size (pr c) = Finite.size (stt (mean2 c == (true, false))) + Finite.size c := rfl
      have := Finite.size_pos (stt (mean2 c == (true, false))); omega
theorem mean_pr {c : Item} (h : mean2 c = (true, false) ∨ mean2 c = (false, true)) : mean2 (pr c) = zz ∧ mean2 (pr (pr c)) = (false, true) := by
  have a : mean2 (pr c) = zz := by show add2 (mean2 (stt (mean2 c == (true, false)))) (mean2 c) = _; rcases h with h | h <;> rw [h] <;> decide
  exact ⟨a, by show add2 (mean2 (stt (mean2 (pr c) == (true, false)))) (mean2 (pr c)) = _; rw [a]; decide⟩
theorem put_or (L : List Item) (x : Item) : (put L x = L ∧ x ∈ L) ∨ (put L x = L ++ [x] ∧ x ∉ L) := by
  unfold put; split
  · next h => exact .inl ⟨rfl, h⟩
  · next h => exact .inr ⟨rfl, h⟩
theorem st_in {d : D} (o : Ok d) (y : Bool) : stt y ∈ d.L := by
  have a := o.got 0 (Nat.lt_of_lt_of_le (by decide) o.n2); have b := o.got 1 (Nat.lt_of_lt_of_le (by decide) o.n2)
  cases y; exact a; have e : one 1 = Finite.Y := by decide
  rw [e] at b; exact b
/-- both throw-away things are new -/
theorem pads {d : D} (o : Ok d) : pr d.c ∉ d.L ∧ pr (pr d.c) ∉ L1 d ∧ (L2 d).Nodup ∧ (∀ x, x ∈ L2 d → Fine x) ∧ (∀ a b, .made a b ∈ L2 d → a ∈ L2 d ∧ b ∈ L2 d) ∧ pr (pr d.c) ∈ L2 d ∧ ∀ a, .made a (pr (pr d.c)) ∉ L2 d := by
  obtain ⟨a1, a2, a3, a4, a5, a6⟩ := add_pr o.nd o.fine o.cl o.cin o.cnew (st_in o)
  obtain ⟨b1, b⟩ := add_pr a2 a3 a4 a5 a6 (fun y => List.mem_append.mpr (.inl (st_in o y)))
  exact ⟨a1, b1, b⟩
theorem sub2 {d : D} {x : Item} (h : x ∈ d.L) : x ∈ L2 d := List.mem_append.mpr (.inl (List.mem_append.mpr (.inl h)))
theorem at2 {d : D} {x : Item} {p : Nat} (h : d.L[p]? = some x) : (L2 d)[p]? = some x := app (app h)
theorem okS {d : D} (o : Ok d) : Ok (stepD d) := by
  obtain ⟨_, _, b2, b3, b4, b5, b6⟩ := pads o
  have cm := (mean_pr o.cm).2
  have ij := hIJ o.n2
  unfold stepD; split
  · split
    · next ha =>
      -- the act: one n
      have hH := o.Hg ha
      have e : Item.made d.H (one (J d.n)) = one d.n := by rw [hH]; exact ij.2.2.2.symm
      have Jin := sub2 (o.got _ ij.2.1); have Hin := sub2 o.Hin
      show Ok ⟨_, _, _, _, _, _, _⟩
      have key : ∃ M, put (L2 d) (.made d.H (one (J d.n))) = L2 d ++ M ∧ ∀ x, x ∈ M → x = .made d.H (one (J d.n)) := (put_or (L2 d) (.made d.H (one (J d.n)))).elim (fun h => ⟨[], by simp [h.1], fun x h => absurd h (List.not_mem_nil _)⟩) (fun h => ⟨_, h.1, fun x h => List.mem_singleton.mp h⟩)
      have nd' : (put (L2 d) (.made d.H (one (J d.n)))).Nodup := (put_all [_] _ b2).1
      have inn : .made d.H (one (J d.n)) ∈ put (L2 d) (.made d.H (one (J d.n))) := put_has [_] _ _ (.inl (List.mem_singleton.mpr rfl))
      revert nd' inn; obtain ⟨M, e1, e2⟩ := key; rw [e1]; intro nd' inn
      have up : ∀ {x}, x ∈ L2 d → x ∈ L2 d ++ M := fun h => List.mem_append.mpr (.inl h)
      have got : ∀ i, i < d.n+1 → one i ∈ L2 d ++ M := fun i hi => by
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | h
        · exact up (sub2 (o.got i h))
        · rw [h, ← e]; exact inn
      refine ⟨nd', fun x hx => ?_, fun a b h => ?_, up b5, fun a h => ?_, .inr cm, up Hin, Nat.le_succ_of_le o.n2, got, ?_, (fun h => by cases h), app (at2 o.zero)⟩
      · rcases List.mem_append.mp hx with hx | hx
        · exact b3 x hx
        · rw [e2 x hx]; have f1 := b3 _ Hin; have f2 := b3 _ Jin; exact ⟨⟨f1.1, f2.1⟩, f1.2, f2.2, by rw [hH]; exact ij.2.2.1⟩
      · rcases List.mem_append.mp h with h | h
        · exact ⟨up (b4 a b h).1, up (b4 a b h).2⟩
        · have := e2 _ h; cases this; exact ⟨up Hin, up Jin⟩
      · rcases List.mem_append.mp h with h | h
        · exact b6 a h
        · have := e2 _ h; injection this with _ q
          have := o.got _ ij.2.1; rw [← q] at this
          exact (pads o).2.1 (List.mem_append.mpr (.inl this))
      · show (L2 d ++ M)[0 + _]? = some (one (I (d.n+1))); rw [Nat.zero_add]; exact plc_at (got _ (hIJ (Nat.le_succ_of_le o.n2)).1)
    · next ha =>
      refine ⟨b2, b3, b4, b5, b6, .inr cm, sub2 (o.got _ ij.1), o.n2, fun i h => sub2 (o.got i h), ?_, fun _ => rfl, at2 o.zero⟩
      show (L2 d)[0 + _]? = some (one (J d.n)); rw [Nat.zero_add]; exact plc_at (sub2 (o.got _ ij.2.1))
  · next hr =>
    refine ⟨b2, b3, b4, b5, b6, .inr cm, sub2 o.Hin, o.n2, fun i h => sub2 (o.got i h), ?_, o.Hg, at2 o.zero⟩
    show (L2 d)[d.p + 1 + (d.r - 1)]? = _; rw [show d.p + 1 + (d.r - 1) = d.p + d.r by omega]; exact at2 o.goal
theorem ok : ∀ k, Ok (plan k) | 0 => ok0 | k+1 => okS (ok k)
/-- the plan gets to every number -/
theorem gets (N : Nat) : ∃ k, N ≤ (plan k).n := by
  have run : ∀ r k, (plan k).r = r → ∃ k', (plan k').r = 0 ∧ (plan k').n = (plan k).n ∧ (plan k').a = (plan k).a := by
    intro r; induction r with
    | zero => exact fun k h => ⟨k, h, rfl, rfl⟩
    | succ r ih =>
      intro k h
      have e : plan (k+1) = ⟨(plan k).a, (plan k).H, pr (pr (plan k).c), L2 (plan k), (plan k).p+1, (plan k).n, (plan k).r-1⟩ := by show stepD _ = _; unfold stepD; rw [if_neg (by omega)]
      obtain ⟨k', a, b, c⟩ := ih (k+1) (by rw [e]; show (plan k).r - 1 = r; omega)
      exact ⟨k', a, by rw [b, e], by rw [c, e]⟩
  have act : ∀ k, (plan k).a = true → ∃ k', (plan k').n = (plan k).n + 1 := fun k h => by
    obtain ⟨k', a, b, c⟩ := run _ k rfl
    exact ⟨k'+1, by show (stepD _).n = _; unfold stepD; rw [if_pos a, if_pos (c.trans h)]; show (plan k').n + 1 = _; rw [b]⟩
  have next : ∀ k, ∃ k', (plan k').n = (plan k).n + 1 := fun k => by
    cases h : (plan k).a with
    | true => exact act k h
    | false =>
      obtain ⟨k', a, b, c⟩ := run _ k rfl
      have e : (plan (k'+1)).a = true ∧ (plan (k'+1)).n = (plan k').n := by show (stepD _).a = _ ∧ (stepD _).n = _; unfold stepD; rw [if_pos a, if_neg (by rw [c, h]; decide)]; exact ⟨rfl, rfl⟩
      obtain ⟨k'', q⟩ := act (k'+1) e.1; exact ⟨k'', by rw [q, e.2, b]⟩
  induction N with
  | zero => exact ⟨0, Nat.zero_le _⟩
  | succ N ih => obtain ⟨k, h⟩ := ih; obtain ⟨k', e⟩ := next k; exact ⟨k', by omega⟩
/-! ### Mark 2 reads the plan off the throw-away things -/
/-- where mark 2 is when bit k is read: at one of the two throw-away things made just before, the one that means x + y if the plan says "now" -/
noncomputable def cp : Nat → Nat | 0 => 0 | k+1 => (plan k).L.length + (if (plan (k+1)).r = 0 then 0 else 1)
theorem len_up (k : Nat) : (plan k).L.length + 2 ≤ (plan (k+1)).L.length := by
  have l : (L2 (plan k)).length = (plan k).L.length + 2 := by simp [L2, L1]
  show _ ≤ (stepD (plan k)).L.length; unfold stepD; split
  · split
    · show _ ≤ (put _ _).length; rcases put_or (L2 (plan k)) (.made (plan k).H (one (J (plan k).n))) with h | h <;> rw [h.1] <;> simp [l]
    · exact Nat.le_of_eq l.symm
  · exact Nat.le_of_eq l.symm
theorem cp_up (k : Nat) : cp k < cp (k+1) := by
  cases k with
  | zero => exact Nat.add_pos_left (show 0 < 2 by decide) _
  | succ k => have := len_up k; show (plan k).L.length + _ < (plan (k+1)).L.length + _; split <;> split <;> omega
theorem cp_lt : ∀ i d, cp i < cp (i+d+1)
  | i, 0 => cp_up i
  | i, d+1 => Nat.lt_trans (cp_lt i d) (cp_up _)
/-- the rule of mark 2: a function of its own place -/
noncomputable def R (p : Nat) : Nat := cp (fk (fun k => cp k = p) + 1)
theorem R_cp (k : Nat) : R (cp k) = cp (k+1) := by
  unfold R; rw [fk_eq (P := fun i => cp i = cp k) (k := k) rfl (fun i hi q => by obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.succ_le_of_lt hi); have := cp_lt i d; rw [show i + d + 1 = i.succ + d by omega] at this; have q : cp i = _ := q; omega)]
/-- the list of the next step holds the two throw-away things -/
theorem L2_in (k : Nat) : ∃ M, (plan (k+1)).L = L2 (plan k) ++ M := by
  show ∃ M, (stepD (plan k)).L = _; unfold stepD; split
  · split
    · rcases put_or (L2 (plan k)) (.made (plan k).H (one (J (plan k).n))) with h | h
      · exact ⟨[], by rw [List.append_nil]; exact h.1⟩
      · exact ⟨_, h.1⟩
    · exact ⟨[], by simp⟩
  · exact ⟨[], by simp⟩
/-- mark 2 reads x + y exactly when the plan says "now" -/
theorem reads (k : Nat) : ∃ v, (plan k).L[cp k]? = some v ∧ (mean2 v = zz ↔ (plan k).r = 0) := by
  cases k with
  | zero => exact ⟨Finite.X, rfl, by decide⟩
  | succ k =>
    obtain ⟨M, e⟩ := L2_in k; have mn := mean_pr (ok k).cm
    rw [e]; show ∃ v, _[(plan k).L.length + _]? = _ ∧ _
    by_cases c : (plan (k+1)).r = 0
    · refine ⟨pr (plan k).c, ?_, ?_⟩
      · rw [if_pos c]; exact app (app (List.getElem?_concat_length _ _))
      · rw [mn.1]; exact ⟨fun _ => c, fun _ => rfl⟩
    · refine ⟨pr (pr (plan k).c), ?_, ?_⟩
      · rw [if_neg c]; have l : (L1 (plan k)).length = (plan k).L.length + 1 := by simp [L1]
        rw [← l]; exact app (List.getElem?_concat_length _ _)
      · rw [mn.2]; exact ⟨(fun h => by cases h), fun h => absurd h c⟩
def hs (H c : Item) : Nat → Item := fun j => if j = 1 then c else H
theorem tick2_at {Q : Type} (m : Nat) (M : Mind2 Q) {w : World2 Q} {u v : Item} (e : w.list[w.p]? = some u) (e' : w.list[w.r]? = some v) {a} (ha : M.next w.q (mean2 u) (mean2 v) (told m w.hand) = a) :
    tick2 m M w = ⟨a.1, fun j => get m w.hand u (a.2.2.1 j), (acts m w.hand u a.2.1).foldl put w.list, a.2.2.2.1 w.p, a.2.2.2.2 w.r⟩ := by
  subst ha; unfold tick2; rw [e, e']
theorem hands_next (H c u : Item) (o : Src) (G : Item) (ho : get 2 (hs H c) u o = G) : (fun j => get 2 (hs H c) u (if j = 1 then Src.new (.st (mean2 c == (true, false))) (.hand 1) else o)) = hs G (pr c) := by
  funext j; unfold hs; by_cases h : j = 1
  · rw [if_pos h, if_pos h]; rfl
  · rw [if_neg h, if_neg h]; exact ho
theorem pad_act (H c u : Item) (ac : Allowed mean2 B2 c) (ps : List (Who × Who)) : acts 2 (hs H c) u ((.st (mean2 c == (true, false)), .hand 1) :: ps) = pr c :: acts 2 (hs H c) u ps := by
  unfold acts; rw [List.filter_cons, if_pos (by exact pr_oth c ac)]; rfl
theorem follows (k : Nat) : run2 2 (two R) (2*k) = ⟨(false, (plan k).a), hs (plan k).H (plan k).c, (plan k).L, (plan k).p, cp k⟩ := by
  induction k with
  | zero => show World2.mk _ _ _ _ _ = _; congr 1; funext j; show Finite.X = if j = 1 then Finite.X else Finite.X; split <;> rfl
  | succ k ih =>
    show tick2 2 (two R) (tick2 2 (two R) (run2 2 (two R) (2*k))) = _
    rw [ih]; have o := ok k; obtain ⟨n1, n2, _, b3, _⟩ := pads o; obtain ⟨v, ev, iv⟩ := reads k
    have rc := R_cp k; have es : plan (k+1) = stepD (plan k) := rfl
    generalize hd : plan k = d at *
    have lt : d.p < d.L.length := by obtain ⟨l, _⟩ := List.getElem?_eq_some_iff.mp o.goal; omega
    obtain ⟨u, eu⟩ : ∃ u, d.L[d.p]? = some u := ⟨_, List.getElem?_eq_getElem lt⟩
    have fc := (o.fine _ o.cin).2
    have fc1 : Allowed mean2 B2 (pr d.c) := (b3 _ (List.mem_append.mpr (.inl (List.mem_append.mpr (.inr (List.mem_singleton.mpr rfl)))))).2
    -- the first tick
    have t1 : tick2 2 (two R) ⟨(false, d.a), hs d.H d.c, d.L, d.p, cp k⟩ = ⟨(true, d.a), hs d.H (pr d.c), L1 d, d.p, cp k⟩ := by
      rw [tick2_at 2 (two R) (w := ⟨(false, d.a), hs d.H d.c, d.L, d.p, cp k⟩) eu ev rfl]
      show World2.mk _ (fun j => get 2 (hs d.H d.c) u (if j = 1 then Src.new (.st (mean2 d.c == (true, false))) (.hand 1) else .old (.hand 0))) (List.foldl put d.L (acts 2 (hs d.H d.c) u ((.st (mean2 d.c == (true, false)), .hand 1) :: []))) _ _ = _
      rw [hands_next d.H d.c u _ d.H rfl, pad_act d.H d.c u fc]
      show World2.mk _ _ (put d.L (pr d.c)) _ _ = _; unfold put; rw [if_neg n1]; rfl
    rw [t1]
    have eu1 : (L1 d)[d.p]? = some u := app eu
    have ev1 : (L1 d)[cp k]? = some v := app ev
    have pad2 : put (L1 d) (pr (pr d.c)) = L2 d := by unfold put; rw [if_neg n2]; rfl
    by_cases c : d.r = 0
    · have gl := o.goal; rw [c, Nat.add_zero, eu] at gl; have gl := Option.some.inj gl
      have mv := iv.mpr c
      cases ha : d.a with
      | true =>
        rw [ha, if_pos rfl] at gl
        have sd : stepD d = ⟨false, d.H, pr (pr d.c), put (L2 d) (.made d.H (one (J d.n))), 0, d.n+1, plc (put (L2 d) (.made d.H (one (J d.n)))) (one (I (d.n+1)))⟩ := by unfold stepD; rw [if_pos c, if_pos ha]
        rw [es, sd, tick2_at 2 (two R) (w := ⟨(true, true), hs d.H (pr d.c), L1 d, d.p, cp k⟩) eu1 ev1 (a := ((false, false), [(.st (mean2 (pr d.c) == (true, false)), .hand 1), (.hand 0, .here)], fun j => if j = 1 then Src.new (.st (mean2 (pr d.c) == (true, false))) (.hand 1) else .old (.hand 0), fun _ => 0, R)) (by show (if mean2 v = zz then _ else _) = _; rw [if_pos mv]; rfl)]
        show World2.mk _ (fun j => get 2 (hs d.H (pr d.c)) u (if j = 1 then Src.new (.st (mean2 (pr d.c) == (true, false))) (.hand 1) else .old (.hand 0))) (List.foldl put (L1 d) (acts 2 (hs d.H (pr d.c)) u ((.st (mean2 (pr d.c) == (true, false)), .hand 1) :: [(.hand 0, .here)]))) 0 (R (cp k)) = _
        have ov : oth d.H u = true := by rw [o.Hg ha, gl]; exact (hIJ o.n2).2.2.1
        have ac : acts 2 (hs d.H (pr d.c)) u [(.hand 0, .here)] = [.made d.H u] := by unfold acts; rw [List.filter_cons, if_pos (by exact ov)]; rfl
        rw [hands_next d.H (pr d.c) u _ d.H rfl, pad_act d.H (pr d.c) u fc1, ac, rc]
        show World2.mk _ _ (put (put (L1 d) (pr (pr d.c))) (.made d.H u)) _ _ = _; rw [pad2, gl]
      | false =>
        rw [ha, if_neg (by decide)] at gl
        have sd : stepD d = ⟨true, one (I d.n), pr (pr d.c), L2 d, 0, d.n, plc (L2 d) (one (J d.n))⟩ := by unfold stepD; rw [if_pos c, if_neg (by rw [ha]; decide)]
        rw [es, sd, tick2_at 2 (two R) (w := ⟨(true, false), hs d.H (pr d.c), L1 d, d.p, cp k⟩) eu1 ev1 (a := ((false, true), [(.st (mean2 (pr d.c) == (true, false)), .hand 1)], fun j => if j = 1 then Src.new (.st (mean2 (pr d.c) == (true, false))) (.hand 1) else .old .here, fun _ => 0, R)) (by show (if mean2 v = zz then _ else _) = _; rw [if_pos mv]; rfl)]
        show World2.mk _ (fun j => get 2 (hs d.H (pr d.c)) u (if j = 1 then Src.new (.st (mean2 (pr d.c) == (true, false))) (.hand 1) else .old .here)) (List.foldl put (L1 d) (acts 2 (hs d.H (pr d.c)) u ((.st (mean2 (pr d.c) == (true, false)), .hand 1) :: []))) 0 (R (cp k)) = _
        rw [hands_next d.H (pr d.c) u _ u rfl, pad_act d.H (pr d.c) u fc1, rc]
        show World2.mk _ _ (put (L1 d) (pr (pr d.c))) _ _ = _; rw [pad2, gl]
    · have mv : ¬ mean2 v = zz := fun h => c (iv.mp h)
      have sd : stepD d = ⟨d.a, d.H, pr (pr d.c), L2 d, d.p+1, d.n, d.r-1⟩ := by unfold stepD; rw [if_neg c]
      rw [es, sd, tick2_at 2 (two R) (w := ⟨(true, d.a), hs d.H (pr d.c), L1 d, d.p, cp k⟩) eu1 ev1 (a := ((false, d.a), [(.st (mean2 (pr d.c) == (true, false)), .hand 1)], fun j => if j = 1 then Src.new (.st (mean2 (pr d.c) == (true, false))) (.hand 1) else .old (.hand 0), (· + 1), R)) (by show (if mean2 v = zz then _ else _) = _; rw [if_neg mv]; rfl)]
      show World2.mk _ (fun j => get 2 (hs d.H (pr d.c)) u (if j = 1 then Src.new (.st (mean2 (pr d.c) == (true, false))) (.hand 1) else .old (.hand 0))) (List.foldl put (L1 d) (acts 2 (hs d.H (pr d.c)) u ((.st (mean2 (pr d.c) == (true, false)), .hand 1) :: []))) (d.p+1) (R (cp k)) = _
      rw [hands_next d.H (pr d.c) u _ d.H rfl, pad_act d.H (pr d.c) u fc1, rc]
      show World2.mk _ _ (put (L1 d) (pr (pr d.c))) _ _ = _; rw [pad2]
/-- **Two marks and one finite mind that is told meanings only: nothing is left out.** Four states, two hands. Mark 1 makes plain moves; mark 2 goes by one fixed rule of its own place, as `Apart.meanings_miss` allows its mark to. Never asked: "same place?", "same thing?", "does the list end here?". Every allowed thing is made, each once, and nothing else.
So "meanings are not enough" holds for ONE mark, and for marks that have a mind each, and not for two marks with one mind. -/
theorem two_marks_one_mind : ∃ R : Nat → Nat, (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (run2 2 (two R) n).list) ∧ ∀ n, (run2 2 (two R) n).list.Nodup ∧ ∀ x, x ∈ (run2 2 (two R) n).list → XY x ∧ Allowed mean2 B2 x := by
  have gr : ∀ n, (run2 2 (two R) n).list.Nodup ∧ ∀ k, ∃ N, (run2 2 (two R) (n+k)).list = (run2 2 (two R) n).list ++ N := by
    have s : ∀ w : World2 (Bool × Bool), w.list.Nodup → (tick2 2 (two R) w).list.Nodup ∧ ∃ N, (tick2 2 (two R) w).list = w.list ++ N := fun w nd => by
      unfold tick2; split
      · exact ⟨(put_all _ _ nd).1, (put_all _ _ nd).2.imp fun _ h => h.1⟩
      · exact ⟨nd, [], by simp⟩
    have nd : ∀ n, (run2 2 (two R) n).list.Nodup := by
      intro n; induction n with
      | zero => show [Finite.X, Finite.Y].Nodup; decide
      | succ n ih => exact (s _ ih).1
    refine fun n => ⟨nd n, fun k => ?_⟩
    induction k with
    | zero => exact ⟨[], by simp⟩
    | succ k ih => obtain ⟨N, e⟩ := ih; obtain ⟨N', e'⟩ := (s _ (nd (n+k))).2; exact ⟨N ++ N', by rw [← List.append_assoc, ← e]; exact e'⟩
  refine ⟨R, fun x xy a => ?_, fun n => ⟨(gr n).1, fun x hx => ?_⟩⟩
  · obtain ⟨i, e⟩ := Past.a_run_makes_all.2 x xy a; obtain ⟨k, h⟩ := gets (i+1)
    exact ⟨2*k, by rw [follows, ← e]; exact (ok k).got i h⟩
  · obtain ⟨N, e⟩ := (gr n).2 n
    have : x ∈ (run2 2 (two R) (n+n)).list := by rw [e]; exact List.mem_append.mpr (.inl hx)
    rw [← Nat.two_mul, follows] at this; exact (ok n).fine x this
#print axioms two_marks_one_mind
end Audit18
namespace Audit18
open Finite (Item Allowed isMade fits)
open Past (mean2 B2 add2 XY oth one)
open Apart (Ch Who Src Mind World stt thing get told put acts tick run put_all place_once W W_at one_inj)
open GoBack (Avail Now)
/-! ## 5. An unlimited memory: one mark, one hand, told nothing at all, each thing once -/
noncomputable def clock : Mind (Option (Nat × Bool)) where
  start := none
  next q _ _ := match q with
    | none => (some (2, false), [], fun _ => .old (.hand 0), fun _ => I 2)
    | some (n, false) => (some (n, true), [], fun _ => .old .here, fun _ => J n)
    | some (n, true) => (some (n+1, false), [(.hand 0, .here)], fun _ => .old (.hand 0), fun _ => I (n+1))
theorem W_succ (n : Nat) : W (n+1) = W n ++ [one n] := by unfold W; rw [List.range_succ, List.map_append]; rfl
theorem clock_run (k : Nat) : ∃ h, run 1 clock (2*k+1) = ⟨some (k+2, false), fun _ => h, W (k+2), I (k+2)⟩ := by
  induction k with
  | zero => exact ⟨Finite.X, by
      show tick 1 clock ⟨none, fun _ => Finite.X, [Finite.X, Finite.Y], 0⟩ = _
      have e : W 2 = [Finite.X, Finite.Y] := by decide
      rw [tick_at 1 clock (W := ⟨none, fun _ => Finite.X, [Finite.X, Finite.Y], 0⟩) (u := Finite.X) rfl rfl, e]; rfl⟩
  | succ k ih =>
    obtain ⟨h, ih⟩ := ih; obtain ⟨li, lj, o, e⟩ := hIJ (n := k+2) (by omega)
    refine ⟨one (I (k+2)), ?_⟩
    show tick 1 clock (tick 1 clock (run 1 clock (2*k+1))) = _
    rw [ih, tick_at 1 clock (W := ⟨some (k+2, false), fun _ => h, W (k+2), I (k+2)⟩) (W_at li) rfl]
    show tick 1 clock ⟨some (k+2, true), fun _ => one (I (k+2)), W (k+2), J (k+2)⟩ = _
    rw [tick_at 1 clock (W := ⟨some (k+2, true), fun _ => one (I (k+2)), W (k+2), J (k+2)⟩) (W_at lj) rfl]
    have a : acts 1 (fun _ => one (I (k+2))) (one (J (k+2))) [(.hand 0, .here)] = [one (k+2)] := by
      unfold acts; rw [List.filter_cons, if_pos (by exact o)]; show [Item.made (one (I (k+2))) (one (J (k+2)))] = _; rw [← e]
    have n : one (k+2) ∉ W (k+2) := fun q => by obtain ⟨i, hi, q⟩ := List.mem_map.mp q; have := one_inj q; have := List.mem_range.mp hi; omega
    show World.mk _ _ (List.foldl put (W (k+2)) (acts 1 (fun _ => one (I (k+2))) (one (J (k+2))) [(.hand 0, .here)])) _ = _
    rw [a, show k + 1 + 2 = (k+2)+1 from rfl, W_succ (k+2)]; show World.mk _ _ (put (W (k+2)) (one (k+2))) _ = _; unfold put; rw [if_neg n]; rfl
/-- **Unlimited memory, on a list that holds each thing once:** everything is made, and the mind looks at nothing (its answers do not depend on what it is told). `OneMark.one_mark` is about a list that holds things again. -/
theorem told_nothing : (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (run 1 clock n).list) ∧ (∀ n, (run 1 clock n).list.Nodup) ∧ ∀ q c c' h h', clock.next q c h = clock.next q c' h' := by
  refine ⟨fun x xy a => ?_, fun n => ?_, fun q c c' h h' => rfl⟩
  · obtain ⟨n, e⟩ := Past.a_run_makes_all.2 x xy a; obtain ⟨h, r⟩ := clock_run n
    exact ⟨2*n+1, by rw [r]; exact List.mem_map.mpr ⟨n, List.mem_range.mpr (by omega), e⟩⟩
  · induction n with
    | zero => show [Finite.X, Finite.Y].Nodup; decide
    | succ n ih => exact (tick_grows 1 clock _ ih).1
/-! ## 6. What is left out depends on the mind -/
/-- **No single thing is left out by all of them:** for every allowed thing there is a finite mind with one mark and one hand that makes it, told nothing. -/
theorem each_by_some_mind (x : Item) (xy : XY x) (al : Allowed mean2 B2 x) : ∃ (N : Nat) (M : Mind (Fin (N+1))), (∀ q c c' h h', M.next q c h = M.next q c' h') ∧ ∃ n, x ∈ (run 1 M n).list := by
  obtain ⟨N, hN⟩ := odd_or_even.1 x xy al
  let S := runS 1 odd none P
  let ans := fun k => (P (odd (S k).list)).next (S k).q (mean2 (here (S k))) (told 1 (S k).hand)
  let M : Mind (Fin (N+1)) := ⟨0, fun q _ _ => (⟨min (q.1+1) N, by omega⟩, (ans q.1).2)⟩
  refine ⟨N, M, fun _ _ _ _ _ => rfl, N, ?_⟩
  have key : ∀ n, n ≤ N → ∃ q : Fin (N+1), q.1 ≤ n ∧ S n = S q.1 ∧ run 1 M n = ⟨q, (S q.1).hand, (S q.1).list, (S q.1).place⟩ := by
    intro n; induction n with
    | zero => exact fun _ => ⟨0, Nat.le_refl _, rfl, rfl⟩
    | succ n ih =>
      intro hn; obtain ⟨q, l, e, r⟩ := ih (by omega)
      have s1 : S (n+1) = S (q.1+1) := by show tick 1 (P (odd (S n).list)) (S n) = tick 1 (P (odd (S q.1).list)) (S q.1); rw [e]
      cases c : (S q.1).list[(S q.1).place]? with
      | none =>
        have a : S (q.1+1) = S q.1 := by show tick 1 _ (S q.1) = _; unfold tick; rw [c]
        exact ⟨q, by omega, s1.trans a, by show tick 1 M (run 1 M n) = _; rw [r]; unfold tick; simp only []; rw [c]⟩
      | some u =>
        have hu : here (S q.1) = u := by unfold here; rw [c]; rfl
        have m' : min (q.1+1) N = q.1+1 := by omega
        have a : S (q.1+1) = ⟨(ans q.1).1, fun j => get 1 (S q.1).hand u ((ans q.1).2.2.1 j), (acts 1 (S q.1).hand u (ans q.1).2.1).foldl put (S q.1).list, (ans q.1).2.2.2 (S q.1).place⟩ := by
          show tick 1 (P (odd (S q.1).list)) (S q.1) = _; exact tick_at 1 _ c (by rw [← hu])
        refine ⟨⟨min (q.1+1) N, by omega⟩, by show min _ _ ≤ _; omega, by show S (n+1) = S (min (q.1+1) N); rw [m']; exact s1, ?_⟩
        show tick 1 M (run 1 M n) = World.mk _ (S (min (q.1+1) N)).hand (S (min (q.1+1) N)).list (S (min (q.1+1) N)).place
        have e2 : S (min (q.1+1) N) = S (q.1+1) := by rw [m']
        rw [e2, a, r]; exact tick_at 1 M (W := ⟨q, (S q.1).hand, (S q.1).list, (S q.1).place⟩) c rfl
  obtain ⟨q, _, e, r⟩ := key N (Nat.le_refl _)
  rw [r]; show x ∈ (S q.1).list; rw [← e]; exact hN
/-! ## 7. A mind that is not bound by a rule: the same 3 states, with one free yes or no per tick (a coin, say) -/
/-- Some sequence of free answers makes everything. So "steered by a finite mind" must mean: by a rule, with no coin and no free choice. -/
theorem free_choice : ∃ (s : Nat → Bool) (w : Nat → World (Option Bool)), w 0 = ⟨none, fun _ => Finite.X, [Finite.X, Finite.Y], 0⟩ ∧ (∀ n, w (n+1) = tick 1 (P (s n)) (w n)) ∧ ∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (w n).list :=
  ⟨fun n => odd (runS 1 odd none P n).list, runS 1 odd none P, rfl, fun _ => rfl, odd_or_even.1⟩
/-! ## 8. The "no" theorems are not empty: endless runs that meet their premises -/
def ch : Nat → Item | 0 => Finite.X | n+1 => pr (ch n)
theorem ch_fine : ∀ n, Fine (ch n) | 0 => stt_fine false | n+1 => pr_fine _ (ch_fine n)
theorem st_size (y : Bool) : Finite.size (stt y) = 1 := by cases y <;> rfl
theorem ch_size : ∀ n, Finite.size (ch n) = n+1 | 0 => rfl | n+1 => by show Finite.size (stt _) + Finite.size (ch n) = _; rw [st_size, ch_size n]; omega
def chL (n : Nat) : List Item := [Finite.X, Finite.Y] ++ (List.range n).map (fun i => ch (i+1))
theorem chL_succ (n : Nat) : chL (n+1) = chL n ++ [ch (n+1)] := by unfold chL; rw [List.range_succ, List.map_append, List.append_assoc]; rfl
theorem ch_new (n : Nat) : ch (n+1) ∉ chL n := fun h => by
  have s := ch_size (n+1)
  rcases List.mem_append.mp h with h | h
  · have h : ch (n+1) = Finite.X ∨ ch (n+1) = Finite.Y := by simpa using h
    rcases h with h | h <;> rw [h] at s <;> have s : 1 = n + 1 + 1 := s <;> omega
  · obtain ⟨i, hi, q⟩ := List.mem_map.mp h; have := List.mem_range.mp hi; rw [← q, ch_size] at s; omega
theorem chL_nd : ∀ n, (chL n).Nodup
  | 0 => by decide
  | n+1 => by rw [chL_succ]; exact List.pairwise_append.mpr ⟨chL_nd n, List.nodup_cons.mpr ⟨List.not_mem_nil _, List.nodup_nil⟩, fun x hx y hy q => ch_new n (by rw [← List.mem_singleton.mp hy, ← q]; exact hx)⟩
theorem chL_len (n : Nat) : (chL n).length = n + 2 := by simp [chL]
/-- told meanings only; the mark goes back to the front at every second tick; every tick makes a new thing -/
def busy : Mind Unit where
  start := ()
  next _ _ hs := let s := Who.st (hs.getD 0 zz == (true, false)); ((), [(s, .hand 0)], fun _ => .new s (.hand 0), fun p => if p = 0 then 1 else 0)
theorem busy_run (n : Nat) : run 1 busy n = ⟨(), fun _ => ch n, chL n, n % 2⟩ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    show tick 1 busy (run 1 busy n) = _; rw [ih]
    have l : n % 2 < (chL n).length := by rw [chL_len]; omega
    rw [tick_at 1 busy (W := ⟨(), fun _ => ch n, chL n, n % 2⟩) (List.getElem?_eq_getElem l) rfl]
    have a : acts 1 (fun _ => ch n) (chL n)[n % 2] [(.st (mean2 (ch n) == (true, false)), .hand 0)] = [ch (n+1)] := by
      unfold acts; rw [List.filter_cons, if_pos (by exact pr_oth (ch n) (ch_fine n).2)]; rfl
    show World.mk _ _ (List.foldl put (chL n) (acts 1 (fun _ => ch n) _ [(.st (mean2 (ch n) == (true, false)), .hand 0)])) (if n % 2 = 0 then 1 else 0) = _
    rw [a, chL_succ]; show World.mk _ _ (put (chL n) (ch (n+1))) _ = _; unfold put; rw [if_neg (ch_new n)]
    rcases Nat.mod_two_eq_zero_or_one n with h | h
    · rw [if_pos h, show (n+1) % 2 = 1 by omega]; rfl
    · rw [if_neg (by omega), show (n+1) % 2 = 0 by omega]; rfl
/-- `Apart.meanings_miss` is not empty -/
theorem meanings_miss_real : ∀ n, (run 1 busy n).list.length = n + 2 ∧ (run 1 busy (2*n)).place = 0 := fun n => ⟨by rw [busy_run]; exact chL_len n, by rw [busy_run]; show 2 * n % 2 = 0; omega⟩
/-- `Apart.apart_misses` is not empty: two marks (one goes to the front again and again, one goes on for ever), two hands, endlessly many things -/
theorem apart_misses_real : ∃ (L H : Nat → List Item) (Q : Nat → Type) (F : ∀ k, Q k → Nat → Item → Q k × Nat) (s : ∀ k, Nat → Q k × Nat), (∀ k, ∃ l : List (Q k), ∀ q, q ∈ l) ∧
    (∀ k, k < 2 → ∀ n, s k (n+1) = s k n ∨ ∃ u, (L n)[(s k n).2]? = some u ∧ s k (n+1) = F k (s k n).1 (s k n).2 u) ∧ (∀ n, ∃ N, L (n+1) = L n ++ N ∧ ∀ w, w ∈ N → Now 2 (L n) (H n) (fun k => (s k n).2) w) ∧
    (∀ (n : Nat) (w : Item), w ∈ H (n+1) → Now 2 (L n) (H n) (fun k => (s k n).2) w) ∧ (∀ n, (H n).length ≤ 2) ∧ (∀ (n a b : Nat) (w : Item), isMade w = true → (L n)[a]? = some w → (L n)[b]? = some w → a = b) ∧
    (∀ n, (L n).length = n + 2) ∧ (∀ n, (s 0 (2*n)).2 = 0 ∧ (s 1 n).2 = n) := by
  have now : ∀ n g, Now 2 (chL n) [ch n, Finite.X] g (ch (n+1)) := fun n g => .inr ⟨_, _, by cases (mean2 (ch n) == (true, false)); exact .inl ⟨0, by decide, rfl⟩; exact .inl ⟨1, by decide, rfl⟩, .inr (.inl (List.mem_cons_self _ _)), rfl⟩
  refine ⟨chL, fun n => [ch n, Finite.X], fun _ => Unit, fun k _ p _ => ((), if k = 0 then (if p = 0 then 1 else 0) else p+1), fun k n => ((), if k = 0 then n % 2 else n), fun _ => ⟨[()], fun _ => List.mem_singleton.mpr rfl⟩, fun k hk n => .inr ?_, fun n => ⟨_, chL_succ n, fun w hw => ?_⟩, fun n w hw => ?_, fun n => Nat.le_refl _, fun n a b w _ => place_once (chL_nd n), chL_len, fun n => ⟨?_, rfl⟩⟩
  · have l : (if k = 0 then n % 2 else n) < (chL n).length := by rw [chL_len]; split <;> omega
    refine ⟨_, List.getElem?_eq_getElem l, ?_⟩
    by_cases h : k = 0
    · simp only [h, if_true]; rcases Nat.mod_two_eq_zero_or_one n with h | h
      · rw [if_pos h, show (n+1) % 2 = 1 by omega]
      · rw [if_neg (by omega), show (n+1) % 2 = 0 by omega]
    · simp only [h, if_false]
  · rw [List.mem_singleton.mp hw]; exact now n _
  · rcases List.mem_cons.mp hw with h | h
    · rw [h]; exact now n _
    · rw [List.mem_singleton.mp h]; exact .inl (.inl ⟨0, by decide, rfl⟩)
  · show 2 * n % 2 = 0; omega
/-- a plain mind: walk to the end, always taking; at the end [x, hand] is made; to the front -/
def sweep : Plain Unit where
  start := ()
  next _ _ o hs := match o with
    | some _ => ((), [], fun _ => .here, .on)
    | none => ((), [(.st (hs.getD 0 zz == (true, false)), .hand 0)], fun _ => .hand 0, .front)
def swL (k : Nat) : List Item := Finite.X :: (List.range (k+1)).map (fun i => Nat.rec Finite.Y (fun _ x => pr x) i)
def sw (k : Nat) : Item := Nat.rec Finite.Y (fun _ x => pr x) k
theorem sw_fine : ∀ n, Fine (sw n) | 0 => stt_fine true | n+1 => pr_fine _ (sw_fine n)
theorem sw_size : ∀ n, Finite.size (sw n) = n+1 | 0 => rfl | n+1 => by show Finite.size (stt _) + Finite.size (sw n) = _; rw [st_size, sw_size n]; omega
theorem sweep_run (k : Nat) : ∃ n h, k ≤ n ∧ runP 1 sweep n = ⟨(), fun _ => h, swL k, 0⟩ := by
  induction k with
  | zero => exact ⟨0, Finite.X, Nat.le_refl _, rfl⟩
  | succ k ih =>
    obtain ⟨n, h, le, r⟩ := ih
    have len : (swL k).length = k + 2 := by simp [swL]
    have go : ∀ i, i < k + 2 → runP 1 sweep (n+(i+1)) = ⟨(), fun _ => (swL k).getD i Finite.X, swL k, i+1⟩ := by
      have st : ∀ i h, i < k + 2 → stepP 1 sweep ⟨(), fun _ => h, swL k, i⟩ = ⟨(), fun _ => (swL k).getD i Finite.X, swL k, i+1⟩ := fun i h hi => by
        have e : (swL k)[i]? = some ((swL k).getD i Finite.X) := by simp [List.getD, List.getElem?_eq_getElem (show i < (swL k).length by omega)]
        unfold stepP ans here; simp only []; rw [e]; rfl
      intro i; induction i with
      | zero => intro hi; show stepP 1 sweep (runP 1 sweep n) = _; rw [r]; exact st 0 h hi
      | succ i ih => intro hi; show stepP 1 sweep (runP 1 sweep (n+(i+1))) = _; rw [ih (by omega)]; exact st (i+1) _ hi
    have last : (swL k).getD (k+1) Finite.X = sw k := by simp [swL, List.getD, sw]
    have g := go (k+1) (by omega); rw [last] at g
    have new : sw (k+1) ∉ swL k := fun q => by
      have s := sw_size (k+1)
      rcases List.mem_cons.mp q with q | q
      · rw [q] at s; have s : 1 = k + 1 + 1 := s; omega
      · obtain ⟨i, hi, q⟩ := List.mem_map.mp q; have := List.mem_range.mp hi; have q : sw i = sw (k+1) := q; rw [← q, sw_size] at s; omega
    refine ⟨n+(k+1+1)+1, sw k, by omega, ?_⟩
    show stepP 1 sweep (runP 1 sweep (n+(k+1+1))) = _; rw [g]
    have e : (swL k)[k+1+1]? = none := List.getElem?_eq_none (by omega)
    unfold stepP ans here; simp only []; rw [e]
    have a : acts 1 (fun _ => sw k) Finite.X [(.st (mean2 (sw k) == (true, false)), .hand 0)] = [sw (k+1)] := by
      unfold acts; rw [List.filter_cons, if_pos (by exact pr_oth (sw k) (sw_fine k).2)]; rfl
    show World.mk _ _ (List.foldl put (swL k) (acts 1 (fun _ => sw k) Finite.X [(.st (mean2 (sw k) == (true, false)), .hand 0)])) _ = _
    have s : swL (k+1) = swL k ++ [sw (k+1)] := by unfold swL; rw [List.range_succ (n := k+1), List.map_append]; rfl
    rw [a, s]; show World.mk _ _ (put (swL k) (sw (k+1))) _ = _; unfold put; rw [if_neg new]; rfl
/-- `plain_moves_miss` is not empty: the mark comes to the end and goes to the front again and again, and the list has no bound -/
theorem plain_moves_real (k : Nat) : ∃ n, k ≤ n ∧ (runP 1 sweep n).place = 0 ∧ (runP 1 sweep n).list.length = k + 2 := by
  obtain ⟨n, h, le, r⟩ := sweep_run k; exact ⟨n, le, by rw [r], by rw [r]; simp [swL]⟩
#print axioms told_nothing
#print axioms each_by_some_mind
#print axioms free_choice
#print axioms meanings_miss_real
#print axioms apart_misses_real
#print axioms plain_moves_real
end Audit18
namespace Audit18
open Apart (Ch Who World thing told mw mw_ok)
/-- Being told whether an act happened adds nothing: whether two things at hand are other is read off the meanings at hand. So `Apart.meanings_miss` covers it. -/
theorem acted_is_told (m : Nat) (h : Nat → Finite.Item) (u : Finite.Item) (a b : Who) : Past.oth (thing m h u a) (thing m h u b) = Past.B2 (mw (told m h) (Past.mean2 u) a) (mw (told m h) (Past.mean2 u) b) := by
  unfold Past.oth; rw [mw_ok, mw_ok]
end Audit18
