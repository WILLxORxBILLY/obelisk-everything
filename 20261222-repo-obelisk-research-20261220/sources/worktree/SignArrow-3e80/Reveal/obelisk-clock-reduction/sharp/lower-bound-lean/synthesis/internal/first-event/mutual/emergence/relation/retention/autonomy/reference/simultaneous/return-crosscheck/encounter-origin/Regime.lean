namespace OriginInterval
open EncounterOrigin BoundaryFoundation Workshop
open CommonOnly (aa bb abab e idx)
set_option autoImplicit false
set_option maxHeartbeats 1800000
variable {X : Type} {f : W → X}

def afterE (f : W → X) (w : W) := f (e++w)
def Pulse (f : W → X) := Future f e ≠ Future f (e++aa)
def Regime (f : W → X) := Doubles f ∧ Escapes f ∧ Pulse f

theorem reassociate (w : W) :
    Future (afterE f) w=Future f (e++w) := by
  funext t
  simp only [afterE,Future,List.append_assoc]

theorem project (h : Doubles f) (u : W) :
    Future (afterE f) u=Future f (u++e) := by
  rw [reassociate]
  exact CommonOnly.same h ((CommonOnly.initial u).trans (CommonOnly.rightCore u).symm)

theorem closed (h : Doubles f) : Pulse f ↔ Exact (afterE f) := by
  have v : Live (afterE f) ↔ Pulse f := by
    unfold Live Pulse
    rw [reassociate,reassociate,List.append_nil]
  constructor
  · intro p
    apply triangle.mpr
    refine ⟨?_,⟨aa,?_⟩,v.mpr p⟩
    · intro w
      simp only [reassociate,← List.append_assoc]
      exact h (e++w)
    · rw [reassociate,reassociate]
      exact CommonOnly.same h (by decide +kernel)
  · intro k
    exact v.mp (triangle.mp k).2.2

theorem early (h : Doubles f) : Reads idx (Future f) :=
  (Obelisk.recovery_iff_constant_on_fibres _ _).mpr (fun _ _ eq => CommonOnly.same h eq)

theorem late (h : Regime f) : Reads (Future f) idx9 := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro u v eq
  have cc : code u=code v := by
    apply ((closed h.1).mp h.2.2 _ _).mp
    rw [project h.1,project h.1]
    exact BoundaryFoundation.right eq e
  cases u <;> cases v
  · rfl
  · rename_i c w
    exact (h.2.1 (c::w) (Nat.succ_pos _) eq.symm).elim
  · rename_i c w
    exact (h.2.1 (c::w) (Nat.succ_pos _) eq).elim
  · exact congrArg some cc

theorem interval : Regime f ↔ Reads idx (Future f) ∧ Reads (Future f) idx9 := by
  constructor
  · exact fun h => ⟨early h.1,late h⟩
  · simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
    rintro ⟨a,b⟩
    refine ⟨?_,?_,fun eq => (by decide +kernel : idx9 e≠idx9 (e++aa)) (b _ _ eq)⟩
    · intro w
      have q := CommonOnly.valid w
      exact ⟨a _ _ (CommonOnly.now q.1),a _ _ (CommonOnly.now q.2)⟩
    · rintro (_|⟨c,w⟩) n eq
      · exact (Nat.lt_irrefl 0 n).elim
      · exact (by simp [idx9] : idx9 (c::w) ≠ idx9 []) (b _ _ eq)

theorem unavoidable (h : Regime f) {Y : Type} (tag : W → Y)
    (k : Reads tag (Future f)) : Function.Injective (tag ∘ sample) := by
  have a := late h
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k a
  intro i j eq
  simpa only [onto] using a _ _ (k (sample i) (sample j) eq)

theorem mature (h : Regime f) (u v : W) (a : 5 ≤ u.length) (b : 5 ≤ v.length) :
    Future f u=Future f v ↔ code u=code v := by
  have j := (closed h.1).mp h.2.2 u v
  rw [project h.1,project h.1] at j
  rw [show Future f (u++e)=Future f u from CommonOnly.afterLength h.1 _ a,
    show Future f (v++e)=Future f v from CommonOnly.afterLength h.1 _ b] at j
  exact j

theorem realizes (d : Seed) : Regime (read d retain) := by
  have g := (origin d retain).mpr rfl
  exact ⟨g.1,g.2,fun eq => (by decide +kernel : idx9 e ≠ idx9 (e++aa))
    ((nine d _ _).mp eq)⟩
end OriginInterval
