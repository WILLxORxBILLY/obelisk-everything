/-
Audit19.lean -- auditor of round 19. Lean 4.15.0 core only. No `sorry`. Imports Whole and Which.
1. The machine, for any start and any comparison: told ONE yes or no and nothing else, and told it as rarely as you like.
2. One pair: x with the whole is enough for a mind that is told nothing about the things at hand; exactly the endless schedules do.
3. What is told must not be foretellable.   4. No least signal.   5. What a state must know that shows "x with the whole".   6. Which does not give the whole, nor the whole which.
7. Several pairs that are silent to each other: still one comparison.   8. No name is needed: "is anything other to the whole?"
-/
import Whole
import Which
namespace Audit19
open Finite (Item Allowed)
open Past (mean2 B2 add2 XY oth)
open Apart (Ch Who Src Mind World stt thing get told put acts tick put_all place_once)
open News (app unapp put_has)
open Whole (whole whole_snoc xw)
/-! ## 1. The machine, for any start S0 and any comparison o -/
/-- what the law allows from the start S0, when o says which two are other -/
def Al (S0 : List Item) (o : Item → Item → Bool) : Item → Prop | .start i => Item.start i ∈ S0 | .made a b => Al S0 o a ∧ Al S0 o b ∧ o a b = true
/-- "let each of the things As act with u": the law lets through those that are other to u -/
def ask (o : Item → Item → Bool) (As : List Item) (u : Item) : List Item := (As.filter (fun a => o a u)).map (fun a => .made a u)
/-- the hand and u act on each other, if they are other -/
def both (o : Item → Item → Bool) (H u : Item) (L : List Item) : List Item := (([(H, u), (u, H)].filter (fun p => o p.1 p.2)).map (fun p => Item.made p.1 p.2)).foldl put L
structure Cfg where
  q : Option Bool
  H : Item
  L : List Item
  p : Nat
/-- One tick. t: is the mind told anything now? If so, it is told σ of the list, and nothing else. Not told: it waits.
Told, state none: every thing of As acts with the thing at the mark; remember what was told. State some r: told the same again: the hand and the thing at the mark act both ways, on by one; told otherwise: take the thing at the mark, to the front. -/
def step (o : Item → Item → Bool) (As : List Item) (σ : List Item → Bool) (t : Bool) (c : Cfg) : Cfg :=
  match c.L[c.p]? with
  | none => c
  | some u => match t, c.q with
    | false, _ => c
    | true, none => ⟨some (σ c.L), c.H, (ask o As u).foldl put c.L, c.p⟩
    | true, some r => if σ c.L = r then ⟨none, c.H, both o c.H u c.L, c.p+1⟩ else ⟨none, u, c.L, 0⟩
def go (S0 : List Item) (h0 : Item) (o : Item → Item → Bool) (As : List Item) (σ : List Item → Bool) (T : Nat → Bool) : Nat → Cfg
  | 0 => ⟨none, h0, S0, 0⟩ | n+1 => step o As σ (T n) (go S0 h0 o As σ T n)
/-- what is asked of the start: different start things; the things As are allowed, different, and each allowed thing is other to one of them -/
structure Ok (S0 : List Item) (o : Item → Item → Bool) (As : List Item) : Prop where
  some0 : 0 < S0.length
  nd0 : S0.Nodup
  st0 : ∀ w, w ∈ S0 → ∃ i, w = .start i
  al : ∀ a, a ∈ As → Al S0 o a
  nd : As.Nodup
  partner : ∀ u, Al S0 o u → ∃ a, a ∈ As ∧ o a u = true
/-- what holds when k things have been in the hand and the mark is at place p ≤ k -/
structure Good (S0 : List Item) (o : Item → Item → Bool) (As : List Item) (k : Nat) (H : Item) (L : List Item) (p : Nat) : Prop where
  nd : L.Nodup
  len : k < L.length
  pre : ∃ M, L = S0 ++ M
  al : ∀ w, w ∈ L → Al S0 o w
  right : ∀ a b, Item.made a b ∈ L → ∃ j, j < k ∧ L[j]? = some b
  left : ∀ a b, Item.made a b ∈ L → a ∈ As ∨ ∃ j, j < k ∧ L[j]? = some a
  old : ∀ j u, j < k → L[j]? = some u → ∀ v, v ∈ ask o As u → v ∈ L
  ple : p ≤ k
  hand : 0 < k → L[k-1]? = some H
  done : ∀ i j u v, i < k-1 → j < k-1 → L[i]? = some u → L[j]? = some v → o u v = true → Item.made u v ∈ L
  walk : ∀ i u, i < p → L[i]? = some u → (o H u = true → Item.made H u ∈ L) ∧ (o u H = true → Item.made u H ∈ L)
theorem mem_ask {o : Item → Item → Bool} {As : List Item} {u w : Item} : w ∈ ask o As u ↔ ∃ a, a ∈ As ∧ o a u = true ∧ w = .made a u := by
  unfold ask; rw [List.mem_map]; constructor
  · rintro ⟨a, h, e⟩; obtain ⟨h1, h2⟩ := List.mem_filter.mp h; exact ⟨a, h1, h2, e.symm⟩
  · rintro ⟨a, h1, h2, e⟩; exact ⟨a, List.mem_filter.mpr ⟨h1, h2⟩, e.symm⟩
theorem ask_nodup {o : Item → Item → Bool} {As : List Item} (nd : As.Nodup) (u : Item) : (ask o As u).Nodup :=
  GoBack.nodup_map (fun a b ne e => ne (by injection e)) (nd.sublist (List.filter_sublist _))
theorem put_old : ∀ (N L : List Item), (∀ w, w ∈ N → w ∈ L) → N.foldl put L = L
  | [], _, _ => rfl
  | a :: N, L, h => by
      have e : put L a = L := by unfold put; rw [if_pos (h a (List.mem_cons_self _ _))]
      show N.foldl put (put L a) = L; rw [e]; exact put_old N L (fun w hw => h w (List.mem_cons_of_mem _ hw))
theorem put_new : ∀ (N L : List Item), N.Nodup → (∀ w, w ∈ N → w ∉ L) → N.foldl put L = L ++ N
  | [], L, _, _ => by simp
  | a :: N, L, nd, h => by
      have nd := List.nodup_cons.mp nd
      have e : put L a = L ++ [a] := by unfold put; rw [if_neg (h a (List.mem_cons_self _ _))]
      show N.foldl put (put L a) = _; rw [e, put_new N (L ++ [a]) nd.2 (fun w hw c => ?_), List.append_assoc]; rfl
      rcases List.mem_append.mp c with c | c
      · exact h w (List.mem_cons_of_mem _ hw) c
      · exact nd.1 (List.mem_singleton.mp c ▸ hw)
theorem both_does (o : Item → Item → Bool) (H u : Item) (L : List Item) (nd : L.Nodup) : (both o H u L).Nodup ∧ (∃ M, both o H u L = L ++ M ∧ ∀ w, w ∈ M → (o H u = true ∧ w = .made H u) ∨ (o u H = true ∧ w = .made u H)) ∧ (o H u = true → .made H u ∈ both o H u L) ∧ (o u H = true → .made u H ∈ both o H u L) := by
  obtain ⟨a, M, e, h⟩ := put_all (([(H, u), (u, H)].filter (fun p => o p.1 p.2)).map (fun p => Item.made p.1 p.2)) L nd
  refine ⟨a, ⟨M, e, fun w hw => ?_⟩, fun c => put_has _ _ _ (.inl ?_), fun c => put_has _ _ _ (.inl ?_)⟩
  · obtain ⟨p, hp, e⟩ := List.mem_map.mp (h w hw); obtain ⟨hp, c⟩ := List.mem_filter.mp hp
    rcases List.mem_cons.mp hp with q | hp
    · subst q; exact .inl ⟨c, e.symm⟩
    · rw [List.mem_singleton.mp hp] at c e; exact .inr ⟨c, e.symm⟩
  · exact List.mem_map.mpr ⟨(H, u), List.mem_filter.mpr ⟨by simp, c⟩, rfl⟩
  · exact List.mem_map.mpr ⟨(u, H), List.mem_filter.mpr ⟨by simp, c⟩, rfl⟩
variable {S0 : List Item} {o : Item → Item → Bool} {As : List Item}
theorem start_good (ok : Ok S0 o As) (h0 : Item) : Good S0 o As 0 h0 S0 0 where
  nd := ok.nd0
  len := ok.some0
  pre := ⟨[], by simp⟩
  al := fun w h => by obtain ⟨i, e⟩ := ok.st0 w h; subst e; exact h
  right := fun a b h => by obtain ⟨i, e⟩ := ok.st0 _ h; cases e
  left := fun a b h => by obtain ⟨i, e⟩ := ok.st0 _ h; cases e
  old := fun j _ h => absurd h (Nat.not_lt_zero _)
  ple := Nat.le_refl _
  hand := fun h => absurd h (Nat.lt_irrefl _)
  done := fun i _ _ _ h => absurd h (Nat.not_lt_zero _)
  walk := fun i _ h => absurd h (Nat.not_lt_zero _)
/-- the thing at the mark has been in the hand: what is asked about it is there already; then one step on -/
theorem walk_step {k p : Nat} {H : Item} {L : List Item} (g : Good S0 o As k H L p) (lt : p < k) : ∃ u, L[p]? = some u ∧ (∀ v, v ∈ ask o As u → v ∈ L) ∧ Good S0 o As k H (both o H u L) (p+1) := by
  have lp : p < L.length := Nat.lt_trans lt g.len
  obtain ⟨u, hu⟩ : ∃ u, L[p]? = some u := ⟨_, List.getElem?_eq_getElem lp⟩
  obtain ⟨b1, ⟨M, b2, b3⟩, b4, b5⟩ := both_does o H u L g.nd
  have hH := g.hand (by omega); have gl := g.len
  have fu := g.al u (List.mem_of_getElem? hu); have fH := g.al H (List.mem_of_getElem? hH)
  refine ⟨u, hu, g.old p u lt hu, b1, by rw [b2, List.length_append]; omega, ?_, fun w hw => ?_, fun a b h => ?_, fun a b h => ?_, fun j v hj h => ?_, lt, fun _ => by rw [b2]; exact app hH, fun i j a b hi hj ha hb c => ?_, fun i v hi h => ?_⟩
  · obtain ⟨N, e⟩ := g.pre; exact ⟨N ++ M, by rw [b2, e, List.append_assoc]⟩
  · rw [b2] at hw; rcases List.mem_append.mp hw with hw | hw
    · exact g.al w hw
    · rcases b3 w hw with ⟨c, e⟩ | ⟨c, e⟩ <;> subst e
      · exact ⟨fH, fu, c⟩
      · exact ⟨fu, fH, c⟩
  · rw [b2] at h ⊢; rcases List.mem_append.mp h with h | h
    · obtain ⟨i, hi, e⟩ := g.right a b h; exact ⟨i, hi, app e⟩
    · rcases b3 _ h with ⟨_, e⟩ | ⟨_, e⟩ <;> cases e
      · exact ⟨p, lt, app hu⟩
      · exact ⟨k-1, by omega, app hH⟩
  · rw [b2] at h ⊢; rcases List.mem_append.mp h with h | h
    · exact (g.left a b h).imp id (fun ⟨i, hi, e⟩ => ⟨i, hi, app e⟩)
    · rcases b3 _ h with ⟨_, e⟩ | ⟨_, e⟩ <;> cases e
      · exact .inr ⟨k-1, by omega, app hH⟩
      · exact .inr ⟨p, lt, app hu⟩
  · rw [b2] at h ⊢; exact fun w hw => List.mem_append.mpr (.inl (g.old j v hj (unapp (by omega) h) w hw))
  · rw [b2] at ha hb ⊢; exact List.mem_append.mpr (.inl (g.done i j a b hi hj (unapp (by omega) ha) (unapp (by omega) hb) c))
  · rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | hi
    · rw [b2] at h ⊢; obtain ⟨a, b⟩ := g.walk i v hi (unapp (by omega) h)
      exact ⟨fun c => List.mem_append.mpr (.inl (a c)), fun c => List.mem_append.mpr (.inl (b c))⟩
    · subst hi; rw [b2] at h; have := app (M := M) hu; rw [h] at this; cases this; exact ⟨b4, b5⟩
/-- the thing at the mark has never been in the hand: nothing that is asked about it is there; then it is taken -/
theorem take_step (ok : Ok S0 o As) {k : Nat} {H : Item} {L : List Item} (g : Good S0 o As k H L k) : ∃ u, L[k]? = some u ∧ Al S0 o u ∧ (∀ v, v ∈ ask o As u → v ∉ L) ∧ Good S0 o As (k+1) u (L ++ ask o As u) 0 := by
  obtain ⟨u, hu⟩ : ∃ u, L[k]? = some u := ⟨_, List.getElem?_eq_getElem g.len⟩
  have fu := g.al u (List.mem_of_getElem? hu); have gl := g.len
  have new : ∀ v, v ∈ ask o As u → v ∉ L := fun v hv h => by
    obtain ⟨a, _, _, e⟩ := mem_ask.mp hv; subst e
    obtain ⟨j, hj, e⟩ := g.right _ _ h; have := place_once g.nd e hu; omega
  have ne : 0 < (ask o As u).length := by
    obtain ⟨a, h1, h2⟩ := ok.partner u fu; exact List.length_pos_of_mem (mem_ask.mpr ⟨a, h1, h2, rfl⟩)
  refine ⟨u, hu, fu, new, List.pairwise_append.mpr ⟨g.nd, ask_nodup ok.nd u, fun x hx y hy q => new y hy (q ▸ hx)⟩, by rw [List.length_append]; omega, ?_, fun w hw => ?_, fun a b h => ?_, fun a b h => ?_, fun j v hj h w hw => ?_, Nat.zero_le _, fun _ => app hu, fun i j a b hi hj ha hb c => ?_, fun i _ h => absurd h (Nat.not_lt_zero _)⟩
  · obtain ⟨N, e⟩ := g.pre; exact ⟨N ++ ask o As u, by rw [e, List.append_assoc]⟩
  · rcases List.mem_append.mp hw with hw | hw
    · exact g.al w hw
    · obtain ⟨a, h1, h2, e⟩ := mem_ask.mp hw; subst e; exact ⟨ok.al a h1, fu, h2⟩
  · rcases List.mem_append.mp h with h | h
    · obtain ⟨j, hj, e⟩ := g.right a b h; exact ⟨j, by omega, app e⟩
    · obtain ⟨_, _, _, e⟩ := mem_ask.mp h; cases e; exact ⟨k, Nat.lt_succ_self _, app hu⟩
  · rcases List.mem_append.mp h with h | h
    · exact (g.left a b h).imp id (fun ⟨i, hi, e⟩ => ⟨i, by omega, app e⟩)
    · obtain ⟨a', h1, _, e⟩ := mem_ask.mp h; cases e; exact .inl h1
  · have h := unapp (by omega) h
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | hj
    · exact List.mem_append.mpr (.inl (g.old j v hj h w hw))
    · subst hj; rw [hu] at h; cases h; exact List.mem_append.mpr (.inr hw)
  · have hi : i < k := hi; have hj : j < k := hj
    have ha := unapp (by omega) ha; have hb := unapp (by omega) hb
    refine List.mem_append.mpr (.inl ?_)
    by_cases c1 : i = k-1
    · subst c1; rw [g.hand (by omega)] at ha; cases ha; exact (g.walk j b hj hb).1 c
    · by_cases c2 : j = k-1
      · subst c2; rw [g.hand (by omega)] at hb; cases hb; exact (g.walk i a hi ha).2 c
      · exact g.done i j a b (by omega) (by omega) ha hb c
theorem step_grows (σ : List Item → Bool) (t : Bool) (c : Cfg) : ∃ M, (step o As σ t c).L = c.L ++ M := by
  have g : ∀ (N L : List Item), ∃ M, N.foldl put L = L ++ M := by
    intro N; induction N with
    | nil => exact fun L => ⟨[], by simp⟩
    | cons a N ih => intro L; obtain ⟨M, e⟩ := ih (put L a); show ∃ M, N.foldl put (put L a) = _; rw [e]; unfold put; split; exact ⟨M, rfl⟩; exact ⟨a :: M, by rw [List.append_assoc]; rfl⟩
  unfold step; split
  · exact ⟨[], by simp⟩
  · split
    · exact ⟨[], by simp⟩
    · exact g _ _
    · split
      · exact g _ _
      · exact ⟨[], by simp⟩
/-- a signal that changes whenever the asking makes something new, at the moments when the machine asks about a thing it never held -/
def Flips (S0 : List Item) (o : Item → Item → Bool) (As : List Item) (σ : List Item → Bool) : Prop := ∀ k H L u, Good S0 o As k H L k → L[k]? = some u → σ (L ++ ask o As u) ≠ σ L
/-- **The machine.** Told one yes or no σ and nothing else, at endlessly many moments, however rare, it makes everything the law allows, each once, and nothing else. -/
theorem machine (ok : Ok S0 o As) (h0 : Item) (σ : List Item → Bool) (fl : Flips S0 o As σ) (T : Nat → Bool) (inf : ∀ n, ∃ m, n ≤ m ∧ T m = true) :
    (∀ x, Al S0 o x → ∃ n, x ∈ (go S0 h0 o As σ T n).L) ∧ ∀ n, (go S0 h0 o As σ T n).L.Nodup ∧ ∀ x, x ∈ (go S0 h0 o As σ T n).L → Al S0 o x := by
  let G := go S0 h0 o As σ T
  have grow : ∀ n d, ∃ M, (G (n+d)).L = (G n).L ++ M := by
    intro n d; induction d with
    | zero => exact ⟨[], by simp⟩
    | succ d ih => obtain ⟨M, e⟩ := ih; obtain ⟨M', e'⟩ := step_grows (o := o) (As := As) σ (T (n+d)) (G (n+d)); exact ⟨M ++ M', by show (step o As σ (T (n+d)) (G (n+d))).L = _; rw [e', e, List.append_assoc]⟩
  have wait : ∀ d n, T (n+d) = true → ∃ m, G m = G n ∧ T m = true := by
    intro d; induction d with
    | zero => exact fun n h => ⟨n, rfl, h⟩
    | succ d ih =>
      intro n h; cases c : T n with
      | true => exact ⟨n, rfl, c⟩
      | false =>
        have e : G (n+1) = G n := by
          show step o As σ (T n) (G n) = _; rw [c]; unfold step; split <;> rfl
        obtain ⟨m, h1, h2⟩ := ih (n+1) (by rw [show n+1+d = n+(d+1) by omega]; exact h); exact ⟨m, h1.trans e, h2⟩
  have next : ∀ n, ∃ m, G m = G n ∧ G (m+1) = step o As σ true (G n) := fun n => by
    obtain ⟨m, le, h⟩ := inf n; obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le le
    obtain ⟨m, h1, h2⟩ := wait d n h; exact ⟨m, h1, by show step o As σ (T m) (G m) = _; rw [h1, h2]⟩
  have go1 : ∀ n k p H L, G n = ⟨none, H, L, p⟩ → Good S0 o As k H L p → p < k → ∃ m L', G m = ⟨none, H, L', p+1⟩ ∧ Good S0 o As k H L' (p+1) := by
    intro n k p H L e g lt
    obtain ⟨u, hu, there, g'⟩ := walk_step g lt
    obtain ⟨m, _, e2⟩ := next n
    have e2 : G (m+1) = ⟨some (σ L), H, L, p⟩ := by rw [e2, e]; unfold step; simp only [hu]; rw [put_old _ _ there]
    obtain ⟨m', _, e4⟩ := next (m+1)
    exact ⟨m'+1, _, by rw [e4, e2]; unfold step; simp only [hu, if_true], g'⟩
  have go2 : ∀ n k H L, G n = ⟨none, H, L, k⟩ → Good S0 o As k H L k → ∃ m H' L', G m = ⟨none, H', L', 0⟩ ∧ Good S0 o As (k+1) H' L' 0 := by
    intro n k H L e g
    obtain ⟨u, hu, fu, new, g'⟩ := take_step ok g
    obtain ⟨m, _, e2⟩ := next n
    have e2 : G (m+1) = ⟨some (σ L), H, L ++ ask o As u, k⟩ := by rw [e2, e]; unfold step; simp only [hu]; rw [put_new _ _ (ask_nodup ok.nd u) new]
    obtain ⟨m', _, e4⟩ := next (m+1)
    exact ⟨m'+1, _, _, by rw [e4, e2]; unfold step; simp only [app hu, if_neg (fl k H L u g hu)], g'⟩
  have reach : ∀ k, ∃ n H L, G n = ⟨none, H, L, 0⟩ ∧ Good S0 o As k H L 0 := by
    intro k; induction k with
    | zero => exact ⟨0, h0, S0, rfl, start_good ok h0⟩
    | succ k ih =>
      obtain ⟨n, H, L, e, g⟩ := ih
      have all : ∀ p, p ≤ k → ∃ m L', G m = ⟨none, H, L', p⟩ ∧ Good S0 o As k H L' p := by
        intro p; induction p with
        | zero => exact fun _ => ⟨n, L, e, g⟩
        | succ p ih => intro h; obtain ⟨m, L', e, g⟩ := ih (by omega); exact go1 m k p H L' e g (by omega)
      obtain ⟨m, L', e, g⟩ := all k (Nat.le_refl _); exact go2 m k H L' e g
  have good : ∀ n, (G n).L.Nodup ∧ ∀ x, x ∈ (G n).L → Al S0 o x := by
    intro n; obtain ⟨n', H, L, e, g⟩ := reach (G n).L.length
    rcases Nat.le_total n n' with q | q <;> obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le q
    · obtain ⟨M, e'⟩ := grow n d; rw [e] at e'; have e' : L = (G n).L ++ M := e'; have a := g.nd; have b := g.al; rw [e'] at a b
      exact ⟨(List.pairwise_append.mp a).1, fun x hx => b x (List.mem_append.mpr (.inl hx))⟩
    · obtain ⟨M, e'⟩ := grow n' d; rw [e] at e'; have e' : (G (n'+d)).L = L ++ M := e'
      have a := g.len; have b := congrArg List.length e'; rw [List.length_append] at b; omega
  have mine : ∀ x, Al S0 o x → ∃ n, x ∈ (G n).L := by
    intro x; induction x with
    | start i => exact fun h => ⟨0, h⟩
    | made a b ia ib =>
      intro h; obtain ⟨n1, h1⟩ := ia h.1; obtain ⟨n2, h2⟩ := ib h.2.1
      obtain ⟨i, li, ei⟩ := List.getElem_of_mem h1; obtain ⟨j, lj, ej⟩ := List.getElem_of_mem h2
      have ei : (G n1).L[i]? = some a := by rw [List.getElem?_eq_getElem li, ei]
      have ej : (G n2).L[j]? = some b := by rw [List.getElem?_eq_getElem lj, ej]
      obtain ⟨n, H, L, e, g⟩ := reach (i+j+2)
      have at' : ∀ {n1 p : Nat} {c : Item}, p < L.length → (G n1).L[p]? = some c → L[p]? = some c := by
        intro n1 p c lt h
        rcases Nat.le_total n1 n with q | q <;> obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le q
        · obtain ⟨M, e'⟩ := grow n1 d; rw [e] at e'; have e' : L = (G n1).L ++ M := e'; rw [e']; exact app h
        · obtain ⟨M, e'⟩ := grow n d; rw [e] at e'; have e' : (G (n+d)).L = L ++ M := e'; rw [e'] at h; exact unapp lt h
      have := g.len
      exact ⟨n, by rw [e]; exact g.done i j a b (by omega) (by omega) (at' (by omega) ei) (at' (by omega) ej) h.2.2⟩
  exact ⟨mine, good⟩
/-! ## 2. One x and one y -/
def S2 : List Item := [Finite.X, Finite.Y]
theorem al_iff : ∀ x, Al S2 oth x ↔ XY x ∧ Allowed mean2 B2 x
  | .start i => by
      constructor
      · intro h; have h : Item.start i = Finite.X ∨ Item.start i = Finite.Y := by simpa [S2, Al] using h
        rcases h with e | e <;> cases e; exact ⟨(by decide : 0 < 2), trivial⟩; exact ⟨(by decide : 1 < 2), trivial⟩
      · rintro ⟨h, _⟩; have h : i < 2 := h
        rcases (by omega : i = 0 ∨ i = 1) with e | e <;> subst e <;> show _ ∈ S2 <;> decide
  | .made a b => by
      constructor
      · rintro ⟨h1, h2, h3⟩; obtain ⟨a1, a2⟩ := (al_iff a).mp h1; obtain ⟨b1, b2⟩ := (al_iff b).mp h2; exact ⟨⟨a1, b1⟩, a2, b2, h3⟩
      · rintro ⟨⟨a1, b1⟩, a2, b2, h3⟩; exact ⟨(al_iff a).mpr ⟨a1, a2⟩, (al_iff b).mpr ⟨b1, b2⟩, h3⟩
theorem al_nz {u : Item} (h : Al S2 oth u) : mean2 u ≠ (false, false) := News.not_zero u ((al_iff u).mp h).2
theorem ok2 : Ok S2 oth S2 where
  some0 := by decide
  nd0 := by decide
  st0 := fun w h => by
    have h : w = Finite.X ∨ w = Finite.Y := by simpa [S2] using h
    rcases h with e | e; exact ⟨0, e⟩; exact ⟨1, e⟩
  al := fun a h => by
    have h : a = Finite.X ∨ a = Finite.Y := by simpa [S2] using h
    rcases h with e | e <;> subst e <;> show _ ∈ S2 <;> decide
  nd := by decide
  partner := fun u h => by
    have nz := al_nz h
    cases c : oth Finite.X u with
    | true => exact ⟨Finite.X, by decide, c⟩
    | false =>
      refine ⟨Finite.Y, by decide, ?_⟩; revert c nz; show _ → B2 (true, false) _ = false → B2 (false, true) _ = true
      generalize mean2 u = p; obtain ⟨a, b⟩ := p; cases a <;> cases b <;> decide
/-- what the two asks "x with u, y with u" do to the whole: always the same, they add x + y -/
theorem whole_ask (L : List Item) (u : Item) (h : Al S2 oth u) : whole (L ++ ask oth S2 u) = add2 (whole L) (true, true) := by
  have nz := al_nz h
  have e : ask oth S2 u = (if B2 (true, false) (mean2 u) then [Item.made Finite.X u] else []) ++ (if B2 (false, true) (mean2 u) then [Item.made Finite.Y u] else []) := by
    unfold ask S2; rw [List.filter_cons, List.filter_cons]
    show List.map _ (if B2 (true, false) (mean2 u) = true then _ else _) = _
    show List.map _ (if B2 (true, false) (mean2 u) = true then Finite.X :: (if B2 (false, true) (mean2 u) = true then _ else _) else (if B2 (false, true) (mean2 u) = true then _ else _)) = _
    split <;> split <;> rfl
  have f : ∀ M : List Item, whole (L ++ M) = M.foldl (fun c w => add2 c (mean2 w)) (whole L) := fun M => by unfold whole; rw [List.foldl_append]
  rw [f, e]
  have mx : mean2 (Item.made Finite.X u) = add2 (true, false) (mean2 u) := rfl
  have my : mean2 (Item.made Finite.Y u) = add2 (false, true) (mean2 u) := rfl
  generalize whole L = W at *; generalize mean2 u = p at *; obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := W; revert nz
  cases a <;> cases b <;> cases c <;> cases d <;> simp [B2, add2, mx, my]
/-- is p (a meaning) other to the whole? -/
def pw (p : Ch) (L : List Item) : Bool := B2 p (whole L)
theorem flips_xy (p : Ch) (hp : p = (true, false) ∨ p = (false, true)) : Flips S2 oth S2 (pw p) := by
  intro k H L u g hu; unfold pw; rw [whole_ask L u (g.al u (List.mem_of_getElem? hu))]
  generalize whole L = W; obtain ⟨c, d⟩ := W; rcases hp with e | e <;> subst e <;> cases c <;> cases d <;> decide
/-- The mind, in the terms of `Apart.Mind`. Its rule looks at its state and at what it is told about the list, and at nothing else: what is told of the things at hand is ignored. -/
def E (t : Option Bool) : Mind (Option Bool) where
  start := none
  next q _ _ := match t, q with
    | none, q => (q, [], fun _ => .old (.hand 0), News.Mv.stay.go)
    | some b, none => (some b, [(.st false, .here), (.st true, .here)], fun _ => .old (.hand 0), News.Mv.stay.go)
    | some b, some r => if b = r then (none, [(.hand 0, .here), (.here, .hand 0)], fun _ => .old (.hand 0), News.Mv.on.go) else (none, [], fun _ => .old .here, News.Mv.front.go)
/-- a run in which the mind is told σ of the present list at the moments T, and at other moments only that there is no news -/
def runT {Q S : Type} (m : Nat) (σ : List Item → S) (T : Nat → Bool) (q0 : Q) (M : Option S → Mind Q) : Nat → World Q
  | 0 => ⟨q0, fun _ => Finite.X, [Finite.X, Finite.Y], 0⟩
  | n+1 => tick m (M (if T n then some (σ (runT m σ T q0 M n).list) else none)) (runT m σ T q0 M n)
theorem runT_go (σ : List Item → Bool) (T : Nat → Bool) (n : Nat) : runT 1 σ T none E n = ⟨(go S2 Finite.X oth S2 σ T n).q, fun _ => (go S2 Finite.X oth S2 σ T n).H, (go S2 Finite.X oth S2 σ T n).L, (go S2 Finite.X oth S2 σ T n).p⟩ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    show tick 1 (E (if T n then some (σ (runT 1 σ T none E n).list) else none)) (runT 1 σ T none E n) = _
    show _ = World.mk (step oth S2 σ (T n) (go S2 Finite.X oth S2 σ T n)).q (fun _ => (step oth S2 σ (T n) (go S2 Finite.X oth S2 σ T n)).H) (step oth S2 σ (T n) (go S2 Finite.X oth S2 σ T n)).L (step oth S2 σ (T n) (go S2 Finite.X oth S2 σ T n)).p
    rw [ih]; generalize go S2 Finite.X oth S2 σ T n = c; generalize T n = t; obtain ⟨q, H, L, p⟩ := c
    have ac : ∀ u, acts 1 (fun _ => H) u [(.st false, .here), (.st true, .here)] = ask oth S2 u := fun u => by
      unfold acts ask S2; simp only [List.filter_cons, thing, stt, List.filter_nil]
      split <;> split <;> rfl
    have ac2 : ∀ u, acts 1 (fun _ => H) u [(.hand 0, .here), (.here, .hand 0)] = ([(H, u), (u, H)].filter (fun p => oth p.1 p.2)).map (fun p => Item.made p.1 p.2) := fun u => by
      unfold acts; simp only [List.filter_cons, thing, List.filter_nil, show (0:Nat) < 1 from Nat.one_pos, if_true]
      split <;> split <;> rfl
    unfold tick step
    cases hu : L[p]? with
    | none => simp only [hu]
    | some u =>
      simp only [hu]
      cases t with
      | false => rfl
      | true =>
        cases q with
        | none =>
          show World.mk (some (σ L)) (fun _ => H) (List.foldl put L (acts 1 (fun _ => H) u [(.st false, .here), (.st true, .here)])) p = World.mk (some (σ L)) (fun _ => H) (List.foldl put L (ask oth S2 u)) p
          rw [ac]
        | some r =>
          show World.mk _ _ _ _ = _
          by_cases c : σ L = r
          · simp only [E, if_true, c]
            show World.mk none (fun _ => H) (List.foldl put L (acts 1 (fun _ => H) u [(.hand 0, .here), (.here, .hand 0)])) (p+1) = World.mk none (fun _ => H) (both oth H u L) (p+1)
            rw [ac2]; rfl
          · simp only [E, if_true, if_neg c]; rfl
/-- the mind E is told nothing about the things at hand, and its moves are plain -/
theorem E_blind (t : Option Bool) (q : Option Bool) (c c' : Ch) (h h' : List Ch) : (E t).next q c h = (E t).next q c' h' ∧ ∃ v : News.Mv, ((E t).next q c h).2.2.2 = v.go := by
  refine ⟨rfl, ?_⟩; cases t with
  | none => exact ⟨.stay, rfl⟩
  | some b => cases q with
    | none => exact ⟨.stay, rfl⟩
    | some r => by_cases e : b = r <;> simp only [E, e, if_true, if_false]; exact ⟨.on, rfl⟩; exact ⟨.front, rfl⟩
/-- **Less than the note asks for.** One mark, one hand, three states, plain moves. The mind is NOT told the meanings of the things at hand (`E_blind`). It is told one yes or no, "is x other to the whole?" (or the same with y), and only at the moments T, however rare, as long as they never end. Nothing is left out, each thing is made once, and nothing else is made. -/
theorem blind_and_rare (p : Ch) (hp : p = (true, false) ∨ p = (false, true)) (T : Nat → Bool) (inf : ∀ n, ∃ m, n ≤ m ∧ T m = true) :
    (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (runT 1 (pw p) T none E n).list) ∧ ∀ n, (runT 1 (pw p) T none E n).list.Nodup ∧ ∀ x, x ∈ (runT 1 (pw p) T none E n).list → XY x ∧ Allowed mean2 B2 x := by
  obtain ⟨a, b⟩ := machine ok2 Finite.X (pw p) (flips_xy p hp) T inf
  exact ⟨fun x h1 h2 => (a x ((al_iff x).mpr ⟨h1, h2⟩)).imp (fun n h => by rw [runT_go]; exact h), fun n => by rw [runT_go]; exact ⟨(b n).1, fun x h => (al_iff x).mp ((b n).2 x h)⟩⟩
/-- the case T = always, in the note's own terms (`News.runS`) -/
theorem blind : (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (News.runS 1 xw none (fun b => E (some b)) n).list) ∧ ∀ n, (News.runS 1 xw none (fun b => E (some b)) n).list.Nodup ∧ ∀ x, x ∈ (News.runS 1 xw none (fun b => E (some b)) n).list → XY x ∧ Allowed mean2 B2 x := by
  have e : ∀ n, News.runS 1 xw none (fun b => E (some b)) n = runT 1 (pw (true, false)) (fun _ => true) none E n := by
    intro n; induction n with
    | zero => rfl
    | succ n ih => show tick 1 (E (some (xw (News.runS 1 xw none (fun b => E (some b)) n).list))) _ = _; rw [ih]; rfl
  obtain ⟨a, b⟩ := blind_and_rare (true, false) (.inl rfl) (fun _ => true) (fun n => ⟨n, Nat.le_refl _, rfl⟩)
  exact ⟨fun x h1 h2 => (a x h1 h2).imp (fun n h => by rw [e]; exact h), fun n => by rw [e]; exact b n⟩
/-- **How often: exactly the endless schedules.** Some finite mind (any number of hands, any moves) that is told "x with the whole" at the moments T leaves nothing out, if and only if T never ends. So "only the first change", or any finite number of tellings, is not enough, and there is no least schedule: any endless part of a good one is good. -/
theorem exactly_when (T : Nat → Bool) : (∃ (Q : Type) (l : List Q) (_ : ∀ q, q ∈ l) (m : Nat) (q0 : Q) (M : Option Bool → Mind Q), ∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (runT m xw T q0 M n).list) ↔ ∀ n, ∃ m, n ≤ m ∧ T m = true := by
  constructor
  · rintro ⟨Q, l, fin, m, q0, M, all⟩ n
    apply Classical.byContradiction; intro no
    obtain ⟨x, a, b, h⟩ := News.news_at_rest_misses l fin m M (fun n => if T n then some (xw (runT m xw T q0 M n).list) else none) (runT m xw T q0 M) (fun n => rfl) (by show [Finite.X, Finite.Y].Nodup; decide) n none
      (fun k hk => by
        have : T k = false := by cases c : T k with | false => rfl | true => exact absurd ⟨k, hk, c⟩ no
        show (if T k = true then _ else _) = _; rw [this]; rfl)
    obtain ⟨n, h'⟩ := all x a b; exact h n h'
  · intro inf
    exact ⟨Option Bool, [none, some false, some true], fun q => by cases q with | none => simp | some b => cases b <;> simp, 1, none, E, (blind_and_rare (true, false) (.inl rfl) T inf).1⟩
/-! ## 3. News that a finite mind could foretell is no news -/
/-- What is told, s = ρ r, never needs to come to rest. But if r has finitely many values and its next value follows from r and from what the mind sees (its state, the meanings at hand), then something allowed is never made. With r at rest this is `News.news_at_rest_misses`. -/
theorem foretold_misses {Q R S : Type} (l : List Q) (fin : ∀ q, q ∈ l) (lr : List R) (finr : ∀ r, r ∈ lr) (m : Nat) (M : S → Mind Q) (ρ : R → S) (g : R → Q → Ch → List Ch → R) (w : Nat → World Q) (r : Nat → R)
    (st : ∀ n, w (n+1) = tick m (M (ρ (r n))) (w n)) (nd0 : (w 0).list.Nodup) (fore : ∀ n u, (w n).list[(w n).place]? = some u → r (n+1) = g (r n) (w n).q (mean2 u) (told m (w n).hand)) :
    ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ (w n).list := by
  by_cases off : ∃ n0, (w n0).list[(w n0).place]? = none
  · obtain ⟨n0, h0⟩ := off
    have rest : ∀ N : Mind Q, tick m N (w n0) = w n0 := fun N => by unfold tick; rw [h0]
    have same : ∀ k, w (n0+k) = w n0 := by
      intro k; induction k with
      | zero => rfl
      | succ k ih => rw [← Nat.add_assoc, st, ih]; exact rest _
    refine News.news_at_rest_misses l fin m M (fun n => if n < n0 then ρ (r n) else ρ (r n0)) w (fun n => ?_) nd0 n0 (ρ (r n0)) (fun n hn => if_neg (Nat.not_lt_of_le hn))
    show w (n+1) = tick m (M (if n < n0 then _ else _)) (w n)
    by_cases c : n < n0
    · rw [if_pos c]; exact st n
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_lt c); rw [Nat.add_assoc, same, same, rest]
  · let M' : Mind (Q × R) := ⟨((M (ρ (r 0))).start, r 0), fun c u h => (((M (ρ c.2)).next c.1 u h).1, g c.2 c.1 u h) |>.casesOn (fun a b => ((a, b), ((M (ρ c.2)).next c.1 u h).2))⟩
    obtain ⟨x, a, b, h⟩ := News.from_any (l.flatMap (fun q => lr.map (fun r => (q, r)))) (fun c => List.mem_flatMap.mpr ⟨c.1, fin _, List.mem_map.mpr ⟨c.2, finr _, rfl⟩⟩) m M'
      (fun n => ⟨((w n).q, r n), (w n).hand, (w n).list, (w n).place⟩) (fun n => by
        cases e : (w n).list[(w n).place]? with
        | none => exact absurd ⟨n, e⟩ off
        | some u =>
          have a := st n; have b := fore n u e; unfold tick at a ⊢; rw [e] at a; simp only [e]; rw [a, b]) nd0
    exact ⟨x, a, b, h⟩
/-- **A beat does not help.** News that goes round for ever (now yes, now no, ...) never comes to rest, and still something is left out. -/
theorem beat_misses {Q S : Type} (l : List Q) (fin : ∀ q, q ∈ l) (m : Nat) (M : S → Mind Q) (N : Nat) (s : Nat → S) (round : ∀ n, s (n+(N+1)) = s n) (w : Nat → World Q)
    (st : ∀ n, w (n+1) = tick m (M (s n)) (w n)) (nd0 : (w 0).list.Nodup) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ (w n).list := by
  have back : ∀ n, s n = s (n % (N+1)) := by
    intro n; induction n using Nat.strongRecOn with
    | ind n ih =>
      by_cases c : n < N+1
      · rw [Nat.mod_eq_of_lt c]
      · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_lt c)
        rw [Nat.add_comm (N+1) d, round, Nat.add_mod_right]; exact ih d (by omega)
  refine foretold_misses l fin ((List.range (N+1)).filterMap (fun i => if h : i < N+1 then some (⟨i, h⟩ : Fin (N+1)) else none)) (fun r => List.mem_filterMap.mpr ⟨r.1, List.mem_range.mpr r.2, dif_pos r.2⟩) m M (fun i => s i.1)
    (fun i _ _ _ => ⟨(i.1+1) % (N+1), Nat.mod_lt _ (Nat.succ_pos _)⟩) w (fun n => ⟨n % (N+1), Nat.mod_lt _ (Nat.succ_pos _)⟩) (fun n => by rw [st, back]) nd0 (fun n u _ => ?_)
  apply Fin.ext; show (n+1) % (N+1) = (n % (N+1) + 1) % (N+1); rw [Nat.mod_add_mod]
/-! ## 4. In F15's order: below a yes or no there is nothing; and there is no least -/
/-- told always the same: something is left out -/
theorem constant_misses {Q S : Type} (l : List Q) (fin : ∀ q, q ∈ l) (m : Nat) (q0 : Q) (τ : List Item → S) (c : S) (h : ∀ L, τ L = c) (M : S → Mind Q) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ (News.runS m τ q0 M n).list :=
  News.news_at_rest_misses l fin m M (fun n => τ (News.runS m τ q0 M n).list) _ (fun _ => rfl) (by show [Finite.X, Finite.Y].Nodup; decide) 0 c (fun _ _ => h _)
/-- **Nothing that says strictly less than a yes or no will do** (less in F15's sense: τ can be read off σ, and σ cannot be read off τ) -/
theorem nothing_less {Q S : Type} (l : List Q) (fin : ∀ q, q ∈ l) (m : Nat) (q0 : Q) (σ : List Item → Bool) (τ : List Item → S) (f : Bool → S) (less : ∀ L, τ L = f (σ L)) (M : S → Mind Q)
    (all : ∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (News.runS m τ q0 M n).list) : ∀ L L', τ L = τ L' → σ L = σ L' := by
  intro L L' e; apply Classical.byContradiction; intro ne
  have ff : f true = f false := by
    rw [less, less] at e; cases a : σ L <;> cases b : σ L' <;> rw [a, b] at e ne
    · exact absurd rfl ne
    · exact e.symm
    · exact e
    · exact absurd rfl ne
  obtain ⟨x, a, b, h⟩ := constant_misses l fin m q0 τ (f false) (fun L => by rw [less]; cases σ L; rfl; exact ff) M
  obtain ⟨n, h'⟩ := all x a b; exact h n h'
def xy : Item := .made Finite.X Finite.Y
def yx : Item := .made Finite.Y Finite.X
/-- **There is no least.** "x with the whole" is enough and "y with the whole" is enough (`blind_and_rare`). What can be read off both of them is nothing, and that is not enough. -/
theorem no_least {Q S : Type} (l : List Q) (fin : ∀ q, q ∈ l) (m : Nat) (q0 : Q) (τ : List Item → S) (f g : Bool → S) (hx : ∀ L, τ L = f (pw (true, false) L)) (hy : ∀ L, τ L = g (pw (false, true) L)) (M : S → Mind Q) :
    ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ (News.runS m τ q0 M n).list := by
  have a0 : f true = g true := (hx [Finite.X, Finite.Y]).symm.trans (hy [Finite.X, Finite.Y])
  have a2 : f false = g true := (hx [Finite.X, Finite.Y, xy, .made Finite.Y xy]).symm.trans (hy [Finite.X, Finite.Y, xy, .made Finite.Y xy])
  exact constant_misses l fin m q0 τ (f false) (fun L => by rw [hx]; cases pw (true, false) L; rfl; exact a0.trans a2.symm) M
/-! ## 5. What a state must know if it shows "x with the whole" -/
theorem xw_new (S : List Item) (w : Item) (n : w ∉ S) (o : oth Finite.X w = true) : xw (Which.put S w) ≠ xw S := by
  unfold Which.put xw; rw [if_neg n, whole_snoc]; revert o; show B2 (true, false) (mean2 w) = true → _
  generalize mean2 w = p; generalize whole S = q; obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := q; cases a <;> cases b <;> cases c <;> cases d <;> decide
/-- **A state that shows "x with the whole" knows every thing that is other to x, and how it was made.** (`Which.odd_knows_all` is about "odd or even", not about this comparison.) -/
theorem xw_state_knows {R : Type} (r : List Item → R) (st : Which.IsState r) (sees : ∀ S S', Which.World S → Which.World S' → r S = r S' → xw S = xw S') {S S' : List Item} (h : Which.World S) (h' : Which.World S') (e : r S = r S') :
    ∀ w, oth Finite.X w = true → (w ∈ S ↔ w ∈ S') := by
  have K : ∀ w, ∀ S S', Which.World S → Which.World S' → r S = r S' → w ∈ S → (oth Finite.X w = true → w ∈ S') ∧ ∃ T, Which.World T ∧ r S = r T ∧ (∀ v, v ∈ S' → v ∈ T) ∧ w ∈ T ∧ ∀ v, v ∈ T → v ∈ S' ∨ oth Finite.X v = false := by
    intro w; induction w with
    | start i =>
      intro S S' h h' e k; have k' := Which.has_start h' i (Which.only_two h i k)
      exact ⟨fun _ => k', S', h', e, fun _ => id, k', fun _ => .inl⟩
    | made u v iu iv =>
      intro S S' h h' e k; obtain ⟨a, b, o⟩ := Which.makers h u v k
      have pS : Which.put S (.made u v) = S := by unfold Which.put; rw [if_pos k]
      have first : oth Finite.X (.made u v) = true → Item.made u v ∈ S' := by
        intro ox
        obtain ⟨_, T1, t1, e1, _, u1, n1⟩ := iu S S' h h' e a
        obtain ⟨_, T2, t2, e2, s2, v2, n2⟩ := iv S T1 h t1 e1 b
        have q := st S T2 h t2 e2 u v a b (s2 u u1) v2 o
        rw [pS] at q
        have q := (sees _ _ h (.act u v t2 (s2 u u1) v2 o) q).symm.trans (sees _ _ h t2 e2)
        have k2 : Item.made u v ∈ T2 := Classical.byContradiction (fun n => xw_new T2 _ n ox q)
        rcases n2 _ k2 with k1 | k1
        · rcases n1 _ k1 with k0 | k0
          · exact k0
          · rw [ox] at k0; cases k0
        · rw [ox] at k1; cases k1
      refine ⟨first, ?_⟩
      cases ox : oth Finite.X (.made u v) with
      | true => exact ⟨S', h', e, fun _ => id, first ox, fun _ => .inl⟩
      | false =>
        have both : oth Finite.X u = true ∧ oth Finite.X v = true := by
          revert ox; revert o; show B2 (mean2 u) (mean2 v) = true → B2 (true, false) (add2 (mean2 u) (mean2 v)) = false → B2 (true, false) (mean2 u) = true ∧ B2 (true, false) (mean2 v) = true
          generalize mean2 u = p; generalize mean2 v = q; obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := q; cases a <;> cases b <;> cases c <;> cases d <;> decide
        have a' := (iu S S' h h' e a).1 both.1; have b' := (iv S S' h h' e b).1 both.2
        have q := st S S' h h' e u v a b a' b' o; rw [pS] at q
        refine ⟨_, .act u v h' a' b' o, q, fun x hx => (Which.mem_put _ _ _).mpr (.inl hx), (Which.mem_put _ _ _).mpr (.inr rfl), fun x hx => ?_⟩
        rcases (Which.mem_put _ _ _).mp hx with hx | hx
        · exact .inl hx
        · subst hx; exact .inr ox
  exact fun w o => ⟨fun k => (K w S S' h h' e k).1 o, fun k => (K w S' S h' h e.symm k).1 o⟩
/-- the things other to x -/
def others (S : List Item) (w : Item) : Prop := w ∈ S ∧ oth Finite.X w = true
theorem others_state : Which.IsState others := fun S S' _ _ h u v _ _ _ _ _ => by
  funext w; apply propext; have t := fun w => iff_of_eq (congrFun h w); unfold others at *
  constructor
  · rintro ⟨a, b⟩; refine ⟨(Which.mem_put _ _ _).mpr (((Which.mem_put _ _ _).mp a).imp (fun a => ((t w).mp ⟨a, b⟩).1) id), b⟩
  · rintro ⟨a, b⟩; refine ⟨(Which.mem_put _ _ _).mpr (((Which.mem_put _ _ _).mp a).imp (fun a => ((t w).mpr ⟨a, b⟩).1) id), b⟩
theorem world_nodup {S : List Item} (h : Which.World S) : S.Nodup := by
  induction h with
  | start => decide
  | act u v _ _ _ _ ih =>
    unfold Which.put; split
    · exact ih
    · next c => exact List.pairwise_append.mpr ⟨ih, List.nodup_cons.mpr ⟨List.not_mem_nil _, List.nodup_nil⟩, fun x hx y hy q => c (by rw [← List.mem_singleton.mp hy, ← q]; exact hx)⟩
/-- it shows the comparison: so it is the least state that does. The rest of the record (the things that mean x) may be forgotten: `others_is_less` -/
theorem others_show (S S' : List Item) (h : Which.World S) (h' : Which.World S') (e : others S = others S') : xw S = xw S' := by
  have par : ∀ L, xw L = ((L.filter (fun w => oth Finite.X w)).length % 2 == 1) := fun L => by
    rw [← List.countP_eq_length_filter]; exact Whole.whole_is_parity Finite.X L
  have le : ∀ {S S' : List Item}, Which.World S → others S = others S' → (S.filter (fun w => oth Finite.X w)).length ≤ (S'.filter (fun w => oth Finite.X w)).length := fun {S S'} h e =>
    Finite.fits _ _ ((world_nodup h).sublist (List.filter_sublist _)) (fun x hx => by
      obtain ⟨a, b⟩ := List.mem_filter.mp hx; obtain ⟨c, d⟩ := (iff_of_eq (congrFun e x)).mp ⟨a, b⟩; exact List.mem_filter.mpr ⟨c, d⟩)
  rw [par, par, Nat.le_antisymm (le h e) (le h' e.symm)]
theorem w3 : Which.World [Finite.X, Finite.Y, xy] := .act Finite.X Finite.Y .start (by decide) (by decide) rfl
theorem others_is_less : ∃ S S', Which.World S ∧ Which.World S' ∧ others S = others S' ∧ ¬ ∀ w, w ∈ S ↔ w ∈ S' := by
  refine ⟨[Finite.X, Finite.Y, xy], [Finite.X, Finite.Y, xy, .made Finite.Y xy], w3, .act Finite.Y xy w3 (by decide) (by decide) rfl, ?_, fun h => absurd ((h (.made Finite.Y xy)).mpr (by decide)) (by decide)⟩
  funext w; apply propext; unfold others; constructor
  · rintro ⟨a, b⟩; exact ⟨(List.mem_append.mpr (.inl a) : w ∈ [Finite.X, Finite.Y, xy] ++ [Item.made Finite.Y xy]), b⟩
  · rintro ⟨a, b⟩
    have a : w ∈ [Finite.X, Finite.Y, xy] ++ [Item.made Finite.Y xy] := a
    rcases List.mem_append.mp a with a | a
    · exact ⟨a, b⟩
    · rw [List.mem_singleton.mp a] at b; exact absurd b (by decide)
/-! ## 6. "Which" and "x with the whole" say different things -/
/-- the same meanings are present, all of them; and the comparison differs: it reads how many, mod 2, and so how many derivations there are -/
theorem which_not_xw : Which.which [Finite.X, Finite.Y, xy] = Which.which [Finite.X, Finite.Y, xy, yx] ∧ xw [Finite.X, Finite.Y, xy] ≠ xw [Finite.X, Finite.Y, xy, yx] := by
  refine ⟨?_, by decide⟩; funext m; apply propext; constructor
  · rintro ⟨w, h, e⟩; exact ⟨w, (List.mem_append.mpr (.inl h) : w ∈ [Finite.X, Finite.Y, xy] ++ [yx]), e⟩
  · rintro ⟨w, h, e⟩; have h : w ∈ [Finite.X, Finite.Y, xy] ++ [yx] := h
    rcases List.mem_append.mp h with h | h
    · exact ⟨w, h, e⟩
    · rw [List.mem_singleton.mp h] at e; exact ⟨xy, by decide, e⟩
/-- the whole means the same; and in the second something means x + y, in the first nothing does. So the whole does not say which meanings are present -/
theorem xw_not_which : whole [Finite.X, Finite.Y] = whole [Finite.X, Finite.Y, xy, yx] ∧ ¬ Which.which [Finite.X, Finite.Y] (true, true) ∧ Which.which [Finite.X, Finite.Y, xy, yx] (true, true) := by
  refine ⟨by decide, ?_, xy, by decide, by decide⟩
  rintro ⟨w, h, e⟩; have h : w = Finite.X ∨ w = Finite.Y := by simpa using h
  rcases h with q | q <;> subst q <;> revert e <;> decide
/-- the whole can mean nothing at all (0), which no thing that is present ever means: the whole is a query, not one of the things -/
theorem whole_can_be_zero : whole [Finite.X, Finite.Y, xy] = (false, false) ∧ ∀ u, Allowed mean2 B2 u → mean2 u ≠ (false, false) := ⟨by decide, News.not_zero⟩
/-- the meaning of the whole does not depend on the order of the list -/
theorem whole_no_order {L L' : List Item} (h : L.Perm L') : whole L = whole L' := by
  have go : ∀ {L L' : List Item}, L.Perm L' → ∀ c, L.foldl (fun c w => add2 c (mean2 w)) c = L'.foldl (fun c w => add2 c (mean2 w)) c := by
    intro L L' h; induction h with
    | nil => exact fun _ => rfl
    | cons a _ ih => exact fun c => ih _
    | swap a b L =>
      intro c; show L.foldl _ (add2 (add2 c (mean2 b)) (mean2 a)) = L.foldl _ (add2 (add2 c (mean2 a)) (mean2 b))
      rw [show add2 (add2 c (mean2 b)) (mean2 a) = add2 (add2 c (mean2 a)) (mean2 b) from by
        generalize mean2 a = p; generalize mean2 b = q; obtain ⟨a, b⟩ := p; obtain ⟨d, e⟩ := q; obtain ⟨f, g⟩ := c
        cases a <;> cases b <;> cases d <;> cases e <;> cases f <;> cases g <;> rfl]
    | trans _ _ i1 i2 => exact fun c => (i1 c).trans (i2 c)
  exact go h _
/-- **One comparison does not always see that something new was made**: y with [x, y] makes a new thing that means x, and "x with the whole" is the same before and after -/
theorem can_miss_news : Item.made Finite.Y xy ∉ [Finite.X, Finite.Y, xy] ∧ oth Finite.Y xy = true ∧ xw (put [Finite.X, Finite.Y, xy] (.made Finite.Y xy)) = xw [Finite.X, Finite.Y, xy] := by decide
/-- "which" is not the least view there is: showing nothing is a state too, and less -/
theorem nothing_is_state : Which.IsState (fun _ => ()) := fun _ _ _ _ _ _ _ _ _ _ _ _ => rfl
#print axioms machine
#print axioms blind_and_rare
#print axioms E_blind
#print axioms blind
#print axioms exactly_when
#print axioms foretold_misses
#print axioms beat_misses
#print axioms nothing_less
#print axioms no_least
#print axioms xw_state_knows
#print axioms others_state
#print axioms others_show
#print axioms others_is_less
#print axioms which_not_xw
#print axioms xw_not_which
#print axioms whole_no_order
#print axioms can_miss_news
/-! ## 7. No name is needed: "is anything other to the whole?" -/
def sum (c : Ch) (L : List Item) : Ch := L.foldl (fun c w => add2 c (mean2 w)) c
theorem sum_perm {L L' : List Item} (h : L.Perm L') : ∀ c, sum c L = sum c L' := by
  induction h with
  | nil => exact fun _ => rfl
  | cons a _ ih => exact fun c => ih _
  | swap a b L =>
    intro c; show sum (add2 (add2 c (mean2 b)) (mean2 a)) L = sum (add2 (add2 c (mean2 a)) (mean2 b)) L
    rw [show add2 (add2 c (mean2 b)) (mean2 a) = add2 (add2 c (mean2 a)) (mean2 b) from by
      generalize mean2 a = p; generalize mean2 b = q; obtain ⟨a, b⟩ := p; obtain ⟨d, e⟩ := q; obtain ⟨f, g⟩ := c
      cases a <;> cases b <;> cases d <;> cases e <;> cases f <;> cases g <;> rfl]
  | trans _ _ i1 i2 => exact fun c => (i1 c).trans (i2 c)
/-- things that come in twos, [a, b] with [b, a], add up to nothing -/
theorem twos_cancel : ∀ (n : Nat) (M : List Item), M.length ≤ n → M.Nodup → (∀ w, w ∈ M → ∃ a b, w = .made a b ∧ a ≠ b ∧ Item.made b a ∈ M) → ∀ c, sum c M = c
  | _, [], _, _, _, _ => rfl
  | 0, _ :: _, h, _, _, _ => absurd h (Nat.not_succ_le_zero _)
  | n+1, w :: M, len, nd, cl, c => by
      have nd := List.nodup_cons.mp nd
      obtain ⟨a, b, e, ne, h⟩ := cl w (List.mem_cons_self _ _); subst e
      have h : Item.made b a ∈ M := (List.mem_cons.mp h).elim (fun q => absurd (by injection q) ne) id
      have pm := List.perm_cons_erase h
      have nd' := (List.nodup_cons.mp (pm.nodup_iff.mp nd.2))
      have l := pm.length_eq
      show sum (add2 c (mean2 (.made a b))) M = c
      rw [sum_perm pm]; show sum (add2 (add2 c (add2 (mean2 a) (mean2 b))) (add2 (mean2 b) (mean2 a))) _ = c
      rw [show add2 (add2 c (add2 (mean2 a) (mean2 b))) (add2 (mean2 b) (mean2 a)) = c from by
        generalize mean2 a = p; generalize mean2 b = q; obtain ⟨a, b⟩ := p; obtain ⟨d, e⟩ := q; obtain ⟨f, g⟩ := c
        cases a <;> cases b <;> cases d <;> cases e <;> cases f <;> cases g <;> rfl]
      refine twos_cancel n _ (by simp at len l; omega) nd'.2 (fun x hx => ?_) c
      have xM : x ∈ M := pm.mem_iff.mpr (List.mem_cons_of_mem _ hx)
      obtain ⟨a', b', e, ne', h'⟩ := cl x (List.mem_cons_of_mem _ xM); subst e
      refine ⟨a', b', rfl, ne', ?_⟩
      rcases List.mem_cons.mp h' with q | q
      · cases q; exact absurd hx nd'.1
      · rcases List.mem_cons.mp (pm.mem_iff.mp q) with q | q
        · cases q; exact absurd xM nd.1
        · exact q
/-- at the moments when the machine asks about a thing it never held, the whole means x + y or nothing at all -/
theorem whole_two (k : Nat) (H : Item) (L : List Item) (g : Good S2 oth S2 k H L k) : whole L = (true, true) ∨ whole L = (false, false) := by
  obtain ⟨M, e⟩ := g.pre
  have nd := g.nd; rw [e] at nd; have nd := List.pairwise_append.mp nd
  have el : ∀ i w, i < 2 → L[i]? = some w → w ∈ S2 := fun i w hi h => by rw [e] at h; exact List.mem_of_getElem? (unapp (L := S2) (M := M) (by exact hi) h)
  have made : ∀ w, w ∈ M → ∃ a b, w = .made a b ∧ w ∈ L := fun w hw => by
    have wL : w ∈ L := by rw [e]; exact List.mem_append.mpr (.inr hw)
    cases w with
    | start i => have q : Item.start i ∈ S2 := g.al _ wL; exact absurd rfl (nd.2.2 _ q _ hw)
    | made a b => exact ⟨a, b, rfl, wL⟩
  have W : whole L = sum (true, true) M := by rw [e]; unfold whole sum; rw [List.foldl_append]; rfl
  have self : ∀ a, oth a a = false := fun a => by unfold oth; generalize mean2 a = p; obtain ⟨a, b⟩ := p; cases a <;> cases b <;> rfl
  have symm : ∀ a b, oth a b = true → oth b a = true := fun a b => by unfold oth; generalize mean2 a = p; generalize mean2 b = q; obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := q; cases a <;> cases b <;> cases c <;> cases d <;> decide
  rcases (by omega : k = 0 ∨ k = 1 ∨ 2 ≤ k) with c | c | c
  · subst c; cases M with
    | nil => exact .inl W
    | cons w M => obtain ⟨a, b, q, h⟩ := made w (List.mem_cons_self _ _); subst q; obtain ⟨j, hj, _⟩ := g.right a b h; omega
  · subst c
    have only : ∀ w, w ∈ M → w = yx := fun w hw => by
      obtain ⟨a, b, q, h⟩ := made w hw; subst q
      have x0 : L[0]? = some Finite.X := by rw [e]; rfl
      obtain ⟨j, hj, eb⟩ := g.right a b h; have : j = 0 := by omega
      subst this; rw [x0] at eb; cases eb
      have al := (g.al _ h).2.2
      have ha : a ∈ S2 := (g.left _ _ h).elim id (fun ⟨i, hi, ea⟩ => el i a (by omega) ea)
      have ha : a = Finite.X ∨ a = Finite.Y := by simpa [S2] using ha
      rcases ha with q | q <;> subst q
      · rw [self] at al; cases al
      · rfl
    cases M with
    | nil => exact .inl W
    | cons w M =>
      cases M with
      | nil => rw [only w (List.mem_cons_self _ _)] at W; exact .inr W
      | cons v M =>
        have := only w (List.mem_cons_self _ _); have q := only v (List.mem_cons_of_mem _ (List.mem_cons_self _ _)); subst this; subst q
        exact absurd (List.mem_cons_self _ _) (List.nodup_cons.mp nd.2.1).1
  · refine .inl ?_; rw [W]
    refine twos_cancel M.length M (Nat.le_refl _) nd.2.1 (fun w hw => ?_) _
    obtain ⟨a, b, q, h⟩ := made w hw; subst q
    have o1 := (g.al _ h).2.2
    refine ⟨a, b, rfl, (fun q => by subst q; rw [self] at o1; cases o1), ?_⟩
    obtain ⟨j, hj, eb⟩ := g.right a b h
    obtain ⟨i, hi, ea⟩ : ∃ i, i < k ∧ L[i]? = some a := (g.left a b h).elim (fun q => by
      have q : a = Finite.X ∨ a = Finite.Y := by simpa [S2] using q
      rcases q with q | q <;> subst q
      · exact ⟨0, by omega, by rw [e]; rfl⟩
      · exact ⟨1, by omega, by rw [e]; exact app (L := S2) (M := M) rfl⟩) id
    have there : Item.made b a ∈ L := by
      have o2 := symm a b o1; have hH := g.hand (by omega)
      by_cases c1 : j = k-1
      · subst c1; rw [hH] at eb; cases eb; exact (g.walk i a hi ea).1 o2
      · by_cases c2 : i = k-1
        · subst c2; rw [hH] at ea; cases ea; exact (g.walk j b hj eb).2 o2
        · exact g.done j i b a (by omega) (by omega) eb ea o2
    rw [e] at there; rcases List.mem_append.mp there with q | q
    · obtain ⟨_, q⟩ := ok2.st0 _ q; cases q
    · exact q
/-- is anything at all other to the whole? -/
def any (L : List Item) : Bool := !(whole L == (false, false))
theorem any_is (L : List Item) : any L = true ↔ ∃ p : Ch, B2 p (whole L) = true := by
  unfold any; generalize whole L = W; obtain ⟨a, b⟩ := W
  cases a <;> cases b
  · exact ⟨(fun h => by cases h), fun ⟨p, h⟩ => by obtain ⟨c, d⟩ := p; cases c <;> cases d <;> cases h⟩
  · exact ⟨fun _ => ⟨(true, false), rfl⟩, fun _ => rfl⟩
  · exact ⟨fun _ => ⟨(false, true), rfl⟩, fun _ => rfl⟩
  · exact ⟨fun _ => ⟨(true, false), rfl⟩, fun _ => rfl⟩
/-- **The same blind mind, told only "is anything other to the whole?", as rarely as you like.** What it is told does not name x or y. -/
theorem no_name_needed (T : Nat → Bool) (inf : ∀ n, ∃ m, n ≤ m ∧ T m = true) :
    (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (runT 1 any T none E n).list) ∧ ∀ n, (runT 1 any T none E n).list.Nodup ∧ ∀ x, x ∈ (runT 1 any T none E n).list → XY x ∧ Allowed mean2 B2 x := by
  have fl : Flips S2 oth S2 any := by
    intro k H L u g hu; unfold any; rw [whole_ask L u (g.al u (List.mem_of_getElem? hu))]
    rcases whole_two k H L g with q | q <;> rw [q] <;> decide
  obtain ⟨a, b⟩ := machine ok2 Finite.X any fl T inf
  exact ⟨fun x h1 h2 => (a x ((al_iff x).mpr ⟨h1, h2⟩)).imp (fun n h => by rw [runT_go]; exact h), fun n => by rw [runT_go]; exact ⟨(b n).1, fun x h => (al_iff x).mp ((b n).2 x h)⟩⟩
/-! ## 8. x + y in place of x: with [x, y] kept in a second hand -/
/-- Told "is x + y other to the whole?" and nothing else, a mind that can always point at x and at [x, y] leaves nothing out. So each of the three comparisons with the whole is enough. -/
theorem both_with_the_whole (T : Nat → Bool) (inf : ∀ n, ∃ m, n ≤ m ∧ T m = true) :
    (∀ x, Al S2 oth x → ∃ n, x ∈ (go S2 Finite.X oth [Finite.X, xy] (pw (true, true)) T n).L) ∧ ∀ n, (go S2 Finite.X oth [Finite.X, xy] (pw (true, true)) T n).L.Nodup ∧ ∀ x, x ∈ (go S2 Finite.X oth [Finite.X, xy] (pw (true, true)) T n).L → Al S2 oth x := by
  refine machine ⟨ok2.some0, ok2.nd0, ok2.st0, fun a h => ?_, by decide, fun u h => ?_⟩ Finite.X _ (fun k H L u g hu => ?_) T inf
  · have h : a = Finite.X ∨ a = xy := by simpa using h
    rcases h with e | e <;> subst e
    · exact ok2.al _ (by decide)
    · exact ⟨ok2.al _ (by decide), ok2.al _ (by decide), rfl⟩
  · have nz := al_nz h
    cases c : oth Finite.X u with
    | true => exact ⟨Finite.X, by decide, c⟩
    | false =>
      refine ⟨xy, by decide, ?_⟩; revert c nz; show _ → B2 (true, false) _ = false → B2 (true, true) _ = true
      generalize mean2 u = p; obtain ⟨a, b⟩ := p; cases a <;> cases b <;> decide
  · have nz := al_nz (g.al u (List.mem_of_getElem? hu))
    have e : ask oth [Finite.X, xy] u = (if B2 (true, false) (mean2 u) then [Item.made Finite.X u] else []) ++ (if B2 (true, true) (mean2 u) then [Item.made xy u] else []) := by
      unfold ask; rw [List.filter_cons, List.filter_cons]
      show List.map _ (if B2 (true, false) (mean2 u) = true then Finite.X :: (if B2 (true, true) (mean2 u) = true then _ else _) else (if B2 (true, true) (mean2 u) = true then _ else _)) = _
      split <;> split <;> rfl
    have f : ∀ M : List Item, whole (L ++ M) = M.foldl (fun c w => add2 c (mean2 w)) (whole L) := fun M => by unfold whole; rw [List.foldl_append]
    unfold pw; rw [f, e]
    have mx : mean2 (Item.made Finite.X u) = add2 (true, false) (mean2 u) := rfl
    have my : mean2 (Item.made xy u) = add2 (true, true) (mean2 u) := rfl
    generalize whole L = W at *; generalize mean2 u = p at *; obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := W; revert nz
    cases a <;> cases b <;> cases c <;> cases d <;> simp [B2, add2, mx, my]
/-! ## 9. Several pairs that are silent to each other: still ONE comparison -/
/-- a meaning now has one part for each pair -/
abbrev V := Nat → Ch
def vadd (u v : V) : V := fun i => add2 (u i) (v i)
/-- the comparison on r pairs: add up the comparisons of the parts -/
def Br : Nat → V → V → Bool | 0, _, _ => false | r+1, u, v => xor (B2 (u r) (v r)) (Br r u v)
def single (i : Nat) (c : Ch) : V := fun j => if j = i then c else (false, false)
/-- start things: 2i is the x of pair i, 2i+1 its y -/
def meanr : Item → V | .start j => single (j/2) (if j % 2 = 0 then (true, false) else (false, true)) | .made a b => vadd (meanr a) (meanr b)
def Sr (r : Nat) : List Item := (List.range (2*r)).map Item.start
def othr (r : Nat) (u v : Item) : Bool := Br r (meanr u) (meanr v)
/-- the meaning of the whole, over all pairs -/
def wholer (L : List Item) : V := L.foldl (fun c w => vadd c (meanr w)) (fun _ => (false, false))
/-- x_1 + x_2 + ... + x_r : one from each pair. A query (F4), not a thing that is made. -/
def allx : V := fun _ => (true, false)
def qw (r : Nat) (L : List Item) : Bool := Br r allx (wholer L)
theorem B2_add (a b c : Ch) : B2 a (add2 b c) = xor (B2 a b) (B2 a c) := by
  obtain ⟨a, a'⟩ := a; obtain ⟨b, b'⟩ := b; obtain ⟨c, c'⟩ := c; cases a <;> cases a' <;> cases b <;> cases b' <;> cases c <;> cases c' <;> rfl
theorem Br_add (u v w : V) : ∀ r, Br r u (vadd v w) = xor (Br r u v) (Br r u w)
  | 0 => rfl
  | r+1 => by
      show xor (B2 (u r) (add2 (v r) (w r))) (Br r u (vadd v w)) = xor (xor (B2 (u r) (v r)) (Br r u v)) (xor (B2 (u r) (w r)) (Br r u w))
      rw [B2_add, Br_add u v w r]; cases B2 (u r) (v r) <;> cases B2 (u r) (w r) <;> cases Br r u v <;> cases Br r u w <;> rfl
theorem Br_single (u : V) (i : Nat) (c : Ch) : ∀ r, Br r u (single i c) = if i < r then B2 (u i) c else false
  | 0 => by simp [Br]
  | r+1 => by
      show xor (B2 (u r) (single i c r)) (Br r u (single i c)) = _
      rw [Br_single u i c r]; unfold single
      have z : ∀ a : Ch, B2 a (false, false) = false := fun a => by obtain ⟨a, b⟩ := a; cases a <;> cases b <;> rfl
      by_cases e : r = i
      · subst e; rw [if_pos rfl, if_neg (Nat.lt_irrefl r), if_pos (Nat.lt_succ_self r)]; cases B2 (u r) c <;> rfl
      · rw [if_neg e, z, Bool.false_xor]; by_cases l : i < r
        · rw [if_pos l, if_pos (by omega)]
        · rw [if_neg l, if_neg (by omega)]
theorem single_add (i : Nat) (c d : Ch) : vadd (single i c) (single i d) = single i (add2 c d) := by
  funext j; unfold vadd single; split <;> rfl
/-- each allowed thing lives in one pair -/
theorem one_place (r : Nat) : ∀ u, Al (Sr r) (othr r) u → ∃ i c, i < r ∧ c ≠ (false, false) ∧ meanr u = single i c
  | .start j, h => by
      have h : Item.start j ∈ Sr r := h; obtain ⟨j', h, e⟩ := List.mem_map.mp h; cases e; have := List.mem_range.mp h
      exact ⟨j/2, _, by omega, by split <;> decide, rfl⟩
  | .made a b, h => by
      obtain ⟨i, c, hi, nc, ea⟩ := one_place r a h.1; obtain ⟨k, d, hk, nd, eb⟩ := one_place r b h.2.1
      have o := h.2.2; unfold othr at o; rw [ea, eb, Br_single, if_pos hk] at o
      have q : k = i := Classical.byContradiction (fun q => by
        unfold single at o; rw [if_neg q] at o; obtain ⟨d, d'⟩ := d; cases d <;> cases d' <;> cases o)
      subst q; refine ⟨k, add2 c d, hk, ?_, by show vadd (meanr a) (meanr b) = _; rw [ea, eb, single_add]⟩
      unfold single at o; rw [if_pos rfl] at o; revert o
      obtain ⟨c, c'⟩ := c; obtain ⟨d, d'⟩ := d; cases c <;> cases c' <;> cases d <;> cases d' <;> decide
theorem okr (r : Nat) (pos : 0 < r) : Ok (Sr r) (othr r) (Sr r) where
  some0 := by unfold Sr; rw [List.length_map, List.length_range]; omega
  nd0 := GoBack.nodup_map (fun a b ne e => ne (by injection e)) (List.nodup_range _)
  st0 := fun w h => by obtain ⟨i, _, e⟩ := List.mem_map.mp h; exact ⟨i, e.symm⟩
  al := fun a h => by obtain ⟨i, _, e⟩ := List.mem_map.mp h; subst e; exact h
  nd := GoBack.nodup_map (fun a b ne e => ne (by injection e)) (List.nodup_range _)
  partner := fun u h => by
    obtain ⟨i, c, hi, nc, e⟩ := one_place r u h
    have o : ∀ j, j / 2 = i → othr r (.start j) u = B2 (if j % 2 = 0 then (true, false) else (false, true)) c := fun j hj => by
      unfold othr; rw [e, Br_single, if_pos hi]; show B2 (single (j/2) _ i) c = _; unfold single; rw [if_pos hj.symm]
    cases q : B2 (true, false) c with
    | true => exact ⟨.start (2*i), List.mem_map.mpr ⟨_, List.mem_range.mpr (by omega), rfl⟩, by rw [o (2*i) (by omega), if_pos (by omega)]; exact q⟩
    | false =>
      refine ⟨.start (2*i+1), List.mem_map.mpr ⟨_, List.mem_range.mpr (by omega), rfl⟩, (o (2*i+1) (by omega)).trans ?_⟩
      rw [if_neg (by omega)]; revert q nc; obtain ⟨c, c'⟩ := c; cases c <;> cases c' <;> decide
/-- how a list of new things changes the one comparison -/
def turn (r : Nat) (b : Bool) (M : List Item) : Bool := M.foldl (fun b w => xor b (Br r allx (meanr w))) b
theorem qw_append (r : Nat) (L M : List Item) : qw r (L ++ M) = turn r (qw r L) M := by
  have go : ∀ (M : List Item) (c : V), Br r allx (M.foldl (fun c w => vadd c (meanr w)) c) = turn r (Br r allx c) M := by
    intro M; induction M with
    | nil => exact fun _ => rfl
    | cons w M ih => intro c; show Br r allx (M.foldl _ (vadd c (meanr w))) = turn r (xor (Br r allx c) (Br r allx (meanr w))) M; rw [ih, Br_add]
  unfold qw wholer; rw [List.foldl_append]; exact go M _
theorem flipsr (r : Nat) : Flips (Sr r) (othr r) (Sr r) (qw r) := by
  intro k H L u g hu
  obtain ⟨i, c, hi, nc, e⟩ := one_place r u (g.al u (List.mem_of_getElem? hu))
  have o : ∀ j, othr r (.start j) u = if j / 2 = i then B2 (if j % 2 = 0 then (true, false) else (false, true)) c else false := fun j => by
    unfold othr; rw [e, Br_single, if_pos hi]; show B2 (single (j/2) _ i) c = _; unfold single
    by_cases q : j / 2 = i
    · rw [if_pos q, if_pos q.symm]
    · rw [if_neg q, if_neg (fun h => q h.symm)]; obtain ⟨c, c'⟩ := c; cases c <;> cases c' <;> rfl
  have two : ∀ n, ask (othr r) ((List.range (2*(n+1))).map Item.start) u = ask (othr r) ((List.range (2*n)).map Item.start) u ++ ask (othr r) [.start (2*n), .start (2*n+1)] u := fun n => by
    rw [show 2*(n+1) = 2*n+1+1 by omega, List.range_succ, List.range_succ]; unfold ask; simp [List.filter_append]
  have cnt : ∀ n b, turn r b (ask (othr r) ((List.range (2*n)).map Item.start) u) = if i < n then !b else b := by
    intro n; induction n with
    | zero => intro b; rfl
    | succ n ih =>
      intro b; rw [two]; unfold turn at ih ⊢; rw [List.foldl_append, ih]
      by_cases q : n = i
      · subst q
        rw [if_neg (Nat.lt_irrefl n), if_pos (Nat.lt_succ_self n)]
        have o0 : othr r (.start (2*n)) u = B2 (true, false) c := by rw [o, if_pos (by omega), if_pos (by omega)]
        have o1 : othr r (.start (2*n+1)) u = B2 (false, true) c := by rw [o, if_pos (by omega), if_neg (by omega)]
        have m0 : Br r allx (meanr (.made (.start (2*n)) u)) = B2 (true, false) (add2 (true, false) c) := by
          show Br r allx (vadd (single (2*n/2) _) (meanr u)) = _
          rw [e, show 2*n/2 = n by omega, if_pos (by omega), single_add, Br_single, if_pos hi]; rfl
        have m1 : Br r allx (meanr (.made (.start (2*n+1)) u)) = B2 (true, false) (add2 (false, true) c) := by
          show Br r allx (vadd (single ((2*n+1)/2) _) (meanr u)) = _
          rw [e, show (2*n+1)/2 = n by omega, if_neg (by omega), single_add, Br_single, if_pos hi]; rfl
        unfold ask; rw [List.filter_cons, List.filter_cons, o0, o1]; revert nc m0 m1
        obtain ⟨c, c'⟩ := c; intro nc m0 m1
        cases c <;> cases c'
        · exact absurd rfl nc
        · show xor b (Br r allx (meanr (.made (.start (2*n)) u))) = _; rw [m0]; cases b <;> rfl
        · show xor b (Br r allx (meanr (.made (.start (2*n+1)) u))) = _; rw [m1]; cases b <;> rfl
        · show xor (xor b (Br r allx (meanr (.made (.start (2*n)) u)))) (Br r allx (meanr (.made (.start (2*n+1)) u))) = _; rw [m0, m1]; cases b <;> rfl
      · have o0 : othr r (.start (2*n)) u = false := by rw [o, if_neg (by omega)]
        have o1 : othr r (.start (2*n+1)) u = false := by rw [o, if_neg (by omega)]
        have : ask (othr r) [.start (2*n), .start (2*n+1)] u = [] := by unfold ask; rw [List.filter_cons, List.filter_cons, o0, o1]; rfl
        rw [this]; show (if i < n then !b else b) = _
        by_cases l : i < n
        · rw [if_pos l, if_pos (by omega)]
        · rw [if_neg l, if_neg (by omega)]
  rw [qw_append]; show turn r _ (ask (othr r) (Sr r) u) ≠ _; unfold Sr; rw [cnt r, if_pos hi]; cases qw r L <;> decide
/-- **r separate pairs, any r: one comparison with the whole is still enough**, if what is compared is one thing from each pair, taken together. Told that one yes or no and nothing else, as rarely as you like. -/
theorem many_pairs_one_comparison (r : Nat) (pos : 0 < r) (T : Nat → Bool) (inf : ∀ n, ∃ m, n ≤ m ∧ T m = true) :
    (∀ x, Al (Sr r) (othr r) x → ∃ n, x ∈ (go (Sr r) Finite.X (othr r) (Sr r) (qw r) T n).L) ∧ ∀ n, (go (Sr r) Finite.X (othr r) (Sr r) (qw r) T n).L.Nodup ∧ ∀ x, x ∈ (go (Sr r) Finite.X (othr r) (Sr r) (qw r) T n).L → Al (Sr r) (othr r) x :=
  machine (okr r pos) Finite.X (qw r) (flipsr r) T inf
#print axioms no_name_needed
#print axioms both_with_the_whole
#print axioms many_pairs_one_comparison
end Audit19
