import Orbit

/-! Signed comparison of one-step slot fillings. For an integer comparison
already invariant under the two record actions, a single reversal
difference satisfies the signed laws. The double difference counts it
twice. Here the primitive coefficient is reached without division. -/
namespace Obelisk.Grouping.Incidence
open Obelisk.Grouping.Orbit Obelisk.Grouping.Orbit.Basis
open Obelisk.Paired (Mark)

/-- The first record has both slots filled, and it agrees with the
second at its unique filled slot. Count this directed incidence once. -/
def unitHit (p q : Atom) : ℤ :=
  let x := marks p
  let y := marks q
  if x.1 ≠ Mark.pair ∧ x.2 ≠ Mark.pair ∧
      ((y.1 = x.1 ∧ y.2 = Mark.pair) ∨ (y.2 = x.2 ∧ y.1 = Mark.pair)) then 1 else 0

def raw (p q : Atom) : ℤ := unitHit p q - unitHit q p

def delta (K : Atom → Atom → ℤ) (p q : Atom) := K p q - K (C p) q

theorem hit_symmetry (p q : Atom) :
    unitHit (X p) (X q) = unitHit p q ∧ unitHit (Z p) (Z q) = unitHit p q := by
  obtain ⟨i,k⟩ := p
  obtain ⟨j,l⟩ := q
  cases i <;> cases k <;> cases j <;> cases l <;> decide

theorem raw_skew (p q : Atom) : raw p q = -raw q p := by
  unfold raw
  omega

theorem raw_swap (p q : Atom) : raw (X p) (X q) = raw p q := by
  rw [raw,raw,(hit_symmetry p q).1,(hit_symmetry q p).1]

theorem raw_second (p q : Atom) : raw (Z p) (Z q) = raw p q := by
  rw [raw,raw,(hit_symmetry p q).2,(hit_symmetry q p).2]

variable {K : Atom → Atom → ℤ}

theorem joint (swap : ∀ p q, K (X p) (X q) = K p q)
    (second : ∀ p q, K (Z p) (Z q) = K p q) (p q : Atom) :
    K (C p) (C q) = K p q := by
  rw [(frame p).2.2.2.1,(frame q).2.2.2.1,swap,second,swap,second]

theorem delta_law (skew : ∀ p q, K p q = -K q p)
    (swap : ∀ p q, K (X p) (X q) = K p q)
    (second : ∀ p q, K (Z p) (Z q) = K p q) : Law (delta K) := by
  have move (p q : Atom) : K (C p) q = K p (C q) := by
    have eq := joint swap second p (C q)
    rwa [(frame q).2.2.2.2.1] at eq
  have skew' (p q : Atom) : delta K p q = -delta K q p := by
    unfold delta
    rw [move p q,skew p q,skew p (C q)]
    omega
  refine ⟨fun p => ?_,skew',?_,?_,?_⟩
  · have eq := skew' p p
    omega
  · intro p q
    unfold delta
    rw [(frame p).2.2.2.2.1]
    omega
  · intro p q
    have eq : C (X p) = X (C p) := by
      obtain ⟨i,k⟩ := p
      cases i <;> cases k <;> rfl
    rw [delta,eq,swap,swap,delta]
  · intro p q
    have eq : C (Z p) = Z (C p) := by
      obtain ⟨i,k⟩ := p
      cases i <;> cases k <;> rfl
    rw [delta,eq,second,second,delta]

theorem normalized : delta raw = form (1:ℤ) 0 0 := by
  have unit : delta raw (rep s) (rep a) = 1 := by decide
  rw [integer (delta_law raw_skew raw_swap raw_second),unit]

theorem primitive : Primitive (delta raw) :=
  (primitive_iff (delta_law raw_skew raw_swap raw_second)).mpr (.inl normalized)

theorem doubled (p q : Atom) : contrast raw p q = 2 * form (1:ℤ) 0 0 p q := by
  rw [← normalized,two_mul]
  exact twice (joint raw_swap raw_second) p q

theorem recovers (v : Fin 4 → ℤ) (j : Basis) :
    H v (index j) =
      delta raw (rep j) (rep a) * v 0 + delta raw (rep j) (rep b) * v 1 +
      delta raw (rep j) (rep s) * v 2 + delta raw (rep j) (rep t) * v 3 := by
  rw [normalized]
  exact action v j

end Obelisk.Grouping.Incidence
#print axioms Obelisk.Grouping.Incidence.hit_symmetry
#print axioms Obelisk.Grouping.Incidence.delta_law
#print axioms Obelisk.Grouping.Incidence.normalized
#print axioms Obelisk.Grouping.Incidence.primitive
#print axioms Obelisk.Grouping.Incidence.doubled
#print axioms Obelisk.Grouping.Incidence.recovers
