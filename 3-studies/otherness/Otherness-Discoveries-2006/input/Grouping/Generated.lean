import Displacements
import Progression

/-! Link the abstract single exchange operation to rational arithmetic on
one nonrepeating orbit. No field, vector space, order, or metric on A. -/
namespace Universal.Exchange
open Forcing.Progression
noncomputable section
variable {A : Type} [Zero A] (L : Exchange (Option A))

theorem generated : Laws L.T L.V (L.R 0) where
  origin := L.t0
  powers := powers_of_sandwich L.t0 (fun x => congrFun L.tzero x)
    (fun a b x => congrFun (L.pal a b) x)
  reverse := L.reverse
  rzero := L.r0
  unique := L.uniqueT
  zero := fun _ h => L.vz h
  fixed := fun _ h => L.vf h
  invol := fun _ h => L.vv h
  chart := fun _ _ h k x => L.chart h k x
  step := fun _ _ h k e => L.recurrence h k e

/-- This is an equality of answers constructed from exchanges. -/
def port (e : A) := fraction L.T L.V e

theorem fractions (e : A) (he : Free L.T e) (m n p q : ℕ) (hn : 0 < n) (hq : 0 < q) :
    L.port e m n = L.port e p q ↔ m*q = p*n :=
  fraction_eq_iff L.generated e he m n p q hn hq

theorem sums (e : A) (m p n : ℕ) :
    L.T (L.port e m n) (L.port e p n) = L.port e (m+p) n :=
  fraction_add L.generated e m p n

theorem invert (e : A) (he : Free L.T e) (m n : ℕ) (hm : 0 < m) (hn : 0 < n) :
    L.D e (some (L.port e m n)) = some (L.port e n m) := by
  have h := nonzero L.generated he
  have ne : Free L.T (L.port e m n) :=
    free_multiple L.generated (free_image L.generated h (free_multiple L.generated he hn)) hm
  rw [L.dp h (nonzero L.generated ne)]
  exact congrArg some (Forcing.Progression.reciprocal L.generated e he m n hm hn)

/-- A signed extension uses the same exchange about the reference and origin. -/
theorem negate (e : A) (he : Free L.T e) (m n : ℕ) (hm : 0 < m) (hn : 0 < n) :
    L.D e (some (L.R 0 (L.port e m n))) = some (L.R 0 (L.port e n m)) := by
  have k := L.carry none (some 0) (some e) (some (L.R 0 e)) (some (L.port e m n))
  change L.s none (some 0) (L.D e (some (L.port e m n))) = _ at k
  rw [L.invert e he m n hm hn,L.point,L.point,L.point,L.rr,L.point,L.sym (some (L.R 0 e))] at k
  exact k.symm

theorem individual_roots (x : A) (n : ℕ) (hx : Free L.T x) (hn : 0 < n) :
    ∃! y, N L.T n y = x := unique_root L.generated x n hx hn
end
end Universal.Exchange
#print axioms Universal.Exchange.generated
#print axioms Universal.Exchange.fractions
#print axioms Universal.Exchange.sums
#print axioms Universal.Exchange.invert
#print axioms Universal.Exchange.negate
#print axioms Universal.Exchange.individual_roots

