import Init
namespace Generated
abbrev W := Fin 8
def D (i j : W) : Bool := (i.val / 4 == j.val / 4) != (i.val % 4 == j.val % 4)
def J (i : W) : W := ⟨(i.val+4)%8, Nat.mod_lt _ (by decide)⟩
def diff (u v : W → Bool) (t : W) := xor (u t) (v t)
theorem ninth : ∀ x t : W, diff (D x) (D (J x)) t = true := by decide
theorem outside : ∀ x : W, D x x = false := by decide
def code (u v w : W) : Bool × Bool :=
  (diff (D u) (D v) w, !((List.finRange 8).all (diff (D u) (D v))))
def shift (s : Bool × Bool) := (s.2, xor s.1 s.2)
set_option maxHeartbeats 2500000
theorem collapse : ∀ a b t : W, diff (diff (D a) (D (J a))) (D b) t = D (J b) t := by decide
theorem three : ∀ a b : W, a ≠ b → J a ≠ b → D a b = true →
    code a (J a) b = (true,false) ∧
    code a b (J a) = (true,true) ∧
    code (J a) b a = (false,true) := by decide
theorem cycle : shift (true,false) = (false,true) ∧
    shift (false,true) = (true,true) ∧ shift (true,true) = (true,false) := by decide
#print axioms ninth
#print axioms outside
#print axioms collapse
#print axioms three
#print axioms cycle
end Generated
namespace Generated
abbrev R := {p : Bool × Bool // p ≠ (false,false)}
def ten : R := ⟨(true,false), by decide⟩
def one : R := ⟨(false,true), by decide⟩
def both : R := ⟨(true,true), by decide⟩
theorem handoff (f : R → R) (carry : ∀ p, (f p).val.1 = p.val.2)
    (moves : ∀ p, f p ≠ p) (inj : ∀ p q, f p = f q → p = q) :
    ∀ p, (f p).val = shift p.val := by
  have cases3 : ∀ p : R, p = ten ∨ p = one ∨ p = both := by
    rintro ⟨⟨a,b⟩,h⟩
    cases a <;> cases b <;> first | contradiction | decide +revert
  have t : f ten = one := by
    have h := carry ten
    rcases cases3 (f ten) with e|e|e
    · exact False.elim (moves ten e)
    · exact e
    · rw [e] at h; contradiction
  have b : f both = ten := by
    have h := carry both
    rcases cases3 (f both) with e|e|e
    · exact e
    · rw [e] at h; contradiction
    · exact False.elim (moves both e)
  have o : f one = both := by
    rcases cases3 (f one) with e|e|e
    · exact False.elim ((by decide : one ≠ both) (inj _ _ (e.trans b.symm)))
    · exact False.elim (moves one e)
    · exact e
  intro p
  rcases cases3 p with e|e|e <;> rw [e] <;> simp only [t,b,o] <;> rfl
#print axioms handoff
end Generated
