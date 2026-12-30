# Turns Heavy.lean (18623d62) into the next one: perl -0pi fix_heavy_lean.pl Heavy.lean
s{(/-- \*\*7\. All fall alike\.\*\*)}{/-! ## What a place can be -/
/-- **6b. Places that are silent to everything, each other too, all read the same.** So a law that reads what they read as gives all links one length. Then there is no shape. -/
theorem silent_same {L : Type*} (p q r s : V) (hp : ∀ v, B p v = 0) (hq : ∀ v, B q v = 0) (hr : ∀ v, B r v = 0) (hs : ∀ v, B s v = 0) (len : (V → ZMod 2) → (V → ZMod 2) → L) :
    len (fun v => B p v) (fun v => B r v) = len (fun v => B q v) (fun v => B s v) := by
  rw [funext hp, funext hq, funext hr, funext hs]
/-- **6c. Places may be other to each other, and silent to all things.** P = what the places make, T = what the things make. Then places may weigh nothing and things one: no turn among what stands changes that, and turns never mix the two. -/
theorem two_parts {P T : Type*} [AddCommGroup P] [AddCommGroup T] [DecidableEq T] (BP : P → P → ZMod 2) (BT : T → T → ZMod 2) (p0 : ∀ p, BP p 0 = 0) (p0' : ∀ p, BP 0 p = 0) (t0 : ∀ t, BT t 0 = 0) (t0' : ∀ t, BT 0 t = 0)
    (self : ∀ t, BT t t = 0) (twice : ∀ t : T, t + t = 0) (x y : P × T) (hx : x.1 = 0 ∨ x.2 = 0) (hy : y.1 = 0 ∨ y.2 = 0) (o : BP x.1 y.1 + BT x.2 y.2 = 1) :
    ((y + x).1 = 0 ∨ (y + x).2 = 0) ∧ (if (y + x).2 = 0 then (0 : ℝ) else 1) = if y.2 = 0 then 0 else 1 := by
  obtain ⟨p, t⟩ := x; obtain ⟨p', t'⟩ := y; simp only [Prod.fst_add, Prod.snd_add] at *
  rcases hx with h | h <;> rcases hy with k | k <;> subst h <;> subst k
  · rw [p0, zero_add] at o
    have a : t' ≠ 0 := by rintro rfl; rw [t0] at o; exact zero_ne_one o
    have b : t' + t ≠ 0 := by
      intro e; have : t' = t := by rw [← add_zero t', ← twice t, ← add_assoc, e, zero_add]
      rw [this, self] at o; exact zero_ne_one o
    exact ⟨.inl (add_zero 0), by rw [if_neg a, if_neg b]⟩
  · rw [p0', t0, add_zero] at o; exact absurd o zero_ne_one
  · rw [p0, t0', add_zero] at o; exact absurd o zero_ne_one
  · exact ⟨.inr (add_zero 0), by simp⟩
/-- **6d. Then no comparing says where a thing is.** A thing t that is silent to all places reads the same at each of them. -/
theorem no_where (Place : V → Prop) (t : V) (silent : ∀ p, Place p → B t p = 0) (p q : V) (hp : Place p) (hq : Place q) : B t p = B t q := by rw [silent p hp, silent q hq]
$1};
s{(#print axioms Heavy\.falls_alike\n)}{#print axioms Heavy.silent_same\n#print axioms Heavy.two_parts\n#print axioms Heavy.no_where\n$1};
