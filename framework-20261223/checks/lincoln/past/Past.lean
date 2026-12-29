/-
Past.lean -- every two others may act. What does it take to leave nothing out? Lean 4.15.0 core only. No `sorry`. Imports only Finite.
It replaces the statements in Tie.lean, Back.lean and Audit16.lean that said "allowed" without "made of x and y only": those were too weak, because a third start thing met them.
Sections 1, 3 and 4 are for the most part the work of the independent auditor (audit 16). `XY x` = made of x and y only. `Allowed` = made of two others at every step.
-/
import Finite
namespace Past
open Finite (Item size size_pos Allowed root T)
def add2 (x y : Bool × Bool) : Bool × Bool := (xor x.1 y.1, xor x.2 y.2)
def B2 (x y : Bool × Bool) : Bool := xor (x.1 && y.2) (x.2 && y.1)
def mean2 : Finite.Item → Bool × Bool | .start 0 => (true, false) | .start _ => (false, true) | .made a b => add2 (mean2 a) (mean2 b)
/-! ## 1. How much must be held -/
/-- like `Finite.Reach`, but every act is between two others -/
inductive ReachB (mean : Item → V) (B : V → V → Bool) (k : Nat) : List Item → Prop where
  | none : ReachB mean B k []
  | pick {H} (i : Nat) : ReachB mean B k H → i < 2 → H.length < k → ReachB mean B k (.start i :: H)
  | act {H} (H' : List Item) (u v : Item) : ReachB mean B k H → u ∈ H → v ∈ H → B (mean u) (mean v) = true → (∀ x, x ∈ H' → x ∈ H) → H'.length < k → ReachB mean B k (.made u v :: H')
  | drop {H} (H' : List Item) : ReachB mean B k H → (∀ x, x ∈ H' → x ∈ H) → H'.length ≤ k → ReachB mean B k H'
theorem reachB_reach {mean : Item → V} {k : Nat} {H : List Item} (r : ReachB mean B k H) : Finite.Reach k H := by
  induction r with
  | none => exact .none
  | pick i _ a b ih => exact .pick i ih a b
  | act H' u v _ hu hv _ s l ih => exact .act H' u v ih hu hv s l
  | drop H' _ s l ih => exact .drop H' ih s l
/-- made of x and y only -/
def XY : Item → Prop | .start i => i < 2 | .made u v => XY u ∧ XY v
/-- the Ershov number: 1 for a start thing; the bigger of the two makers' numbers, and one more if they are equal -/
def tree : Item → Nat | .start _ => 1 | .made u v => if tree u = tree v then tree u + 1 else max (tree u) (tree v)
theorem tree_pos : ∀ x, 0 < tree x
  | .start _ => Nat.one_pos
  | .made u v => by have := tree_pos u; unfold tree; split <;> omega
/-- **Enough: an allowed thing can be made while holding as many things as its Ershov number,** next to anything else that is held. Only allowed acts are used. -/
theorem tree_enough {mean : Item → V} {k : Nat} : ∀ x C, XY x → Allowed mean B x → ReachB mean B k C → C.length + tree x ≤ k → ReachB mean B k (x :: C)
  | .start i, C, xy, _, r, le => .pick i r xy (by simp only [tree] at le; omega)
  | .made u v, C, xy, a, r, le => by
      have pu := tree_pos u; have pv := tree_pos v
      have ends : ∀ G, ReachB mean B k G → u ∈ G → v ∈ G → (∀ x, x ∈ C → x ∈ G) → ReachB mean B k (.made u v :: C) := fun G g hu hv s =>
        .act C u v g hu hv a.2.2 s (by have := tree_pos (.made u v); omega)
      by_cases c : tree v < tree u
      · have le : C.length + tree u ≤ k := by simp only [tree] at le; rw [if_neg (by omega)] at le; omega
        have r1 := tree_enough u C xy.1 a.1 r le
        have r2 := tree_enough v (u :: C) xy.2 a.2.1 r1 (by simp only [List.length_cons]; omega)
        exact ends _ r2 (by simp) (by simp) (fun x h => by simp [h])
      · have le : C.length + tree v ≤ k ∧ C.length + 1 + tree u ≤ k := by
          simp only [tree] at le; by_cases e : tree u = tree v
          · rw [if_pos e] at le; omega
          · rw [if_neg e] at le; omega
        have r1 := tree_enough v C xy.2 a.2.1 r le.1
        have r2 := tree_enough u (v :: C) xy.1 a.1 r1 (by simp only [List.length_cons]; omega)
        exact ends _ r2 (by simp) (by simp) (fun x h => by simp [h])
theorem tree_log : ∀ x, 2 ^ tree x ≤ 2 * size x
  | .start _ => Nat.le_refl _
  | .made u v => by
      have a := tree_log u; have b := tree_log v; simp only [tree, size]
      split
      · next e => rw [Nat.pow_succ, Nat.mul_two]; rw [e] at a ⊢; omega
      · rcases Nat.le_total (tree u) (tree v) with l | l
        · rw [Nat.max_eq_right l]; omega
        · rw [Nat.max_eq_left l]; omega
/-- **Every allowed thing with fewer than 2^k parts can be made while holding k things.** -/
theorem log_enough {mean : Item → V} {k : Nat} (x : Item) (xy : XY x) (a : Allowed mean B x) (s : size x < 2 ^ k) : ReachB mean B k [x] := by
  refine tree_enough x [] xy a .none ?_
  have l := tree_log x
  have : 2 ^ tree x < 2 ^ (k+1) := by rw [Nat.pow_succ]; omega
  have := (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp this
  simp only [List.length_nil]; omega
theorem comb_tree (b s : Nat) : ∀ n, tree (Finite.comb (.start b) (.start s) (n+1)) = 2
  | 0 => rfl
  | n+1 => by show (if tree (Finite.comb (.start b) (.start s) (n+1)) = tree (.start s) then _ else _) = 2; rw [comb_tree b s n]; rfl
theorem comb_XY (b s : Nat) (hb : b < 2) (hs : s < 2) : ∀ n, XY (Finite.comb (.start b) (.start s) n)
  | 0 => hb
  | n+1 => ⟨comb_XY b s hb hs n, hs⟩
theorem comb_size (b s : Nat) : ∀ n, size (Finite.comb (.start b) (.start s) n) = n + 1
  | 0 => rfl
  | n+1 => by show size _ + 1 = _; rw [comb_size b s n]
theorem T_facts : ∀ h m i, tree (root (T h m i)) = h + 2 ∧ XY (root (T h m i)) ∧ size (root (T h m i)) ≤ 6 * (i+1) * (2^h * 2^h)
  | 0, m, i => by
      show tree (Finite.lf m i) = 2 ∧ XY (Finite.lf m i) ∧ size (Finite.lf m i) ≤ _
      unfold Finite.lf Finite.X Finite.Y; split
      · exact ⟨comb_tree _ _ _, comb_XY _ _ (by decide) (by decide) _, by rw [comb_size]; omega⟩
      · split
        · exact ⟨comb_tree _ _ _, comb_XY _ _ (by decide) (by decide) _, by rw [comb_size]; omega⟩
        · exact ⟨comb_tree _ _ _, comb_XY _ _ (by decide) (by decide) _, by rw [comb_size]; omega⟩
  | h+1, m, i => by
      have a := T_facts h (Finite.nxt m) (2*i); have b := T_facts h (Finite.nxt (Finite.nxt m)) (2*i+1)
      refine ⟨?_, ⟨a.2.1, b.2.1⟩, ?_⟩
      · show (if tree (root (T h _ _)) = tree (root (T h _ _)) then _ else _) = _; rw [a.1, b.1, if_pos rfl]
      · show size (root (T h _ _)) + size (root (T h _ _)) ≤ _
        have p : 2^(h+1) * 2^(h+1) = 4 * (2^h * 2^h) := by rw [Nat.pow_succ]; generalize 2^h = z; rw [Nat.mul_mul_mul_comm, Nat.mul_comm]
        rw [p]; have x := a.2.2; have y := b.2.2; generalize 2^h * 2^h = z at *
        refine Nat.le_trans (Nat.add_le_add x y) ?_
        rw [← Nat.add_mul, ← Nat.mul_assoc]; exact Nat.mul_le_mul_right z (by omega)
theorem tree_allowed (h : Nat) : Allowed mean2 B2 (root (T h 0 0)) :=
  (Finite.allowed add2 B2 mean2 (fun _ _ => rfl) (true, false) (false, true) rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl h 0 0 (by decide)).1
/-- **Exactly h + 2, with allowed acts only.** For every h there is an allowed thing with at most 6 · 4^h parts that can be made while holding k things exactly when h + 2 ≤ k. -/
theorem exactly_allowed (h : Nat) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ size x ≤ 6 * (2^h * 2^h) ∧ ∀ k, (∃ H, ReachB mean2 B2 k H ∧ x ∈ H) ↔ h + 2 ≤ k := by
  have f := T_facts h 0 0
  refine ⟨_, f.2.1, tree_allowed h, by simpa using f.2.2, fun k => ⟨fun ⟨H, r, q⟩ => (Finite.exactly h 0 0 k).mp ⟨H, reachB_reach r, q⟩, fun le => ⟨_, tree_enough _ [] f.2.1 (tree_allowed h) .none (by rw [f.1]; simpa using le), by simp⟩⟩⟩

/-- **No number of held things is enough.** For every k there is a thing, made of x and y only and allowed, that is never in a hand of k, whatever steers it. -/
theorem no_hand (k : Nat) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ H, Finite.Reach k H → x ∉ H :=
  ⟨root (T k 0 0), (T_facts k 0 0).2.1, tree_allowed k, fun _ r => Finite.out_of_reach k 0 0 (by omega) r⟩
/-- the same when many act at once: in one round, everything next held was held, is a start thing, or is made of two things held; at most k are held before and after -/
inductive Rounds (k : Nat) : List Finite.Item → Prop where
  | none : Rounds k []
  | round {H} (H' : List Finite.Item) : Rounds k H → H'.length ≤ k → (∀ x, x ∈ H' → x ∈ H ∨ (∃ i, i < 2 ∧ x = .start i) ∨ ∃ u v, u ∈ H ∧ v ∈ H ∧ x = .made u v) → Rounds k H'
theorem rounds_by_ones {k : Nat} {H : List Finite.Item} (r : Rounds k H) : Finite.Reach (2*k) H ∧ H.length ≤ k := by
  induction r with
  | none => exact ⟨.none, Nat.zero_le _⟩
  | @round H H' _ le ok ih =>
    have grow : ∀ l : List Finite.Item, l.length ≤ k → (∀ x, x ∈ l → x ∈ H') → Finite.Reach (2*k) (l ++ H) := by
      intro l; induction l with
      | nil => exact fun _ _ => ih.1
      | cons x l il =>
        intro ll sub
        have ll : l.length + 1 ≤ k := ll
        have r := il (by omega) (fun y hy => sub y (List.mem_cons_of_mem _ hy))
        have s : (l ++ H).length < 2*k := by rw [List.length_append]; have := ih.2; omega
        rcases ok x (sub x (List.mem_cons_self _ _)) with h | ⟨i, hi, e⟩ | ⟨u, v, hu, hv, e⟩
        · exact .drop _ r (fun y hy => (List.mem_cons.mp hy).elim (fun e => e ▸ List.mem_append.mpr (.inr h)) id) (by show (l ++ H).length + 1 ≤ _; omega)
        · subst e; exact .pick i r hi s
        · subst e; exact .act (l ++ H) u v r (List.mem_append.mpr (.inr hu)) (List.mem_append.mpr (.inr hv)) (fun _ q => q) s
    exact ⟨.drop H' (grow H' le (fun _ q => q)) (fun x hx => List.mem_append.mpr (.inl hx)) (by omega), le⟩
theorem no_hand_at_once (k : Nat) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ H, Rounds k H → x ∉ H := by
  obtain ⟨x, xy, a, h⟩ := no_hand (2*k); exact ⟨x, xy, a, fun H r => h H (rounds_by_ones r).1⟩
/-! ## 2. Everything is kept, but acts reach only so far -/
/-- made from things that are start things or are in one of m roles now -/
def At (m : Nat) (r : Nat → Item) (u : Item) : Prop := (∃ i, i < 2 ∧ u = .start i) ∨ ∃ j, j < m ∧ u = r j
/-- **Everything is kept, but acts use only start things and things in m roles** ("the newest of each meaning", "the oldest of each meaning", "the last but one", ...). A role may be refilled with the
new thing, with what any role held, or with a start thing, by any rule at all. Then something the law allows is never made, however far back the things in the roles were made; one thing serves for all such runs. -/
theorem roles_miss (m : Nat) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ (r : Nat → Nat → Item) (s : Nat → Item),
    (∀ j, j < m → ∃ i, i < 2 ∧ r 0 j = .start i) →
    (∀ n, (∃ i, i < 2 ∧ s n = .start i) ∨ ∃ u v, At m (r n) u ∧ At m (r n) v ∧ s n = .made u v) →
    (∀ n j, j < m → r (n+1) j = s n ∨ At m (r n) (r (n+1) j)) → ∀ n, s n ≠ x := by
  obtain ⟨x, xy, a, miss⟩ := no_hand_at_once (m+2)
  refine ⟨x, xy, a, fun r s r0 act fill n e => ?_⟩
  let G : Nat → List Item := fun n => .start 0 :: .start 1 :: (List.range m).map (r n)
  have len : ∀ n, (G n).length ≤ m + 2 := fun n => by simp [G]
  have inG : ∀ n u, At m (r n) u → u ∈ G n := by
    rintro n u (⟨i, hi, q⟩ | ⟨j, hj, q⟩)
    · rcases (by omega : i = 0 ∨ i = 1) with z | z <;> subst z <;> subst q <;> simp [G]
    · subst q; exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨j, List.mem_range.mpr hj, rfl⟩))
  have mk : ∀ n, s n ∈ G n ∨ (∃ i, i < 2 ∧ s n = .start i) ∨ ∃ u v, u ∈ G n ∧ v ∈ G n ∧ s n = .made u v := fun n =>
    (act n).elim (fun q => .inr (.inl q)) (fun ⟨u, v, hu, hv, q⟩ => .inr (.inr ⟨u, v, inG n u hu, inG n v hv, q⟩))
  have R : ∀ n, Rounds (m+2) (G n) := by
    intro n; induction n with
    | zero =>
      refine .round _ .none (len 0) (fun y hy => .inr (.inl ?_))
      rcases List.mem_cons.mp hy with q | hy
      · exact ⟨0, by decide, q⟩
      · rcases List.mem_cons.mp hy with q | hy
        · exact ⟨1, by decide, q⟩
        · obtain ⟨j, hj, q⟩ := List.mem_map.mp hy; obtain ⟨i, hi, w⟩ := r0 j (List.mem_range.mp hj); exact ⟨i, hi, by rw [← q, w]⟩
    | succ n ih =>
      refine .round _ ih (len _) (fun y hy => ?_)
      rcases List.mem_cons.mp hy with q | hy
      · exact .inr (.inl ⟨0, by decide, q⟩)
      · rcases List.mem_cons.mp hy with q | hy
        · exact .inr (.inl ⟨1, by decide, q⟩)
        · obtain ⟨j, hj, q⟩ := List.mem_map.mp hy
          rcases fill n j (List.mem_range.mp hj) with w | w
          · rw [← q, w]; exact mk n
          · rw [← q]; exact .inl (inG n _ w)
  exact miss [s n] (.round _ (R n) (by simp) (fun y hy => by rw [List.mem_singleton.mp hy]; exact mk n)) (by rw [e]; simp)

/-- a run: one thing after another. Each is a start thing, or is made of two things, each of which is a start thing or one of the last k. -/
def Near (k : Nat) (s : Nat → Item) (n : Nat) (u : Item) : Prop := (∃ i, i < 2 ∧ u = .start i) ∨ ∃ i, i < n ∧ n ≤ i + k ∧ u = s i
def Run (k : Nat) (s : Nat → Item) : Prop := ∀ n, (∃ i, i < 2 ∧ s n = .start i) ∨ ∃ u v, Near k s n u ∧ Near k s n v ∧ s n = .made u v
/-- **"The last k things" are k roles,** so this is a special case of `roles_miss`: if no act reaches further back than the last k things, something allowed is never made. -/
theorem must_reach_back (k : Nat) : ∃ x, XY x ∧ Allowed mean2 B2 x ∧ ∀ s, Run k s → ∀ n, s n ≠ x := by
  obtain ⟨x, xy, a, miss⟩ := roles_miss k
  refine ⟨x, xy, a, fun s run => miss (fun n j => if j < n then s (n-1-j) else .start 0) s (fun j _ => ⟨0, by decide, rfl⟩) (fun n => ?_) (fun n j hj => ?_)⟩
  · have near : ∀ u, Near k s n u → At k (fun j => if j < n then s (n-1-j) else .start 0) u := by
      rintro u (h | ⟨i, h1, h2, e⟩)
      · exact .inl h
      · refine .inr ⟨n-1-i, by omega, ?_⟩
        show u = if n-1-i < n then s (n-1-(n-1-i)) else .start 0
        rw [if_pos (by omega), e, show n-1-(n-1-i) = i from by omega]
    exact (run n).imp id (fun ⟨u, v, hu, hv, e⟩ => ⟨u, v, near u hu, near v hv, e⟩)
  · show (if j < n+1 then s (n+1-1-j) else .start 0) = s n ∨ _
    by_cases z : j = 0
    · subst z; exact .inl (by simp)
    · refine .inr (.inr ⟨j-1, by omega, ?_⟩)
      show (if j < n+1 then s (n+1-1-j) else .start 0) = if j-1 < n then s (n-1-(j-1)) else .start 0
      by_cases c : j < n+1
      · rw [if_pos c, if_pos (by omega), show n+1-1-j = n-1-(j-1) from by omega]
      · rw [if_neg c, if_neg (by omega)]
/-- **So a run that leaves nothing out has, for every k, an act that reaches further back than k.** -/
theorem no_bound (s : Nat → Item) (all : ∀ x, XY x → Allowed mean2 B2 x → ∃ n, s n = x) (k : Nat) :
    ∃ n, (∀ i, i < 2 → s n ≠ .start i) ∧ ∀ u v, s n = .made u v → ¬ (Near k s n u ∧ Near k s n v) := by
  apply Classical.byContradiction; intro c
  obtain ⟨x, xy, a, h⟩ := must_reach_back k; obtain ⟨n, e⟩ := all x xy a
  exact h s (fun n => Classical.byContradiction (fun q => c ⟨n, fun i hi e => q (.inl ⟨i, hi, e⟩), fun u v e ⟨hu, hv⟩ => q (.inr ⟨u, v, hu, hv, e⟩)⟩)) n e
/-! ## 3. It can be done -/
def oth (u v : Item) : Bool := B2 (mean2 u) (mean2 v)
/-- the marks stand at places a and b of the list: if the two things there are other, each acts on the other -/
def pairs (L : List Item) (a b : Nat) : List Item := if oth (L.getD a Finite.X) (L.getD b Finite.X) then [.made (L.getD a Finite.X) (L.getD b Finite.X), .made (L.getD b Finite.X) (L.getD a Finite.X)] else []
/-- mark b goes along the list; for each b, mark a goes from the front up to b. What is made is put at the end. -/
def kept : Nat → List Item | 0 => [Finite.X, Finite.Y] | b+1 => kept b ++ (List.range b).flatMap (fun a => pairs (kept b) a b)
theorem kept_grows (b c : Nat) : ∃ M, kept (b + c) = kept b ++ M := by
  induction c with
  | zero => exact ⟨[], by simp⟩
  | succ c ih => obtain ⟨M, e⟩ := ih; exact ⟨M ++ _, by show kept (b+c) ++ _ = _; rw [e, List.append_assoc]⟩
theorem mem_pairs {L : List Item} {a b : Nat} {w : Item} (h : w ∈ pairs L a b) : oth (L.getD a Finite.X) (L.getD b Finite.X) = true ∧ (w = .made (L.getD a Finite.X) (L.getD b Finite.X) ∨ w = .made (L.getD b Finite.X) (L.getD a Finite.X)) := by
  unfold pairs at h; split at h
  · next e => exact ⟨e, by simpa using h⟩
  · cases h
theorem B2_sum (p q : Bool × Bool) (h : B2 p q = true) : add2 p q ≠ (false, false) ∧ add2 q p ≠ (false, false) := by
  obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := q; revert h; cases a <;> cases b <;> cases c <;> cases d <;> decide
/-- nothing in the list means "neither" -/
theorem kept_charged : ∀ b w, w ∈ kept b → mean2 w ≠ (false, false)
  | 0, w, h => by
      have h : w = Finite.X ∨ w = Finite.Y := by simpa [kept] using h
      rcases h with e | e <;> subst e <;> decide
  | b+1, w, h => by
      rcases List.mem_append.mp h with h | h
      · exact kept_charged b w h
      · obtain ⟨a, _, h⟩ := List.mem_flatMap.mp h
        obtain ⟨o, e | e⟩ := mem_pairs h <;> subst e
        · exact (B2_sum _ _ o).1
        · exact (B2_sum _ _ o).2
theorem front : ∀ b, (kept b).getD 0 Finite.X = Finite.X ∧ (kept b).getD 1 Finite.X = Finite.Y := by
  intro b; obtain ⟨M, e⟩ := kept_grows 0 b; rw [Nat.zero_add] at e; rw [e]; exact ⟨rfl, rfl⟩
theorem getD_get (L : List Item) (n : Nat) (h : n < L.length) : L.getD n Finite.X = L[n] := by
  simp [List.getD, List.getElem?_eq_getElem h]
theorem X_or_Y (z : Bool × Bool) (c : z ≠ (false, false)) (o : ¬ B2 (true, false) z = true) : B2 (false, true) z = true := by
  obtain ⟨p, q⟩ := z; revert c o; cases p <;> cases q <;> decide
/-- the list always goes on beyond the mark -/
theorem kept_long : ∀ b, b + 2 ≤ (kept (b+1)).length
  | 0 => by decide
  | b+1 => by
      have ih := kept_long b
      have some : ∃ a, a < b+1 ∧ (pairs (kept (b+1)) a (b+1)).length = 2 := by
        have lt : b+1 < (kept (b+1)).length := by omega
        have c := kept_charged (b+1) _ (List.getElem_mem lt); rw [← getD_get _ _ lt] at c
        cases b with
        | zero => exact ⟨0, by omega, by decide⟩
        | succ b =>
          have f := front (b+1+1)
          by_cases o : oth Finite.X ((kept (b+1+1)).getD (b+1+1) Finite.X) = true
          · exact ⟨0, by omega, by unfold pairs; rw [f.1, if_pos o]; rfl⟩
          · exact ⟨1, by omega, by unfold pairs; rw [f.2, if_pos (show oth Finite.Y _ = true from X_or_Y _ c o)]; rfl⟩
      obtain ⟨a, ha, l⟩ := some
      have big : 2 ≤ ((List.range (b+1)).flatMap (fun a => pairs (kept (b+1)) a (b+1))).length := by
        obtain ⟨l1, l2, e⟩ := List.append_of_mem (List.mem_range.mpr ha)
        rw [e, List.flatMap_append, List.flatMap_cons]; simp only [List.length_append]; omega
      show b + 1 + 2 ≤ (kept (b+1) ++ (List.range (b+1)).flatMap (fun a => pairs (kept (b+1)) a (b+1))).length; rw [List.length_append]
      omega
theorem long (b : Nat) : b < (kept b).length := by cases b with | zero => decide | succ b => have := kept_long b; omega
/-- a place keeps its thing -/
theorem place_kept {b c n : Nat} (le : b ≤ c) (h : n < (kept b).length) : (kept c).getD n Finite.X = (kept b).getD n Finite.X := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le le; obtain ⟨M, e⟩ := kept_grows b d
  rw [e]; simp [List.getD, List.getElem?_append_left h]
theorem oth_sym (u v : Item) : oth u v = oth v u := by
  unfold oth B2; generalize mean2 u = p; generalize mean2 v = q; obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := q; cases a <;> cases b <;> cases c <;> cases d <;> rfl
theorem oth_silent (u : Item) : oth u u = false := by unfold oth B2; generalize mean2 u = p; obtain ⟨a, b⟩ := p; cases a <;> cases b <;> rfl
/-- **Nothing is left out:** every allowed thing comes into the kept list. -/
theorem kept_all : ∀ x, XY x → Allowed mean2 B2 x → ∃ b n, n < (kept b).length ∧ (kept b).getD n Finite.X = x
  | .start i, xy, _ => by
      rcases (by have : i < 2 := xy; omega : i = 0 ∨ i = 1) with e | e <;> subst e
      · exact ⟨0, 0, by decide, rfl⟩
      · exact ⟨0, 1, by decide, rfl⟩
  | .made u v, xy, a => by
      obtain ⟨b1, i, hi, eu⟩ := kept_all u xy.1 a.1
      obtain ⟨b2, j, hj, ev⟩ := kept_all v xy.2 a.2.1
      have o : oth u v = true := a.2.2
      -- a place that is filled by stage c holds the same thing at stage N, whichever stage is later
      have at_ : ∀ {c n N : Nat} {w : Item}, n < (kept c).length → (kept c).getD n Finite.X = w → n < (kept N).length → (kept N).getD n Finite.X = w := by
        intro c n N w h e h'; rcases Nat.le_total c N with l | l
        · rw [place_kept l h, e]
        · rw [← place_kept l h', e]
      have go : ∀ (p q : Nat) (s t : Item), p < q → (kept q).getD p Finite.X = s → (kept q).getD q Finite.X = t → oth s t = true → .made s t ∈ kept (q+1) ∧ .made t s ∈ kept (q+1) := by
        intro p q s t pq es et st
        have m : ∀ w, w ∈ pairs (kept q) p q → w ∈ kept (q+1) := fun w h => List.mem_append.mpr (.inr (List.mem_flatMap.mpr ⟨p, List.mem_range.mpr pq, h⟩))
        constructor <;> refine m _ ?_ <;> unfold pairs <;> rw [es, et, if_pos st] <;> simp
      have fin : ∀ {N : Nat} {w : Item}, w ∈ kept N → ∃ b n, n < (kept b).length ∧ (kept b).getD n Finite.X = w := by
        intro N w h; obtain ⟨n, hn, e⟩ := List.getElem_of_mem h; exact ⟨N, n, hn, by rw [getD_get _ _ hn, e]⟩
      rcases Nat.lt_trichotomy i j with l | l | l
      · have lj := long j
        exact fin (go i j u v l (at_ hi eu (by omega)) (at_ hj ev lj) o).1
      · exfalso; subst l
        have : u = v := by
          rcases Nat.le_total b1 b2 with l | l
          · rw [← eu, ← ev, place_kept l hi]
          · rw [← eu, ← ev, place_kept l hj]
        rw [this, oth_silent] at o; cases o
      · have li := long i
        exact fin (go j i v u l (at_ hj ev (by omega)) (at_ hi eu li) (by rw [oth_sym]; exact o)).2
/-- the list as one run: what is made at moment n -/
def one (n : Nat) : Item := (kept n).getD n Finite.X
theorem one_at {b n : Nat} (h : n < (kept b).length) : one n = (kept b).getD n Finite.X := by
  rcases Nat.le_total b n with l | l
  · exact place_kept l h
  · exact (place_kept l (long n)).symm
/-- **There is a run, one thing after another, that leaves nothing out:** each thing is x, y, or made of two others that were made before, and every allowed thing is made. -/
theorem a_run_makes_all : (∀ n, (∃ i, i < 2 ∧ one n = .start i) ∨ ∃ i j, i < n ∧ j < n ∧ oth (one i) (one j) = true ∧ one n = .made (one i) (one j)) ∧
    (∀ x, XY x → Allowed mean2 B2 x → ∃ n, one n = x) := by
  constructor
  · have go : ∀ b n, n < (kept b).length → (∃ i, i < 2 ∧ one n = .start i) ∨ ∃ i j, i < n ∧ j < n ∧ oth (one i) (one j) = true ∧ one n = .made (one i) (one j) := by
      intro b; induction b with
      | zero =>
        intro n h; have h : n < 2 := h
        rcases (by omega : n = 0 ∨ n = 1) with e | e <;> subst e
        · exact .inl ⟨0, by decide, rfl⟩
        · exact .inl ⟨1, by decide, by decide⟩
      | succ b ih =>
        intro n h
        by_cases c : n < (kept b).length
        · exact ih n c
        · have m : (kept (b+1)).getD n Finite.X ∈ (List.range b).flatMap (fun a => pairs (kept b) a b) := by
            rw [getD_get _ _ h]
            have q : (kept (b+1))[n] = ((List.range b).flatMap (fun a => pairs (kept b) a b))[n - (kept b).length]'(by
                have : (kept (b+1)).length = (kept b).length + ((List.range b).flatMap (fun a => pairs (kept b) a b)).length := by show (kept b ++ _).length = _; rw [List.length_append]
                omega) := List.getElem_append_right (by omega)
            rw [q]; exact List.getElem_mem _
          obtain ⟨a, ha, h'⟩ := List.mem_flatMap.mp m
          have ha := List.mem_range.mp ha; have lb := long b
          obtain ⟨o, e⟩ := mem_pairs h'
          rw [← one_at h, ← one_at (b := b) (by omega : a < _), ← one_at (b := b) lb] at e; rw [← one_at (b := b) (by omega : a < _), ← one_at (b := b) lb] at o
          rcases e with e | e
          · exact .inr ⟨a, b, by omega, by omega, o, e⟩
          · exact .inr ⟨b, a, by omega, by omega, by rw [oth_sym]; exact o, e⟩
    exact fun n => go n n (long n)
  · intro x xy a; obtain ⟨b, n, h, e⟩ := kept_all x xy a; exact ⟨n, by rw [one_at h, e]⟩
/-- so `no_bound` speaks of runs that exist -/
theorem no_bound_real (k : Nat) : ∃ n, (∀ i, i < 2 → one n ≠ .start i) ∧ ∀ u v, one n = .made u v → ¬ (Near k one n u ∧ Near k one n v) := no_bound one a_run_makes_all.2 k
/-! ## 4. Two marks are enough to steer it -/
/-- A list and two marks a, b. One question is asked: are the marks at the same place? If so, a goes to the front and b goes on by one. If not, the two things at the marks act on each other, both ways round,
if they are other (that is the law's part); what is made is put at the end; a goes on by one. -/
def tick (w : List Item × Nat × Nat) : List Item × Nat × Nat := if w.2.1 = w.2.2 then (w.1, 0, w.2.2+1) else (w.1 ++ pairs w.1 w.2.1 w.2.2, w.2.1+1, w.2.2)
def marks : Nat → List Item × Nat × Nat | 0 => ([Finite.X, Finite.Y], 0, 0) | n+1 => tick (marks n)
theorem pairs_same {L M : List Item} {a b : Nat} (ha : a < L.length) (hb : b < L.length) : pairs (L ++ M) a b = pairs L a b := by
  have e : ∀ n, n < L.length → (L ++ M).getD n Finite.X = L.getD n Finite.X := fun n h => by simp [List.getD, List.getElem?_append_left h]
  unfold pairs; rw [e a ha, e b hb]
/-- the marks go through the very list `kept` of section 3 -/
theorem marks_are_kept : ∀ b, ∃ n, marks n = (kept b, 0, b)
  | 0 => ⟨0, rfl⟩
  | b+1 => by
      obtain ⟨n, e⟩ := marks_are_kept b
      have go : ∀ a, a ≤ b → marks (n+a) = (kept b ++ (List.range a).flatMap (fun a => pairs (kept b) a b), a, b) := by
        intro a; induction a with
        | zero => intro _; simpa using e
        | succ a ih =>
          intro h; have lb := long b
          show tick (marks (n+a)) = _; rw [ih (by omega)]; unfold tick; rw [if_neg (by show ¬ a = b; omega)]
          show (_ ++ pairs (kept b ++ _) a b, _, _) = _
          rw [pairs_same (by omega) lb, List.range_succ, List.flatMap_append, List.append_assoc]; simp
      refine ⟨n+b+1, ?_⟩
      show tick (marks (n+b)) = _; rw [go b (Nat.le_refl b)]; unfold tick; rw [if_pos rfl]; rfl
/-- **Two marks leave nothing out, and make nothing that is not allowed.** -/
theorem two_marks : (∀ x, XY x → Allowed mean2 B2 x → ∃ n, x ∈ (marks n).1) ∧ ∀ n x, x ∈ (marks n).1 → XY x ∧ Allowed mean2 B2 x := by
  constructor
  · intro x xy a; obtain ⟨b, i, h, e⟩ := kept_all x xy a; obtain ⟨n, q⟩ := marks_are_kept b
    exact ⟨n, by rw [q, ← e, getD_get _ _ h]; exact List.getElem_mem _⟩
  · intro n; induction n with
    | zero =>
      intro x h; have h : x = Finite.X ∨ x = Finite.Y := by simpa [marks] using h
      rcases h with e | e <;> subst e
      · exact ⟨(by decide : 0 < 2), trivial⟩
      · exact ⟨(by decide : 1 < 2), trivial⟩
    | succ n ih =>
      intro x h; have h : x ∈ (tick (marks n)).1 := h; unfold tick at h
      split at h
      · exact ih x h
      · have at_ : ∀ i, XY ((marks n).1.getD i Finite.X) ∧ Allowed mean2 B2 ((marks n).1.getD i Finite.X) := by
          intro i; by_cases c : i < (marks n).1.length
          · rw [getD_get _ _ c]; exact ih _ (List.getElem_mem _)
          · rw [show (marks n).1.getD i Finite.X = Finite.X from by simp [List.getD, List.getElem?_eq_none (Nat.le_of_not_lt c)]]; exact ⟨(by decide : 0 < 2), trivial⟩
        rcases List.mem_append.mp h with h | h
        · exact ih x h
        · obtain ⟨o, e | e⟩ := mem_pairs h <;> subst e
          · exact ⟨⟨(at_ _).1, (at_ _).1⟩, (at_ _).2, (at_ _).2, o⟩
          · exact ⟨⟨(at_ _).1, (at_ _).1⟩, (at_ _).2, (at_ _).2, by have := o; rw [oth_sym] at this; exact this⟩
#print axioms log_enough
#print axioms exactly_allowed
#print axioms no_hand
#print axioms no_hand_at_once
#print axioms roles_miss
#print axioms must_reach_back
#print axioms no_bound_real
#print axioms a_run_makes_all
#print axioms two_marks
end Past
