import Signs

namespace Passage.Count
open ForkBeal Promise Promise.Cap Fintype
set_option autoImplicit false
variable {w k : Nat}

def keep (w k : Nat) : Fin w → Wire (Word (w+k)) :=
  fun i x => x (i.castAdd k)

theorem projection_free (w k : Nat) :
    Can (inputs (List.ofFn fun i : Fin (w+k) => fun x : Word (w+k) => x i))
      0 (keep w k) := by
  exact .done (fun i => .raw (List.mem_ofFn.mpr ⟨i.castAdd k,rfl⟩))

/-- One bit above n minus the answer width. No table can work. -/
theorem impossible (f : Word (w+k) → Alphabet k) :
    ¬Full (record (keep w k)) f := by
  rintro ⟨r,h⟩
  choose x hx hy using h
  let u : Alphabet k → Word k := fun y j => x y (j.natAdd w)
  have inj : Function.Injective u := by
    intro y z eq
    have same : x y = x z := by
      funext j
      refine Fin.addCases (motive:=fun i => x y i = x z i) ?_ ?_ j
      · exact fun i => congrFun ((hx y).trans (hx z).symm) i
      · exact fun i => congrFun eq i
    exact (hy y).symm.trans ((congrArg f same).trans (hy z))
  have le := card_le_of_injective _ inj
  rw [fits,card_fun,card_fin,card_bool] at le
  exact (Nat.not_lt_of_ge le) (Nat.pow_lt_pow_right (by decide) (Nat.lt_succ_self _))

#print axioms projection_free
#print axioms impossible
end Passage.Count
