import Repeat
import Mathlib.Tactic.Abel

/-! The mixed class has exactly the claimed order already for common
shifts alone. All steps work with abelian groups, even with torsion. -/
namespace Forcing.Reconstruction.Copies.Repeat
noncomputable section

def common (m : ℤ) : Submodule ℤ Words :=
  Submodule.span ℤ {e | ∃ x y : Bag,
    e = atom (x+y) + atom (x-y) - (atom (label m + H x) + atom (label m + H y))}

theorem common_le (m : ℤ) : common m ≤ integral m := by
  apply Submodule.span_le.mpr
  rintro _ ⟨x,y,rfl⟩
  exact Submodule.subset_span (.inr ⟨x,y,.inl rfl⟩)

section
variable {G : Type*} [AddCommGroup G] {f : Bag → G}

def residue (f : Bag → G) (x y : Bag) : G := f (x+y) - f x - f y

theorem residue_repeat (zero : f 0 = 0)
    (pool : ∀ x y, f (x+y) + f (x-y) = (f x + f x) + (f y + f y))
    (m : ℤ) (a y : Bag) :
    (2:ℤ) • residue f (m • a) y = m • (2:ℤ) • residue f a y := by
  let B (x : Bag) := residue f x y
  have bz : B 0 = 0 := by simp [B,residue,zero]
  have j (u v : Bag) : B (u+v) + B (u-v) = B u + B u := by
    have p := pool (u+y) v
    rw [add_right_comm u y v,show u+y-v=u-v+y by abel] at p
    unfold B residue
    calc
      _ = (f (u+v+y) + f (u-v+y)) - (f (u+v) + f (u-v)) - (f y + f y) := by abel
      _ = _ := by rw [p,pool u v]; abel
  have odd (u : Bag) : B (-u) = -B u := by
    have e := j 0 u
    rw [zero_add,zero_sub,bz,zero_add] at e
    exact eq_neg_of_add_eq_zero_left (by rw [add_comm,e])
  have add (u v : Bag) : (2:ℤ) • B (u+v) = (2:ℤ) • B u + (2:ℤ) • B v := by
    rw [two_smul,two_smul,two_smul,← j u v,← j v u,add_comm v u,← neg_sub,odd]
    abel
  let F : Bag →+ G := ⟨⟨fun x => (2:ℤ) • B x,by rw [bz,smul_zero]⟩,add⟩
  exact map_zsmul F m a

theorem residue_zero {z : Bag} (zero : f 0 = 0)
    (rule : ∀ x y, f (x+y)+f (x-y)=f (z+H x)+f (z+H y)) (v : Bag) :
    (2:ℤ) • residue f z v = 0 ∧
    ∀ x y, f (x+y) + f (x-y) = (f x + f x) + (f y + f y) := by
  have dark : f z + f z = 0 := by
    have a := rule 0 0
    rw [hz,add_zero,add_zero,sub_zero,zero,zero_add] at a
    exact a.symm
  have left (u : Bag) : f (z+H u) = f u + f u - f z := by
    have a := rule u 0
    rw [hz,add_zero,sub_zero,add_zero] at a
    rw [a,add_sub_cancel_right]
  have pool (x y : Bag) : f (x+y) + f (x-y) = (f x + f x) + (f y + f y) := by
    rw [rule,left,left]
    calc
      _ = f x + f x + (f y + f y) - (f z + f z) := by abel
      _ = _ := by rw [dark,sub_zero]
  refine ⟨?_,pool⟩
  have even (x : Bag) : f (-x) = f x := by
    have a := pool 0 x
    rw [zero_add,zero_sub,zero,zero_add,zero_add] at a
    exact add_left_cancel a
  have scaled (x : Bag) : f (H x)+f (H x) = (f x+f x)+(f x+f x) := by
    have a := pool z (H x)
    rw [sub_eq_add_neg,← reversed,left,left,even,dark,zero_add] at a
    rw [← a]
    calc
      _ = (f x+f x)+(f x+f x) - (f z+f z) := by abel
      _ = _ := by rw [dark,sub_zero]
  have dbl : f (v+v) = (f v+f v)+(f v+f v) := by
    simpa only [sub_self,zero,add_zero] using pool v v
  have back : f (z-(v+v)) = f (v+v)-f z := by
    rw [sub_eq_add_neg,← square,left,scaled,dbl]
  have e := pool (z-v) v
  rw [sub_add_cancel,sub_sub,back] at e
  have k : f (z-v)+f (z-v) = f v+f v := by
    apply add_right_cancel (b := f v+f v)
    rw [←e,dbl]
    abel
  have p := pool z v
  rw [dark,zero_add] at p
  have y : f (z+v) = f (z-v) := add_right_cancel (p.trans k.symm)
  rw [two_smul,residue,y]
  calc
    _ = (f (z-v)+f (z-v)) - (f z+f z) - (f v+f v) := by abel
    _ = _ := by rw [k,dark,sub_zero,sub_self]

end

theorem common_upper (m : ℤ) : (2*m) • mixed ∈ common m := by
  let π := (common m).mkQ
  let f (v : Bag) := π (atom v) - π (atom 0)
  have zero : f 0 = 0 := sub_self _
  have rule (x y : Bag) :
      f (x+y)+f (x-y)=f (label m+H x)+f (label m+H y) := by
    let w := atom (x+y) + atom (x-y) - (atom (label m + H x) + atom (label m + H y))
    have mem : w ∈ common m := Submodule.subset_span ⟨x,y,rfl⟩
    have k : π w = 0 := (Submodule.Quotient.mk_eq_zero _).mpr mem
    unfold w at k
    rw [map_sub,map_add,map_add,sub_eq_zero] at k
    unfold f
    rw [sub_add_sub_comm,k,sub_add_sub_comm]
  have lab : label m = m • isMark := by
    funext i; fin_cases i <;> simp [label,isMark]
  obtain ⟨nul,pool⟩ := residue_zero zero rule bothMark
  rw [lab,residue_repeat zero pool] at nul
  have mixed_image : π mixed = residue f isMark bothMark := by
    simp only [mixed,gap,f,residue,map_sub]
    abel
  apply (Submodule.Quotient.mk_eq_zero _).mp
  change π ((2*m) • mixed) = 0
  rw [map_smul,mixed_image,mul_comm,mul_smul,nul]

/-- The same exact order holds if both shifted rules are allowed. -/
theorem exact_order (m k : ℤ) :
    (k • mixed ∈ common m ↔ 2*m ∣ k) ∧
    (k • mixed ∈ integral m ↔ 2*m ∣ k) := by
  have lt : k • mixed ∈ integral m → 2*m ∣ k := fun h => minimum (.inr h)
  have gt : 2*m ∣ k → k • mixed ∈ common m := by
    rintro ⟨a,rfl⟩
    rw [mul_comm,mul_smul]
    exact Submodule.smul_mem _ a (common_upper m)
  exact ⟨⟨fun h => lt (common_le m h),gt⟩,⟨lt,fun h => common_le m (gt h)⟩⟩

def one (m : ℤ) : Submodule ℤ Words :=
  Submodule.span ℤ {e | ∃ x y : Bag,
    e = atom (x+y) + atom (x-y) - (atom (label m + H x) + atom (H y))}

theorem one_le (m : ℤ) : one m ≤ integral m := by
  apply Submodule.span_le.mpr
  rintro _ ⟨x,y,rfl⟩
  exact Submodule.subset_span (.inr ⟨x,y,.inr rfl⟩)

/-- H² = −2 is sufficient to eliminate the odd part over arbitrary
abelian targets, without cancellation of repeated copies. -/
theorem right_shift {G : Type*} [AddCommGroup G] {f : Bag → G} {z : Bag}
    (rule : ∀ x y, f (x+y)+f (x-y)=f (z+H x)+f (H y))
    (v : Bag) : f (z+H v) = f (H v) := by
  have dark : f z = f 0 := by
    have e := rule 0 0
    rw [hz,add_zero,sub_zero,add_zero] at e
    exact (add_right_cancel e).symm
  have even : f (-(H v)) = f (H v) := by
    have a := rule 0 v
    have b := rule 0 (-v)
    rw [zero_add,zero_sub] at a
    rw [zero_add,zero_sub,neg_neg,add_comm (f (-v)),reversed] at b
    exact add_left_cancel (b.symm.trans a)
  have s := rule 0 (H v)
  rw [zero_add,zero_sub,hz,add_zero,dark,even,square] at s
  have u := rule (-v) v
  rw [neg_add_cancel,sub_eq_add_neg,← neg_add,← s] at u
  have p : f (z+H (-v)) = f (H v) := add_right_cancel u.symm
  have q := rule (-v) 0
  rw [add_zero,sub_zero,hz,p] at q
  have r := rule 0 v
  rw [zero_add,zero_sub,hz,add_zero,dark,add_comm (f 0),← q] at r
  have symm : f v = f (-v) := add_right_cancel r
  have t := rule v 0
  rw [add_zero,sub_zero,hz,symm,q] at t
  exact (add_right_cancel t).symm

theorem common_le_one (m : ℤ) : common m ≤ one m := by
  let π := (one m).mkQ
  let f (v : Bag) := π (atom v)
  have rule (x y : Bag) :
      f (x+y)+f (x-y)=f (label m+H x)+f (H y) := by
    let w := atom (x+y) + atom (x-y) - (atom (label m + H x) + atom (H y))
    have mem : w ∈ one m := Submodule.subset_span ⟨x,y,rfl⟩
    have k : π w = 0 := (Submodule.Quotient.mk_eq_zero _).mpr mem
    unfold w at k
    rw [map_sub,map_add,map_add,sub_eq_zero] at k
    exact k
  apply Submodule.span_le.mpr
  rintro _ ⟨x,y,rfl⟩
  apply (Submodule.Quotient.mk_eq_zero (one m)).mp
  rw [← Submodule.mkQ_apply,map_sub,map_add,map_add,sub_eq_zero]
  change f (x+y)+f (x-y)=f (label m+H x)+f (label m+H y)
  rw [right_shift rule y,rule]

theorem exact_once (m k : ℤ) : k • mixed ∈ one m ↔ 2*m ∣ k :=
  ⟨fun h => minimum (.inr (one_le m h)),
   fun h => common_le_one m ((exact_order m k).1.mpr h)⟩

end
end Forcing.Reconstruction.Copies.Repeat
#print axioms Forcing.Reconstruction.Copies.Repeat.residue_zero
#print axioms Forcing.Reconstruction.Copies.Repeat.common_upper
#print axioms Forcing.Reconstruction.Copies.Repeat.exact_order
#print axioms Forcing.Reconstruction.Copies.Repeat.right_shift
#print axioms Forcing.Reconstruction.Copies.Repeat.exact_once
