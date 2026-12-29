import ReturnTest

/-! The exact effect of every finite list of right turns on a Z answer. -/
namespace Reuse
open TwoIsForced TwoIsForced.Reading SeedActors SeedSteps BareReturn Bonus Bonus.S RightTable.Tag
set_option autoImplicit false
variable {R : Reading}

def four (R : Reading) (c s : R.S) := R.turn c (R.turn c (R.turn c (R.turn c s)))

private theorem finite_four (i j : S) (a : j ≠ ordinary t0) (b : j ≠ ordinary t1)
    (h : Bonus.read.m j ≠ Bonus.read.m i) :
    four Bonus.read i j = flat j := by
  let test (u v : S) := v ≠ ordinary t0 → v ≠ ordinary t1 →
    Bonus.read.m v ≠ Bonus.read.m u → four Bonus.read u v = flat v
  letI : DecidableEq Bonus.read.S := inferInstanceAs (DecidableEq S)
  have k : ∀ u ∈ states, ∀ v ∈ states, test u v := by
    unfold test
    decide
  exact k i (sixteen.2.2 _) j (sixteen.2.2 _) a b h

theorem four_made (g : Generated R) (x : By R R.X) (y : By R R.Y)
    (c : R.S) {w : Th} (h : Made w) (d : 0 < Origin.depth w)
    (n : R.m (R.say w) ≠ R.m c) :
    four R c (R.say w) = erase R (R.say w) := by
  have k : Bonus.read.say w ≠ ordinary t0 ∧ Bonus.read.say w ≠ ordinary t1 := by
    cases w with
    | x | y => exact (Nat.lt_irrefl 0 d).elim
    | made s t =>
      change make _ _ ≠ _ ∧ make _ _ ≠ _
      unfold make
      split
      · exact ⟨by decide,by decide⟩
      · exact ⟨by decide,by decide⟩
      · have m (p q : RightTable.Tag) :
            ordinary (RightTable.mul p q) ≠ ordinary t0 ∧
            ordinary (RightTable.mul p q) ≠ ordinary t1 := by
          unfold RightTable.mul
          generalize third _ _ = a
          generalize (_ ^^ _) = b
          generalize RightTable.head _ = e
          cases a <;> cases b <;> cases e <;> decide
        exact m _ _
  obtain ⟨i,rfl⟩ := range g x y c
  rw [normal x y w h,meaning,meaning] at n
  rw [normal x y w h,erase_value x y,four,lifted x y,lifted x y,lifted x y,lifted x y]
  exact congrArg (value R) (finite_four i _ k.1 k.2 n)

theorem made_turn (g : Generated R) (c : R.S) {w : Th} (h : Made w)
    (d : 0 < Origin.depth w) (n : R.m (R.say w) ≠ R.m c) :
    Again R (R.turn c (R.say w)) := by
  obtain ⟨t,ht,rfl⟩ := g c
  rw [turn,if_neg n]
  rw [R.say_mean _ h,R.say_mean _ ht] at n
  exact ⟨_,.fire _ _ h ht n,by simp only [Origin.depth]; omega,rfl⟩

theorem stable (g : Generated R) (x : By R R.X) (y : By R R.Y) (c : R.S)
    {s : R.S} (a : Again R s) :
    Again R (R.turn c s) ∧ four R c s = s := by
  by_cases n : R.m s = R.m c
  · have k := show R.turn c s = s from if_pos n
    rw [four,k,k,k,k]
    exact ⟨a,rfl⟩
  · have p := once_fixed x y a
    obtain ⟨w,h,d,rfl⟩ := a
    exact ⟨made_turn g c h (by omega) n,(four_made g x y c h (by omega) n).trans p⟩

def path (R : Reading) : List R.S → R.S → R.S
  | [], s => s
  | c :: cs, s => path R cs (R.turn c s)

theorem stable_path (g : Generated R) (x : By R R.X) (y : By R R.Y)
    (cs : List R.S) {s t : R.S} (a : Again R s) (b : Again R t) :
    path R cs s = path R cs t ↔ s = t := by
  induction cs generalizing s t with
  | nil => exact Iff.rfl
  | cons c cs ih =>
    obtain ⟨p,u⟩ := stable g x y c a
    obtain ⟨q,v⟩ := stable g x y c b
    rw [path,path,ih p q]
    refine ⟨fun e => u.symm.trans (Eq.trans ?_ v),congrArg _⟩
    rw [four,four,e]

theorem starts_z (g : Generated R) (x : By R R.X) (y : By R R.Y)
    (c : R.S) (n : R.m c ≠ M.z) {s : R.S} (p : R.m s = M.z) :
    Again R (R.turn c s) ∧ four R c s = erase R s := by
  obtain ⟨w,h,rfl⟩ := g s
  have d : 0 < Origin.depth w := by
    rw [R.say_mean _ h] at p
    cases w with
    | x | y => contradiction
    | made => exact Nat.zero_lt_succ _
  have m : R.m (R.say w) ≠ R.m c := by rw [p]; exact Ne.symm n
  exact ⟨made_turn g c h d m,four_made g x y c h d m⟩

theorem active_path (g : Generated R) (x : By R R.X) (y : By R R.Y)
    (cs : List R.S) (h : ∃ c ∈ cs, R.m c ≠ M.z)
    (s t : R.S) (p : R.m s = M.z) (q : R.m t = M.z) :
    path R cs s = path R cs t ↔ erase R s = erase R t := by
  induction cs with
  | nil => simp at h
  | cons c cs ih =>
    rw [path,path]
    by_cases n : R.m c = M.z
    · rw [show R.turn c s = s from if_pos (p.trans n.symm),
          show R.turn c t = t from if_pos (q.trans n.symm)]
      apply ih
      obtain ⟨u,e,f⟩ := h
      rcases List.mem_cons.mp e with rfl|k
      · contradiction
      exact ⟨u,k,f⟩
    obtain ⟨a,u⟩ := starts_z g x y c n p
    obtain ⟨b,v⟩ := starts_z g x y c n q
    rw [stable_path g x y cs a b]
    constructor
    · intro e
      rw [← u,← v,four,four,e]
    · intro e
      have d : R.m c ≠ R.m s := by rw [p]; exact n
      have k := (one_use g x y s t p q).1.mpr ((one_use g x y s t p q).2.mpr e)
      rw [turn,turn,if_neg d.symm,if_neg (by rw [q]; exact Ne.symm n)]
      exact (k.2 c d).2.symm

theorem silent_path (cs : List R.S) (h : ∀ c ∈ cs, R.m c = M.z)
    (s : R.S) (p : R.m s = M.z) : path R cs s = s := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    rw [path,show R.turn c s = s from if_pos (p.trans (h c (by simp)).symm)]
    exact ih (fun u e => h u (List.mem_cons_of_mem _ e))

theorem path_criterion (g : Generated R) (x : By R R.X) (y : By R R.Y)
    (cs : List R.S) (h : ∃ c ∈ cs, R.m c ≠ M.z) :
    R.Carries ↔ ∀ s t, R.m s = M.z → R.m t = M.z →
      path R cs s = path R cs t → s = t := by
  rw [separating_iff g x y]
  exact ⟨fun f s t p q e => f s t p q ((one_use g x y s t p q).2.mpr
      ((active_path g x y cs h s t p q).mp e)),
    fun f s t p q e => f s t p q ((active_path g x y cs h s t p q).mpr
      ((one_use g x y s t p q).2.mp e))⟩

#print axioms four_made
#print axioms made_turn
#print axioms stable
#print axioms stable_path
#print axioms starts_z
#print axioms active_path
#print axioms silent_path
#print axioms path_criterion
end Reuse
