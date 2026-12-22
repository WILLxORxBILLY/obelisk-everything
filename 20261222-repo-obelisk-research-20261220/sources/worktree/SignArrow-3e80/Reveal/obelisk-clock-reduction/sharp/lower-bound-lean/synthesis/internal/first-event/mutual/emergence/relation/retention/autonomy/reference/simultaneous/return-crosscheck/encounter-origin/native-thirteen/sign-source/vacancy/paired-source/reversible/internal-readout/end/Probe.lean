import Obelisk
import Rigidity

namespace OriginBound
open CommonOnly Pressure Crossing
set_option autoImplicit false
set_option maxHeartbeats 2500000
variable {X Y : Type}
def view (A B : X → X) (c : X → Y) (x : X) (w : W) :=
  c (w.foldl (fun y b => if b then B y else A y) x)

-- This works for arbitrary observable values, including probabilities.
theorem twoOrigins (A B : X → X) (c : X → Y)
    (sync : ∀ p q, A p=B q → c p=c q) (x u v : X)
    (left : A (A u)=x) (right : B (B (B (B v)))=A (A x))
    (du : D (view A B c u)) (dv : D (view A B c v)) : c (A x)=c (B x) := by
  have j : view A B c u [false,false,true] =
      view A B c u [false,false,false,false,true,true,true] :=
    now (same du (by decide +kernel))
  change c (B (A (A u))) = c (B (B (B (A (A (A (A u))))))) at j
  rw [left] at j
  have k : view A B c v [true,true,true] =
      view A B c v [true,true,true,true,true,true,true] :=
    now (same dv (by decide +kernel))
  change c (B (B (B v))) = c (B (B (B (B (B (B (B v))))))) at k
  rw [right] at k
  exact (sync (A x) (B (B (B v))) right.symm).trans (k.trans j.symm)

theorem defect (U : Bool → X ≃ X) (c : X → Bool)
    (h : Function.Bijective (Router.act U c)) (x : X) (split : c (U false x)≠c (U true x)) :
    ∃ y, ¬ D (view (U false) (U true) c y) := by
  by_contra d
  have law (y : X) : D (view (U false) (U true) c y) :=
    Classical.byContradiction fun e => d ⟨y,e⟩
  have sync (p q : X) (a : U false p=U true q) : c p=c q :=
    (Router.previous U c h p false).symm.trans
       ((congrArg (Router.back U c) a).trans (Router.previous U c h q true))
  let u := (U false).symm ((U false).symm x)
  let g := (U true).symm
  let v := g (g (g (g (U false (U false x)))))
  exact split (twoOrigins (U false) (U true) c sync x u v (by simp [u]) (by simp [v,g])
    (law u) (law v))

theorem forced {V : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    {s : Sensor} {n : ℕ} (g : Feedback.Gate V s (2*n))
    (d : D s) (a : Split s) (budget : Module.finrank ℂ V < Nat.fib (n+2)) :
    Live s [] ∧ (∀ w : W, 4≤w.length → ¬ Live s w) ∧
    (∀ w : W, ¬Internal.remains s w 4) ∧
    (∀ u : W, Boundary.Earlier s u → u.length≤3) := by
  have z (w : W) (k : 4≤w.length) := Feedback.extinction g d n le_rfl budget k
  exact ⟨Pressure.begin a,z,Internal.deadline z,fun _ p => Internal.past d a (z e (by decide)) p⟩
end OriginBound
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms OriginBound.twoOrigins
#print axioms OriginBound.defect
#print axioms OriginBound.forced
