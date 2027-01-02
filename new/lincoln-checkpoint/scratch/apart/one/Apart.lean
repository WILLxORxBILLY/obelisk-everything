/-
Apart.lean -- a mark that looks at one thing at a time never does everything. Lean 4.15.0 core only. No `sorry`. Imports GoBack.
Section 1 is the auditor's proof of `GoBack.list_once_misses` with one change. Sections 2 to 5: the Lincoln session.
-/
import GoBack
namespace Apart
open Finite (Item Allowed T root things leaves Cut lf fits)
open Past (mean2 B2 add2 XY oth kept)
open GoBack (Avail Now trees_apart tree_good lf_fact nodup_map)
/-! ## 1. If all places but finitely many are left behind for good, something is left out -/
/-- As `GoBack.list_once_misses`, but the marks need not go forward: it is enough that each place outside a finite list C is, from some moment on, never visited again. The proof is the auditor's, with this one change. -/
theorem left_behind_misses (K m : Nat) (L H : Nat → List Item) (g : Nat → Nat → Nat) (C : List Nat)
    (grow : ∀ n, ∃ N, L (n+1) = L n ++ N ∧ ∀ w, w ∈ N → Now K (L n) (H n) (g n) w)
    (hand : ∀ (n : Nat) (w : Item), w ∈ H (n+1) → Now K (L n) (H n) (g n) w) (len : ∀ n, (H n).length ≤ m)
    (left : ∀ p, p ∉ C → ∃ T, ∀ n, T ≤ n → ∀ k, k < K → g n k ≠ p)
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
  have zs : ∀ p : Nat, ∃ z : Item, ∀ (n : Nat) (w : Item), (L n)[p]? = some w → w = z := fun p => by
    by_cases h : ∃ (n : Nat) (w : Item), (L n)[p]? = some w
    · obtain ⟨n0, z, h⟩ := h
      refine ⟨z, fun n w e => ?_⟩
      have a := keep (Nat.le_max_left n0 n) h; have b := keep (Nat.le_max_right n0 n) e; rw [a] at b; exact (Option.some.inj b).symm
    · exact ⟨Finite.X, fun n w e => absurd ⟨n, w, e⟩ h⟩
  let z : Nat → Item := fun p => Classical.choose (zs p)
  have hz : ∀ (p n : Nat) (w : Item), (L n)[p]? = some w → w = z p := fun p => Classical.choose_spec (zs p)
  let Z : List Item := C.map z
  -- after some moment a made thing is at a mark only if it is in Z
  have away1 : ∀ w, Finite.isMade w = true → ∃ T, ∀ n, T ≤ n → ∀ k, k < K → (L n)[g n k]? = some w → w ∈ Z := by
    intro w mw
    by_cases h : ∃ (n0 p : Nat), (L n0)[p]? = some w
    · obtain ⟨n0, p, h⟩ := h
      have uniq : ∀ (n q : Nat), (L n)[q]? = some w → q = p := fun n q e => once _ q p w mw (keep (Nat.le_max_right n0 n) e) (keep (Nat.le_max_left n0 n) h)
      by_cases q : p ∈ C
      · exact ⟨0, fun _ _ _ _ _ => List.mem_map.mpr ⟨p, q, (hz p n0 w h).symm⟩⟩
      · obtain ⟨T, h'⟩ := left p q; exact ⟨T, fun n hn k hk e => absurd (uniq n _ e) (h' n hn k hk)⟩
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
  -- m + (length of C) + 1 trees that have nothing in common; one of them is nowhere at hand at T0
  let ht := 2 * m + 1
  let W := (List.range (m+C.length+1)).flatMap (fun j => things (T ht 0 j))
  have mdW : ∀ j x, x ∈ things (T ht 0 j) → Finite.isMade x = true := fun j x hx => (Finite.T_kinds ht 0 j x hx).1
  obtain ⟨T0, aw⟩ := away W (fun w hw => by obtain ⟨j, _, h⟩ := List.mem_flatMap.mp hw; exact mdW j w h)
  have free : ∃ j, j < m+C.length+1 ∧ ∀ x, x ∈ things (T ht 0 j) → x ∉ H T0 ∧ x ∉ Z := by
    apply Classical.byContradiction; intro no
    have ex : ∀ j, ∃ x, x ∈ things (T ht 0 j) ∧ (j < m+C.length+1 → x ∈ H T0 ++ Z) := fun j => by
      by_cases hj : j < m+C.length+1
      · apply Classical.byContradiction; intro q
        exact no ⟨j, hj, fun x hx => ⟨fun a => q ⟨x, hx, fun _ => List.mem_append.mpr (.inl a)⟩, fun a => q ⟨x, hx, fun _ => List.mem_append.mpr (.inr a)⟩⟩⟩
      · exact ⟨_, Finite.root_in _, fun h => absurd h hj⟩
    have := fits ((List.range (m+C.length+1)).map (fun j => Classical.choose (ex j))) (H T0 ++ Z)
      (nodup_map (fun a b ne e => ne (trees_apart (Classical.choose_spec (ex a)).1 (by rw [e]; exact (Classical.choose_spec (ex b)).1))) (List.nodup_range _))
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
    have := fits ((List.range (old.length+1)).map p) old (nodup_map (fun a b ne e => ne (by injection e with _ q; rw [← Finite.num_lf 1 a, q, Finite.num_lf])) (List.nodup_range _))
      (fun x hx => by obtain ⟨i, _, e⟩ := List.mem_map.mp hx; subst e; exact Classical.byContradiction (fun q => no ⟨i, q⟩))
    simp at this; omega
  obtain ⟨i, fresh⟩ := fresh
  have g1 := tree_good ht j; have g2 := lf_fact i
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
/-! ## 2. A mark that is steered by itself alone is trapped, or it leaves every place behind -/
/-- A finite mind steers one mark. At each moment it rests, or it moves: its next state and place are any function F of its state, its place, and the thing there (the whole thing, not only its meaning).
It is not told where the list ends: at an empty place it can only rest. It may rest at any other moment too, as long as you like. Then all places but finitely many are, from some moment on, never visited again. -/
theorem alone {Q : Type} (l : List Q) (fin : ∀ q, q ∈ l) (F : Q → Nat → Item → Q × Nat) (L : Nat → List Item) (grow : ∀ n, ∃ N, L (n+1) = L n ++ N) (s : Nat → Q × Nat)
    (walk : ∀ n, s (n+1) = s n ∨ ∃ u, (L n)[(s n).2]? = some u ∧ s (n+1) = F (s n).1 (s n).2 u) : ∃ C : List Nat, ∀ p, p ∉ C → ∃ T, ∀ n, T ≤ n → (s n).2 ≠ p := by
  have keep : ∀ {n k p : Nat} {w : Item}, (L n)[p]? = some w → (L (n+k))[p]? = some w := by
    intro n k p w e; induction k with
    | zero => exact e
    | succ k ih => obtain ⟨N, q⟩ := grow (n+k); obtain ⟨lt, _⟩ := List.getElem?_eq_some_iff.mp ih; rw [← Nat.add_assoc, q, List.getElem?_append_left lt, ih]
  have zs : ∀ p : Nat, ∃ z : Item, ∀ (n : Nat) (w : Item), (L n)[p]? = some w → w = z := fun p => by
    by_cases h : ∃ (n : Nat) (w : Item), (L n)[p]? = some w
    · obtain ⟨n0, z, h⟩ := h
      refine ⟨z, fun n w e => ?_⟩
      have a := keep (k := n) h; have b := keep (k := n0) e; rw [Nat.add_comm] at b; rw [a] at b; exact (Option.some.inj b).symm
    · exact ⟨Finite.X, fun n w e => absurd ⟨n, w, e⟩ h⟩
  let z : Nat → Item := fun p => Classical.choose (zs p)
  have hz : ∀ (p n : Nat) (w : Item), (L n)[p]? = some w → w = z p := fun p => Classical.choose_spec (zs p)
  -- the route, without the rests: it is fixed by the first state alone, because a place never changes its thing
  let O : Nat → Q × Nat := fun j => Nat.rec (s 0) (fun _ c => F c.1 c.2 (z c.2)) j
  have O1 : ∀ j, O (j+1) = F (O j).1 (O j).2 (z (O j).2) := fun _ => rfl
  have on : ∃ J : Nat → Nat, (∀ n, s n = O (J n)) ∧ ∀ n, J n ≤ J (n+1) ∧ J (n+1) ≤ J n + 1 := by
    have st : ∀ (n j : Nat), s n = O j → ∃ j', s (n+1) = O j' ∧ j ≤ j' ∧ j' ≤ j + 1 := by
      intro n j e; rcases walk n with h | ⟨u, hu, h⟩
      · exact ⟨j, h.trans e, Nat.le_refl _, Nat.le_succ _⟩
      · exact ⟨j+1, by rw [h, O1, ← e, hz _ _ _ hu], Nat.le_succ _, Nat.le_refl _⟩
    let J : (n : Nat) → {j : Nat // s n = O j} := fun n => Nat.rec ⟨0, rfl⟩ (fun n j => ⟨Classical.choose (st n j.1 j.2), (Classical.choose_spec (st n j.1 j.2)).1⟩) n
    exact ⟨fun n => (J n).1, fun n => (J n).2, fun n => (Classical.choose_spec (st n (J n).1 (J n).2)).2⟩
  obtain ⟨J, hJ, up⟩ := on
  by_cases rep : ∃ i j, i < j ∧ O i = O j
  · -- the route comes back to where it was: then it goes round for ever
    obtain ⟨i, j, lt, e⟩ := rep
    have round : ∀ k, ∃ r, r < j ∧ O k = O r := by
      intro k; induction k with
      | zero => exact ⟨0, by omega, rfl⟩
      | succ k ih =>
        obtain ⟨r, hr, q⟩ := ih
        have n1 : O (k+1) = O (r+1) := by rw [O1, O1, q]
        by_cases c : r + 1 < j
        · exact ⟨r+1, c, n1⟩
        · have : r + 1 = j := by omega
          exact ⟨i, lt, by rw [n1, this, e]⟩
    refine ⟨(List.range j).map (fun r => (O r).2), fun p hp => ⟨0, fun n _ q => hp ?_⟩⟩
    obtain ⟨r, hr, e'⟩ := round (J n); exact List.mem_map.mpr ⟨r, List.mem_range.mpr hr, by rw [← e', ← hJ, q]⟩
  · -- it never does: then each place is visited at most once in each state
    have inj : ∀ i j, O i = O j → i = j := fun i j e => by
      rcases Nat.lt_trichotomy i j with c | c | c
      · exact absurd ⟨i, j, c, e⟩ rep
      · exact c
      · exact absurd ⟨j, i, c, e.symm⟩ rep
    have few : ∀ p, ∃ B, ∀ j, (O j).2 = p → j < B := by
      intro p; apply Classical.byContradiction; intro no
      have many : ∀ B, ∃ j, B ≤ j ∧ (O j).2 = p := fun B => Classical.byContradiction (fun c => no ⟨B, fun j e => Nat.lt_of_not_le (fun q => c ⟨j, q, e⟩)⟩)
      have lists : ∀ k, ∃ js : List Nat, js.length = k ∧ js.Nodup ∧ (∀ j, j ∈ js → (O j).2 = p) ∧ ∃ b, ∀ j, j ∈ js → j < b := by
        intro k; induction k with
        | zero => exact ⟨[], rfl, List.nodup_nil, fun j h => absurd h (List.not_mem_nil _), 0, fun j h => absurd h (List.not_mem_nil _)⟩
        | succ k ih =>
          obtain ⟨js, h1, h2, h3, b, h4⟩ := ih; obtain ⟨j, hj, e⟩ := many b
          refine ⟨j :: js, by rw [List.length_cons, h1], List.nodup_cons.mpr ⟨fun m => by have := h4 j m; omega, h2⟩, fun i hi => (List.mem_cons.mp hi).elim (fun q => q ▸ e) (h3 i), j+1, fun i hi => (List.mem_cons.mp hi).elim (fun q => by omega) (fun m => by have := h4 i m; omega)⟩
      obtain ⟨js, h1, h2, h3, _⟩ := lists (l.length + 1)
      have nd : ∀ js : List Nat, js.Nodup → (∀ j, j ∈ js → (O j).2 = p) → (js.map (fun j => (O j).1)).Nodup := by
        intro js; induction js with
        | nil => exact fun _ _ => List.nodup_nil
        | cons a js ih =>
          intro h at_; have h := List.nodup_cons.mp h
          refine List.nodup_cons.mpr ⟨fun m => ?_, ih h.2 (fun j hj => at_ j (List.mem_cons_of_mem _ hj))⟩
          obtain ⟨b, hb, e⟩ := List.mem_map.mp m
          exact h.1 (inj b a (Prod.ext e ((at_ b (List.mem_cons_of_mem _ hb)).trans (at_ a (List.mem_cons_self _ _)).symm)) ▸ hb)
      have := @fits Q (fun a b => Classical.propDecidable _) (js.map (fun j => (O j).1)) l (nd js h2 h3) (fun x _ => fin x)
      rw [List.length_map, h1] at this; omega
    have mono : ∀ n k, J n ≤ J (n+k) := by intro n k; induction k with | zero => exact Nat.le_refl _ | succ k ih => exact Nat.le_trans ih (up _).1
    by_cases bd : ∃ B, ∀ n, J n ≤ B
    · obtain ⟨B, hB⟩ := bd
      refine ⟨(List.range (B+1)).map (fun r => (O r).2), fun p hp => ⟨0, fun n _ q => hp ?_⟩⟩
      exact List.mem_map.mpr ⟨J n, List.mem_range.mpr (by have := hB n; omega), by rw [← hJ, q]⟩
    · refine ⟨[], fun p _ => ?_⟩
      obtain ⟨B, hB⟩ := few p
      have : ∃ T, B ≤ J T := Classical.byContradiction (fun c => bd ⟨B, fun n => Nat.le_of_lt (Nat.lt_of_not_le (fun q => c ⟨n, q⟩))⟩)
      obtain ⟨T, hT⟩ := this
      refine ⟨T, fun n hn q => ?_⟩
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
      have a := hB (J (T+k)) (by rw [← hJ, q]); have b := mono T k; omega
/-! ## 3. Any number of marks, each steered by itself -/
/-- **Looking at one thing at a time is not enough.** Any fixed number K of marks; mark k has its own finite mind, which sees its own place and the whole thing there, and may send the mark anywhere, by any rule, or let it rest.
Any fixed number m of hands, and which acts happen, steered by anything at all. Each thing is on the list once. Then something the law allows is never made. -/
theorem apart_misses (K m : Nat) (L H : Nat → List Item) (Q : Nat → Type) (fin : ∀ k, ∃ l : List (Q k), ∀ q, q ∈ l) (F : ∀ k, Q k → Nat → Item → Q k × Nat) (s : ∀ k, Nat → Q k × Nat)
    (walk : ∀ k, k < K → ∀ n, s k (n+1) = s k n ∨ ∃ u, (L n)[(s k n).2]? = some u ∧ s k (n+1) = F k (s k n).1 (s k n).2 u)
    (grow : ∀ n, ∃ N, L (n+1) = L n ++ N ∧ ∀ w, w ∈ N → Now K (L n) (H n) (fun k => (s k n).2) w)
    (hand : ∀ (n : Nat) (w : Item), w ∈ H (n+1) → Now K (L n) (H n) (fun k => (s k n).2) w) (len : ∀ n, (H n).length ≤ m)
    (once : ∀ (n a b : Nat) (w : Item), Finite.isMade w = true → (L n)[a]? = some w → (L n)[b]? = some w → a = b) :
    ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ L n ∧ x ∉ H n := by
  have each : ∀ J, J ≤ K → ∃ C : List Nat, ∀ p, p ∉ C → ∃ T, ∀ n, T ≤ n → ∀ k, k < J → (s k n).2 ≠ p := by
    intro J; induction J with
    | zero => exact fun _ => ⟨[], fun p _ => ⟨0, fun n _ k h => absurd h (Nat.not_lt_zero _)⟩⟩
    | succ J ih =>
      intro hJ; obtain ⟨C, h⟩ := ih (by omega); obtain ⟨l, fl⟩ := fin J
      obtain ⟨C', h'⟩ := alone l fl (F J) L (fun n => (grow n).imp (fun _ q => q.1)) (s J) (walk J (by omega))
      refine ⟨C ++ C', fun p hp => ?_⟩
      obtain ⟨T, a⟩ := h p (fun q => hp (List.mem_append.mpr (.inl q))); obtain ⟨T', a'⟩ := h' p (fun q => hp (List.mem_append.mpr (.inr q)))
      refine ⟨max T T', fun n hn k hk => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hk with q | q
      · exact a n (by omega) k q
      · subst q; exact a' n (by omega)
  obtain ⟨C, left⟩ := each K (Nat.le_refl _)
  exact left_behind_misses K m L H (fun n k => (s k n).2) C grow hand len left once
/-! ## 4. A mind that is told all the meanings at hand (decision 4), and nothing else -/
abbrev Ch := Bool × Bool
/-- what a mind can point at: a start thing (x is 0, y is 1), a hand by its number, the thing at the mark -/
inductive Who | st (y : Bool) | hand (j : Nat) | here
/-- what a hand holds next: something pointed at, or what two of those make -/
inductive Src | old (w : Who) | new (u v : Who)
/-- A mind with m hands. It is told the meaning of the thing at the mark and the meanings of all things in its hands. It says: next state, which pairs act, what each hand holds next, and where the mark goes (any rule of the mark's own place). -/
structure Mind (Q : Type) where
  start : Q
  next : Q → Ch → List Ch → Q × List (Who × Who) × (Nat → Src) × (Nat → Nat)
structure World (Q : Type) where
  q : Q
  hand : Nat → Item
  list : List Item
  place : Nat
def stt : Bool → Item | false => Finite.X | true => Finite.Y
def thing (m : Nat) (h : Nat → Item) (u : Item) : Who → Item | .st y => stt y | .hand j => if j < m then h j else Finite.X | .here => u
def get (m : Nat) (h : Nat → Item) (u : Item) : Src → Item | .old w => thing m h u w | .new a b => .made (thing m h u a) (thing m h u b)
def told (m : Nat) (h : Nat → Item) : List Ch := (List.range m).map (fun j => mean2 (h j))
/-- each thing is on the list once -/
def put (L : List Item) (w : Item) : List Item := if w ∈ L then L else L ++ [w]
def acts (m : Nat) (h : Nat → Item) (u : Item) (ps : List (Who × Who)) : List Item := (ps.filter (fun p => oth (thing m h u p.1) (thing m h u p.2))).map (fun p => .made (thing m h u p.1) (thing m h u p.2))
/-- one tick; at the end of the list nothing is told and nothing happens -/
def tick {Q : Type} (m : Nat) (M : Mind Q) (w : World Q) : World Q :=
  match w.list[w.place]? with
  | none => w
  | some u => let a := M.next w.q (mean2 u) (told m w.hand); ⟨a.1, fun j => get m w.hand u (a.2.2.1 j), (acts m w.hand u a.2.1).foldl put w.list, a.2.2.2 w.place⟩
def run {Q : Type} (m : Nat) (M : Mind Q) : Nat → World Q | 0 => ⟨M.start, fun _ => Finite.X, [Finite.X, Finite.Y], 0⟩ | n+1 => tick m M (run m M n)
theorem put_all : ∀ (N L : List Item), L.Nodup → (N.foldl put L).Nodup ∧ ∃ M, N.foldl put L = L ++ M ∧ ∀ w, w ∈ M → w ∈ N
  | [], L, h => ⟨h, [], by simp, fun w h => h⟩
  | a :: N, L, h => by
      by_cases c : a ∈ L
      · have e : put L a = L := by unfold put; rw [if_pos c]
        obtain ⟨n, M, q, s⟩ := put_all N L h
        show (N.foldl put (put L a)).Nodup ∧ ∃ M, N.foldl put (put L a) = _ ∧ _; rw [e]; exact ⟨n, M, q, fun w hw => List.mem_cons_of_mem _ (s w hw)⟩
      · have e : put L a = L ++ [a] := by unfold put; rw [if_neg c]
        have h' : (L ++ [a]).Nodup := List.pairwise_append.mpr ⟨h, List.nodup_cons.mpr ⟨List.not_mem_nil _, List.nodup_nil⟩, fun x hx y hy q => c (by rw [← List.mem_singleton.mp hy, ← q]; exact hx)⟩
        obtain ⟨n, M, q, s⟩ := put_all N _ h'
        show (N.foldl put (put L a)).Nodup ∧ ∃ M, N.foldl put (put L a) = _ ∧ _; rw [e]
        refine ⟨n, a :: M, by rw [q, List.append_assoc]; rfl, fun w hw => (List.mem_cons.mp hw).elim (fun q => q ▸ List.mem_cons_self _ _) (fun hw => List.mem_cons_of_mem _ (s w hw))⟩
theorem place_once {L : List Item} (nd : L.Nodup) {a b : Nat} {w : Item} (ha : L[a]? = some w) (hb : L[b]? = some w) : a = b := by
  obtain ⟨la, ea⟩ := List.getElem?_eq_some_iff.mp ha; obtain ⟨lb, eb⟩ := List.getElem?_eq_some_iff.mp hb
  have p := List.pairwise_iff_getElem.mp nd
  rcases Nat.lt_trichotomy a b with l | l | l
  · exact absurd (ea.trans eb.symm) (p a b la lb l)
  · exact l
  · exact absurd (eb.trans ea.symm) (p b a lb la l)
/-- there are finitely many lists of m meanings -/
theorem lists (m : Nat) : ∃ l : List (List Ch), ∀ c : List Ch, c.length = m → c ∈ l := by
  induction m with
  | zero => exact ⟨[[]], fun c h => by rw [List.eq_nil_of_length_eq_zero h]; exact List.mem_singleton.mpr rfl⟩
  | succ m ih =>
    obtain ⟨l, h⟩ := ih
    refine ⟨[(true, true), (true, false), (false, true), (false, false)].flatMap (fun a => l.map (a :: ·)), fun c hc => ?_⟩
    cases c with
    | nil => cases hc
    | cons a c => exact List.mem_flatMap.mpr ⟨a, by obtain ⟨p, q⟩ := a; cases p <;> cases q <;> simp, List.mem_map.mpr ⟨c, h c (by simpa using hc), rfl⟩⟩
def mw (ms : List Ch) (u : Ch) : Who → Ch | .st y => mean2 (stt y) | .hand j => ms.getD j (mean2 Finite.X) | .here => u
def ms' (ms : List Ch) (u : Ch) : Src → Ch | .old w => mw ms u w | .new a b => add2 (mw ms u a) (mw ms u b)
theorem mw_ok (m : Nat) (h : Nat → Item) (u : Item) (w : Who) : mean2 (thing m h u w) = mw (told m h) (mean2 u) w := by
  cases w with
  | st y => rfl
  | here => rfl
  | hand j =>
    show mean2 (if j < m then h j else Finite.X) = (told m h).getD j _; unfold told
    by_cases c : j < m
    · rw [if_pos c]; simp [List.getD, c]
    · rw [if_neg c, show (List.map (fun j => mean2 (h j)) (List.range m)).getD j (mean2 Finite.X) = mean2 Finite.X from by
        have q : (List.map (fun j => mean2 (h j)) (List.range m))[j]? = none := List.getElem?_eq_none (by rw [List.length_map, List.length_range]; omega)
        simp only [List.getD_eq_getElem?_getD, q]; rfl]
theorem ms_ok (m : Nat) (h : Nat → Item) (u : Item) (s : Src) : mean2 (get m h u s) = ms' (told m h) (mean2 u) s := by
  cases s with
  | old w => exact mw_ok m h u w
  | new a b => show add2 (mean2 _) (mean2 _) = _; rw [mw_ok, mw_ok]; rfl
/-- **Meanings are not enough.** Any finite mind, told the meanings of all that is at hand (the thing at the mark, the things in its m hands), with a mark it may send anywhere by any rule of the mark's own place: something the law allows is never made. -/
theorem meanings_miss {Q : Type} (l : List Q) (fin : ∀ q, q ∈ l) (m : Nat) (M : Mind Q) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ n, x ∉ (run m M n).list := by
  have nd : ∀ n, (run m M n).list.Nodup := by
    intro n; induction n with
    | zero => show [Finite.X, Finite.Y].Nodup; decide
    | succ n ih => show (tick m M (run m M n)).list.Nodup; unfold tick; split; exact ih; exact (put_all _ _ ih).1
  -- the mind together with the meanings in its hands is again a finite mind
  let Q' := {c : Q × List Ch // c.2.length = m}
  obtain ⟨lc, hc⟩ := lists m
  let S : Nat → Q' := fun n => ⟨((run m M n).q, told m (run m M n).hand), by simp [told]⟩
  let F : Q' → Nat → Item → Q' × Nat := fun c p u => (⟨((M.next c.1.1 (mean2 u) c.1.2).1, (List.range m).map (fun j => ms' c.1.2 (mean2 u) ((M.next c.1.1 (mean2 u) c.1.2).2.2.1 j))), by simp⟩, (M.next c.1.1 (mean2 u) c.1.2).2.2.2 p)
  have fin' : ∃ l' : List Q', ∀ q, q ∈ l' := by
    let all := l.flatMap (fun q => lc.map (fun c => (q, c)))
    refine ⟨all.filterMap (fun c => if h : c.2.length = m then some ⟨c, h⟩ else none), fun q => List.mem_filterMap.mpr ⟨q.1, List.mem_flatMap.mpr ⟨q.1.1, fin _, List.mem_map.mpr ⟨q.1.2, hc _ q.2, rfl⟩⟩, by rw [dif_pos q.2]⟩⟩
  have av : ∀ n u, (run m M n).list[(run m M n).place]? = some u → ∀ w, Avail 1 (run m M n).list ((List.range m).map (run m M n).hand) (fun _ => (run m M n).place) (thing m (run m M n).hand u w) := by
    intro n u e w; cases w with
    | st y => cases y; exact .inl ⟨0, by decide, rfl⟩; exact .inl ⟨1, by decide, rfl⟩
    | here => exact .inr (.inr ⟨0, by decide, e⟩)
    | hand j =>
      show Avail _ _ _ _ (if j < m then _ else _); split
      · next c => exact .inr (.inl (List.mem_map.mpr ⟨j, List.mem_range.mpr c, rfl⟩))
      · exact .inl ⟨0, by decide, rfl⟩
  obtain ⟨x, a, b, h⟩ := apart_misses 1 m (fun n => (run m M n).list) (fun n => (List.range m).map (run m M n).hand) (fun _ => Q') (fun _ => fin') (fun _ => F) (fun _ n => (S n, (run m M n).place))
    (fun _ _ n => by
      show (S (n+1), (tick m M (run m M n)).place) = _ ∨ _
      cases e : (run m M n).list[(run m M n).place]? with
      | none =>
        have t : run m M (n+1) = run m M n := by show tick m M (run m M n) = _; unfold tick; rw [e]
        have t' : tick m M (run m M n) = run m M n := t
        refine .inl ?_; rw [t']; exact Prod.ext (Subtype.ext (by show ((run m M (n+1)).q, told m (run m M (n+1)).hand) = _; rw [t])) rfl
      | some u =>
        refine .inr ⟨u, rfl, ?_⟩
        have t : run m M (n+1) = ⟨(M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).1, fun j => get m (run m M n).hand u ((M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).2.2.1 j), (acts m (run m M n).hand u (M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).2.1).foldl put (run m M n).list, (M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).2.2.2 (run m M n).place⟩ := by
          show tick m M (run m M n) = _; unfold tick; rw [e]
        have t' : tick m M (run m M n) = _ := t
        refine Prod.ext (Subtype.ext ?_) (by show (tick m M (run m M n)).place = _; rw [t'])
        show ((run m M (n+1)).q, told m (run m M (n+1)).hand) = _; rw [t]
        refine Prod.ext rfl ?_
        show told m _ = (List.range m).map _; unfold told; exact List.map_congr_left (fun j _ => ms_ok m _ u _))
    (fun n => by
      show ∃ N, (tick m M (run m M n)).list = _ ∧ _
      unfold tick; split
      · exact ⟨[], by simp, fun w h => absurd h (List.not_mem_nil _)⟩
      · next u e =>
        obtain ⟨N, q, s⟩ := (put_all (acts m (run m M n).hand u (M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).2.1) _ (nd n)).2
        refine ⟨N, q, fun w hw => ?_⟩
        obtain ⟨p, _, e'⟩ := List.mem_map.mp (s w hw); exact .inr ⟨_, _, av n u e _, av n u e _, e'.symm⟩)
    (fun n w hw => by
      obtain ⟨j, hj, hw⟩ := List.mem_map.mp hw
      have hw : (tick m M (run m M n)).hand j = w := hw
      revert hw; unfold tick; split
      · exact fun hw => .inl (.inr (.inl (List.mem_map.mpr ⟨j, hj, hw⟩)))
      · next u e =>
        intro hw; have hw : get m (run m M n).hand u ((M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).2.2.1 j) = w := hw
        rw [← hw]; cases (M.next (run m M n).q (mean2 u) (told m (run m M n).hand)).2.2.1 j with
        | old v => exact .inl (av n u e v)
        | new v1 v2 => exact .inr ⟨_, _, av n u e v1, av n u e v2, rfl⟩)
    (fun n => by simp) (fun n p q w _ e1 e2 => place_once (nd n) e1 e2)
  exact ⟨x, a, b, fun n => (h n).1⟩
/-! ## 5. The limit is sharp: told where the list ends, the same mark does everything -/
theorem one_inj {i j : Nat} (e : Past.one i = Past.one j) : i = j := by
  have a := Past.long (i+j)
  have li : i < (kept (i+j)).length := by omega
  have lj : j < (kept (i+j)).length := by omega
  rw [Past.one_at li, Past.one_at lj] at e; exact GoBack.pl_inj (GoBack.kept_once (i+j)) li lj e
inductive P4 | a | b | c | d
/-- list, hand, place, state of mind -/
structure E where
  L : List Item
  h : Item
  p : Nat
  q : P4
/-- States: a, walk to the end; there jump to place I. b: take the thing there. c: walk to the end; there jump to place J. d: the hand acts on the thing there. The route depends on the state, the place, and whether the list ends here. -/
def estep (I J : Nat → Nat) (w : E) : E := match w.q, w.L[w.p]? with
  | .a, none => ⟨w.L, w.h, I w.p, .b⟩
  | .a, some _ => ⟨w.L, w.h, w.p+1, .a⟩
  | .b, some u => ⟨w.L, u, w.p+1, .c⟩
  | .c, some _ => ⟨w.L, w.h, w.p+1, .c⟩
  | .c, none => ⟨w.L, w.h, J w.p, .d⟩
  | .d, some u => ⟨w.L ++ (if oth w.h u then [.made w.h u] else []), w.h, w.p+1, .a⟩
  | _, none => w
def erun (I J : Nat → Nat) : Nat → E | 0 => ⟨[Finite.X, Finite.Y], Finite.X, 0, .a⟩ | n+1 => estep I J (erun I J n)
def W (n : Nat) : List Item := (List.range n).map Past.one
theorem W_at {n p : Nat} (h : p < n) : (W n)[p]? = some (Past.one p) := by simp [W, h]
theorem W_end (n : Nat) : (W n)[n]? = none := by simp [W]
/-- **One mark, one hand, a mind with four states, told only its own place and whether the list ends there: every allowed thing is made, each once.** The two rules I and J are fixed; they read a place number and nothing else. -/
theorem told_the_end : ∃ I J : Nat → Nat, (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (erun I J n).L) ∧ ∀ n, (erun I J n).L.Nodup ∧ ∀ x, x ∈ (erun I J n).L → XY x ∧ Allowed mean2 B2 x := by
  have mk : ∀ n, ∃ i j, 2 ≤ n → i < n ∧ j < n ∧ oth (Past.one i) (Past.one j) = true ∧ Past.one n = .made (Past.one i) (Past.one j) := fun n => by
    rcases Past.a_run_makes_all.1 n with ⟨i, hi, e⟩ | ⟨i, j, h⟩
    · refine ⟨0, 0, fun h => ?_⟩
      rcases (by omega : i = 0 ∨ i = 1) with q | q <;> subst q
      · have := one_inj (i := n) (j := 0) e; omega
      · have := one_inj (i := n) (j := 1) (e.trans (by decide)); omega
    · exact ⟨i, j, fun _ => h⟩
  let I : Nat → Nat := fun n => Classical.choose (mk n)
  let J : Nat → Nat := fun n => Classical.choose (Classical.choose_spec (mk n))
  have hIJ : ∀ n, 2 ≤ n → I n < n ∧ J n < n ∧ oth (Past.one (I n)) (Past.one (J n)) = true ∧ Past.one n = .made (Past.one (I n)) (Past.one (J n)) := fun n => Classical.choose_spec (Classical.choose_spec (mk n))
  have w2 : W 2 = [Finite.X, Finite.Y] := by decide
  have W1 : ∀ n, W (n+1) = W n ++ [Past.one n] := fun n => by simp [W, List.range_succ]
  -- walking to the end
  have walk : ∀ (q : P4) (qa : q = .a ∨ q = .c) (n : Nat) (h : Item) (t k p : Nat), p + k = n → erun I J t = ⟨W n, h, p, q⟩ → erun I J (t+k) = ⟨W n, h, n, q⟩ := by
    intro q qa n h t k; induction k generalizing t with
    | zero => intro p e r; have e : p = n := e; subst e; exact r
    | succ k ih =>
      intro p e r
      have s : erun I J (t+1) = ⟨W n, h, p+1, q⟩ := by
        show estep I J (erun I J t) = _; rw [r]; unfold estep; simp only [W_at (show p < n by omega)]
        rcases qa with c | c <;> subst c <;> rfl
      have := ih (t+1) (p+1) (by omega) s; rw [show t + (k+1) = t + 1 + k by omega]; exact this
  -- from the end of W n to the end of W (n+1)
  have round : ∀ n t h, 2 ≤ n → erun I J t = ⟨W n, h, n, .a⟩ → ∃ t' h', erun I J t' = ⟨W (n+1), h', n+1, .a⟩ := by
    intro n t h le r
    obtain ⟨hi, hj, o, e⟩ := hIJ n le
    have r1 : erun I J (t+1) = ⟨W n, h, I n, .b⟩ := by show estep I J (erun I J t) = _; rw [r]; unfold estep; simp only [W_end]
    have r2 : erun I J (t+1+1) = ⟨W n, Past.one (I n), I n + 1, .c⟩ := by show estep I J (erun I J (t+1)) = _; rw [r1]; unfold estep; simp only [W_at hi]
    have r3 := walk .c (.inr rfl) n _ _ (n - (I n + 1)) _ (by omega) r2
    generalize t + 1 + 1 + (n - (I n + 1)) = t3 at r3
    have r4 : erun I J (t3+1) = ⟨W n, Past.one (I n), J n, .d⟩ := by show estep I J (erun I J t3) = _; rw [r3]; unfold estep; simp only [W_end]
    have r5 : erun I J (t3+1+1) = ⟨W (n+1), Past.one (I n), J n + 1, .a⟩ := by
      show estep I J (erun I J (t3+1)) = _; rw [r4]; unfold estep; simp only [W_at hj]; rw [if_pos o, W1, e]
    exact ⟨_, _, walk .a (.inl rfl) (n+1) _ _ (n + 1 - (J n + 1)) _ (by omega) r5⟩
  have reach : ∀ n, ∃ t h, erun I J t = ⟨W (n+2), h, n+2, .a⟩ := by
    intro n; induction n with
    | zero => exact ⟨_, _, walk .a (.inl rfl) 2 Finite.X 0 2 0 rfl (by rw [w2]; rfl)⟩
    | succ n ih => obtain ⟨t, h, r⟩ := ih; exact round (n+2) t h (by omega) r
  have grow : ∀ n k, ∃ M, (erun I J (n+k)).L = (erun I J n).L ++ M := by
    intro n k; induction k with
    | zero => exact ⟨[], by simp⟩
    | succ k ih =>
      obtain ⟨M, e⟩ := ih
      have s : ∀ w, ∃ M, (estep I J w).L = w.L ++ M := fun w => by
        unfold estep; split <;> first | exact ⟨_, rfl⟩ | exact ⟨[], (List.append_nil _).symm⟩
      obtain ⟨M', e'⟩ := s (erun I J (n+k)); exact ⟨M ++ M', by show (estep I J (erun I J (n+k))).L = _; rw [e', e, List.append_assoc]⟩
  -- every list in the run is the front part of some W n
  have pre : ∀ n, ∃ k M, W k = (erun I J n).L ++ M := by
    have late : ∀ n, ∃ t h, n ≤ t ∧ ∃ k, erun I J t = ⟨W k, h, k, .a⟩ := by
      intro n; induction n with
      | zero => obtain ⟨t, h, r⟩ := reach 0; exact ⟨t, h, Nat.zero_le _, 2, r⟩
      | succ n ih =>
        obtain ⟨t, h, le, k, r⟩ := ih
        rcases Nat.lt_or_ge n t with c | c
        · exact ⟨t, h, c, k, r⟩
        · have : t = n := by omega
          subst this
          have k2 : 2 ≤ k := by
            obtain ⟨M, e⟩ := grow 0 t; rw [Nat.zero_add, r] at e
            have := congrArg List.length e; simp [W, erun] at this; omega
          obtain ⟨t', h', r'⟩ := round k t h k2 r
          refine ⟨t', h', ?_, k+1, r'⟩
          rcases Nat.lt_or_ge t t' with d | d
          · exact d
          · exfalso; obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le d; obtain ⟨M, e⟩ := grow t' j; rw [r, r'] at e
            have := congrArg List.length e; simp [W] at this; omega
    intro n; obtain ⟨t, h, le, k, r⟩ := late n; obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le le; obtain ⟨M, e⟩ := grow n j; rw [r] at e; exact ⟨k, M, e⟩
  refine ⟨I, J, fun x xy a => ?_, fun n => ?_⟩
  · obtain ⟨n, e⟩ := Past.a_run_makes_all.2 x xy a; obtain ⟨t, h, r⟩ := reach n
    exact ⟨t, by rw [r]; exact List.mem_map.mpr ⟨n, List.mem_range.mpr (by omega), e⟩⟩
  · obtain ⟨k, M, e⟩ := pre n
    have nd : (W k).Nodup := GoBack.nodup_map (fun a b ne q => ne (one_inj q)) (List.nodup_range _)
    refine ⟨by rw [e] at nd; exact (List.pairwise_append.mp nd).1, fun x hx => ?_⟩
    have m : x ∈ W k := by rw [e]; exact List.mem_append.mpr (.inl hx)
    obtain ⟨i, _, q⟩ := List.mem_map.mp m
    obtain ⟨b, r⟩ := Past.marks_are_kept i
    refine Past.two_marks.2 b x ?_
    rw [r, ← q]; show Past.one i ∈ kept i; unfold Past.one; rw [Past.getD_get _ _ (Past.long i)]; exact List.getElem_mem _
#print axioms left_behind_misses
#print axioms alone
#print axioms apart_misses
#print axioms meanings_miss
#print axioms told_the_end
end Apart
