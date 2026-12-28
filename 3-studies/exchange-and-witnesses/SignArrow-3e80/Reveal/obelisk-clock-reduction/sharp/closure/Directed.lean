import Ports
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock.Device
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
lemma directedImage (i b) :
    M.total ≤ (M.trap i ⊔ M.trap (step i b)).comap ((M.T b).comp (M.P i)) := by
  apply iSup_le
  intro c x hx
  change M.T b (M.P i x) ∈ M.trap i ⊔ M.trap (step i b)
  by_cases z : M.T b (M.P i x) = 0
  · rw [z]; exact zero_mem _
  have a := M.tp c i x hx
  have j := M.path a (by simp [M.orth] : M.P i (M.P i x) = _) [b] (by
    rw [M.cons,K,one_apply_eq_self];exact z)
  have geo : ∀ (c i : V) b, walk c i [b] → c = i ∨ c = step i b := by
    simp only [walk]
    decide +kernel
  have t := M.tk c b _ a
  rcases geo c i b j with rfl|rfl
  · exact Submodule.mem_sup_left t
  · exact Submodule.mem_sup_right t

lemma trapAll (n : ℕ) : M.total ≤ ker (M.effect n covered) := by
  apply iSup_le
  intro c x hx
  apply M.pieces
  intro i
  apply (M.test_iff _ _ _).mpr
  intro w _ z
  exact ⟨rot i 0 c,by simpa only [rotSelf] using rotWalk i 0 c i w (M.path (M.tp c i _ hx) (by simp [M.orth] : M.P i (M.P i x) = _) w z)⟩

def Directed (n : ℕ) := ∀ i b x, M.P i x = x → M.T (!b) x = 0 →
    x ∈ ker (M.effect n covered) → M.T b x ∈ M.trap i ⊔ M.trap (step i b)

theorem directedCriterion (n : ℕ) :
    ker (M.effect (n+1) covered) = M.total ↔ M.Directed (n+1) := by
  constructor
  · intro e i b x l _ hx
    rw [e] at hx
    have t := M.directedImage i b hx
    rw [mem_comap,comp_apply,l] at t
    exact t
  intro h
  refine le_antisymm ?_ (M.trapAll _)
  intro x hx
  let y := x - proj M.total x
  have hy : y ∈ ker (M.effect (n+1) covered) := sub_mem hx (M.trapAll _ (pmem _ _))
  have kill (i) (b : Bool) : M.T b (M.P i y) = 0 := by
    have l : M.P i (M.P i y) = M.P i y := by simp [M.orth]
    obtain ⟨v,lv,m,o⟩ := M.liftMove l b
    have hv : v ∈ ker (M.effect (n+1) covered) := by
      apply (M.test_iff _ _ _).mpr
      rintro (_|⟨a,w⟩) hw z
      · simp at hw
      rw [M.cons] at z
      by_cases e : a = b
      · subst a
        rw [m] at z
        exact (M.test_iff _ _ _).mp (M.testP _ _ i _ hy) (b::w) hw (by rw [M.cons];exact z)
      have ne : a = !b := by revert e; cases a <;> cases b <;> decide
      rw [ne,o,map_zero] at z
      contradiction
    have r := h i b v lv o hv
    rw [m] at r
    have t : M.T b (M.P i y) ∈ M.total :=
      (sup_le (le_iSup M.trap i) (le_iSup M.trap (step i b))) r
    have p := M.perpT b _ (M.perpP i _ (psub M.total x))
    exact (inner_self_eq_zero (𝕜 := ℂ)).mp ((M.total.mem_orthogonal _).mp p _ t)
  have q (i) : M.P i y = 0 := by
    apply M.inj
    rw [map_zero,M.split false,kill,kill,add_zero]
  have e : y = 0 := by rw [← M.sum y]; simp [q]
  exact (sub_eq_zero.mp e).symm ▸ pmem _ _
#print axioms directedImage
#print axioms trapAll
#print axioms directedCriterion

theorem sharpCriterion :
    ker (M.effect (2*d+1) covered) = M.total ↔
    ∀ i b x, M.P i x = x → M.T (!b) x = 0 →
    x ∈ ker (M.effect (2*d+1) covered) →
    M.T b x ∈ M.safe (arc i) (2*d+1) ⊔ M.safe (arc (step i b)) (2*d+1) := by
  have size := M.pos
  have e (c) : M.safe (arc c) (2*d+1) = M.trap c :=
    le_antisymm (fun _ h => M.bridge h)
      ((antitone_nat_of_succ_le (M.dec _)) (by omega : 2*d+1 ≤ 3*d))
  simp only [e]
  exact M.directedCriterion _
#print axioms sharpCriterion
