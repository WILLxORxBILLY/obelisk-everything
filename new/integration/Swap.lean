import Kernel

/-! V is the enlarged space. Old radical vectors h,r need not be
silent to new probes. The two blocks are W and the indicated pulse pair. -/
namespace Integration
open Orbit
set_option autoImplicit false
variable {V : Type} [Add V] [Zero V] (f : Form V)

def gate (b : Bool) (x : V) := if b then x else 0

def pair (p h x : V) := gate (f.B x p) h + gate (f.B x h) p

theorem swap (W : V → V) (lin : Linear W)
    (iso : ∀ x y, f.B (W x) (W y) = f.B x y)
    (p h r x : V) (hp : W p = p + r) (hh : W h = h) (hr : W r = r) :
    W (x + pair f p h x) = (W x + pair f p h (W x)) + pair f r h x := by
  have wh := iso x h
  rw [hh] at wh
  have wr := iso x r
  rw [hr] at wr
  have wp := iso x p
  rw [hp, right, wr] at wp
  have e : f.B (W x) p = (f.B x p ^^ f.B x r) := by
    rw [← wp, Bool.xor_assoc, Bool.xor_self, Bool.xor_false]
  have wz : W 0 = 0 := by rw [← f.twice p,lin,f.twice,f.twice]
  have act (b : Bool) (z : V) : W (gate b z) = gate b (W z) := by
    cases b <;> simp [gate,wz]
  have add (b c : Bool) (z : V) : gate (b ^^ c) z = gate b z + gate c z := by
    cases b <;> cases c <;> simp [gate,f.twice,f.zero,show 0+z=z by rw [f.comm,f.zero]]
  have dist (b : Bool) : gate b (p+r) = gate b p + gate b r := by
    cases b <;> simp [gate,f.zero]
  unfold pair
  rw [lin,lin,act,act,hp,hh,e,wh,dist,f.assoc (W x),
      interchange (f := f) (gate _ h) (gate _ p),← add,Bool.xor_assoc,Bool.xor_self,Bool.xor_false]

theorem observed (r h x y : V) :
    f.B (pair f r h x) y =
     ((f.B x r && f.B y h) ^^ (f.B x h && f.B y r)) := by
  unfold pair gate
  cases a : f.B x r <;> cases b : f.B x h <;>
    simp [f.linear,empty f,f.sym h y,f.sym r y]

theorem self_silent (r h x : V) : f.B (pair f r h x) x = false := by
  rw [observed, Bool.and_comm, Bool.xor_self]

#print axioms swap
#print axioms observed
#print axioms self_silent
end Integration
