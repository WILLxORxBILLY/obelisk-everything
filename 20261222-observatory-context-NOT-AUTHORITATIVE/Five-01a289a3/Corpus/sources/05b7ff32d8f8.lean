import TriangleSlots
/-! Two local decoders force the third, with no relabelling law.
The excluded case would make a four-cycle and its inverse have
incompatible squares. -/
namespace TwistStudy.Memory.Privilege
open Return Joint Circuit
variable {m : Machine} {i j k : Key}

theorem cyclic (un : Uniform m) (h : perm i j k)
    (l : Good (step m i) (step m j) (step m k))
    (r : Good (step m j) (step m i) (step m k)) (x : X) :
    let A := step m i; let B := step m j; let C := step m k
    A (B (C x)) = B (C (A x)) := by
  rcases shapes h l r x with p|p
  · exact p.2.1
  · exact False.elim (p.1 (equal_squares un h l r x))

theorem no_product (un : Uniform m) (h : perm i j k)
    (l : Good (step m i) (step m j) (step m k))
    (r : Good (step m j) (step m i) (step m k)) (y : X) :
    step m k y ≠ step m i (step m j y) := by
  intro fail
  let A := step m i; let B := step m j; let C := step m k
  let S := fun x => A (A x)
  let T := fun x => A (B (C x))
  let U := fun x => B (A (C x))
  have si : Inj S := fun _ _ e => inj m i _ _ (inj m i _ _ e)
  have ab (x) : C x = A (B x) := un [k] [i,j] y fail x
  have bb (x) : B (B x) = S x := (equal_squares un h l r x).symm
  have bs (x) : B (S x) = S (B x) := (congrArg B (bb x).symm).trans (bb (B x))
  have ss (x) : U x = S (S x) := calc
    _ = B (S (B x)) := congrArg (fun z => B (A z)) (ab x)
    _ = _ := (bs (B x)).trans (congrArg S (bb x))
  have ta (x) : T (A x) = A (T x) :=
    congrArg A (show B (C (A x)) = T x from (cyclic un h l r x).symm)
  have ba (x) : T x = B (A (B (A x))) := by
    apply inj m i
    exact (ta x).symm.trans (congrArg (fun z => A (B z)) (ab (A x)))
  have tt (x) : T (T x) = S (S (S (S x))) := calc
    _ = A (B (A (B (B (A (B (A x))))))) := by
      change A (B (C (T x))) = _
      rw [ab,ba]
    _ = A (B (S (S (B (A x))))) := by rw [bb (A (B (A x)))]
    _ = _ := by rw [bs,bs,bb]
  have st (x) : S x ≠ T x := fun e => (l x).1 (inj m i _ _ e)
  have tu (x) : T x ≠ U x := order m h (C x)
  have sh (x) : (S x).1 = x.1 := closedSq m i x
  have th (x) : (T x).1 = x.1 := closedTri m h x
  have uh (x) : (U x).1 = x.1 := closedTri m h.swap x
  have sn (x) : S x ≠ x := square m i x
  have tn (x) : T x ≠ x := triangle m h x
  have un' (x) : U x ≠ x := triangle m h.swap x
  have full (x z : X) (e : z.1 = x.1) : z = x ∨ z = S x ∨ z = T x ∨ z = U x := by
    have n : S x ≠ U x := fun a => sn (S x) ((ss x).symm.trans a.symm)
    have cover : ∀ o a b c d : V, a ≠ o → b ≠ o → c ≠ o → a ≠ b → a ≠ c → b ≠ c →
        d = o ∨ d = a ∨ d = b ∨ d = c := by decide +kernel
    simp only [Prod.ext_iff,e,sh,th,uh,true_and]
    apply cover <;> have u := sn x <;> have v := tn x <;> have w := un' x <;>
      have q := st x <;> have z' := tu x <;>
      simp only [ne_eq,Prod.ext_iff,sh,th,uh,true_and] at u v w q z' n <;> assumption
  have inv (x) : S (T x) = x := by
    rcases full x _ ((sh (T x)).trans (th x)) with a|a|a|a
    · exact a
    · exact False.elim (tn x (si _ _ a))
    · exact False.elim (sn (T x) a)
    · exact False.elim (st x (si _ _ (a.trans (ss x))).symm)
  have su (x) : S (U x) = T x := by
    rcases full x _ ((sh (U x)).trans (uh x)) with a|a|a|a
    · exact False.elim (tu x (si _ _ ((inv x).trans a.symm)))
    · exact False.elim (un' x (si _ _ a))
    · exact a
    · exact False.elim (sn (U x) a)
  have t2 (x) : T (T x) = x := by rw [tt,← ss x, su, inv]
  exact st y ((inv (T y)).symm.trans (congrArg S (t2 y))).symm

theorem third (un : Uniform m) (h : perm i j k)
    (l : Good (step m i) (step m j) (step m k))
    (r : Good (step m j) (step m i) (step m k)) :
    Good (step m k) (step m i) (step m j) :=
  fun x => ⟨no_product un h l r x,no_product un h.swap r l x⟩

#print axioms cyclic
#print axioms no_product
#print axioms third
end TwistStudy.Memory.Privilege
