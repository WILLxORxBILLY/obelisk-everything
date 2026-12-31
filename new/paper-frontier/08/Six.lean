-- Integer six-cycle rigidity, Lean 4.36 core.
namespace Wall
set_option maxHeartbeats 5000000
def alt (a b c u v w : Int) := a*(v-w)+b*(w-u)+c*(u-v)
def sixth (a b c u v w : Int) :=
  alt (a^2) (b^2) (c^2) (u^4) (v^4) (w^4) +
  alt (a^4) (b^4) (c^4) (u^2) (v^2) (w^2)

theorem elim (a b c u v w : Int) :
    (v-u)*alt (a^2) (b^2) (c^2) (u^2) (v^2) (w^2) =
    2*(b-a)*(w-u)*(w-v)*(a*v-b*u) +
    alt a b c u v w * ((v+u)*((b-a)*(w-u)+(c+a)*(v-u))) := by
  unfold alt
  grind

theorem subNZ {a b : Int} (h : a ≠ b) : a-b ≠ 0 := by omega

theorem proportional (a b c u v w : Int)
    (ab : b ≠ a) (wu : w ≠ u) (wv : w ≠ v)
    (low : alt a b c u v w = 0)
    (even : alt (a^2) (b^2) (c^2) (u^2) (v^2) (w^2) = 0) :
    a*v=b*u := by
  have e := elim a b c u v w
  rw [low,even] at e
  have z : 2*(b-a)*(w-u)*(w-v)*(a*v-b*u)=0 := by grind
  have nz : 2*(b-a)*(w-u)*(w-v) ≠ 0 :=
    Int.mul_ne_zero (Int.mul_ne_zero (Int.mul_ne_zero (by decide)
      (subNZ ab)) (subNZ wu)) (subNZ wv)
  have h := (Int.mul_eq_zero.mp z).resolve_left nz
  omega

theorem scale (a b c u v w : Int) :
    u^4 * sixth a b c u v w =
    u^2 * alt ((a*u)^2) ((b*u)^2) ((c*u)^2) (u^4) (v^4) (w^4) +
          alt ((a*u)^4) ((b*u)^4) ((c*u)^4) (u^2) (v^2) (w^2) := by
  unfold sixth alt
  grind

theorem factor (a b c u v w : Int) (bv : b*u=a*v) (cw : c*u=a*w) :
    u^4 * sixth a b c u v w =
    a^2*(u^2-a^2)*(v^2-u^2)*(w^2-u^2)*(w^2-v^2) := by
  rw [scale,bv,cw]
  unfold alt
  grind

theorem six (a b c u v w : Int)
    (ab : b ≠ a) (ac : c ≠ a) (na : a ≠ 0)
    (uv : v^2 ≠ u^2) (uw : w^2 ≠ u^2) (vw : w^2 ≠ v^2) (au : u^2 ≠ a^2)
    (low : alt a b c u v w = 0)
    (even : alt (a^2) (b^2) (c^2) (u^2) (v^2) (w^2) = 0) :
    sixth a b c u v w ≠ 0 := by
  have bv := proportional a b c u v w ab (by grind) (by grind) low even
  have cw := proportional a c b u w v ac (by grind) (by grind)
    (by unfold alt at *; grind) (by unfold alt at *; grind)
  have eq := factor a b c u v w bv.symm cw.symm
  intro h
  rw [h,Int.mul_zero] at eq
  have nz : a^2*(u^2-a^2)*(v^2-u^2)*(w^2-u^2)*(w^2-v^2) ≠ 0 :=
    Int.mul_ne_zero (Int.mul_ne_zero (Int.mul_ne_zero (Int.mul_ne_zero
      (by rw [Int.pow_succ,Int.pow_one];exact Int.mul_ne_zero na na)
      (subNZ au)) (subNZ uv))
      (subNZ uw)) (subNZ vw)
  exact nz eq.symm

#print axioms proportional
#print axioms factor
#print axioms six
end Wall
