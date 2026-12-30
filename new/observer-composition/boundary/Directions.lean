import Std

/- Homogeneous integer identities for rational lines. Both coordinates are
   cleared at once. No orientation choice or order on the field is used. -/
namespace Directions
abbrev Point := Int × Int
def scale (r : Int) (x : Point) : Point := (r*x.1,r*x.2)
def add (x y : Point) : Point := (x.1+y.1,x.2+y.2)
def br (x y : Point) : Int := x.1*y.2-x.2*y.1
def el (a b x : Point) : Point := add (scale (br b x) a) (scale (br a x) b)
def c (p a b : Point) : Int := br p a * br p b * br a b * br a b
def M (p a b x : Point) : Point := el (el p a b) (el p b a) (el a b x)

theorem dictionary (a b x : Point) :
    el a b x =
    ((-(a.1*b.2+b.1*a.2))*x.1 + (2*a.1*b.1)*x.2,
     (-2*a.2*b.2)*x.1 + (a.1*b.2+b.1*a.2)*x.2) := by
  simp only [el,add,scale,br,Prod.mk.injEq]; constructor <;> grind

theorem opposite (p a b : Point) :
    br p (el a b p) = -2 * br p a * br p b := by
  simp only [el,add,scale,br]; grind

theorem away (p a b : Point) :
    br p (el p a b) = br p a * br p b := by
  simp only [el,add,scale,br]; grind

theorem distinct (p a b : Point) :
    br (el p a b) (el p b a) = 3 * br p a * br p b * br a b := by
  simp only [el,add,scale,br]; grind

set_option maxHeartbeats 2000000 in
theorem fromJunction (p a b : Point) :
    M p a b p = scale (9 * c p a b) p := by
  simp only [M,el,c,add,scale,br,Prod.mk.injEq]; constructor <;> grind

set_option maxHeartbeats 2000000 in
theorem fromOpposite (p a b : Point) :
    M p a b (el a b p) = scale (c p a b) (el a b p) := by
  simp only [M,el,c,add,scale,br,Prod.mk.injEq]; constructor <;> grind

-- The locally reflected coordinate with inputs l and r in the common chart.
def reflect (l r : Int) := 2*l-r
theorem fresh (k : Int) : reflect (-k) k = -(3*k) ∧ reflect k (-k) = 3*k := by
  unfold reflect; omega
theorem retain (k : Int) : reflect (-1) k = -(k+2) ∧ reflect 1 (-k) = k+2 := by
  unfold reflect; omega
end Directions

#print axioms Directions.dictionary
#print axioms Directions.opposite
#print axioms Directions.away
#print axioms Directions.distinct
#print axioms Directions.fromJunction
#print axioms Directions.fromOpposite
#print axioms Directions.fresh
#print axioms Directions.retain
