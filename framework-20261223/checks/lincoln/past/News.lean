/-
News.lean -- a mind that steers one mark needs news that keeps coming; one yes or no about the whole list is enough. Lean 4.15.0 core only. No `sorry`. Imports Apart.
By the independent auditor of round 18, cut from its Audit18.lean (sections 1 and 2); only names were changed.
-/
import Apart
namespace News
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
end News
namespace News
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
end News
namespace News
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
end News
