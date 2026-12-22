import Line
open Module Centers Origin
open scoped InnerProductSpace
namespace Event
variable {X : Type} (M : Device X) (a : X)
def blank (i : ℕ) := M.view (M.run^[i] a) = full
def writes (k : ℕ) := blank M a k ∧ M.send (M.run^[k] a) ≠ none
lemma backwards {k i : ℕ} (b : blank M a k) (le : i ≤ k) : blank M a i := by
  induction k with
  | zero => rwa [show i = 0 by omega]
  | succ k ih =>
    by_cases e : i = k+1
    · exact e.symm ▸ b
    apply ih _ (by omega)
    unfold blank at b
    rw [Function.iterate_succ_apply',M.record] at b
    exact ((Origin.first _ _).mp b).1
theorem threshold {k : ℕ} (e : writes M a k) (i : ℕ) :
    blank M a i ↔ i < k+1 := by
  refine ⟨?_,fun le => backwards M a e.1 (by omega)⟩
  intro b
  by_contra! ge
  have n := irreversible M (M.run^[k] a) (i-k-1) e.2
  rw [← Function.iterate_add_apply,show i-k-1+1+k = i by omega] at n
  exact n b
theorem unique {k l : ℕ} (u : writes M a k) (v : writes M a l) : k = l := by
  have h := (threshold M a u l).mp v.1
  have g := (threshold M a v k).mp u.1
  omega
theorem scheduled (k : ℕ) (b : Bool) :
    writes Line.system (Line.birth (k+1) b) k := by
  constructor
  · unfold blank;rw [Line.program,ite_eq_left (by omega)]
  · change Line.signal (Line.roll^[k] (Line.birth (k+1) b)) ≠ none
    rw [Line.orbit]
    simp [Line.signal,Line.birth]
theorem undecided (k : ℕ) (b : Bool) :
    Line.quiet.run = Line.system.run ∧
    (∀ n, blank Line.quiet (Line.birth (k+1) b) n) ∧
    (∀ i, blank Line.system (Line.birth (k+1) b) i ↔ i < k+1) :=
  ⟨rfl,fun _ => rfl,threshold _ _ (scheduled k b)⟩
section quantum
variable {H Z : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [NormedAddCommGroup Z] [InnerProductSpace ℂ Z]
structure Exact (N : ℕ) (U : H ≃ₗᵢ[ℂ] H) (x : H) (D : Bool → H →ₗ[ℂ] Z) : Prop where
  unit : ‖x‖ = 1
  read : ∀ p q, ⟪D false p,D false q⟫_ℂ + ⟪D true p,D true q⟫_ℂ = ⟪p,q⟫_ℂ
  blankPort : ∀ i, i ≤ N → blank M a i → D true (Age.vec U x i) = 0
  usedPort : ∀ i, i ≤ N → ¬ blank M a i → D false (Age.vec U x i) = 0
variable {U : H ≃ₗᵢ[ℂ] H} {x : H} {D : Bool → H →ₗ[ℂ] Z} {N k : ℕ}
theorem equivalence (e : writes M a k) (seen : k < N) :
    Exact M a N U x D ↔ Age.Mark N (k+1) U x D := by
  constructor
  · intro h
    refine ⟨by omega,seen,h.unit,h.read,?_,?_⟩
    · intro i b;exact h.blankPort i (by omega) ((threshold M a e i).mpr b)
    · intro i b c;exact h.usedPort i c (fun p => by have := (threshold M a e i).mp p;omega)
  · intro h
    refine ⟨h.unit,h.read,?_,?_⟩
    · intro i _ p;exact h.before i ((threshold M a e i).mp p)
    · intro i c p
      rw [threshold M a e] at p
      exact h.after i (by omega) c
theorem minimum [FiniteDimensional ℂ H] (e : writes M a k) (seen : k < N)
    (h : Exact M a N U x D) : N+1 ≤ finrank ℂ H :=
  Age.lower ((equivalence M a e seen).mp h)
theorem realize (e : writes M a k) (seen : k < N) :
    Exact M a N (Age.rot N) (Age.start N) (Age.test N (k+1)) ∧
      finrank ℂ (Age.H N) = N+1 := by
  rw [equivalence M a e seen]
  exact Age.upper (by omega) seen
theorem allDepths [FiniteDimensional ℂ H] (e : writes M a k) :
    ¬∀ n, Exact M a n U x D := by
  intro all
  have h := minimum M a e (show k < k + finrank ℂ H + 1 by omega) (all _)
  omega
end quantum
-- audit lines
#print axioms backwards
#print axioms threshold
#print axioms unique
#print axioms scheduled
#print axioms undecided
#print axioms equivalence
#print axioms minimum
#print axioms realize
#print axioms allDepths
