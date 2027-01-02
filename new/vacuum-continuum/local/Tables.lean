import Std
namespace Reuse

-- Finitely many simultaneous mergers follow by composing contexts.
theorem simultaneous {X : Type} (G : (X → X) → Prop) (same : X → X → Prop)
    (unit : G id) (comp : ∀ f g, G f → G g → G (g ∘ f))
    (stable : ∀ f, G f → ∀ x y, same x y → same (f x) (f y))
    (merge : ∀ x y, same x y → ∃ f, G f ∧ f x = f y)
    (ps : List (X × X)) :
    ∃ f, G f ∧ ∀ p ∈ ps, same p.1 p.2 → f p.1 = f p.2 := by
  induction ps with
  | nil => exact ⟨id, unit, by simp⟩
  | cons a tail ih =>
    obtain ⟨f, hf, eq⟩ := ih
    by_cases h : same a.1 a.2
    · obtain ⟨g, hg, e⟩ := merge _ _ (stable f hf _ _ h)
      refine ⟨g ∘ f, comp f g hf hg, ?_⟩
      intro p hp hs
      rcases List.mem_cons.mp hp with rfl | hp
      · exact e
      · exact congrArg g (eq p hp hs)
    · refine ⟨f, hf, ?_⟩
      intro p hp hs
      rcases List.mem_cons.mp hp with rfl | hp
      · contradiction
      · exact eq p hp hs

-- The equation from two substitutions makes every append-square invariant.
theorem squareInvariant {X : Type} (a : X → X) (g d : X → Bool)
    (inv : ∀ x, a (a x) = x)
    (h : ∀ x, (g (a x) ^^ g x) = d x) (x : X) : d (a x) = d x := by
  rw [← h, ← h, inv, Bool.xor_comm]

theorem squareOtherEnd {X : Type} (a : X → X) (g d : X → Bool)
    (inv : ∀ x, a (a x) = x)
    (h : ∀ x, (g (a x) ^^ g x) = d (a x)) (x : X) : d (a x) = d x := by
  have e := h (a x)
  rw [inv, Bool.xor_comm] at e
  exact (h x).symm.trans e

-- Cancel the prefix of ijij versus ijji. A fibre flip is central.
theorem interchange {X : Type} (a b u v : X → X)
    (onto : ∀ x, ∃ y, b (a y) = x)
    (central : ∀ x, a (v x) = v (a x))
    (aa : ∀ x, a (a x) = u x) (bb : ∀ x, b (b x) = v x)
    (abab : ∀ x, b (a (b (a x))) = u x)
    (x : X) : a (b x) = v (b (a x)) := by
  obtain ⟨y, rfl⟩ := onto x
  change a (b (b (a y))) = v (b (a (b (a y))))
  rw [bb, central, aa, abab]

theorem constantBit (a b p : Bool)
    (h : ((p ^^ a) ^^ b) = p) : a = b := by decide +revert

-- k*d steps back after r common extra letters hit any desired cut s.
theorem pivot (T s d : Nat) (hp : 0 < d) (hi : s ≤ T) :
    ∃ r k : Nat, r < d ∧ 0 < k ∧ s + k*d = T+1+r := by
  let a := T-s
  refine ⟨d - 1 - (a % d), a / d + 1, ?_, Nat.succ_pos _, ?_⟩
  · omega
  · rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm (a / d)]
    have he := Nat.mod_add_div a d
    have hm := Nat.mod_lt a hp
    unfold a at *
    omega

-- Any family with triangular pivots separates all tapes on the target interval.
theorem triangular {X : Type} (a b : Nat → X) (T : Nat)
    (row : ∀ s, s ≤ T → (∀ t, t < s → a t = b t) → a s = b s) :
    ∀ s, s ≤ T → a s = b s := by
  intro s
  induction s using Nat.strongRecOn with
  | ind s ih =>
    intro hs
    exact row s hs (fun t ht => ih t ht (by omega))

#print axioms simultaneous
#print axioms squareInvariant
#print axioms squareOtherEnd
#print axioms interchange
#print axioms constantBit
#print axioms pivot
#print axioms triangular
end Reuse
