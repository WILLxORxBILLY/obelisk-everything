import CoupledPrivilege

/-! One fixed semidirect machine admits both quotients. It needs no
additional history bit in either experiment. The quaternion return
machine gives two further controls with the same boundary letters. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Privilege
open Return Joint Auxiliary
set_option maxHeartbeats 10000000
set_option maxRecDepth 6000

namespace Rival
open Control
local instance allX (p : X → Prop) [DecidablePred p] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ i j, p (i,j)) ⟨fun h x => h x.1 x.2, fun h i j => h (i,j)⟩

def op (i : Key) := if i = 0 then WithoutRenaming.A else
  if i = 1 then WithoutRenaming.B else WithoutRenaming.C
def value : Path → W
  | [] => WithoutRenaming.e
  | i::w => WithoutRenaming.mul (op i) (value w)

theorem eval (x : X) (w : Path) :
    pack (Joint.actual machine x w) = WithoutRenaming.mul (value w) (pack x) := by
  induction w with
  | nil => exact (WithoutRenaming.group.2 _).1.symm
  | cons i w ih =>
    have e : ∀ i y, pack (step machine i y) = WithoutRenaming.mul (op i) (pack y) :=
      by decide +kernel
    change pack (step machine i (Joint.actual machine x w)) = _
    rw [e,ih,value,WithoutRenaming.group.1]

theorem uniform_control : Uniform machine := by
  have cancel : ∀ (a b c : W), WithoutRenaming.mul a c = WithoutRenaming.mul b c → a = b :=
    by decide +kernel
  have injPack : ∀ a b, pack a = pack b → a = b := by decide +kernel
  intro u v x h y
  have e := congrArg pack h
  rw [eval,eval] at e
  apply injPack
  rw [eval,eval,cancel _ _ _ e]

theorem onlyA (x : X) :
    Pass machine x 0 1 2 ∧ ¬ Pass machine x 1 0 2 ∧ ¬ Pass machine x 2 0 1 := by
  simp only [Pass,decode,Origin]
  revert x; decide +kernel

def projectW (t : Bool) (w : W) : E :=
  ⟨(w.1.val + (if t then 2*(w.2.val/2) else 0))%4 + 4*(w.2.val%2),by omega⟩

theorem both (t : Bool) (w : Path) :
    projectW t (value w) = away t (wired false) w := by
  induction w with
  | nil => cases t <;> rfl
  | cons i w ih =>
    rw [value,away,← ih]
    exact (by decide +kernel : ∀ t i y,
      projectW t (WithoutRenaming.mul (op i) y) =
        prod t (wired false i) (projectW t y)) _ _ _

theorem descends {c : Kit} {t : Bool} (p : Models c t (wired false)) (x : X) :
    Sufficient machine x c := by
  intro u v e
  have h := congrArg pack (uniform_control u v x e (0,0))
  have zero : pack (0,0) = WithoutRenaming.e := by decide
  rw [eval,eval,zero,(WithoutRenaming.group.2 _).2.1,(WithoutRenaming.group.2 _).2.1] at h
  rw [p,← both,← both,h]

#print axioms uniform_control
#print axioms onlyA
#print axioms both
#print axioms descends
end Rival

theorem wired_orders {c : Kit} {t : Bool} (p : Models c t (wired false)) :
    allOrders c ∧ (persists c 0 ∧ (persists c 1 ↔ t = true) ∧ (persists c 2 ↔ t = true)) := by
  simp only [allOrders,splitOrder,persists,p _ _]
  cases t <;> decide +kernel

theorem wired_kits :
    ∃ A B c e, Decorates zero tt 0 0 A ∧ Decorates twist tt 0 0 B ∧
      Table A D ∧ Table B H ∧ Legal A c ∧ Legal B e ∧
      Models c false (wired false) ∧ Models e true (wired false) := by
  obtain ⟨_,A,h,f,_⟩ := Two.independent
  obtain ⟨⟨B,g⟩,q⟩ := end_iff twist controls.2.1 tt (by unfold Central; decide) (by decide) 0 0
  have tw := (q B g).2.1.mpr ((cases_bulk twist controls.2.1).resolve_left
    (fun l => controls.2.2 ((to_zero twist).mp l)))
  obtain ⟨c,l,p⟩ := (realizations (t := false) f).2 (wired false)
  obtain ⟨e,n,r⟩ := (realizations (t := true) tw).2 (wired false)
  exact ⟨A,B,c,e,h,g,f,tw,l,n,p,r⟩

theorem reuse_test {m : Machine} (ok : m.Test) (x : X) : Reuse m x :=
  reusable (m := m) (fun u v y e z => (same m ok z u v).mpr ((same m ok y u v).mp e)) x

theorem matrix :
    ∃ A B c e, Decorates zero tt 0 0 A ∧ Decorates twist tt 0 0 B ∧
      Legal A c ∧ Legal B e ∧ allOrders c ∧ allOrders e ∧
      LoneRepeat c ∧ EveryRepeat e ∧
      ∀ x, Reuse Control.machine x ∧ Lone Control.machine x ∧
        Sufficient Control.machine x c ∧ Sufficient Control.machine x e ∧
        Aligned Control.machine x c ∧
        Reuse example16 x ∧ Three example16 x ∧
        ¬ Sufficient example16 x c ∧ Least example16 x c 32 ∧ Sufficient example16 x e := by
  obtain ⟨A,B,c,e,h,g,_,_,l,n,p,q⟩ := wired_kits
  obtain ⟨a,z,u,v⟩ := wired_orders p
  obtain ⟨b,r,j,k⟩ := wired_orders q
  have lone : LoneRepeat c := Or.inl ⟨z,fun y => Bool.false_ne_true (u.mp y),
    fun y => Bool.false_ne_true (v.mp y)⟩
  have full : EveryRepeat e := ⟨r,j.mpr rfl,k.mpr rfl⟩
  refine ⟨A,B,c,e,h,g,l,n,a,b,lone,full,fun x => ?_⟩
  have reuse := reusable Rival.uniform_control x
  have s := Rival.descends p x
  have bad := (dichotomy p a).2.1.mp lone
  have d := sharp zero controls.1 tt (by unfold Central; decide) (by decide)
    0 0 h realized x l (detects a)
  refine ⟨reuse,.inl (Rival.onlyA x),s,Rival.descends q x,(locked reuse p a s lone).2,
    reuse_test realized x,three_of_test realized x,
    fun y => bad ((sufficient_iff p (detects a) realized x).mp y),?_,
    (sufficient_iff q (detects b) realized x).mpr ((dichotomy q b).1.mp full)⟩
  exact d.elim (fun y => False.elim (bad y.2.1)) (fun y => y.2.2.2)

#print axioms wired_orders
#print axioms wired_kits
#print axioms reuse_test
#print axioms matrix
end TwistStudy.Memory.Privilege
