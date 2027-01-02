import Orbit
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
lemma hasCover {n i x s} (h : M.Live n i x s) (e : x ≠ 0) : ∃ c, s c ∧ arc c i := by
  induction n generalizing i x s with
  | zero => exact h [] rfl e
  | succ n ih =>
    by_contra r
    have q (b) : M.T b x = 0 := by
      by_contra z
      obtain ⟨c,k,_⟩ := ih (M.nextLive h b) z
      exact r ⟨c,k⟩
    apply e
    apply M.inj
    rw [map_zero,M.split false,q,q,add_zero]

def constraint (b : Bool) (y : H) : Space H :=
  ker ((M.T b).comp (M.T (!b))) ⊓
    ((M.orbit y).map (M.T (!b))).comap ((M.T (!b)).comp (M.T b))

lemma certify {n m i b x y s} (l : M.P i x = x) (h : M.Live (2*n+m) i x s)
    (a : ∀ c, s c → arc c (step i b))
    (r : M.T b x ∈ M.orbit y ∨ ∀ c, s c → c = i) :
    x ∈ M.screen i (M.constraint b y) n := by
  induction n generalizing x s with
  | zero => exact ⟨x,l⟩
  | succ n ih =>
    rw [show 2*(n+1)+m = 2*n+m+1+1 by omega] at h
    have side (c) (ci : arc c i) (co : arc c (step i (!b))) (cs : s c) : c = i := by
      have g : ∀ (c i : V) b, arc c i → arc c (step i (!b)) → arc c (step i b) → c = i :=
        by decide +kernel
      exact g c i b ci co (a c cs)
    apply M.screenStep.mpr
    refine ⟨⟨x,l⟩,⟨?_,?_⟩,?_⟩
    · change M.T b (M.T (!b) x) = 0
      by_contra ne
      obtain ⟨c,⟨⟨cs,ci⟩,co⟩,cf⟩ := M.hasCover (M.nextLive (M.nextLive h (!b)) b) ne
      have g : ∀ (i : V) b, ¬ arc i (step (step i (!b)) b) := by decide +kernel
      exact g i b (side c ci co cs ▸ cf)
    · change M.T (!b) (M.T b x) ∈ (M.orbit y).map (M.T (!b))
      rcases r with R|R
      · exact ⟨_,R,rfl⟩
      have z : M.T (!b) (M.T b x) = 0 := by
        by_contra ne
        obtain ⟨c,⟨⟨cs,_⟩,_⟩,cf⟩ := M.hasCover (M.nextLive (M.nextLive h b) (!b)) ne
        have g : ∀ (i : V) b, ¬ arc i (step (step i b) (!b)) := by decide +kernel
        exact g i b (R c cs ▸ cf)
      rw [z];exact zero_mem _
    · intro t
      have u := M.nextLive (M.nextLive h t) t
      rw [back] at u
      apply ih (M.twice l t) u (fun c e => a c e.1.1)
      by_cases eq : t = b
      · subst t
        rcases r with R|R
        · exact Or.inl (M.turn y b _ R)
        exact Or.inr fun c e => R c e.1.1
      have et : t = !b := by revert eq; cases t <;> cases b <;> decide
      subst t
      exact Or.inr fun c e => side c e.1.2 e.2 e.1.1
