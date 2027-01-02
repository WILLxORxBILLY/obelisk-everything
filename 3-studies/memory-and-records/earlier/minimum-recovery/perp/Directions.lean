import Perp
import Covariant

namespace Directions
open Balance Detector Covariant Forcing
noncomputable section

def pattern (v : Raw) (u : {u : Raw // dot u u = 1}) := dot v u.val = 0

theorem extend_test {v w : Raw} (h : pattern v = pattern w) (u : Raw)
    (hu : dot v u = 0) : dot w u = 0 := by
  by_cases hz : dot u u = 0
  · unfold dot at hz
    have x : u.x = 0 := by nlinarith [sq_nonneg u.y,sq_nonneg u.z]
    have y : u.y = 0 := by nlinarith [sq_nonneg u.x,sq_nonneg u.z]
    have z : u.z = 0 := by nlinarith [sq_nonneg u.x,sq_nonneg u.y]
    simp [dot,x,y,z]
  let r := Real.sqrt (dot u u)
  have hr : r^2 = dot u u := Real.sq_sqrt (by unfold dot; nlinarith [sq_nonneg u.x,sq_nonneg u.y,sq_nonneg u.z])
  have hn : r ≠ 0 := by intro e; apply hz; rw [← hr,e]; norm_num
  let a : Raw := ⟨u.x/r,u.y/r,u.z/r⟩
  have ha : dot a a = 1 := by
    have e : dot a a = dot u u / r^2 := by simp only [a,dot]; field_simp
    rw [e,hr,div_self hz]
  have line (b : Raw) : dot b a = dot b u / r := by simp only [dot,a]; ring
  have hh : pattern v ⟨a,ha⟩ := by change dot v a = 0; rw [line,hu,zero_div]
  rw [h] at hh
  change dot w a = 0 at hh
  rw [line] at hh
  exact (div_eq_zero_iff.mp hh).resolve_right hn

theorem unit_line {v w : Raw} (hv : dot v v = 1) (hw : dot w w = 1) :
    pattern v = pattern w ↔ w = v ∨ w = rev v := by
  constructor
  · intro h
    let a := dot v w
    let u : Raw := ⟨w.x-a*v.x,w.y-a*v.y,w.z-a*v.z⟩
    have p : dot v u = 0 := by
      have e : dot v u = dot v w - a * dot v v := by simp only [dot,u]; ring
      rw [e,hv,mul_one]; exact sub_self _
    have z : dot u u = 0 := by
      have e : dot u u = dot w u - a * dot v u := by simp only [dot,u]; ring
      rw [e,extend_test h u p,p]; ring
    have k : a^2 = 1 := by
      have e : dot w u = dot w w - a * dot v w := by simp only [dot,u]; ring
      rw [extend_test h u p,hw] at e
      change 0 = 1 - a * a at e
      nlinarith
    unfold dot at z
    have x : u.x = 0 := by nlinarith [sq_nonneg u.y,sq_nonneg u.z]
    have y : u.y = 0 := by nlinarith [sq_nonneg u.x,sq_nonneg u.z]
    have t : u.z = 0 := by nlinarith [sq_nonneg u.x,sq_nonneg u.y]
    have eq : w = (⟨a*v.x,a*v.y,a*v.z⟩ : Raw) := by
      have eqs : w.x = a*v.x ∧ w.y = a*v.y ∧ w.z = a*v.z :=
        ⟨sub_eq_zero.mp x,sub_eq_zero.mp y,sub_eq_zero.mp t⟩
      exact (show (⟨w.x,w.y,w.z⟩ : Raw) = ⟨a*v.x,a*v.y,a*v.z⟩ by rw [eqs.1,eqs.2.1,eqs.2.2])
    rcases sq_eq_one_iff.mp k with h1|h1
    · left; simpa [h1] using eq
    · right; simpa [h1,rev] using eq
  · rintro (rfl|rfl)
    · rfl
    · funext u
      simp only [pattern]
      rw [show dot (rev v) u.val = -dot v u.val by unfold rev dot; ring,neg_eq_zero]

def responseOf (b : Bool) (v w : Raw) :=
  if b then response v w else (1 + dot v w)/2
def allTies (b : Bool) (v w : Raw) := responseOf b v w = 1/2
def value (b : Bool) := responseOf b Tie.n w0

theorem same_ties : allTies false = allTies true := by
  funext v w
  simp only [allTies,responseOf,Bool.false_eq_true,↓reduceIte,tie_iff]
  exact propext ⟨by intro h; linarith, by intro h; linarith⟩

theorem incomplete : ¬ Recovers allTies value := by
  apply (split_iff _ _).mp
  apply split_of_witness
  refine ⟨false,true,same_ties,?_⟩
  simp only [value,responseOf,Bool.false_eq_true,↓reduceIte,
    different.2.2.1,different.2.2.2.1]
  norm_num
end
end Directions
#print axioms Directions.unit_line
#print axioms Directions.same_ties
#print axioms Directions.incomplete
