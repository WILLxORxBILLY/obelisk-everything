import Public
namespace R45

def clock24 : Equiv.Perm (Fin 24) := Equiv.addRight 1
def bank24 (u : ℕ) := stream clock24 (fun i => u.testBit i.val)
def left := bank24 102111
def right := bank24 56127

set_option maxRecDepth 4096
set_option maxHeartbeats 1200000

def coupling : Equiv.Perm (Fin 24) where
  toFun := ![1,3,0,8,9,7,4,16,11,2,10,6,12,5,13,14,15,17,18,19,20,21,22,23]
  invFun := ![2,0,9,1,6,13,11,5,3,4,10,8,12,14,15,16,7,17,18,19,20,21,22,23]
  left_inv := by intro i; fin_cases i <;> decide +kernel
  right_inv := by intro i; fin_cases i <;> decide +kernel

theorem joint_match : matchesJoint left right coupling := by
  intro i
  fin_cases i <;> decide +kernel

theorem equal_every_snapshot (f : Bool × Bool × Bool × Bool → ℤ) :
    ∑ i, f (joint left i) = ∑ i, f (joint right i) :=
  any_static left right coupling joint_match f

theorem linked24 (u : ℕ) : overlap clock24 (bank24 u) :=
  stream_overlap clock24 (fun i => u.testBit i.val)

theorem left_ok : both left := by
  have a : overlap clock24 left := linked24 102111
  rw [five_test a]
  unfold pair triple single four
  simp only [tot, Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty]
  decide +kernel

theorem right_defect :
    tot (answer right) = 0 ∧ four right 0 = 8 := by
  unfold four
  simp only [tot, Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty]
  decide +kernel

theorem right_fails : ¬ fair (answer right) (r0 right) (r1 right) := by
  rw [rim_iff]
  have g := right_defect.2
  omega

theorem right_cut : fair (answer right) (q0 right) (q1 right) := by
  have a : overlap clock24 left := linked24 102111
  have b : overlap clock24 right := linked24 56127
  have s : tot (answer left) = tot (answer right) :=
    ((five_test a).mp left_ok).1.trans right_defect.1.symm
  intro i j
  rw [← same_cut a b coupling joint_match s, left_ok.1 i j]

theorem right_vector (a b : Bool) :
    cell (answer right) (r0 right) (r1 right) a b =
      if a = false ∧ b = false then 6 else -2 := by
  have h : overlap clock24 right := linked24 56127
  have g := rim_shape h a b
  rw [right_defect.1,right_defect.2] at g
  split_ifs at * <;> omega

theorem two_centres :
    tot (r0 left) = 0 ∧ tot (r1 left) = 0 ∧ tot (r0 right) = 0 ∧ tot (r1 right) = 0 := by
  have h : overlap clock24 left := linked24 102111
  have g : overlap clock24 right := linked24 56127
  have r : tot (r0 left) = tot (r0 right) :=
    equal_every_snapshot (fun j => sgn j.2.2.1)
  have l : tot (r0 left) = 0 := by
    simp only [tot, Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty]
    decide +kernel
  rw [← rim_equal h, ← rim_equal g, ← r, l]
  simp

end R45

#print axioms R45.joint_match
#print axioms R45.equal_every_snapshot
#print axioms R45.linked24
#print axioms R45.left_ok
#print axioms R45.right_defect
#print axioms R45.right_fails
#print axioms R45.right_cut
#print axioms R45.right_vector
#print axioms R45.two_centres
