import Two

namespace Obelisk.History
open Universal

def height (u : Col) : ℕ := u.1.natAbs + u.2.natAbs + (u.1-u.2).natAbs

theorem descend (u : Col) (hp : u.1 ≠ 0) (hq : u.2 ≠ 0) (hne : u.1 ≠ u.2) :
    ∃ i, height (step i u) < height u := by
  obtain ⟨p,q⟩ := u
  have h : height (step .left (p,q)) < height (p,q) ∨
      height (step .right (p,q)) < height (p,q) ∨
      height (step .middle (p,q)) < height (p,q) := by
    simp only [height,step] at *
    omega
  rcases h with a|b|c
  · exact ⟨_,a⟩
  · exact ⟨_,b⟩
  · exact ⟨_,c⟩

theorem to_corner (u : Col) (z : P) (ne : u.1 ≠ 0 ∨ u.2 ≠ 0) (fit : fits u z) :
    ∃ w i, act i (run w z) = run w z := by
  generalize h : height u = n
  induction n using Nat.strong_induction_on generalizing u z with
  | ind n ih =>
    by_cases q : u.2 = 0
    · refine ⟨[],.left,?_⟩
      cases z with
      | none => rfl
      | some z =>
        have zero : u.1 = 0 := by simpa [fits,q] using fit
        exact ((ne.resolve_right (not_not.mpr q)) zero).elim
    by_cases p : u.1 = 0
    · refine ⟨[],.left,?_⟩
      cases z with
      | none => rfl
      | some z =>
        have t : z = 0 := by simpa [fits,p,q,eq_comm] using fit
        simp [run,act,t]
    by_cases r : u.1 = u.2
    · refine ⟨[],.right,?_⟩
      cases z with
      | none => rfl
      | some z =>
        have e : z = 1 := by
          change (u.1 : ℚ) = z * u.2 at fit
          rw [r] at fit
          exact mul_right_cancel₀ (show (u.2 : ℚ) ≠ 0 by exact_mod_cast q)
            (by rw [one_mul, ← fit])
        simp [run,act,e]
        norm_num
    obtain ⟨i,lo⟩ := descend u p q r
    have nz : (step i u).1 ≠ 0 ∨ (step i u).2 ≠ 0 := by
      obtain ⟨a,b⟩ := u
      cases i <;> simp only [step] at * <;> omega
    obtain ⟨w,j,eq⟩ := ih _ (lo.trans_eq h) _ _ nz (step_fits i u z fit) rfl
    exact ⟨w ++ [i],j,by simpa only [run_append,run] using eq⟩

theorem reduce_run (w : List Letter) : ∃ v, Reduced v ∧ ∀ x, run v x = run w x := by
  induction w with
  | nil => exact ⟨[],trivial,fun _ => rfl⟩
  | cons i w ih =>
    obtain ⟨v,hv,e⟩ := ih
    by_cases h : v.head? = some i
    · cases v with
      | nil => contradiction
      | cons j v =>
        have eq : j = i := Option.some.inj h
        subst j
        exact ⟨v,hv.2,fun x => by rw [run,← e,run,twice]⟩
    · exact ⟨i::v,⟨h,hv⟩,fun x => congrArg (act i) (e x)⟩

theorem one_fails (z : P) :
    ∃ u v, Reduced u ∧ Reduced v ∧ u ≠ v ∧ run u z = run v z := by
  have witness : ∃ w i, act i (run w z) = run w z := by
    cases z with
    | none => exact ⟨[],.left,rfl⟩
    | some z =>
      apply to_corner (z.num,(z.den : ℤ))
      · exact .inr (by simp [z.den_ne_zero])
      · change (z.num : ℚ) = z * (↑(z.den : ℤ) : ℚ)
        push_cast
        exact (div_eq_iff (by exact_mod_cast z.den_ne_zero : (z.den : ℚ) ≠ 0)).mp z.num_div_den
  obtain ⟨w,i,eq⟩ := witness
  obtain ⟨u,hu,eu⟩ := reduce_run (i::w)
  obtain ⟨v,hv,ev⟩ := reduce_run w
  refine ⟨u,v,hu,hv,?_,by rw [eu,ev,run,eq]⟩
  intro h
  obtain ⟨j,moved⟩ := nontrivial i [] ⟨by simp,trivial⟩
  let p := probe j
  have r := eu (run w.reverse p)
  rw [h,ev,run] at r
  have back := undo w.reverse p
  rw [List.reverse_reverse] at back
  rw [back] at r
  exact moved r.symm

end Obelisk.History
#print axioms Obelisk.History.one_fails
