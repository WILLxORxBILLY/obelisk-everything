import Mathlib.Tactic

/-! Every entry below counts a supplied occurrence once.
No dynamics are inferred from the Boolean output equations. -/
namespace R45
variable {I : Type*} [Fintype I]

def sgn (b : Bool) : ℤ := if b then -1 else 1
def tot (f : I → Bool) : ℤ := ∑ i, sgn (f i)
def gate (v x y a b : Bool) : ℤ :=
  if x = a ∧ y = b then sgn v else 0
def cell (f x y : I → Bool) (a b : Bool) : ℤ :=
  ∑ i, gate (f i) (x i) (y i) a b
def fair (f x y : I → Bool) : Prop := ∀ a b, cell f x y a b = 0
def energy (f x y : I → Bool) : ℤ :=
  cell f x y false false ^ 2 + cell f x y true false ^ 2 +
    cell f x y false true ^ 2 + cell f x y true true ^ 2

theorem gate_eq (v x y a b : Bool) :
    4 * gate v x y a b =
      sgn v + sgn a * sgn (v ^^ x) + sgn b * sgn (v ^^ y) +
        sgn a * sgn b * sgn (v ^^ x ^^ y) := by
  cases v <;> cases x <;> cases y <;> cases a <;> cases b <;> decide

theorem cell_eq (f x y : I → Bool) (a b : Bool) :
    4 * cell f x y a b =
      tot f + sgn a * tot (fun i => f i ^^ x i) +
        sgn b * tot (fun i => f i ^^ y i) +
        sgn a * sgn b * tot (fun i => f i ^^ x i ^^ y i) := by
  simp only [tot, cell, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl (fun i _ => gate_eq (f i) (x i) (y i) a b)

theorem energy_eq (f x y : I → Bool) :
    4 * energy f x y =
      tot f ^ 2 + tot (fun i => f i ^^ x i) ^ 2 +
        tot (fun i => f i ^^ y i) ^ 2 + tot (fun i => f i ^^ x i ^^ y i) ^ 2 := by
  apply mul_left_cancel₀ (show (4:ℤ) ≠ 0 by decide)
  calc
    _ = (4 * cell f x y false false) ^ 2 + (4 * cell f x y true false) ^ 2 +
          (4 * cell f x y false true) ^ 2 + (4 * cell f x y true true) ^ 2 := by
            unfold energy
            ring
    _ = _ := by
      simp only [cell_eq, sgn, Bool.false_eq_true, ↓reduceIte]
      ring

theorem fair_iff (f x y : I → Bool) :
    fair f x y ↔
      tot f = 0 ∧ tot (fun i => f i ^^ x i) = 0 ∧
        tot (fun i => f i ^^ y i) = 0 ∧ tot (fun i => f i ^^ x i ^^ y i) = 0 := by
  constructor
  · intro h
    have a := cell_eq f x y false false
    have b := cell_eq f x y true false
    have c := cell_eq f x y false true
    have d := cell_eq f x y true true
    unfold fair at h
    simp only [sgn, Bool.false_eq_true, ↓reduceIte, h, neg_mul, one_mul] at a b c d
    omega
  · rintro ⟨h0,h1,h2,h3⟩ a b
    have he := cell_eq f x y a b
    rw [h0,h1,h2,h3] at he
    simp at he
    exact he

/-- Time offsets here use a step of two in the original raw-rank stream. -/
abbrev Windows (I : Type*) := I → ℕ → Bool
def answer (w : Windows I) (i : I) := w i 0 ^^ w i 2 ^^ w i 3 ^^ w i 5
def q0 (w : Windows I) (i : I) := w i 0 ^^ w i 2
def q1 (w : Windows I) (i : I) := w i 5
def r0 (w : Windows I) (i : I) := w i 0 ^^ w i 4
def r1 (w : Windows I) (i : I) := w i 1 ^^ w i 5
def single (w : Windows I) (k : ℕ) := tot (fun i => w i k)
def pair (w : Windows I) (k : ℕ) := tot (fun i => w i k ^^ w i (k+2))
def triple (w : Windows I) := tot (fun i => w i 0 ^^ w i 2 ^^ w i 3)
def four (w : Windows I) (k : ℕ) :=
  tot (fun i => w i k ^^ w i (k+1) ^^ w i (k+2) ^^ w i (k+3))

theorem q_characters (w : Windows I) :
    tot (fun i => answer w i ^^ q0 w i) = pair w 3 ∧
    tot (fun i => answer w i ^^ q1 w i) = triple w ∧
    tot (fun i => answer w i ^^ q0 w i ^^ q1 w i) = single w 3 := by
  unfold pair triple single
  refine ⟨congrArg tot ?_, congrArg tot ?_, congrArg tot ?_⟩ <;>
    funext i <;> simp only [answer, q0, q1] <;>
    generalize w i 0 = a, w i 2 = b, w i 3 = c, w i 5 = d <;>
    cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem r_characters (w : Windows I) :
    tot (fun i => answer w i ^^ r0 w i) = four w 2 ∧
    tot (fun i => answer w i ^^ r1 w i) = four w 0 ∧
    tot (fun i => answer w i ^^ r0 w i ^^ r1 w i) = four w 1 := by
  unfold four
  refine ⟨congrArg tot ?_, congrArg tot ?_, congrArg tot ?_⟩ <;>
    funext i <;> simp only [answer, r0, r1] <;>
    generalize w i 0 = a, w i 1 = b, w i 2 = c, w i 3 = d, w i 4 = e, w i 5 = f <;>
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

theorem cut_iff (w : Windows I) :
    fair (answer w) (q0 w) (q1 w) ↔
      tot (answer w) = 0 ∧ pair w 3 = 0 ∧ triple w = 0 ∧ single w 3 = 0 := by
  obtain ⟨a,b,c⟩ := q_characters w
  rw [fair_iff, a, b, c]

theorem rim_iff (w : Windows I) :
    fair (answer w) (r0 w) (r1 w) ↔
      tot (answer w) = 0 ∧ four w 2 = 0 ∧ four w 0 = 0 ∧ four w 1 = 0 := by
  obtain ⟨a,b,c⟩ := r_characters w
  rw [fair_iff, a, b, c]

def both (w : Windows I) : Prop :=
  fair (answer w) (q0 w) (q1 w) ∧ fair (answer w) (r0 w) (r1 w)

theorem reduced (w : Windows I) (a : four w 1 = four w 0) (b : four w 2 = four w 0) :
    both w ↔
      tot (answer w) = 0 ∧ pair w 3 = 0 ∧ triple w = 0 ∧
        single w 3 = 0 ∧ four w 0 = 0 := by
  rw [both, cut_iff, rim_iff, a, b]
  tauto

theorem exact_gap (w : Windows I) :
    4 * (energy (answer w) (q0 w) (q1 w) + energy (answer w) (r0 w) (r1 w)) =
      2 * tot (answer w) ^ 2 + pair w 3 ^ 2 + triple w ^ 2 + single w 3 ^ 2 +
        four w 0 ^ 2 + four w 1 ^ 2 + four w 2 ^ 2 := by
  obtain ⟨a,b,c⟩ := q_characters w
  obtain ⟨d,e,f⟩ := r_characters w
  rw [mul_add, energy_eq, energy_eq, a, b, c, d, e, f]
  ring


/-- A common reindexing relates adjacent windows. No single orbit is needed. -/
def overlap (T : Equiv.Perm I) (w : Windows I) : Prop :=
  ∀ i (k : ℕ), k < 5 → w i (k+1) = w (T i) k

theorem single_step {T : Equiv.Perm I} {w : Windows I} (h : overlap T w)
    (k : ℕ) (hk : k < 5) : single w (k+1) = single w k := by
  unfold single tot
  refine Eq.trans ?_ (Equiv.sum_comp T (fun i => sgn (w i k)))
  refine Finset.sum_congr rfl ?_
  intro i _
  simp only [h i k hk]

theorem pair_step {T : Equiv.Perm I} {w : Windows I} (h : overlap T w)
    (k : ℕ) (hk : k < 3) : pair w (k+1) = pair w k := by
  unfold pair tot
  refine Eq.trans ?_ (Equiv.sum_comp T (fun i => sgn (w i k ^^ w i (k+2))))
  refine Finset.sum_congr rfl ?_
  intro i _
  simp only [h i k (by omega), h i (k+2) (by omega)]

theorem four_step {T : Equiv.Perm I} {w : Windows I} (h : overlap T w)
    (k : ℕ) (hk : k < 2) : four w (k+1) = four w k := by
  unfold four tot
  refine Eq.trans ?_ (Equiv.sum_comp T (fun i =>
    sgn (w i k ^^ w i (k+1) ^^ w i (k+2) ^^ w i (k+3))))
  refine Finset.sum_congr rfl ?_
  intro i _
  simp only [h i k (by omega), h i (k+1) (by omega),
    h i (k+2) (by omega), h i (k+3) (by omega)]

theorem transport {T : Equiv.Perm I} {w : Windows I} (h : overlap T w) :
    single w 3 = single w 0 ∧ pair w 3 = pair w 0 ∧
    four w 1 = four w 0 ∧ four w 2 = four w 0 := by
  exact ⟨(single_step h 2 (by decide)).trans
    ((single_step h 1 (by decide)).trans (single_step h 0 (by decide))),
    (pair_step h 2 (by decide)).trans
    ((pair_step h 1 (by decide)).trans (pair_step h 0 (by decide))),
    four_step h 0 (by decide), (four_step h 1 (by decide)).trans (four_step h 0 (by decide))⟩

theorem five_test {T : Equiv.Perm I} {w : Windows I} (h : overlap T w) :
    both w ↔
      tot (answer w) = 0 ∧ pair w 0 = 0 ∧ triple w = 0 ∧
      single w 0 = 0 ∧ four w 0 = 0 := by
  obtain ⟨a,b,c,d⟩ := transport h
  rw [reduced w c d, a, b]

theorem five_gap {T : Equiv.Perm I} {w : Windows I} (h : overlap T w) :
    4 * (energy (answer w) (q0 w) (q1 w) + energy (answer w) (r0 w) (r1 w)) =
      2 * tot (answer w) ^ 2 + pair w 0 ^ 2 + triple w ^ 2 + single w 0 ^ 2 +
        3 * four w 0 ^ 2 := by
  obtain ⟨a,b,c,d⟩ := transport h
  rw [exact_gap, a, b, c, d]
  ring

theorem rim_shape {T : Equiv.Perm I} {w : Windows I} (h : overlap T w) (a b : Bool) :
    4 * cell (answer w) (r0 w) (r1 w) a b =
      tot (answer w) + (if a = false ∧ b = false then 3 else -1) * four w 0 := by
  obtain ⟨_,_,x,y⟩ := transport h
  obtain ⟨p,q,r⟩ := r_characters w
  rw [cell_eq, p, q, r, x, y]
  cases a <;> cases b <;> simp [sgn]
  ring

def stream (T : Equiv.Perm I) (y : I → Bool) : Windows I :=
  fun i k => y (T^[k] i)

omit [Fintype I] in
theorem stream_overlap (T : Equiv.Perm I) (y : I → Bool) : overlap T (stream T y) := by
  intro i k _
  simp only [stream, Function.iterate_succ_apply]

theorem stream_iff (T : Equiv.Perm I) (y : I → Bool) :
    both (stream T y) ↔
      tot (answer (stream T y)) = 0 ∧ pair (stream T y) 0 = 0 ∧
        triple (stream T y) = 0 ∧ single (stream T y) 0 = 0 ∧
        four (stream T y) 0 = 0 :=
  five_test (stream_overlap T y)

/-- A two-step comparison, in the half-rate units of the window. -/
def edge (w : Windows I) (i : I) (k : ℕ) := w i k ^^ w i (k+2)
def corr (w : Windows I) (k : ℕ) := tot (fun i => edge w i 0 ^^ edge w i k)

theorem edge_facts (w : Windows I) :
    corr w 1 = four w 0 ∧ corr w 2 = tot (r0 w) ∧ corr w 3 = tot (answer w) ∧
    tot (fun i => edge w i 0) = pair w 0 ∧
    tot (fun i => edge w i 0 ^^ w i 3) = triple w := by
  refine ⟨?_, ?_, ?_, rfl, rfl⟩
  · unfold corr edge four
    apply congrArg tot
    funext i
    generalize w i 0 = a, w i 1 = b, w i 2 = c, w i 3 = d
    cases a <;> cases b <;> cases c <;> cases d <;> decide
  · unfold corr edge r0
    apply congrArg tot
    funext i
    generalize w i 0 = a, w i 2 = b, w i 4 = c
    cases a <;> cases b <;> cases c <;> decide
  · unfold corr edge answer
    apply congrArg tot
    funext i
    exact (Bool.xor_assoc _ _ _).symm

theorem rim_equal {T : Equiv.Perm I} {w : Windows I} (h : overlap T w) :
    tot (r0 w) = tot (r1 w) := by
  symm
  unfold tot r0 r1
  refine Eq.trans ?_ (Equiv.sum_comp T (fun i => sgn (w i 0 ^^ w i 4)))
  refine Finset.sum_congr rfl ?_
  intro i _
  simp only [h i 0 (by decide), h i 4 (by decide)]

theorem edge_centre {T : Equiv.Perm I} {w : Windows I} (h : overlap T w) :
    (both w ∧ tot (r0 w) = 0 ∧ tot (r1 w) = 0) ↔
       (corr w 1 = 0 ∧ corr w 2 = 0 ∧ corr w 3 = 0 ∧
        tot (fun i => edge w i 0) = 0 ∧ tot (fun i => edge w i 0 ^^ w i 3) = 0 ∧
        single w 0 = 0) := by
  obtain ⟨a,b,c,d,e⟩ := edge_facts w
  rw [five_test h, a,b,c,d,e, rim_equal h]
  tauto

end R45

#print axioms R45.gate_eq
#print axioms R45.cell_eq
#print axioms R45.energy_eq
#print axioms R45.fair_iff
#print axioms R45.q_characters
#print axioms R45.r_characters
#print axioms R45.cut_iff
#print axioms R45.rim_iff
#print axioms R45.reduced
#print axioms R45.exact_gap
#print axioms R45.single_step
#print axioms R45.pair_step
#print axioms R45.four_step
#print axioms R45.transport
#print axioms R45.five_test
#print axioms R45.five_gap
#print axioms R45.rim_shape
#print axioms R45.stream_overlap
#print axioms R45.stream_iff
#print axioms R45.edge_facts
#print axioms R45.rim_equal
#print axioms R45.edge_centre
