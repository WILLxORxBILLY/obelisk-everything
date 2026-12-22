import Four
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace ConfinementClock.Device
noncomputable section
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : Device H d)
def hub (b : Bool) (x y : H) := M.orbit x ⊔ (M.orbit y).map (M.T b)
lemma hubCross {b x y v} (h : v ∈ M.hub b x y) : M.T b v ∈ M.hub b y x := by
  obtain ⟨s,hs,t,⟨z,hz,rfl⟩,rfl⟩ := Submodule.mem_sup.mp h
  rw [map_add]
  exact add_mem (Submodule.mem_sup_right ⟨s,hs,rfl⟩) (Submodule.mem_sup_left (M.turn y b z hz))
lemma hubLoc {i b x y v} (l : M.P i x = x) (j : M.P (step i b) y = y) (h : v ∈ M.hub b x y) :
    M.P i v = v := by
  obtain ⟨s,hs,t,⟨z,hz,rfl⟩,rfl⟩ := Submodule.mem_sup.mp h
  obtain ⟨u,rfl⟩ := M.localOrb l hs
  obtain ⟨w,rfl⟩ := M.localOrb j hz
  have q := M.loc (by simp [M.orth] : M.P (step i b) (M.P (step i b) w) = _) b
  rw [back] at q
  rw [map_add,q];simp [M.orth]
lemma hubOut {b x y v} (p : M.orbit y ≤ M.constraint b x)
    (h : v ∈ M.hub b x y) : ∃ z ∈ M.orbit x, M.T (!b) z = M.T (!b) v := by
  obtain ⟨s,hs,t,⟨z,hz,rfl⟩,rfl⟩ := Submodule.mem_sup.mp h
  obtain ⟨a,ha,ea⟩ := (p hz).2
  exact ⟨s+a,add_mem hs ha,by rw [map_add,map_add,ea];rfl⟩

structure Pair (i : V) (b : Bool) (S D : Space H) : Prop where
  loc : ∀ v ∈ S, M.P i v = v
  across : ∀ v ∈ S, M.T b v ∈ D
  stop : ∀ v ∈ S, M.T b (M.T (!b) v) = 0
  bounce : Keeps (M.cycleOp (!b)) S
lemma hubPair {i b x y} (l : M.P i x = x) (j : M.P (step i b) y = y)
    (p : M.orbit x ≤ M.constraint b y) (q : M.orbit y ≤ M.constraint b x) :
    M.Pair i b (M.hub b x y) (M.hub b y x) := by
  refine ⟨fun _ h => M.hubLoc l j h,fun _ h => M.hubCross h,?_,?_⟩
  · intro v hv
    obtain ⟨z,hz,e⟩ := M.hubOut q hv
    rw [← e];exact (p hz).1
  · intro v hv
    obtain ⟨z,hz,e⟩ := M.hubOut q hv
    change M.T (!b) (M.T (!b) v) ∈ _
    rw [← e];exact Submodule.mem_sup_left (M.turn x (!b) z hz)

theorem fourSite {i b x} (l : M.P i x = x) (o : M.T (!b) x = 0)
    (h : x ∈ ker (M.effect (2*d+1) covered)) :
    ∃ S D, x ∈ S ∧ M.Pair i b S D ∧ M.Pair (step i b) b D S := by
  let y := M.T b x
  have j : M.P (step i b) y = y := M.loc l b
  have a : M.Live (2*d+1) i x (fun c => arc c (step i b)) := by
    rintro (_|⟨t,w⟩) hw z
    · simp at hw
    obtain ⟨c,g⟩ := (M.test_iff _ _ _).mp h _ hw z
    have f : walk (rot 0 i c) i (t::w) := by simpa only [rotSelf] using rotWalk 0 i c 0 _ g
    by_cases e : t = b
    · subst t
      refine ⟨_,?_,f⟩
      cases w with
      | nil => exact f.2
      | cons => exact f.2.1
    have et : t = !b := by revert e; cases t <;> cases b <;> decide
    rw [M.cons,et,o,map_zero] at z;contradiction
  have p : M.orbit x ≤ M.constraint b y :=
    M.screened (M.certify l a (fun _ e => e) (Or.inl (M.seed y)))
  have q : M.orbit y ≤ M.constraint b x := by
    have v : M.Live (2*d+0) (step i b) y (fun c => arc c (step i b) ∧ arc c i) :=
      M.nextLive a b
    exact M.screened (M.certify j v (fun _ e => by rw [back];exact e.2)
      (Or.inl (M.turn x b x (M.seed x))))
  exact ⟨_,_,Submodule.mem_sup_left (M.seed x),M.hubPair l j p q,
    M.hubPair j (by rw [back];exact l) q p⟩
#print axioms fourSite
