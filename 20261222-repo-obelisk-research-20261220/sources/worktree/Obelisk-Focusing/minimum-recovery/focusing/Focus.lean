import Mathlib

/-! Signature (-+++). An invariant bracket encoded by its alternating
three-form, the dual of a. All traces use a coordinate basis. -/
namespace Focus
noncomputable section

structure V where
  t : ℝ
  x : ℝ
  y : ℝ
  z : ℝ

def o : V := ⟨0,0,0,0⟩
def e0 : V := ⟨1,0,0,0⟩
def e1 : V := ⟨0,1,0,0⟩
def e2 : V := ⟨0,0,1,0⟩
def e3 : V := ⟨0,0,0,1⟩
def g (u v : V) := -u.t*v.t + u.x*v.x + u.y*v.y + u.z*v.z
def sm (c : ℝ) (v : V) : V := ⟨c*v.t,c*v.x,c*v.y,c*v.z⟩
def add (u v : V) : V := ⟨u.t+v.t,u.x+v.x,u.y+v.y,u.z+v.z⟩
def sub (u v : V) := add u (sm (-1) v)

def B (a u v : V) : V :=
  ⟨a.x*(u.y*v.z-u.z*v.y)+a.y*(u.z*v.x-u.x*v.z)+a.z*(u.x*v.y-u.y*v.x),
   a.t*(u.y*v.z-u.z*v.y)-u.t*(a.y*v.z-a.z*v.y)+v.t*(a.y*u.z-a.z*u.y),
   a.t*(u.z*v.x-u.x*v.z)-u.t*(a.z*v.x-a.x*v.z)+v.t*(a.z*u.x-a.x*u.z),
   a.t*(u.x*v.y-u.y*v.x)-u.t*(a.x*v.y-a.y*v.x)+v.t*(a.x*u.y-a.y*u.x)⟩

set_option maxHeartbeats 4000000

theorem alternating (a u v : V) : B a u v = sm (-1) (B a v u) := by
  simp only [B,sm,V.mk.injEq]
  constructor <;> repeat' first | constructor | ring1

theorem invariant (a u v w : V) : g (B a u v) w = g u (B a v w) := by
  unfold B g
  ring

theorem central (a v : V) : B a a v = o := by
  simp only [B,o,V.mk.injEq]
  repeat' first | constructor | ring1

theorem jacobi (a u v w : V) :
    add (B a u (B a v w)) (add (B a v (B a w u)) (B a w (B a u v))) = o := by
  simp only [B,add,o,V.mk.injEq]
  repeat' first | constructor | ring1

def D (a u v : V) := sm (1/2) (B a u v)

theorem koszul (a u v w : V) :
    2*g (D a u v) w = g (B a u v) w - g (B a v w) u + g (B a w u) v := by
  unfold g D sm B
  ring

def R (a u v w : V) :=
  sub (sub (D a u (D a v w)) (D a v (D a u w))) (D a (B a u v) w)

theorem curvature (a u v w : V) : R a u v w = sm (-1/4) (B a (B a u v) w) := by
  simp only [R,D,B,sm,add,sub,V.mk.injEq]
  repeat' first | constructor | ring1

def ric (a v w : V) :=
  (R a e0 v w).t + (R a e1 v w).x + (R a e2 v w).y + (R a e3 v w).z

theorem ricci (a v w : V) :
    ric a v w = (g a v * g a w - g a a * g v w)/2 := by
  simp only [ric,curvature,sm,e0,e1,e2,e3,B,g]
  ring

def scalar (a : V) := -ric a e0 e0 + ric a e1 e1 + ric a e2 e2 + ric a e3 e3

theorem trace (a : V) : scalar a = -(3/2)*g a a := by
  simp only [scalar,ricci,g,e0,e1,e2,e3]
  ring

def stress (a v w : V) := g a v * g a w - (1/2)*g a a * g v w

theorem einstein (a v w : V) :
    ric a v w - (1/2)*scalar a*g v w + (-(1/2)*g a a)*g v w =
    (1/2)*stress a v w := by
  rw [ricci,trace,stress]
  ring

theorem null (a k : V) (hk : g k k = 0) : ric a k k = (g a k)^2/2 := by
  rw [ricci,hk]
  ring

theorem screen (a k e : V) (hk : g k k = 0) (he : g e k = 0) (hu : g e e = 1) :
    g (R a e k k) e = (g a k)^2/4 := by
  rw [curvature]
  unfold g at *
  unfold sm B
  ring_nf at *
  grind

end
end Focus
#print axioms Focus.alternating
#print axioms Focus.invariant
#print axioms Focus.central
#print axioms Focus.jacobi
#print axioms Focus.koszul
#print axioms Focus.curvature
#print axioms Focus.ricci
#print axioms Focus.trace
#print axioms Focus.einstein
#print axioms Focus.null
#print axioms Focus.screen
