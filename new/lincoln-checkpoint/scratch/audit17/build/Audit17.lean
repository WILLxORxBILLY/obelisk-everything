/-
Audit17.lean -- the auditor's own statements about MARK.md. Lean 4.15.0 core only. No `sorry`. Imports One (build order Finite, Past, One, Audit17).
1. list_once_misses, things_view_misses: if the list holds each thing once, any fixed number of forward marks and of hands leaves something out, even if acts may be repeated.
2. hand_and_back: one mark that may go back to the front, one hand, one question ("the same thing?"): everything, each once.
3. marks_once: the two marks of Past.lean make nothing twice, at every moment.
4. reach_needed, mark_falls_behind, one_act_a_tick: no mark, or marks near the end, never do; so the mark falls behind without a bound.
5. two_hands_no_free_start: x and y have to be at hand at every moment; otherwise even two hands fail.
6. once_each_is_met: the hypotheses of One.once_each_misses are met by an endless run.
7. all_at_once: with all allowed pairs acting at once no mark, hand or mind is needed.
-/
import One
namespace Audit17
open Finite (Item Allowed T root things leaves Cut lf fits)
open Past (mean2 B2 add2 XY kept pairs oth)
/-! ## 1. If the list holds each thing once, marks that only go forward are not enough -/
/-- what can be pointed at: a start thing, a thing in a hand, a thing at one of the K marks -/
def Avail (K : Nat) (L H : List Item) (g : Nat → Nat) (w : Item) : Prop := (∃ i, i < 2 ∧ w = .start i) ∨ w ∈ H ∨ ∃ k, k < K ∧ L[g k]? = some w
/-- that, or made of two such things -/
def Now (K : Nat) (L H : List Item) (g : Nat → Nat) (w : Item) : Prop := Avail K L H g w ∨ ∃ u v, Avail K L H g u ∧ Avail K L H g v ∧ w = .made u v
theorem settle (g : Nat → Nat) (fwd : ∀ n, g n ≤ g (n+1)) : ∃ c, ∀ p, p ≠ c → ∃ T, ∀ n, T ≤ n → g n ≠ p := by
  have mono : ∀ a k, g a ≤ g (a + k) := by intro a k; induction k with | zero => exact Nat.le_refl _ | succ k ih => exact Nat.le_trans ih (fwd _)
  have alt : ∀ p, (∃ T, ∀ n, T ≤ n → g n ≠ p) ∨ ∃ T, ∀ n, T ≤ n → g n = p := by
    intro p; by_cases h : ∃ n, p < g n
    · obtain ⟨a, h⟩ := h; refine .inl ⟨a, fun n hn => ?_⟩; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn; have := mono a k; omega
    · have h : ∀ n, g n ≤ p := fun n => Nat.le_of_not_lt (fun c => h ⟨n, c⟩)
      by_cases q : ∃ n, g n = p
      · obtain ⟨a, q⟩ := q; refine .inr ⟨a, fun n hn => ?_⟩; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn; have := mono a k; have := h (a + k); omega
      · exact .inl ⟨0, fun n _ e => q ⟨n, e⟩⟩
  by_cases h : ∃ c T, ∀ n, T ≤ n → g n = c
  · obtain ⟨c, T, h⟩ := h
    exact ⟨c, fun p hp => (alt p).elim id (fun ⟨T', h'⟩ => absurd ((h' (max T T') (Nat.le_max_right _ _)).symm.trans (h _ (Nat.le_max_left _ _))) hp)⟩
  · exact ⟨0, fun p _ => (alt p).elim id (fun ⟨T, h'⟩ => absurd ⟨p, T, h'⟩ h)⟩
theorem trees_apart {h i j : Nat} {x : Item} (a : x ∈ things (T h 0 i)) (b : x ∈ things (T h 0 j)) : i = j := by
  obtain ⟨ne, a⟩ := Finite.T_flat h _ _ x a; obtain ⟨_, b⟩ := Finite.T_flat h _ _ x b
  obtain ⟨z, hz⟩ := List.exists_mem_of_ne_nil _ ne
  obtain ⟨n, p, e1, l1, u1⟩ := Finite.T_leaves h _ _ z (a z hz); obtain ⟨n', p', e2, l2, u2⟩ := Finite.T_leaves h _ _ z (b z hz)
  have q : p = p' := by rw [← Finite.num_lf n p, ← e1, e2, Finite.num_lf]
  subst q
  have s1 : i < j + 1 := Nat.lt_of_mul_lt_mul_right (Nat.lt_of_le_of_lt l1 u2)
  have s2 : j < i + 1 := Nat.lt_of_mul_lt_mul_right (Nat.lt_of_le_of_lt l2 u1)
  omega
theorem tree_good (h j : Nat) : XY (root (T h 0 j)) ∧ Allowed mean2 B2 (root (T h 0 j)) ∧ mean2 (root (T h 0 j)) = One.xx := by
  have a := Finite.allowed add2 B2 mean2 (fun _ _ => rfl) (true, false) (false, true) rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl h 0 j (by decide)
  exact ⟨(Past.T_facts h 0 j).2.1, a.1, a.2⟩
/-- **Each thing once in the list: then any fixed number of forward marks with any fixed number of hands leaves something out.**
`L n` is the list, `H n` what the hands hold, `g n k` the place of mark k, all at moment n. In one moment any number of acts may happen, or none; hands may take what they like, also a thing made again
(that a thing is made again is allowed: it only does not come into the list a second time); marks may stay or skip. Whatever steers it. -/
theorem list_once_misses (K m : Nat) (L H : Nat → List Item) (g : Nat → Nat → Nat)
    (grow : ∀ n, ∃ N, L (n+1) = L n ++ N ∧ ∀ w, w ∈ N → Now K (L n) (H n) (g n) w)
    (hand : ∀ (n : Nat) (w : Item), w ∈ H (n+1) → Now K (L n) (H n) (g n) w) (len : ∀ n, (H n).length ≤ m)
    (fwd : ∀ n k, k < K → g n k ≤ g (n+1) k)
    (once : ∀ (n a b : Nat) (w : Item), Finite.isMade w = true → (L n)[a]? = some w → (L n)[b]? = some w → a = b) :
    ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ L n ∧ x ∉ H n := by
  -- a place keeps its thing
  have ext : ∀ n k, ∃ M, L (n+k) = L n ++ M := by
    intro n k; induction k with
    | zero => exact ⟨[], by simp⟩
    | succ k ih => obtain ⟨M, e⟩ := ih; obtain ⟨N, e', _⟩ := grow (n+k); exact ⟨M ++ N, by rw [← Nat.add_assoc, e', e, List.append_assoc]⟩
  have keep : ∀ {n n' p : Nat} {w : Item}, n ≤ n' → (L n)[p]? = some w → (L n')[p]? = some w := by
    intro n n' p w le e; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le le; obtain ⟨M, q⟩ := ext n k
    obtain ⟨lt, _⟩ := List.getElem?_eq_some_iff.mp e
    rw [q, List.getElem?_append_left lt, e]
  -- where a mark ends up, if it ends up anywhere
  have st : ∀ k, ∃ c, k < K → ∀ p, p ≠ c → ∃ T, ∀ n, T ≤ n → g n k ≠ p := fun k => by
    by_cases hk : k < K
    · obtain ⟨c, h⟩ := settle (fun n => g n k) (fun n => fwd n k hk); exact ⟨c, fun _ => h⟩
    · exact ⟨0, fun h => absurd h hk⟩
  let c : Nat → Nat := fun k => Classical.choose (st k)
  have hc : ∀ k, k < K → ∀ p, p ≠ c k → ∃ T, ∀ n, T ≤ n → g n k ≠ p := fun k => Classical.choose_spec (st k)
  have zs : ∀ k, ∃ z : Item, ∀ (n : Nat) (w : Item), (L n)[c k]? = some w → w = z := fun k => by
    by_cases h : ∃ (n : Nat) (w : Item), (L n)[c k]? = some w
    · obtain ⟨n0, z, h⟩ := h
      refine ⟨z, fun n w e => ?_⟩
      have a := keep (Nat.le_max_left n0 n) h; have b := keep (Nat.le_max_right n0 n) e; rw [a] at b; exact (Option.some.inj b).symm
    · exact ⟨Finite.X, fun n w e => absurd ⟨n, w, e⟩ h⟩
  let z : Nat → Item := fun k => Classical.choose (zs k)
  have hz : ∀ (k n : Nat) (w : Item), (L n)[c k]? = some w → w = z k := fun k => Classical.choose_spec (zs k)
  let Z : List Item := (List.range K).map z
  -- after some moment a made thing is at a mark only if it is in Z
  have away1 : ∀ w, Finite.isMade w = true → ∃ T, ∀ n, T ≤ n → ∀ k, k < K → (L n)[g n k]? = some w → w ∈ Z := by
    intro w mw
    by_cases h : ∃ (n0 p : Nat), (L n0)[p]? = some w
    · obtain ⟨n0, p, h⟩ := h
      have uniq : ∀ (n q : Nat), (L n)[q]? = some w → q = p := fun n q e => once _ q p w mw (keep (Nat.le_max_right n0 n) e) (keep (Nat.le_max_left n0 n) h)
      have go : ∀ J, J ≤ K → ∃ T, ∀ n, T ≤ n → ∀ k, k < J → (L n)[g n k]? = some w → w ∈ Z := by
        intro J; induction J with
        | zero => exact fun _ => ⟨0, fun _ _ k hk => absurd hk (Nat.not_lt_zero _)⟩
        | succ J ih =>
          intro hJ; obtain ⟨T, ih⟩ := ih (by omega)
          by_cases q : p = c J
          · refine ⟨T, fun n hn k hk e => ?_⟩
            rcases Nat.lt_succ_iff_lt_or_eq.mp hk with l | l
            · exact ih n hn k l e
            · subst l; have e1 := uniq n _ e; rw [e1, q] at e
              exact List.mem_map.mpr ⟨k, List.mem_range.mpr (by omega), (hz k n w e).symm⟩
          · obtain ⟨T', h'⟩ := hc J (by omega) p q
            refine ⟨max T T', fun n hn k hk e => ?_⟩
            rcases Nat.lt_succ_iff_lt_or_eq.mp hk with l | l
            · exact ih n (by omega) k l e
            · subst l; exact absurd (uniq n _ e) (h' n (by omega))
      exact go K (Nat.le_refl _)
    · exact ⟨0, fun n _ k _ e => absurd ⟨n, _, e⟩ h⟩
  have away : ∀ W : List Item, (∀ w, w ∈ W → Finite.isMade w = true) → ∃ T, ∀ w, w ∈ W → ∀ n, T ≤ n → ∀ k, k < K → (L n)[g n k]? = some w → w ∈ Z := by
    intro W; induction W with
    | nil => exact fun _ => ⟨0, fun w h => absurd h (List.not_mem_nil _)⟩
    | cons a W ih =>
      intro mW; obtain ⟨T, h⟩ := ih (fun w hw => mW w (List.mem_cons_of_mem _ hw)); obtain ⟨T', h'⟩ := away1 a (mW a (List.mem_cons_self _ _))
      refine ⟨max T T', fun w hw n hn => ?_⟩
      rcases List.mem_cons.mp hw with e | hw
      · subst e; exact h' n (by omega)
      · exact h w hw n (by omega)
  -- m + K + 1 trees that have nothing in common; one of them is nowhere at hand at T0
  let ht := 2 * m + 1
  let W := (List.range (m+K+1)).flatMap (fun j => things (T ht 0 j))
  have mdW : ∀ j x, x ∈ things (T ht 0 j) → Finite.isMade x = true := fun j x hx => (Finite.T_kinds ht 0 j x hx).1
  obtain ⟨T0, aw⟩ := away W (fun w hw => by obtain ⟨j, _, h⟩ := List.mem_flatMap.mp hw; exact mdW j w h)
  have free : ∃ j, j < m+K+1 ∧ ∀ x, x ∈ things (T ht 0 j) → x ∉ H T0 ∧ x ∉ Z := by
    apply Classical.byContradiction; intro no
    have ex : ∀ j, ∃ x, x ∈ things (T ht 0 j) ∧ (j < m+K+1 → x ∈ H T0 ++ Z) := fun j => by
      by_cases hj : j < m+K+1
      · apply Classical.byContradiction; intro q
        exact no ⟨j, hj, fun x hx => ⟨fun a => q ⟨x, hx, fun _ => List.mem_append.mpr (.inl a)⟩, fun a => q ⟨x, hx, fun _ => List.mem_append.mpr (.inr a)⟩⟩⟩
      · exact ⟨_, Finite.root_in _, fun h => absurd h hj⟩
    have := fits ((List.range (m+K+1)).map (fun j => Classical.choose (ex j))) (H T0 ++ Z)
      (One.nodup_map (fun a b ne e => ne (trees_apart (Classical.choose_spec (ex a)).1 (by rw [e]; exact (Classical.choose_spec (ex b)).1))) (List.nodup_range _))
      (fun x hx => by obtain ⟨j, hj, e⟩ := List.mem_map.mp hx; subst e; exact (Classical.choose_spec (ex j)).2 (List.mem_range.mp hj))
    have l := len T0
    simp [Z] at this; omega
  obtain ⟨j, hj, free⟩ := free
  let t := T ht 0 j
  have onlyH : ∀ n, T0 ≤ n → ∀ x, x ∈ things t → Avail K (L n) (H n) (g n) x → x ∈ H n := by
    intro n hn x hx a
    rcases a with ⟨i, _, e⟩ | a | ⟨k, hk, e⟩
    · have := mdW j x hx; rw [e] at this; cases this
    · exact a
    · exact absurd (aw x (List.mem_flatMap.mpr ⟨j, List.mem_range.mpr hj, hx⟩) n hn k hk e) (free x hx).2
  -- the hands never cut the tree again
  have nocut : ∀ k, ¬ Cut (· ∈ H (T0 + k)) t := by
    intro k; induction k with
    | zero => intro cu; obtain ⟨x, hx, q⟩ := Finite.cut_some _ t cu; exact (free x hx).1 q
    | succ k ih =>
      have hn : T0 ≤ T0 + k := Nat.le_add_right _ _
      have A0 : ¬ Cut (Avail K (L (T0+k)) (H (T0+k)) (g (T0+k))) t := fun cu => ih (Finite.cut_mono _ _ t (fun x hx a => onlyH _ hn x hx a) cu)
      have grow1 : ∀ l : List Item, l.length ≤ m → (∀ w, w ∈ l → Now K (L (T0+k)) (H (T0+k)) (g (T0+k)) w) → ¬ Cut (fun x => x ∈ l ∨ Avail K (L (T0+k)) (H (T0+k)) (g (T0+k)) x) t := by
        intro l; induction l with
        | nil => exact fun _ _ cu => A0 (Finite.cut_mono _ _ t (fun x _ a => a.elim (fun q => absurd q (List.not_mem_nil _)) id) cu)
        | cons w l il =>
          intro ll nw cu
          have ll : l.length + 1 ≤ m := ll
          have nc := il (by omega) (fun w hw => nw w (List.mem_cons_of_mem _ hw))
          have cu : Cut (fun x => (x ∈ l ∨ Avail K (L (T0+k)) (H (T0+k)) (g (T0+k)) x) ∨ x = w) t := Finite.cut_mono _ _ t (fun x _ a => by
            rcases a with a | a
            · rcases List.mem_cons.mp a with e | a
              · exact .inr e
              · exact .inl (.inl a)
            · exact .inl (.inr a)) cu
          rcases nw w (List.mem_cons_self _ _) with a | ⟨u, v, hu, hv, e⟩
          · exact nc (Finite.cut_mono _ _ t (fun x _ q => q.elim id (fun e => .inr (e ▸ a))) cu)
          · by_cases wl : w ∈ leaves t
            · obtain ⟨l', e1, e2, e3⟩ := Finite.squeeze _ w t ht (Finite.T_full _ _ _) (Finite.T_nodup _ _ _) (fun _ => wl) nc cu
              have := fits l' (l ++ H (T0+k)) e2 (fun x hx => (e3 x hx).2.elim (fun a => List.mem_append.mpr (.inl a)) (fun a => List.mem_append.mpr (.inr (onlyH _ hn x (e3 x hx).1 a))))
              have q := len (T0+k); rw [List.length_append, e1] at this; omega
            · exact nc (Finite.made_cuts_nothing _ w (fun u' v' e' => by rw [e] at e'; cases e'; exact ⟨.inr hu, .inr hv⟩) t wl cu)
      exact fun cu => grow1 (H (T0+(k+1))) (len _) (fun w hw => hand (T0+k) w hw) (Finite.cut_mono _ _ t (fun x _ a => .inl a) cu)
  have gone : ∀ n, T0 ≤ n → ¬ Avail K (L n) (H n) (g n) (root t) := fun n hn a => by
    have := onlyH n hn _ (Finite.root_in t) a; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn; exact nocut k (Finite.cut_of_root _ t this)
  -- it has more partners than there are things made before T0
  let p : Nat → Item := fun i => .made (root t) (lf 1 i)
  let old := L T0 ++ (List.range (T0+1)).flatMap H
  have fresh : ∃ i, p i ∉ old := by
    apply Classical.byContradiction; intro no
    have := fits ((List.range (old.length+1)).map p) old (One.nodup_map (fun a b ne e => ne (by injection e with _ q; rw [← Finite.num_lf 1 a, q, Finite.num_lf])) (List.nodup_range _))
      (fun x hx => by obtain ⟨i, _, e⟩ := List.mem_map.mp hx; subst e; exact Classical.byContradiction (fun q => no ⟨i, q⟩))
    simp at this; omega
  obtain ⟨i, fresh⟩ := fresh
  have g1 := tree_good ht j; have g2 := One.lf_fact i
  refine ⟨p i, ⟨g1.1, g2.2.1⟩, ⟨g1.2.1, g2.2.2.1, by show B2 (mean2 (root (T ht 0 j))) (mean2 (lf 1 i)) = true; rw [g1.2.2, g2.2.2.2]; rfl⟩, ?_⟩
  have late : ∀ k, p i ∉ L (T0+k) ∧ p i ∉ H (T0+k) := by
    intro k; induction k with
    | zero => exact ⟨fun h => fresh (List.mem_append.mpr (.inl h)), fun h => fresh (List.mem_append.mpr (.inr (List.mem_flatMap.mpr ⟨T0, by simp, h⟩)))⟩
    | succ k ih =>
      have nn : ¬ Now K (L (T0+k)) (H (T0+k)) (g (T0+k)) (p i) := by
        rintro ((⟨i, _, e⟩ | a | ⟨k', _, e⟩) | ⟨u, v, hu, _, e⟩)
        · cases e
        · exact ih.2 a
        · exact ih.1 (List.mem_of_getElem? e)
        · injection e with e _; exact gone _ (Nat.le_add_right _ _) (e ▸ hu)
      obtain ⟨N, e, q⟩ := grow (T0+k)
      refine ⟨fun h => ?_, fun h => nn (hand _ _ h)⟩
      have h : p i ∈ L (T0+k+1) := h
      rw [e] at h; exact (List.mem_append.mp h).elim ih.1 (fun h => nn (q _ h))
  intro n
  rcases Nat.le_total T0 n with l | l
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le l; exact late k
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le l; obtain ⟨M, e⟩ := ext n k
    exact ⟨fun h => fresh (List.mem_append.mpr (.inl (by rw [e]; exact List.mem_append.mpr (.inl h)))), fun h => fresh (List.mem_append.mpr (.inr (List.mem_flatMap.mpr ⟨n, List.mem_range.mpr (by omega), h⟩)))⟩

/-- **The same for minds.** Take the machine of One.lean, any mind at all (also one with endlessly many states), but let the list hold things and not events: a thing that is in the list already is not put there again.
Then something allowed is never made. -/
def put (L : List Item) (w : Item) : List Item := if w ∈ L then L else L ++ [w]
def tickT {Q : Type} (M : One.Mind Q) (w : One.World Q) : One.World Q :=
  match w.list[w.place]? with
  | none => w
  | some u => ⟨(M.next w.q (mean2 u)).1, if (M.next w.q (mean2 u)).2.2 then u else w.hand, ((M.next w.q (mean2 u)).2.1.flatMap (One.act w.hand u)).foldl put w.list, w.place + 1⟩
def runT {Q : Type} (M : One.Mind Q) : Nat → One.World Q | 0 => ⟨M.start, Finite.X, [Finite.X, Finite.Y], 0⟩ | n+1 => tickT M (runT M n)
theorem put_all : ∀ (N L : List Item), L.Nodup → (N.foldl put L).Nodup ∧ ∃ M, N.foldl put L = L ++ M ∧ ∀ w, w ∈ M → w ∈ N
  | [], L, nd => ⟨nd, [], by simp, fun w h => h⟩
  | a :: N, L, nd => by
      have nd' : (put L a).Nodup := by
        unfold put; split
        · exact nd
        · next h => exact List.pairwise_append.mpr ⟨nd, List.nodup_cons.mpr ⟨List.not_mem_nil _, List.nodup_nil⟩, fun x hx y hy e => h (by rw [← List.mem_singleton.mp hy, ← e]; exact hx)⟩
      obtain ⟨r, M, e, s⟩ := put_all N (put L a) nd'
      refine ⟨r, ?_⟩
      show ∃ M, N.foldl put (put L a) = _ ∧ _
      rw [e]; unfold put; split
      · exact ⟨M, rfl, fun w h => List.mem_cons_of_mem _ (s w h)⟩
      · exact ⟨a :: M, by simp, fun w h => (List.mem_cons.mp h).elim (fun e => e ▸ List.mem_cons_self _ _) (fun h => List.mem_cons_of_mem _ (s w h))⟩
theorem nodup_place {L : List Item} (nd : L.Nodup) {a b : Nat} {w : Item} (ha : L[a]? = some w) (hb : L[b]? = some w) : a = b := by
  obtain ⟨la, ea⟩ := List.getElem?_eq_some_iff.mp ha; obtain ⟨lb, eb⟩ := List.getElem?_eq_some_iff.mp hb
  have p := List.pairwise_iff_getElem.mp nd
  rcases Nat.lt_trichotomy a b with l | l | l
  · exact absurd (ea.trans eb.symm) (p a b la lb l)
  · exact l
  · exact absurd (eb.trans ea.symm) (p b a lb la l)
theorem act_now {h u w : Item} {L : List Item} {g : Nat → Nat} {p : One.Who × One.Who} (e : L[g 0]? = some u) (m : w ∈ One.act h u p) : Now 1 L [h] g w := by
  have th : ∀ v, Avail 1 L [h] g (One.thing h u v) := fun v => by
    cases v
    · exact .inl ⟨0, by decide, rfl⟩
    · exact .inl ⟨1, by decide, rfl⟩
    · exact .inr (.inl (List.mem_singleton.mpr rfl))
    · exact .inr (.inr ⟨0, by decide, e⟩)
  unfold One.act at m; split at m
  · exact .inr ⟨_, _, th _, th _, List.mem_singleton.mp m⟩
  · cases m
theorem things_view_misses {Q : Type} (M : One.Mind Q) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ (runT M n).list := by
  have nd : ∀ n, (runT M n).list.Nodup := by
    intro n; induction n with
    | zero => show [Finite.X, Finite.Y].Nodup; decide
    | succ n ih =>
      show (tickT M (runT M n)).list.Nodup; unfold tickT; split
      · exact ih
      · exact (put_all _ _ ih).1
  obtain ⟨x, a, b, h⟩ := list_once_misses 1 1 (fun n => (runT M n).list) (fun n => [(runT M n).hand]) (fun n _ => (runT M n).place)
    (fun n => by
      show ∃ N, (tickT M (runT M n)).list = _ ∧ _; unfold tickT; split
      · exact ⟨[], by simp, fun w h => absurd h (List.not_mem_nil _)⟩
      · next u e =>
        obtain ⟨N, q, s⟩ := (put_all ((M.next (runT M n).q (mean2 u)).2.1.flatMap (One.act (runT M n).hand u)) _ (nd n)).2
        exact ⟨N, q, fun w hw => by obtain ⟨p, _, m⟩ := List.mem_flatMap.mp (s w hw); exact act_now e m⟩)
    (fun n w hw => by
      have hw : w = (tickT M (runT M n)).hand := List.mem_singleton.mp hw
      unfold tickT at hw; split at hw
      · exact .inl (.inr (.inl (List.mem_singleton.mpr hw)))
      · next u e =>
        have hw : w = if (M.next (runT M n).q (mean2 u)).2.2 then u else (runT M n).hand := hw
        split at hw
        · exact .inl (.inr (.inr ⟨0, by decide, by rw [hw]; exact e⟩))
        · exact .inl (.inr (.inl (List.mem_singleton.mpr hw))))
    (fun n => Nat.le_refl 1)
    (fun n k _ => by show (runT M n).place ≤ (tickT M (runT M n)).place; unfold tickT; split; exact Nat.le_refl _; exact Nat.le_succ _)
    (fun n p q w _ e1 e2 => nodup_place (nd n) e1 e2)
  exact ⟨x, a, b, fun n => (h n).1⟩
/-! ## 2. One mark that may go back to the front, one hand, one question, nothing made twice -/
/-- The world: the list, the thing in the hand, the place of the mark, and one bit of mind (`true` = "take next").
The only question asked: is the thing at the mark the thing in the hand? If not, the two act on each other, both ways round, if they are other (the law's part), and the mark goes on by one.
If so, the mark goes on by one; then the hand takes the thing at the mark and the mark goes back to the front. Nothing is read about meanings. -/
def back (w : List Item × Item × Nat × Bool) : List Item × Item × Nat × Bool :=
  if w.2.2.2 = true then (w.1, w.1.getD w.2.2.1 Finite.X, 0, false)
  else if w.1.getD w.2.2.1 Finite.X = w.2.1 then (w.1, w.2.1, w.2.2.1 + 1, true)
  else (w.1 ++ (if oth (w.1.getD w.2.2.1 Finite.X) w.2.1 then [.made (w.1.getD w.2.2.1 Finite.X) w.2.1, .made w.2.1 (w.1.getD w.2.2.1 Finite.X)] else []), w.2.1, w.2.2.1 + 1, false)
def hb : Nat → List Item × Item × Nat × Bool | 0 => ([Finite.X, Finite.Y], Finite.X, 0, false) | n+1 => back (hb n)
theorem hb_kept : ∀ b, ∃ n, b ≤ n ∧ hb n = (kept b, (kept b).getD b Finite.X, 0, false)
  | 0 => ⟨0, Nat.le_refl _, rfl⟩
  | b+1 => by
      obtain ⟨n, le, e⟩ := hb_kept b
      have lb := Past.long b
      have at_ : ∀ a c, a ≤ b → (kept b ++ c).getD a Finite.X = (kept b).getD a Finite.X := fun a c h => by simp [List.getD, List.getElem?_append_left (show a < (kept b).length by omega)]
      have go : ∀ a, a ≤ b → hb (n+a) = (kept b ++ (List.range a).flatMap (fun a => pairs (kept b) a b), (kept b).getD b Finite.X, a, false) := by
        intro a; induction a with
        | zero => intro _; simpa using e
        | succ a ih =>
          intro h
          have ne : ¬ (kept b).getD a Finite.X = (kept b).getD b Finite.X := fun q => by
            have := One.pl_inj (One.kept_once b) (show a < (kept b).length by omega) lb q; omega
          show back (hb (n+a)) = _; rw [ih (by omega)]; unfold back
          rw [if_neg (by show ¬ false = true; decide), if_neg (by show ¬ (kept b ++ _).getD a _ = _; rw [at_ a _ (by omega)]; exact ne)]
          show (_ ++ (if oth ((kept b ++ _).getD a _) _ then _ else _), _, _, _) = _
          rw [at_ a _ (by omega), List.range_succ, List.flatMap_append, List.append_assoc]; simp [pairs]
      refine ⟨n+b+1+1, by omega, ?_⟩
      show back (back (hb (n+b))) = _; rw [go b (Nat.le_refl b)]
      have s1 : back (kept b ++ (List.range b).flatMap (fun a => pairs (kept b) a b), (kept b).getD b Finite.X, b, false) = (kept (b+1), (kept b).getD b Finite.X, b+1, true) := by
        unfold back; rw [if_neg (by show ¬ false = true; decide), if_pos (by show (kept b ++ _).getD b _ = _; exact at_ b _ (Nat.le_refl b))]; rfl
      rw [s1]; rfl
theorem hb_grows (n k : Nat) : ∃ M, (hb (n+k)).1 = (hb n).1 ++ M := by
  induction k with
  | zero => exact ⟨[], by simp⟩
  | succ k ih =>
    obtain ⟨M, e⟩ := ih
    have s : ∀ w, ∃ M, (back w).1 = w.1 ++ M := fun w => by
      unfold back; split
      · exact ⟨[], by simp⟩
      · split
        · exact ⟨[], by simp⟩
        · exact ⟨_, rfl⟩
    obtain ⟨M', e'⟩ := s (hb (n+k)); exact ⟨M ++ M', by show (back (hb (n+k))).1 = _; rw [e', e, List.append_assoc]⟩
/-- **One mark and one hand make every allowed thing, each exactly once, if the mark may go back to the front** and the mind is told one thing: whether the thing at the mark is the thing in the hand. -/
theorem hand_and_back : (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (hb n).1) ∧ (∀ n x, x ∈ (hb n).1 → XY x ∧ Allowed mean2 B2 x) ∧ ∀ n, (hb n).1.Nodup := by
  have pre : ∀ n, ∃ M, kept n = (hb n).1 ++ M := fun n => by
    obtain ⟨n', le, e⟩ := hb_kept n; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le le; obtain ⟨M, q⟩ := hb_grows n k; exact ⟨M, by rw [← q, e]⟩
  refine ⟨fun x xy a => ?_, fun n x h => ?_, fun n => ?_⟩
  · obtain ⟨b, i, h, e⟩ := Past.kept_all x xy a; obtain ⟨n, _, q⟩ := hb_kept b
    exact ⟨n, by rw [q, ← e, Past.getD_get _ _ h]; exact List.getElem_mem _⟩
  · obtain ⟨M, e⟩ := pre n; obtain ⟨k, q⟩ := Past.marks_are_kept n
    exact Past.two_marks.2 k x (by rw [q, e]; exact List.mem_append.mpr (.inl h))
  · obtain ⟨M, e⟩ := pre n; have := One.kept_once n; rw [e] at this; exact (List.pairwise_append.mp this).1
/-! ## 3. The two marks: nothing twice at every moment (One.kept_once says it only at the ends of rounds) -/
theorem marks_reach : ∀ b, ∃ n, b ≤ n ∧ Past.marks n = (kept b, 0, b) := fun b => by
  obtain ⟨n, e⟩ := Past.marks_are_kept b
  have le : ∀ n, (Past.marks n).2.2 ≤ n := by
    intro n; induction n with
    | zero => exact Nat.le_refl 0
    | succ n ih => show (Past.tick (Past.marks n)).2.2 ≤ _; unfold Past.tick; split; exact Nat.succ_le_succ ih; exact Nat.le_succ_of_le ih
  exact ⟨n, by have := le n; rw [e] at this; exact this, e⟩
theorem marks_once : ∀ n, (Past.marks n).1.Nodup := by
  have g : ∀ n k, ∃ M, (Past.marks (n+k)).1 = (Past.marks n).1 ++ M := by
    intro n k; induction k with
    | zero => exact ⟨[], by simp⟩
    | succ k ih =>
      obtain ⟨M, e⟩ := ih
      have s : ∀ w, ∃ M, (Past.tick w).1 = w.1 ++ M := fun w => by
        unfold Past.tick; split
        · exact ⟨[], by simp⟩
        · exact ⟨_, rfl⟩
      obtain ⟨M', e'⟩ := s (Past.marks (n+k)); exact ⟨M ++ M', by show (Past.tick (Past.marks (n+k))).1 = _; rw [e', e, List.append_assoc]⟩
  intro n; obtain ⟨n', le, e⟩ := marks_reach n; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le le; obtain ⟨M, q⟩ := g n k
  have := One.kept_once n; rw [e] at q; have q : kept n = (Past.marks n).1 ++ M := q; rw [q] at this; exact (List.pairwise_append.mp this).1
/-! ## 4. No mark, or marks that stay near the end: one thing serves for all runs, with any number of acts at once -/
theorem avail_near {K D : Nat} {L H : List Item} {g : Nat → Nat} (near : ∀ k, k < K → L.length ≤ g k + D) {w : Item} (a : Avail K L H g w) :
    w ∈ (.start 0 :: .start 1 :: (H ++ L.drop (L.length - D)) : List Item) := by
  rcases a with ⟨i, hi, e⟩ | a | ⟨k, hk, e⟩
  · rcases (by omega : i = 0 ∨ i = 1) with z | z <;> subst z <;> subst e <;> simp
  · simp [a]
  · have n := near k hk
    have : (L.drop (L.length - D))[g k - (L.length - D)]? = some w := by rw [List.getElem?_drop, show L.length - D + (g k - (L.length - D)) = g k by omega, e]
    simp [List.mem_of_getElem? this]
theorem reach_needed (K m D : Nat) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ (L H : Nat → List Item) (g : Nat → Nat → Nat),
    (∀ w, w ∈ L 0 ∨ w ∈ H 0 → ∃ i, i < 2 ∧ w = .start i) →
    (∀ n, ∃ N, L (n+1) = L n ++ N ∧ ∀ w, w ∈ N → Now K (L n) (H n) (g n) w) →
    (∀ (n : Nat) (w : Item), w ∈ H (n+1) → Now K (L n) (H n) (g n) w) → (∀ n, (H n).length ≤ m) →
    (∀ n k, k < K → (L n).length ≤ g n k + D) → ∀ n, ¬ Now K (L n) (H n) (g n) x := by
  obtain ⟨x, xy, a, miss⟩ := Past.no_hand_at_once (m + D + 2)
  refine ⟨x, xy, a, fun L H g st grow hand len near n now => ?_⟩
  let G : Nat → List Item := fun n => .start 0 :: .start 1 :: (H n ++ (L n).drop ((L n).length - D))
  have lG : ∀ n, (G n).length ≤ m + D + 2 := fun n => by have := len n; simp [G]; omega
  have ofNow : ∀ n w, Now K (L n) (H n) (g n) w → w ∈ G n ∨ (∃ i, i < 2 ∧ w = .start i) ∨ ∃ u v, u ∈ G n ∧ v ∈ G n ∧ w = .made u v := fun n w h =>
    h.elim (fun h => .inl (avail_near (near n) h)) (fun ⟨u, v, hu, hv, e⟩ => .inr (.inr ⟨u, v, avail_near (near n) hu, avail_near (near n) hv, e⟩))
  have R : ∀ n, Past.Rounds (m + D + 2) (G n) := by
    intro n; induction n with
    | zero =>
      refine .round _ .none (lG 0) (fun y hy => .inr (.inl ?_))
      rcases List.mem_cons.mp hy with q | hy
      · exact ⟨0, by decide, q⟩
      · rcases List.mem_cons.mp hy with q | hy
        · exact ⟨1, by decide, q⟩
        · exact st y ((List.mem_append.mp hy).elim .inr (fun h => .inl (List.mem_of_mem_drop h)))
    | succ n ih =>
      refine .round _ ih (lG _) (fun y hy => ?_)
      rcases List.mem_cons.mp hy with q | hy
      · exact .inr (.inl ⟨0, by decide, q⟩)
      · rcases List.mem_cons.mp hy with q | hy
        · exact .inr (.inl ⟨1, by decide, q⟩)
        · rcases List.mem_append.mp hy with h | h
          · exact ofNow n y (hand n y h)
          · obtain ⟨N, e, q⟩ := grow n
            rw [e, List.drop_append_eq_append_drop] at h
            rcases List.mem_append.mp h with h | h
            · refine .inl (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_append.mpr (.inr ?_))))
              have : (L n ++ N).length - D = ((L n).length - D) + ((L n ++ N).length - D - ((L n).length - D)) := by rw [List.length_append]; omega
              rw [this, ← List.drop_drop] at h; exact List.mem_of_mem_drop h
            · exact ofNow n y (q y (List.mem_of_mem_drop h))
  exact miss [x] (.round _ (R n) (by simp) (fun y hy => by rw [List.mem_singleton.mp hy]; exact ofNow n x now)) (List.mem_singleton.mpr rfl)
/-- what a mind of One.lean does is a run of this kind -/
theorem mind_run {Q : Type} (M : One.Mind Q) : (∀ n, ∃ N, (One.run M (n+1)).list = (One.run M n).list ++ N ∧ ∀ w, w ∈ N → Now 1 (One.run M n).list [(One.run M n).hand] (fun _ => (One.run M n).place) w) ∧
    ∀ (n : Nat) (w : Item), w ∈ [(One.run M (n+1)).hand] → Now 1 (One.run M n).list [(One.run M n).hand] (fun _ => (One.run M n).place) w := by
  constructor
  · intro n; show ∃ N, (One.tick M (One.run M n)).list = _ ∧ _; unfold One.tick; split
    · exact ⟨[], by simp, fun w h => absurd h (List.not_mem_nil _)⟩
    · next u e => exact ⟨_, rfl, fun w hw => by obtain ⟨p, _, m⟩ := List.mem_flatMap.mp hw; exact act_now e m⟩
  · intro n w hw
    have hw : w = (One.tick M (One.run M n)).hand := List.mem_singleton.mp hw
    unfold One.tick at hw; split at hw
    · exact .inl (.inr (.inl (List.mem_singleton.mpr hw)))
    · next u e =>
      have hw : w = if (M.next (One.run M n).q (mean2 u)).2.2 then u else (One.run M n).hand := hw
      split at hw
      · exact .inl (.inr (.inr ⟨0, by decide, by rw [hw]; exact e⟩))
      · exact .inl (.inr (.inl (List.mem_singleton.mpr hw)))
/-- **The mark must fall behind without a bound:** if a mind with one mark and one hand leaves nothing out, then for every D there is a moment at which more than D things lie between the mark and the end of the list. -/
theorem mark_falls_behind {Q : Type} (M : One.Mind Q) (all : ∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (One.run M n).list) (D : Nat) : ∃ n, (One.run M n).place + D < (One.run M n).list.length := by
  apply Classical.byContradiction; intro no
  obtain ⟨x, xy, a, h⟩ := reach_needed 1 1 D
  have st : ∀ w, w ∈ (One.run M 0).list ∨ w ∈ [(One.run M 0).hand] → ∃ i, i < 2 ∧ w = .start i := fun w h => by
    have : w = Finite.X ∨ w = Finite.Y := by simpa [One.run, or_comm] using h
    rcases this with e | e
    · exact ⟨0, by decide, e⟩
    · exact ⟨1, by decide, e⟩
  have never := h (fun n => (One.run M n).list) (fun n => [(One.run M n).hand]) (fun n _ => (One.run M n).place) st (mind_run M).1 (mind_run M).2 (fun _ => Nat.le_refl 1)
    (fun n _ _ => Nat.le_of_not_lt (fun c => no ⟨n, c⟩))
  have none : ∀ n, x ∉ (One.run M n).list := by
    intro n; induction n with
    | zero => intro q; obtain ⟨i, hi, e⟩ := st x (.inl q); exact never 0 (.inl (.inl ⟨i, hi, e⟩))
    | succ n ih => intro q; obtain ⟨N, e, s⟩ := (mind_run M).1 n; rw [e] at q; exact (List.mem_append.mp q).elim ih (fun q => never n (s x q))
  obtain ⟨n, q⟩ := all x xy a; exact none n q
/-- **One act for each step of the mark is not enough:** a mind that never lets more than one pair act in one tick leaves something out (the mark goes on at every tick, so it stays at most two places from the end). -/
theorem one_act_a_tick {Q : Type} (M : One.Mind Q) (single : ∀ q m, (M.next q m).2.1.length ≤ 1) : ¬ ∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (One.run M n).list := by
  intro all; obtain ⟨n, h⟩ := mark_falls_behind M all 2
  have : ∀ n, (One.run M n).list.length ≤ (One.run M n).place + 2 := by
    intro n; induction n with
    | zero => exact Nat.le_refl 2
    | succ n ih =>
      show (One.tick M (One.run M n)).list.length ≤ (One.tick M (One.run M n)).place + 2; unfold One.tick; split
      · exact ih
      · next u e =>
        have l : ∀ ps : List (One.Who × One.Who), ps.length ≤ 1 → (ps.flatMap (One.act (One.run M n).hand u)).length ≤ 1 := by
          intro ps hp; match ps, hp with
          | [], _ => simp
          | [p], _ => simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil]; unfold One.act; split <;> simp
          | _ :: _ :: _, hp => simp at hp
        have := l _ (single (One.run M n).q (mean2 u))
        show ((One.run M n).list ++ _).length ≤ (One.run M n).place + 1 + 2
        rw [List.length_append]; omega
  have := this n; omega
/-! ## 5. x and y must stay at hand -/
/-- endlessly many different things, none of them new after n0: one of them never comes -/
theorem one_never {L : Nat → List Item} (grow : ∀ n, ∃ N, L (n+1) = L n ++ N) (p : Nat → Item) (inj : ∀ a b, a ≠ b → p a ≠ p b) (n0 : Nat)
    (no : ∀ n, n0 ≤ n → ∀ i, p i ∈ L (n+1) → p i ∈ L n) : ∃ i, ∀ n, p i ∉ L n := by
  have fresh : ∃ i, p i ∉ L n0 := by
    apply Classical.byContradiction; intro c
    have := fits ((List.range ((L n0).length+1)).map p) (L n0) (One.nodup_map inj (List.nodup_range _)) (fun x hx => by
      obtain ⟨i, _, e⟩ := List.mem_map.mp hx; subst e; exact Classical.byContradiction (fun q => c ⟨i, q⟩))
    simp at this; omega
  obtain ⟨i, f⟩ := fresh
  have up : ∀ n k, p i ∈ L n → p i ∈ L (n+k) := by
    intro n k h; induction k with
    | zero => exact h
    | succ k ih => obtain ⟨N, e⟩ := grow (n+k); show p i ∈ L (n+k+1); rw [e]; exact List.mem_append.mpr (.inl ih)
  have late : ∀ k, p i ∉ L (n0+k) := by
    intro k; induction k with
    | zero => exact f
    | succ k ih => exact fun h => ih (no (n0+k) (Nat.le_add_right _ _) i h)
  refine ⟨i, fun n h => ?_⟩
  rcases Nat.le_total n0 n with l | l
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le l; exact late k h
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le l; exact f (up n k h)
/-- **If x and y are not free, two hands and a forward mark are not enough.** x and y stand at places 0 and 1 of the list and are nowhere else; an act uses only things in the (at most two) hands and the thing at the mark.
Things may be made again as often as one likes. So the "one hand" of One.lean rests on x and y being at hand at every moment: without that it is three hands. -/
theorem two_hands_no_free_start (L H : Nat → List Item) (g : Nat → Nat) (l0 : L 0 = [Finite.X, Finite.Y]) (h0 : ∀ w, w ∈ H 0 → w = Finite.X ∨ w = Finite.Y)
    (grow : ∀ n, ∃ N, L (n+1) = L n ++ N ∧ ∀ w, w ∈ N → ∃ u v, (u ∈ H n ∨ (L n)[g n]? = some u) ∧ (v ∈ H n ∨ (L n)[g n]? = some v) ∧ w = .made u v)
    (hand : ∀ (n : Nat) (w : Item), w ∈ H (n+1) → (w ∈ H n ∨ (L n)[g n]? = some w) ∨ ∃ u v, (u ∈ H n ∨ (L n)[g n]? = some u) ∧ (v ∈ H n ∨ (L n)[g n]? = some v) ∧ w = .made u v)
    (len : ∀ n, (H n).length ≤ 2) (fwd : ∀ n, g n ≤ g (n+1)) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ L n := by
  have form : ∀ n, ∃ M, L n = Finite.X :: Finite.Y :: M ∧ ∀ w, w ∈ M → Finite.isMade w = true := by
    intro n; induction n with
    | zero => exact ⟨[], l0, fun w h => absurd h (List.not_mem_nil _)⟩
    | succ n ih =>
      obtain ⟨M, e, h⟩ := ih; obtain ⟨N, e', h'⟩ := grow n
      exact ⟨M ++ N, by rw [e', e]; rfl, fun w hw => (List.mem_append.mp hw).elim (h w) (fun q => by obtain ⟨u, v, _, _, e⟩ := h' w q; rw [e]; rfl)⟩
  have gr : ∀ n, ∃ N, L (n+1) = L n ++ N := fun n => by obtain ⟨N, e, _⟩ := grow n; exact ⟨N, e⟩
  by_cases far : ∃ n0, 2 ≤ g n0
  · obtain ⟨n0, far⟩ := far
    have far : ∀ k, 2 ≤ g (n0+k) := by intro k; induction k with | zero => exact far | succ k ih => exact Nat.le_trans ih (fwd _)
    have mk : ∀ n, n0 ≤ n → ∀ w : Item, (L n)[g n]? = some w → Finite.isMade w = true := by
      intro n hn w e; obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn; obtain ⟨M, q, h⟩ := form (n0+k); have f := far k
      rw [q] at e; obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le f; rw [hj, Nat.add_comm 2 j] at e
      exact h w (List.mem_of_getElem? (show M[j]? = some w by simpa using e))
    -- a start thing that is in no hand after n0 is gone for ever, and with it all that needs it at once
    have lose : ∀ (s : Nat) (p : Nat → Item) (bf : Nat → Item), (∀ a b, a ≠ b → p a ≠ p b) → (∀ i, p i = .made (bf i) (.start s)) → (∃ n1, n0 ≤ n1 ∧ Item.start s ∉ H n1) → ∃ i, ∀ n, p i ∉ L n := by
      intro s p bf inj shape ⟨n1, h1, nh⟩
      have gone : ∀ k, Item.start s ∉ H (n1+k) := by
        intro k; induction k with
        | zero => exact nh
        | succ k ih =>
          intro h; rcases hand _ _ h with (h | h) | ⟨u, v, _, _, e⟩
          · exact ih h
          · have := mk _ (Nat.le_trans h1 (Nat.le_add_right _ _)) _ h; cases this
          · cases e
      refine one_never gr p inj n1 (fun n hn i h => ?_)
      obtain ⟨N, e, q⟩ := grow n; rw [e] at h
      refine (List.mem_append.mp h).elim id (fun h => ?_)
      obtain ⟨u, v, _, hv, e'⟩ := q _ h; rw [shape] at e'; injection e' with _ e'; subst e'
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
      rcases hv with hv | hv
      · exact absurd hv (gone k)
      · have := mk _ (Nat.le_trans h1 (Nat.le_add_right _ _)) _ hv; cases this
    have linj : ∀ m a b, a ≠ b → lf m a ≠ lf m b := fun m a b ne e => ne (by rw [← Finite.num_lf m a, e, Finite.num_lf])
    by_cases hx : ∃ n1, n0 ≤ n1 ∧ Item.start 0 ∉ H n1
    · obtain ⟨i, h⟩ := lose 0 (lf 1) (Finite.before 1) (linj 1) (fun i => Finite.lf_made 1 i) hx
      exact ⟨_, (One.lf_fact i).2.1, (One.lf_fact i).2.2.1, h⟩
    · by_cases hy : ∃ n1, n0 ≤ n1 ∧ Item.start 1 ∉ H n1
      · obtain ⟨i, h⟩ := lose 1 (lf 0) (Finite.before 0) (linj 0) (fun i => Finite.lf_made 0 i) hy
        exact ⟨_, (One.lf_fact i).1.1, (One.lf_fact i).1.2.1, h⟩
      · -- both hands are full of x and y for ever
        have full : ∀ n, n0 ≤ n → ∀ w, w ∈ H n → Finite.isMade w = false := by
          intro n hn w hw
          have a : Item.start 0 ∈ H n := Classical.byContradiction (fun q => hx ⟨n, hn, q⟩)
          have b : Item.start 1 ∈ H n := Classical.byContradiction (fun q => hy ⟨n, hn, q⟩)
          cases w with
          | start i => rfl
          | made u v =>
            have := fits [.made u v, .start 0, .start 1] (H n) (by simp) (fun x hx => by
              simp only [List.mem_cons, List.not_mem_nil, or_false] at hx; rcases hx with e | e | e <;> subst e <;> assumption)
            have := len n; simp at *; omega
        obtain ⟨i, h⟩ := one_never gr (fun i => .made (lf 0 i) (lf 1 i)) (fun a b ne e => linj 0 a b ne (by injection e)) n0 (fun n hn i h => by
          obtain ⟨N, e, q⟩ := grow n; rw [e] at h
          refine (List.mem_append.mp h).elim id (fun h => ?_)
          obtain ⟨u, v, hu, hv, e'⟩ := q _ h; injection e' with e1 e2; subst e1; subst e2
          have m0 : ∀ m, Finite.isMade (lf m i) = true := fun m => Finite.combed_made _ (Finite.lf_combed m i)
          have at_ : ∀ m, (lf m i ∈ H n ∨ (L n)[g n]? = some (lf m i)) → (L n)[g n]? = some (lf m i) := fun m h => h.elim (fun h => by have := full n hn _ h; rw [m0 m] at this; cases this) id
          have := (at_ 0 hu).symm.trans (at_ 1 hv)
          have := congrArg mean2 (Option.some.inj this); rw [(One.lf_fact i).1.2.2, (One.lf_fact i).2.2.2] at this; cases this)
        have f := One.lf_fact i
        exact ⟨.made (lf 0 i) (lf 1 i), ⟨f.1.1, f.2.1⟩, ⟨f.1.2.1, f.2.2.1, by show B2 (mean2 (lf 0 i)) (mean2 (lf 1 i)) = true; rw [f.1.2.2, f.2.2.2]; rfl⟩, h⟩
  · -- the mark never leaves x and y: then it is no mark at all
    obtain ⟨x, xy, a, h⟩ := reach_needed 0 2 0
    have st : ∀ n w, (L n)[g n]? = some w → ∃ i, i < 2 ∧ w = .start i := by
      intro n w e; have l : g n < 2 := Nat.lt_of_not_le (fun q => far ⟨n, q⟩); obtain ⟨M, q, _⟩ := form n; rw [q] at e
      rcases (by omega : g n = 0 ∨ g n = 1) with z | z <;> rw [z] at e
      · exact ⟨0, by decide, by have e : some Finite.X = some w := (by simpa using e); exact (Option.some.inj e).symm⟩
      · exact ⟨1, by decide, by have e : some Finite.Y = some w := (by simpa using e); exact (Option.some.inj e).symm⟩
    have av : ∀ n w, (w ∈ H n ∨ (L n)[g n]? = some w) → Avail 0 [] (H n) (fun _ => 0) w := fun n w h => h.elim (fun h => .inr (.inl h)) (fun h => .inl (st n w h))
    have never := h (fun _ => []) H (fun _ _ => 0) (fun w hw => hw.elim (fun q => absurd q (List.not_mem_nil _)) (fun q => (h0 w q).elim (fun e => ⟨0, by decide, e⟩) (fun e => ⟨1, by decide, e⟩)))
      (fun _ => ⟨[], rfl, fun w h => absurd h (List.not_mem_nil _)⟩)
      (fun n w hw => (hand n w hw).elim (fun q => .inl (av n w q)) (fun ⟨u, v, hu, hv, e⟩ => .inr ⟨u, v, av n u hu, av n v hv, e⟩)) len (fun n k hk => absurd hk (Nat.not_lt_zero _))
    refine ⟨x, xy, a, fun n => ?_⟩
    induction n with
    | zero =>
      intro q; rw [l0] at q
      have q : x = Finite.X ∨ x = Finite.Y := by simpa using q
      exact never 0 (.inl (.inl (q.elim (fun e => ⟨0, by decide, e⟩) (fun e => ⟨1, by decide, e⟩))))
    | succ n ih =>
      intro q; obtain ⟨N, e, s⟩ := grow n; rw [e] at q
      exact (List.mem_append.mp q).elim ih (fun q => by obtain ⟨u, v, hu, hv, e⟩ := s x q; exact never n (.inr ⟨u, v, av n u hu, av n v hv, e⟩))
/-! ## 6. The hypotheses of the "no" theorems are met by real endless runs -/
/-- x, [x,y], [[x,y],y], ...: a run with one mark that goes forward and one hand, nothing made twice, every act between two others -/
theorem once_each_is_met : ∃ (s : Nat → Item) (g : Nat → Nat) (r : Nat → Nat → Item), (∀ n, g n ≤ g (n+1)) ∧ (∀ n, g (n+1) = n) ∧
    (∀ n, (∃ i, s n = .start i) ∨ ∃ u v, One.Has 1 (r n) (s (g n)) u ∧ One.Has 1 (r n) (s (g n)) v ∧ s n = .made u v) ∧
    (∀ n j, j < 1 → r (n+1) j = s n ∨ One.Has 1 (r n) (s (g n)) (r (n+1) j)) ∧ (∀ a b, s a = s b → a = b) ∧ ∀ n, XY (s n) ∧ Allowed mean2 B2 (s n) := by
  let s : Nat → Item := Finite.comb Finite.X Finite.Y
  have al : ∀ n, Allowed mean2 B2 (s n) ∧ (mean2 (s n) = (true, false) ∨ mean2 (s n) = (true, true)) := by
    intro n; induction n with
    | zero => exact ⟨trivial, .inl rfl⟩
    | succ n ih =>
      have o : B2 (mean2 (s n)) (mean2 Finite.Y) = true := by rcases ih.2 with e | e <;> rw [e] <;> rfl
      have m : mean2 (s (n+1)) = add2 (mean2 (s n)) (mean2 Finite.Y) := rfl
      exact ⟨⟨ih.1, trivial, o⟩, by rw [m]; rcases ih.2 with e | e <;> rw [e]; exact .inr rfl; exact .inl rfl⟩
  refine ⟨s, fun n => n - 1, fun n _ => s (n-1), fun n => by show n - 1 ≤ n + 1 - 1; omega, fun n => rfl, fun n => ?_, fun n _ _ => .inl rfl, fun a b e => ?_, fun n => ⟨Past.comb_XY 0 1 (by decide) (by decide) n, (al n).1⟩⟩
  · cases n with
    | zero => exact .inl ⟨0, rfl⟩
    | succ n => exact .inr ⟨s n, Finite.Y, .inr (.inr rfl), .inl ⟨1, rfl⟩, rfl⟩
  · have := congrArg Finite.size e; rw [show s a = Finite.comb (.start 0) (.start 1) a from rfl, show s b = Finite.comb (.start 0) (.start 1) b from rfl, Past.comb_size, Past.comb_size] at this; omega
/-! ## 7. No mark, no hand, no mind: if every two others that are present act at once -/
/-- one round: what was there stays, and every two others there have acted -/
def allAt : Nat → Item → Prop | 0, w => w = Finite.X ∨ w = Finite.Y | n+1, w => allAt n w ∨ ∃ u v, allAt n u ∧ allAt n v ∧ B2 (mean2 u) (mean2 v) = true ∧ w = .made u v
theorem all_at_once : (∀ x, XY x → Allowed mean2 B2 x → ∃ n, allAt n x) ∧ ∀ n x, allAt n x → XY x ∧ Allowed mean2 B2 x := by
  have up : ∀ k n x, allAt n x → allAt (n+k) x := fun k n x h => by induction k with | zero => exact h | succ k ih => exact .inl ih
  constructor
  · intro x; induction x with
    | start i =>
      intro xy _; rcases (by have : i < 2 := xy; omega : i = 0 ∨ i = 1) with e | e <;> subst e
      · exact ⟨0, .inl rfl⟩
      · exact ⟨0, .inr rfl⟩
    | made u v iu iv =>
      intro xy a; obtain ⟨n, hu⟩ := iu xy.1 a.1; obtain ⟨m, hv⟩ := iv xy.2 a.2.1
      exact ⟨n+m+1, .inr ⟨u, v, up m n u hu, by rw [Nat.add_comm]; exact up n m v hv, a.2.2, rfl⟩⟩
  · intro n; induction n with
    | zero => intro x h; rcases h with e | e <;> subst e; exact ⟨(by decide : 0 < 2), trivial⟩; exact ⟨(by decide : 1 < 2), trivial⟩
    | succ n ih => intro x h; rcases h with h | ⟨u, v, hu, hv, o, e⟩; exact ih x h; subst e; exact ⟨⟨(ih u hu).1, (ih v hv).1⟩, (ih u hu).2, (ih v hv).2, o⟩
#print axioms list_once_misses
#print axioms things_view_misses
#print axioms hand_and_back
#print axioms marks_once
#print axioms reach_needed
#print axioms mark_falls_behind
#print axioms one_act_a_tick
#print axioms two_hands_no_free_start
#print axioms once_each_is_met
#print axioms all_at_once
end Audit17
