import Contact20
set_option autoImplicit false
namespace Contact20
variable {R : Type} [Ring R]

def pair (x : Bool → R) (u : Bool) := x false + flip u (x true)
def first (x : Bool → R) (u : Bool) := if u then -(x false*x true) else 1
def last (x : Bool → R) (u : Bool) := if u then x false*x true else 1

theorem forward {x : Bool → R} (hx : Positive x) (u : Bool) :
    (x false + x true) * pair x u = first x u + first x u := by
  cases u
  · exact receipt_square _ _ hx.1 hx.2.1 hx.2.2
  · simp only [pair,flip,first,ite_true,mul_add,add_mul,mul_neg,hx.1,hx.2.1,hx.2.2]
    simp [add_comm,add_left_comm,add_assoc]

theorem backward {x : Bool → R} (hx : Positive x) (u : Bool) :
    pair x u * (x false + x true) = last x u + last x u := by
  cases u
  · exact receipt_square _ _ hx.1 hx.2.1 hx.2.2
  · simp only [pair,flip,last,ite_true,mul_add,add_mul,neg_mul,hx.1,hx.2.1,hx.2.2]
    simp [add_comm,add_left_comm,add_assoc]

def rect (m u v : Bool) : Cross := ⟨m,m ^^ v,m ^^ u,m ^^ u ^^ v⟩
theorem rectangle (p : Cross) (h : total p = false) :
    p = rect p.a (p.a ^^ p.c) (p.a ^^ p.b) := by
  rcases p with ⟨a,b,c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> first | rfl | contradiction

theorem reordered {x z : Bool → R} {m u v : Bool} (h : Relations (rect m u v) x z) :
    word z x = flip m (pair x u * pair z v) := by
  unfold Relations at h
  cases m <;> cases u <;> cases v <;>
    simp only [word,pair,add_mul,mul_add,h,atSite,rect,flip] <;>
    simp [add_comm,add_left_comm,add_assoc]

def echo (x z : Bool → R) (m u v : Bool) := flip m (first x u * last z v)
theorem four (x y z w : R) (m : Bool) (a b : R)
    (h : y*x = flip m (z*w)) (hl : x*z = a+a) (hr : w*y = b+b) :
    x*y*(x*y) = (flip m (a*b)+flip m (a*b))+(flip m (a*b)+flip m (a*b)) := by
  rw [← mul_assoc, mul_assoc x y x,h]
  cases m
  · change x*(z*w)*y = (a*b+a*b)+(a*b+a*b)
    rw [← mul_assoc x z w,mul_assoc (x*z) w y,hl,hr]
    simp only [add_mul,mul_add]
  · change x*(-(z*w))*y = (-(a*b)+ -(a*b))+(-(a*b)+ -(a*b))
    rw [mul_neg,neg_mul,← mul_assoc x z w,mul_assoc (x*z) w y,hl,hr]
    simp [add_mul,mul_add]

theorem even_echo {x z : Bool → R} {p : Cross}
    (hx : Positive x) (hz : Positive z) (h : Relations p x z) (he : total p = false) :
    let k := echo x z p.a (p.a ^^ p.c) (p.a ^^ p.b)
    word x z * word x z = (k+k)+(k+k) := by
  rw [rectangle p he] at h
  exact four _ _ _ _ _ _ _ (reordered h) (forward hx _) (backward hz _)

theorem two_point (root b : Bool) : ((root ^^ b) ^^ b) = root := by
  cases root <;> cases b <;> rfl

#print axioms forward
#print axioms backward
#print axioms rectangle
#print axioms reordered
#print axioms four
#print axioms even_echo
#print axioms two_point
end Contact20
