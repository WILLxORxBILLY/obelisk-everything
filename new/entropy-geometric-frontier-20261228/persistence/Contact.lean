import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! Two exchanges of flat selectors in a length-three statistic.
  At the first two consecutive ticks b,c are the base answers, x,y
  insert one flat contrast, g,h insert the second. Lowercase l,r,s
  denote the analogous values at the delayed tick. -/
set_option autoImplicit false
namespace Contact
open Finset
def delta (b c l x y r g h s : ℤ) :=
  (b+x+g)*(c+y+h)*(l+r+s) - (b+x)*(c+y)*(l+r) -
  (b+g)*(c+h)*(l+s) + b*c*l

/-- Terms in which the exceptional name occurs only at the delayed
    tick would require two adjacent different flat names. -/
theorem extract (b c l x y r g h s db dc dl : ℤ)
    (other : g*dc + h*db = 0) (adj : x*h = 0) (adj' : g*y = 0) :
    delta (b+db) (c+dc) (l+dl) x y r g h s - delta b c l x y r g h s =
    (x*dc+y*db)*s := by
  unfold delta
  linear_combination r * other + dl * adj + dl * adj'

variable {T : Type} [Fintype T] [DecidableEq T]
/-- If each edge occurs once, equality of the extracted correlations
    identifies the shifted samples without dividing by a spectrum. -/
theorem align (u v : T) (test : T → ℤ)
    (h : ∑ t : T, ((if t = u then (1:ℤ) else 0) -
        (if t = v then (1:ℤ) else 0)) * test t = 0) : test u = test v := by
  simpa [sub_mul, sum_sub_distrib, ite_mul, sub_eq_zero] using h

/-- A repeated phase cannot support a larger alphabet than the repeat gap.
    Encode the remote flat names by the sample at the given delay. -/
theorem gap {G : Type} [Fintype G] (p : ℕ) (hp : 0 < p) (read : ℕ → G)
    (seen : Function.Surjective read) (rep : ∀ n, read (n+p) = read n) :
    Fintype.card G ≤ p := by
  have onto : Function.Surjective (fun i : Fin p => read i.val) := by
    intro g
    obtain ⟨n,rfl⟩ := seen g
    suffices ∀ k, ∃ i : Fin p, read i.val = read k from this n
    intro k
    induction k using Nat.strong_induction_on with
    | ind k ih =>
      by_cases h : k < p
      · exact ⟨⟨k,h⟩,rfl⟩
      obtain ⟨i,e⟩ := ih (k-p) (by omega)
      exact ⟨i, e.trans ((rep (k-p)).symm.trans (by rw [Nat.sub_add_cancel (by omega)]))⟩
  simpa using Fintype.card_le_of_surjective _ onto

/-- Every flat with one edge per rank has q/2 blocks, each of which
    must be at least the number of remote names long. -/
theorem no_single (q n remote len : ℕ) (pos : 0 < q) (small : 2*n < remote)
    (long : remote*q ≤ 2*len) (mass : len = n*q) : False := by
  have h := Nat.mul_lt_mul_of_pos_right small pos
  rw [mul_assoc,← mass] at h
  omega

theorem ceiling {F : Type} [Fintype F] (blocks : F → ℕ) (q n curves : ℕ)
    (pos : 0 < q) (each : ∀ f, q ≤ blocks f)
    (room : ∑ f, blocks f ≤ curves*n*q) : Fintype.card F ≤ curves*n := by
  apply Nat.le_of_mul_le_mul_right _ pos
  apply le_trans _ room
  simpa using (sum_le_sum (s:=univ) (f:=fun _ => q) (g:=blocks) (fun f _ => each f))

theorem packet (n K : ℕ) (rooms : 286 ≤ 8*n) (slots : 512*n ≤ 2*K) :
    36 ≤ n ∧ 9216 ≤ K := by omega

#print axioms extract
#print axioms align
#print axioms gap
#print axioms no_single
#print axioms ceiling
#print axioms packet
end Contact
