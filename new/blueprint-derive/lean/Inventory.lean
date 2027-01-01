/- A count-constrained completion problem. An answer is a suffix with its
   predicted final bit. The caller supplies the legality test and charge shift.
   No scheduler, selection function or alphabet ordering is in the lower bound. -/
namespace Inventory
variable {X I W R : Type}
variable (n : X → I → Nat) (quota : I → Nat) (rest : W → I → Nat)
variable (legal : (I → Nat) → W → Prop)
variable (phase : X → Bool) (shift : (I → Nat) → W → Bool)
def fits (x : X) (z : W × Bool) :=
  (∀ i, n x i + rest z.1 i = quota i) ∧ legal (n x) z.1 ∧
  z.2 = (phase x ^^ shift (n x) z.1)

theorem common {x y : X} {z : W × Bool}
    (a : fits n quota rest legal phase shift x z)
    (b : fits n quota rest legal phase shift y z) :
    n x = n y ∧ phase x = phase y := by
  have e : n x = n y := funext fun i => Nat.add_right_cancel ((a.1 i).trans (b.1 i).symm)
  have f := a.2.2.symm.trans b.2.2
  rw [e] at f
  refine ⟨e, ?_⟩
  cases h : shift (n y) z.1 <;> simp [h] at f <;> exact f

theorem same {x y : X} (e : n x = n y) (p : phase x = phase y) :
    ∀ z, fits n quota rest legal phase shift x z ↔
         fits n quota rest legal phase shift y z := by
  intro z
  unfold fits
  rw [e,p]

theorem oneCompletion (code : X → R) (reply : R → W × Bool)
    (ok : ∀ x, fits n quota rest legal phase shift x (reply (code x)))
    {x y : X} (h : code x = code y) :
    ∀ z, fits n quota rest legal phase shift x z ↔
         fits n quota rest legal phase shift y z := by
  have a := ok x
  rw [h] at a
  obtain ⟨e,p⟩ := common n quota rest legal phase shift a (ok y)
  exact same n quota rest legal phase shift e p

theorem concatenate (p q r c d e : Bool) :
    (((p ^^ q) ^^ c) ^^ r) ^^ (d ^^ e) =
    (p ^^ ((q ^^ r) ^^ e)) ^^ (c ^^ d) := by
  cases p <;> cases q <;> cases r <;> cases c <;> cases d <;> cases e <;> rfl
end Inventory
#print axioms Inventory.common
#print axioms Inventory.same
#print axioms Inventory.oneCompletion
#print axioms Inventory.concatenate
