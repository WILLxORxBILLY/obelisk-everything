import Std
namespace Role
variable {I : Type} [DecidableEq I]

-- Evaluate any linear test on the lifted columns. A legal positive update
-- acts on these bits by this very shear. A use of a slot means an outgoing use.
def hit (u : I → Bool) (e : I × I) : I → Bool :=
  fun j => if j = e.2 then u j ^^ u e.1 else u j

def off (a : I) (u : I → Bool) := ∀ j, j ≠ a → u j = false

theorem preserve {a i j : I} {u : I → Bool} (h : i ≠ a) (n : i ≠ j) :
    off a (hit u (i,j)) ↔ off a u := by
  constructor
  · intro v k ka
    have hi := v i h
    simp [hit,n] at hi
    simpa [hit,hi] using v k ka
  · intro v k ka
    simp [hit,v i h,v k ka]

abbrev play (u : I → Bool) (w : List (I × I)) := w.foldl hit u
theorem mustUse {a : I} {u : I → Bool} {w : List (I × I)}
    (legal : ∀ e ∈ w, e.1 ≠ e.2)
    (d : ¬ (off a (play u w) ↔ off a u)) : ∃ e ∈ w, e.1 = a := by
  apply Classical.byContradiction
  intro h
  apply d
  clear d
  induction w generalizing u with
  | nil => rfl
  | cons e w ih =>
    have f : e.1 ≠ a := fun eq => h ⟨e,by simp,eq⟩
    have nw : ¬ ∃ g ∈ w, g.1 = a := by
      rintro ⟨g,hg,eg⟩
      exact h ⟨g, List.mem_cons_of_mem _ hg, eg⟩
    exact (ih (fun g hg => legal g (List.mem_cons_of_mem _ hg)) nw (u := hit u e)).trans
      (preserve f (legal e (by simp)))

-- A second calculation tracks possible ancestry by union. It is not a sensor.
def spread (u : I → Bool) (e : I × I) : I → Bool :=
  fun j => if j = e.2 then u j || u e.1 else u j

theorem path {u v : I → Bool} {w : List (I × I)}
    (h : ∀ j, u j = true → v j = true) :
    ∀ j, play u w j = true → w.foldl spread v j = true := by
  induction w generalizing u v with
  | nil => exact h
  | cons e w ih =>
    apply ih (u := hit u e) (v := spread v e)
    intro j
    by_cases t : j = e.2
    · have a := h j
      have b := h e.1
      simp only [hit,spread,if_pos t]
      cases p : u j <;> cases q : u e.1 <;> simp_all
    · simpa [hit,spread,t] using h j

-- Public deterministic reuse, including a refusal output and subsequent state.
def future {S D O : Type} (step : S → D → S × O) (s : S) : List D → List O
  | [] => []
  | d :: ds => (step s d).2 :: future step (step s d).1 ds

theorem sameFuture {S D O : Type} (f g : S → D → S × O)
    (h : ∀ s d, f s d = g s d) (s : S) (w : List D) :
    future f s w = future g s w := by
  induction w generalizing s with
  | nil => rfl
  | cons d w ih => simp [future,h,ih]

-- Profiles are given by their comparisons with the two original directions.
abbrev V := Bool × Bool
def rx (z : V) : V := (z.1,z.1 ^^ z.2)
def ry (z : V) : V := (z.1 ^^ z.2,z.2)
def rz (z : V) : V := (z.2,z.1)
theorem triangle (z : V) : rx (ry (rx z)) = rz z := by
  rcases z with ⟨a,b⟩
  cases a <;> cases b <;> decide
theorem failure {X R : Type} (f : X → R) (q : X → Bool) (x y : X)
    (v : f x = f y) (d : q x ≠ q y) : ¬ ∃ g : R → Bool, ∀ z, g (f z) = q z := by
  rintro ⟨g,t⟩
  apply d
  rw [← t x, ← t y, v]

#print axioms mustUse
#print axioms path
#print axioms sameFuture
#print axioms triangle
#print axioms failure
end Role
