import Walk
/-! Uniform frequency tests on rooted finite presentations. -/
namespace R44
variable {X : Type*} {E : X → X → ℤ → Prop} {x y : X} {l : List X} {a : ℤ}

def Cap (E : X → X → ℤ → Prop) (C : ℕ) :=
  ∀ x y a, E x y a → a.natAbs ≤ C

theorem chain_bound {C : ℕ} (hc : Cap E C) (w : Walk E x l y a) :
    a.natAbs ≤ l.length * C := by
  induction w with
  | nil => simp
  | snoc _ e ih =>
    rw [List.length_append, List.length_singleton, Nat.succ_mul]
    exact (Int.natAbs_add_le _ _).trans (Nat.add_le_add ih (hc _ _ _ e))

theorem discrepancy [Fintype X] {C : ℕ} (hc : Cap E C) (h : Closed E)
    (w : Walk E x l y a) : a.natAbs ≤ (Fintype.card X - 1) * C := by
  obtain ⟨p,v,hn,hf⟩ := erase (simple_test.mp h) w
  have bound := (List.nodup_cons.mpr ⟨hf,hn⟩).length_le_card
  rw [List.length_cons] at bound
  exact (chain_bound hc v).trans (Nat.mul_le_mul_right _ (by omega))

theorem short_prefix [Fintype X] {C : ℕ} (hc : Cap E C) (h : Closed E)
    (w : Walk E x l y a) (k visits : ℕ)
    (later : k * ((Fintype.card X - 1) * C) < visits) : k * a.natAbs < visits :=
  lt_of_le_of_lt (Nat.mul_le_mul_left _ (discrepancy hc h w)) later

/-- All sufficiently long admitted walks from o, for every requested
accuracy 1/k. There is no transition law. -/
def Vanishing (E : X → X → ℤ → Prop) (o : X) :=
  ∀ k : ℕ, ∃ n : ℕ, ∀ y l a, Walk E o l y a → n ≤ l.length → k * a.natAbs < l.length

theorem mean_bound [Fintype X] {C : ℕ} (hc : Cap E C)
    (h : Closed E) (o : X) : Vanishing E o := by
  intro k
  exact ⟨k * ((Fintype.card X - 1) * C) + 1,fun _ _ _ w late =>
    short_prefix hc h w _ _ late⟩

theorem periodic_obstruction {o : X} (hr : Reaches E o x) (w : Walk E x l x a)
    (ne : a ≠ 0) : ¬Vanishing E o := by
  intro h
  obtain ⟨t,b,u⟩ := hr
  obtain ⟨N,hN⟩ := h (l.length + 1)
  let k := N + b.natAbs + t.length + l.length * b.natAbs
  obtain ⟨p,hp,v⟩ := repeat_cycle w k
  have len : 0 < l.length := by
    by_contra! hn
    have e : l = [] := List.length_eq_zero_iff.mp (by omega)
    exact ne (zero_if_no_departure w (by simp [e]))
  let q := b + k • a
  have lp : k ≤ q.natAbs + b.natAbs := by
    calc
      k ≤ (k • a).natAbs := by
        rw [nsmul_eq_mul,Int.natAbs_mul]
        simpa using Nat.mul_le_mul_left k (Int.natAbs_pos.mpr ne)
      _ = (q + -b).natAbs := by simp [q]
      _ ≤ _ := by simpa using Int.natAbs_add_le q (-b)
  have hx : t.length + l.length * b.natAbs ≤ q.natAbs := by dsimp [k] at lp; omega
  have lm : k ≤ k * l.length := by simpa using Nat.mul_le_mul_left k len
  have hc : N ≤ (t ++ p).length := by
    rw [List.length_append,hp]
    have : N ≤ k := Nat.le_add_right _ _ |>.trans (Nat.le_add_right _ _) |>.trans (Nat.le_add_right _ _)
    omega
  have he := hN _ _ _ (join u v) hc
  rw [List.length_append,hp, Nat.mul_comm k l.length] at he
  have t' := Nat.mul_le_mul_left l.length lp
  rw [Nat.mul_add l.length q.natAbs b.natAbs] at t'
  change (l.length + 1) * q.natAbs < _ at he
  rw [Nat.succ_mul] at he
  omega

theorem limit_test [Fintype X] {C : ℕ} (hc : Cap E C) {o : X}
    (hr : ∀ x, Reaches E o x) : Closed E ↔ Vanishing E o := by
  refine ⟨fun h => mean_bound hc h _,fun h x l a w => ?_⟩
  by_contra ne
  exact periodic_obstruction (hr x) w ne h

theorem uniform_bound_test [Fintype X] {C : ℕ} (hc : Cap E C) {o : X}
    (hr : ∀ x, Reaches E o x) :
    Closed E ↔ ∃ B : ℕ, ∀ y l a, Walk E o l y a → a.natAbs ≤ B := by
  refine ⟨fun h => ⟨_,fun _ _ _ w => discrepancy hc h w⟩,fun g => ?_⟩
  obtain ⟨B,H⟩ := g
  apply (limit_test hc hr).mpr
  exact fun k => ⟨k*B + 1, fun _ _ _ w late =>
     lt_of_le_of_lt (Nat.mul_le_mul_left _ (H _ _ _ w)) late⟩

end R44

#print axioms R44.chain_bound
#print axioms R44.discrepancy
#print axioms R44.short_prefix
#print axioms R44.mean_bound
#print axioms R44.periodic_obstruction
#print axioms R44.limit_test
#print axioms R44.uniform_bound_test
