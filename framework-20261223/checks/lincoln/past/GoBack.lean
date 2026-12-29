/-
GoBack.lean -- if each thing is on the list once, leaving nothing out needs a mark that goes back; and one such mark with one hand is enough. Lean 4.15.0 core only. No `sorry`. Imports Past.
By the independent auditor of round 17 (sections 1, 2, 3) and by the Lincoln session (the two lemmas before section 1, and kept_once in section 2). Cut from the audited files; names only were changed.
-/
import Past
namespace GoBack
open Finite (Item Allowed T root things leaves Cut lf fits)
open Past (mean2 B2 add2 XY kept pairs oth)
theorem lf_fact (i : Nat) : (XY (lf 0 i) ∧ Allowed mean2 B2 (lf 0 i) ∧ mean2 (lf 0 i) = (true, false)) ∧ (XY (lf 1 i) ∧ Allowed mean2 B2 (lf 1 i) ∧ mean2 (lf 1 i) = (false, true)) := by
  have a := fun m (h : m < 3) => Finite.allowed add2 B2 mean2 (fun _ _ => rfl) (true, false) (false, true) rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl 0 m i h
  exact ⟨⟨(Past.T_facts 0 0 i).2.1, (a 0 (by decide)).1, (a 0 (by decide)).2⟩, ⟨(Past.T_facts 0 1 i).2.1, (a 1 (by decide)).1, (a 1 (by decide)).2⟩⟩
theorem nodup_map {A B : Type} {f : A → B} (inj : ∀ a b, a ≠ b → f a ≠ f b) : ∀ {l : List A}, l.Nodup → (l.map f).Nodup
  | [], _ => List.nodup_nil
  | a :: l, h => by
      have h := List.nodup_cons.mp h
      exact List.nodup_cons.mpr ⟨fun k => by obtain ⟨b, hb, e⟩ := List.mem_map.mp k; exact inj b a (fun q => h.1 (q ▸ hb)) e, nodup_map inj h.2⟩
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
theorem tree_good (h j : Nat) : XY (root (T h 0 j)) ∧ Allowed mean2 B2 (root (T h 0 j)) ∧ mean2 (root (T h 0 j)) = (true, false) := by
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

/-! ## 2. The run of the two marks makes nothing twice -/
def pl (b i : Nat) : Item := (Past.kept b).getD i Finite.X
theorem origin : ∀ b u v, .made u v ∈ Past.kept b → ∃ i j, i < b ∧ j < b ∧ pl b i = u ∧ pl b j = v := by
  intro b; induction b with
  | zero => intro u v h; simp [Past.kept, Finite.X, Finite.Y] at h
  | succ b ih =>
    intro u v h
    have up : ∀ i, i ≤ b → pl (b+1) i = pl b i := fun i hi => Past.place_kept (Nat.le_succ b) (Nat.lt_of_le_of_lt hi (Past.long b))
    rcases List.mem_append.mp h with h | h
    · obtain ⟨i, j, hi, hj, e1, e2⟩ := ih u v h; exact ⟨i, j, by omega, by omega, by rw [up i (by omega), e1], by rw [up j (by omega), e2]⟩
    · obtain ⟨a, ha, h⟩ := List.mem_flatMap.mp h; have ha := List.mem_range.mp ha
      obtain ⟨_, e | e⟩ := Past.mem_pairs h <;> injection e with e1 e2
      · exact ⟨a, b, by omega, by omega, by rw [up a (by omega), e1]; rfl, by rw [up b (Nat.le_refl b), e2]; rfl⟩
      · exact ⟨b, a, by omega, by omega, by rw [up b (Nat.le_refl b), e1]; rfl, by rw [up a (by omega), e2]; rfl⟩
theorem pl_inj {b i j : Nat} (nd : (Past.kept b).Nodup) (hi : i < (Past.kept b).length) (hj : j < (Past.kept b).length) (e : pl b i = pl b j) : i = j := by
  unfold pl at e; rw [Past.getD_get _ _ hi, Past.getD_get _ _ hj] at e
  have p := List.pairwise_iff_getElem.mp nd
  rcases Nat.lt_trichotomy i j with l | l | l
  · exact absurd e (p i j hi hj l)
  · exact l
  · exact absurd e.symm (p j i hj hi l)
/-- **In the run of the two marks nothing is made twice.** -/
theorem kept_once : ∀ b, (Past.kept b).Nodup := by
  intro b; induction b with
  | zero => decide
  | succ b nd =>
    have lb := Past.long b
    have inj : ∀ i j, i ≤ b → j ≤ b → pl b i = pl b j → i = j := fun i j hi hj e => pl_inj nd (by omega) (by omega) e
    refine List.pairwise_append.mpr ⟨nd, ?_, fun x hx y hy e => ?_⟩
    · have go : ∀ n, n ≤ b → ((List.range n).flatMap (fun a => Past.pairs (Past.kept b) a b)).Nodup := by
        intro n; induction n with
        | zero => intro _; exact List.nodup_nil
        | succ n ih =>
          intro hn; rw [List.range_succ, List.flatMap_append]
          refine List.pairwise_append.mpr ⟨ih (by omega), ?_, fun x hx y hy e => ?_⟩
          · simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil]; unfold Past.pairs; split
            · refine List.nodup_cons.mpr ⟨fun h => ?_, List.nodup_cons.mpr ⟨List.not_mem_nil _, List.nodup_nil⟩⟩
              have h := List.mem_singleton.mp h; injection h with h1 _
              have := inj n b (by omega) (Nat.le_refl b) h1; omega
            · exact List.nodup_nil
          · subst e
            simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil] at hy
            obtain ⟨a, ha, hx⟩ := List.mem_flatMap.mp hx; have ha := List.mem_range.mp ha
            obtain ⟨_, e | e⟩ := Past.mem_pairs hx <;> obtain ⟨_, e' | e'⟩ := Past.mem_pairs hy <;> rw [e] at e' <;> injection e' with h1 h2
            · have := inj a n (by omega) (by omega) h1; omega
            · have := inj a b (by omega) (by omega) h1; omega
            · have := inj a b (by omega) (by omega) h2; omega
            · have := inj a n (by omega) (by omega) h2; omega
      exact go b (Nat.le_refl b)
    · subst e
      obtain ⟨a, ha, hy⟩ := List.mem_flatMap.mp hy; have ha := List.mem_range.mp ha
      obtain ⟨_, e | e⟩ := Past.mem_pairs hy <;> subst e <;> obtain ⟨i, j, hi, hj, h1, h2⟩ := origin b _ _ hx
      · have := inj j b (by omega) (Nat.le_refl b) h2; omega
      · have := inj i b (by omega) (Nat.le_refl b) h1; omega
/-! ## 3. One mark that may go back to the front, one hand, one question, nothing made twice -/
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
            have := pl_inj (kept_once b) (show a < (kept b).length by omega) lb q; omega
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
  · obtain ⟨M, e⟩ := pre n; have := kept_once n; rw [e] at this; exact (List.pairwise_append.mp this).1
/-! ## 4. The two marks: nothing twice at every moment (kept_once says it only at the ends of rounds) -/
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
  have := kept_once n; rw [e] at q; have q : kept n = (Past.marks n).1 ++ M := q; rw [q] at this; exact (List.pairwise_append.mp this).1
#print axioms list_once_misses
#print axioms kept_once
#print axioms hand_and_back
#print axioms marks_once
end GoBack
