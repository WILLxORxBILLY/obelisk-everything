/-
Settle.lean -- the law "every positive pair performs" evens out the shares. Lean 4.15.0 core only. No `sorry`, no `native_decide`. Any size.
S: the meanings reached. x w: how many items mean w. One round makes, for each meaning w, one item per ordered positive pair (u, w + u).
Fix s in S. The turn by s swaps w and w + s whenever w is other to s. We follow the ratio x w : x (w + s).
-/
namespace Settle
variable {V : Type} (add : V → V → V) (B : V → V → Bool) (S : List V)
/-- F7, F8 (meanings add up, comparison adds up), F18 (the turn), and what "reached" means: closed under making -/
structure Reach : Prop where
  silent : ∀ x, B x x = false
  sym : ∀ x y, B x y = B y x
  addR : ∀ x y z, B x (add y z) = xor (B x y) (B x z)
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  comm : ∀ x y, add x y = add y x
  back : ∀ x u, add (add x u) u = x
  closed : ∀ u w, u ∈ S → w ∈ S → B u w = true → add w u ∈ S
  /-- the turn by a member only reorders the members -/
  turns : ∀ s, s ∈ S → (S.map (fun u => if B u s then add u s else u)).Perm S
def turn (s u : V) : V := if B u s then add u s else u
def total : List Nat → Nat | [] => 0 | a :: l => a + total l
/-- what one pair (u, w + u) contributes to w -/
def part (x : V → Nat) (w u : V) : Nat := if B u w then x u * x (add w u) else 0
/-- one round: the newly made items that mean w -/
def made (x : V → Nat) (w : V) : Nat := total (S.map (part add B x w))
variable {add B S}

theorem total_perm {l m : List Nat} (h : l.Perm m) : total l = total m := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [total, ih]
  | swap a b l => simp [total]; omega
  | trans _ _ h1 h2 => exact h1.trans h2
theorem total_le (p q : Nat) (f g : V → Nat) : ∀ l : List V, (∀ u, u ∈ l → q * f u ≤ p * g u) → q * total (l.map f) ≤ p * total (l.map g)
  | [], _ => by simp [total]
  | a :: l, h => by
      have h1 := h a (List.mem_cons_self _ _); have h2 := total_le p q f g l (fun u m => h u (List.mem_cons_of_mem _ m))
      simp only [List.map_cons, total, Nat.mul_add]; omega
/-- if the totals tie, every term ties -/
theorem total_tie (p q : Nat) (f g : V → Nat) : ∀ l : List V, (∀ u, u ∈ l → q * f u ≤ p * g u) → q * total (l.map f) = p * total (l.map g) →
    ∀ u, u ∈ l → q * f u = p * g u
  | [], _, _, _, m => by cases m
  | a :: l, h, e, u, m => by
      have h1 := h a (List.mem_cons_self _ _); have h2 := total_le p q f g l (fun u m => h u (List.mem_cons_of_mem _ m))
      simp only [List.map_cons, total, Nat.mul_add] at e
      rcases List.mem_cons.mp m with r | r
      · rw [r]; omega
      · exact total_tie p q f g l (fun u m => h u (List.mem_cons_of_mem _ m)) (by omega) u r
theorem total_pos (f : V → Nat) : ∀ l : List V, ∀ u, u ∈ l → 0 < f u → 0 < total (l.map f)
  | [], _, m, _ => by cases m
  | a :: l, u, m, h => by
      simp only [List.map_cons, total]
      rcases List.mem_cons.mp m with r | r
      · rw [r] at h; omega
      · have := total_pos f l u r h; omega

/-- the ratio across s is at most p : q, for every member other to s -/
def Within (add : V → V → V) (B : V → V → Bool) (S : List V) (x : V → Nat) (s : V) (p q : Nat) : Prop := ∀ w, w ∈ S → B w s = true → q * x w ≤ p * x (add w s)

theorem addL (R : Reach add B S) (x y z : V) : B (add x y) z = xor (B x z) (B y z) := by rw [R.sym, R.addR, R.sym z x, R.sym z y]
/-- the count of new w + s, summed in the order the turn gives -/
theorem made_turned (R : Reach add B S) (x : V → Nat) (s w : V) (hs : s ∈ S) : made add B S x (add w s) = total (S.map (fun u => part add B x (add w s) (turn add B s u))) := by
  have p := (R.turns s hs).map (part add B x (add w s))
  rw [List.map_map] at p; exact (total_perm p).symm
theorem swap2 (R : Reach add B S) (a b c : V) : add (add a b) c = add (add a c) b := by rw [R.assoc, R.comm b c, ← R.assoc]
/-- **each pair that makes w has a partner that makes w + s, and exactly one of its two things is moved by the turn** -/
theorem partner (R : Reach add B S) (x : V → Nat) (s w : V) (hw : w ∈ S) (hB : B w s = true) (p q : Nat) (h : Within add B S x s p q) (u : V) (hu : u ∈ S) :
    q * part add B x w u ≤ p * part add B x (add w s) (turn add B s u) := by
  have hB' : B s w = true := by rw [R.sym]; exact hB
  unfold part turn
  cases a : B u w
  · simp
  · cases b : B u s
    · have c : B u (add w s) = true := by rw [R.addR, a, b]; rfl
      have d : B (add w u) s = true := by rw [addL R, hB, b]; rfl
      have e := h (add w u) (R.closed u w hu hw a) d
      simp only [if_true, if_false, Bool.false_eq_true, c, swap2 R w s u]
      calc q * (x u * x (add w u)) = x u * (q * x (add w u)) := by rw [Nat.mul_left_comm]
        _ ≤ x u * (p * x (add (add w u) s)) := Nat.mul_le_mul_left _ e
        _ = p * (x u * x (add (add w u) s)) := by rw [Nat.mul_left_comm]
    · have c : B (add u s) (add w s) = true := by rw [R.addR, addL R, addL R, a, b, hB', R.silent]; rfl
      have e := h u hu b
      have g : add (add w s) (add u s) = add w u := by rw [← R.assoc, swap2 R w s u, R.back]
      simp only [if_true, c, g]
      calc q * (x u * x (add w u)) = (q * x u) * x (add w u) := by rw [Nat.mul_assoc]
        _ ≤ (p * x (add u s)) * x (add w u) := Nat.mul_le_mul_right _ e
        _ = p * (x (add u s) * x (add w u)) := by rw [Nat.mul_assoc]
/-- **1. No ratio across a turn ever grows.** Any start, any size, one pair included. -/
theorem never_grows (R : Reach add B S) (x : V → Nat) (s : V) (hs : s ∈ S) (p q : Nat) (h : Within add B S x s p q) : Within add B S (made add B S x) s p q := by
  intro w hw hB
  rw [made_turned R x s w hs]
  exact total_le p q _ _ S (fun u hu => partner R x s w hw hB p q h u hu)
/-- the same with the start kept beside what is made -/
theorem never_grows_with_start (R : Reach add B S) (x0 x : V → Nat) (s : V) (hs : s ∈ S) (p q : Nat) (h0 : Within add B S x0 s p q) (h : Within add B S x s p q) :
    Within add B S (fun w => x0 w + made add B S x w) s p q := by
  intro w hw hB; have a := h0 w hw hB; have b := never_grows R x s hs p q h w hw hB
  simp only [Nat.mul_add]; omega
/-- **2. If the ratio at w is still the worst after a round, it was the worst before at every member other to both w and s.** -/
theorem tie_back (R : Reach add B S) (x : V → Nat) (pos : ∀ u, u ∈ S → 0 < x u) (s w : V) (hs : s ∈ S) (hw : w ∈ S) (hB : B w s = true) (p q : Nat)
    (h : Within add B S x s p q) (e : q * made add B S x w = p * made add B S x (add w s)) (v : V) (hv : v ∈ S) (h1 : B v s = true) (h2 : B v w = true) :
    q * x v = p * x (add v s) := by
  rw [made_turned R x s w hs] at e
  have t := total_tie p q _ _ S (fun u hu => partner R x s w hw hB p q h u hu) e v hv
  have hB' : B s w = true := by rw [R.sym]; exact hB
  have c : B (add v s) (add w s) = true := by rw [R.addR, addL R, addL R, h2, h1, hB', R.silent]; rfl
  have g : add (add w s) (add v s) = add w v := by rw [← R.assoc, swap2 R w s v, R.back]
  unfold part turn at t
  simp only [h1, h2, if_true, c, g] at t
  have k := pos (add w v) (R.closed v w hv hw h2)
  have t' : (q * x v) * x (add w v) = (p * x (add v s)) * x (add w v) := by rw [Nat.mul_assoc, Nat.mul_assoc]; exact t
  exact Nat.eq_of_mul_eq_mul_right k t'

/-! ## 3. Above one pair there is always a triangle -/
/-- the members hang together: a property that passes from each member to every member other to it holds for all or none -/
def Together (B : V → V → Bool) (S : List V) : Prop := ∀ P : V → Prop, (∃ a, a ∈ S ∧ P a) → (∀ a b, a ∈ S → b ∈ S → P a → B a b = true → P b) → ∀ a, a ∈ S → P a
/-- different members are told apart by some member -/
def Apart (B : V → V → Bool) (S : List V) : Prop := ∀ a b, a ∈ S → b ∈ S → a ≠ b → ∃ t, t ∈ S ∧ B t a ≠ B t b
theorem cancel (R : Reach add B S) {a b c : V} (h : add a c = add b c) : a = b := by rw [← R.back a c, h, R.back]
/-- with a fourth member, w has a member other to it and to s, besides w + s -/
theorem company (R : Reach add B S) (T : Together B S) (s w r : V) (hs : s ∈ S) (hw : w ∈ S) (hB : B w s = true) (hr : r ∈ S) (r1 : r ≠ s) (r2 : r ≠ w) (r3 : r ≠ add w s) :
    ∃ v, v ∈ S ∧ B v s = true ∧ B v w = true ∧ v ≠ add w s := by
  apply Classical.byContradiction; intro no
  have hB' : B s w = true := by rw [R.sym]; exact hB
  have only : ∀ b, b ∈ S → B b w = true → b = s ∨ b = add w s := by
    intro b hb k
    apply Classical.byContradiction; intro n
    have n1 : b ≠ s := fun e => n (Or.inl e); have n2 : b ≠ add w s := fun e => n (Or.inr e)
    cases c : B b s
    · refine no ⟨add w b, R.closed b w hb hw k, by rw [addL R, hB, c]; rfl, by rw [addL R, R.silent, k]; rfl, fun e => n1 ?_⟩
      rw [R.comm w b, R.comm w s] at e; exact cancel R e
    · exact no ⟨b, hb, c, k, n2⟩
  have near : ∀ b, b ∈ S → B b s = true → b = s ∨ b = w ∨ b = add w s := by
    intro b hb k
    cases c : B b w
    · have m : add b s ∈ S := R.closed s b hs hb (by rw [R.sym]; exact k)
      rcases only (add b s) m (by rw [addL R, c, hB']; rfl) with e | e
      · have z : B (add b s) s = true := by rw [addL R, k, R.silent]; rfl
        rw [e, R.silent] at z; cases z
      · exact Or.inr (Or.inl (cancel R e))
    · rcases only b hb c with e | e
      · exact Or.inl e
      · exact Or.inr (Or.inr e)
  have all := T (fun a => a = s ∨ a = w ∨ a = add w s) ⟨s, hs, Or.inl rfl⟩ (by
    intro a b _ hb pa k
    rcases pa with e | e | e
    · rw [e] at k; exact near b hb (by rw [R.sym]; exact k)
    · rw [e] at k; rcases only b hb (by rw [R.sym]; exact k) with f | f
      · exact Or.inl f
      · exact Or.inr (Or.inr f)
    · rw [e, addL R, R.sym w b, R.sym s b] at k
      cases c : B b s
      · rw [c] at k; rcases only b hb (by simpa using k) with f | f
        · exact Or.inl f
        · exact Or.inr (Or.inr f)
      · exact near b hb c) r hr
  rcases all with e | e | e
  · exact r1 e
  · exact r2 e
  · exact r3 e
/-- three members other to s and to each other, one of them w -/
theorem triangle (R : Reach add B S) (A : Apart B S) (s w v : V) (hs : s ∈ S) (hw : w ∈ S) (hB : B w s = true) (hv : v ∈ S) (h1 : B v s = true) (h2 : B v w = true) (h3 : v ≠ add w s) :
    ∃ t, t ∈ S ∧ B t s = true ∧ B t w = true ∧ B t v = true := by
  have hB' : B s w = true := by rw [R.sym]; exact hB
  have h1' : B s v = true := by rw [R.sym]; exact h1
  have h2' : B w v = true := by rw [R.sym]; exact h2
  obtain ⟨t, ht, d⟩ := A (add w v) s (R.closed v w hv hw h2) hs (fun e => h3 (by rw [← e, R.comm w (add w v), R.comm w v, R.back]))
  rw [R.addR] at d
  cases a : B t s <;> cases b : B t w <;> cases c : B t v <;> simp only [a, b, c] at d <;> try exact absurd rfl d
  · exact ⟨add v t, R.closed t v ht hv c, by rw [addL R, h1, a]; rfl, by rw [addL R, h2, b]; rfl, by rw [addL R, R.silent, c]; rfl⟩
  · exact ⟨add w t, R.closed t w ht hw b, by rw [addL R, hB, a]; rfl, by rw [addL R, R.silent, b]; rfl, by rw [addL R, h2', c]; rfl⟩
  · exact ⟨add t s, R.closed s t hs ht (by rw [R.sym]; exact a), by rw [addL R, a, R.silent]; rfl, by rw [addL R, b, hB']; rfl, by rw [addL R, c, h1']; rfl⟩
  · exact ⟨t, ht, a, b, c⟩
theorem made_pos (R : Reach add B S) (x : V → Nat) (pos : ∀ u, u ∈ S → 0 < x u) (each : ∀ w, w ∈ S → ∃ u, u ∈ S ∧ B u w = true) : ∀ w, w ∈ S → 0 < made add B S x w := by
  intro w hw; obtain ⟨u, hu, h⟩ := each w hw
  refine total_pos _ S u hu ?_
  unfold part; rw [if_pos h]; exact Nat.mul_pos (pos u hu) (pos _ (R.closed u w hu hw h))
theorem each_of (T : Together B S) (s w0 : V) (hs : s ∈ S) (hw : w0 ∈ S) (hB : B w0 s = true) : ∀ w, w ∈ S → ∃ u, u ∈ S ∧ B u w = true :=
  T (fun w => ∃ u, u ∈ S ∧ B u w = true) ⟨s, hs, w0, hw, hB⟩ (fun a _ ha _ _ k => ⟨a, ha, k⟩)
/-- **THE THEOREM (rounds).** The members hang together, are told apart, and are more than one pair's three. Every meaning has an item.
If the worst ratio across s is p : q with p > q, then after three rounds every ratio across s is strictly better than p : q. -/
theorem three_rounds_shrink (R : Reach add B S) (T : Together B S) (A : Apart B S) (x : V → Nat) (pos : ∀ u, u ∈ S → 0 < x u)
    (s : V) (hs : s ∈ S) (p q : Nat) (hpq : q < p) (h : Within add B S x s p q) (w : V) (hw : w ∈ S) (hB : B w s = true)
    (r : V) (hr : r ∈ S) (r1 : r ≠ s) (r2 : r ≠ w) (r3 : r ≠ add w s) :
    q * made add B S (made add B S (made add B S x)) w < p * made add B S (made add B S (made add B S x)) (add w s) := by
  have each := each_of T s w hs hw hB
  have pos1 := made_pos R x pos each; have pos2 := made_pos R _ pos1 each
  have in1 := never_grows R x s hs p q h; have in2 := never_grows R _ s hs p q in1; have in3 := never_grows R _ s hs p q in2
  refine Nat.lt_of_le_of_ne (in3 w hw hB) (fun e => ?_)
  have hB' : B s w = true := by rw [R.sym]; exact hB
  have mz : add w s ∈ S := R.closed s w hs hw hB'
  have z1 : B (add w s) s = true := by rw [addL R, hB, R.silent]; rfl
  have z2 : B (add w s) w = true := by rw [addL R, R.silent, hB']; rfl
  have z3 : B w (add w s) = true := by rw [R.sym]; exact z2
  obtain ⟨v, hv, v1, v2, v3⟩ := company R T s w r hs hw hB hr r1 r2 r3
  obtain ⟨t, ht, t1, t2, t3⟩ := triangle R A s w v hs hw hB hv v1 v2 v3
  -- w, v, t, w: three steps back
  have a1 := tie_back R _ pos2 s w hs hw hB p q in2 e v hv v1 v2
  have a2 := tie_back R _ pos1 s v hs hv v1 p q in1 a1 t ht t1 t3
  have a3 := tie_back R x pos s t hs ht t1 p q h a2 w hw hB (by rw [R.sym]; exact t2)
  -- w, w + s, w, w + s: three steps back
  have b1 := tie_back R _ pos2 s w hs hw hB p q in2 e _ mz z1 z2
  have b2 := tie_back R _ pos1 s _ hs mz z1 p q in1 b1 w hw hB z3
  have b3 := tie_back R x pos s w hs hw hB p q h b2 _ mz z1 z2
  rw [R.back] at b3
  have xw := pos w hw; have xz := pos _ mz
  have c1 : q * x (add w s) < p * x (add w s) := Nat.mul_lt_mul_of_pos_right hpq xz
  have c2 : q * x w < p * x w := Nat.mul_lt_mul_of_pos_right hpq xw
  omega
/-- **THE THEOREM (one act at a time).** Each ordered positive pair equally likely next: w is made at the rate `made x w`.
Where the ratio across s is worst and not 1, the smaller side grows faster in proportion. One pair included. -/
theorem gap_closes (R : Reach add B S) (x : V → Nat) (pos : ∀ u, u ∈ S → 0 < x u) (s : V) (hs : s ∈ S) (p q : Nat) (hpq : q < p) (h : Within add B S x s p q)
    (w : V) (hw : w ∈ S) (hB : B w s = true) (worst : q * x w = p * x (add w s)) :
    x (add w s) * made add B S x w < x w * made add B S x (add w s) := by
  have hB' : B s w = true := by rw [R.sym]; exact hB
  have mz : add w s ∈ S := R.closed s w hs hw hB'
  have z1 : B (add w s) s = true := by rw [addL R, hB, R.silent]; rfl
  have z2 : B (add w s) w = true := by rw [addL R, R.silent, hB']; rfl
  have xw := pos w hw; have xz := pos _ mz
  have lt : q * made add B S x w < p * made add B S x (add w s) := by
    refine Nat.lt_of_le_of_ne (never_grows R x s hs p q h w hw hB) (fun e => ?_)
    have b := tie_back R x pos s w hs hw hB p q h e _ mz z1 z2
    rw [R.back] at b
    have c1 : q * x (add w s) < p * x (add w s) := Nat.mul_lt_mul_of_pos_right hpq xz
    have c2 : q * x w < p * x w := Nat.mul_lt_mul_of_pos_right hpq xw
    omega
  have k : q * (x (add w s) * made add B S x w) < q * (x w * made add B S x (add w s)) := by
    calc q * (x (add w s) * made add B S x w) = x (add w s) * (q * made add B S x w) := by rw [Nat.mul_left_comm]
      _ < x (add w s) * (p * made add B S x (add w s)) := Nat.mul_lt_mul_of_pos_left lt xz
      _ = (p * x (add w s)) * made add B S x (add w s) := by rw [Nat.mul_left_comm, Nat.mul_assoc]
      _ = (q * x w) * made add B S x (add w s) := by rw [worst]
      _ = q * (x w * made add B S x (add w s)) := by rw [Nat.mul_assoc]
  exact Nat.lt_of_mul_lt_mul_left k
/-! ## The premises can be met: one pair (3 meanings), two joined pairs (all 15), and the 10 meanings a chain of four reaches -/
theorem together_of_two (h : ∀ a, a ∈ S → ∀ b, b ∈ S → a = b ∨ B a b = true ∨ ∃ c, c ∈ S ∧ B a c = true ∧ B c b = true) : Together B S := by
  intro P ⟨a, ha, pa⟩ step b hb
  rcases h a ha b hb with e | e | ⟨c, hc, e1, e2⟩
  · rw [← e]; exact pa
  · exact step a b ha hb pa e
  · exact step c b hc hb (step a c ha hc pa e1) e2
def bit (x : Fin 16) (i : Nat) : Bool := x.val.testBit i
/-- the chain a - b - c - d; it also carries the full two-pair space -/
def Bc (x y : Fin 16) : Bool :=
  xor (xor (xor (bit x 0 && bit y 1) (bit x 1 && bit y 0)) (xor (bit x 1 && bit y 2) (bit x 2 && bit y 1))) (xor (bit x 2 && bit y 3) (bit x 3 && bit y 2))
def ad (x y : Fin 16) : Fin 16 := ⟨(x.val ^^^ y.val) % 16, Nat.mod_lt _ (by decide)⟩
def three : List (Fin 16) := [1, 2, 3]
def ten : List (Fin 16) := [1, 2, 4, 8, 3, 6, 12, 7, 14, 15]
def fifteen : List (Fin 16) := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
set_option maxRecDepth 100000 in
theorem reach3 : Reach ad Bc three := ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩
set_option maxRecDepth 100000 in
theorem reach10 : Reach ad Bc ten := ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩
set_option maxRecDepth 100000 in
theorem reach15 : Reach ad Bc fifteen := ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩
set_option maxRecDepth 100000 in
theorem joined10 : Together Bc ten ∧ Apart Bc ten := ⟨together_of_two (by decide), by unfold Apart; decide⟩
set_option maxRecDepth 100000 in
theorem joined15 : Together Bc fifteen ∧ Apart Bc fifteen := ⟨together_of_two (by decide), by unfold Apart; decide⟩
#print axioms reach10
#print axioms reach15
#print axioms joined10
#print axioms joined15
#print axioms never_grows
#print axioms never_grows_with_start
#print axioms triangle
#print axioms three_rounds_shrink
#print axioms gap_closes
end Settle
