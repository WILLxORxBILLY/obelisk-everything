import Std

namespace Balance

def hits (p : Bool × Bool) : Nat := p.1.toNat + p.2.toNat
def both (p : Bool × Bool) : Nat := if p = (true,true) then 1 else 0
def neither (p : Bool × Bool) : Nat := if p = (false,false) then 1 else 0

theorem accounting (samples : List (Bool × Bool)) :
    (samples.map hits).sum + (samples.map neither).sum =
      samples.length + (samples.map both).sum := by
  induction samples with
  | nil => rfl
  | cons h t ih =>
    have localEq : hits h + neither h = 1 + both h := by
      obtain ⟨a,b⟩ := h
      cases a <;> cases b <;> decide
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    omega

theorem growth (samples : List (Bool × Bool))
    (budget : samples.length ≤ (samples.map hits).sum)
    (gap : (false,false) ∈ samples) : (true,true) ∈ samples := by
  have eq := accounting samples
  have pos : 0 < (samples.map neither).sum := by
    clear eq budget
    induction samples with
    | nil => simp at gap
    | cons p ps ih =>
      simp only [List.mem_cons] at gap
      simp only [List.map_cons,List.sum_cons]
      rcases gap with h|h
      · subst p
        simp [neither]
        omega
      · have := ih h
        omega
  apply Classical.byContradiction
  intro no
  have zero : (samples.map both).sum = 0 := by
    clear eq budget gap pos
    induction samples with
    | nil => rfl
    | cons p ps ih =>
      simp only [List.mem_cons,not_or] at no
      have h := ih no.2
      have hp := Ne.symm no.1
      simp only [List.map_cons,List.sum_cons,h]
      simp [both,hp]
  omega

-- A bijection permutes the list of every response pattern.
variable {I : Type}
abbrev Bits (I : Type) := I → Bool
def neg (x : Bits I) : Bits I := fun i => !(x i)
def sample (f : Bits I → Bits I) (i : I) (x : Bits I) :=
  (f x i, f (neg x) i)

theorem sumPerm {a b : List Nat} (p : a.Perm b) : a.sum = b.sum := by
  induction p with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap => simp only [List.sum_cons]; omega
  | trans _ _ h k => exact h.trans k

theorem conserved (xs : List (Bits I)) (f : Bits I → Bits I) (i : I)
    (flipPerm : (xs.map neg).Perm xs)
    (lossless : (xs.map f).Perm xs) :
    ((xs.map (sample f i)).map hits).sum = xs.length := by
  let w := fun x : Bits I => (x i).toNat
  have sumEq (ys : List (Bits I)) (g h : Bits I → Bits I) :
      (ys.map (fun x => w (g x) + w (h x))).sum =
      ((ys.map g).map w).sum + ((ys.map h).map w).sum := by
    induction ys with
    | nil => rfl
    | cons x l ih =>
      simp only [List.map_cons,List.sum_cons]
      omega
  have p : (xs.map (fun x => f (neg x))).Perm xs := by
    simpa [Function.comp_def] using (flipPerm.map f).trans lossless
  have total : (xs.map (fun x => w x + w (neg x))).sum = xs.length := by
    have one : ∀ x : Bits I, w x + w (neg x) = 1 := by
      intro x
      simp only [w,neg]
      cases x i <;> rfl
    clear sumEq p lossless flipPerm
    induction xs with
    | nil => rfl
    | cons x l ih =>
      rw [List.map_cons,List.sum_cons,List.length_cons,ih,one]
      omega
  have h := sumEq xs id neg
  simp only [id_eq,List.map_id] at h
  rw [h,sumPerm (flipPerm.map w)] at total
  rw [List.map_map]
  exact (sumEq xs f (fun x => f (neg x))).trans
    (by rw [sumPerm (lossless.map w),sumPerm (p.map w)]; exact total)

theorem twiceNeg (x : Bits I) : neg (neg x) = x := by
  funext i
  simp [neg]

-- Take one representative from each complementary pair. The full list
-- then consists of the representatives followed by their complements.
theorem odd_motion [DecidableEq (Bits I)] (reps : List (Bits I))
    (f : Bits I → Bits I)
    (lossless : ((reps ++ reps.map neg).map f).Perm (reps ++ reps.map neg))
    (odd : ((reps ++ reps.map neg).map (fun x => (decide (f x ≠ x)).toNat)).sum % 2 = 1) :
    ∃ i x, (f x i = true ∧ f (neg x) i = true) := by
  let xs := reps ++ reps.map neg
  have fp : (xs.map neg).Perm xs := by
    have h : (neg (I:=I)) ∘ neg = id := funext twiceNeg
    simpa [xs,List.map_map,h] using
      (show ((reps ++ reps.map neg).map neg).Perm (reps ++ reps.map neg) from by
        rw [List.map_append,List.map_map,h,List.map_id]
        exact List.perm_append_comm)
  classical
  apply Classical.byContradiction
  intro no
  have sd (x : Bits I) (hx : x ∈ reps) : f (neg x) = neg (f x) := by
    funext i
    have h : ¬ ((true,true) ∈ xs.map (sample f i)) := by
      intro e
      obtain ⟨y,_,p⟩ := List.mem_map.mp e
      exact no ⟨i,y,congrArg Prod.fst p,congrArg Prod.snd p⟩
    have bound := conserved xs f i fp lossless
    have ne : ¬ (f x i = false ∧ f (neg x) i = false) := by
      intro e
      apply h
      apply growth
      · rw [List.length_map,bound]; exact Nat.le_refl _
      · exact List.mem_map.mpr ⟨x,List.mem_append_left _ hx,Prod.ext e.1 e.2⟩
    change f (neg x) i = !(f x i)
    have hh : ¬ (f x i = true ∧ f (neg x) i = true) := fun e => no ⟨i,x,e⟩
    cases a : f x i <;> cases b : f (neg x) i <;> simp_all
  let m := fun x : Bits I => (decide (f x ≠ x)).toNat
  have eq : (reps.map neg).map m = reps.map m := by
    rw [List.map_map]
    apply List.map_congr_left
    intro x hx
    have iff : f (neg x) = neg x ↔ f x = x := by
      rw [sd x hx]
      exact ⟨fun h => by simpa only [twiceNeg] using congrArg neg h, fun h => by rw [h]⟩
    simp only [Function.comp_apply,m,ne_eq,iff]
  change ((reps ++ reps.map neg).map m).sum % 2 = 1 at odd
  rw [List.map_append,eq,List.sum_append] at odd
  omega
end Balance
