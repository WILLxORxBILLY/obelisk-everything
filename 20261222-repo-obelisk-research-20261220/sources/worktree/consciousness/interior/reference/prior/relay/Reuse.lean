import Arbitrary
import Obelisk.Recovery

namespace Reuse
open Persistent Arbitrary
variable {X : Type} (M : Memory X)
abbrev W := List V
def record (b : X) (w : W) := w.foldl M.write b
def action (w : W) (x : X) := record M x w
def recovers {Y Z : Type} (read : W → Y) (target : W → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x,x,rfl⟩ = target x

-- Every decoder must distinguish all distinct transformations.
theorem separates {Y : Type} (read : W → Y) (h : recovers read (action M)) (u v : W)
    (e : read u = read v) : action M u = action M v :=
  (Obelisk.recovery_iff_constant_on_fibres read (action M)).mp h u v e

-- A summary reusable after arbitrary prefixes can move a blank equality to any state.
theorem shared (b : X) (hb : M.see b = 0) (reuse : recovers (record M b) (action M))
    {f : V → V} (dev : allows M f) (a : V) (x : X) :
    M.write (M.write x a) a = M.write (M.write x (f a)) (f a) := by
  exact congrFun (separates M (record M b) reuse [a,a] [f a,f a] (square M dev b hb a)) x

-- The product need only be correct on attainable histories.
def productOn (b : X) := ∃ mul : X → X → X, ∀ u v : W,
  record M b (u ++ v) = mul (record M b u) (record M b v)

theorem product_iff (b : X) (reach : ∀ x, ∃ w, record M b w = x) :
    productOn M b ↔ recovers (record M b) (action M) := by
  rw [recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨mul,h⟩ u v e
    funext x
    obtain ⟨p,rfl⟩ := reach x
    have z := (h p u).trans ((congrArg (mul (record M b p)) e).trans (h p v).symm)
    simpa only [action,record,List.foldl_append] using z
  · intro h
    let choose := fun x => Classical.choose (reach x)
    refine ⟨fun x y => action M (choose y) x,?_⟩
    intro u v
    have z := congrFun (h (choose (record M b v)) v (Classical.choose_spec (reach _))) (record M b u)
    simpa only [action,record,List.foldl_append] using z.symm

def origin : Pair := (0,0)
def afterA (w : W) := record ring origin (1 :: w)
theorem prefixFailure :
    record ring origin [1,1] = record ring origin [2,2] ∧
    ¬ recovers (record ring origin) afterA := by
  have e : record ring origin [1,1] = record ring origin [2,2] := by decide +kernel
  refine ⟨e,fun h => ?_⟩
  exact (by decide +kernel : afterA [1,1] ≠ afterA [2,2])
    ((Obelisk.recovery_iff_constant_on_fibres (record ring origin) afterA).mp h _ _ e)

theorem noProduct : ¬ productOn ring origin := by
  rintro ⟨m,h⟩
  apply prefixFailure.2
  apply (Obelisk.recovery_iff_constant_on_fibres (record ring origin) afterA).mpr
  intro u v e
  exact (h [1] u).trans ((congrArg (m (record ring origin [1])) e).trans (h [1] v).symm)

#print axioms shared
#print axioms product_iff
#print axioms prefixFailure
#print axioms noProduct
end Reuse
