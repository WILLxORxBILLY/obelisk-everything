import Std

/-!
Three possibly infinite, possibly different state types.
Only the six active products are supplied. No identity, scalar, additive law,
finite bound, or associative composition on those types is given.
-/
namespace Fibres
set_option autoImplicit false
universe u v w
variable {X : Type u} {Y : Type v} {Z : Type w}

structure Products (X : Type u) (Y : Type v) (Z : Type w) where
  xy : X → Y → Z
  yz : Y → Z → X
  zx : Z → X → Y
  yx : Y → X → Z
  xz : X → Z → Y
  zy : Z → Y → X

namespace Products
variable (p : Products X Y Z)

/-- One re-use of the firing, rotating the ordered pair. -/
structure Round : Prop where
  xy : ∀ x y, p.yz y (p.xy x y) = x
  yz : ∀ y z, p.zx z (p.yz y z) = y
  zx : ∀ z x, p.xy x (p.zx z x) = z
  yx : ∀ y x, p.xz x (p.yx y x) = y
  xz : ∀ x z, p.zy z (p.xz x z) = x
  zy : ∀ z y, p.yx y (p.zy z y) = z

/-- Only exchanges of two right actors of the same meaning.
The third line tests just the stream coming from Y. -/
structure Exchanges : Prop where
  onX : ∀ x a b, p.zy (p.xy x a) b = p.zy (p.xy x b) a
  onZ : ∀ z a b, p.xy (p.zy z a) b = p.xy (p.zy z b) a
  onY : ∀ y a b, p.zx (p.yx y a) b = p.zx (p.yx y b) a

variable {p} (r : p.Round)
include r
theorem backXY (x : X) (y : Y) : p.zx (p.xy x y) x = y := by
  simpa only [r.xy] using r.yz y (p.xy x y)
theorem backYZ (y : Y) (z : Z) : p.xy (p.yz y z) y = z := by
  simpa only [r.yz] using r.zx z (p.yz y z)
theorem backYX (y : Y) (x : X) : p.zy (p.yx y x) y = x := by
  simpa only [r.yx] using r.xz x (p.yx y x)
theorem backXZ (x : X) (z : Z) : p.yx (p.xz x z) x = z := by
  simpa only [r.xz] using r.zy z (p.xz x z)

omit r
variable (p) (o : X) (b : Y)
def z (a : X) := p.xy a b
def y (a : X) := p.zx (p.z b a) o
def add (a c : X) := p.yz b (p.xy a (p.y o b c))
def rev (a c : X) := p.zy (p.z b a) (p.y o b c)
def d := p.rev o b o o

variable {p}
include r
theorem z_inj {a c : X} (h : p.z b a = p.z b c) : a = c := by
  simpa only [z,r.xy] using congrArg (p.yz b) h
theorem z_onto (c : Z) : p.z b (p.yz b c) = c := backYZ r _ _
theorem y_onto (a : Y) : p.y o b (p.yz b (p.xy o a)) = a := by
  rw [y,z_onto r,backXY r]
theorem y_inj {a c : X} (h : p.y o b a = p.y o b c) : a = c := by
  apply z_inj r b
  simpa only [y, r.zx] using congrArg (p.xy o) h
theorem y_zero : p.y o b o = b := backXY r _ _
theorem forward (a c : X) : p.xy a (p.y o b c) = p.z b (p.add o b a c) := by
  rw [add,z_onto r]
theorem right_zero (a : X) : p.add o b a o = a := by rw [add,y_zero r,r.xy]
theorem left_zero (a : X) : p.add o b o a = a := by rw [add,y,r.zx,z,r.xy]
theorem cancel (a : X) {u v : X} (h : p.add o b a u = p.add o b a v) : u = v := by
  apply y_inj r o b
  have eq := congrArg (p.z b) h
  rw [← forward r,← forward r] at eq
  simpa only [backXY r] using congrArg (fun c => p.zx c a) eq
theorem rev_inj (a : X) {u v : X} (h : p.rev o b u a = p.rev o b v a) : u = v := by
  apply z_inj r b
  simpa only [rev,r.zy] using congrArg (p.yx (p.y o b a)) h

variable (e : p.Exchanges)
include e

theorem first (x a c : X) :
    p.rev o b (p.add o b x a) c = p.rev o b (p.add o b x c) a := by
  simpa only [rev,forward r o b] using e.onX x (p.y o b a) (p.y o b c)

theorem rev_form (x a : X) : p.rev o b x a = p.rev o b (p.add o b x a) o := by
  simpa only [right_zero r] using first r o b e x o a

theorem exchange (x a c : X) :
    p.add o b (p.add o b x a) c = p.add o b (p.add o b x c) a := by
  apply rev_inj r o b o
  rw [← rev_form r o b e,← rev_form r o b e,first r o b e]

theorem comm (a c : X) : p.add o b a c = p.add o b c a := by
  simpa only [left_zero r] using exchange r o b e o a c

theorem assoc (a c f : X) :
    p.add o b (p.add o b a c) f = p.add o b a (p.add o b c f) := by
  rw [comm r o b e a c,exchange r o b e,comm r o b e _ a]

theorem rev_zero (x : X) : p.rev o b x o = p.add o b (p.d o b) x := by
  have h := e.onZ (p.z b o) (p.y o b x) (p.y o b o)
  rw [forward r o b,forward r o b,right_zero r] at h
  have eq := z_inj r b h
  change p.rev o b o x = p.add o b (p.d o b) x at eq
  rw [rev_form r o b e,left_zero r] at eq
  exact eq

theorem reverse (x a : X) :
    p.zy (p.z b x) (p.y o b a) = p.add o b (p.d o b) (p.add o b x a) :=
  (rev_form r o b e x a).trans (rev_zero r o b e _)

-- Exchange at the other meaning forces doubling to have constant value.
theorem double_shift (a : X) :
    p.add o b (p.add o b (p.d o b) a) a = p.yz b (p.yx b o) := by
  have h := e.onY b (p.rev o b a o) o
  rw [rev,y_zero r,r.zy] at h
  have t := congrArg (p.xy (p.zy (p.z b a) b)) h
  rw [r.zx] at t
  change p.xy (p.zy (p.z b a) b) (p.y o b a) = p.yx b o at t
  rw [forward r o b] at t
  have l : p.zy (p.z b a) b = p.add o b (p.d o b) a := by
    simpa only [rev,y_zero r] using rev_zero r o b e a
  rw [l] at t
  simpa only [z,r.xy] using congrArg (p.yz b) t

theorem self (a : X) : p.add o b a a = o := by
  apply cancel r o b (p.d o b)
  rw [← assoc r o b e,double_shift r o b e,← double_shift r o b e o,right_zero r]

theorem twice (a c : X) : p.add o b (p.add o b a c) c = a := by
  rw [assoc r o b e,self r o b e,right_zero r]

theorem act_twice (a c : X) : p.add o b a (p.add o b a c) = c := by
  rw [← assoc r o b e,self r o b e,left_zero r]

theorem yz_formula (a c : X) : p.yz (p.y o b a) (p.z b c) = p.add o b a c := by
  have eq := forward r o b (p.add o b a c) a
  rw [exchange r o b e,self r o b e,left_zero r] at eq
  rw [← eq,r.xy]

theorem zx_formula (a c : X) : p.zx (p.z b a) c = p.y o b (p.add o b a c) := by
  have eq := forward r o b c (p.add o b a c)
  rw [comm r o b e a c,act_twice r o b e] at eq
  rw [comm r o b e a c,← eq,backXY r]

theorem yx_formula (a c : X) :
    p.yx (p.y o b a) c = p.z b (p.add o b (p.d o b) (p.add o b a c)) := by
  let t := p.add o b (p.d o b) (p.add o b a c)
  have h : p.zy (p.z b t) (p.y o b a) = c := by
    rw [reverse r o b e]
    unfold t
    rw [assoc r o b e,act_twice r o b e,exchange r o b e,self r o b e,left_zero r]
  exact (congrArg (p.yx (p.y o b a)) h.symm).trans (r.zy _ _)

theorem xz_formula (a c : X) :
    p.xz a (p.z b c) = p.y o b (p.add o b (p.d o b) (p.add o b a c)) := by
  have eq := yx_formula r o b e (p.add o b (p.d o b) (p.add o b a c)) a
  rw [assoc r o b e,act_twice r o b e,exchange r o b e,self r o b e,left_zero r] at eq
  rw [← eq,r.yx]

theorem sees_order (a c : X) :
    p.xy a (p.y o b c) ≠ p.yx (p.y o b c) a ↔ p.d o b ≠ o := by
  rw [forward r o b,yx_formula r o b e,comm r o b e c a]
  constructor
  · intro h eq
    exact h (by rw [eq,left_zero r])
  intro h eq
  have l := z_inj r b eq
  rw [comm r o b e (p.d o b)] at l
  exact h (cancel r o b (p.add o b a c) (l.symm.trans (right_zero r o b _).symm))

#print axioms z_inj
#print axioms z_onto
#print axioms y_inj
#print axioms y_onto
#print axioms forward
#print axioms exchange
#print axioms comm
#print axioms assoc
#print axioms reverse
#print axioms double_shift
#print axioms self
#print axioms yz_formula
#print axioms zx_formula
#print axioms yx_formula
#print axioms xz_formula
#print axioms sees_order
end Products
end Fibres
