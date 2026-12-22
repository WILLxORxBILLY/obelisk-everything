import Answers
set_option autoImplicit false
noncomputable section
namespace Otherness.Reuse
open Otherness.Return Otherness.Invariant
variable {V M : Type} [AddCommGroup V] [Module Return.F V]
  {B : LinearMap.BilinForm Return.F V}

/-- y = current charge, r = report. The previous charge was y+r. -/
def Preserves (B : LinearMap.BilinForm Return.F V) (m : V → M) :=
  ∀ y r s, B y r = 1 → B y s = 1 → m r = m s → r = s

def Legal (B : LinearMap.BilinForm Return.F V) (out : V → Option V) :=
  ∀ y r z, B y r = 1 → out r = some z → B y z = 1

def SameStop (B : LinearMap.BilinForm Return.F V) (out : V → Option V) :=
  ∀ q r, out r = none → out (turn B q r) = none

variable (a : B.IsAlt) (nd : B.Nondegenerate) {out : V → Option V}
include a nd

theorem cut (m : V → M) :
    Preserves B m ↔ ∀ r s, r ≠ 0 → s ≠ 0 → m r = m s → r = s := by
  constructor
  · intro h r s nr ns e
    obtain ⟨y,u,v⟩ := Separation.common a nd nr ns
    exact h y r s ((Otherness.Return.symm a y r).trans u) v e
  · intro h y r s u v e
    exact h _ _ (edge_nonzero a u).2.1 (edge_nonzero a v).2.1 e

theorem decoder (m : V → M) : Preserves B m ↔
    recovers (fun r : {x : V // x ≠ 0} => m r.val) (fun r => r.val) := by
  rw [cut a nd,fibres]
  exact ⟨fun h r s => h _ _ r.property s.property,
    fun h r s nr ns => h ⟨r,nr⟩ ⟨s,ns⟩⟩

theorem onlyChoice (valid : Legal B out) {r z : V} (nr : r ≠ 0)
    (e : out r = some z) : z = r := by
  by_contra ne
  obtain ⟨y,u,v⟩ := Branch.separate a nd nr ne
  exact zero_ne_one (u.symm.trans ((Otherness.Return.symm a z y).trans
    (valid y r z ((Otherness.Return.symm a y r).trans v) e)))

theorem alternatives (valid : Legal B out) (r : V) (nr : r ≠ 0) :
    out r = none ∨ out r = some r := by
  cases e : out r with
  | none => exact Or.inl rfl
  | some z => exact Or.inr (congrArg some (onlyChoice a nd valid nr e))

theorem stopLimit (keep : Preserves B out) {r s : V} (nr : r ≠ 0) (ns : s ≠ 0)
    (hr : out r = none) (hs : out s = none) : r = s :=
  (cut a nd out).mp keep r s nr ns (hr.trans hs.symm)

theorem forced (valid : Legal B out) (keep : Preserves B out)
    (anon : SameStop B out) (r : V) (nr : r ≠ 0) : out r = some r := by
  rcases alternatives a nd valid r nr with h | h
  · obtain ⟨y,k,_⟩ := Separation.common a nd nr nr
    have ny := (edge_nonzero a k).2.1
    obtain ⟨p,q,e⟩ := Separation.transitive a nd nr ny
    have hy := anon q _ (anon p _ h)
    rw [e] at hy
    exact ((edge_nonzero a k).2.2 (stopLimit a nd keep nr ny h hy)).elim
  · exact h

theorem cycle (valid : Legal B out) (keep : Preserves B out)
    (anon : SameStop B out) {x y : V} (h : B x y = 1) :
    out (x+y) = some (x+y) ∧ B y (x+y) = 1 ∧ out (y+(x+y)) = some x ∧
    B (x+y) x = 1 ∧ out ((x+y)+x) = some y := by
  obtain ⟨nx,ny,ne⟩ := edge_nonzero a h
  have eq := forced a nd valid keep anon
  have k := (Otherness.Return.symm a y x).trans h
  refine ⟨eq _ (mt sum_zero.mp ne),?_,?_,?_,?_⟩
  · rw [map_add,k,a.self_eq_zero,add_zero]
  · rw [add_comm y (x+y),add_assoc,double,add_zero,eq _ nx]
  · rw [map_add,LinearMap.add_apply,a.self_eq_zero,k,zero_add]
  · rw [add_comm x y,add_assoc,double,add_zero,eq _ ny]

omit a nd in
theorem archive (task : V × V → M) :
    recovers (fun p : V × V => (p.2,p.1+p.2)) task ∧
    Legal B (fun _ => none) ∧ SameStop B (fun _ => none) := by
  refine ⟨(fibres _ _).mpr ?_,fun _ _ _ _ e => by contradiction,fun _ _ _ => rfl⟩
  rintro ⟨x,y⟩ ⟨u,v⟩ e
  change (y,x+y) = (v,u+v) at e
  obtain ⟨rfl,k⟩ := Prod.mk.inj e
  rw [add_right_cancel k]
end Otherness.Reuse
