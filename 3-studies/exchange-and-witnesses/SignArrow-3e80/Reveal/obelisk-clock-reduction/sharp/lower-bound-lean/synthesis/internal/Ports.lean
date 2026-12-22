import Memory
open Module LinearMap ConfinementClock ConfinementClock.ClockDevice Fabric Monitor
open scoped InnerProductSpace
noncomputable section
namespace Ports
variable {X : Type} [NormedAddCommGroup X] [InnerProductSpace ℂ X] [FiniteDimensional ℂ X]
variable {d n : ℕ} (M : ClockDevice X d)
theorem active (b : Bool) : ∃ x, M.T b x ≠ 0 := by
  by_contra! zero
  have live (m : ℕ) (i : V) (x : X) (h : M.P i x = x) :
      x ∈ M.safe (edge i (!b)) m := by
    induction m generalizing i x with
    | zero => exact M.inside h (Or.inl rfl : edge i (!b) i)
    | succ m ih =>
      apply M.succ.mpr
      refine ⟨M.inside h (Or.inl rfl),?_⟩
      intro t
      by_cases e : t = b
      · rw [e,zero];exact Submodule.zero_mem _
      have q : t = !b := by cases b <;> cases t <;> simp_all only [Bool.not_true,Bool.not_false] <;> contradiction
      rw [q]
      have s := ih _ _ (M.loc h (!b))
      rwa [show edge (step i (!b)) (!b) = edge i (!b) by funext j;simp [edge,back,or_comm]] at s
  have bot : range (M.P 0) = ⊥ := by
    apply eq_bot_iff.mpr
    rintro _ ⟨x,rfl⟩
    have s := live (2*d) 0 (M.P 0 x) (by simp [M.orth])
    rwa [M.noEdge] at s
  have size := M.size 0
  rw [bot,finrank_bot] at size
  exact (Nat.ne_of_gt M.pos) size.symm
lemma selector (b : Bool) : ∃ a : X × X, ∀ t : Bool,
    ⟪a.2,M.T t a.1⟫_ℂ = if b = t then 1 else 0 := by
  obtain ⟨x,h⟩ := active M b
  let y := M.T b x
  have k : ⟪y,y⟫_ℂ ≠ 0 := fun e => h (inner_self_eq_zero.mp e)
  refine ⟨((⟪y,y⟫_ℂ)⁻¹ • x,y),?_⟩
  intro t
  simp only [map_smul,inner_smul_right]
  by_cases e : b = t
  · subst t; rw [ite_eq_left rfl];exact inv_mul_cancel₀ k
  have q : t = (!b) := by cases b <;> cases t <;> first | rfl | exact (e rfl).elim
  rw [ite_eq_right e,q]
  exact (congrArg ((⟪y,y⟫_ℂ)⁻¹ * ·) (ports M b x x)).trans (mul_zero _)
abbrev Probe (X : Type) (n : ℕ) := Fin n → X × X
def amp (w : Word n) (a : Probe X n) :=
  ∏ i, ⟪(a i).2,M.T (w i) (a i).1⟫_ℂ
lemma independent (n : ℕ) : ∃ trial : Word n → Probe X n, ∀ w v,
    amp M v (trial w) = if w = v then 1 else 0 := by
  choose a ha using selector M
  refine ⟨fun w i => a (w i),?_⟩
  intro w v
  simp only [amp,ha]
  by_cases h : w = v
  · subst v;simp
  rw [ite_eq_right h]
  obtain ⟨i,e⟩ := Function.ne_iff.mp h
  exact Finset.prod_eq_zero (Finset.mem_univ i) (ite_eq_right e)
variable {J : Type} [Fintype J]
def test (B : J → Probe X n → ℂ) (tag : J → Bool)
    (f : Bool → Bool) (a c : Probe X n) :=
  ∑ j, if f (tag j) then ⟪B j a,B j c⟫_ℂ else 0
def All (B : J → Probe X n → ℂ) (tag : J → Bool) :=
  ∀ f a c, test B tag f a c = test (amp M) escape f a c
theorem lower (B : J → Probe X n → ℂ) (tag : J → Bool) (h : All M B tag) :
    2^n ≤ Fintype.card J := by
  obtain ⟨trial,delta⟩ := independent M n
  apply Monitor.count (fun w : Word n => (WithLp.toLp 2 fun j => B j (trial w) : EuclideanSpace ℂ J))
  intro w v
  have t := h (fun _ => true) (trial w) (trial v)
  simp only [test,ite_true,delta] at t
  rw [PiLp.inner_apply]
  exact t.trans (basisGram w v)
theorem fixedDevice (n : ℕ) :
    (All M (amp M : Word n → Probe X n → ℂ) escape ∧ Fintype.card (Word n) = 2^n) ∧
    ∀ (J : Type) [Fintype J] (B : J → Probe X n → ℂ) (tag : J → Bool),
      All M B tag → 2^n ≤ Fintype.card J :=
  ⟨⟨fun _ _ _ => rfl,by simp [Word]⟩,fun _ _ => lower M⟩
#print axioms active
#print axioms selector
#print axioms independent
#print axioms lower
#print axioms fixedDevice
