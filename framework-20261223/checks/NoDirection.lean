import PairLaw
/-! # The order sign, forced through the Obelisk algorithm (step 26e). Lean 4.15.0 core, no Mathlib.
Imports `firing/PairLaw.lean`; `tools/run_all.sh` builds it first. See `related/Forced-twice.md`.
`add`, `B` as in F7, F8. A *direction* is anything read off an ordered pair (u, v). -/
set_option linter.unusedVariables false
namespace NoDirection
variable {V : Type} (add : V → V → V) (B : V → V → Bool)
def T (a x : V) : V := if B x a then add x a else x

/-- **Every other pair has a turn that swaps it.** The turn by u+v carries u to v and v to u. -/
theorem turn_swaps_other_pair
    (assoc : ∀ a b c, add (add a b) c = add a (add b c)) (comm : ∀ a b, add a b = add b a)
    (cancel : ∀ a b, add a (add a b) = b)
    (Bsymm : ∀ x y, B x y = B y x) (Badd : ∀ x y z, B (add x y) z = xor (B x z) (B y z))
    (Bself : ∀ x, B x x = false) (u v : V) (h : B u v = true) :
    T add B (add u v) u = v ∧ T add B (add u v) v = u := by
  have hu : B u (add u v) = true := by rw [Bsymm, Badd, Bself, Bsymm, h]; rfl
  have hv : B v (add u v) = true := by rw [Bsymm, Badd, Bself, h]; rfl
  refine ⟨?_, ?_⟩
  · unfold T; rw [if_pos hu, cancel]
  · unfold T; rw [if_pos hv, comm u v, cancel]

/-- **No direction survives the turns.** Anything that looks the same after every turn reads an other pair
the same both ways round. No premise about priority is used. -/
theorem no_invariant_direction {A : Type}
    (assoc : ∀ a b c, add (add a b) c = add a (add b c)) (comm : ∀ a b, add a b = add b a)
    (cancel : ∀ a b, add a (add a b) = b)
    (Bsymm : ∀ x y, B x y = B y x) (Badd : ∀ x y z, B (add x y) z = xor (B x z) (B y z))
    (Bself : ∀ x, B x x = false)
    (c : V → V → A) (inv : ∀ a x y, c (T add B a x) (T add B a y) = c x y)
    (u v : V) (h : B u v = true) : c u v = c v u := by
  obtain ⟨e1, e2⟩ := turn_swaps_other_pair add B assoc comm cancel Bsymm Badd Bself u v h
  have := inv (add u v) u v
  rw [e1, e2] at this; exact this.symm

/-- **The pair's own two turns are enough.** The trace u, v, u swaps u and v. No third actor is needed. -/
theorem own_turns_swap (comm : ∀ a b, add a b = add b a) (cancel : ∀ a b, add a (add a b) = b)
    (Bsymm : ∀ x y, B x y = B y x) (Badd : ∀ x y z, B (add x y) z = xor (B x z) (B y z))
    (Bself : ∀ x, B x x = false) (u v : V) (h : B u v = true) :
    T add B u (T add B v (T add B u u)) = v ∧ T add B u (T add B v (T add B u v)) = u := by
  have h' : B v u = true := by rw [Bsymm]; exact h
  have uu : T add B u u = u := by unfold T; rw [Bself]; rfl
  have vu : T add B v u = add u v := by unfold T; rw [if_pos h]
  have uv : T add B u v = add v u := by unfold T; rw [if_pos h']
  have e1 : B (add u v) u = true := by rw [Badd, Bself, h']; rfl
  have e2 : B (add v u) v = true := by rw [Badd, Bself, h]; rfl
  have s1 : T add B u (add u v) = v := by unfold T; rw [if_pos e1, comm (add u v) u, cancel]
  have s2 : T add B v (add v u) = u := by unfold T; rw [if_pos e2, comm (add v u) v, cancel]
  exact ⟨by rw [uu, vu, s1], by rw [uv, s2, uu]⟩

/-- **If both may act, no direction between them survives.** Only the turns by u and by v are used. -/
theorem both_act_no_direction {A : Type} (comm : ∀ a b, add a b = add b a)
    (cancel : ∀ a b, add a (add a b) = b) (Bsymm : ∀ x y, B x y = B y x)
    (Badd : ∀ x y z, B (add x y) z = xor (B x z) (B y z)) (Bself : ∀ x, B x x = false)
    (c : V → V → A) (u v : V) (h : B u v = true)
    (invu : ∀ x y, c (T add B u x) (T add B u y) = c x y)
    (invv : ∀ x y, c (T add B v x) (T add B v y) = c x y) : c u v = c v u := by
  obtain ⟨e1, e2⟩ := own_turns_swap add B comm cancel Bsymm Badd Bself u v h
  have := (invu (T add B v (T add B u u)) (T add B v (T add B u v))).trans
    ((invv (T add B u u) (T add B u v)).trans (invu u v))
  rw [e1, e2] at this; exact this.symm

/-- **The premise is needed.** If only u may act, "the first item is u" is a direction, and it survives. -/
theorem one_actor_keeps_a_direction [DecidableEq V] (comm : ∀ a b, add a b = add b a)
    (cancel : ∀ a b, add a (add a b) = b) (Badd : ∀ x y z, B (add x y) z = xor (B x z) (B y z))
    (Bself : ∀ x, B x x = false) (u v : V) (h : B v u = true) :
    (∀ x : V, decide (T add B u x = u) = decide (x = u)) ∧ decide (u = u) ≠ decide (v = u) := by
  refine ⟨fun x => ?_, ?_⟩
  · apply decide_eq_decide.mpr
    unfold T
    cases hx : B x u
    · simp
    · constructor
      · intro e
        have e' : add x u = u := by simpa using e
        have := Badd x u u
        rw [e', Bself, hx] at this; cases this
      · intro e; rw [e, Bself] at hx; cases hx
  · intro e
    have : v = u := by simpa using e.symm
    rw [this, Bself] at h; cases h

/-- **A law of the pair alone has no direction either**, with or without the constant (decisions 3 and 4). -/
theorem pair_law_has_no_direction (D : V → V → Bool) (hs : PairLaw.Sym D) (hd : PairLaw.SilentDiag D)
    (t : PairLaw.Law) (u v : V) : PairLaw.eval D u v t = PairLaw.eval D v u t := by
  obtain ⟨c, d, _, h⟩ := PairLaw.law_shape D hs hd t
  rw [h, h, hs v u]

section Words
variable {E : Type} (mul : E → E → E) (one : E)

/-- **A sign is a direction.** Let each item u have a word `W u`, and let `W u · W v = c u v · W (u+v)`.
If swapping the two words leaves the trace ω, then `c u v = ω · c v u`. -/
theorem sign_is_a_direction (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (cancel : ∀ a b g, mul a g = mul b g → a = b) (comm : ∀ a b, add a b = add b a)
    (W : V → E) (c : V → V → E) (ω : E) (u v : V)
    (prod : ∀ x y, mul (W x) (W y) = mul (c x y) (W (add x y)))
    (trace : mul (W u) (W v) = mul ω (mul (W v) (W u))) : c u v = mul ω (c v u) := by
  apply cancel _ _ (W (add u v))
  rw [← prod, trace, prod v u, comm v u, assoc]

/-- **So a product rule with no direction has no sign.** -/
theorem no_direction_no_sign (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (cancel : ∀ a b g, mul a g = mul b g → a = b) (one_mul : ∀ a, mul one a = a)
    (comm : ∀ a b, add a b = add b a)
    (W : V → E) (c : V → V → E) (ω : E) (u v : V)
    (prod : ∀ x y, mul (W x) (W y) = mul (c x y) (W (add x y)))
    (trace : mul (W u) (W v) = mul ω (mul (W v) (W u))) (sym : c u v = c v u) : ω = one := by
  have h := sign_is_a_direction add mul assoc cancel comm W c ω u v prod trace
  rw [sym] at h
  exact cancel _ _ (c v u) (by rw [one_mul]; exact h.symm)

/-- **Only a cycle survives.** If the three words of an other pair and their fusion square to one and
`Wa·Wb = s·Wc`, then `Wb·Wc = s·Wa` and `Wc·Wa = s·Wb`. No one of the three comes first. -/
theorem direction_is_a_cycle (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (one_mul : ∀ a, mul one a = a) (mul_one : ∀ a, mul a one = a)
    (s si : E) (sc : ∀ g, mul s g = mul g s) (ssi : mul si s = one)
    (a b c : E) (a2 : mul a a = one) (b2 : mul b b = one) (c2 : mul c c = one)
    (h : mul a b = mul s c) : mul b c = mul s a ∧ mul c a = mul s b := by
  have hb : b = mul s (mul a c) := by
    have := congrArg (mul a) h
    rw [← assoc, a2, one_mul, ← assoc, ← sc a, assoc] at this; exact this
  have ha : a = mul s (mul c b) := by
    have := congrArg (fun g => mul g b) h
    simp only [assoc, b2, mul_one] at this; exact this
  refine ⟨?_, ?_⟩
  · -- b c = s a : from s (c b) = a and (c b)(b c) = 1
    have k : mul (mul c b) (mul b c) = one := by rw [assoc, ← assoc b b c, b2, one_mul, c2]
    have : mul a (mul b c) = s := by
      conv => lhs; rw [ha]
      rw [assoc, k, mul_one]
    have := congrArg (mul a) this
    rw [← assoc a a, a2, one_mul, ← sc] at this; exact this
  · have k : mul (mul a c) (mul c a) = one := by rw [assoc, ← assoc c c a, c2, one_mul, a2]
    have : mul b (mul c a) = s := by
      conv => lhs; rw [hb]
      rw [assoc, k, mul_one]
    have := congrArg (mul b) this
    rw [← assoc b b, b2, one_mul, ← sc] at this; exact this

/-- **The same direction settles step 47.** At a target x the enabled actors come in pairs a, a+x. With the
cycle `Wa·Wx = s·Wc`, c = a+x, the other one of the pair does not have it unless s = s⁻¹. -/
theorem direction_picks_one_actor (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (one_mul : ∀ a, mul one a = a) (mul_one : ∀ a, mul a one = a)
    (s si : E) (sc : ∀ g, mul s g = mul g s) (ssi : mul si s = one) (cancel : ∀ a b g, mul a g = mul b g → a = b)
    (a x c : E) (a2 : mul a a = one) (x2 : mul x x = one) (c2 : mul c c = one)
    (h : mul a x = mul s c) (s2 : mul s s ≠ one) : mul c x ≠ mul s a := by
  intro h'
  have ha : a = mul s (mul c x) := by
    have := congrArg (fun g => mul g x) h
    simp only [assoc, x2, mul_one] at this; exact this
  rw [h', ← assoc] at ha
  exact s2 (cancel _ _ a (by rw [one_mul]; exact ha.symm))
end Words

/-- **F5's frame is half of B.** On the charge plane, coordinates (is, isn't): one `change` on the ordered
frame, `u₁ v₂`, plus the same read the other way round, is F8's comparison. -/
theorem frame_change_is_half_of_B (u1 u2 v1 v2 : Bool) :
    xor (u1 && v2) (v1 && u2) = xor (u1 && v2) (u2 && v1) := by cases u1 <;> cases u2 <;> cases v1 <;> cases v2 <;> rfl

/-- **F21: with comparisons only, a turn done twice is no state.** Every continuation reads the same. -/
def run (h : List V) (x : V) : V := h.foldl (fun y a => T add B a y) x
theorem twice_is_the_same_state
    (Badd : ∀ x y z, B (add x y) z = xor (B x z) (B y z)) (Bself : ∀ x, B x x = false)
    (undo : ∀ x a, add (add x a) a = x) {R : Type} (view : V → R) (a x : V) (t : List V) :
    view (run add B ([a, a] ++ t) x) = view (run add B t x) := by
  have : T add B a (T add B a x) = x := by
    unfold T
    cases h : B x a
    · simp [h]
    · have h2 : B (add x a) a = true := by rw [Badd, h, Bself]; rfl
      simp [h2, undo]
  show view (List.foldl _ (T add B a (T add B a x)) t) = _
  rw [this]; rfl

/-! ### The least repair, one bit. The item goes x, x+a, x. A kept bit is updated by `g` at x and `g'` at x+a. -/
/-- **A reversible bit that treats x and x+a alike cannot tell a turn done twice from nothing.** -/
theorem same_on_both_sides_forgets (g : Bool → Bool) (inj : ∀ b c, g b = g c → b = c) :
    ∀ b, g (g b) = b := by
  intro b
  cases ht : g true <;> cases hf : g false
  · have := inj true false (ht.trans hf.symm); cases this
  · cases b <;> simp [ht, hf]
  · cases b <;> simp [ht, hf]
  · have := inj true false (ht.trans hf.symm); cases this
/-- **So a reversible bit that does tell them apart must pick a side**: it treats x and x+a differently. -/
theorem reversible_bit_picks_a_side (g g' : Bool → Bool) (inj : ∀ b c, g b = g c → b = c)
    (tells : ∃ b, g' (g b) ≠ b) : g ≠ g' := by
  intro e; obtain ⟨b, hb⟩ := tells
  rw [← e] at hb; exact hb (same_on_both_sides_forgets g inj b)
/-- **No rule that looks the same after a's own turn picks a side**, even if a is the only actor. -/
theorem no_invariant_side {A : Type} (f : V → A) (a x : V) (h : B x a = true)
    (inv : ∀ y, f (T add B a y) = f y) : f (add x a) = f x := by
  have := inv x; unfold T at this; rw [if_pos h] at this; exact this
/-- **The other one-bit repair merges.** A bit that picks no side and tells twice from nothing is not reversible. -/
theorem no_side_means_a_mark (g : Bool → Bool) (tells : ∃ b, g (g b) ≠ b) : g true = g false := by
  obtain ⟨b, hb⟩ := tells
  cases ht : g true <;> cases hf : g false
  · rfl
  · exact absurd (by cases b <;> simp [ht, hf]) hb
  · exact absurd (by cases b <;> simp [ht, hf]) hb
  · rfl
/-- Such a mark exists: "it fired" stays 1. -/
theorem mark_tells : (fun _ : Bool => true) ((fun _ : Bool => true) false) ≠ false := by decide
/-- **One bit is where this holds.** A count mod 4 (two bits) picks no side, is reversible, and tells them apart. -/
theorem count_mod_four_tells : (∀ n : Fin 4, n + 1 + 1 ≠ n) ∧ (∀ n : Fin 4, n + 1 + 1 + 1 + 1 = n) := by decide
end NoDirection

#print axioms NoDirection.turn_swaps_other_pair
#print axioms NoDirection.no_invariant_direction
#print axioms NoDirection.own_turns_swap
#print axioms NoDirection.both_act_no_direction
#print axioms NoDirection.one_actor_keeps_a_direction
#print axioms NoDirection.pair_law_has_no_direction
#print axioms NoDirection.sign_is_a_direction
#print axioms NoDirection.no_direction_no_sign
#print axioms NoDirection.direction_is_a_cycle
#print axioms NoDirection.direction_picks_one_actor
#print axioms NoDirection.twice_is_the_same_state
#print axioms NoDirection.same_on_both_sides_forgets
#print axioms NoDirection.reversible_bit_picks_a_side
#print axioms NoDirection.no_invariant_side
#print axioms NoDirection.no_side_means_a_mark
#print axioms NoDirection.mark_tells
#print axioms NoDirection.count_mod_four_tells
#print axioms NoDirection.frame_change_is_half_of_B
