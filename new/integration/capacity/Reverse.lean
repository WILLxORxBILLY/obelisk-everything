import Std

namespace Reverse

-- Lists are in reverse chronological order. A vertex selects its incoming letter.
variable {V K : Type} (legal : List V → Prop)
variable (g : List V → List V → K) (zero : K)

-- Exact sharp sectors force every pair of distinct selected paths to be orthogonal.
-- An absent command requires no equality.
theorem backwards
    (closed : ∀ i h, legal (i :: h) → legal h)
    (cancel : ∀ i h k, legal (i :: h) → legal (i :: k) →
      g (i :: h) (i :: k) = g h k)
    (read : ∀ i j h k, legal (i :: h) → legal (j :: k) →
      i ≠ j → g (i :: h) (j :: k) = zero)
    (h k : List V) (a : legal h) (b : legal k)
    (size : h.length = k.length) (diff : h ≠ k) : g h k = zero := by
  induction h generalizing k with
  | nil =>
    cases k with
    | nil => exact (diff rfl).elim
    | cons => simp at size
  | cons i h ih =>
    cases k with
    | nil => simp at size
    | cons j k =>
      by_cases eq : i = j
      · subst j
        rw [cancel i h k a b]
        exact ih k (closed i h a) (closed i k b) (Nat.succ.inj size)
          (fun e => diff (congrArg (List.cons i) e))
      · exact read i j h k a b eq

-- Replacing a legal suffix by an unavailable suffix would invalidate this lemma.
theorem continuation
    (closed : ∀ i h, legal (i :: h) → legal h)
    (cancel : ∀ i h k, legal (i :: h) → legal (i :: k) →
      g (i :: h) (i :: k) = g h k)
    (s h k : List V) (a : legal (s ++ h)) (b : legal (s ++ k)) :
    g (s ++ h) (s ++ k) = g h k := by
  induction s with
  | nil => rfl
  | cons i s ih =>
    exact (cancel i _ _ a b).trans (ih (closed i _ a) (closed i _ b))

-- Orthogonal paths imply distinct memory labels in a classical realization.
theorem separate {M : Type} (m : List V → M) (kernel : M → M → K)
    (pos : ∀ v, kernel v v ≠ zero) (h k : List V)
    (orth : kernel (m h) (m k) = zero) : m h ≠ m k := by
  intro e
  rw [e] at orth
  exact pos _ orth

-- A unit triangular substitution in the stabilizer cut argument.
-- An added row supported on supersets of the complement of v
-- can pair only with sets contained in v.
def sub (u v : V → Prop) := ∀ x, u x → v x
def apart (u v : V → Prop) := ∀ x, u x → v x → False

theorem affected (v w a b : V → Prop)
    (left : sub (fun x => ¬v x) a) (right : sub w b)
    (hit : apart a b) : sub w v := by
  intro x xw
  apply Classical.byContradiction
  intro nv
  exact hit x (left x nv) (right x xw)

theorem eliminate (v : V → Prop) (old add : (V → Prop) → Bool)
    (support : ∀ w, add w = true → sub w v)
    (pivot : add v = true) (entry : old v = true) :
    (old v ^^ add v) = false ∧
    ∀ w, ¬sub w v → (old w ^^ add w) = old w := by
  constructor
  · rw [pivot, entry]
    rfl
  · intro w outside
    cases hx : add w with
    | false => cases old w <;> rfl
    | true => exact (outside (support w hx)).elim

-- Natural-number form of the address bound for a single count bucket.
-- Each term is one source copy class, repeated according to multiplicity.
def total (f : V → Nat) : List V → Nat
  | [] => 0
  | i :: is => f i + total f is

theorem scaleSum (l v : V → Nat) (cost : Nat)
    (bound : ∀ i, l i * cost ≤ v i) (row : List V) :
    total l row * cost ≤ total v row := by
  induction row with
  | nil => simp [total]
  | cons i tail ih =>
    rw [total, Nat.add_mul, total]
    exact Nat.add_le_add (bound i) ih

theorem address (l v : V → Nat) (cost weight cap : Nat)
    (bound : ∀ i, l i * cost ≤ v i) (row : List V)
    (budget : total v row * weight ≤ cap) :
    total l row * (cost * weight) ≤ cap := by
  rw [← Nat.mul_assoc]
  exact Nat.le_trans (Nat.mul_le_mul_right weight (scaleSum l v cost bound row)) budget

#print axioms scaleSum
#print axioms address
#print axioms backwards
#print axioms continuation
#print axioms separate
#print axioms affected
#print axioms eliminate
end Reverse
