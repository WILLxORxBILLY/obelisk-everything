import Obelisk
namespace CommonOnly
set_option maxHeartbeats 2000000
abbrev W := List Bool
abbrev I := Fin 17
abbrev aa : W := [false,false]
abbrev bb : W := [true,true]
abbrev abab : W := [false,true,false,true]
abbrev e : W := [false,false,false,false]
variable {X : Type}
def F (d : W → X) (p : W) := fun t => d (p ++ t)
def D (d : W → X) := ∀ p, F d (p ++ aa) = F d (p ++ bb) ∧
    F d (p ++ aa) = F d (p ++ abab)
def R (d : W → X) := ∃ w, F d (w ++ aa) = F d []
variable {f : W → X}
theorem right {u v : W} (h : F f u = F f v) (s : W) : F f (u ++ s) = F f (v ++ s) := by
  funext z
  simpa only [F,List.append_assoc] using congrFun h (s ++ z)
theorem now {u v : W} (h : F f u = F f v) : f u = f v := by
  simpa only [F,List.append_nil] using congrFun h []

def rep (i : I) : W := match i.val with
  | 0 => []
  | 1 => [false]
  | 2 => [true]
  | 3 => [false, true]
  | 4 => [true, false]
  | 5 => [false, true, false]
  | 6 => [true, false, true]
  | 7 => [true, false, true, false]
  | 8 => [false, false]
  | 9 => [false, false, false, false]
  | 10 => [false, false, false, false, false]
  | 11 => [false, false, false, false, true]
  | 12 => [false, false, false, true]
  | 13 => [false, false, false, false, false, false]
  | 14 => [false, false, false]
  | 15 => [false, false, true]
  | _ => [false, false, true, false]

def step (i : I) (a : Bool) : I := match i.val with
  | 0 => if a then 2 else 1
  | 1 => if a then 3 else 8
  | 2 => if a then 8 else 4
  | 3 => if a then 14 else 5
  | 4 => if a then 6 else 15
  | 5 => if a then 8 else 12
  | 6 => if a then 16 else 7
  | 7 => if a then 15 else 14
  | 8 => if a then 15 else 14
  | 9 => if a then 11 else 10
  | 10 => if a then 16 else 13
  | 11 => if a then 13 else 12
  | 12 => if a then 10 else 15
  | 13 => if a then 15 else 14
  | 14 => if a then 12 else 9
  | 15 => if a then 9 else 16
  | _ => if a then 14 else 11

def run (i : I) (w : W) := w.foldl step i
def idx (w : W) := run 0 w
def core (i : I) := run i e
theorem localSteps (h : D f) (i : I) (a : Bool) :
    F f (rep i ++ [a]) = F f (rep (step i a)) := by
  have split : ∀ x : I, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5 ∨ x = 6 ∨ x = 7 ∨ x = 8 ∨ x = 9 ∨ x = 10 ∨ x = 11 ∨ x = 12 ∨ x = 13 ∨ x = 14 ∨ x = 15 ∨ x = 16 := by decide
  rcases split i with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> cases a
  · exact rfl
  · exact rfl
  · exact rfl
  · exact rfl
  · exact rfl
  · exact (right (h []).1 []).symm
  · exact rfl
  · exact (right (h [false]).1 []).symm
  · exact ((right (h [true]).1 []).trans (right (h []).1 [true]).symm)
  · exact rfl
  · exact ((right (h [false, true]).1 []).trans (right (h [false]).1 [true]).symm)
  · exact (right (h []).2 []).symm
  · exact rfl
  · exact (((right (h [true, false]).1 []).symm.trans (right (h [true]).1 [false])).trans (right (h []).1 [true, false]).symm)
  · exact (((((right (h [true, false, true]).1 []).trans (right (h [true, false]).1 [true]).symm).trans (right (h [true]).1 [false, true])).trans (right (h []).1 [true, false, true]).symm).trans (right (h [false]).2 []).symm)
  · exact (((right (h [true]).2 []).symm.trans (right (h [true]).1 [])).trans (right (h []).1 [true]).symm)
  · exact rfl
  · exact rfl
  · exact rfl
  · exact rfl
  · exact rfl
  · exact ((((((right (h []).1 [false, false, false, true]).trans (right (h [true, true]).1 [false, true])).trans (right (h [true]).1 [true, false, true]).symm).trans (right (h [true, false]).2 []).symm).trans (right (h [true]).1 [false])).trans (right (h []).1 [true, false]).symm)
  · exact ((((right (h [false]).2 [false, true, false]).trans (right (h [false, false, true]).2 [false]).symm).trans (right (h [false, false, true, false]).1 [])).trans (right (h [false]).2 [true]).symm)
  · exact (right (h [false, false, false, false]).1 []).symm
  · exact ((((right (h []).2 [false, true, false]).trans (right (h [false, true]).2 [false]).symm).trans (right (h [false, true, false]).1 [])).trans (right (h []).2 [true]).symm)
  · exact (right (h [false, false, false]).1 []).symm
  · exact ((((((((right (h []).1 [false, false, false, false, false]).trans (right (h [true, true]).1 [false, false, false])).trans (right (h [true]).1 [true, false, false, false]).symm).trans (right (h [true, false, false, true, false]).1 [])).trans (right (h [true, false]).2 [true]).symm).trans (right (h [true]).1 [false, true])).trans (right (h []).1 [true, false, true]).symm).trans (right (h [false]).2 []).symm)
  · exact ((((((right (h []).2 [false, false, false, false, true]).trans (right (h [false, true, false, true, false]).1 [false, true])).trans (right (h [false, true]).2 [true, false, true]).symm).trans (right (h [false, true, false]).2 []).symm).trans (right (h [false, true, false]).1 [])).trans (right (h []).2 [true]).symm)
  · exact rfl
  · exact rfl
  · exact rfl
  · exact (right (h [false, false]).1 []).symm
  · exact ((right (h [false, false, true]).1 []).trans (right (h [false, false]).1 [true]).symm)
  · exact (right (h [false]).2 []).symm

theorem join (i : I) (w t : W) : run i (w ++ t) = run (run i w) t := List.foldl_append
theorem splits (u v : W) : idx (u ++ v) = run (idx u) v := join 0 u v
theorem reps : ∀ i, idx (rep i) = i := by decide +kernel
theorem valid : D idx := by
  have h : ∀ i, run i aa = run i bb ∧ run i aa = run i abab := by decide +kernel
  intro p
  constructor
  · funext t
    simp only [F,splits,(h _).1]
  · funext t
    simp only [F,splits,(h _).2]

theorem reduce (h : D f) (i : I) (w : W) :
    F f (rep i ++ w) = F f (rep (run i w)) := by
  induction w generalizing i with
  | nil => simp [run]
  | cons b w ih =>
    have r := (right (localSteps h i b) w).trans (ih (step i b))
    simpa only [List.append_assoc,List.cons_append,List.nil_append,run,List.foldl_cons] using r
theorem normal (h : D f) (w : W) : F f w = F f (rep (idx w)) := reduce h 0 w
theorem same (h : D f) {u v : W} (r : idx u = idx v) : F f u = F f v := by
  rw [normal h u,normal h v,r]
theorem universal (u v : W) : (∀ d : W → I, D d → F d u = F d v) ↔ idx u = idx v :=
  ⟨fun h => now (h idx valid),fun h _d hd => same hd h⟩
theorem binarySeparation (u v : W) :
    (∀ d : W → Bool, D d → d u = d v) ↔ idx u = idx v := by
  constructor
  · intro h
    let g := fun w => decide (idx u = idx w)
    have ok : D g := by
      intro p
      exact ⟨funext (fun t => congrArg (fun i => decide (idx u = i)) (congrFun (valid p).1 t)),
        funext (fun t => congrArg (fun i => decide (idx u = i)) (congrFun (valid p).2 t))⟩
    simpa [g] using (h g ok).symm
  · exact fun h d hd => now (same hd h)

theorem fixed : ∀ i : I, core i = i ↔ 9 ≤ i.val := by decide +kernel
theorem commuteStep : ∀ i : I, ∀ a, step (core i) a = core (step i a) := by decide +kernel
theorem commute (i : I) (w : W) : run (core i) w = core (run i w) := by
  induction w generalizing i with
  | nil => rfl
  | cons a w ih =>
    change run (step (core i) a) w = core (run (step i a) w)
    rw [commuteStep,ih]
theorem initial (w : W) : idx (e ++ w) = core (idx w) := (splits e w).trans (commute 0 w)
theorem rightCore (w : W) : idx (w ++ e) = core (idx w) := splits w e
theorem byFive : ∀ a b c d j, core (idx [a,b,c,d,j]) = idx [a,b,c,d,j] := by decide +kernel
theorem alwaysAfterFive (h : D f) (a b c d j : Bool) (s : W) :
    F f (([a,b,c,d,j] ++ s) ++ e) = F f ([a,b,c,d,j] ++ s) := by
  apply same h
  rw [rightCore,splits,← commute,byFive]

theorem root (h : D f) : R f ↔ F f e = F f [] := by
  refine ⟨?_, fun t => ⟨aa,t⟩⟩
  rintro ⟨w,t⟩
  have dich : ∀ i, run i aa = 8 ∨ core (run i aa) = run i aa := by decide +kernel
  rcases dich (idx w) with s|s
  · have j : F f aa = F f [] := (same h (show idx aa = idx (w ++ aa) by rw [splits,s];rfl)).trans t
    exact (right j aa).trans j
  · have r : F f ((w ++ aa) ++ e) = F f (w ++ aa) := by
      apply same h
      rw [rightCore,splits,s]
    exact (right t e).symm.trans (r.trans t)

def Nine (d : W → X) := ∀ i : I, i.val < 9 → d (rep i) = d (rep (core i))
theorem nine_iff (h : D f) : R f ↔ Nine f := by
  rw [root h]
  constructor
  · intro v i _
    have r := congrFun v (rep i)
    have t := now (normal h (e ++ rep i))
    rw [initial,reps] at t
    exact r.symm.trans t
  · intro v
    funext t
    change f (e ++ t) = f t
    have a := now (normal h (e ++ t))
    rw [initial] at a
    refine a.trans (Eq.trans ?_ (now (normal h t)).symm)
    by_cases j : (idx t).val < 9
    · exact (v _ j).symm
    · rw [(fixed _).mpr (Nat.le_of_not_gt j)]
theorem sharp : ¬ R idx ∧ idx ([true,false,true,false] ++ e) ≠ idx [true,false,true,false] := by
  refine ⟨?_,by decide +kernel⟩
  intro h
  exact (by decide +kernel : idx e ≠ idx []) (now ((root valid).mp h))

theorem afterLength (h : D f) (w : W) (n : 5 ≤ w.length) :
    F f (w ++ e) = F f w := by
  match w with
  | a::b::c::d::j::s => exact alwaysAfterFive h a b c d j s
  | [] | [_] | [_,_] | [_,_,_] | [_,_,_,_] => simp at n

theorem positiveReturn (h : D f) : R f ↔ ∃ w : W, 0 < w.length ∧ F f w = F f [] := by
  constructor
  · intro r
    exact ⟨e,by decide,(root h).mp r⟩
  · rintro ⟨w,n,t⟩
    have twice : F f (w ++ w) = F f [] := (right t w).trans t
    have four : F f ((w ++ w) ++ (w ++ w)) = F f [] :=
      (right twice (w ++ w)).trans twice
    have five := (right t ((w ++ w) ++ (w ++ w))).trans four
    have fixedFive := afterLength h (w ++ ((w ++ w) ++ (w ++ w))) (by
      simp only [List.length_append]; omega)
    exact (root h).mpr ((right five e).symm.trans (fixedFive.trans five))

theorem getCore (i : I) : 9 ≤ (core i).val := by
  have all : ∀ j, 9 ≤ (core j).val := by decide +kernel
  exact all i
theorem sameTail (u v : I) (a : Bool) (hu : u = 7 ∨ u = 8 ∨ u = 13)
    (hv : v = 7 ∨ v = 8 ∨ v = 13) : step u a = step v a := by
  rcases hu with rfl|rfl|rfl <;> rcases hv with rfl|rfl|rfl <;> cases a <;> rfl

theorem merge (h : D f) (i j : I)
    (hi : i = 7 ∨ i = 8 ∨ i = 13) (hj : j = 7 ∨ j = 8 ∨ j = 13)
    (eq : f (rep i) = f (rep j)) : F f (rep i) = F f (rep j) := by
  funext t
  cases t with
  | nil => simpa only [F,List.append_nil] using eq
  | cons a t =>
    unfold F
    apply now
    apply same h
    rw [splits,splits,reps,reps]
    change run (step i a) t = run (step j a) t
    rw [sameTail i j a hi hj]

end CommonOnly
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms CommonOnly.right
#print axioms CommonOnly.now
#print axioms CommonOnly.localSteps
#print axioms CommonOnly.join
#print axioms CommonOnly.splits
#print axioms CommonOnly.reps
#print axioms CommonOnly.valid
#print axioms CommonOnly.reduce
#print axioms CommonOnly.normal
#print axioms CommonOnly.same
#print axioms CommonOnly.universal
#print axioms CommonOnly.binarySeparation
#print axioms CommonOnly.fixed
#print axioms CommonOnly.commuteStep
#print axioms CommonOnly.commute
#print axioms CommonOnly.initial
#print axioms CommonOnly.rightCore
#print axioms CommonOnly.byFive
#print axioms CommonOnly.alwaysAfterFive
#print axioms CommonOnly.root
#print axioms CommonOnly.nine_iff
#print axioms CommonOnly.sharp
#print axioms CommonOnly.afterLength
#print axioms CommonOnly.positiveReturn
#print axioms CommonOnly.getCore
#print axioms CommonOnly.sameTail
#print axioms CommonOnly.merge
