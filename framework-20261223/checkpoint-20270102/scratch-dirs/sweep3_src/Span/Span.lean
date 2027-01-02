import Identity

/-!
The double perpendicular of finitely many named probes. The ambient
comparison space need not be finite. Silence is defined by the original
pairing, and span is the least class containing the silent element and the
named probes and closed under joining.
-/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W)

def Silent (s : List W) (u : W) : Prop :=
  ∀ k ∈ s, B.test k u = false

/-- Use the least closed class, without choosing a name for zero. -/
def InSpan (s : List W) (x : W) : Prop :=
  ∀ P : W → Prop, (∀ y, (∀ z, B.test y z = false) → P y) →
    (∀ y, y ∈ s → P y) →
    (∀ y z, P y → P z → P (B.join y z)) → P x

private theorem test_sum (k u v : W) :
    B.test k (B.join u v) = xor (B.test k u) (B.test k v) := by
  rw [B.sym, B.law, B.sym u, B.sym v]

private theorem cancel_sum (x k : W) : B.join (B.join x k) k = x := by
  apply B.sep
  intro u
  rw [B.law, B.law]
  cases B.test x u <;> cases B.test k u <;> rfl

private theorem silent_cons {k u : W} {s : List W}
    (h : B.Silent s u) (e : B.test k u = false) : B.Silent (k :: s) u := by
  intro y hy
  rcases List.mem_cons.mp hy with rfl|m
  · exact e
  · exact h y m

/-- Eliminate one named probe at a time. Either it vanishes on the old
kernel or a witness u lets us cancel its value on any test v by joining
v with u. The value of x on u tells us whether to keep the probe. -/
theorem double_perp (s : List W) (x : W) :
    (∀ u, B.Silent s u → B.test x u = false) ↔ B.InSpan s x := by
  constructor
  · induction s generalizing x with
    | nil =>
      intro h P hz _ _
      exact hz x (fun u => h u (by intro y hy; cases hy))
    | cons k s ih =>
      intro h P hz ha hj
      have tail (y) (m : y ∈ s) : P y := ha y (List.mem_cons.mpr (.inr m))
      have head : P k := ha k (List.mem_cons.mpr (.inl rfl))
      by_cases hit : ∃ u, B.Silent s u ∧ B.test k u = true
      · obtain ⟨u,hu,ku⟩ := hit
        have linear (v) (hv : B.Silent s v) :
            B.test x v = (B.test x u && B.test k v) := by
          cases kv : B.test k v with
          | false =>
            rw [h v (B.silent_cons hv kv), Bool.and_false]
          | true =>
            have old : B.Silent s (B.join v u) := by
              intro y hy
              rw [B.test_sum, hv y hy, hu y hy]
              rfl
            have off : B.test k (B.join v u) = false := by
              rw [B.test_sum, kv, ku]
              rfl
            have e := h _ (B.silent_cons old off)
            rw [B.test_sum] at e
            revert e
            cases B.test x v <;> cases B.test x u <;> decide
        cases xu : B.test x u with
        | false =>
          have old (v) (hv : B.Silent s v) : B.test x v = false := by
            rw [linear v hv, xu, Bool.false_and]
          exact ih x old P hz tail hj
        | true =>
          have old (v) (hv : B.Silent s v) : B.test (B.join x k) v = false := by
            rw [B.law, linear v hv, xu, Bool.true_and]
            cases B.test k v <;> rfl
          have got := hj _ _ (ih (B.join x k) old P hz tail hj) head
          rw [B.cancel_sum] at got
          exact got
      · have old (v) (hv : B.Silent s v) : B.test x v = false :=
          h v (B.silent_cons hv (Bool.eq_false_iff.mpr (fun kv => hit ⟨v,hv,kv⟩)))
        exact ih x old P hz tail hj
  · intro hx u hu
    apply hx (fun y => B.test y u = false) (fun _ z => z u) (fun y m => hu y m)
    intro y z hy hz
    rw [B.law, hy, hz]
    rfl

theorem witness_outside {s : List W} {x : W} (h : ¬ B.InSpan s x) :
    ∃ u, B.Silent s u ∧ B.test x u = true := by
  apply Classical.byContradiction
  intro none
  apply h
  apply (B.double_perp s x).mp
  exact fun u hu => Bool.eq_false_iff.mpr fun hu' => none ⟨u,hu,hu'⟩

end Response.Algebra
#print axioms Response.Algebra.double_perp
#print axioms Response.Algebra.witness_outside
