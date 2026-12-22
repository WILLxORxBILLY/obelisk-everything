import Common

/-! Common directions from ordinary inequality. L and R are two
distinct inputs. Each remaining name i contributes a shift L+i and
a control R+i. We also characterize the raw table needed when only
the entry L,R is known. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {L R i j d : W}

theorem anchor_cross (e : B.test L R = true) (i j : W) :
    B.test (B.join L i) (B.join R j) =
      !(B.test L j ^^ B.test i R ^^ B.test i j) := by
  rw [B.law,B.second,B.second,e]
  cases B.test L j <;> cases B.test i R <;> cases B.test i j <;> rfl

theorem anchors_dual (e : B.test L R = true)
    (left : B.test L j = true) (right : B.test i R = true) :
    B.test (B.join L i) (B.join R j) = !(B.test i j) := by
  rw [B.anchor_cross e,left,right]
  cases B.test i j <;> rfl

theorem anchors_iff (e : B.test L R = true) (S : W → Prop) :
    (∀ x y, S x → S y →
      (B.test (B.join L x) (B.join R y) = true ↔ x = y)) ↔
      (∀ x, S x → B.test L x = B.test x R) ∧
      (∀ x y, S x → S y → x ≠ y → (B.test x y = true ↔ B.test L x = B.test L y)) := by
  constructor
  · intro h
    have eq (x) (sx : S x) : B.test L x = B.test x R := by
      have m := (h x x sx sx).mpr rfl
      rw [B.anchor_cross e,B.diag] at m
      cases a : B.test L x <;> cases b : B.test x R <;> rw [a,b] at m <;> first | rfl | contradiction
    refine ⟨eq,?_⟩
    intro x y sx sy ne
    have m := Bool.eq_false_iff.mpr (fun p => ne ((h x y sx sy).mp p))
    rw [B.anchor_cross e,← eq x sx] at m
    revert m
    generalize B.test L x = a
    generalize B.test L y = b
    generalize B.test x y = c
    revert a b c
    decide +kernel
  · rintro ⟨eq,pair⟩ x y sx sy
    rw [B.anchor_cross e,← eq x sx]
    by_cases h : x = y
    · subst y
      simp [B.diag x]
    · have p := pair x y sx sy h
      simp only [h,iff_false]
      revert p
      generalize B.test L x = a
      generalize B.test L y = b
      generalize B.test x y = c
      revert a b c
      decide +kernel

/-- Reserving the direction for i gives a phase compatible with every
other address. All hypotheses concern individual raw readings. -/
theorem reserve_name (lr : B.test L R = true) (li : B.test L i = true)
    (ir : B.test i R = true) (lj : B.test L j = true) (jr : B.test j R = true)
    (ij : B.test i j = true)
    (dl : B.Sees d L) (dr : B.Sees d R) (di : B.Sees d i) (dj : B.Sees d j) :
    B.Shares d [B.join L j] [B.join R j] (B.step d (B.join L i) (B.join R i)) := by
  unfold Sees at *
  have dual := B.anchors_dual lr li ir
  rw [B.diag] at dual
  apply B.shared_step _ _ _ dual
  · simp [Silent,B.sym _ d,B.second,dr,dj]
  · have m := B.anchors_dual lr lj ir
    rw [ij] at m
    have off : B.test d (B.join L i) = false := by rw [B.second,dl,di]; rfl
    simp [Silent,off,B.sym (B.join R j) (B.join L i),m]
  · have m := B.anchors_dual lr li jr
    rw [B.sym j i,ij] at m
    have off : B.test d (B.join R i) = false := by rw [B.second,dr,di]; rfl
    simp [Silent,off,m]

end Response.Algebra
#print axioms Response.Algebra.anchor_cross
#print axioms Response.Algebra.anchors_iff
#print axioms Response.Algebra.anchors_dual
#print axioms Response.Algebra.reserve_name
