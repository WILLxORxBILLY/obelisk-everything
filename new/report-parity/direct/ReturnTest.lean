import Reuse

/-! A recurrence test on the original legal trees. Only positive
uses count. A silent turn adds no node and proves no recurrence. -/
namespace Reuse
open TwoIsForced TwoIsForced.Reading SeedActors SeedSteps Bonus Bonus.S BareReturn Direct
set_option autoImplicit false
variable {R : Reading}

theorem other_fixed (x : By R R.X) (y : By R R.Y) (w : Th) (h : Made w)
    (a : w ≠ A) (b : w ≠ B) : erase R (R.say w) = R.say w := by
  have n : Bonus.read.say w ≠ xy := fun e => a ((Bonus.exceptional w).1.mp e)
  have m : Bonus.read.say w ≠ yx := fun e => b ((Bonus.exceptional w).2.mp e)
  rw [SeedSteps.normal x y w h,erase_value x y]
  generalize Bonus.read.say w = i at n m ⊢
  cases i <;> first | rfl | contradiction

def Again (R : Reading) (s : R.S) :=
  ∃ w, Made w ∧ 1 < Origin.depth w ∧ R.say w = s

def Often (R : Reading) (s : R.S) :=
  ∀ d, ∃ w, Made w ∧ d < Origin.depth w ∧ R.say w = s

theorem once_fixed (x : By R R.X) (y : By R R.Y) {s : R.S}
    (a : Again R s) : erase R s = s := by
  obtain ⟨w,h,d,rfl⟩ := a
  have n : ¬ 1 < Origin.depth A := by decide
  have m : ¬ 1 < Origin.depth B := by decide
  exact other_fixed x y w h (fun e => n (e ▸ d)) (fun e => m (e ▸ d))

def grow (w : Th) : Th := .made (.made (.made (.made w .x) .x) .x) .x

theorem grow_spec (R : Reading) (w : Th) (h : Made w) (z : mean w = M.z) :
    Made (grow w) ∧ mean (grow w) = M.z ∧ Origin.depth (grow w) = Origin.depth w + 4 ∧
    R.say (grow w) = erase R (R.say w) := by
  have n : mean w ≠ mean .x := by rw [z]; decide
  have a := Made.fire _ _ h .x n
  have b := Made.fire _ _ a .x (by simp only [mean,z]; decide)
  have c := Made.fire _ _ b .x (by simp only [mean,z]; decide)
  refine ⟨Made.fire _ _ c .x (by simp only [mean,z]; decide),?_,?_,?_⟩
  · simp only [grow,mean,z]; rfl
  · simp [grow,Origin.depth]
  · have p : R.m (R.say w) = M.z := (R.say_mean _ h).trans z
    have q : R.m (R.say (.made w .x)) = M.y := by rw [R.say_mean _ a,mean,z]; rfl
    have r : R.m (R.say (.made (.made w .x) .x)) = M.z := by
      rw [R.say_mean _ b]; simp only [mean,z]; rfl
    have t : R.m (R.say (.made (.made (.made w .x) .x) .x)) = M.y := by
      rw [R.say_mean _ c]; simp only [mean,z]; rfl
    simp only [say] at q r t
    unfold erase
    rw [if_pos p,act p R.mX (by decide) rfl,act q R.mX (by decide) rfl,
        act r R.mX (by decide) rfl,act t R.mX (by decide) rfl]
    rfl

theorem fixed_often (w : Th) (h : Made w) (z : mean w = M.z)
    (f : erase R (R.say w) = R.say w) : Often R (R.say w) := by
  intro d
  induction d with
  | zero => exact ⟨_,(grow_spec R w h z).1,by rw [(grow_spec R w h z).2.2.1]; omega,
      (grow_spec R w h z).2.2.2.trans f⟩
  | succ d ih =>
    obtain ⟨u,hu,du,e⟩ := ih
    have m : mean u = M.z := by rw [← R.say_mean u hu,e,R.say_mean w h,z]
    obtain ⟨a,_,c,j⟩ := grow_spec R u hu m
    exact ⟨_,a,by rw [c]; omega,by rw [j,e,f]⟩

theorem recurrence (x : By R R.X) (y : By R R.Y) (w : Th) (h : Made w)
    (z : mean w = M.z) :
    (erase R (R.say w) = R.say w ↔ Again R (R.say w)) ∧
    (Again R (R.say w) ↔ Often R (R.say w)) :=
  ⟨⟨fun f => fixed_often w h z f 1,once_fixed x y⟩,
    ⟨fun e => fixed_often w h z (once_fixed x y e),fun e => e 1⟩⟩

theorem two_returns (x : By R R.X) (y : By R R.Y) :
    (R.say A = R.say C ↔ Again R (R.say A)) ∧
    (R.say B = R.say D ↔ Again R (R.say B)) := by
  rw [← (recurrence x y A positive.1 rfl).1,← (recurrence x y B positive.2.1 rfl).1,
      (direct x y).1,(direct x y).2]
  exact ⟨eq_comm,eq_comm⟩

theorem all_returns (g : Generated R) (x : By R R.X) (y : By R R.Y) :
    R.Carries ↔ ∀ s, R.m s = M.z → Often R s := by
  rw [identity_iff g x y]
  constructor
  · intro e s m
    obtain ⟨w,h,rfl⟩ := g s
    exact fixed_often w h ((R.say_mean _ h).symm.trans m) (e _)
  · intro h s
    by_cases z : R.m s = M.z
    · exact once_fixed x y (h s z 1)
    · exact if_neg z

#print axioms other_fixed
#print axioms once_fixed
#print axioms grow_spec
#print axioms fixed_often
#print axioms recurrence
#print axioms two_returns
#print axioms all_returns
end Reuse
