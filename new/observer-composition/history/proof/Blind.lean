import Respelling
open Origin Guard Respelling
namespace Blind
set_option autoImplicit false
variable {V : Type} (M : Rows V)

-- The three lifted actors need only form a triangle. No assumption c=a+b.
theorem triangle (a b c : V) (ab : M.B a b = true) (bc : M.B b c = true)
    (ac : M.B a c = true) (x : V) :
    out M [a,b,c] x = out M [c,b,a] x := by
  have ba := (M.sym b a).trans ab
  have cb := (M.sym c b).trans bc
  have ca := (M.sym c a).trans ac
  apply M.sep
  intro z
  cases h : M.B x a <;> cases i : M.B x b <;> cases j : M.B x c <;>
    simp [out,prod,M.lin,M.empty,ab,bc,ac,ba,cb,ca,h,i,j]
  all_goals cases M.B x z <;> cases M.B a z <;> cases M.B b z <;> cases M.B c z <;> decide

theorem stable (a b c : V) (ab : M.B a b = true) (bc : M.B b c = true)
    (ac : M.B a c = true) (l r : List V) (x : V) :
    out M (l ++ [a,b,c] ++ r) x = out M (l ++ [c,b,a] ++ r) x := by
  rw [append,append,append,append,triangle M a b c ab bc ac]

theorem no_detector {O : Type} (obs : Nat → (V → V) → O)
    (a b c : V) (ab : M.B a b = true) (bc : M.B b c = true)
    (ac : M.B a c = true) (l r : List V) :
    let f := fun w : List V => obs w.length (out M w)
    f (l ++ [a,b,c] ++ r) = f (l ++ [c,b,a] ++ r) := by
  dsimp only
  rw [funext (stable M a b c ab bc ac l r)]
  simp

theorem silent_slide (a b : V) (ab : M.B a b = true) (x : V) :
    out M [a,a,b] x = out M [b,M.add a b,M.add a b] x := by
  have t := slide M a b x
  have y : turn M b a = M.add a b := by simp [turn,ab]
  rw [y] at t
  exact t
end Blind
#print axioms Blind.triangle
#print axioms Blind.stable
#print axioms Blind.no_detector
#print axioms Blind.silent_slide
