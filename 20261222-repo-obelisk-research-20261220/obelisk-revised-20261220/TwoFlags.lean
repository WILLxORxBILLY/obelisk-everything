import Mathlib.Data.Finset.Card
namespace TwoFlags
structure Bits where
  x : Bool
  y : Bool
  z : Bool
  w : Bool
  t : Bool
deriving DecidableEq
def zero : Bits := ⟨false,false,false,false,false⟩
def pair (u v : Bits) : Bits :=
  ⟨u.x ^^ v.x,u.y ^^ v.y,u.z ^^ v.z,u.w ^^ v.w,u.t ^^ v.t⟩
def aux (u v : Bits) : Bool × Bool :=
  let g := (u.y ^^ v.z) && !(u.x ^^ v.w)
  let h := (g ^^ u.x ^^ u.w) && !(u.t ^^ v.z)
  (g ^^ u.x, h ^^ u.t)
def enc (u v : Bits) := (pair u v,aux u v)
theorem unique (d : Bits) : aux d zero = aux zero d ↔ d = zero := by
  rcases d with ⟨x,y,z,w,t⟩
  cases x <;> cases y <;> cases z <;> cases w <;> cases t <;> decide
theorem left (u : Bits) : pair u zero = u := by
  cases u; simp [pair,zero]
theorem right (u : Bits) : pair zero u = u := by
  cases u; simp [pair,zero]
theorem injective (u v a b : Bits) (h : u = zero ∨ v = zero)
    (h' : a = zero ∨ b = zero) (eq : enc u v = enc a b) : u = a ∧ v = b := by
  rcases h with rfl|rfl <;> rcases h' with rfl|rfl <;>
    simp only [enc,Prod.mk.injEq,left,right] at eq
  · exact ⟨rfl,eq.1⟩
  · obtain ⟨rfl,h⟩ := eq
    have e := (unique _).mp h.symm
    exact ⟨e.symm,e⟩
  · obtain ⟨rfl,h⟩ := eq
    have e := (unique _).mp h
    exact ⟨e,e.symm⟩
  · exact ⟨eq.1,rfl⟩
#print axioms injective
end TwoFlags
