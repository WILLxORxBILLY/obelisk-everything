import SingleCommand

/-! The compatibility result applies before the quaternion test.
If raw transport is determined by a reusable history, a lone
transport repeat can occur only on the lone historical axis. -/
namespace TwistStudy.Memory.Privilege
open Joint Return Auxiliary
variable {m : Machine} {c : Kit} {t : Bool} {s : Send} {x : X} {i j k : Key}

theorem fail_pair (r : Reuse m x)
    (fj : ¬ Pass m x j i k) (fk : ¬ Pass m x k i j) :
    step m j (step m j x) = step m k (step m k x) := by
  let A := step m i; let B := step m j; let C := step m k
  rw [Pass,decode,Origin] at fj fk
  have b : B x = A (C x) ∨ B x = C (A x) := by
    change ¬ (B x ≠ A (C x) ∧ B x ≠ C (A x)) at fj; grind
  have u : C x = A (B x) ∨ C x = B (A x) := by
    change ¬ (C x ≠ A (B x) ∧ C x ≠ B (A x)) at fk; grind
  change B (B x) = C (C x)
  rcases b with b|b <;> rcases u with u|u
  · exact False.elim (square m i (B x) (by change A (A (B x)) = B x; rw [← u,← b]))
  · have e : C (C x) = B (A (C x)) := unif r [k] [j,i] x u _
    exact (e.trans (congrArg B b.symm)).symm
  · have e : B (B x) = C (A (B x)) := unif r [j] [k,i] x b _
    exact e.trans (congrArg C u.symm)
  · have e : B (A x) = C (A (A x)) := unif r [j] [k,i] x b _
    exact False.elim (square m i x (inj m k _ _ (e.symm.trans u.symm)))

theorem pair_live (r : Reuse m x) (p : Models c t s)
    (desc : Sufficient m x c) (fj : ¬ Pass m x j i k) (fk : ¬ Pass m x k i j) :
    persists c j ↔ persists c k := by
  have eq := (p [j,j] [k,k]).mp (desc _ _ (fail_pair r fj fk))
  simp only [persists,p _ _,eq]

def Aligned (m : Machine) (x : X) (c : Kit) :=
  (Pass m x 0 1 2 ↔ persists c 0) ∧ (Pass m x 1 0 2 ↔ persists c 1) ∧
    (Pass m x 2 0 1 ↔ persists c 2)

theorem locked (r : Reuse m x) (p : Models c t s) (orders : allOrders c)
    (desc : Sufficient m x c) (one : LoneRepeat c) :
    Lone m x ∧ Aligned m x c := by
  have lone : Lone m x := by
    apply (classification r).2.2.mpr
    intro ok
    exact ((dichotomy p orders).2.1.mp one) ((sufficient_iff p (detects orders) ok x).mp desc)
  have flipLast (u v w : Key) (z : ¬Pass m x u v w) : ¬Pass m x u w v :=
    fun e => z ((decode _ _ _ _).mpr ((good r e).rev x))
  have a := pair_live r (i := 0) (j := 1) (k := 2) p desc
  have b (e : ¬Pass m x 0 1 2) (f : ¬Pass m x 2 0 1) :=
    pair_live r (i := 1) (j := 0) (k := 2) p desc e (flipLast _ _ _ f)
  have g (e : ¬Pass m x 0 1 2) (f : ¬Pass m x 1 0 2) :=
    pair_live r (i := 2) (j := 0) (k := 1) p desc
      (flipLast _ _ _ e) (flipLast _ _ _ f)
  refine ⟨lone,?_⟩
  unfold LoneRepeat One at one
  unfold Lone One at lone
  unfold Aligned
  grind

-- The reverse implication uses a single bit that witnesses an order
-- difference in both records. No map of their products is assumed.
theorem joint (r : Reuse m x) (p : Models c t s) (orders : allOrders c) :
    (Essential m x ∧ CommonBit m x c ↔ Three m x ∧ EveryRepeat c) ∧
    (Three m x ∧ EveryRepeat c ↔ Essential m x ∧ Solo c) ∧
    (Three m x ∧ EveryRepeat c → Sufficient m x c) := by
  have h := detects orders
  have tri : Three m x ↔ Essential m x :=
    (classification r).2.1.trans (m.regular_iff.symm.trans (essential_iff r).symm)
  have single (ok : m.Test) : CommonBit m x c ↔ SameLaw c := (Joint.exact p ok x h).1
  have law := (dichotomy p orders).1
  refine ⟨⟨?_,?_⟩,and_congr tri (dichotomy p orders).2.2.symm,?_⟩
  · rintro ⟨e,b⟩
    exact ⟨tri.mpr e,law.mpr ((single ((essential_iff r).mp e)).mp b)⟩
  · rintro ⟨z,w⟩
    exact ⟨tri.mp z,(single (test_of_three r z)).mpr (law.mp w)⟩
  · rintro ⟨z,w⟩
    exact (sufficient_iff p h (test_of_three r z) x).mpr (law.mp w)
#print axioms fail_pair
#print axioms pair_live
#print axioms locked
#print axioms joint
end TwistStudy.Memory.Privilege
