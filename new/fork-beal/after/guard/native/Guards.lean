import Init
set_option autoImplicit false
namespace GuardWitness

def hit (a b c d z : Bool) := (a && c) ^^ (b && d) ^^ z
def first (a b z : Bool) := !a && !b && z
def only (a b c d z : Bool) := first a b z && !c && !d
def rule (a b c d : Bool) := !((a && c) ^^ (b && d))

theorem uniqueZ (a b c d z : Bool) :
    hit a b c d z = true ↔ z = rule a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases z <;> decide

theorem sound (a b c d z : Bool) (h : first a b z = true) :
    hit a b c d z = true := by
  simp [first] at h
  rcases h with ⟨⟨rfl,rfl⟩,rfl⟩
  rfl

theorem singleton (a b c d z : Bool) :
    only a b c d z = true ↔
    (a,b,c,d,z) = (false,false,false,false,true) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases z <;> decide

theorem complete (a b c d z : Bool) :
    hit a b c d z =
      (first a b z ^^ (!a && b && (z ^^ d)) ^^
       (a && !b && (z ^^ c)) ^^ (a && b && (z ^^ (c ^^ d)))) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases z <;> rfl

theorem missed :
    ∃ a b c d z, hit a b c d z = true ∧ first a b z = false :=
  ⟨true,false,true,false,false,rfl,rfl⟩

theorem support {X : Type} (P G : X → Prop) (h : ∀ x, G x → P x) :
    (∃ x, G x) → ∃ x, P x := by
  rintro ⟨x,hx⟩
  exact ⟨x,h x hx⟩

#print axioms uniqueZ
#print axioms sound
#print axioms singleton
#print axioms complete
#print axioms missed
#print axioms support
end GuardWitness
