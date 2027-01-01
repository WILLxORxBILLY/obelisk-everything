import Barrier
open ObeliskChain ForceDiscovery
namespace DiscoveryCost
variable {X : Type}

/-- A free part L on h, followed by a continuation off h. -/
theorem assemble (t h L u : Wire X)
    (left : ∀ x, L x = (h x && t x))
    (right : ∀ x, h x = false → u x = t x) :
    t = fun x => xor (L x) ((!h x) && u x) := by
  funext x
  rw [left]
  cases e : h x with
  | false => simp [right x e]
  | true => simp

/-- Each yes observation eliminates one selector degree of freedom.
    The remaining directions vanish at the pivot. -/
theorem pivot (f d : Wire X) (p : X) (hp : d p = true) :
    (xor (f p) (d p) = true ↔ f p = false) ∧
    (xor (f p) (f p && d p)) = false := by
  rw [hp]; cases f p <;> decide

/-- A solution with the first answer as a single product cannot
    bypass the cubic obstruction by choosing a different first gate. -/
theorem pair_barrier (V D C : List (Wire X)) (a b t : Wire X)
    (ha : Aff V a) (hb : Aff V b)
    (need : ¬ Aff V (fun x => a x && b x))
    (vd : ∀ v ∈ V ++ [fun x => a x && b x], Aff D v)
    (vv : ∀ v ∈ V ++ [fun x => a x && b x], ∀ w ∈ V ++ [fun x => a x && b x],
      Aff D (ForcedContinuation.mul v w))
    (dc : ∀ v ∈ D, Aff C v)
    (dv : ∀ v ∈ D, ∀ w ∈ V ++ [fun x => a x && b x], Aff C (ForcedContinuation.mul v w))
    (obstruction : ¬ Aff C t) :
    ¬ Build 3 V [fun x => a x && b x,t] := by
  intro sol
  have after := (forced_drop 2 V _ a b ha hb need (raw (by simp))).mp sol
  exact obstruction (ForcedContinuation.two_in_cubic _ D C _ vd vv dc dv after t (by simp))

#print axioms assemble
#print axioms pivot
#print axioms pair_barrier
end DiscoveryCost
