import Prime
import Gap

/-!
# The gap forces a free progression

Only the iteration counts are calculated in a finite field. All the ports
are obtained from the original exchange. No field structure, assignment
of colours, or separate evaluation hypothesis on ports is used.
-/
namespace Universal.Exchange
open Forcing.Progression
noncomputable section
variable {A : Type} [Zero A] (L : Exchange (Option A))

/-- A nonzero port killed by a prime p has no earlier positive return. -/
private theorem lower_prime {p : ℕ} (hp : p.Prime) (y : A)
    (hy : y ≠ 0) (py : N L.T p y = 0) (i : ℕ) (hi : 0 < i) (lt : i < p) :
    N L.T i y ≠ 0 := by
  rcases L.period_dichotomy y hy with free | ⟨q,_,hq,ret⟩
  · exact free i hi
  · have dv := (ret p).mp py
    rcases (Nat.dvd_prime hp).mp dv with h | h
    · omega
    · intro iz
      have le := Nat.le_of_dvd hi ((ret i).mp iz)
      omega

/-- Apply scaling with the pole itself equal to the kth port. This
computes its square response directly, without selecting an inverse. -/
theorem cycle_square (e : A) (he : e ≠ 0) {p : ℕ} (hp : p.Prime)
    (ret : N L.T p e = 0) (k : ℕ) (hk : k < p) :
    L.imageOf none (some 0) (some e) (some (N L.T (k^2) e)) := by
  by_cases h : k = 0
  · subst k
    exact Or.inl rfl
  have pos := Nat.pos_of_ne_zero h
  have ne := L.lower_prime hp e he ret k pos hk
  have eq := L.limited p p (L.lower_prime hp) (N L.T k e) e k ne he ret pos hk.le ne
  rw [L.vf ne,nest L.generated,← pow_two] at eq
  refine Or.inr ⟨some (N L.T k e),by simp,fun h => ne (Option.some.inj h),?_⟩
  rw [L.point]
  exact (L.dp ne he).trans (congrArg some eq.symm)

/-- If the two indices and one more step return to zero, the exchange
in the definition of the gap pairs their ports. -/
theorem cycle_mirror (e : A) (he : e ≠ 0) (a b : ℕ)
    (ret : N L.T (b+a+1) e = 0) :
    L.s none (L.s (some 0) (L.s none (some 0) (some e)) none)
      (some (N L.T a e)) = some (N L.T b e) := by
  have ne : L.R 0 e ≠ 0 := by
    intro h
    exact he ((L.rr 0 e).symm.trans (by rw [h,L.r0]))
  have center : L.s (some 0) (some (L.R 0 e)) none = some (L.mid (L.R 0 e)) := by
    apply L.reciprocal (show none ≠ some (L.mid (L.R 0 e)) by simp)
      (fun d => ne (Option.some.inj d.symm))
    rw [L.point,L.mid_spec]
  have off : N L.T (b+a) e = L.R 0 e := by
    have h := L.reverse (L.R 0 e) 0
    rw [L.t0,L.rr,L.r0] at h
    apply L.uniqueT _ _ e
    rw [advance L.generated,ret,h]
  have back (x : A) : L.T x (L.R 0 x) = 0 := by
    have h := L.reverse x 0
    rw [L.t0,L.r0] at h
    exact h
  have ev : L.T (L.R 0 e) (L.R 0 (N L.T a e)) = N L.T b e := by
    rw [← off,L.generated.powers,Function.iterate_add_apply,← L.generated.powers e a,back]
    rfl
  rw [L.point 0 e,center,L.point]
  apply congrArg some
  simpa only [T,L.rr] using ev

/-- A finite progression violates the gap in its own frame. -/
theorem cycle_obstruction (e : A) (he : e ≠ 0) {p : ℕ} (hp : p.Prime)
    (ret : ∀ k : ℕ, N L.T k e = 0 ↔ p ∣ k) :
    ¬ L.gap none (some 0) (some e) := by
  let _ : Fact p.Prime := ⟨hp⟩
  obtain ⟨x,y,h⟩ := ZMod.sq_add_sq p (-1)
  have hit : N L.T p e = 0 := (ret p).mpr (dvd_refl _)
  intro gap
  apply gap _ _ (L.cycle_square e he hp hit y.val y.val_lt)
    (L.cycle_square e he hp hit x.val x.val_lt)
  apply L.cycle_mirror e he
  apply (ret _).mpr
  apply (ZMod.natCast_eq_zero_iff _ _).mp
  rw [Nat.cast_add,Nat.cast_add,Nat.cast_pow,Nat.cast_pow,
    ZMod.natCast_zmod_val,ZMod.natCast_zmod_val,Nat.cast_one,h,neg_add_cancel]

theorem free_of_gap (e : A) (he : e ≠ 0) (g : L.gap none (some 0) (some e)) :
    Free L.T e := by
  rcases L.period_dichotomy e he with free | ⟨p,hp,_,ret⟩
  · exact free
  · exact (L.cycle_obstruction e he hp ret g).elim

end
end Universal.Exchange
#print axioms Universal.Exchange.cycle_square
#print axioms Universal.Exchange.cycle_mirror
#print axioms Universal.Exchange.cycle_obstruction
#print axioms Universal.Exchange.free_of_gap
