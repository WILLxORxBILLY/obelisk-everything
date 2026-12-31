import OneWait
namespace Skew
theorem tail (v b : Int) (h : 0≤v) (hb : b=1 ∨ b= -1) : 0≤v+b*v := by
  rcases hb with rfl|rfl <;> simp <;> omega
theorem pos (x y a u b v : Int)
    (h : x=y+a-u) (ha : a=1 ∨ a= -1) (hu : u=1 ∨ u= -1)
    (hb : b=1 ∨ b= -1) (hv : v=1 ∨ v= -1) (hy : 0<y) :
    a*b+u*v≤(x+y+v-b)*y := by
  have s := tail (y-u) v (by omega) hv
  have r := tail (y+a) (-b) (by omega) (by omega)
  have k := Int.mul_nonneg (show 0≤y-1 by omega) (show 0≤x+y by omega)
  grind
theorem inequality (x y a u b v : Int)
    (h : x=y+a-u) (ha : a=1 ∨ a= -1) (hu : u=1 ∨ u= -1)
    (hb : b=1 ∨ b= -1) (hv : v=1 ∨ v= -1) (hy : ∃ j, y=2*j+1) :
    a*b+u*v≤(x+y+v-b)*y := by
  by_cases gt : 0<y
  · exact pos x y a u b v h ha hu hb hv gt
  obtain ⟨j,hj⟩ := hy
  have p := pos (-x) (-y) (-a) (-u) (-b) (-v) (by omega) (by omega) (by omega)
    (by omega) (by omega) (by omega)
  grind
#print axioms tail
#print axioms pos
#print axioms inequality
end Skew
