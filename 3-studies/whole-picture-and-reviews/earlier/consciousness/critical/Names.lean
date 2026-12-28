import Critical

/-! The all-positive name table. On the original binary words, a single
turn replaces the selected coefficient by the parity of the whole word. -/
noncomputable section
set_option autoImplicit false
namespace Names
open Otherness.Return
variable {ι : Type} [Fintype ι] [DecidableEq ι]

def total (x : ι → F) : F := ∑ i, x i
def unit (i : ι) : ι → F := fun k => if k = i then 1 else 0
def blind (D : ι) : ι → F := fun k => 1 + unit D k
def test (q x : ι → F) := total q * total x + ∑ k, q k * x k
def act (i : ι) (x : ι → F) : ι → F := x + test (unit i) x • unit i

theorem single (i : ι) (x : ι → F) : test (unit i) x = total x + x i := by
  simp [test,unit,total]

theorem table (i k : ι) : test (unit i) (unit k) = if i = k then 0 else 1 := by
  rw [single]
  by_cases h : i = k
  · subst i
    simp [total,unit,double]
  · simp [total,unit,h]

theorem test_blind (even : Even (Fintype.card ι)) (D : ι) (x : ι → F) :
    test (blind D) x = x D := by
  have z : (Fintype.card ι : F) = 0 := by
    obtain ⟨r,hr⟩ := even
    rw [hr,Nat.cast_add,double]
  have p : total (blind D) = 1 := by
    simp [total,blind,unit,Finset.sum_add_distrib,z]
  rw [test,p,one_mul]
  have s : (∑ k, blind D k * x k) = total x + x D := by
    simp [blind,unit,add_mul,total,Finset.sum_add_distrib]
  rw [s,← add_assoc,double,zero_add]

theorem selected (i : ι) (x : ι → F) : act i x i = total x := by
  simp only [act,Pi.add_apply,Pi.smul_apply,smul_eq_mul,single]
  rw [show unit i i = 1 by simp [unit],mul_one,add_left_comm,double,add_zero]

theorem after (i : ι) (x : ι → F) : total (act i x) = x i := by
  have h : total (act i x) = total x + test (unit i) x := by
    simp [total,act,Finset.sum_add_distrib,unit]
  rw [h,single,← add_assoc,double,zero_add]

theorem route (even : Even (Fintype.card ι)) (D i : ι) (x : ι → F) :
    test (blind D) (act D (act i x)) = x i := by
  rw [test_blind even,selected,after]

theorem needs_all (even : Even (Fintype.card ι)) (D : ι) {M : Type}
    (m : (ι → F) → M)
    (ok : ∀ x y, m x = m y → ∀ i, test (blind D) (act D (act i x)) =
                                      test (blind D) (act D (act i y))) :
    Function.Injective m := by
  intro x y e
  funext i
  simpa only [route even] using ok x y e i

#print axioms single
#print axioms table
#print axioms test_blind
#print axioms selected
#print axioms after
#print axioms route
#print axioms needs_all
end Names
