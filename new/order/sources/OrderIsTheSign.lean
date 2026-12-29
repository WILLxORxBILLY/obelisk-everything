/-! # The order of firing is the sign, and it is step 47's bit (step 26f). Lean 4.15.0 core, no Mathlib.
See `related/Order-is-the-sign.md`.
`add`, `B` as in F7, F8; `T a x` is the turn of x by a (F18). `g` is the net move that a trace leaves. -/
set_option autoImplicit false
set_option linter.unusedVariables false
namespace OrderIsTheSign
variable {V : Type} (add : V → V → V) (z : V) (B : V → V → Bool)
def T (a x : V) : V := if B x a then add x a else x

/-- F7 and F8: fusion, and a comparison that is additive, symmetric and silent on itself. -/
structure Frame : Prop where
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zadd : ∀ a, add z a = a
  self : ∀ a, add a a = z
  Bsymm : ∀ x y, B x y = B y x
  Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  Bself : ∀ x, B x x = false
variable {add z B}

theorem Frame.cancel (F : Frame add z B) (a b : V) : add a (add a b) = b := by rw [← F.assoc, F.self, F.zadd]
theorem Frame.BaddR (F : Frame add z B) (x y w : V) : B w (add x y) = xor (B w x) (B w y) := by
  rw [F.Bsymm, F.Badd, F.Bsymm x, F.Bsymm y]

/-- **Step 47's pair is itself an other pair, and its sum is the target.** So "which of a and a+x acts on x"
and "a direction between two others" are the same bit, with x = u + v. -/
theorem step47_pair_is_an_other_pair (F : Frame add z B) (a x : V) (h : B a x = true) :
    B a (add a x) = true ∧ add a (add a x) = x := by
  refine ⟨?_, F.cancel a x⟩
  rw [F.BaddR, F.Bself, h]; rfl

/-- What a trace leaves: a move that keeps fusion and the comparison. -/
structure Move (add : V → V → V) (B : V → V → Bool) (g : V → V) : Prop where
  madd : ∀ x y, g (add x y) = add (g x) (g y)
  mB : ∀ x y, B (g x) (g y) = B x y

/-- **If the move leaves no item in place, it splits the comparison into two halves.** Let `M v` be the item whose
displacement is v: `M v + g (M v) = v`. Then `s u v = B u (M v)` satisfies `s u v + s v u = B u v`. -/
theorem half_of_B (F : Frame add z B) (g : V → V) (mv : Move add B g) (M : V → V)
    (hM : ∀ v, add (M v) (g (M v)) = v) (u v : V) : xor (B u (M v)) (B v (M u)) = B u v := by
  have e1 : B u (M v) = xor (B (M u) (M v)) (B (g (M u)) (M v)) := by
    conv => lhs; rw [← hM u]
    exact F.Badd _ _ _
  have e2 : B v (M u) = xor (B (M u) (M v)) (B (M u) (g (M v))) := by
    conv => lhs; rw [← hM v]
    rw [F.Badd, F.Bsymm (M v) (M u), F.Bsymm (g (M v)) (M u)]
  have e3 : B u v = xor (xor (B (M u) (M v)) (B (M u) (g (M v)))) (xor (B (g (M u)) (M v)) (B (M u) (M v))) := by
    conv => lhs; rw [← hM u, ← hM v]
    rw [F.Badd, F.BaddR, F.BaddR, mv.mB]
  rw [e1, e2, e3]
  cases B (M u) (M v) <;> cases B (g (M u)) (M v) <;> cases B (M u) (g (M v)) <;> rfl

/-- **So every crossing gets a direction**: the half differs between a and a+x, for every actor a other to x. -/
theorem gives_step47_bit (F : Frame add z B) (g : V → V) (mv : Move add B g) (M : V → V)
    (hM : ∀ v, add (M v) (g (M v)) = v) (a x : V) (h : B a x = true) :
    B a (M (add a x)) ≠ B (add a x) (M a) := by
  intro e
  have hh := half_of_B F g mv M hM a (add a x)
  rw [(step47_pair_is_an_other_pair F a x h).1, e] at hh
  cases hb : B (add a x) (M a) <;> rw [hb] at hh <;> cases hh

/-- **And the half is a product rule**: words (u, p), with the half added at each product, multiply associatively, and
swapping two words leaves exactly the comparison. So the order sign is on. -/
def mul (add : V → V → V) (s : V → V → Bool) (x y : V × Bool) : V × Bool :=
  (add x.1 y.1, xor (xor x.2 y.2) (s x.1 y.1))
theorem half_makes_signed_words (F : Frame add z B) (g : V → V) (mv : Move add B g) (M : V → V)
    (hM : ∀ v, add (M v) (g (M v)) = v) (hMadd : ∀ u v, M (add u v) = add (M u) (M v)) (x y w : V × Bool) :
    let s := fun u v => B u (M v)
    mul add s (mul add s x y) w = mul add s x (mul add s y w) ∧
    mul add s x y = ((mul add s y x).1, xor (mul add s y x).2 (B x.1 y.1)) := by
  intro s
  constructor
  · simp only [mul, s, F.assoc, F.Badd, hMadd, F.BaddR]
    congr 1
    cases x.2 <;> cases y.2 <;> cases w.2 <;> cases B x.1 (M y.1) <;> cases B x.1 (M w.1) <;> cases B y.1 (M w.1) <;> rfl
  · simp only [mul, s, F.comm x.1 y.1, ← half_of_B F g mv M hM x.1 y.1]
    congr 1
    cases x.2 <;> cases y.2 <;> cases B x.1 (M y.1) <;> cases B y.1 (M x.1) <;> rfl

/-- **The direction needs no name.** Anything that respects the move also keeps the half. -/
theorem half_respects_symmetry (g : V → V) (M : V → V) (hM : ∀ v, add (M v) (g (M v)) = v)
    (uniq : ∀ v w, add w (g w) = v → w = M v) (h : V → V) (mh : Move add B h) (com : ∀ x, h (g x) = g (h x))
    (u v : V) : B (h u) (M (h v)) = B u (M v) := by
  have : h (M v) = M (h v) := uniq _ _ (by rw [← com, ← mh.madd, hM])
  rw [← this, mh.mB]

/-- **The converse.** If the move leaves an item y in place, the turn by y respects the move, and it swaps the other pair
x, x+y. So nothing read from the move gives that pair a direction. -/
theorem fixed_item_loses_direction (F : Frame add z B) (g : V → V) (mv : Move add B g) (y : V) (hy : g y = y)
    (x : V) (h : B x y = true) :
    (∀ w, T add B y (g w) = g (T add B y w)) ∧ T add B y x = add x y ∧ T add B y (add x y) = x := by
  refine ⟨fun w => ?_, ?_, ?_⟩
  · have e : B (g w) y = B w y := by conv => lhs; rw [← hy]
                                     exact mv.mB w y
    unfold T; rw [e]
    cases B w y
    · rfl
    · show add (g w) y = g (add w y); rw [mv.madd, hy]
  · unfold T; rw [if_pos h]
  · have : B (add x y) y = true := by rw [F.Badd, h, F.Bself]; rfl
    unfold T; rw [if_pos this, F.comm x y, F.comm (add y x) y, F.cancel]

/-- **One turn is never enough**: the turn by a leaves a in place. -/
theorem one_turn_fixes_its_actor (F : Frame add z B) (a : V) : T add B a a = a := by unfold T; rw [F.Bself]; rfl

/-- Fire a list of actors on an item, first to last. -/
def fire (add : V → V → V) (B : V → V → Bool) : List V → V → V
  | [], w => w
  | a :: l, w => fire add B l (T add B a w)
/-- The sum, over the actors in the list that moved the item w, of their comparison with b. -/
def earlier (add : V → V → V) (B : V → V → Bool) (b : V) : List V → V → Bool
  | [], _ => false
  | a :: l, w => xor (B w a && B b a) (earlier add B b l (T add B a w))

/-- **"Other, and fired earlier".** Let b be fired after the actors in l. Then the comparison of b with the starting
item w is: did b move the item, plus one for every actor other to b that moved it earlier. With w = M v this is the half
`s b v`. When only one actor a moved the item, it reads "b other to a, and a fired earlier than b". Any length, any size. -/
theorem reads_other_and_earlier (F : Frame add z B) (b : V) : ∀ (l : List V) (w : V),
    B b w = xor (B (fire add B l w) b) (earlier add B b l w)
  | [], w => by simp [fire, earlier, F.Bsymm b w]
  | a :: l, w => by
      have ih := reads_other_and_earlier F b l (T add B a w)
      have e : B b (T add B a w) = xor (B b w) (B w a && B b a) := by
        unfold T; cases h : B w a
        · simp
        · rw [if_pos rfl, F.BaddR]; simp
      rw [e] at ih
      show B b w = xor (B (fire add B l (T add B a w)) b) (xor (B w a && B b a) (earlier add B b l (T add B a w)))
      generalize B (fire add B l (T add B a w)) b = p at ih ⊢
      generalize earlier add B b l (T add B a w) = q at ih ⊢
      generalize (B w a && B b a) = r at ih ⊢
      cases h1 : B b w <;> rw [h1] at ih <;> cases p <;> cases q <;> cases r <;> simp_all

/-- **Too few turns.** An item silent to every actor that fired stays in place, so by `fixed_item_loses_direction` some
crossing has no direction. With 2n independent items, fewer than 2n turns always leave such an item. -/
theorem silent_to_all_stays (F : Frame add z B) (y : V) : ∀ l : List V, (∀ a ∈ l, B y a = false) → fire add B l y = y
  | [], _ => rfl
  | a :: l, h => by
      have : T add B a y = y := by unfold T; rw [h a (List.mem_cons_self _ _)]; rfl
      show fire add B l (T add B a y) = y
      rw [this]; exact silent_to_all_stays F y l (fun b hb => h b (List.mem_cons_of_mem _ hb))

/-- **A marked item also tells the pair apart**, at every target x other to it, by plain comparison. -/
theorem mark_tells_pair_apart (F : Frame add z B) (m a x : V) (h : B x m = true) : B (add a x) m ≠ B a m := by
  rw [F.Badd, h]; cases B a m <;> decide
/-- **At a target silent to the mark it does not**: the turn by x keeps the mark and the target, and swaps the pair. -/
theorem silent_mark_does_not (F : Frame add z B) (m a x : V) (hm : B m x = false) (h : B a x = true) :
    T add B x m = m ∧ T add B x x = x ∧ T add B x a = add a x := by
  refine ⟨?_, one_turn_fixes_its_actor F x, ?_⟩
  · unfold T; rw [hm]; rfl
  · unfold T; rw [if_pos h]
/-- **One convention is always left.** If a rule names an actor r x for each target, "r x + x" is a rule that every
symmetry respects as well. So the record tells the two apart, and a rule says which of the two is used. -/
theorem partner_rule (h : V → V) (mh : Move add B h) (r : V → V) (hr : ∀ x, h (r x) = r (h x)) (x : V) :
    h (add (r x) x) = add (r (h x)) (h x) := by rw [mh.madd, hr]
end OrderIsTheSign
#print axioms OrderIsTheSign.Frame.cancel
#print axioms OrderIsTheSign.Frame.BaddR
#print axioms OrderIsTheSign.step47_pair_is_an_other_pair
#print axioms OrderIsTheSign.half_of_B
#print axioms OrderIsTheSign.gives_step47_bit
#print axioms OrderIsTheSign.half_makes_signed_words
#print axioms OrderIsTheSign.half_respects_symmetry
#print axioms OrderIsTheSign.fixed_item_loses_direction
#print axioms OrderIsTheSign.one_turn_fixes_its_actor
#print axioms OrderIsTheSign.reads_other_and_earlier
#print axioms OrderIsTheSign.silent_to_all_stays
#print axioms OrderIsTheSign.mark_tells_pair_apart
#print axioms OrderIsTheSign.silent_mark_does_not
#print axioms OrderIsTheSign.partner_rule
