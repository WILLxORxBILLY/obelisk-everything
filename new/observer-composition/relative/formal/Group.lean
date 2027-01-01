import Std
set_option autoImplicit false
set_option maxHeartbeats 12000000

namespace Group47

abbrev F := Fin 3
structure Mat where
  a : F
  b : F
  c : F
  d : F
deriving DecidableEq

def mul (u v : Mat) : Mat :=
  ⟨u.a*v.a+u.b*v.c, u.a*v.b+u.b*v.d, u.c*v.a+u.d*v.c, u.c*v.b+u.d*v.d⟩
local infixl:70 " ⋆ " => mul
def eye : Mat := ⟨1,0,0,1⟩
def neg : Mat := ⟨2,0,0,2⟩
def H : Mat := ⟨1,1,1,2⟩
def Z : Mat := ⟨1,0,0,2⟩
def R : Mat := H ⋆ Z
def pow : Nat → Mat
  | 0 => eye
  | k+1 => pow k ⋆ R

theorem assoc (x y z : Mat) : (x ⋆ y) ⋆ z = x ⋆ (y ⋆ z) := by
  simp only [mul, Mat.mk.injEq]
  grind

theorem hh : H ⋆ H = neg := by decide +kernel
theorem zz : Z ⋆ Z = eye := by decide +kernel
theorem rr : pow 4 = neg := by decide +kernel
theorem r8 : pow 8 = eye := by decide +kernel
theorem zrz : Z ⋆ R ⋆ Z = pow 3 := by decide +kernel
theorem rz : R ⋆ Z = H := by decide +kernel

def form (i : Fin 8) (b : Bool) := if b then pow i.val ⋆ Z else pow i.val

def U : Mat := ⟨1,2,2,0⟩
def rep (i : Fin 8) (b : Bool) (j : Fin 3) :=
  form i b ⋆ (if j = 0 then eye else if j = 1 then U else U ⋆ R)
def regular (m : Mat) := m.a * m.d ≠ m.b * m.c

theorem sq : U ⋆ U = neg ⋆ H := by decide +kernel
theorem cubic : (U ⋆ R) ⋆ (U ⋆ R) ⋆ (U ⋆ R) = neg := by decide +kernel
theorem negSum : U.a = -(1 + H.a) ∧ U.b = -H.b ∧ U.c = -H.c ∧ U.d = -(1 + H.d) :=
  by decide +kernel
theorem outside : ∀ i b, U ≠ form i b := by decide +kernel

theorem distinct48 :
    ∀ i b j i' b' j', rep i b j = rep i' b' j' → i=i' ∧ b=b' ∧ j=j' :=
  by decide +kernel

theorem exact48 : ∀ (a b c d : F), let m : Mat := ⟨a,b,c,d⟩
    m.a * m.d ≠ m.b * m.c ↔ ∃ i b j, rep i b j = m :=
  by decide +kernel


def act (m : Mat) (x : F × F) :=
  (m.a*x.1 + m.b*x.2, m.c*x.1 + m.d*x.2)

theorem perm_obstruction :
    act (U ⋆ R) (1,2) = (2,1) ∧ act (U ⋆ R) (2,1) = (1,2) ∧
    (1,2) ≠ ((2,1) : F × F) := by decide +kernel

end Group47

#print axioms Group47.assoc
#print axioms Group47.hh
#print axioms Group47.zz
#print axioms Group47.rr
#print axioms Group47.r8
#print axioms Group47.zrz
#print axioms Group47.rz
#print axioms Group47.sq
#print axioms Group47.cubic
#print axioms Group47.negSum
#print axioms Group47.outside
#print axioms Group47.distinct48
#print axioms Group47.exact48
#print axioms Group47.perm_obstruction
