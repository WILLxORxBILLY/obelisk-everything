import ForceDictionary
open ObeliskFundamental ObeliskDictionary
namespace Reading

-- Count leaf occurrences with a positive answer at every node along
-- their path. Equal occurrences in two branches are counted separately.
variable {U : Type} (q : U → Bool)
def paths : Term U → Nat
  | .atom a => (q a).toNat
  | .other s t => if evalAt q (.other s t) then paths s + paths t else 0

theorem one_path (t : Term U) : paths q t = (evalAt q t).toNat := by
  induction t with
  | atom _ => rfl
  | other s t a b =>
    rw [paths,a,b,evalAt]
    cases evalAt q s <;> cases evalAt q t <;> rfl

-- Include paid change and explicitly separate supplied positive constants.
variable {k : Nat}
def inputs : Formula k → List (Fin k)
  | .bit _ => []
  | .read i => [i]
  | .other a b | .change a b => inputs a ++ inputs b
def hasOne : Formula k → Bool
  | .bit b => b
  | .read _ => false
  | .other a b | .change a b => hasOne a || hasOne b

theorem needs_input (v : Fin k → Bool) (f : Formula k) (c : hasOne f = false)
    (e : f.eval v = true) : ∃ i ∈ inputs f, v i = true := by
  induction f with
  | bit b => exact Bool.noConfusion (c.symm.trans e)
  | read i => exact ⟨i,List.mem_singleton.mpr rfl,e⟩
  | other a b ia ib | change a b ia ib =>
    simp only [hasOne,Bool.or_eq_false_iff] at c
    have hit : a.eval v = true ∨ b.eval v = true := by
      simp only [Formula.eval] at e
      cases x : a.eval v <;> cases y : b.eval v <;> simp_all
    rcases hit with g|g
    · obtain ⟨i,m,h⟩ := ia c.1 g
      exact ⟨i,List.mem_append.mpr (.inl m),h⟩
    · obtain ⟨i,m,h⟩ := ib c.2 g
      exact ⟨i,List.mem_append.mpr (.inr m),h⟩

theorem both (v : Fin k → Bool) (f g : Formula k) :
    (Formula.change f g).eval v = true ↔ f.eval v = true ∧ g.eval v = true := by
  simp [Formula.eval]
end Reading
#print axioms Reading.one_path
#print axioms Reading.needs_input
#print axioms Reading.both
