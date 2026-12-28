import Transvection
set_option autoImplicit false
namespace Fixed
open Otherness.Return

inductive Move | idle | swap | left | right | forward | backward
  deriving DecidableEq
open Move
abbrev Code := Bool × Bool
def act (m : Move) (p : Code) : Code :=
  let a := p.1
  let b := p.2
  match m with
  | idle => (a,b)
  | swap => (b,a)
  | left => (a ^^ b,b)
  | right => (a,a ^^ b)
  | forward => (a ^^ b,a)
  | backward => (b,a ^^ b)

abbrev shared (m n : Move) :=
  ∃ p : Code, p ≠ (false,false) ∧ act m p = p ∧ act n p = p

theorem boundary : ∀ m n : Move, m ≠ n → (shared m n ↔
    (m = idle ∧ (n = left ∨ n = right ∨ n = swap)) ∨
    (n = idle ∧ (m = left ∨ m = right ∨ m = swap))) := by
  intro m n
  cases m <;> cases n <;> decide +kernel

theorem escape : ∀ m n : Move, m ≠ n → shared m n →
    (∀ p : Code, (act m p).1 = p.1 ∧ (act n p).1 = p.1) ∨
    (∀ p : Code, (act m p).2 = p.2 ∧ (act n p).2 = p.2) ∨
    ((m = idle ∧ n = swap) ∨ (n = idle ∧ m = swap)) := by
  intro m n
  cases m <;> cases n <;> decide +kernel

noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V}

def out (B : LinearMap.BilinForm F V) (r x y : V) :=
  if B x r = B y r then x else y

def route (B : LinearMap.BilinForm F V) (r : V) (s : V × V) :=
  (out B r s.1 s.2, out B r s.2 s.1)

theorem form (r x y : V) :
    route B r (x,y) = if B x r = B y r then (x,y) else (y,x) := by
  by_cases e : B x r = B y r
  · simp [route,out,e]
  · simp [route,out,e,Ne.symm e]

theorem retained (r x y : V) :
    (route B r (x,y)).1 + (route B r (x,y)).2 = x+y ∧
    route B r (route B r (x,y)) = (x,y) := by
  rw [form]
  split
  · rename_i e
    rw [form,ite_eq_left e]
    exact ⟨rfl,rfl⟩
  · rename_i e
    rw [form,ite_eq_right (Ne.symm e)]
    exact ⟨add_comm _ _,rfl⟩

theorem essential (a : B.IsAlt) {x y : V} (h : B x y = 1) :
    B x (x+y) = 1 ∧ B (x+y) x = 1 ∧ B y x = 1 ∧
    out B y x y ≠ out B y x (x+y) ∧
    out B y y x ≠ out B y (x+y) x := by
  have u : B x (x+y) = 1 := by rw [map_add,a.self_eq_zero,zero_add,h]
  have v := (Otherness.Return.symm a (x+y) x).trans u
  have k := (Otherness.Return.symm a y x).trans h
  have j : B (x+y) y = 1 := by rw [map_add,LinearMap.add_apply,h,a.self_eq_zero,add_zero]
  refine ⟨u,v,k,?_,?_⟩
  · unfold out
    rw [j,h,a.self_eq_zero,ite_eq_right one_ne_zero,ite_eq_left rfl]
    exact (edge_nonzero a h).2.2.symm
  · unfold out
    rw [j,h,a.self_eq_zero,ite_eq_right zero_ne_one,ite_eq_left rfl]
    exact (edge_nonzero a u).2.2

theorem sumLock (a : B.IsAlt) (L : V → V → V → V)
    (natural : ∀ q r x y, L (turn B q r) (turn B q x) (turn B q y) = turn B q (L r x y))
    {x y : V} (h : B x y = 1)
    (ne : L (x+y) x y ≠ L (x+y) y x) :
    L (x+y) x y + L (x+y) y x = x+y ∧
    B (L (x+y) x y) (x+y) = 1 ∧ B (L (x+y) y x) (x+y) = 1 := by
  have hx : B x (x+y) = 1 := by rw [map_add,a.self_eq_zero,zero_add,h]
  have hy : B y (x+y) = 1 := by
    rw [map_add,Otherness.Return.symm a y x,h,a.self_eq_zero,add_zero]
  have ex : x+(x+y) = y := by rw [←add_assoc,double,zero_add]
  have ey : y+(x+y) = x := by rw [add_comm x y,←add_assoc,double,zero_add]
  have k := natural (x+y) (x+y) x y
  rw [Otherness.Return.self a,hit hx,hit hy,ex,ey] at k
  rcases binary (B (L (x+y) x y) (x+y)) with u|u
  · rw [miss u] at k
    exact (ne k.symm).elim
  rw [hit u] at k
  refine ⟨?_,u,?_⟩
  · rw [k,←add_assoc,double,zero_add]
  · rw [k, map_add B (L (x+y) x y) (x+y),LinearMap.add_apply,u,a.self_eq_zero,add_zero]

#print axioms sumLock
#print axioms boundary
#print axioms escape
#print axioms retained
#print axioms essential
end
end Fixed
