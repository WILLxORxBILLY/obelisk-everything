import «Return»
set_option autoImplicit false
namespace Budget
open Return
variable {A Y : Type}

def finer (p r : List A → Y) :=
  ∀ u v, r u = r v → p u = p v

def state (p : List A → Y) := shift p

theorem lift (p : List A → Y) (w : List A) :
    state (shift p w) = shift (state p) w := by
  funext u t
  simp [state,shift]

theorem same (p : List A → Y) (u v : List A) :
    state p u = state p v ↔ ∀ t, p (u++t) = p (v++t) :=
  ⟨fun h t => congrFun h t, fun h => funext h⟩

/-- At strictly positive lookahead as well as zero, a finite record B
    must both split and merge if it distinguishes enough states. -/
theorem incomparable {p : List A → Y} {w : List A}
    (keep : keeps (state p) w)
    (never : ∀ k : Nat, 0 < k → shift p (power w k) ≠ p)
    {B : Type} (r : List A → B) (vals : List B) (finite : ∀ t, r t ∈ vals)
    (detect : ∀ u v, state r u = state r v → state p u = state p v) :
    ¬ finer r (shift r w) ∧ ¬ finer (shift r w) r := by
  have back : ∀ k, 0 < k → shift r (power w k) ≠ r := by
    intro k hk e
    have ret := detect (power w k) [] e
    exact never k hk ret
  constructor
  · intro h
    exact back _ (positive vals.length) (cyclic (q:=r) (w:=w) h vals finite)
  · intro h
    have iter : ∀ k u v, r u = r v → r (power w k ++ u) = r (power w k ++ v) := by
      intro k
      induction k with
      | zero => simp [power]
      | succ k ih =>
        intro u v e
        simpa [power,shift] using h _ _ (ih u v e)
    have phase : ∀ u, ∃ j, 0 < j ∧ j ≤ vals.length ∧
        r (power w vals.length ++ u) = r (power w (vals.length+j) ++ u) := by
      intro u
      obtain ⟨i,j,lt,le,e⟩ := collision vals (fun n => r (power w n ++ u)) (fun _ => finite _)
      have d := iter (vals.length-i) _ _ e
      simp only [← List.append_assoc,← plus] at d
      rw [show vals.length-i+i = vals.length by omega,
          show vals.length-i+j = vals.length+(j-i) by omega] at d
      exact ⟨j-i,by omega,by omega,d⟩
    have ret : state r (power w vals.length) =
        state r (power w (vals.length+fac vals.length)) := by
      apply (same _ _ _).mpr
      intro u
      obtain ⟨j,pos,le,e⟩ := phase u
      have loop : ∀ n : Nat, r (power w vals.length ++ u) =
          r (power w (vals.length + j*n) ++ u) := by
        intro n
        induction n with
        | zero => simp
        | succ n ih =>
          have g := iter (j*n) _ _ e
          simp only [← List.append_assoc,← plus] at g
          rw [Nat.mul_succ, show vals.length+(j*n+j)=j*n+(vals.length+j) by omega]
          exact ih.trans (by rw [Nat.add_comm vals.length]; exact g)
      obtain ⟨n,en⟩ := divides pos vals.length le
      rw [en]
      exact loop n
    rw [plus] at ret
    have z := detect _ _ ret
    have q := repeated keep vals.length [] (power w (fac vals.length))
      (by simpa only [shift,List.append_nil] using z)
    apply never _ (positive vals.length)
    exact q.symm

/-- Two later prefixes use precisely the same rule for reading off
    the initial display from a fixed panel of their suffix answers. -/
theorem recycle {B : Type} (p : List A → Y) (u v : List A)
    (panel : (List A → Y) → B) (d : B → Y)
    (first : ∀ t, d (panel (state p (u++t))) = p t)
    (second : ∀ t, d (panel (state p ((u++v)++t))) = p t) :
    shift p v = p := by
  funext t
  exact (first (v++t)).symm.trans (by rw [← List.append_assoc]; exact second t)

/-- Reusing a decoder during a nonreturning interval forces a new pair
    to have become distinguishable before the first decoder use. -/
theorem gain {B : Type} (p : List A → Y) (u v : List A)
    (panel : (List A → Y) → B) (d : B → Y)
    (first : ∀ t, d (panel (state p (u++t))) = p t)
    (second : ∀ t, d (panel (state p ((u++v)++t))) = p t)
    (changed : shift p (u++v) ≠ shift p u) :
    state p v = state p [] ∧ state (shift p u) v ≠ state (shift p u) [] := by
  constructor
  · exact recycle p u v panel d first second
  · rw [lift]
    simpa [state,shift] using changed

#print axioms incomparable
#print axioms recycle
#print axioms gain
end Budget
