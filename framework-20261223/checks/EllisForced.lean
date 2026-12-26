/-! # Ellis, forced. Lean 4.15.0 core, no Mathlib. Agent-written, Dec 26, 2026.
All sizes: `V` is any set of meanings with fusion `add`, neither `z`, and the comparison `B` of the register (F2, F7, F8):
symmetric, zero on the diagonal, additive, and nothing but `z` is silent to everything. V may be infinite. -/
set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
namespace Forced
universe u v
variable {V : Type u} (add : V → V → V) (z : V) (B : V → V → Bool)
structure Frame : Prop where
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zadd : ∀ a, add z a = a
  self : ∀ a, add a a = z
  sym : ∀ x y, B x y = B y x
  lin : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  diag : ∀ x, B x x = false
  full : ∀ x, x ≠ z → ∃ k, B x k = true
/-- the turn (step 3) and the firing (steps 51-54) -/
def turn (a x : V) : V := if B a x then add x a else x
def produce (x y : V) : V := if B x y then add x y else z
/-- a level: what it says next depends only on what it says now (Ellis's coherence; the word `reuse`) -/
def Level {Y : Type v} (L : V → Y) (t : V → V) : Prop := ∀ x y, L x = L y → L (t x) = L (t y)
variable {add z B}

section
variable (F : Frame add z B)
include F
theorem Frame.linR (w x y : V) : B w (add x y) = xor (B w x) (B w y) := by rw [F.sym, F.lin, F.sym x, F.sym y]
theorem Frame.Bz (x : V) : B z x = false := by have h := F.lin x x x; rw [F.self, F.diag] at h; have := F.lin x x x
                                               have k : ∀ w, B z w = false := by intro w; have := F.lin z z w; rw [F.zadd] at this; cases h : B z w <;> simp_all
                                               exact k x
theorem Frame.Bz' (x : V) : B x z = false := by rw [F.sym]; exact F.Bz x
theorem Frame.addz (x : V) : add x z = x := by rw [F.comm]; exact F.zadd x
theorem Frame.back (x a : V) : add (add x a) a = x := by rw [F.assoc, F.self, F.addz]
theorem Frame.ne_of (x k : V) (h : B x k = true) : x ≠ z := by intro e; rw [e, F.Bz] at h; exact absurd h (by decide)
theorem Frame.eq_of_add (x y : V) (h : add x y = z) : x = y := by
  have := congrArg (fun t => add t y) h; simp only at this; rw [F.back, F.zadd] at this; exact this
/-- a turn done twice is nothing, so no turn merges -/
theorem Frame.turn_twice (a x : V) : turn add B a (turn add B a x) = x := by
  unfold turn
  cases h : B a x
  · simp [h]
  · have : B a (add x a) = true := by rw [F.linR, h, F.diag]; rfl
    simp [this, F.back]

/-! ## 1. With no priority there is nothing between the parts and the whole. -/
variable {Y : Type v} (L : V → Y) (all : ∀ a, Level L (turn add B a))
include all
/-- one actor moves x and leaves y alone -/
theorem step_away (x y a : V) (e : L x = L y) (h1 : B a x = true) (h2 : B a y = false) : L (add x a) = L x := by
  have := all a x y e
  simp only [turn, h1, h2, if_true] at this
  simp only [Bool.false_eq_true, if_false] at this
  rw [this, e]
/-- if two others are one state, everything is one state with them -/
theorem others_merge_all (p q : V) (e : L p = L q) (pq : B p q = true) : ∀ w, w ≠ z → L w = L p := by
  -- the three meanings of the pair are one state
  have epq : L (add p q) = L p := by
    have := step_away F L all q p p e.symm pq (F.diag p); rw [F.comm q p] at this; rw [this, e]
  -- anything that touches p or q in one of its answers
  have touch : ∀ (x y : V), L x = L p → L y = L p → B x y = true → ∀ w, B x w = true → B y w = false → L w = L p := by
    intro x y ex ey xy w hw1 hw2
    -- a = w + x : other to x, and other to y
    have a1 : B (add w x) x = true := by rw [F.lin, F.sym w, hw1, F.diag]; rfl
    have a2 : B (add w x) y = true := by rw [F.lin, F.sym w, hw2, xy]; rfl
    have t := all (add w x) x (add x y) (by
      have h1 := step_away F L all y x x (ey.trans ex.symm) xy (F.diag x)
      rw [F.comm x y]; rw [h1, ey, ex])
    have a3 : B (add w x) (add x y) = false := by rw [F.linR, a1, a2]; rfl
    simp only [turn, a1, a3, if_true, Bool.false_eq_true, if_false] at t
    have w' : add x (add w x) = w := by rw [F.comm x, F.back]
    rw [w'] at t
    have h1 := step_away F L all y x x (ey.trans ex.symm) xy (F.diag x)
    rw [t, F.comm x y, h1, ey]
  have q' : L q = L p := e.symm
  have qp : B q p = true := by rw [F.sym]; exact pq
  have cell : ∀ w, (B p w = true ∨ B q w = true) → L w = L p := by
    intro w h
    cases h1 : B p w <;> cases h2 : B q w
    · rw [h1, h2] at h; simp at h
    · exact touch q p q' rfl qp w h2 h1
    · exact touch p q rfl q' pq w h1 h2
    · -- other to both: silent to p + q
      have s : B (add p q) w = false := by rw [F.lin, h1, h2]; rfl
      have ps : B p (add p q) = true := by rw [F.linR, F.diag, pq]; rfl
      exact touch p (add p q) rfl epq ps w h1 s
  intro w hw
  cases h1 : B p w
  · cases h2 : B q w
    · -- silent to the whole pair: reach it through a word that is other to it
      obtain ⟨k, hk⟩ := F.full w hw
      -- m = p + k', with k' silent to the pair and other to w
      let k' := add k (add (if B q k then p else z) (if B p k then q else z))
      have kp : B p k' = false := by
        show B p (add k (add _ _)) = false
        rw [F.linR, F.linR]; cases B q k <;> cases h : B p k <;> simp [F.diag, F.Bz', pq]
      have kq : B q k' = false := by
        show B q (add k (add _ _)) = false
        rw [F.linR, F.linR]; cases h : B q k <;> cases B p k <;> simp [F.diag, F.Bz', qp]
      have kw : B w k' = true := by
        show B w (add k (add _ _)) = true
        rw [F.linR, F.linR, hk]; cases B q k <;> cases B p k <;> simp [F.Bz', F.sym w p, F.sym w q, h1, h2]
      have m1 : L (add p k') = L p := cell _ (Or.inr (by rw [F.linR, qp, kq]; rfl))
      -- the actor (p + k') + w moves p + k' to w, and moves q
      have a1 : B (add (add p k') w) (add p k') = true := by
        rw [F.lin, F.diag, F.linR, F.sym w p, h1, kw]; rfl
      have a2 : B (add (add p k') w) q = true := by
        rw [F.lin, F.lin, pq, F.sym k' q, kq, F.sym w q, h2]; rfl
      have t := all (add (add p k') w) (add p k') q (by rw [m1, q'])
      simp only [turn, a1, a2, if_true] at t
      have r : add (add p k') (add (add p k') w) = w := by rw [← F.assoc, F.self, F.zadd]
      rw [r] at t
      rw [t]
      exact cell _ (Or.inl (by rw [F.linR, F.linR, F.linR, pq, F.diag, kp, h1]; rfl))
    · exact cell w (Or.inr h2)
  · exact cell w (Or.inl h1)
/-- if any two meanings that are both something are one state, all of them are -/
theorem merge_two_merge_all (x y : V) (hx : x ≠ z) (hy : y ≠ z) (ne : x ≠ y) (e : L x = L y) : ∀ w, w ≠ z → L w = L x := by
  have : ∃ k, B x k ≠ B y k := by
    obtain ⟨k, hk⟩ := F.full (add x y) (fun h => ne (F.eq_of_add x y h))
    refine ⟨k, ?_⟩; rw [F.lin] at hk; intro h; rw [h] at hk; cases B y k <;> simp at hk
  obtain ⟨k, hk⟩ := this
  cases h1 : B x k <;> cases h2 : B y k <;> rw [h1, h2] at hk
  · exact absurd rfl hk
  · have m := step_away F L all y x k e.symm (by rw [F.sym]; exact h2) (by rw [F.sym]; exact h1)
    have o : B y (add y k) = true := by rw [F.linR, F.diag, h2]; rfl
    intro w hw; rw [others_merge_all F L all y (add y k) m.symm o w hw, e]
  · have m := step_away F L all x y k e (by rw [F.sym]; exact h1) (by rw [F.sym]; exact h2)
    have o : B x (add x k) = true := by rw [F.linR, F.diag, h1]; rfl
    exact others_merge_all F L all x (add x k) m.symm o
  · exact absurd rfl hk
/-- **1. Exactly three levels survive when every actor may act, at every size:** each meaning by itself, "something or neither",
and everything as one. -/
theorem three_levels_only :
    (∀ x y, L x = L y → x = y) ∨
    ((∀ x y, x ≠ z → y ≠ z → L x = L y) ∧ (∀ x, x ≠ z → L x ≠ L z)) ∨ (∀ x y, L x = L y) := by
  classical
  by_cases inj : ∀ x y, L x = L y → x = y
  · exact Or.inl inj
  · right
    have ⟨x, hx⟩ := Classical.not_forall.1 inj
    have ⟨y, hxy⟩ := Classical.not_forall.1 hx
    have e : L x = L y := Classical.byContradiction (fun h => hxy (fun h' => absurd h' h))
    have ne : x ≠ y := fun h => hxy (fun _ => h)
    -- if z is merged with something, everything is merged
    have zero : ∀ y, y ≠ z → L z = L y → ∀ w, L w = L z := by
      intro y hy e w
      obtain ⟨k, hk⟩ := F.full y hy
      have m := step_away F L all y z k e.symm (by rw [F.sym]; exact hk) (F.Bz' k)
      have o : B y (add y k) = true := by rw [F.linR, F.diag, hk]; rfl
      by_cases hw : w = z
      · rw [hw]
      · rw [others_merge_all F L all y (add y k) m.symm o w hw, e]
    by_cases hx0 : x = z
    · right; subst hx0; have g := zero y (fun h => ne h.symm) e; intro a b; rw [g a, g b]
    · by_cases hy0 : y = z
      · right; subst hy0; have g := zero x hx0 e.symm; intro a b; rw [g a, g b]
      · have g := merge_two_merge_all F L all x y hx0 hy0 ne e
        by_cases h0 : ∃ w, w ≠ z ∧ L w = L z
        · right; obtain ⟨w, hw, ew⟩ := h0; have g' := zero w hw ew.symm; intro a b; rw [g' a, g' b]
        · left; exact ⟨fun a b ha hb => by rw [g a ha, g b hb], fun w hw ew => h0 ⟨w, hw, ew⟩⟩
end

/-! ## 2. One actor. A set of questions is a level for an actor exactly when the actor is silent to all of it, or the
actor's own question is recoverable from it. So coherence is recovery, a second time. -/
section
variable (F : Frame add z B)
include F
theorem reads_turn (a x w : V) : B (turn add B a x) w = xor (B x w) (B a x && B a w) := by
  unfold turn; cases h : B a x
  · simp
  · simp [F.lin]
/-- same answers to every question in S -/
def Same (B : V → V → Bool) (S : V → Prop) (x y : V) : Prop := ∀ w, S w → B x w = B y w
theorem questions_level_iff (S : V → Prop) (a : V) :
    (∀ x y, Same B S x y → Same B S (turn add B a x) (turn add B a y)) ↔
      ((∀ w, S w → B a w = false) ∨ (∀ x y, Same B S x y → B x a = B y a)) := by
  classical
  constructor
  · intro h
    by_cases s : ∀ w, S w → B a w = false
    · exact Or.inl s
    · right
      have ⟨w, hw⟩ := Classical.not_forall.1 s
      have ⟨sw, aw⟩ := Classical.not_imp.1 hw
      have aw' : B a w = true := by cases q : B a w; exact absurd q aw; rfl
      intro x y e
      have t := h x y e w sw
      rw [reads_turn F, reads_turn F, e w sw, aw', F.sym a x, F.sym a y] at t
      cases h1 : B x a <;> cases h2 : B y a <;> rw [h1, h2] at t <;> cases B y w <;> simp at t <;> rfl
  · intro h x y e w sw
    rw [reads_turn F, reads_turn F, e w sw]
    cases h with
    | inl s => rw [s w sw]; simp
    | inr r => rw [F.sym a x, F.sym a y, r x y e]
end

/-! ## 3. A level with its own law cannot be acted on from outside, and nothing outside it ever shows in it. -/
section
variable {A : Type u} {X : Type u} {Y : Type v} (act : A → X → X)
def doAll : List A → X → X
  | [], x => x
  | a :: as, x => doAll as (act a x)
/-- **3a.** Two states that read the same now read the same after every sequence of admitted acts. -/
theorem outside_never_shows (L : X → Y) (co : ∀ a x y, L x = L y → L (act a x) = L (act a y)) :
    ∀ h x y, L x = L y → L (doAll act h x) = L (doAll act h y)
  | [], _, _, e => e
  | a :: as, x, y, e => outside_never_shows L co as _ _ (co a x y e)
/-- **3b.** If something outside shows even once, the level has no law of its own. -/
theorem shows_once_no_law (L : X → Y) (h : List A) (x y : X) (e : L x = L y) (d : L (doAll act h x) ≠ L (doAll act h y)) :
    ¬ ∀ a x y, L x = L y → L (act a x) = L (act a y) := fun co => d (outside_never_shows act L co h x y e)
/-- **3c.** The repair always exists: for any question there is a level that answers it and has its own law, and every other
such level already contains it. (The word `compile`.) -/
theorem repair_exists (q : X → Y) :
    let M : X → List A → Y := fun x h => q (doAll act h x)
    (∀ x y, M x = M y → q x = q y) ∧ (∀ a x y, M x = M y → M (act a x) = M (act a y)) ∧
    (∀ (W : Type v) (L : X → W), (∀ x y, L x = L y → q x = q y) → (∀ a x y, L x = L y → L (act a x) = L (act a y)) →
      ∀ x y, L x = L y → M x = M y) := by
  refine ⟨fun x y e => congrFun e [], fun a x y e => funext fun h => congrFun e (a :: h), ?_⟩
  intro W L an co x y e; funext h
  exact an _ _ (outside_never_shows act L co h x y e)
end

/-! ## 4. The arrow is the firing. A turn never merges at any level; a firing always merges. -/
section
variable (F : Frame add z B)
include F
theorem no_arrow_in_a_turn {Y : Type v} (L : V → Y) (a : V) (co : Level L (turn add B a)) (x y : V)
    (e : L (turn add B a x) = L (turn add B a y)) : L x = L y := by
  have := co _ _ e; rwa [F.turn_twice, F.turn_twice] at this
/-- the actor itself and neither both leave neither; so do any two silent to the actor -/
theorem a_firing_merges (a x y : V) (hx : B a x = false) (hy : B a y = false) : produce add z B a x = produce add z B a y := by
  unfold produce; rw [hx, hy]; rfl
theorem a_firing_has_an_arrow (a : V) (ha : a ≠ z) : ∃ x y, x ≠ y ∧ produce add z B a x = produce add z B a y :=
  ⟨a, z, ha, a_firing_merges F a a z (F.diag a) (F.Bz' a)⟩
/-- when it fires, the trace and either maker give the other maker: nothing is lost if a maker is kept -/
theorem maker_repairs (x y : V) (h : B x y = true) : add x (produce add z B x y) = y := by
  unfold produce; rw [if_pos h, ← F.assoc, F.self, F.zadd]
/-- on two others the turn and the firing leave the same thing; they differ only on a silent pair, where the turn keeps x and the
firing leaves neither. So the arrow is in the reading: the thing crossed (F19) can be turned back, the trace (F13) cannot. -/
theorem same_crossing_two_readings (a x : V) : (B a x = true → turn add B a x = produce add z B a x) ∧
    (B a x = false → turn add B a x = x ∧ produce add z B a x = z) := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · unfold turn produce; rw [if_pos h, if_pos h, F.comm]
  · unfold turn produce; rw [h]; exact ⟨rfl, rfl⟩
/-- the trace alone does not say who made it: both orders leave the same trace -/
theorem trace_hides_order (x y : V) : produce add z B x y = produce add z B y x := by
  unfold produce; rw [F.sym y x, F.comm y x]
end

/-! ## 5. The averaging problem is the comparison. `q` is a charge (step 23): the paid, quadratic law. -/
section
variable (F : Frame add z B) (q : V → Bool) (ch : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y))
/-- fuse a list of patches -/
def fuse (add : V → V → V) (z : V) : List V → V
  | [] => z
  | x :: xs => add x (fuse add z xs)
/-- the law read patch by patch, then fused -/
def each (q : V → Bool) : List V → Bool
  | [] => false
  | x :: xs => xor (q x) (each q xs)
/-- is x other to an odd number of the list; and the parity of the number of other pairs in a list -/
def oddOther (B : V → V → Bool) (x : V) : List V → Bool
  | [] => false
  | y :: ys => xor (B x y) (oddOther B x ys)
def otherPairs (B : V → V → Bool) : List V → Bool
  | [] => false
  | x :: xs => xor (oddOther B x xs) (otherPairs B xs)
include F ch
/-- **5a. Two patches: the law of the fusion and the fusion of the laws agree exactly when the patches are silent.** -/
theorem averaging_commutes_iff_silent (x y : V) : q (add x y) = xor (q x) (q y) ↔ B x y = false := by
  rw [ch]; cases q x <;> cases q y <;> cases B x y <;> simp
theorem B_fuse (x : V) : ∀ l, B x (fuse add z l) = oddOther B x l
  | [] => F.Bz' x
  | y :: ys => by show B x (add y _) = _; rw [F.linR, B_fuse x ys]; rfl
/-- **5b. Any number of patches: the gap is the parity of the number of other pairs.** -/
theorem gap_is_other_pairs (qz : q z = false) : ∀ l, q (fuse add z l) = xor (each q l) (otherPairs B l)
  | [] => qz
  | x :: xs => by
      show q (add x _) = _; rw [ch, gap_is_other_pairs qz xs, B_fuse F q ch]
      show _ = xor (xor (q x) (each q xs)) (xor (oddOther B x xs) (otherPairs B xs))
      cases q x <;> cases each q xs <;> cases otherPairs B xs <;> cases oddOther B x xs <;> rfl
omit ch in
/-- **5c. The free laws have no gap:** a turn by a fixed actor commutes with fusion. -/
theorem turn_commutes_with_fusion (a x y : V) : turn add B a (add x y) = add (turn add B a x) (turn add B a y) := by
  unfold turn; rw [F.linR]
  have sw : ∀ p q r : V, add (add p q) r = add (add p r) q := by intro p q r; rw [F.assoc, F.comm q r, ← F.assoc]
  cases B a x <;> cases B a y <;> simp
  · rw [F.assoc]
  · rw [sw]
  · rw [← F.assoc, sw x a y, F.back]
end

/-! ## 6. The past. Facts are mutually silent words; an act is a turn by a word that acts. -/
section
variable (F : Frame add z B)
include F
/-- **6a.** An act keeps every fact it is silent to and changes every fact it is other to. -/
theorem act_keeps_iff_silent (a f : V) : turn add B a f = f ↔ B a f = false := by
  unfold turn; cases h : B a f
  · simp
  · simp; intro e; have : a = z := by
      have := congrArg (fun t => add f t) e; simp only at this; rwa [← F.assoc, F.self, F.zadd] at this
    rw [this, F.Bz] at h; exact absurd h (by decide)
/-- **6b.** The asker's own word is never disturbed by its act, nor by any later act that names it only through itself:
the act is f + (g + α), with α silent to f and g. -/
theorem memory_word_stays (f g al : V) (h1 : B f al = false) (h2 : B g al = false) :
    turn add B (add f (add g al)) al = al := by
  rw [act_keeps_iff_silent F, F.lin, F.lin, h1, h2, F.diag]; rfl
/-- **6c.** With a fresh asker for the next question (old memory `m`, new fact to let go `f'`, new question `g'`, new word `al'`,
all silent to m), the old memory word stays too. -/
theorem old_memory_stays (m f' g' al' : V) (h1 : B f' m = false) (h2 : B g' m = false) (h3 : B al' m = false) :
    turn add B (add f' (add g' al')) m = m := by
  rw [act_keeps_iff_silent F, F.lin, F.lin, h1, h2, h3]; rfl
/-- **6d.** With no fresh asker the old fact cannot be kept: the act that settles g lets f go. -/
theorem closed_world_lets_go (f g : V) (h : B f g = true) : turn add B (add f g) f = g := by
  unfold turn; have : B (add f g) f = true := by rw [F.lin, F.diag, F.sym g f, h]; rfl
  rw [if_pos this, ← F.assoc, F.self, F.zadd]
end

/-! ## 7. The chain's worlds: only a word that acts is an actor. `q` is the charge: q = 1 acts, q = 0 can be read (steps 23, 26c, 66). -/
section
variable (F : Frame add z B) (q : V → Bool) (ch : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y))
include F ch
/-- **7a.** Whether a word acts or reads is a level for every actor that acts, at every size, and nothing need be kept for it. -/
theorem acts_or_reads_is_a_level (a : V) (ha : q a = true) (x : V) : q (turn add B a x) = q x := by
  unfold turn; cases h : B a x
  · simp
  · rw [if_pos rfl, ch, ha, F.sym x a, h]; cases q x <;> rfl
/-- **7b.** Two facts in conflict make an act: the firing of f with g is a word that acts, and its turn carries f to g and g to f. -/
theorem conflict_makes_the_act (f g : V) (hf : q f = false) (hg : q g = false) (h : B f g = true) :
    q (produce add z B f g) = true ∧ turn add B (produce add z B f g) f = g ∧ turn add B (produce add z B f g) g = f := by
  have p : produce add z B f g = add f g := by unfold produce; rw [if_pos h]
  rw [p]; refine ⟨by rw [ch, hf, hg, h]; rfl, closed_world_lets_go F f g h, ?_⟩
  rw [F.comm f g]; exact closed_world_lets_go F g f (by rw [F.sym]; exact h)
/-- **7c.** The act hides which question was asked: every fact other to an act is the old fact of some question with that same act. -/
theorem act_hides_the_question (a f : V) (ha : q a = true) (hf : q f = false) (h : B a f = true) :
    q (add f a) = false ∧ B f (add f a) = true ∧ produce add z B f (add f a) = a := by
  have b : B f (add f a) = true := by rw [F.linR, F.diag, F.sym f a, h]; rfl
  refine ⟨by rw [ch, hf, ha, F.sym f a, h]; rfl, b, ?_⟩
  unfold produce; rw [if_pos b, ← F.assoc, F.self, F.zadd]
omit ch in
/-- **7d.** The same trace has two different first makers, and both are still in the world: no reading of the trace finds the maker. -/
theorem no_reading_finds_the_maker {Y : Type v} (read : V → Y) (x y : V) (h : B x y = true) :
    read (produce add z B x y) = read (produce add z B y x) ∧ x ≠ y :=
  ⟨by rw [trace_hides_order F x y], fun e => by rw [e, F.diag] at h; exact absurd h (by decide)⟩
end
end Forced
#print axioms Forced.Frame.turn_twice
#print axioms Forced.others_merge_all
#print axioms Forced.three_levels_only
#print axioms Forced.questions_level_iff
#print axioms Forced.outside_never_shows
#print axioms Forced.shows_once_no_law
#print axioms Forced.repair_exists
#print axioms Forced.no_arrow_in_a_turn
#print axioms Forced.a_firing_has_an_arrow
#print axioms Forced.maker_repairs
#print axioms Forced.trace_hides_order
#print axioms Forced.same_crossing_two_readings
#print axioms Forced.averaging_commutes_iff_silent
#print axioms Forced.gap_is_other_pairs
#print axioms Forced.turn_commutes_with_fusion
#print axioms Forced.act_keeps_iff_silent
#print axioms Forced.memory_word_stays
#print axioms Forced.old_memory_stays
#print axioms Forced.closed_world_lets_go
#print axioms Forced.acts_or_reads_is_a_level
#print axioms Forced.conflict_makes_the_act
#print axioms Forced.act_hides_the_question
#print axioms Forced.no_reading_finds_the_maker
