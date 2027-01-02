/-
Meet.lean -- M3 proved for any size, by the auditor. Lean 4.15.0 core only. No `sorry`.
-/
import Audit12
namespace Meet
open Remember Audit12
variable {V : Type} [Inhabited V] [DecidableEq V] {add : V → V → V} {B : V → V → Bool} {first : List V}

/-! ## 1. Any item the law allows can be there after finitely many acts, on top of any run -/
theorem get_item (x : Item) : ∀ l, Runs add B first l → Good add B first x → ∃ m, Runs add B first m ∧ (∀ p, p ∈ l → p ∈ m) ∧ x ∈ world first m := by
  induction x with
  | start i => exact fun l r g => ⟨l, r, fun _ h => h, mem_world.mpr (.inl ⟨i, g, rfl⟩)⟩
  | made u v iu iv =>
    intro l r g
    obtain ⟨m, r1, s1, h1⟩ := iu l r g.1
    obtain ⟨n, r2, s2, h2⟩ := iv m r1 g.2.1
    have hp : (u, v) ∈ pairs add B first n := mem_pairs.mpr ⟨world_mono s2 h1, h2, g.2.2⟩
    by_cases k : (u, v) ∈ n
    · exact ⟨n, r2, fun p h => s2 p (s1 p h), mem_world.mpr (.inr ⟨(u, v), k, rfl⟩)⟩
    · exact ⟨n ++ [(u, v)], .act r2 hp k, fun p h => List.mem_append.mpr (.inl (s2 p (s1 p h))),
        mem_world.mpr (.inr ⟨(u, v), List.mem_append.mpr (.inr (List.mem_singleton.mpr rfl)), rfl⟩)⟩
theorem present_pos {l : List (Item × Item)} {w : V} : 0 < presentOf add first l w ↔ ∃ x, x ∈ world first l ∧ mean add first x = w := by
  unfold presentOf; rw [List.countP_pos]; constructor
  · rintro ⟨x, h, e⟩; exact ⟨x, h, by simpa using e⟩
  · rintro ⟨x, h, e⟩; exact ⟨x, h, by simpa using e⟩
/-- every listed reached meaning is present after finitely many acts -/
theorem get_all : ∀ S : List V, (∀ w, w ∈ S → ∃ x, Good add B first x ∧ mean add first x = w) → ∀ l, Runs add B first l →
    ∃ m, Runs add B first m ∧ (∀ p, p ∈ l → p ∈ m) ∧ ∀ w, w ∈ S → 0 < presentOf add first m w
  | [], _, l, r => ⟨l, r, fun _ h => h, fun _ h => by cases h⟩
  | w :: S, h, l, r => by
    obtain ⟨m, r1, s1, a⟩ := get_all S (fun v hv => h v (List.mem_cons_of_mem _ hv)) l r
    obtain ⟨x, g, e⟩ := h w (List.mem_cons_self _ _)
    obtain ⟨n, r2, s2, hx⟩ := get_item x m r1 g
    refine ⟨n, r2, fun p k => s2 p (s1 p k), fun v hv => ?_⟩
    rcases List.mem_cons.mp hv with k | k
    · rw [k]; exact present_pos.mpr ⟨x, hx, e⟩
    · obtain ⟨y, hy, ey⟩ := present_pos.mp (a v k)
      exact present_pos.mpr ⟨y, world_mono s2 hy, ey⟩

/-! ## 2. The count: a meaning with k items, when no meaning in play has fewer, has at least 2k² pairs that make it -/
theorem count_flat {α β : Type} (f : α → List β) (q : β → Bool) (p1 p2 : α → Bool) (a b : Nat) (dis : ∀ x, p1 x = true → p2 x = true → False)
    (h1 : ∀ x, p1 x = true → a ≤ (f x).countP q) (h2 : ∀ x, p2 x = true → b ≤ (f x).countP q) :
    ∀ l : List α, l.countP p1 * a + l.countP p2 * b ≤ (l.flatMap f).countP q
  | [] => by simp
  | x :: l => by
    have ih := count_flat f q p1 p2 a b dis h1 h2 l
    rw [List.flatMap_cons, List.countP_append, List.countP_cons, List.countP_cons]
    cases c1 : p1 x <;> cases c2 : p2 x
    · simp only [Bool.false_eq_true, if_false, Nat.add_zero]; omega
    · have := h2 x c2; simp only [Bool.false_eq_true, if_false, if_true, Nat.add_zero, Nat.add_mul, Nat.one_mul]; omega
    · have := h1 x c1; simp only [Bool.false_eq_true, if_false, if_true, Nat.add_zero, Nat.add_mul, Nat.one_mul]; omega
    · exact (dis x c1 c2).elim
theorem countP_le {α : Type} (p q : α → Bool) (h : ∀ x, p x = true → q x = true) : ∀ l : List α, l.countP p ≤ l.countP q
  | [] => by simp
  | x :: l => by
    have ih := countP_le p q h l
    rw [List.countP_cons, List.countP_cons]
    cases c : p x
    · simp; omega
    · rw [h x c]; simp only [if_true]; omega
theorem many_pairs (R : Rules add B) (comm : ∀ x y, add x y = add y x) (l : List (Item × Item)) (u w : V) (h : B u w = true) :
    presentOf add first l u * presentOf add first l (add w u) + presentOf add first l (add w u) * presentOf add first l u ≤ pairsOf add B first l w := by
  have b1 : B u (add w u) = true := by rw [R.addR, h, R.silent]; rfl
  have m1 : add u (add w u) = w := by rw [comm u, R.back]
  have b2 : B (add w u) u = true := by rw [R.sym]; exact b1
  have m2 : add (add w u) u = w := R.back w u
  unfold pairsOf pairs
  refine count_flat _ _ (fun x => mean add first x == u) (fun x => mean add first x == add w u) _ _ ?_ ?_ ?_ _
  · intro x e1 e2
    have e1 : mean add first x = u := by simpa using e1
    have e2 : mean add first x = add w u := by simpa using e2
    rw [← e2, e1, R.silent] at b1; cases b1
  · intro x e
    have e : mean add first x = u := by simpa using e
    rw [List.countP_map, List.countP_filter]
    refine countP_le _ _ (fun y k => ?_) _
    have k : mean add first y = add w u := by simpa using k
    simp [makes, e, k, m1, b1]
  · intro x e
    have e : mean add first x = add w u := by simpa using e
    rw [List.countP_map, List.countP_filter]
    refine countP_le _ _ (fun y k => ?_) _
    have k : mean add first y = u := by simpa using k
    simp [makes, e, k, m2, b2]

/-! ## 3. The meaning with the fewest items can always be made once more -/
theorem present_snoc (l : List (Item × Item)) (p : Item × Item) (v : V) :
    presentOf add first (l ++ [p]) v = presentOf add first l v + if add (mean add first p.1) (mean add first p.2) = v then 1 else 0 := by
  unfold presentOf world; rw [List.map_append, ← List.append_assoc, List.countP_append]
  congr 1
  simp only [List.map_cons, List.map_nil, List.countP_cons, List.countP_nil, mean, Nat.zero_add]
  by_cases e : add (mean add first p.1) (mean add first p.2) = v <;> simp [e]
theorem raise (R : Rules add B) (comm : ∀ x y, add x y = add y x) {l : List (Item × Item)} (r : Runs add B first l) (u w : V) (h : B u w = true)
    (pos : 0 < presentOf add first l w) (a : presentOf add first l w ≤ presentOf add first l u) (b : presentOf add first l w ≤ presentOf add first l (add w u)) :
    ∃ p, Runs add B first (l ++ [p]) ∧ add (mean add first p.1) (mean add first p.2) = w := by
  have k := run_allowed r
  have bal := balance l k.1 k.2 w
  have mp := many_pairs (first := first) R comm l u w h
  have q1 : presentOf add first l w * presentOf add first l w ≤ presentOf add first l u * presentOf add first l (add w u) := Nat.mul_le_mul a b
  have q2 : presentOf add first l w * presentOf add first l w ≤ presentOf add first l (add w u) * presentOf add first l u := Nat.mul_le_mul b a
  have q3 : presentOf add first l w ≤ presentOf add first l w * presentOf add first l w := Nat.le_mul_of_pos_left _ pos
  have wait : 0 < waitingOf add B first l w := by omega
  unfold waitingOf at wait
  obtain ⟨p, hp, e⟩ := List.countP_pos.mp wait
  have e : makes add first w p = true ∧ ¬ p ∈ l := by simpa using e
  exact ⟨p, .act r hp e.2, by have := e.1; unfold makes at this; simpa using this⟩

/-! ## 4. So every start can be brought to exactly K of every reached meaning -/
theorem least (f : V → Nat) : ∀ S : List V, S ≠ [] → ∃ w, w ∈ S ∧ ∀ v, v ∈ S → f w ≤ f v
  | [], h => absurd rfl h
  | [w], _ => ⟨w, List.mem_singleton.mpr rfl, fun v h => by rw [List.mem_singleton.mp h]; exact Nat.le_refl _⟩
  | w :: u :: S, _ => by
    obtain ⟨m, hm, h⟩ := least f (u :: S) (by intro e; cases e)
    by_cases k : f w ≤ f m
    · refine ⟨w, List.mem_cons_self _ _, fun v hv => ?_⟩
      rcases List.mem_cons.mp hv with e | e
      · rw [e]; exact Nat.le_refl _
      · exact Nat.le_trans k (h v e)
    · refine ⟨m, List.mem_cons_of_mem _ hm, fun v hv => ?_⟩
      rcases List.mem_cons.mp hv with e | e
      · rw [e]; omega
      · exact h v e
/-- what is still missing below K -/
def missing (f : V → Nat) (K : Nat) : List V → Nat | [] => 0 | w :: S => (K - f w) + missing f K S
theorem missing_le (f g : V → Nat) (K : Nat) (h : ∀ v, f v ≤ g v) : ∀ S : List V, missing g K S ≤ missing f K S
  | [] => Nat.le_refl _
  | w :: S => by have := missing_le f g K h S; have := h w; simp only [missing]; omega
theorem missing_lt (f g : V → Nat) (K : Nat) (h : ∀ v, f v ≤ g v) (w : V) (lt : f w < K) (up : f w < g w) : ∀ S : List V, w ∈ S → missing g K S < missing f K S
  | [], m => by cases m
  | v :: S, m => by
    have le := missing_le f g K h S
    rcases List.mem_cons.mp m with e | e
    · rw [← e]; simp only [missing]; omega
    · have := missing_lt f g K h w lt up S e; have := h v; simp only [missing]; omega
def most (f : V → Nat) : List V → Nat | [] => 0 | w :: S => Nat.max (f w) (most f S)
theorem le_most (f : V → Nat) : ∀ S : List V, ∀ w, w ∈ S → f w ≤ most f S
  | [], _, h => by cases h
  | v :: S, w, h => by
    rcases List.mem_cons.mp h with e | e
    · rw [e]; exact Nat.le_max_left _ _
    · exact Nat.le_trans (le_most f S w e) (Nat.le_max_right _ _)
/-- S lists the reached meanings; each has something other to it that is reached -/
structure Reach (add : V → V → V) (B : V → V → Bool) (first : List V) (S : List V) : Prop where
  only : ∀ x, Good add B first x → mean add first x ∈ S
  all : ∀ w, w ∈ S → ∃ x, Good add B first x ∧ mean add first x = w
  other : ∀ w, w ∈ S → ∃ u, u ∈ S ∧ B u w = true
theorem closed {S : List V} (h : Reach add B first S) {u w : V} (hu : u ∈ S) (hw : w ∈ S) (b : B w u = true) : add w u ∈ S := by
  obtain ⟨x, gx, ex⟩ := h.all w hw; obtain ⟨y, gy, ey⟩ := h.all u hu
  have := h.only (.made x y) ⟨gx, gy, by rw [ex, ey]; exact b⟩
  rw [← ex, ← ey]; exact this
theorem level (R : Rules add B) (comm : ∀ x y, add x y = add y x) {S : List V} (ne : S ≠ []) (rc : Reach add B first S) (K : Nat) :
    ∀ n l, Runs add B first l → missing (presentOf add first l) K S = n → (∀ w, w ∈ S → 0 < presentOf add first l w ∧ presentOf add first l w ≤ K) →
      ∃ m, Runs add B first m ∧ ∀ w, w ∈ S → presentOf add first m w = K := by
  intro n
  induction n using Nat.strongRecOn with
  | _ n ih =>
    intro l r en bd
    obtain ⟨w, hw, mn⟩ := least (presentOf add first l) S ne
    by_cases k : presentOf add first l w = K
    · exact ⟨l, r, fun v hv => Nat.le_antisymm (bd v hv).2 (by rw [← k]; exact mn v hv)⟩
    · have lt : presentOf add first l w < K := by have := (bd w hw).2; omega
      obtain ⟨u, hu, b⟩ := rc.other w hw
      have hs : add w u ∈ S := closed rc hu hw (by rw [R.sym]; exact b)
      obtain ⟨p, r', e⟩ := raise R comm r u w b (bd w hw).1 (mn u hu) (mn _ hs)
      have sn := fun v => present_snoc (add := add) (first := first) l p v
      have ew : presentOf add first (l ++ [p]) w = presentOf add first l w + 1 := by rw [sn, e]; simp
      have up : ∀ v, presentOf add first l v ≤ presentOf add first (l ++ [p]) v := fun v => by rw [sn]; exact Nat.le_add_right _ _
      refine ih (missing (presentOf add first (l ++ [p])) K S) ?_ (l ++ [p]) r' rfl (fun v hv => ⟨Nat.lt_of_lt_of_le (bd v hv).1 (up v), ?_⟩)
      · rw [← en]; exact missing_lt _ _ K up w lt (by omega) S hw
      · by_cases c : w = v
        · rw [← c, ew]; exact lt
        · rw [sn, e, if_neg c]; exact (bd v hv).2
theorem every_K (R : Rules add B) (comm : ∀ x y, add x y = add y x) {S : List V} (ne : S ≠ []) (rc : Reach add B first S) :
    ∃ K0, ∀ K, K0 ≤ K → ∃ m, Runs add B first m ∧ ∀ w, w ∈ S → presentOf add first m w = K := by
  obtain ⟨l, r, _, pos⟩ := get_all (add := add) (B := B) (first := first) S rc.all [] .nil
  exact ⟨most (presentOf add first l) S, fun K h => level R comm ne rc K _ l r rfl (fun w hw => ⟨pos w hw, Nat.le_trans (le_most _ S w hw) h⟩)⟩
theorem world_good {l : List (Item × Item)} (r : Runs add B first l) : ∀ x, x ∈ world first l → Good add B first x := by
  induction r with
  | nil =>
    intro x hx
    rcases mem_world.mp hx with ⟨i, hi, e⟩ | ⟨p, hp, _⟩
    · rw [e]; exact hi
    · cases hp
  | @act l p r hp np ih =>
    intro x hx
    rcases mem_world.mp hx with ⟨i, hi, e⟩ | ⟨q, hq, e⟩
    · rw [e]; exact hi
    · rcases List.mem_append.mp hq with k | k
      · exact ih x (mem_world.mpr (.inr ⟨q, k, e⟩))
      · rw [List.mem_singleton] at k; subst k
        have := mem_pairs.mp hp
        rw [e]; exact ⟨ih _ this.1, ih _ this.2.1, this.2.2⟩
/-- **M3, any size.** Two starts with the same reached meanings, each with something other to it: for every K from some point on,
real runs of finitely many acts bring both to exactly K of every reached meaning and none of any other. -/
theorem they_can_meet (R : Rules add B) (comm : ∀ x y, add x y = add y x) {S : List V} (ne : S ≠ []) {first' : List V} (rc : Reach add B first S) (rc' : Reach add B first' S) :
    ∃ K0, ∀ K, K0 ≤ K → ∃ m m', Runs add B first m ∧ Runs add B first' m' ∧
      (∀ w, w ∈ S → presentOf add first m w = K) ∧ (∀ w, presentOf add first m w = presentOf add first' m' w) := by
  obtain ⟨k1, h1⟩ := every_K R comm ne rc
  obtain ⟨k2, h2⟩ := every_K R comm ne rc'
  refine ⟨Nat.max k1 k2, fun K hK => ?_⟩
  obtain ⟨m, r, e⟩ := h1 K (Nat.le_trans (Nat.le_max_left _ _) hK)
  obtain ⟨m', r', e'⟩ := h2 K (Nat.le_trans (Nat.le_max_right _ _) hK)
  refine ⟨m, m', r, r', e, fun w => ?_⟩
  by_cases hw : w ∈ S
  · rw [e w hw, e' w hw]
  · have z : presentOf add first m w = 0 := Nat.eq_zero_of_not_pos (fun p => by obtain ⟨x, hx, ex⟩ := present_pos.mp p; exact hw (ex ▸ rc.only x (world_good r x hx)))
    have z' : presentOf add first' m' w = 0 := Nat.eq_zero_of_not_pos (fun p => by obtain ⟨x, hx, ex⟩ := present_pos.mp p; exact hw (ex ▸ rc'.only x (world_good r' x hx)))
    rw [z, z']
#print axioms they_can_meet
#print axioms every_K
#print axioms raise
end Meet
