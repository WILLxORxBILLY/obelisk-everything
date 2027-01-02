# Turns Choice.lean (4027d949) into the next one: perl -0pi fix_choice_lean_1.pl Choice.lean
my $new = <<'LEAN';
/-! ## Added after a review -/
/-- from x one gets to y by turns by made things -/
inductive Reach (start : Set V) (x : V) : V → Prop
  | here : Reach start x x
  | go {y w} (h : Reach start x y) (hw : Made B start w) : Reach start x (turn B w y)
/-- x and y are linked: a chain of made things, each other to the next -/
inductive Linked (start : Set V) (x : V) : V → Prop
  | here : Linked start x x
  | go {y z} (h : Linked start x y) (hy : Made B start y) (hz : Made B start z) (o : B y z = 1) : Linked start x z
theorem linked_trans {start : Set V} {x y z : V} (h : Linked B start x y) (k : Linked B start y z) : Linked B start x z := by
  induction k with
  | here => exact h
  | go _ hy hz o ih => exact Linked.go ih hy hz o
/-- **10. In a connected start all made things are alike.** From any made thing one gets to any other by turns by made things. (By 2 no turn changes a comparison.) It holds for plain rows as well as for nets that branch. -/
theorem all_alike (alt : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (start : Set V) (joined : ∀ x ∈ start, ∀ y ∈ start, Linked B start x y) {x y : V}
    (hx : Made B start x) (hy : Made B start y) : Reach B start x y := by
  have bit : ∀ c : ZMod 2, c = 0 ∨ c = 1 := by decide
  have back : ∀ {a b : V}, Linked B start a b → Linked B start b a := by
    intro a b h; induction h with
    | here => exact Linked.here
    | go _ hy hz o ih => exact linked_trans B (Linked.go Linked.here hz hy (by rw [sym]; exact o)) ih
  have down : ∀ {z : V}, Made B start z → ∃ s ∈ start, Linked B start s z := by
    intro z hz; induction hz with
    | @given z h => exact ⟨z, h, Linked.here⟩
    | @turned a b ha hb ia ib =>
      rcases bit (B a b) with h | h
      · obtain ⟨s, hs, l⟩ := ia; refine ⟨s, hs, ?_⟩; unfold turn; rw [h, zero_smul, add_zero]; exact l
      · obtain ⟨s, hs, l⟩ := ib; refine ⟨s, hs, Linked.go l hb (Made.turned ha hb) ?_⟩
        unfold turn; rw [h, one_smul, map_add, alt, add_zero, sym]; exact h
  have walk : ∀ {a b : V}, Linked B start a b → Reach B start a b := by
    intro a b h; induction h with
    | here => exact Reach.here
    | @go c d _ hc hd o ih => have := Reach.go ih (Made.turned hc hd); rwa [change_over B alt c d o] at this
  obtain ⟨s, hs, ls⟩ := down hx; obtain ⟨t, ht, lt⟩ := down hy
  exact walk (linked_trans B (back ls) (linked_trans B (joined s hs t ht) lt))
/-- **11. The mark of 5 is there for every start of independent things.** -/
theorem mark {ι : Type*} [LinearOrder ι] (alt : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (p : Basis ι (ZMod 2) V) :
    ∃ q : V → ZMod 2, (∀ i, q (p i) = 1) ∧ ∀ x y, q (x + y) = q x + q y + B x y := by
  let A : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2 := p.constr (ZMod 2) fun i => p.constr (ZMod 2) fun j => if i < j then B (p i) (p j) else if i = j then 1 else 0
  have a : ∀ i j, A (p i) (p j) = if i < j then B (p i) (p j) else if i = j then 1 else 0 := fun i j => by simp [A, Basis.constr_basis]
  have both : A + A.flip = B := by
    apply p.ext; intro i; apply p.ext; intro j
    simp only [LinearMap.add_apply, LinearMap.flip_apply, a]
    rcases lt_trichotomy i j with h | h | h
    · simp [h, h.not_lt, h.ne']
    · subst h; simp [alt]; decide
    · simp [h, h.not_lt, h.ne', sym (p i) (p j)]
  refine ⟨fun x => A x x, fun i => by simp [a], fun x y => ?_⟩
  have := congrArg (fun C => C x y) both; simp only [LinearMap.add_apply, LinearMap.flip_apply] at this
  simp only [map_add, LinearMap.add_apply]; rw [← this]; ring
end Choice
LEAN
s{end Choice\n}{$new};
s{\z}{#print axioms Choice.all_alike\n#print axioms Choice.mark\n};
