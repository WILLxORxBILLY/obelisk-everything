import Std
set_option autoImplicit false
set_option maxHeartbeats 1500000

namespace Relative47
open Lean.Grind
variable {A : Type} [IntModule A]

structure Rep (A : Type) [IntModule A] where
  r : A → A
  z : A → A
  rAdd : ∀ x y, r (x+y) = r x + r y
  zAdd : ∀ x y, z (x+y) = z x + z y
  r4 : ∀ x, r (r (r (r x))) = -x
  z2 : ∀ x, z (z x) = x
  zrz : ∀ x, z (r (z x)) = r (r (r x))

namespace Rep
variable (p : Rep A)

def inv (x : A) := -p.r (p.r (p.r x))
def y (x : A) := p.r x - p.r (p.r (p.r x))
def c (x : A) := p.r x + p.r (p.r (p.r x))
def j (x : A) := -p.r (p.r x)
def reflect (x : A) := p.j (p.z x)

theorem neg (f : A → A) (h : ∀ x y, f (x+y) = f x + f y) (x : A) : f (-x) = -f x := by
  have h1 := h x (-x)
  have h0 := h 0 0
  rw [show x + -x = 0 by grind] at h1
  rw [show (0:A) + 0 = 0 by grind] at h0
  grind

theorem sub (f : A → A) (h : ∀ x y, f (x+y) = f x + f y) (x y : A) :
    f (x-y) = f x - f y := by
  have h1 := h (x-y) y
  rw [show x-y+y=x by grind] at h1
  grind

theorem rotated (x : A) : p.z (p.r x) = p.r (p.r (p.r (p.z x))) := by
  rw [← p.zrz (p.z x),p.z2]

theorem inverse (x : A) : p.inv (p.r x) = x ∧ p.r (p.inv x) = x := by
  simp only [inv,neg _ p.rAdd,p.r4]
  grind

theorem referenceFree (x : A) : p.y x = p.r x + p.inv x ∧ p.y x = p.c (p.j x) := by
  simp only [y,inv,c,j,neg _ p.rAdd,p.r4]
  grind

theorem refSq (x : A) : p.c (p.c x) = -(x+x) := by
  simp only [c,p.rAdd,p.r4,neg _ p.rAdd]
  grind

theorem refComm (x : A) : p.z (p.c x) = p.c (p.z x) ∧ p.r (p.c x) = p.c (p.r x) := by
  simp only [c,p.rAdd,p.zAdd,p.rotated,p.r4,neg _ p.rAdd]
  grind

theorem ySq (x : A) : p.y (p.y x) = x+x := by
  simp only [y,sub _ p.rAdd,p.r4,neg _ p.rAdd]
  grind

theorem yTurn (x : A) : p.z (p.y x) = -(p.y (p.z x)) := by
  simp only [y,sub _ p.zAdd,p.rotated,p.r4,neg _ p.rAdd]
  grind

theorem yAdd (x w : A) : p.y (x+w) = p.y x + p.y w := by
  simp only [y,p.rAdd]
  grind

theorem reflectFrame (x : A) :
    p.reflect x = p.r (p.z (p.inv x)) ∧
    p.reflect (p.reflect x) = x ∧ p.reflect (p.z x) = -p.z (p.reflect x) := by
  simp only [reflect,j,inv,p.z2,neg _ p.zAdd,neg _ p.rAdd,p.rotated,p.r4]
  grind

-- Six times the desired and reflected rank-one projectors.
def plus (x : A) := x+x+x-p.z x+(p.y x+p.y x)
def minus (x : A) := x+x+x-p.z x-(p.y x+p.y x)

theorem pairSums (x : A) :
    p.plus x + p.minus x = x+x+x+x+x+x-p.z x-p.z x ∧
    p.plus x - p.minus x = p.y x+p.y x+p.y x+p.y x := by
  unfold plus minus
  grind

theorem project (x : A) :
    p.plus (p.plus x) = p.plus x + p.plus x + p.plus x +
      p.plus x + p.plus x + p.plus x := by
  simp only [plus,sub _ p.zAdd,sub _ p.yAdd,p.yAdd,p.zAdd,p.ySq,p.z2,p.yTurn]
  grind

theorem flipped (x : A) : p.z (p.plus (p.z x)) = p.minus x := by
  simp only [plus,minus,sub _ p.zAdd,p.zAdd,p.z2,p.yTurn]
  grind

theorem overlap (x : A) :
    p.plus (p.minus (p.plus x)) = p.plus x + p.plus x + p.plus x + p.plus x := by
  simp only [plus,minus,sub _ p.zAdd,sub _ p.yAdd,p.yAdd,p.zAdd,
    p.ySq,p.z2,p.yTurn,neg _ p.yAdd,neg _ p.zAdd]
  grind

-- A two-arm real sum is enough for a *different* nonreal calibration.
def two (x : A) := x + p.r x
def other (x : A) := x - p.r x
def twoRev (x : A) := x + p.inv x

theorem cross (x : A) : p.twoRev (p.two x) = x+x+p.y x := by
  simp only [twoRev,two,inv,p.rAdd,p.r4,y]
  grind

theorem oddReturn (x : A) : p.twoRev (p.other x) = -p.c x := by
  simp only [twoRev,other,inv,sub _ p.rAdd,p.r4,c]
  grind

theorem twoInvertible (x : A) : let w := p.twoRev (p.two x)
                               w+w-p.y w=x+x := by
  simp only [p.cross,p.yAdd,p.ySq]
  grind

theorem threeFromLine (x : A) (h : p.z x = x) :
    p.plus x = (x+p.y x)+(x+p.y x) := by
  simp only [plus,h]
  grind

theorem compareTwo (x : A) (h : p.z x = x) :
    p.twoRev (p.two x) + p.z (p.twoRev (p.two x)) = x+x+x+x ∧
    p.twoRev (p.other x) + p.z (p.twoRev (p.other x)) = -(p.c x+p.c x) := by
  simp only [p.cross,p.oddReturn,p.zAdd,p.yTurn,neg _ p.zAdd,(p.refComm x).1,h]
  grind

end Rep
end Relative47

namespace Relative47.Rep
open Lean.Grind
variable {A : Type} [IntModule A]
def h (p : Rep A) (x : A) := p.r (p.z x)
variable (p : Rep A)
theorem hAdd (x y : A) : p.h (x+y) = p.h x + p.h y := by
  simp only [h,p.zAdd,p.rAdd]
theorem hSq (x : A) : p.h (p.h x) = -x := by
  simp only [h,p.zrz,p.r4]
theorem hR (x : A) : p.h (p.r x) = p.r (p.r (p.r (p.h x))) := by
  simp only [h,p.rotated]
theorem hR3 (x : A) : p.h (p.r (p.r (p.r x))) = p.r (p.h x) := by
  simp only [h,p.rotated,neg _ p.rAdd,p.r4]
  grind
theorem hC (x : A) : p.h (p.c x) = p.c (p.h x) := by
  simp only [c,p.hAdd,p.hR3,p.hR]
  grind
theorem cAdd (x y : A) : p.c (x+y) = p.c x + p.c y := by
  simp only [c,p.rAdd]
  grind

-- Numerators for a real two-path controlled h and a second recombiner.
def up (x : A) := x+p.h x
def down (x : A) := x-p.h x

theorem deterministic (x : A) : p.h (p.down x) = p.up x := by
  simp only [down,up,sub _ p.hAdd,p.hSq]
  grind
theorem returns (x : A) :
    p.down (p.up x) = x+x ∧ p.up (p.down x) = x+x ∧
    p.up (p.up x) = p.h x+p.h x := by
  simp only [down,up,p.hAdd,sub _ p.hAdd,p.hSq]
  grind
theorem sameTwo (x : A) (hx : p.z x=x) : p.up x = p.two x ∧ p.down x = p.other x := by
  simp only [up,down,h,two,other,hx]
  exact ⟨trivial,trivial⟩

-- p.r, p.z from Report 46. Add only a square root of -H with the observed cubic law.
structure Extension (p : Rep A) where
  u : A → A
  add : ∀ x y, u (x+y) = u x + u y
  sq : ∀ x, u (u x) = -(p.h x)
  cubic : ∀ x, u (p.r (u (p.r (u (p.r x))))) = -x

namespace Extension
variable {p : Rep A} (e : Extension p)
def clean := ∀ x, e.u (p.r x) = -x → x = 0

theorem quadratic (ok : e.clean) (x : A) :
    e.u (p.r (e.u (p.r x))) = e.u (p.r x) - x := by
  have g := ok (e.u (p.r (e.u (p.r x))) - e.u (p.r x) + x) (by
    simp only [p.rAdd, sub _ p.rAdd, e.add, sub _ e.add, e.cubic]
    grind)
  grind

theorem hu (x : A) : p.h (e.u x) = e.u (p.h x) := by
  have hh := e.sq (e.u x)
  rw [e.sq x,neg _ e.add] at hh
  grind

theorem sandwich (ok : e.clean) (x : A) :
    e.u (p.r (e.u x)) = e.u x + p.r (p.r (p.r x)) := by
  have g := e.quadratic ok (p.inv x)
  rw [(p.inverse x).2] at g
  unfold inv at g
  grind

theorem sandwich3 (ok : e.clean) (x : A) :
    e.u (p.r (p.r (p.r (e.u x)))) = e.u x + p.r x := by
  have g := congrArg p.h (e.sandwich ok (p.h x))
  simp only [e.hu,p.hR3,p.hR,p.hAdd,p.hSq,neg _ e.add,neg _ p.rAdd] at g
  grind

theorem sandwichC (ok : e.clean) (x : A) :
    e.u (p.c (e.u x)) = p.c x + (e.u x + e.u x) := by
  unfold c
  rw [e.add,e.sandwich ok,e.sandwich3 ok]
  grind

theorem forced (free2 : ∀ w : A, w+w=0 → w=0) (ok : e.clean) (x : A) :
    e.u x + e.u x = -p.c (p.up x) := by
  have aux (w : A) : e.u w - e.u (p.h w) = -p.c w := by
    have g := congrArg e.u (e.sandwichC ok (e.u w))
    rw [e.sq,e.sq,neg _ p.cAdd,neg _ p.hAdd,p.hC,p.hSq,neg _ p.cAdd,e.add,e.add,
        e.sandwichC ok,neg _ e.add] at g
    have t := free2 (e.u w - e.u (p.h w) + p.c w) (by grind)
    clear free2 g
    grind
  have a := aux x
  have b := aux (p.h x)
  rw [p.hSq,neg _ e.add] at b
  rw [up,p.cAdd]
  grind
end Extension
end Relative47.Rep

namespace Relative47.Rep.Extension
open Lean.Grind
variable {A : Type} [IntModule A] {p : Rep A} (e : Extension p)

theorem cleanIff (free2 : ∀ w : A, w+w=0 → w=0) (free3 : ∀ w : A, w+w+w=0 → w=0) :
    e.clean ↔ ∀ x, p.c (e.u x) = p.up x := by
  constructor
  · intro ok x
    have g := congrArg p.c (e.forced free2 ok x)
    rw [p.cAdd,neg _ p.cAdd,p.refSq] at g
    have d := free2 (p.c (e.u x)-p.up x) (by grind)
    clear free2 g
    grind
  · intro eq x hx
    have a := eq (p.r x)
    rw [hx,neg _ p.cAdd,up,p.hR] at a
    have b := congrArg p.r a
    rw [neg _ p.rAdd, p.rAdd, p.r4] at b
    have u := e.sq (p.r x)
    rw [hx,neg _ e.add,p.hR] at u
    have v : e.u x = -(p.c x) - p.r x := by grind
    have d := eq x
    rw [v,sub _ p.cAdd,neg _ p.cAdd,p.refSq,up] at d
    simp only [c,p.rAdd,p.r4] at b d
    have t := free3 (x-p.r (p.r x)) (by grind)
    have w : x=p.r (p.r x) := by clear free2 free3 eq hx a b u v d; grind
    have m := congrArg (fun v => p.r (p.r v)) w
    change p.r (p.r x) = p.r (p.r (p.r (p.r x))) at m
    rw [p.r4] at m
    exact free2 x (by clear free2 free3 eq hx a b u v d; grind)
end Relative47.Rep.Extension

namespace Relative47.Rep
open Lean.Grind
variable {A : Type} [IntModule A] (p : Rep A)

-- Four times the projector after U and after its reflected counterpart.
def leftRay (x : A) := p.up (p.down x + p.z (p.down x))
def rightRay (x : A) := p.down (p.up x + p.z (p.up x))

theorem upAdd (x y : A) : p.up (x+y)=p.up x + p.up y := by
  simp only [up,p.hAdd]
  grind

theorem downAdd (x y : A) : p.down (x+y)=p.down x + p.down y := by
  simp only [down,p.hAdd]
  grind

theorem line (x : A) : p.z (x+p.z x) = x+p.z x := by
  simp only [p.zAdd,p.z2]
  grind

theorem rightReturn (x : A) (hx : p.z x=x) :
    p.rightRay (p.up x) = p.down (p.c x) + p.down (p.c x) := by
  have v : p.h x + p.z (p.h x) = p.c x := by
    simp only [h,c,hx,p.rotated]
  unfold rightRay
  rw [(p.returns x).2.2,p.zAdd,← p.downAdd]
  congr 1
  grind

theorem leftReturn (x : A) (hx : p.z x=x) :
    p.leftRay (p.down x) = -(p.up (p.c x) + p.up (p.c x)) := by
  have v : p.h x + p.z (p.h x) = p.c x := by
    simp only [h,c,hx,p.rotated]
  have w : p.down (p.down x) = -(p.h x + p.h x) := by
    simp only [down,sub _ p.hAdd,p.hSq]
    grind
  unfold leftRay
  rw [w,neg _ p.zAdd,p.zAdd,← p.upAdd,← neg _ p.upAdd]
  congr 1
  grind

theorem leftProject (x : A) :
    p.leftRay (p.leftRay x) = p.leftRay x+p.leftRay x+p.leftRay x+p.leftRay x := by
  let w := p.down x + p.z (p.down x)
  have hw : p.z w = w := p.line _
  change p.leftRay (p.up w) = p.up w + p.up w + p.up w + p.up w
  unfold leftRay
  rw [(p.returns w).1,p.zAdd,hw]
  simp only [p.upAdd]
  grind

theorem leftOverlap (x : A) :
    p.leftRay (p.rightRay (p.leftRay x)) =
      p.leftRay x+p.leftRay x+p.leftRay x+p.leftRay x+
      p.leftRay x+p.leftRay x+p.leftRay x+p.leftRay x := by
  let w := p.down x + p.z (p.down x)
  have hw : p.z w = w := p.line _
  have hc : p.z (p.c w) = p.c w := by rw [(p.refComm _).1,hw]
  let v := p.up w
  change p.leftRay (p.rightRay (p.up w)) = v+v+v+v+v+v+v+v
  have split (a b : A) : p.leftRay (a+b) = p.leftRay a + p.leftRay b := by
    simp only [leftRay,p.downAdd,p.zAdd,p.upAdd]
    grind
  rw [p.rightReturn w hw,split,p.leftReturn _ hc,p.refSq,neg _ p.upAdd,p.upAdd]
  unfold v
  grind

end Relative47.Rep

#print axioms Relative47.Rep.neg
#print axioms Relative47.Rep.sub
#print axioms Relative47.Rep.rotated
#print axioms Relative47.Rep.inverse
#print axioms Relative47.Rep.referenceFree
#print axioms Relative47.Rep.refSq
#print axioms Relative47.Rep.refComm
#print axioms Relative47.Rep.ySq
#print axioms Relative47.Rep.yTurn
#print axioms Relative47.Rep.yAdd
#print axioms Relative47.Rep.reflectFrame
#print axioms Relative47.Rep.pairSums
#print axioms Relative47.Rep.project
#print axioms Relative47.Rep.flipped
#print axioms Relative47.Rep.overlap
#print axioms Relative47.Rep.cross
#print axioms Relative47.Rep.oddReturn
#print axioms Relative47.Rep.twoInvertible
#print axioms Relative47.Rep.threeFromLine
#print axioms Relative47.Rep.compareTwo
#print axioms Relative47.Rep.hAdd
#print axioms Relative47.Rep.hSq
#print axioms Relative47.Rep.hR
#print axioms Relative47.Rep.hR3
#print axioms Relative47.Rep.hC
#print axioms Relative47.Rep.cAdd
#print axioms Relative47.Rep.deterministic
#print axioms Relative47.Rep.returns
#print axioms Relative47.Rep.sameTwo
#print axioms Relative47.Rep.Extension.quadratic
#print axioms Relative47.Rep.Extension.hu
#print axioms Relative47.Rep.Extension.sandwich
#print axioms Relative47.Rep.Extension.sandwich3
#print axioms Relative47.Rep.Extension.sandwichC
#print axioms Relative47.Rep.Extension.forced
#print axioms Relative47.Rep.Extension.cleanIff
#print axioms Relative47.Rep.upAdd
#print axioms Relative47.Rep.downAdd
#print axioms Relative47.Rep.line
#print axioms Relative47.Rep.rightReturn
#print axioms Relative47.Rep.leftReturn
#print axioms Relative47.Rep.leftProject
#print axioms Relative47.Rep.leftOverlap
