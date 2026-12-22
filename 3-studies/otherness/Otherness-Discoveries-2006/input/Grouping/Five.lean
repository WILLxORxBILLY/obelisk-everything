import Counter

/-! Five silent pairs fix an alternating biadditive comparison on the four
signed record classes up to the value of one pair. The target may have torsion. -/
namespace Obelisk.Grouping.Bags
open Obelisk.Grouping.Orbit (H)

variable {G : Type*} [AddCommGroup G] {F : Bag → Bag → G}

private theorem expand (f : Bag → G) (add : ∀ x y, f (x+y) = f x + f y) (x : Bag) :
    f x = x 0 • f a + x 1 • f b + x 2 • f s + x 3 • f t := by
  let g : Bag →+ G := {
    toFun := f
    map_add' := add
    map_zero' := by simpa using (add 0 0).symm }
  have decomp : x = x 0 • a + x 1 • b + x 2 • s + x 3 • t := by
    funext i
    fin_cases i <;> simp [a,b,s,t]
  change g x = x 0 • g a + x 1 • g b + x 2 • g s + x 3 • g t
  exact (congrArg g decomp).trans (by simp only [map_add,map_zsmul])

/-- The vanishing of these five comparisons recovers the full signed table
without symmetry assumptions. -/
theorem five (L : ∀ x y z, F (x+y) z = F x z + F y z)
    (R : ∀ x y z, F x (y+z) = F x y + F x z) (diag : ∀ x, F x x = 0)
    (ab : F a b = 0) (st : F s t = 0) (sta : F (s-t) a = 0)
    (sab : F s (a-b) = 0) (tab : F t (a+b) = 0) (x y : Bag) :
    F x y = B x y • F s a := by
  have rev (u v : Bag) : F u v = -F v u := by
    have h := diag (u+v)
    rw [L,R,R,diag,diag,zero_add,add_zero] at h
    exact eq_neg_of_add_eq_zero_left h
  have ta : F t a = F s a := by
    have h := L (s-t) t a
    rwa [sub_add_cancel,sta,zero_add,eq_comm] at h
  have sb : F s b = F s a := by
    have h := R s (a-b) b
    rwa [sub_add_cancel,sab,zero_add,eq_comm] at h
  have tb : F t b = -F s a := by
    rw [R,ta,add_comm] at tab
    exact eq_neg_of_add_eq_zero_left tab
  have row (u : Bag) : F u y = y 0 • F u a + y 1 • F u b + y 2 • F u s + y 3 • F u t :=
    expand (F u) (R u) y
  have col : F x y = x 0 • F a y + x 1 • F b y + x 2 • F s y + x 3 • F t y :=
    expand (fun u => F u y) (fun u v => L u v y) x
  rw [col,row a,row b,row s,row t,rev b a,rev a s,rev a t,rev b s,rev b t,rev t s]
  simp [B,H,diag,ab,st,ta,sb,tb,add_smul,sub_smul,mul_smul,smul_add,smul_sub]
  abel

/-- Repetitions against a detect the annihilator of the remaining value. -/
theorem repeated_silence (L : ∀ x y z, F (x+y) z = F x z + F y z) (n : ℤ) :
    n • F s a = 0 ↔ F (n • s) a = 0 := by
  have h := expand (fun u => F u a) (fun u v => L u v a) (n • s)
  simpa [s,Pi.smul_apply] using (iff_of_eq (congrArg (· = 0) h.symm))

end Obelisk.Grouping.Bags
#print axioms Obelisk.Grouping.Bags.five
#print axioms Obelisk.Grouping.Bags.repeated_silence
