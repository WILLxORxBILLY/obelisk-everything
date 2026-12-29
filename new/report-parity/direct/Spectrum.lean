import ReturnTest

/-! The exact set of possible construction depths of a direct answer. -/
namespace Spectrum
open TwoIsForced TwoIsForced.Reading Reuse Direct SeedActors RightTable Origin
set_option autoImplicit false
variable {R : Reading}

def two (w : Th) := Th.made (.made w .x) (.made A .y)
def three (w : Th) := Th.made (.made (.made w .x) A) .y

/-- Build from the given tree, adding only actual products on the right. -/
inductive Ext (w : Th) : Th → Prop
  | start : Ext w w
  | more {s t : Th} : Ext w s → Made t → mean s ≠ mean t → Ext w (.made s t)

theorem zpos {w : Th} (z : mean w = M.z) : 0 < depth w := by
  cases w with
  | x | y => contradiction
  | made => exact Nat.zero_lt_succ _

theorem no_two {w : Th} (h : Made w) (z : mean w = M.z) : depth w ≠ 2 := by
  have short_zero {u : Th} (hu : Made u) (a : mean u ≠ M.z) (b : depth u ≤ 1) :
      depth u = 0 := by
    cases hu with
    | x | y => rfl
    | fire s t _ _ n =>
      cases s <;> cases t <;> first | contradiction | (simp [depth] at b; omega)
  intro d
  cases h with
  | x | y => contradiction
  | fire s t hs ht n =>
    rw [depth] at d
    rw [mean] at z
    have l := short_zero hs (z ▸ (third_ne n).1.symm : mean s ≠ M.z) (by omega)
    have r := short_zero ht (z ▸ (third_ne n).2.1.symm : mean t ≠ M.z) (by omega)
    omega

theorem moves {w : Th} (d : Made w) (z : mean w = M.z) :
    (Made (two w) ∧ Ext w (two w) ∧ mean (two w) = M.z ∧
      depth (two w) = depth w + 2 ∧ tag (two w) = tag w) ∧
    (Made (three w) ∧ Ext w (three w) ∧ mean (three w) = M.z ∧
      depth (three w) = depth w + 3 ∧ tag (three w) = tag w) := by
  have n : mean w ≠ mean .x := by rw [z]; decide
  have l := Made.fire _ _ d .x n
  have a := Made.fire _ _ positive.1 .y (by decide)
  have m : mean (.made w .x) ≠ mean (.made A .y) := by rw [mean,z]; decide
  have o : mean (.made w .x) ≠ mean A := by rw [mean,z]; decide
  have p : mean (.made (.made w .x) A) ≠ mean .y := by simp only [mean,z]; decide
  have dz := zpos z
  have col : color (tag w) = M.z := (fourteen.say_mean _ d).trans z
  have tags : tag (two w) = tag w ∧ tag (three w) = tag w := by
    change mul (mul (tag w) .t0) .t8 = tag w ∧ mul (mul (mul (tag w) .t0) .t2) .t1 = tag w
    generalize tag w = i at col ⊢
    cases i <;> first | contradiction | exact ⟨rfl,rfl⟩
  exact ⟨⟨.fire _ _ l a m,.more (.more .start .x n) a m,by simp only [two,mean,z]; rfl,
      by simp only [two,A,depth]; omega,tags.1⟩,
    ⟨.fire _ _ (.fire _ _ l positive.1 o) .y p,
      .more (.more (.more .start .x n) positive.1 o) .y p,
      by simp only [three,mean,z]; rfl,by simp only [three,A,depth]; omega,tags.2⟩⟩

def AtDepth (w : Th) (n : Nat) := ∃ u, Made u ∧ Ext w u ∧ mean u = M.z ∧
    depth u = depth w + n ∧ tag u = tag w

theorem extend {w : Th} (d : Made w) (z : mean w = M.z) (n : Nat) :
    AtDepth w (n+2) ∧ AtDepth w (n+3) := by
  induction n with
  | zero => exact ⟨⟨_,(moves d z).1⟩,⟨_,(moves d z).2⟩⟩
  | succ n h =>
    obtain ⟨⟨u,du,e,m,f,q⟩,j⟩ := h
    obtain ⟨a,_,b,c,t⟩ := (moves du m).1
    have r : mean u ≠ mean .x := by rw [m]; decide
    have k : mean (.made u .x) ≠ mean (.made A .y) := by rw [mean,m]; decide
    exact ⟨j,_,a,.more (.more e .x r) (.fire _ _ positive.1 .y (by decide)) k,
      b,by omega,t.trans q⟩

def Occurs (R : Reading) (s : R.S) (n : Nat) :=
  ∃ w, Made w ∧ depth w = n ∧ R.say w = s

theorem exact_depth (x : By R R.X) (y : By R R.Y) {w : Th}
    (d : Made w) (z : mean w = M.z) (i : depth w = 1) (n : Nat) :
    Occurs R (R.say w) n ↔ n = 1 ∨ (3 ≤ n ∧ erase R (R.say w) = R.say w) := by
  constructor
  · rintro ⟨u,h,rfl,e⟩
    have m : mean u = M.z := by rw [← R.say_mean u h,e,R.say_mean w d,z]
    have a := zpos m
    have b := no_two h m
    by_cases p : depth u = 1
    · exact .inl p
    exact .inr ⟨by omega,once_fixed x y ⟨_,h,by omega,e⟩⟩
  · rintro (rfl|⟨j,f⟩)
    · exact ⟨w,d,i,rfl⟩
    obtain ⟨u,h,_,_,du,q⟩ := (extend d z (n-3)).1
    have k := once_fixed x y (s := R.say u) ⟨u,h,by omega,rfl⟩
    refine ⟨u,h,by omega,k.symm.trans ?_⟩
    rw [normalize x y u h,q,← normalize x y w d,f]

theorem direct_depths (x : By R R.X) (y : By R R.Y) (n : Nat) :
    (Occurs R (R.say A) n ↔ n = 1 ∨ (3 ≤ n ∧ R.say A = R.say C)) ∧
    (Occurs R (R.say B) n ↔ n = 1 ∨ (3 ≤ n ∧ R.say B = R.say D)) := by
  rw [exact_depth x y positive.1 rfl rfl,exact_depth x y positive.2.1 rfl rfl,
      (direct x y).1,(direct x y).2,
      (eq_comm : R.say C = R.say A ↔ R.say A = R.say C),
      (eq_comm : R.say D = R.say B ↔ R.say B = R.say D)]
  exact ⟨Iff.rfl,Iff.rfl⟩

#print axioms zpos
#print axioms no_two
#print axioms moves
#print axioms extend
#print axioms exact_depth
#print axioms direct_depths
end Spectrum
