import Common

/-! The Reciprocity Theorem. The matrix entries on partner witnesses
have opposite signs. Commutation with a permutation means simultaneous
invariance of both indices. The entries need no addition or multiplication. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W K : Type} [Neg K] (B : Algebra W) {d : W} {xs zs : List W}

structure OddKernel (d : W) (xs zs : List W) (M : W → W → K) : Prop where
  left : ∀ t s, B.Sees d t → B.Sees d s → M (B.join t d) s = -M t s
  right : ∀ t s, B.Sees d t → B.Sees d s → M t (B.join s d) = -M t s
  moves : ∀ a ∈ xs, ∀ t s, B.Sees d t → B.Sees d s →
    M (B.join t a) (B.join s a) = M t s
  signs : ∀ b ∈ zs, ∀ t s, B.Sees d t → B.Sees d s →
    M (B.shear d b t) (B.shear d b s) = M t s

private theorem move_sum (x y z : W) :
    B.join x (B.join y z) = B.join (B.join x y) z := by
  apply B.sep
  intro p
  simp only [B.law,Bool.xor_assoc]

private theorem kernel_span (neg : ∀ w : K, - -w = w) (hx : B.Silent xs d)
    {M : W → W → K} (m : B.OddKernel d xs zs M) {u : W}
    (hu : B.InSpan (d :: xs) u) :
    B.test d u = false ∧ ∀ t s, B.Sees d t → B.Sees d s →
      M (B.join t u) (B.join s u) = M t s := by
  apply hu (fun a => B.test d a = false ∧
    ∀ t s, B.Sees d t → B.Sees d s → M (B.join t a) (B.join s a) = M t s)
  · intro y h
    have empty (t : W) : B.join t y = t := by
      apply B.sep
      intro p
      rw [B.law,h,Bool.xor_false]
    exact ⟨(B.sym d y).trans (h d), fun t s _ _ => by rw [empty,empty]⟩
  · intro y hy
    rcases List.mem_cons.mp hy with rfl|e
    · refine ⟨B.diag _,?_⟩
      intro t s ht hs
      rw [m.left _ _ ht (B.mate hs).1,m.right _ _ ht hs,neg]
    · exact ⟨(B.sym d y).trans (hx y e),m.moves y e⟩
  · rintro y z ⟨ey,cy⟩ ⟨ez,cz⟩
    refine ⟨by rw [B.second,ey,ez]; rfl,?_⟩
    intro t s ht hs
    rw [B.move_sum,B.move_sum,cz _ _ (B.add_closed ey ht) (B.add_closed ey hs),cy t s ht hs]

private theorem mismatch {M : W → W → K} (m : B.OddKernel d xs zs M)
    {t s b : W} (ht : B.Sees d t) (hs : B.Sees d s)
    (mb : b ∈ zs) (h : B.test t b ≠ B.test s b) : -M t s = M t s := by
  have e := m.signs b mb t s ht hs
  cases i : B.test t b <;> cases j : B.test s b
  · exact False.elim (h (i.trans j.symm))
  · simpa only [shear,i,j,Bool.false_eq_true,ite_false,ite_true,m.right _ _ ht hs] using e
  · simpa only [shear,i,j,Bool.false_eq_true,ite_false,ite_true,m.left _ _ ht hs] using e
  · exact False.elim (h (i.trans j.symm))

/-- One asymmetry already identifies the direction of a common root. -/
theorem asymmetric_direction (neg : ∀ w : K, - -w = w)
    (unique : ∀ a b : K, -a = a → -b = b → a = b)
    (hx : B.Silent xs d) {M : W → W → K} (m : B.OddKernel d xs zs M)
    {t s : W} (ht : B.Sees d t) (hs : B.Sees d s) (ne : M t s ≠ M s t) :
    B.Silent (d :: zs) (B.join t s) ∧ ¬B.InSpan (d :: xs) (B.join t s) := by
  constructor
  · intro b mb
    rw [B.second]
    rcases List.mem_cons.mp mb with rfl|e
    · rw [show B.test b t = true from ht,show B.test b s = true from hs]; rfl
    · have eq : B.test t b = B.test s b := by
        apply Classical.byContradiction
        intro h
        exact ne (unique _ _ (B.mismatch m ht hs e h) (B.mismatch m hs ht e (Ne.symm h)))
      rw [B.sym b t,B.sym b s,eq,Bool.xor_self]
  · intro inside
    have swap := (B.kernel_span neg hx m inside).2 t s ht hs
    have left : B.join t (B.join t s) = s := by
      apply B.sep
      intro p
      rw [B.law,B.law]
      cases B.test t p <;> cases B.test s p <;> rfl
    have right : B.join s (B.join t s) = t := by
      apply B.sep
      intro p
      rw [B.law,B.law]
      cases B.test t p <;> cases B.test s p <;> rfl
    rw [left,right] at swap
    exact ne swap.symm

theorem asymmetric_scalar (neg : ∀ w : K, - -w = w)
    (unique : ∀ a b : K, -a = a → -b = b → a = b)
    (hx : B.Silent xs d) (hz : B.Silent zs d)
    {M : W → W → K} (m : B.OddKernel d xs zs M)
    {t s : W} (ht : B.Sees d t) (hs : B.Sees d s) (ne : M t s ≠ M s t) :
    ∃ v, B.Shares d xs zs (B.step d (B.join t s) v) := by
  obtain ⟨hu,out⟩ := B.asymmetric_direction neg unique hx m ht hs ne
  obtain ⟨v,hv,hit⟩ := B.witness_outside out
  exact ⟨v,B.shared_step hz hu hv hit⟩

end Response.Algebra
#print axioms Response.Algebra.asymmetric_direction
#print axioms Response.Algebra.asymmetric_scalar
