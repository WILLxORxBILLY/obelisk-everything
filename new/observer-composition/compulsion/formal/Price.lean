import Std
set_option autoImplicit false

namespace Price50

/- Prefix lists store the most recent letter at the head. If the old
operator is P, the new one is P R_i. These hypotheses concern actual
actions on duals and roots, not a promised occurrence count. -/
structure Frame (n : Nat) (V : Type) where
  dot : V → V → Int
  sub : V → V → V
  minus : V → V
  dual : Fin n → V
  root : Fin n → V
  op : List (Fin n) → V → V
  symm (x y : V) : dot x y = dot y x
  nonneg (x : V) : 0 ≤ dot x x
  sub_dot (x y z : V) : dot (sub x y) z = dot x z - dot y z
  minus_dot (x y : V) : dot (minus x) y = -dot x y
  sqDual (i : Fin n) : dot (dual i) (dual i) = 2
  sqRoot (i : Fin n) : dot (root i) (root i) = 2
  pair (i : Fin n) : dot (root i) (dual i) = 1
  empty (x : V) : op [] x = x
  isometry (p : List (Fin n)) (x y : V) : dot (op p x) (op p y) = dot x y
  off (p : List (Fin n)) (i j : Fin n) : j ≠ i → op (j :: p) (dual i) = op p (dual i)
  own (p : List (Fin n)) (i : Fin n) :
    op (i :: p) (dual i) = sub (op p (dual i)) (op p (root i))

variable {n : Nat} {V : Type} (F : Frame n V)

def score (p : List (Fin n)) (i : Fin n) : Int :=
  F.dot (F.op p (F.dual i)) (F.dual i)

theorem dot_sub (z x y : V) :
    F.dot z (F.sub x y) = F.dot z x - F.dot z y := by
  rw [F.symm z, F.sub_dot, F.symm x, F.symm y]

theorem loss_bound (p : List (Fin n)) (i : Fin n) :
    F.dot (F.op p (F.root i)) (F.dual i) ≤ 2 := by
  have h := F.nonneg (F.sub (F.op p (F.root i)) (F.dual i))
  rw [F.sub_dot, dot_sub, dot_sub, F.isometry, F.sqRoot, F.sqDual,
      F.symm (F.dual i)] at h
  omega

theorem untouched (p : List (Fin n)) (i : Fin n) (h : i ∉ p) :
    F.op p (F.dual i) = F.dual i := by
  induction p with
  | nil => exact F.empty _
  | cons a p ih =>
    have e : a ≠ i := by intro eq; apply h; simp [eq]
    rw [F.off p i a e]
    apply ih
    intro m
    exact h (List.mem_cons_of_mem _ m)

theorem untouched_score (p : List (Fin n)) (i : Fin n) (h : i ∉ p) :
    score F p i = 2 := by
  unfold score
  rw [untouched F p i h, F.sqDual]

theorem first_score (p : List (Fin n)) (i : Fin n) (h : i ∉ p) :
    score F (i :: p) i = 1 := by
  have fixed := untouched F p i h
  have pair := F.isometry p (F.root i) (F.dual i)
  rw [fixed, F.pair] at pair
  unfold score
  rw [F.own, F.sub_dot, fixed, F.sqDual, pair]
  decide

theorem decrement (p : List (Fin n)) (i : Fin n) :
    score F p i - 2 ≤ score F (i :: p) i := by
  have h := loss_bound F p i
  unfold score
  rw [F.own, F.sub_dot]
  omega

theorem charged_score (p : List (Fin n)) (i : Fin n) (h : i ∈ p) :
    3 - 2 * (p.count i : Int) ≤ score F p i := by
  induction p with
  | nil => simp at h
  | cons a p ih =>
    by_cases e : a = i
    · subst a
      rw [List.count_cons_self]
      by_cases m : i ∈ p
      · have t := ih m
        have d := decrement F p i
        omega
      · rw [first_score F p i m, List.count_eq_zero.mpr m]
        decide
    · have m : i ∈ p := by
        rcases List.mem_cons.mp h with r | r
        · exact False.elim (e r.symm)
        · exact r
      rw [List.count_cons_of_ne e]
      have eq : score F (a :: p) i = score F p i := by
        unfold score
        rw [F.off p i a e]
      rw [eq]
      exact ih m

theorem three_each (p : List (Fin n)) (i : Fin n)
    (h : F.op p (F.dual i) = F.minus (F.dual i)) : 3 ≤ p.count i := by
  have k : score F p i = -2 := by
    unfold score
    rw [h, F.minus_dot, F.sqDual]
  by_cases m : i ∈ p
  · have l := charged_score F p i m
    omega
  · have t := untouched_score F p i m
    omega

theorem split_count (i : Fin n) (p : List (Fin n)) :
    (p.filter (fun k => k != i)).length + p.count i = p.length := by
  induction p with
  | nil => simp
  | cons a p ih =>
    by_cases h : a = i
    · subst a
      simp [List.count_cons_self]
      omega
    · simp [h, List.count_cons_of_ne h]
      omega

theorem count_bound (indices : List (Fin n)) (nd : indices.Nodup)
    (p : List (Fin n)) (h : ∀ i ∈ indices, 3 ≤ p.count i) :
    3 * indices.length ≤ p.length := by
  induction indices generalizing p with
  | nil => simp
  | cons i t ih =>
    have nodup := List.nodup_cons.mp nd
    have a := h i (by simp)
    have b : ∀ j ∈ t, 3 ≤ (p.filter (fun k => k != i)).count j := by
      intro j hj
      have e : j ≠ i := by intro eq; exact nodup.1 (eq ▸ hj)
      have keep : (j != i) = true := by simp [e]
      rw [List.count_filter (p := fun k => k != i) keep]
      exact h j (List.mem_cons_of_mem _ hj)
    have c := ih nodup.2 _ b
    have d := split_count i p
    rw [List.length_cons]
    omega

theorem price (p : List (Fin n)) (h : ∀ i, F.op p (F.dual i) = F.minus (F.dual i)) :
    3 * n ≤ p.length := by
  have k := count_bound (List.finRange n) (List.nodup_finRange n) p
    (fun i _ => three_each F p i (h i))
  rw [List.length_finRange] at k
  exact k

theorem twenty_four (M : Frame 8 V) (p : List (Fin 8))
    (h : ∀ v, M.op p v = M.minus v) : 24 ≤ p.length :=
  price M p (fun i => h (M.dual i))

end Price50
#print axioms Price50.dot_sub
#print axioms Price50.loss_bound
#print axioms Price50.untouched
#print axioms Price50.untouched_score
#print axioms Price50.first_score
#print axioms Price50.decrement
#print axioms Price50.charged_score
#print axioms Price50.three_each
#print axioms Price50.split_count
#print axioms Price50.count_bound
#print axioms Price50.price
#print axioms Price50.twenty_four
