/-! # Whether two things are compared depends on those two only

Agent-written, Dec 29, 2026 (Maldacena session). Lean 4.15.0, core only. Steps 51, 52, 79, 90, 93 and 97. Billy, Dec 29, asked "Should whether two
things get compared depend only on those two things?": "Yes, only those two". This file says what follows, for every frame, every start and every law,
and which other premises are used. Here a law may read the whole record and how each of the two was made. The premises:
- `OnlyTwo`: the answer is the same in every record (Billy, Dec 29; it is P2).
- `ByMeaning`: of the two, the law reads what they mean, not how they were made (decision 4, P1).
- `NoNames`: a shared turn never changes the answer (decision 3).
- `Acts`: somewhere, two that are other are allowed (decision 1).
Results:
1. `every_other`: with all four, any two others are allowed, in every record.
2. `order_shuts_nothing`: with `OnlyTwo` alone, whatever one run makes, any other run can still make. This is step 90's demand (NoneShutOut), which
   step 93 adopted. It now follows.
3. `nothing_withheld`: with all four, if u and v can be made and are other, so can [u, v].
4. `never_stops`: with all four, from a start in which two are other, every record has an allowed pair that is not yet done.
5. Each premise is needed: `without_names`, `without_meaning`, `without_acts`; for `OnlyTwo`, `ActsInEveryWorld.lean`.
6. `can_be_put_off`: allowed is not done. There are runs of any length that never do an allowed pair that was ready at the start. -/
namespace OnlyThoseTwo
/-- a comparison: symmetric, silent to itself, additive -/
structure Frame (M : Type) where
  add : M → M → M
  B : M → M → Bool
  comm : ∀ m n, add m n = add n m
  assoc : ∀ m n k, add (add m n) k = add m (add n k)
  back : ∀ m n, add (add m n) n = m
  B_add : ∀ a m n, B a (add m n) = (B a m != B a n)
  self : ∀ a, B a a = false
  symm : ∀ a b, B a b = B b a
variable {M : Type} (F : Frame M)
def turn (a m : M) : M := if F.B a m then F.add m a else m
theorem turn_one {a m : M} (h : F.B a m = true) : turn F a m = F.add m a := if_pos h
theorem turn_zero {a m : M} (h : F.B a m = false) : turn F a m = m := if_neg (by rw [h]; decide)
theorem B_add' (a b m : M) : F.B (F.add a b) m = (F.B a m != F.B b m) := by rw [F.symm, F.B_add, F.symm m a, F.symm m b]
/-- a turn is additive -/
theorem turn_add (a m n : M) : turn F a (F.add m n) = F.add (turn F a m) (turn F a n) := by
  have swap : ∀ m n k, F.add (F.add m n) k = F.add (F.add m k) n := fun m n k => by rw [F.assoc, F.comm n k, ← F.assoc]
  cases h : F.B a m <;> cases k : F.B a n
  · rw [turn_zero F h, turn_zero F k, turn_zero F (by rw [F.B_add, h, k]; rfl)]
  · rw [turn_zero F h, turn_one F k, turn_one F (by rw [F.B_add, h, k]; rfl), F.assoc]
  · rw [turn_one F h, turn_zero F k, turn_one F (by rw [F.B_add, h, k]; rfl), swap]
  · rw [turn_one F h, turn_one F k, turn_zero F (by rw [F.B_add, h, k]; rfl), ← F.assoc, swap m a n, F.back]

inductive Thing (M : Type) | start (m : M) (i : Nat) | made (u v : Thing M)
open Thing
def mean : Thing M → M | start m _ => m | made u v => F.add (mean u) (mean v)
/-- the turn, on every start item of a thing -/
def turnT (a : M) : Thing M → Thing M | start m i => start (turn F a m) i | made u v => made (turnT a u) (turnT a v)
theorem mean_turnT (a : M) : ∀ t, mean F (turnT F a t) = turn F a (mean F t)
  | start _ _ => rfl
  | made u v => by simp only [turnT, mean, mean_turnT a u, mean_turnT a v, turn_add]
abbrev Rec (M : Type) := List (Thing M)
abbrev Law (M : Type) := Rec M → Thing M → Thing M → Prop
def OnlyTwo (L : Law M) : Prop := ∀ R T u v, L R u v → L T u v
def ByMeaning (L : Law M) : Prop := ∀ R u v u' v', mean F u = mean F u' → mean F v = mean F v' → L R u v → L R u' v'
def NoNames (L : Law M) : Prop := ∀ a R u v, L R u v → L (R.map (turnT F a)) (turnT F a u) (turnT F a v)
def Acts (L : Law M) : Prop := ∃ R u v, F.B (mean F u) (mean F v) = true ∧ L R u v
/-- shared turns carry any two others to any other two -/
theorem spread (P : M → M → Prop) (step : ∀ a m n, P m n → P (turn F a m) (turn F a n)) {m n m' n' : M} (h : F.B m n = true) (h' : F.B m' n' = true)
    (p : P m n) : P m' n' := by
  have move : ∀ m m', F.B m m' = true → turn F (F.add m m') m = m' := fun m m' h => by
    rw [turn_one F (by rw [B_add', F.self, F.symm, h]; rfl), F.comm m m', F.comm m, F.back]
  -- the first of the two, along one other
  have first : ∀ m m' n, F.B m m' = true → F.B m n = true → P m n → ∃ k, F.B m' k = true ∧ P m' k := by
    intro m m' n h k p
    have q := step (F.add m m') m n p; rw [move m m' h] at q
    refine ⟨_, ?_, q⟩
    cases e : F.B m' n with
    | true => rw [turn_zero F (by rw [B_add', k, e]; rfl)]; exact e
    | false => rw [turn_one F (by rw [B_add', k, e]; rfl), F.B_add, F.B_add, e, F.symm, h, F.self]; rfl
  have via : ∃ k, F.B m' k = true ∧ P m' k := by
    cases z : F.B m m' with
    | true => exact first m m' n z h p
    | false =>
      have ⟨w, w1, w2⟩ : ∃ w, F.B m w = true ∧ F.B w m' = true := by
        cases e : F.B n m' with
        | true => exact ⟨n, h, e⟩
        | false => cases e' : F.B m n' with
          | true => exact ⟨n', e', by rw [F.symm]; exact h'⟩
          | false => exact ⟨F.add n n', by rw [F.B_add, h, e']; rfl, by rw [B_add', e, F.symm, h']; rfl⟩
      obtain ⟨k, k1, k2⟩ := first m w n w1 h p
      exact first w m' k w2 k1 k2
  -- the second, with the first held
  have second : ∀ k, F.B m' k = true → F.B k n' = true → P m' k → P m' n' := by
    intro k k1 k2 q
    have := step (F.add k n') m' k q
    rwa [move k n' k2, turn_zero F (by rw [B_add', F.symm, k1, F.symm, h']; rfl)] at this
  obtain ⟨k, k1, q⟩ := via
  cases e : F.B k n' with
  | true => exact second k k1 e q
  | false =>
    have := step m' m' k q
    rw [turn_zero F (F.self m'), turn_one F k1] at this
    exact second _ (by rw [F.B_add, k1, F.self]; rfl) (by rw [B_add', e, h']; rfl) this
/-- **Any two others are allowed, in every record.** -/
theorem every_other {L : Law M} (two : OnlyTwo L) (mg : ByMeaning F L) (nn : NoNames F L) (act : Acts F L) :
    ∀ R u v, F.B (mean F u) (mean F v) = true → L R u v := by
  obtain ⟨R0, u0, v0, b0, l0⟩ := act
  intro R u v b
  have : (fun m n => L R (start m 0) (start n 0)) (mean F u) (mean F v) := by
    refine spread F (fun m n => L R (start m 0) (start n 0)) (fun a m n p => ?_) b0 b (mg R u0 v0 (start (mean F u0) 0) (start (mean F v0) 0) rfl rfl (two R0 R _ _ l0))
    exact two _ _ _ _ (nn a R _ _ p)
  exact mg R (start (mean F u) 0) (start (mean F v) 0) u v rfl rfl this

/-- u and v are there and are other, the law allows them, and [u, v] is not yet made -/
def Allowed (L : Law M) (R : Rec M) (u v : Thing M) : Prop := u ∈ R ∧ v ∈ R ∧ F.B (mean F u) (mean F v) = true ∧ L R u v ∧ made u v ∉ R
/-- the runs that begin at R -/
inductive Later (L : Law M) (R : Rec M) : Rec M → Prop
  | refl : Later L R R
  | act {T : Rec M} {u v : Thing M} : Later L R T → Allowed F L T u v → Later L R (made u v :: T)
theorem Later.sub {L : Law M} {R T : Rec M} (h : Later F L R T) : ∀ c ∈ R, c ∈ T := by
  induction h with
  | refl => exact fun _ h => h
  | act _ _ ih => exact fun c h => List.mem_cons_of_mem _ (ih c h)
/-- **Who went first shuts nothing out,** when the law looks at the two only. No other premise is used. -/
theorem order_shuts_nothing {L : Law M} (two : OnlyTwo L) {S R T : Rec M} (r : Later F L S R) (t : Later F L S T) : ∃ U, Later F L R U ∧ ∀ c ∈ T, c ∈ U := by
  induction t with
  | refl => exact ⟨R, Later.refl, r.sub⟩
  | @act T u v _ al ih =>
    obtain ⟨U, k, sub⟩ := ih
    by_cases h : made u v ∈ U
    · refine ⟨U, k, fun c hc => ?_⟩
      rcases List.mem_cons.1 hc with rfl | hc
      · exact h
      · exact sub c hc
    · refine ⟨_, Later.act k ⟨sub u al.1, sub v al.2.1, al.2.2.1, two _ _ _ _ al.2.2.2.1, h⟩, fun c hc => ?_⟩
      rcases List.mem_cons.1 hc with rfl | hc
      · exact List.mem_cons_self _ _
      · exact List.mem_cons_of_mem _ (sub c hc)
def Makeable (L : Law M) (S : Rec M) (c : Thing M) : Prop := ∃ R, Later F L S R ∧ c ∈ R
theorem Later.trans {L : Law M} {R T U : Rec M} (h : Later F L R T) (k : Later F L T U) : Later F L R U := by
  induction k with
  | refl => exact h
  | act _ al ih => exact Later.act ih al
/-- **Nothing is withheld.** -/
theorem nothing_withheld {L : Law M} (two : OnlyTwo L) (mg : ByMeaning F L) (nn : NoNames F L) (act : Acts F L) {S : Rec M} {u v : Thing M}
    (hu : Makeable F L S u) (hv : Makeable F L S v) (b : F.B (mean F u) (mean F v) = true) : Makeable F L S (made u v) := by
  obtain ⟨R, r, hu⟩ := hu; obtain ⟨T, t, hv⟩ := hv
  obtain ⟨U, k, sub⟩ := order_shuts_nothing F two r t
  by_cases h : made u v ∈ U
  · exact ⟨U, r.trans F k, h⟩
  · exact ⟨_, Later.act (r.trans F k) ⟨k.sub F u hu, sub v hv, b, every_other F two mg nn act _ _ _ b, h⟩, List.mem_cons_self _ _⟩
theorem longest (P : Thing M → Prop) : ∀ R : Rec M, (∃ t ∈ R, P t) → ∃ t ∈ R, P t ∧ ∀ u ∈ R, P u → sizeOf u ≤ sizeOf t
  | [], h => by obtain ⟨t, h, _⟩ := h; cases h
  | x :: R, h => by
    by_cases k : ∃ t ∈ R, P t
    · obtain ⟨t, ht, m, top⟩ := longest P R k
      by_cases q : P x ∧ sizeOf t < sizeOf x
      · refine ⟨x, List.mem_cons_self _ _, q.1, fun u hu mu => ?_⟩
        rcases List.mem_cons.1 hu with rfl | hu
        · exact Nat.le_refl _
        · exact Nat.le_of_lt (Nat.lt_of_le_of_lt (top u hu mu) q.2)
      · refine ⟨t, List.mem_cons_of_mem _ ht, m, fun u hu mu => ?_⟩
        rcases List.mem_cons.1 hu with rfl | hu
        · exact Nat.le_of_not_lt fun z => q ⟨mu, z⟩
        · exact top u hu mu
    · obtain ⟨t, ht, m⟩ := h
      rcases List.mem_cons.1 ht with rfl | ht
      · refine ⟨t, List.mem_cons_self _ _, m, fun u hu mu => ?_⟩
        rcases List.mem_cons.1 hu with rfl | hu
        · exact Nat.le_refl _
        · exact absurd ⟨u, hu, mu⟩ k
      · exact absurd ⟨t, ht, m⟩ k
/-- **It never stops.** -/
theorem never_stops {L : Law M} (two : OnlyTwo L) (mg : ByMeaning F L) (nn : NoNames F L) (act : Acts F L) {S R : Rec M}
    (st : ∃ u ∈ S, ∃ v ∈ S, F.B (mean F u) (mean F v) = true) (r : Later F L S R) : ∃ u v, Allowed F L R u v := by
  obtain ⟨u, hu, v, hv, b⟩ := st
  obtain ⟨z, hz, ⟨w, hw, bz⟩, top⟩ := longest (fun t => ∃ w ∈ R, F.B (mean F t) (mean F w) = true) R ⟨u, r.sub F u hu, v, r.sub F v hv, b⟩
  refine ⟨z, w, hz, hw, bz, every_other F two mg nn act _ _ _ bz, fun h => ?_⟩
  have := top _ h ⟨w, hw, by show F.B (F.add _ _) _ = true; rw [B_add', bz, F.self]; rfl⟩
  simp at this; omega
/-- **Allowed is not done.** From one x and one y there are runs of any length in which [x, y], ready from the start, is never made. -/
theorem can_be_put_off {L : Law M} (two : OnlyTwo L) (mg : ByMeaning F L) (nn : NoNames F L) (act : Acts F L) {x y : Thing M}
    (b : F.B (mean F x) (mean F y) = true) (hx : ∀ u v, x ≠ made u v) (hy : ∀ u v, y ≠ made u v) :
    ∀ n, ∃ R, Later F L [x, y] R ∧ R.length = n + 2 ∧ made x y ∉ R := by
  have ne : y ≠ x := fun h => by rw [h, F.self] at b; exact absurd b (by decide)
  -- the run y, [y, x], [[y, x], x], …
  have go : ∀ n, ∃ R t, Later F L [x, y] R ∧ R.length = n + 2 ∧ made x y ∉ R ∧ x ∈ R ∧ t ∈ R ∧ F.B (mean F t) (mean F x) = true ∧ t ≠ x ∧ ∀ u ∈ R, sizeOf u ≤ sizeOf t ∨ u = x := by
    intro n; induction n with
    | zero =>
      refine ⟨_, y, Later.refl, rfl, fun h => ?_, by simp, by simp, by rw [F.symm]; exact b, ne, fun u hu => ?_⟩
      · rcases List.mem_cons.1 h with h | h
        · exact hx _ _ h.symm
        · exact hy _ _ (List.mem_singleton.1 h).symm
      · rcases List.mem_cons.1 hu with h | h
        · exact Or.inr h
        · exact Or.inl (by rw [List.mem_singleton.1 h]; exact Nat.le_refl _)
    | succ n ih =>
      obtain ⟨R, t, l, len, no, xR, tR, bt, tx, top⟩ := ih
      have new : made t x ∉ R := fun h => by
        rcases top _ h with k | k
        · simp at k; omega
        · exact hx _ _ k.symm
      refine ⟨_, made t x, Later.act l ⟨tR, xR, bt, every_other F two mg nn act _ _ _ bt, new⟩, by simp [len], fun h => ?_, List.mem_cons_of_mem _ xR, List.mem_cons_self _ _, ?_, fun h => hx _ _ h.symm, fun u hu => ?_⟩
      · rcases List.mem_cons.1 h with h | h
        · injection h with h1 _; exact tx h1.symm
        · exact no h
      · show F.B (F.add _ _) _ = true; rw [B_add', bt, F.self]; rfl
      · rcases List.mem_cons.1 hu with rfl | hu
        · exact Or.inl (Nat.le_refl _)
        · rcases top u hu with k | k
          · left; simp; omega
          · exact Or.inr k
  intro n; obtain ⟨R, _, l, len, no, _⟩ := go n; exact ⟨R, l, len, no⟩

/-! ## Each premise is needed -/
/-- one pair: 1 = x, 2 = y, 3 = x + y -/
def one : Frame (Fin 4) where
  add m n := ⟨m.val ^^^ n.val, Nat.xor_lt_two_pow (n := 2) m.isLt n.isLt⟩
  B m n := (m.val.testBit 0 && n.val.testBit 1) != (m.val.testBit 1 && n.val.testBit 0)
  comm := by decide
  assoc := by decide
  back := by decide
  B_add := by decide
  self := by decide
  symm := by decide
def x : Thing (Fin 4) := start 1 0
def y : Thing (Fin 4) := start 2 0
/-- a law that names x and y: only x with y -/
theorem without_names : ∃ L : Law (Fin 4), OnlyTwo L ∧ ByMeaning one L ∧ Acts one L ∧ one.B (mean one y) (mean one x) = true ∧ ∀ R, ¬ L R y x := by
  refine ⟨fun _ u v => mean one u = 1 ∧ mean one v = 2, fun _ _ _ _ h => h, fun _ u v u' v' h k l => ⟨h ▸ l.1, k ▸ l.2⟩, ⟨[], x, y, by decide, rfl, rfl⟩, by decide, fun _ h => absurd h.1 (by decide)⟩
def isStart : Thing M → Bool | start _ _ => true | made _ _ => false
/-- a law that reads how the two were made: only start items. It looks at the two only, names nothing, and never compares x with [x, y]. -/
theorem without_meaning : ∃ L : Law (Fin 4), OnlyTwo L ∧ NoNames one L ∧ Acts one L ∧ one.B (mean one x) (mean one (made x y)) = true ∧ ∀ R, ¬ L R x (made x y) := by
  have k : ∀ a (t : Thing (Fin 4)), isStart (turnT one a t) = isStart t := fun a t => by cases t <;> rfl
  refine ⟨fun _ u v => isStart u = true ∧ isStart v = true, fun _ _ _ _ h => h, fun a _ u v h => ⟨(k a u).trans h.1, (k a v).trans h.2⟩, ⟨[], x, y, by decide, rfl, rfl⟩, by decide, fun _ h => absurd h.2 (by decide)⟩
theorem without_acts : ∃ L : Law (Fin 4), OnlyTwo L ∧ ByMeaning one L ∧ NoNames one L ∧ ∀ R u v, ¬ L R u v :=
  ⟨fun _ _ _ => False, fun _ _ _ _ h => h, fun _ _ _ _ _ _ _ h => h, fun _ _ _ _ h => h, fun _ _ _ h => h⟩
end OnlyThoseTwo
#print axioms OnlyThoseTwo.every_other
#print axioms OnlyThoseTwo.order_shuts_nothing
#print axioms OnlyThoseTwo.nothing_withheld
#print axioms OnlyThoseTwo.never_stops
#print axioms OnlyThoseTwo.can_be_put_off
#print axioms OnlyThoseTwo.without_names
#print axioms OnlyThoseTwo.without_meaning
#print axioms OnlyThoseTwo.without_acts
