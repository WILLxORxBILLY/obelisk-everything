/-
Blind.lean -- a mind told one yes or no about the whole, and nothing about the things at hand, leaves nothing out. Lean 4.15.0 core only. No `sorry`. Imports Whole and Which.
By the independent auditor of round 19: sections 1 to 4 of its Audit19.lean; only names were changed.
1. The machine, for any start and any comparison: told ONE yes or no and nothing else, as rarely as you like.   2. One pair; exactly the endless schedules do.
3. What is told must not be foretellable.   4. Nothing less than a yes or no; and there is no least.
-/
import Whole
import Which
namespace Blind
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
#print axioms E_blind
#print axioms blind_and_rare
#print axioms blind
#print axioms exactly_when
#print axioms foretold_misses
#print axioms beat_misses
#print axioms nothing_less
#print axioms no_least
end Blind
