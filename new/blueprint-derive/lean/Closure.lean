import Std

/- All tests are over declared actions. Current observations are the depth-zero test.
   Refinement uses every action, including each fixed side of a supplied product. -/
namespace Derive

variable {X A O : Type} (view : X → O) (step : A → X → X)

def run (x : X) : List A → X
  | [] => x
  | a :: t => run (step a x) t

def depth (k : Nat) (x y : X) : Prop :=
  ∀ t : List A, t.length ≤ k → view (run step x t) = view (run step y t)

def future (x y : X) : Prop :=
  ∀ t : List A, view (run step x t) = view (run step y t)

theorem now (x y : X) : depth view step 0 x y ↔ view x = view y := by
  constructor
  · intro h
    exact h [] (by simp)
  · intro h t ht
    have e : t = [] := by simpa using ht
    simpa [e,run] using h

theorem weaken {n k : Nat} (le : n ≤ k) {x y : X} (h : depth view step k x y) :
    depth view step n x y := fun t ht => h t (Nat.le_trans ht le)

-- The exact equality tested by classes([id(row)] ++ successor IDs).
theorem round (k : Nat) (x y : X) :
    depth view step (k+1) x y ↔ depth view step k x y ∧
    ∀ a, depth view step k (step a x) (step a y) := by
  constructor
  · intro h
    exact ⟨weaken view step (by omega) h,fun a t ht => h (a :: t) (by simp [ht])⟩
  · rintro ⟨h,b⟩ t ht
    cases t with
    | nil => exact h [] (by simp)
    | cons a t => exact b a t (by simpa using ht)

theorem derivative (x y : X) :
    future view step x y ↔ view x = view y ∧ ∀ a, future view step (step a x) (step a y) := by
  constructor
  · intro h
    exact ⟨h [], fun a t => h (a :: t)⟩
  · rintro ⟨q,b⟩ t
    cases t with
    | nil => exact q
    | cons a t => exact b a t

theorem coarsest (R : X → X → Prop) (see : ∀ x y, R x y → view x = view y)
    (reuse : ∀ x y, R x y → ∀ a, R (step a x) (step a y)) :
    ∀ x y, R x y → future view step x y := by
  intro x y h t
  induction t generalizing x y with
  | nil => exact see x y h
  | cons a _ ih => exact ih _ _ (reuse x y h a)

theorem fixed (k : Nat)
    (stable : ∀ x y, depth view step k x y → depth view step (k+1) x y) (x y : X) :
    depth view step k x y ↔ future view step x y := by
  refine ⟨?_,fun h t _ => h t⟩
  exact coarsest view step (depth view step k) (fun _ _ h => h [] (by simp))
    (fun u v h => ((round view step k u v).1 (stable u v h)).2) x y

-- A split adds at least one new representative. Equality of representatives here
-- is actual equality of cases, independent of numbering or a tie breaker.
def separated (k : Nat) (xs : List X) : Prop :=
  xs.Nodup ∧ ∀ x ∈ xs, ∀ y ∈ xs, depth view step k x y → x = y

private theorem grow {k : Nat} {xs : List X} (old : separated view step k xs)
    (split : ∃ x y, depth view step k x y ∧ ¬ depth view step (k+1) x y) :
    ∃ z, separated view step (k+1) (z :: xs) := by
  obtain ⟨x,y,b,e⟩ := split
  have fresh : ∃ z, ∀ a ∈ xs, ¬ depth view step (k+1) z a := by
    by_cases seen : ∃ a ∈ xs, depth view step (k+1) x a
    · obtain ⟨a,ma,xa⟩ := seen
      refine ⟨y,?_⟩
      intro d md yd
      have ad := old.2 a ma d md (fun t ht => (xa t (by omega)).symm.trans
        ((b t ht).trans (yd t (by omega))))
      subst d
      exact e (fun t ht => (xa t ht).trans (yd t ht).symm)
    · exact ⟨x,fun a ma h => seen ⟨a,ma,h⟩⟩
  obtain ⟨z,h⟩ := fresh
  refine ⟨z,List.nodup_cons.mpr ⟨fun m => h z m (fun _ _ => rfl),old.1⟩,?_⟩
  intro a ma d md p
  rcases List.mem_cons.mp ma with rfl | mx <;> rcases List.mem_cons.mp md with rfl | my
  · rfl
  · exact False.elim (h d my p)
  · exact False.elim (h a mx (fun t ht => (p t ht).symm))
  · exact old.2 a mx d my (weaken view step (by omega) p)

-- Any duplicate-free list of distinguishable depth-zero cases may be used.
-- Taking one per initial observation gives the usual N minus current width.
theorem enough (bank : List X) (all : ∀ x, x ∈ bank)
    (seed : List X) (init : separated view step 0 seed) (x y : X) :
    depth view step (bank.length - seed.length) x y ↔ future view step x y := by
  refine ⟨?_,fun h t _ => h t⟩
  intro shallow
  apply Classical.byContradiction
  intro deep
  let k := bank.length - seed.length
  have splits : ∀ i ≤ k, ∃ u v, depth view step i u v ∧ ¬ depth view step (i+1) u v := by
    intro i le
    apply Classical.byContradiction
    intro stopped
    have stable : ∀ u v, depth view step i u v → depth view step (i+1) u v := by
      intro u v atI
      apply Classical.byContradiction
      exact fun diff => stopped ⟨u,v,atI,diff⟩
    exact deep ((fixed view step i stable x y).1 (weaken view step le shallow))
  have many : ∀ i ≤ k+1, ∃ xs, separated view step i xs ∧ xs.length = seed.length + i := by
    intro i
    induction i with
    | zero => exact fun _ => ⟨seed,init,rfl⟩
    | succ i ih =>
      intro le
      obtain ⟨xs,h,len⟩ := ih (by omega)
      obtain ⟨z,fresh⟩ := grow view step h (splits i (by omega))
      exact ⟨z::xs,fresh,by simp [len,Nat.add_assoc]⟩
  obtain ⟨xs,h,len⟩ := many (k+1) (Nat.le_refl _)
  have le := h.1.length_le_of_subset (l₂ := bank) (fun {_} _ => all _)
  unfold k at len
  omega

-- A chain of n+3 states, two current observations and a single input. Distinguishing
-- the last two states needs all n+1 steps. Every n ≥ 0 gives a sharp instance.
def tick {n : Nat} (_ : Unit) (x : Fin (n+3)) : Fin (n+3) := ⟨x.val-1,by omega⟩
def zero {n : Nat} (x : Fin (n+3)) := decide (x.val = 0)

private theorem ticks {n : Nat} (x : Fin (n+3)) (t : List Unit) :
    (run tick x t).val = x.val - t.length := by
  induction t generalizing x with
  | nil => simp [run]
  | cons a t ih => rw [run,ih]; simp [tick]; omega

theorem sharp (n : Nat) :
    ∃ x y : Fin (n+3), depth zero tick n x y ∧ ¬ depth zero tick (n+1) x y := by
  refine ⟨⟨n+1,by omega⟩,⟨n+2,by omega⟩,?_,?_⟩
  · intro t ht
    simp only [zero,ticks,decide_eq_decide]
    omega
  · intro h
    have e := h (List.replicate (n+1) ()) (by simp)
    simp [zero,ticks] at e

end Derive
#print axioms Derive.now
#print axioms Derive.weaken
#print axioms Derive.round
#print axioms Derive.derivative
#print axioms Derive.coarsest
#print axioms Derive.fixed
#print axioms Derive.enough
#print axioms Derive.sharp
