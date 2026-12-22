import Budget
open Module LinearMap Submodule
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
def shield (b : Bool) (n : ℕ) : Space H := ⨅ k, M.test b n k
lemma fromSafe {b i n k m x} (l : M.P i x = x) (h : x ∈ M.safe (arc i) m)
    (r : 2*n+2*k ≤ m+2) : x ∈ M.test b n k := by
  induction k generalizing n m x with
  | zero => simp [test]
  | succ k ih =>
    induction n generalizing m x with
    | zero => simp [test]
    | succ n j =>
      obtain ⟨u,rfl⟩ : ∃ u, m = u+1+1 := ⟨m-2,by omega⟩
      have p (a t) := (M.succ.mp ((M.succ.mp h).2 a)).2 t
      apply M.rule.mpr
      refine ⟨?_,j (M.twice l b) (p b b) (by omega),ih (M.twice l (!b)) (p (!b) (!b)) (by omega)⟩
      have g : ∀ (i : V) b, ¬ arc i (step (step i b) (!b)) := by decide +kernel
      exact (M.loc (M.loc l b) (!b)).symm.trans
        (room_iff.mp (M.sub _ _ (p b (!b))) _ (g i b))
lemma hold {b n x} (h : x ∈ M.shield b n) : M.cycleOp (!b) x ∈ M.shield b n := by
  apply (mem_iInf _).mpr
  intro k
  cases n with
  | zero => cases k <;> simp [test]
  | succ n => exact (M.rule.mp ((mem_iInf _).mp h (k+1))).2.2
def ready (b : Bool) : ℕ → Space H
| 0 => ⊤
| n+1 => (ready b n).comap (M.T b) ⊓ (M.shield b ((n+1)/2)).comap (M.cycleOp (!b))
def guard (b : Bool) (n : ℕ) (a c : Prop) : Space H := by
  classical
  exact if c then if a then ⊥ else
    match n with
    | 0 => ⊤
    | t+1 => ker (M.cycleOp (!b)) ⊓ (M.shield b (t/2)).comap (M.T b)
  else if a then M.shield b (n/2) else M.ready b n
lemma mark {b n a c x} (h : x ∈ M.guard b (n+1) a c) :
    M.cycleOp (!b) x ∈ M.guard b (n+1) True c := by
  by_cases u : c <;> by_cases v : a <;> simp only [guard,ite_eq_left,ite_eq_right,u,v,not_false_eq_true,
    mem_inf,mem_ker,mem_bot] at h ⊢
  · rw [h,map_zero]
  · exact h.1
  · exact M.hold h
  · exact h.2
lemma crossGuard {b n a c x} (h : x ∈ M.guard b (n+1) a c) :
    M.T b x ∈ M.guard b n c a := by
  by_cases u : c <;> by_cases v : a <;> simp [guard,u,v] at h ⊢
  · rw [h,map_zero]
  · exact h.2
  · cases n with
    | zero => exact mem_top
    | succ n =>
      have s : x ∈ M.shield b (n/2+1) := by rwa [show n/2+1 = (n+1+1)/2 by omega]
      have e := (M.rule.mp ((mem_iInf _).mp s 1)).1
      refine ⟨?_,(mem_iInf _).mpr fun k => ?_⟩
      · change M.T (!b) (M.T (!b) (M.T b x)) = 0
        rw [e,map_zero]
      · cases k with
        | zero => simp [test]
        | succ k => exact (M.rule.mp ((mem_iInf _).mp s (k+1))).2.1
  · exact h.1
