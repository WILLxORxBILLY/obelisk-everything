import TriangleParity
set_option autoImplicit false
noncomputable section
namespace Otherness.Actuality
open Otherness.Return

abbrev Bits := F × F
abbrev Rec2 (V : Type) := V × Bits
def diag (t : F) : Bits := (t,t)
def hot : Bits := (1,0)
def cold : Bits := (0,1)

variable {V R : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
def merge (B : LinearMap.BilinForm F V) (x y : Rec2 V) : Rec2 V :=
  (x.1+y.1, x.2+y.2+diag (B x.1 y.1))

theorem collapseCharge (B : LinearMap.BilinForm F V) :
    (∀ x y : Rec2 V, (merge B x y).1 = x.1+y.1) ∧
    ¬ Function.Injective (Prod.fst : Rec2 V → V) := by
  refine ⟨fun _ _ => rfl,fun inj => ?_⟩
  have h : (0,hot) = ((0,cold) : Rec2 V) := inj rfl
  exact (by decide : hot ≠ cold) (congrArg Prod.snd h)

theorem mergeAssoc (B : LinearMap.BilinForm F V) (x y z : Rec2 V) :
    merge B (merge B x y) z = merge B x (merge B y z) := by
  rcases x with ⟨x,u,v⟩; rcases y with ⟨y,g,h⟩; rcases z with ⟨z,i,j⟩
  simp only [merge,diag,map_add,LinearMap.add_apply,Prod.mk_add_mk,Prod.mk.injEq]
  exact ⟨by abel,by abel,by abel⟩

theorem discard (a : B.IsAlt) (x y : Rec2 V) (h : x.1 = y.1) :
    merge B x y = (0,x.2+y.2) := by
  simp [merge,h,double,a.self_eq_zero,diag]

theorem cancelRec (a : B.IsAlt) (x : Rec2 V) : merge B x x = 0 := by
  rw [discard a x x rfl,double];rfl

theorem bitTranslate (B : LinearMap.BilinForm F V) (k : Bits) (x : Rec2 V) :
    merge B (0,k) x = (x.1,k+x.2) := by
  simp [merge,diag]

def reusable (B : LinearMap.BilinForm F V) (r : Rec2 V → R) :=
  ∀ x y, r x = r y → ∀ t, r (merge B x t) = r (merge B y t)

theorem kernelTest (a : B.IsAlt) {r : Rec2 V → R} (law : reusable B r)
    (x y : Rec2 V) (h : x.1 = y.1) :
    r x = r y ↔ r (0,x.2+y.2) = r 0 := by
  constructor
  · intro e
    have k := law x y e y
    rwa [discard a x y h,cancelRec a] at k
  · intro e
    have k := law _ _ e y
    rw [bitTranslate,show (0 : Rec2 V) = (0,0) from rfl,bitTranslate,add_assoc,double,add_zero,zero_add] at k
    rw [show (y.1,x.2) = x from Prod.ext h.symm rfl] at k
    exact k

theorem threeTests (a : B.IsAlt) {r : Rec2 V → R} (law : reusable B r)
    (charge : ∀ x y, r x = r y → x.1 = y.1) :
    Function.Injective r ↔ r 0 ≠ r (0,hot) ∧ r 0 ≠ r (0,cold) ∧ r (0,hot) ≠ r (0,cold) := by
  constructor
  · intro inj
    exact ⟨fun e => (by decide : (0 : Bits) ≠ hot) (congrArg Prod.snd (inj e)),
      fun e => (by decide : (0 : Bits) ≠ cold) (congrArg Prod.snd (inj e)),
      fun e => (by decide : hot ≠ cold) (congrArg Prod.snd (inj e))⟩
  · rintro ⟨u,v,w⟩ x y e
    have h := charge x y e
    have k := (kernelTest a law x y h).mp e
    have cases : ∀ t : Bits, t = 0 ∨ t = hot ∨ t = cold ∨ t = hot+cold := by decide +kernel
    rcases cases (x.2+y.2) with b|b|b|b
    · exact Prod.ext h (sum_zero.mp b)
    · rw [b] at k; exact (u k.symm).elim
    · rw [b] at k; exact (v k.symm).elim
    · rw [b] at k
      exact (w ((kernelTest a law (0,hot) (0,cold) rfl).mpr k)).elim

def lengthBit (x : Rec2 V) : V × F := (x.1,x.2.1+x.2.2)

theorem lengthRule (B : LinearMap.BilinForm F V) (x y : Rec2 V) :
    lengthBit (merge B x y) = lengthBit x + lengthBit y := by
  rcases x with ⟨x,u,v⟩; rcases y with ⟨y,g,h⟩
  simp only [lengthBit,merge,diag,Prod.mk_add_mk,Prod.mk.injEq]
  refine ⟨trivial,?_⟩
  generalize B x y = t
  conv => rhs; rw [← add_zero (_ + _),← double t]
  abel
def entry (x : V) : Rec2 V := (x,cold)

theorem triangleRecord (a : B.IsAlt) (x y : V) :
    merge B (merge B (entry x) (entry y)) (entry (x+y)) =
      (0,(B x y,1 + B x y)) := by
  simp only [merge,entry,cold,diag,Prod.mk_add_mk,a.self_eq_zero,double,zero_add,add_zero]
  rw [add_comm (B x y) 1]

theorem sameFuture (B : LinearMap.BilinForm F V) {x y : Rec2 V} (e : x.1 = y.1)
    (z : Rec2 V) (q : V) :
    B (merge B x z).1 q = B (merge B y z).1 q := by
  simp only [merge,e]

theorem lengthFails (B : LinearMap.BilinForm F V) :
    reusable B lengthBit ∧
    lengthBit (0 : Rec2 V) ≠ lengthBit (0,hot) ∧
    lengthBit (0 : Rec2 V) ≠ lengthBit (0,cold) ∧
    lengthBit ((0,hot) : Rec2 V) = lengthBit (0,cold) := by
  refine ⟨fun x y h t => by rw [lengthRule,lengthRule,h],?_,?_,?_⟩ <;>
    simp [lengthBit,hot,cold]

theorem witnessCriterion (o : Bits → Prop) :
    Function.Injective (fun x : Bits => fun t => o (x+t)) ↔
    ∀ d : Bits, d ≠ 0 → ∃ t, o t ≠ o (d+t) := by
  constructor
  · intro inj d nz
    by_contra! same
    exact nz (inj (funext (fun t => by simp [← same t])))
  · intro test x y e
    by_contra h
    obtain ⟨t,k⟩ := test (x+y) (fun eq => h (sum_zero.mp eq))
    have l : x+(x+t) = t := by rw [← add_assoc,double,zero_add]
    have r : y+(x+t) = x+y+t := by abel
    have w : o (x+(x+t)) = o (y+(x+t)) := congrFun e (x+t)
    rw [l,r] at w
    exact k w
end Otherness.Actuality
