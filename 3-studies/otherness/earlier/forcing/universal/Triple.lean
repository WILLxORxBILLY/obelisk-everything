import Generated

/-!
# Returning after tripling

No free orbit is assumed. A nonzero triple has its own division witness
inside the exchange structure, so every return of the triple is already
a return of its source.
-/
namespace Universal.Exchange
open Forcing.Progression
noncomputable section
variable {A : Type} [Zero A] (L : Exchange (Option A))

private theorem twice_ne (x : A) (hx : x ≠ 0) : N L.T 2 x ≠ 0 := by
  have h := L.rc (L.mid x) 0 (L.R (L.mid x) 0)
  rw [L.rr,L.mid_spec] at h
  change L.T x x = L.R x 0 at h
  rw [← succ (T := L.T) 1, one L.generated,h]
  intro e
  exact hx ((L.reflect_fixed x 0).mp e).symm

private theorem halve (t x : A) (ht : t ≠ 0) (hx : x ≠ 0) :
    N L.T 2 (L.V t (N L.T 2 x)) = L.V t x := by
  have diag (a : A) (ha : a ≠ 0) : N L.T 2 (L.V a (N L.T 2 a)) = a := by
    have eq : N L.T 2 a = L.T a a := by rw [← succ (T := L.T) 1, one L.generated]
    have h := L.recurrence ha ha (by rw [← eq]; exact L.twice_ne a ha)
    rw [L.vf ha,← eq] at h
    let v := L.V a (N L.T 2 a)
    apply L.uniqueT _ _ (L.R 0 v)
    have g := reflect L.generated 1 v
    rw [one L.generated] at g
    exact g.trans h
  rw [companion L.generated t x ht hx]
  exact diag _ (L.vn ht hx)

theorem triple (e : A) (he : e ≠ 0) (hs : N L.T 3 e ≠ 0) :
    N L.T 3 (L.V e (N L.T 3 e)) = e := by
  let u := L.V e (N L.T 2 e)
  have eu : N L.T 2 u = e := (L.halve e e he he).trans (L.vf he)
  let w := L.T e u
  have ew : w = N L.T 3 u := by
    calc
      _ = L.T (N L.T 2 u) u := by rw [eu]
      _ = _ := advance L.generated 2 u
  have hnw : N L.T 2 w = N L.T 3 e := by
    rw [ew,interchange L.generated,eu]
  have hw : w ≠ 0 := by
    intro h
    apply hs
    rw [← hnw,h]
    exact Function.iterate_fixed (L.t0 0) 2
  let v := L.V e (N L.T 3 e)
  have ev : N L.T 2 v = L.V e w := by
    have k := L.halve e w he hw
    rw [hnw] at k
    exact k
  have h := L.recurrence he (L.twice_ne e he)
    (by rw [succ (T := L.T)]; exact hs)
  rw [succ (T := L.T) 2 e] at h
  have turn : v = L.T e (L.R 0 (N L.T 2 v)) := by rw [ev]; exact h
  apply L.uniqueT _ _ (L.R 0 (N L.T 2 v))
  exact (reflect L.generated 2 v).trans turn

theorem descend (e : A) (he : e ≠ 0) (hs : N L.T 3 e ≠ 0) (k : ℕ)
    (hk : N L.T k (N L.T 3 e) = 0) : N L.T k e = 0 := by
  have hj := companion L.generated e (N L.T 3 e) he hs k
  rw [hk,L.vz he] at hj
  have hn := L.vn he hs
  have hv : N L.T k (L.V e (N L.T 3 e)) = 0 := by
    rw [← L.vv hn (N L.T k _), ← hj, L.vz hn]
  calc
    _ = N L.T k (N L.T 3 (L.V e (N L.T 3 e))) := congrArg _ (L.triple e he hs).symm
    _ = 0 := by rw [interchange L.generated,hv]; exact Function.iterate_fixed (L.t0 0) 3

end
end Universal.Exchange
#print axioms Universal.Exchange.triple
#print axioms Universal.Exchange.descend
