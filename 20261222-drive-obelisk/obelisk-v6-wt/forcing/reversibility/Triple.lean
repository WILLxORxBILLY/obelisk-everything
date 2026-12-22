import Axiom

/-! Every register is updated by the exchange anchored at the other two.
All three answers use the original inputs. This complete feedback rule
is its own inverse, including triples with a repeated port. -/
namespace Obelisk.Reversibility.Triple
open Obelisk.One Function
noncomputable section

variable {P : Type} {H : Op P}

def together (H : Op P) (v : P × P × P) :=
  (s H v.2.1 v.2.2 v.1, s H v.1 v.2.2 v.2.1, s H v.1 v.2.1 v.2.2)

variable (h : Axiom H) (room : Room P)
include h room

theorem fixed_iff (a b c : P) :
    together H (a,b,c) = (a,b,c) ↔ a = b ∨ a = c ∨ b = c := by
  have k := (axiom_iff H).mp h
  have left (u v : P) : s H u v u = u := by
    by_cases uv : u = v
    · simp [uv]
    exact k.anchor room u v uv
  have right (u v : P) : s H u v v = v := (k.sym _ _ _).trans (left _ _)
  constructor
  · intro eq
    by_cases bc : b = c
    · exact .inr (.inr bc)
    exact ((k.fixed room b c bc a).mp (congrArg Prod.fst eq)).imp_right Or.inl
  · rintro (rfl|rfl|rfl) <;> simp [together,left,right]

/-- If d is the first answer, the exchange anchored at a,d swaps b,c.
Transport therefore swaps the other two answers. Reciprocity recovers a. -/
theorem recover (a b c : P) :
    s H (s H a c b) (s H a b c) (s H b c a) = a := by
  by_cases dup : a = b ∨ a = c ∨ b = c
  · have eq := (fixed_iff h room a b c).mpr dup
    exact congrArg Prod.fst ((congrArg (together H) eq).trans eq)
  obtain ⟨ab,ac,bc⟩ : a ≠ b ∧ a ≠ c ∧ b ≠ c := by simpa [not_or] using dup
  have k := (axiom_iff H).mp h
  obtain ⟨_,_,da,_,swap,back,_⟩ := h.fourth b c a bc ab.symm ac.symm
  have ne := (h.fourth a c b ac ab bc.symm).2.2.2.2.2.2
  have hit : s H a (s H b c a) (s H a c b) = s H a b c := by
    rw [k.carry,k.anchor room _ _ da.symm,back,swap]
  have give : s H (s H a c b) (s H a b c) a = s H b c a :=
    (k.exchange room).reciprocal da.symm ne hit
  rw [← give,k.twice]

theorem undo : Involutive (together H) := by
  rintro ⟨a,b,c⟩
  have k := (axiom_iff H).mp h
  have second := recover h room b a c
  have third := recover h room c a b
  rw [k.sym b a c] at second
  rw [k.sym c b a,k.sym c a b] at third
  exact Prod.ext (recover h room a b c) (Prod.ext second third)

omit room in
theorem distinct {a b c : P} (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let v := together H (a,b,c)
    v.1 ≠ v.2.1 ∧ v.1 ≠ v.2.2 ∧ v.2.1 ≠ v.2.2 := by
  have k := (axiom_iff H).mp h
  have first := (h.fourth c b a bc.symm ac.symm ab.symm).2.2.2.2.2.2
  have second := (h.fourth b c a bc ab.symm ac.symm).2.2.2.2.2.2
  rw [k.sym c b a,k.sym c a b] at first
  rw [k.sym b a c] at second
  exact ⟨first,second,(h.fourth a c b ac ab bc.symm).2.2.2.2.2.2⟩

end
end Obelisk.Reversibility.Triple
#print axioms Obelisk.Reversibility.Triple.fixed_iff
#print axioms Obelisk.Reversibility.Triple.recover
#print axioms Obelisk.Reversibility.Triple.undo
#print axioms Obelisk.Reversibility.Triple.distinct
