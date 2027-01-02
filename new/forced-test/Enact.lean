import Std
set_option autoImplicit false
namespace Enact
class Bank (V : Type) extends Add V where
  B : V → V → Bool
  silent : ∀ x, B x x = false
  recp : ∀ x y, B x y = B y x
  lin : ∀ x y z, B (x+y) z = (B x z ^^ B y z)
  cancel : ∀ x y : V, (x+y)+y=x
  comm : ∀ x y : V, x+y=y+x
open Bank
variable {V : Type} [Bank V]
def turn (a b : V) := if B a b then b+a else b
theorem passAlong (a h : V) (p : B a h = true) :
    turn a h = h+a ∧ B (turn a h) a = true ∧ turn (turn a h) a = h := by
  have r : B (h+a) a = true := by rw [lin,silent,recp h,p];rfl
  simp only [turn,p,ite_true,r]
  exact ⟨trivial,trivial,by rw [comm a (h+a),cancel]⟩

-- Three slots start in order x, h, z. No premise on B x z.
structure Row (V : Type) where
  x : V
  h : V
  z : V

def ready (r : Row V) := B r.x r.h = true ∧ B r.z r.h = true
def step (r : Row V) : Row V × List Bool :=
  let v := turn r.x r.h
  let w := turn v r.x
  let s := turn r.z w
  let t := turn s r.z
  let u := turn v t
  let l := turn u v
  (⟨s,l,u⟩, [B r.x r.h, B v r.x, B r.z w, B s r.z, B v t, B u v])
def drift (r : Row V) : Row V := ⟨r.h+r.z,r.h,r.x⟩
theorem one (r : Row V) (p : ready r) :
    step r = (drift r, [true,true,true,true,true,true]) := by
  obtain ⟨a,b,c⟩ := passAlong _ _ p.1
  obtain ⟨d,e,f⟩ := passAlong _ _ p.2
  have g : B (turn r.x r.h) r.h = true := by rw [a,lin,silent,p.1];rfl
  obtain ⟨i,j,k⟩ := passAlong _ _ g
  have m : turn (turn r.x r.h) r.h = r.x := by
    rw [i,a,comm r.h r.x,comm r.h (r.x+r.h),cancel]
  unfold step
  dsimp only
  rw [c,f,k,j,g,e,b,p.1,p.2,m,d]
  rfl
theorem again (r : Row V) (p : ready r) : ready (drift r) := by
  constructor
  · change B (r.h+r.z) r.h = true
    rw [lin,silent,p.2];rfl
  · exact p.1
theorem period (r : Row V) : drift (drift (drift (drift r))) = r := by
  unfold drift
  dsimp only
  rw [comm r.h (r.h+r.x),comm r.h r.x,cancel,comm r.h (r.h+r.z),comm r.h r.z,cancel]
def run (r : Row V) : Nat → Row V
| 0 => r
| n+1 => (step (run r n)).1
theorem perpetual (r : Row V) (p : ready r) (n : Nat) :
    ready (run r n) ∧ (step (run r n)).2 = [true,true,true,true,true,true] := by
  have h : ready (run r n) := by
    induction n with
    | zero => exact p
    | succ n ih =>
      rw [run,one _ ih]
      exact again _ ih
  exact ⟨h,by rw [one _ h]⟩
theorem change (r : Row V) (p : ready r) :
    ready (⟨turn r.h r.x,r.h,r.z⟩ : Row V) ∧ B (turn r.h r.x) r.z ≠ B r.x r.z := by
  have a : B r.h r.x = true := by rw [recp,p.1]
  have b : B r.h r.z = true := by rw [recp,p.2]
  simp only [ready,turn,a,ite_true,lin,silent,p.1,p.2,b]
  cases B r.x r.z <;> decide
#print axioms passAlong
#print axioms one
#print axioms again
#print axioms period
#print axioms perpetual
#print axioms change
end Enact
