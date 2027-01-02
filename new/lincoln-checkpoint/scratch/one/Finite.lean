/-
Finite.lean -- a hand of any finite size leaves something out for ever. Lean 4.15.0 core only. No `sorry`. No imports.
A process holds a hand of things. Each step brings in one thing: anything at all may be handed to it for free, except that a thing of the tree T below
can only come in when both its makers are in the hand (or when it is a leaf of T). Things may be dropped and made again. Whatever steers it may be as clever as you like, and remember everything.
-/
namespace Finite
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
def size : Item → Nat | .start _ => 1 | .made u v => size u + size v
theorem size_pos : ∀ x, 0 < size x
  | .start _ => Nat.one_pos
  | .made u v => by have := size_pos u; simp only [size]; omega
/-- a full tree over given leaves -/
inductive Tree where
  | leaf (x : Item) : Tree
  | node (l r : Tree) : Tree
/-- the thing a tree makes -/
def root : Tree → Item | .leaf x => x | .node l r => .made (root l) (root r)
/-- the things of a tree -/
def things : Tree → List Item | .leaf x => [x] | .node l r => .made (root l) (root r) :: (things l ++ things r)
def leaves : Tree → List Item | .leaf x => [x] | .node l r => leaves l ++ leaves r
/-- full: both sides equally high everywhere -/
def Full : Tree → Nat → Prop | .leaf _, h => h = 0 | .node l r, h => ∃ k, h = k + 1 ∧ Full l k ∧ Full r k
/-- the hand H cuts every way from a leaf to the root -/
def Cut (H : Item → Prop) : Tree → Prop | .leaf x => H x | .node l r => H (.made (root l) (root r)) ∨ (Cut H l ∧ Cut H r)
theorem root_in : ∀ t, root t ∈ things t | .leaf _ => List.mem_singleton.mpr rfl | .node _ _ => List.mem_cons_self _ _
theorem cut_of_root (H : Item → Prop) : ∀ t, H (root t) → Cut H t | .leaf _, h => h | .node _ _, h => .inl h
theorem cut_mono (H H' : Item → Prop) : ∀ t, (∀ x, x ∈ things t → H x → H' x) → Cut H t → Cut H' t
  | .leaf x, m, h => m x (List.mem_singleton.mpr rfl) h
  | .node l r, m, h => by
      rcases h with h | ⟨a, b⟩
      · exact .inl (m _ (List.mem_cons_self _ _) h)
      · exact .inr ⟨cut_mono H H' l (fun x hx => m x (List.mem_cons_of_mem _ (List.mem_append.mpr (.inl hx)))) a, cut_mono H H' r (fun x hx => m x (List.mem_cons_of_mem _ (List.mem_append.mpr (.inr hx)))) b⟩
theorem cut_some (H : Item → Prop) : ∀ t, Cut H t → ∃ x, x ∈ things t ∧ H x
  | .leaf x, h => ⟨x, List.mem_singleton.mpr rfl, h⟩
  | .node l r, h => by
      rcases h with h | ⟨a, _⟩
      · exact ⟨_, List.mem_cons_self _ _, h⟩
      · obtain ⟨x, hx, k⟩ := cut_some H l a; exact ⟨x, List.mem_cons_of_mem _ (List.mem_append.mpr (.inl hx)), k⟩
/-- adding a thing whose two makers are held cuts nothing new -/
theorem made_cuts_nothing (H : Item → Prop) (w : Item) (mk : ∀ u v, w = .made u v → H u ∧ H v) : ∀ t, w ∉ leaves t → Cut (fun x => H x ∨ x = w) t → Cut H t
  | .leaf x, nl, h => h.elim id (fun e => absurd (List.mem_singleton.mpr e.symm) nl)
  | .node l r, nl, h => by
      have nl1 : w ∉ leaves l := fun k => nl (List.mem_append.mpr (.inl k))
      have nl2 : w ∉ leaves r := fun k => nl (List.mem_append.mpr (.inr k))
      rcases h with (h | h) | ⟨a, b⟩
      · exact .inl h
      · have := mk _ _ h.symm; exact .inr ⟨cut_of_root H l this.1, cut_of_root H r this.2⟩
      · exact .inr ⟨made_cuts_nothing H w mk l nl1 a, made_cuts_nothing H w mk r nl2 b⟩
/-- **The squeeze.** If one leaf w completes the cut of a full tree of height h, then h other things of the tree are in the hand. -/
theorem squeeze (H : Item → Prop) (w : Item) : ∀ t h, Full t h → (things t).Nodup → (w ∈ things t → w ∈ leaves t) → ¬ Cut H t → Cut (fun x => H x ∨ x = w) t →
    ∃ l : List Item, l.length = h ∧ l.Nodup ∧ ∀ x, x ∈ l → x ∈ things t ∧ H x
  | .leaf x, h, f, _, _, _, _ => ⟨[], by rw [show h = 0 from f]; rfl, List.nodup_nil, fun _ k => by cases k⟩
  | .node a b, h, f, nd, wl, nc, c => by
      obtain ⟨k, hk, fa, fb⟩ := f
      have nd1 := (List.nodup_cons.mp nd).2
      have ab := List.pairwise_append.mp nd1
      have dis : ∀ x, x ∈ things a → x ∈ things b → False := fun x p q => ab.2.2 x p x q rfl
      have leaf_in : ∀ t x, x ∈ leaves t → x ∈ things t := by
        intro t; induction t with
        | leaf y => exact fun x h => h
        | node l r il ir => exact fun x h => List.mem_cons_of_mem _ (List.mem_append.mpr ((List.mem_append.mp h).imp (il x) (ir x)))
      have rn := (List.nodup_cons.mp nd).1
      have wr : w ≠ .made (root a) (root b) := fun e => rn (by
        have := wl (by rw [e]; exact List.mem_cons_self _ _); rw [e] at this
        exact List.mem_append.mpr ((List.mem_append.mp this).imp (leaf_in a _) (leaf_in b _)))
      have side : ∀ t, (∀ x, x ∈ things t → x ∈ things a ++ things b) → (∀ x, x ∈ leaves t → x ∈ things t) → w ∉ things t → Cut (fun x => H x ∨ x = w) t → Cut H t := fun t _ _ nw c =>
        cut_mono _ H t (fun x hx h => h.elim id (fun e => absurd (e ▸ hx) nw)) c
      rcases c with (c | c) | ⟨ca, cb⟩
      · exact absurd (.inl c) nc
      · exact absurd c.symm wr
      · have wla : w ∈ things a → w ∈ leaves a := fun p => (List.mem_append.mp (wl (List.mem_cons_of_mem _ (List.mem_append.mpr (.inl p))))).elim id (fun q => (dis w p (leaf_in b _ q)).elim)
        have wlb : w ∈ things b → w ∈ leaves b := fun p => (List.mem_append.mp (wl (List.mem_cons_of_mem _ (List.mem_append.mpr (.inr p))))).elim (fun q => (dis w (leaf_in a _ q) p).elim) id
        have ina : ∀ x, x ∈ things a → x ∈ things (.node a b) := fun x hx => List.mem_cons_of_mem _ (List.mem_append.mpr (.inl hx))
        have inb : ∀ x, x ∈ things b → x ∈ things (.node a b) := fun x hx => List.mem_cons_of_mem _ (List.mem_append.mpr (.inr hx))
        have join : ∀ (p q : Tree), (∀ x, x ∈ things p → x ∈ things (.node a b)) → (∀ x, x ∈ things q → x ∈ things (.node a b)) → (∀ x, x ∈ things p → x ∈ things q → False) →
            (∃ l : List Item, l.length = k ∧ l.Nodup ∧ ∀ x, x ∈ l → x ∈ things p ∧ H x) → Cut H q → ∃ l : List Item, l.length = h ∧ l.Nodup ∧ ∀ x, x ∈ l → x ∈ things (.node a b) ∧ H x := by
          rintro p q ip iq d ⟨l, ll, ln, lh⟩ cq
          obtain ⟨y, hy, ky⟩ := cut_some H q cq
          exact ⟨y :: l, by rw [List.length_cons, ll, hk], List.nodup_cons.mpr ⟨fun m => d y (lh y m).1 hy, ln⟩, fun x hx => (List.mem_cons.mp hx).elim (fun e => e ▸ ⟨iq y hy, ky⟩) (fun m => ⟨ip x (lh x m).1, (lh x m).2⟩)⟩
        by_cases na : Cut H a
        · have nb : ¬ Cut H b := fun nb => nc (.inr ⟨na, nb⟩)
          exact join b a inb ina (fun x p q => dis x q p) (squeeze H w b k fb ab.2.1 wlb nb cb) na
        · have wa : w ∈ things a := Classical.byContradiction (fun nw => na (side a (fun x hx => List.mem_append.mpr (.inl hx)) (leaf_in a) nw ca))
          have cb' : Cut H b := side b (fun x hx => List.mem_append.mpr (.inr hx)) (leaf_in b) (fun p => dis w wa p) cb
          exact join a b ina inb dis (squeeze H w a k fa ab.1 wla na ca) cb'
/-- a list without repeats, all in another list, is not longer -/
theorem fits {A : Type} [DecidableEq A] : ∀ (l m : List A), l.Nodup → (∀ x, x ∈ l → x ∈ m) → l.length ≤ m.length
  | [], _, _, _ => Nat.zero_le _
  | a :: l, m, nd, s => by
      have h := List.nodup_cons.mp nd
      have ih := fits l (m.erase a) h.2 (fun x hx => (List.mem_erase_of_ne (fun e => h.1 (by rw [← e]; exact hx))).mpr (s x (List.mem_cons_of_mem _ hx)))
      have am := s a (List.mem_cons_self _ _)
      have := List.length_erase_of_mem am; have p := List.length_pos_of_mem am
      rw [List.length_cons]; omega
/-! ## Real hands, from x and y -/
/-- the hands one can come to without ever holding more than k things: pick up x or y at any time; let two held things act, keep the result and any of the rest; drop anything -/
inductive Reach (k : Nat) : List Item → Prop where
  | none : Reach k []
  | pick {H} (i : Nat) : Reach k H → i < 2 → H.length < k → Reach k (.start i :: H)
  | act {H} (H' : List Item) (u v : Item) : Reach k H → u ∈ H → v ∈ H → (∀ x, x ∈ H' → x ∈ H) → H'.length < k → Reach k (.made u v :: H')
  | drop {H} (H' : List Item) : Reach k H → (∀ x, x ∈ H' → x ∈ H) → H'.length ≤ k → Reach k H'
/-- a comb: b, [b, s], [[b, s], s], ... -/
def comb (b s : Item) : Nat → Item | 0 => b | n+1 => .made (comb b s n) s
def X : Item := .start 0
def Y : Item := .start 1
/-- endlessly many different leaves for each of the three meanings: 0 = x, 1 = y, 2 = x + y -/
def lf (m i : Nat) : Item := if m = 0 then comb X Y (6*i+2) else if m = 1 then comb Y X (6*i+2) else comb X Y (6*i+5)
def nxt (m : Nat) : Nat := if m = 0 then 1 else if m = 1 then 2 else 0
theorem nxt_lt (m : Nat) : nxt m < 3 := by unfold nxt; split <;> (try split) <;> decide
/-- the full tree of height h: at every branching the two sides mean the two others -/
def T : Nat → Nat → Nat → Tree | 0, m, i => .leaf (lf m i) | h+1, m, i => .node (T h (nxt m) (2*i)) (T h (nxt (nxt m)) (2*i+1))
theorem T_full : ∀ h m i, Full (T h m i) h | 0, _, _ => rfl | h+1, m, i => ⟨h, rfl, T_full h _ _, T_full h _ _⟩
/-- "combed": made with a start item on the right. Leaves are, branchings are not. -/
def combed : Item → Bool | .made _ (.start _) => true | _ => false
def isMade : Item → Bool | .made _ _ => true | _ => false
theorem comb_combed (b : Item) (s n : Nat) : combed (comb b (.start s) (n+1)) = true := rfl
theorem lf_combed (m i : Nat) : combed (lf m i) = true := by unfold lf; split; exact comb_combed X 1 (6*i+1); split; exact comb_combed Y 0 (6*i+1); exact comb_combed X 1 (6*i+4)
theorem combed_made : ∀ x, combed x = true → isMade x = true | .made _ _, _ => rfl | .start _, h => by cases h
theorem root_made : ∀ h m i, isMade (root (T h m i)) = true | 0, m, i => combed_made _ (lf_combed m i) | _+1, _, _ => rfl
theorem not_combed (u v : Item) (h : isMade v = true) : combed (.made u v) = false := by cases v <;> first | rfl | cases h
/-- length of the comb: how often the same start item is taken off the right -/
def len (s : Nat) : Item → Nat | .made u (.start j) => if j = s then len s u + 1 else 0 | _ => 0
theorem len_comb (b s : Nat) : ∀ n, len s (comb (.start b) (.start s) n) = n | 0 => rfl | n+1 => by show (if s = s then _ else 0) = _; rw [if_pos rfl, len_comb b s n]
theorem len_other (b s j : Nat) (h : s ≠ j) : ∀ n, len j (comb (.start b) (.start s) n) = 0 | 0 => rfl | n+1 => by show (if s = j then _ else 0) = _; rw [if_neg h]
/-- the number of a leaf can be read off -/
def num (x : Item) : Nat := (len 1 x + len 0 x) / 6
theorem num_lf (m i : Nat) : num (lf m i) = i := by
  unfold num lf X Y; split
  · rw [len_comb, len_other 0 1 0 (by decide)]; omega
  · split
    · rw [len_comb, len_other 1 0 1 (by decide)]; omega
    · rw [len_comb, len_other 0 1 0 (by decide)]; omega
/-- the last maker of a leaf is no leaf -/
def before (m i : Nat) : Item := if m = 0 then comb X Y (6*i+1) else if m = 1 then comb Y X (6*i+1) else comb X Y (6*i+4)
def tooth (m : Nat) : Item := if m = 1 then X else Y
theorem lf_made (m i : Nat) : lf m i = .made (before m i) (tooth m) := by
  unfold lf before tooth
  by_cases a : m = 0
  · simp [a, comb]
  · by_cases b : m = 1 <;> simp [a, b, comb]
theorem before_not_lf (m i n j : Nat) : before m i ≠ lf n j := by
  intro e
  have a : (len 1 (before m i) + len 0 (before m i)) % 3 = 1 := by
    unfold before X Y; split
    · rw [len_comb, len_other 0 1 0 (by decide)]; omega
    · split
      · rw [len_comb, len_other 1 0 1 (by decide)]; omega
      · rw [len_comb, len_other 0 1 0 (by decide)]; omega
  have b : (len 1 (lf n j) + len 0 (lf n j)) % 3 = 2 := by
    unfold lf X Y; split
    · rw [len_comb, len_other 0 1 0 (by decide)]; omega
    · split
      · rw [len_comb, len_other 1 0 1 (by decide)]; omega
      · rw [len_comb, len_other 0 1 0 (by decide)]; omega
  rw [e] at a; omega
theorem before_combed (m i : Nat) : combed (before m i) = true := by unfold before; split; exact comb_combed X 1 (6*i); split; exact comb_combed Y 0 (6*i); exact comb_combed X 1 (6*i+3)
theorem tooth_start (m : Nat) : ∃ s, s < 2 ∧ tooth m = .start s := by unfold tooth X Y; split; exact ⟨0, by decide, rfl⟩; exact ⟨1, by decide, rfl⟩
theorem T_leaves : ∀ h m i x, x ∈ leaves (T h m i) → ∃ n j, x = lf n j ∧ i * 2^h ≤ j ∧ j < (i+1) * 2^h
  | 0, m, i, x, hx => ⟨m, i, List.mem_singleton.mp hx, by simp, by simp⟩
  | h+1, m, i, x, hx => by
      have p : 2^(h+1) = 2 * 2^h := by rw [Nat.pow_succ, Nat.mul_comm]
      rcases List.mem_append.mp hx with k | k
      · obtain ⟨n, j, e, a, b⟩ := T_leaves h _ _ x k
        refine ⟨n, j, e, ?_, ?_⟩ <;> rw [p] <;> simp only [Nat.add_mul, Nat.one_mul, Nat.mul_assoc, Nat.mul_left_comm] at * <;> omega
      · obtain ⟨n, j, e, a, b⟩ := T_leaves h _ _ x k
        refine ⟨n, j, e, ?_, ?_⟩ <;> rw [p] <;> simp only [Nat.add_mul, Nat.one_mul, Nat.mul_assoc, Nat.mul_left_comm] at * <;> omega
/-- the leaves under a thing -/
def flat : Item → List Item | .start _ => [] | .made u v => if combed (.made u v) then [.made u v] else flat u ++ flat v
theorem flat_combed : ∀ x, combed x = true → flat x = [x] | .made u v, h => by simp [flat, h] | .start _, h => by cases h
theorem flat_root : ∀ h m i, flat (root (T h m i)) = leaves (T h m i)
  | 0, m, i => flat_combed _ (lf_combed m i)
  | h+1, m, i => by show flat (.made _ _) = _; simp only [flat, not_combed _ _ (root_made h (nxt (nxt m)) (2*i+1)), Bool.false_eq_true, if_false]; rw [flat_root h, flat_root h]; rfl
theorem T_flat : ∀ h m i x, x ∈ things (T h m i) → flat x ≠ [] ∧ ∀ y, y ∈ flat x → y ∈ leaves (T h m i)
  | 0, m, i, x, hx => by have := List.mem_singleton.mp hx; subst this; rw [flat_combed _ (lf_combed m i)]; exact ⟨by simp, fun y h => h⟩
  | h+1, m, i, x, hx => by
      rcases List.mem_cons.mp hx with e | k
      · have f := flat_root (h+1) m i
        have ne : leaves (T h (nxt m) (2*i)) ≠ [] := by rw [← flat_root]; exact (T_flat h _ _ _ (root_in _)).1
        subst e; show flat (root (T (h+1) m i)) ≠ [] ∧ ∀ y, y ∈ flat (root (T (h+1) m i)) → y ∈ leaves (T (h+1) m i)
        rw [f]; exact ⟨fun z => ne (List.append_eq_nil.mp z).1, fun y hy => hy⟩
      · rcases List.mem_append.mp k with k | k
        · have := T_flat h _ _ x k; exact ⟨this.1, fun y hy => List.mem_append.mpr (.inl (this.2 y hy))⟩
        · have := T_flat h _ _ x k; exact ⟨this.1, fun y hy => List.mem_append.mpr (.inr (this.2 y hy))⟩
theorem small_things : ∀ t x, x ∈ things t → size x ≤ size (root t)
  | .leaf _, x, h => by rw [List.mem_singleton.mp h]; exact Nat.le_refl _
  | .node l r, x, h => by
      rcases List.mem_cons.mp h with e | k
      · rw [e]; exact Nat.le_refl _
      · simp only [root, size]; rcases List.mem_append.mp k with k | k
        · have := small_things l x k; omega
        · have := small_things r x k; omega
theorem T_nodup : ∀ h m i, (things (T h m i)).Nodup
  | 0, _, _ => List.nodup_cons.mpr ⟨by simp, List.nodup_nil⟩
  | h+1, m, i => by
      refine List.nodup_cons.mpr ⟨fun k => ?_, List.pairwise_append.mpr ⟨T_nodup h _ _, T_nodup h _ _, fun x hx y hy e => ?_⟩⟩
      · rcases List.mem_append.mp k with k | k
        · have := small_things _ _ k; have p := size_pos (root (T h (nxt (nxt m)) (2*i+1))); simp only [size] at this; omega
        · have := small_things _ _ k; have p := size_pos (root (T h (nxt m) (2*i))); simp only [size] at this; omega
      · subst e
        obtain ⟨ne, a⟩ := T_flat h _ _ x hx; obtain ⟨_, b⟩ := T_flat h _ _ x hy
        obtain ⟨z, hz⟩ := List.exists_mem_of_ne_nil _ ne
        obtain ⟨n, j, e1, _, l1⟩ := T_leaves h _ _ z (a z hz); obtain ⟨n', j', e2, l2, _⟩ := T_leaves h _ _ z (b z hz)
        have q : j = j' := by rw [← num_lf n j, ← e1, e2, num_lf]
        omega
theorem T_kinds : ∀ h m i x, x ∈ things (T h m i) → isMade x = true ∧ (combed x = true → x ∈ leaves (T h m i))
  | 0, m, i, x, hx => by have := List.mem_singleton.mp hx; subst this; exact ⟨combed_made _ (lf_combed m i), fun _ => hx⟩
  | h+1, m, i, x, hx => by
      rcases List.mem_cons.mp hx with e | k
      · subst e; exact ⟨rfl, fun c => by rw [not_combed _ _ (root_made h _ _)] at c; cases c⟩
      · rcases List.mem_append.mp k with k | k
        · have := T_kinds h _ _ x k; exact ⟨this.1, fun c => List.mem_append.mpr (.inl (this.2 c))⟩
        · have := T_kinds h _ _ x k; exact ⟨this.1, fun c => List.mem_append.mpr (.inr (this.2 c))⟩
/-- **Too few hands.** With at most h + 1 things held, the full tree of height h is never made: whatever steers it, dropping and making again allowed. -/
theorem out_of_reach (h m i : Nat) {k : Nat} (hk : k ≤ h + 1) : ∀ {H}, Reach k H → root (T h m i) ∉ H := by
  let t := T h m i
  have inside : ∀ x, x ∈ things t → isMade x = true := fun x hx => (T_kinds h m i x hx).1
  -- one new thing w, the rest was held before
  have one : ∀ (H H1 : List Item) (w : Item), ¬ Cut (· ∈ H) t → H.length ≤ k → (∀ x, x ∈ H1 → x ∈ H ∨ x = w) → (isMade w = true → ∃ u v, w = .made u v ∧ u ∈ H ∧ v ∈ H) → ¬ Cut (· ∈ H1) t := by
    intro H H1 w ih le sub mk c
    by_cases wl : w ∈ things t ∧ w ∉ leaves t
    · obtain ⟨u, v, e, hu, hv⟩ := mk (inside w wl.1)
      exact ih (made_cuts_nothing _ w (fun u' v' e' => by rw [e] at e'; cases e'; exact ⟨hu, hv⟩) t wl.2 (cut_mono _ _ t (fun x _ hx => sub x hx) c))
    · have wl : w ∈ things t → w ∈ leaves t := fun p => Classical.byContradiction (fun q => wl ⟨p, q⟩)
      let K : Item → Prop := fun x => x ∈ H1 ∧ x ≠ w
      have kh : ∀ x, K x → x ∈ H := fun x hx => (sub x hx.1).elim id (fun e => absurd e hx.2)
      have nk : ¬ Cut K t := fun c => ih (cut_mono K _ t (fun x _ hx => kh x hx) c)
      have ck : Cut (fun x => K x ∨ x = w) t := cut_mono _ _ t (fun x _ hx => by by_cases e : x = w; exact .inr e; exact .inl ⟨hx, e⟩) c
      obtain ⟨l, ll, ln, lh⟩ := squeeze K w t h (T_full h m i) (T_nodup h m i) wl nk ck
      have wt : w ∈ things t := Classical.byContradiction (fun q => nk (cut_mono _ K t (fun x hx a => a.elim id (fun e => absurd (e ▸ hx) q)) ck))
      obtain ⟨n, j, e, _, _⟩ := T_leaves h m i w (wl wt)
      obtain ⟨u, v, e', hu, hv⟩ := mk (inside w wt)
      rw [e, lf_made] at e'; cases e'
      obtain ⟨s, _, ts⟩ := tooth_start n
      have b1 : before n j ∉ things t := fun q => by
        obtain ⟨n', j', e'', _, _⟩ := T_leaves h m i _ ((T_kinds h m i _ q).2 (before_combed n j)); exact before_not_lf n j n' j' e''
      have b2 : tooth n ∉ things t := fun q => by have := inside _ q; rw [ts] at this; cases this
      have b3 : before n j ≠ tooth n := fun q => by have := combed_made _ (before_combed n j); rw [q, ts] at this; cases this
      have := fits (before n j :: tooth n :: l) H (List.nodup_cons.mpr ⟨fun q => (List.mem_cons.mp q).elim b3 (fun q => b1 (lh _ q).1), List.nodup_cons.mpr ⟨fun q => b2 (lh _ q).1, ln⟩⟩)
        (fun x hx => (List.mem_cons.mp hx).elim (fun e => e ▸ hu) (fun hx => (List.mem_cons.mp hx).elim (fun e => e ▸ hv) (fun hx => kh x (lh x hx).2)))
      simp only [List.length_cons, ll] at this; omega
  have both : ∀ {H}, Reach k H → ¬ Cut (· ∈ H) t ∧ H.length ≤ k := by
    intro H r; induction r with
    | none => exact ⟨fun c => (by obtain ⟨x, _, q⟩ := cut_some _ t c; exact absurd q (List.not_mem_nil x)), Nat.zero_le _⟩
    | @pick H i _ _ lt ih => exact ⟨one H _ (.start i) ih.1 ih.2 (fun x hx => (List.mem_cons.mp hx).elim .inr .inl) (fun q => by cases q), lt⟩
    | @act H H' u v _ hu hv sub lt ih => exact ⟨one H _ (.made u v) ih.1 ih.2 (fun x hx => (List.mem_cons.mp hx).elim .inr (fun q => .inl (sub x q))) (fun _ => ⟨u, v, rfl, hu, hv⟩), lt⟩
    | @drop H H' _ sub le ih => exact ⟨fun c => ih.1 (cut_mono _ _ t (fun x _ hx => sub x hx) c), le⟩
  intro H r q; exact (both r).1 (cut_of_root _ t q)
/-- **Enough hands.** With h + 2 things held it can be made, next to anything else that is being held. -/
theorem in_reach {k : Nat} : ∀ h m i C, Reach k C → C.length + (h + 2) ≤ k → Reach k (root (T h m i) :: C)
  | 0, m, i, C, r, le => by
      have combs : ∀ (b s : Nat) (_ : b < 2) (_ : s < 2) n, Reach k (comb (.start b) (.start s) n :: .start s :: C) := by
        intro b s hb hs n; induction n with
        | zero => exact .pick b (.pick s r hs (by omega)) hb (by simp only [List.length_cons]; omega)
        | succ n ih => exact .act (.start s :: C) _ _ ih (List.mem_cons_self _ _) (List.mem_cons_of_mem _ (List.mem_cons_self _ _)) (fun x hx => List.mem_cons_of_mem _ hx) (by simp only [List.length_cons]; omega)
      have fin : ∀ (b s : Nat) (_ : b < 2) (_ : s < 2) n, Reach k (comb (.start b) (.start s) n :: C) := fun b s hb hs n =>
        .drop _ (combs b s hb hs n) (fun x hx => (List.mem_cons.mp hx).elim (fun e => e ▸ List.mem_cons_self _ _) (fun q => List.mem_cons_of_mem _ (List.mem_cons_of_mem _ q))) (by simp only [List.length_cons]; omega)
      show Reach k (lf m i :: C); unfold lf X Y; split
      · exact fin 0 1 (by decide) (by decide) _
      · split
        · exact fin 1 0 (by decide) (by decide) _
        · exact fin 0 1 (by decide) (by decide) _
  | h+1, m, i, C, r, le => by
      have a := in_reach h (nxt m) (2*i) C r (by omega)
      have b := in_reach h (nxt (nxt m)) (2*i+1) _ a (by simp only [List.length_cons]; omega)
      exact .act C _ _ b (List.mem_cons_of_mem _ (List.mem_cons_self _ _)) (List.mem_cons_self _ _) (fun x hx => List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hx)) (by omega)
/-- **Exactly h + 2.** -/
theorem exactly (h m i k : Nat) : (∃ H, Reach k H ∧ root (T h m i) ∈ H) ↔ h + 2 ≤ k :=
  ⟨fun ⟨_, r, q⟩ => Classical.byContradiction (fun c => out_of_reach h m i (by omega) r q), fun le => ⟨_, in_reach h m i [] .none (by simpa using le), List.mem_cons_self _ _⟩⟩
/-! ## These are things the law allows: at every branching the two makers are other -/
def Allowed (mean : Item → V) (B : V → V → Bool) : Item → Prop | .start _ => True | .made a b => Allowed mean B a ∧ Allowed mean B b ∧ B (mean a) (mean b) = true
theorem allowed {V : Type} (add : V → V → V) (B : V → V → Bool) (mean : Item → V) (mm : ∀ a b, mean (.made a b) = add (mean a) (mean b)) (u v : V) (hx : mean X = u) (hy : mean Y = v)
    (uv : B u v = true) (vu : B v u = true) (uz : B u (add u v) = true) (zu : B (add u v) u = true) (vz : B v (add u v) = true) (zv : B (add u v) v = true)
    (s1 : add v (add u v) = u) (s2 : add (add u v) u = v) (s3 : add (add u v) v = u) (s4 : add v u = add u v) :
    ∀ h m i, m < 3 → Allowed mean B (root (T h m i)) ∧ mean (root (T h m i)) = (if m = 0 then u else if m = 1 then v else add u v) := by
  have cx : ∀ n, Allowed mean B (comb X Y n) ∧ mean (comb X Y n) = (if n % 2 = 0 then u else add u v) := by
    intro n; induction n with
    | zero => exact ⟨trivial, hx⟩
    | succ n ih =>
      refine ⟨⟨ih.1, trivial, ?_⟩, ?_⟩
      · rw [ih.2, hy]; split <;> assumption
      · show mean (.made _ _) = _; rw [mm, ih.2, hy]; rcases Nat.mod_two_eq_zero_or_one n with e | e
        · rw [if_pos e, if_neg (by omega)]
        · rw [if_neg (by omega), if_pos (by omega)]; exact s3
  have cy : ∀ n, Allowed mean B (comb Y X n) ∧ mean (comb Y X n) = (if n % 2 = 0 then v else add u v) := by
    intro n; induction n with
    | zero => exact ⟨trivial, hy⟩
    | succ n ih =>
      refine ⟨⟨ih.1, trivial, ?_⟩, ?_⟩
      · rw [ih.2, hx]; split <;> assumption
      · show mean (.made _ _) = _; rw [mm, ih.2, hx]; rcases Nat.mod_two_eq_zero_or_one n with e | e
        · rw [if_pos e, if_neg (by omega)]; exact s4
        · rw [if_neg (by omega), if_pos (by omega)]; exact s2
  intro h; induction h with
  | zero =>
    intro m i lt; show Allowed mean B (lf m i) ∧ mean (lf m i) = _; unfold lf
    rcases (by omega : m = 0 ∨ m = 1 ∨ m = 2) with e | e | e <;> subst e
    · have := cx (6*i+2); rw [if_pos (by omega)] at this; exact this
    · have := cy (6*i+2); rw [if_pos (by omega)] at this; exact this
    · have := cx (6*i+5); rw [if_neg (by omega)] at this; exact this
  | succ h ih =>
    intro m i lt
    have a := ih (nxt m) (2*i) (nxt_lt _)
    have b := ih (nxt (nxt m)) (2*i+1) (nxt_lt _)
    refine ⟨⟨a.1, b.1, ?_⟩, ?_⟩
    · rw [a.2, b.2]; rcases (by omega : m = 0 ∨ m = 1 ∨ m = 2) with e | e | e <;> subst e <;> simp [nxt] <;> assumption
    · show mean (.made _ _) = _; rw [mm, a.2, b.2]; rcases (by omega : m = 0 ∨ m = 1 ∨ m = 2) with e | e | e <;> subst e <;> simp [nxt] <;> assumption
#print axioms squeeze
#print axioms out_of_reach
#print axioms exactly
#print axioms allowed
end Finite
