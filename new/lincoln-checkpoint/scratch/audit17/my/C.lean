import One
namespace Audit17
open Finite (Item Allowed T root things leaves Cut lf fits)
open Past (mean2 B2 add2 XY)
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
#print axioms reach_needed
#print axioms mark_falls_behind
#print axioms one_act_a_tick
end Audit17
