/-
Now176.lean -- three notes on step 176 (Settled.lean): what "now" may see, and what order is the least. Lean 4.15.0 core only. No `sorry`. Imports Settled, Order, Audit25.
1. `again_at_every_beat`  taken at its word, "whether u with v goes now looks at nothing but the two" makes u with v go again at every beat, also when [u, v] is there. That is not "each comparison is done once".
   `ready_now`            the repair: ask it of ready comparisons only (both there, other, not compared yet). Then all that is ready goes now, whatever else is so.
2. `least_order`          "went into the making of" is an order that puts a thing after its makers, and every such order holds it. So it is the least ORDER. Depth is the least CLOCK; a clock compares any two things, so it says more.
3. `rounds_say_more`      rounds put [x, y] before [x, [y, x]]. Neither went into the other, and some run that leaves nothing out does them the other way round.
4. `two_clocks`           depth is not the only clock that is read off the things and names nothing: size is one too, and the two put some things the other way round.
-/
import Settled
import Order
import Audit25
namespace Now176
open OnlyThoseTwo Thing Now
variable {M : Type} (F : Frame M)
/-! ## 1. What "now" may see -/
/-- G R e u v: at the record R, and with anything else e that may bear on it, u with v goes now -/
abbrev Goes (M Y : Type) := Rec M → Y → Thing M → Thing M → Prop
/-- **Again at every beat.** If the answer looks at nothing but the two, it does not look at whether they have been compared: they go again. -/
theorem again_at_every_beat {Y : Type} {G : Goes M Y} (two : ∀ R e R' e' u v, G R e u v → G R' e' u v) {R : Rec M} {e : Y} {u v : Thing M} (g : G R e u v) : ∀ R' e', made u v ∈ R' → G R' e' u v :=
  fun R' e' _ => two R e R' e' u v g
/-- **All that is ready goes now.** Everything is asked of ready ones only: the answer looks at the two only (not at what else is there, nor at e), at what they mean, names nothing; and somewhere a ready one went. -/
theorem ready_now {Y : Type} {G : Goes M Y} (two : ∀ R e R' e' u v, Ready F R u v → Ready F R' u v → G R e u v → G R' e' u v)
    (mg : ∀ R e u v u' v', Ready F R u v → Ready F R u' v' → mean F u = mean F u' → mean F v = mean F v' → G R e u v → G R e u' v')
    (nn : ∀ a R e u v, Ready F R u v → G R e u v → G (R.map (turnT F a)) e (turnT F a u) (turnT F a v)) (went : ∃ R e u v, Ready F R u v ∧ G R e u v) :
    ∀ R e u v, Ready F R u v → G R e u v := by
  let L : Law M := fun _ u v => F.B (mean F u) (mean F v) = true ∧ ∃ R e, Ready F R u v ∧ G R e u v
  intro R e u v r
  obtain ⟨T, e', t, g⟩ := (every_other F (L := L) (fun _ _ _ _ h => h)
    (fun _ u v u' v' h h' ⟨b, R, e, r, g⟩ => by
      have b' : F.B (mean F u') (mean F v') = true := by rw [← h, ← h']; exact b
      have sm : ∀ a b : Thing M, made a b ≠ a ∧ made a b ≠ b := fun a b => ⟨fun h => by have := congrArg sizeOf h; simp at this; omega, fun h => by have := congrArg sizeOf h; simp at this⟩
      have nm := Audit25.new_meaning F b
      have nm' := Audit25.new_meaning F b'
      have T1 : Ready F [u, v, u', v'] u v := ⟨by simp, by simp, b, fun k => by
        simp only [List.mem_cons, List.mem_nil_iff, or_false] at k
        rcases k with k | k | k | k
        · exact (sm u v).1 k
        · exact (sm u v).2 k
        · exact nm.1 ((congrArg (mean F) k).trans h.symm)
        · exact nm.2 ((congrArg (mean F) k).trans h'.symm)⟩
      have T2 : Ready F [u, v, u', v'] u' v' := ⟨by simp, by simp, b', fun k => by
        simp only [List.mem_cons, List.mem_nil_iff, or_false] at k
        rcases k with k | k | k | k
        · exact nm'.1 ((congrArg (mean F) k).trans h)
        · exact nm'.2 ((congrArg (mean F) k).trans h')
        · exact (sm u' v').1 k
        · exact (sm u' v').2 k⟩
      exact ⟨b', _, e, T2, mg _ e u v u' v' T1 T2 h h' (two _ _ _ _ _ _ r T1 g)⟩)
    (fun a _ u v ⟨_, R, e, r, g⟩ => ⟨(Audit25.ready_turn F (a := a) r).2.2.1, _, e, Audit25.ready_turn F r, nn a R e u v r g⟩)
    (by obtain ⟨R, e, u, v, r, g⟩ := went; exact ⟨[], u, v, r.2.2.1, r.2.2.1, R, e, r, g⟩) [] u v r.2.2.1).2
  exact two T e' R e u v t r g
/-! ## 2. The least order -/
theorem in_trans {a b c : Thing M} (h : Order.In a b) (k : Order.In b c) : Order.In a c := by
  induction k with
  | left => exact .goL h
  | right => exact .goR h
  | goL _ ih => exact .goL ih
  | goR _ ih => exact .goR ih
/-- **The least order.** "Went into" is an order (nothing went into itself), it puts a thing after its makers, and every order that does so holds it. -/
theorem least_order : ((∀ a : Thing M, ¬ Order.In a a) ∧ (∀ a b c : Thing M, Order.In a b → Order.In b c → Order.In a c) ∧ ∀ u v : Thing M, Order.In u (made u v) ∧ Order.In v (made u v)) ∧
    ∀ lt : Thing M → Thing M → Prop, (∀ a b c, lt a b → lt b c → lt a c) → (∀ u v, lt u (made u v) ∧ lt v (made u v)) → ∀ a b, Order.In a b → lt a b := by
  have deeper : ∀ {a b : Thing M}, Order.In a b → depth a < depth b := fun h => by
    induction h with
    | left => exact Nat.lt_succ_of_le (Nat.le_max_left _ _)
    | right => exact Nat.lt_succ_of_le (Nat.le_max_right _ _)
    | goL _ ih => exact Nat.lt_trans ih (Nat.lt_succ_of_le (Nat.le_max_left _ _))
    | goR _ ih => exact Nat.lt_trans ih (Nat.lt_succ_of_le (Nat.le_max_right _ _))
  refine ⟨⟨fun a h => Nat.lt_irrefl _ (deeper h), fun _ _ _ => in_trans, fun _ _ => ⟨.left, .right⟩⟩, fun lt tr mk a b h => ?_⟩
  induction h with
  | left => exact (mk _ _).1
  | right => exact (mk _ _).2
  | goL _ ih => exact tr _ _ _ ih (mk _ _).1
  | goR _ ih => exact tr _ _ _ ih (mk _ _).2
/-! ## 3. Rounds say more -/
/-- **Rounds say more than the things do.** a = [x, y] is less deep than b = [x, [y, x]], so rounds make it first. Neither went into the other. And there is a run that leaves nothing out in which b comes first. -/
theorem rounds_say_more : let a : Thing (Fin 4) := made x y; let b : Thing (Fin 4) := made x (made y x)
    (a ∈ beats one [x, y] 1 ∧ b ∉ beats one [x, y] 1) ∧ (¬ Order.In a b ∧ ¬ Order.In b a) ∧ ∃ t, Order.Run1 one [x, y] t ∧ t b < t a := by
  have st : ∀ c ∈ [x, y], ∃ m i, c = start m i := fun c h => by
    rcases List.mem_cons.1 h with h | h
    · exact ⟨_, _, h⟩
    · exact ⟨_, _, List.mem_singleton.1 h⟩
  have no1 : ∀ c d : Thing (Fin 4), ¬ Order.In (made c d) x := fun c d h => by cases h
  have no2 : ∀ c d : Thing (Fin 4), ¬ Order.In (made c d) y := fun c d h => by cases h
  have ab : ¬ Order.In (made x y) (made x (made y x)) := fun h => by
    cases h with
    | goL h => exact no1 _ _ h
    | goR h => cases h with
      | goL h => exact no2 _ _ h
      | goR h => exact no1 _ _ h
  have ba : ¬ Order.In (made x (made y x)) (made x y) := fun h => by
    cases h with
    | goL h => exact no1 _ _ h
    | goR h => exact no2 _ _ h
  have fx : From one [x, y] x := .there (.head _)
  have fy : From one [x, y] y := .there (.tail _ (.head _))
  refine ⟨⟨(when_is_depth one st 1 _).2 ⟨.made fx fy (by decide), Nat.le_refl _⟩, fun h => absurd ((when_is_depth one st 1 _).1 h).2 (by decide)⟩, ⟨ab, ba⟩, ?_⟩
  obtain ⟨t, r, p⟩ := Order.any_order_happens one st [made x (made y x), made x y] (List.pairwise_cons.2 ⟨fun c h => by rw [List.mem_singleton.1 h]; exact ⟨fun e => (by injection e with _ e; cases e), ab⟩, List.pairwise_singleton _ _⟩)
  exact ⟨t, r, (List.pairwise_cons.1 p).1 _ (List.mem_singleton.2 rfl)⟩
/-! ## 4. More than one clock -/
/-- how many start items stand in a thing, each as often as it stands there -/
def size : Thing M → Nat | start _ _ => 1 | made u v => size u + size v
theorem size_pos : ∀ c : Thing M, 0 < size c | start _ _ => Nat.one_pos | made u _ => Nat.lt_of_lt_of_le (size_pos u) (Nat.le_add_right _ _)
/-- **Size is a clock too:** it puts a thing after its makers. And the two do not agree: a = [x, [x, [x, [x, y]]]] is deeper than b = [[x, [x, y]], [y, [x, y]]] and smaller. Both can be made of x and y. -/
theorem two_clocks : (∀ u v : Thing M, size u < size (made u v) ∧ size v < size (made u v)) ∧
    ∃ a b : Thing (Fin 4), From one [x, y] a ∧ From one [x, y] b ∧ depth b < depth a ∧ size a < size b := by
  refine ⟨fun u v => ⟨Nat.lt_add_of_pos_right (size_pos v), Nat.lt_add_of_pos_left (size_pos u)⟩, ?_⟩
  have fx : From one [x, y] x := .there (.head _)
  have fy : From one [x, y] y := .there (.tail _ (.head _))
  have fz : From one [x, y] (made x y) := .made fx fy (by decide)
  have fxz : From one [x, y] (made x (made x y)) := .made fx fz (by decide)
  exact ⟨made x (made x (made x (made x y))), made (made x (made x y)) (made y (made x y)), .made fx (.made fx fxz (by decide)) (by decide), .made fxz (.made fy fz (by decide)) (by decide), by decide, by decide⟩
#print axioms again_at_every_beat
#print axioms ready_now
#print axioms least_order
#print axioms rounds_say_more
#print axioms two_clocks
end Now176
