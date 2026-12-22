import Hub
open Module LinearMap Submodule
open scoped InnerProductSpace ComplexConjugate
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
def pitch (b : Bool) (S : Space H) := S.map (M.T b)
def sideSpace (b : Bool) (S : Space H) := S.map (M.cycleOp (!b))
variable {M} {i : V} {b : Bool} {S D : Space H}
lemma Pair.returnU (f : M.Pair i b S D) {x} (h : x ∈ S) :
    M.U (M.T (!b) x) = M.cycleOp (!b) x := by
  rw [M.split b,f.stop x h,zero_add];rfl
lemma Pair.balance (f : M.Pair i b S D) {x y} (h : x ∈ S) (g : y ∈ S) :
    ⟪M.T b x,M.T b y⟫_ℂ + ⟪M.cycleOp (!b) x,M.cycleOp (!b) y⟫_ℂ = ⟪x,y⟫_ℂ := by
  rw [← f.returnU h,← f.returnU g,M.iso,← M.iso x y,M.split b x,M.split b y,
    inner_add_left,inner_add_right,inner_add_right]
  have n : step i b ≠ step i (!b) := by
    have a : ∀ i b, step i b ≠ step i (!b) := by decide +kernel
    exact a _ _
  rw [M.orthLoc (M.loc (f.loc x h) b) (M.loc (f.loc y g) (!b)) n,
    M.orthLoc (M.loc (f.loc x h) (!b)) (M.loc (f.loc y g) b) n.symm,zero_add,add_zero]
lemma Pair.separate (f : M.Pair i b S D) (g : M.Pair (step i b) b D S)
    {v w} (hv : v ∈ M.pitch b D) (hw : w ∈ M.sideSpace b S) : ⟪v,w⟫_ℂ = 0 := by
  obtain ⟨x,hx,rfl⟩ := hv
  obtain ⟨y,hy,rfl⟩ := hw
  have t := M.iso x (M.T (!b) y)
  have j : ∀ i b, step i b ≠ step i (!b) := by decide +kernel
  have k : ∀ i b, step (step i b) (!b) ≠ i := by decide +kernel
  rw [f.returnU hy,M.split b x,inner_add_left,
    M.orthLoc (g.loc x hx) (M.loc (f.loc y hy) (!b)) (j i b),
    M.orthLoc (M.loc (g.loc x hx) (!b)) (f.loc _ (f.bounce y hy)) (k i b),add_zero] at t
  exact t
lemma Pair.receive (f : M.Pair i b S D) : M.pitch b S ≤ D := by
  rintro _ ⟨x,h,rfl⟩;exact f.across x h
lemma Pair.ret (f : M.Pair i b S D) : M.sideSpace b S ≤ S := by
  rintro _ ⟨x,h,rfl⟩;exact f.bounce x h
lemma Pair.budget (f : M.Pair i b S D) (g : M.Pair (step i b) b D S) :
    finrank ℂ (M.pitch b D) + finrank ℂ (M.sideSpace b S) ≤ d := by
  have e : M.pitch b D ⊓ M.sideSpace b S = ⊥ := by
    apply eq_bot_iff.mpr
    intro x hx
    exact (inner_self_eq_zero (𝕜 := ℂ)).mp (f.separate g hx.1 hx.2)
  have t : M.pitch b D ⊔ M.sideSpace b S ≤ range (M.P i) :=
    (sup_le g.receive f.ret).trans (fun x h => ⟨x,f.loc x h⟩)
  have u := Submodule.finrank_mono t
  rw [M.size] at u
  rw [← Submodule.finrank_sup_add_finrank_inf_eq,e,finrank_bot,add_zero]
  exact u

lemma Pair.noLoop (f : M.Pair i b S D) {x} (h : x ∈ S) {z : ℂ}
    (unit : conj z * z = 1) (e : x = z • M.cycleOp (!b) x) : x = 0 := by
  have k := f.balance h h
  have a : ⟪x,x⟫_ℂ = ⟪M.cycleOp (!b) x,M.cycleOp (!b) x⟫_ℂ := by
    conv => lhs;rw [e,inner_smul_left,inner_smul_right,← mul_assoc,unit,one_mul]
  have r : M.T b x = 0 := (inner_self_eq_zero (𝕜 := ℂ)).mp (add_right_cancel
    (k.trans (a.trans (zero_add _).symm)))
  have c : M.cycleOp (!b) x = conj z • x := by
    conv => rhs;rw [e,smul_smul,unit,one_smul]
  have p (n) : x ∈ M.safe (edge i (!b)) n ∧ M.T (!b) x ∈ M.safe (edge i (!b)) n := by
    have u := M.inside (s := edge i (!b)) (f.loc x h) (Or.inl rfl : edge i (!b) i)
    have v := M.inside (s := edge i (!b)) (M.loc (f.loc x h) (!b)) (Or.inr rfl : edge i (!b) (step i (!b)))
    induction n with
    | zero => exact ⟨u,v⟩
    | succ n ih =>
      refine ⟨M.succ.mpr ⟨u,?_⟩,M.succ.mpr ⟨v,?_⟩⟩
      · intro t
        by_cases et : t = b
        · rw [et,r];exact zero_mem _
        have a' : t = !b := by revert et; cases t <;> cases b <;> decide
        rw [a'];exact ih.2
      · intro t
        by_cases et : t = b
        · rw [et,f.stop x h];exact zero_mem _
        have a' : t = !b := by revert et; cases t <;> cases b <;> decide
        rw [a']
        change M.cycleOp (!b) x ∈ _
        rw [c];exact smul_mem _ _ ih.1
  have q := (p (2*d)).1
  rw [M.noEdge] at q;exact q
#print axioms Pair.budget
#print axioms Pair.noLoop
