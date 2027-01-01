import Stream

namespace R45
variable {I : Type*} [Fintype I]

def joint (w : Windows I) (i : I) := (q0 w i, q1 w i, r0 w i, r1 w i)
def mark (w : Windows I) (i : I) := q0 w i ^^ q1 w i ^^ r0 w i
def adjacent (T : Equiv.Perm I) (w : Windows I) (i : I) := q0 w i ^^ q0 w (T i)
def tri (w : Windows I) (k : ℕ) :=
  tot (fun i => w i k ^^ w i (k+2) ^^ w i (k+3))

theorem tri_shift {T : Equiv.Perm I} {w : Windows I} (h : overlap T w)
    (k : ℕ) (hk : k < 2) : tri w (k+1) = tri w k := by
  unfold tri tot
  refine Eq.trans ?_ (Equiv.sum_comp T
    (fun i => sgn (w i k ^^ w i (k+2) ^^ w i (k+3))))
  refine Finset.sum_congr rfl ?_
  intro i _
  simp only [h i k (by omega), h i (k+2) (by omega), h i (k+3) (by omega)]

theorem unsigned_triple {T : Equiv.Perm I} {w : Windows I} (h : overlap T w) :
    tot (mark w) = triple w := by
  change tot (mark w) = tri w 0
  rw [← tri_shift h 0 (by decide), ← tri_shift h 1 (by decide)]
  unfold tri mark q0 q1 r0
  apply congrArg tot
  funext i
  generalize w i 0 = a, w i 2 = b, w i 4 = c, w i 5 = d
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem unsigned_tail {T : Equiv.Perm I} {w : Windows I} (h : overlap T w) :
    tot (q1 w) = single w 0 := by
  change single w 5 = single w 0
  exact (single_step h 4 (by decide)).trans
    ((single_step h 3 (by decide)).trans (transport h).1)

theorem one_neighbour {T : Equiv.Perm I} {w : Windows I} (h : overlap T w) :
    tot (adjacent T w) = four w 0 := by
  rw [← (edge_facts w).1]
  unfold corr edge adjacent q0
  apply congrArg tot
  funext i
  simp only [← h i 0 (by decide), ← h i 2 (by decide)]

theorem cut_readback {T : Equiv.Perm I} {w : Windows I}
    (h : overlap T w) (a b : Bool) :
    4 * cell (answer w) (q0 w) (q1 w) a b =
      tot (answer w) + sgn a * tot (q0 w) + sgn b * tot (mark w) +
        sgn a * sgn b * tot (q1 w) := by
  obtain ⟨p,q,r⟩ := q_characters w
  obtain ⟨c,d,_⟩ := transport h
  rw [cell_eq, p,q,r,c,d, unsigned_tail h, unsigned_triple h]
  rfl

theorem public_test {T : Equiv.Perm I} {w : Windows I} (h : overlap T w) :
    both w ↔ tot (answer w) = 0 ∧ tot (q0 w) = 0 ∧ tot (mark w) = 0 ∧
      tot (q1 w) = 0 ∧ tot (adjacent T w) = 0 := by
  rw [five_test h, unsigned_tail h, unsigned_triple h, one_neighbour h]
  rfl

/-- Equal unsigned joint inventories witnessed by a matching of occurrences.
The matching need not preserve the two orders. -/
def matchesJoint (w v : Windows I) (p : Equiv.Perm I) :=
  ∀ i, joint w i = joint v (p i)

theorem any_static (w v : Windows I) (p : Equiv.Perm I)
    (m : matchesJoint w v p) (f : Bool × Bool × Bool × Bool → ℤ) :
    ∑ i, f (joint w i) = ∑ i, f (joint v i) := by
  unfold matchesJoint at m
  simp_rw [m]
  exact Equiv.sum_comp p (fun i => f (joint v i))

theorem same_cut {T V : Equiv.Perm I} {w v : Windows I} (h : overlap T w)
    (hv : overlap V v) (p : Equiv.Perm I) (m : matchesJoint w v p)
    (s : tot (answer w) = tot (answer v)) (a b : Bool) :
    cell (answer w) (q0 w) (q1 w) a b = cell (answer v) (q0 v) (q1 v) a b := by
  have f : tot (q0 w) = tot (q0 v) := any_static w v p m (fun j => sgn j.1)
  have g : tot (q1 w) = tot (q1 v) := any_static w v p m (fun j => sgn j.2.1)
  have u : tot (mark w) = tot (mark v) :=
    any_static w v p m (fun j => sgn (j.1 ^^ j.2.1 ^^ j.2.2.1))
  apply mul_left_cancel₀ (show (4:ℤ) ≠ 0 by decide)
  rw [cut_readback h, cut_readback hv, s, f, g, u]

theorem same_rim_iff {T V : Equiv.Perm I} {w v : Windows I} (h : overlap T w)
    (hv : overlap V v) (s : tot (answer w) = tot (answer v)) :
    (∀ a b, cell (answer w) (r0 w) (r1 w) a b =
      cell (answer v) (r0 v) (r1 v) a b) ↔
    tot (adjacent T w) = tot (adjacent V v) := by
  rw [one_neighbour h, one_neighbour hv]
  constructor
  · intro e
    have ew := rim_shape h true false
    have ev := rim_shape hv true false
    rw [e, s] at ew
    simp only [Bool.true_eq_false, false_and, ↓reduceIte] at ew ev
    omega
  · intro e a b
    apply mul_left_cancel₀ (show (4:ℤ) ≠ 0 by decide)
    rw [rim_shape h, rim_shape hv, s, e]

/- Local one-step determinacy requires no counting law and no permutation. -/
omit [Fintype I] in
theorem follow (w : Windows I) (i j : I) (a : w j 0 = w i 1) (b : w j 2 = w i 3) :
    answer w i = (q0 w i ^^ q0 w j ^^ r1 w i) := by
  unfold answer q0 r1
  rw [a,b]
  generalize w i 0 = z, w i 1 = u, w i 2 = v, w i 3 = s, w i 5 = t
  cases z <;> cases u <;> cases v <;> cases s <;> cases t <;> decide

omit [Fintype I] in
theorem following_bit {w : Windows I} {T : Equiv.Perm I} (h : overlap T w)
    {i j : I} (a : q0 w i = q0 w j) (b : r1 w i = r1 w j) :
    answer w i = answer w j ↔ q0 w (T i) = q0 w (T j) := by
  have f (k : I) := follow w k (T k) (h k 0 (by decide)).symm (h k 2 (by decide)).symm
  rw [f i, f j, a, b]
  generalize q0 w j = x, r1 w j = y, q0 w (T i) = z, q0 w (T j) = u
  cases x <;> cases y <;> cases z <;> cases u <;> decide

theorem unmarked_test {T : Equiv.Perm I} {w : Windows I} (h : overlap T w) :
    both w ↔ tot (fun i => adjacent T w i ^^ r1 w i) = 0 ∧
      tot (q0 w) = 0 ∧ tot (mark w) = 0 ∧ tot (q1 w) = 0 ∧ tot (adjacent T w) = 0 := by
  have h1 : answer w = (fun i => adjacent T w i ^^ r1 w i) := by
    funext i
    exact follow w i (T i) (h i 0 (by decide)).symm (h i 2 (by decide)).symm
  rw [public_test h,h1]

end R45

#print axioms R45.tri_shift
#print axioms R45.unsigned_triple
#print axioms R45.unsigned_tail
#print axioms R45.one_neighbour
#print axioms R45.cut_readback
#print axioms R45.public_test
#print axioms R45.any_static
#print axioms R45.same_cut
#print axioms R45.same_rim_iff
#print axioms R45.follow
#print axioms R45.following_bit
#print axioms R45.unmarked_test
