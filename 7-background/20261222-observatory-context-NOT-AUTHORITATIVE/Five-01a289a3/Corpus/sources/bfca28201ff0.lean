import AxisRun

/-! A sound comparison that succeeds anywhere is automatically complete. The walk witnesses independent displacements in the actual reusable machine. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j : Key} {b : Bool}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

theorem complete_test (J : Join m x A P c e) (reg : m.Regular)
    (q : Quotients c e k) (p : FaithfulPoint m x P)
    {a : Experiment} (d : SoundAt P k a) {w : Path} (u : signal k a (home w) = 0) :
    Detects P k a := by
  have s := contact_signs J reg q p d u
  intro v
  refine ⟨fun h => ?_,d v⟩
  apply Classical.byContradiction
  intro n
  let t := spell (gmul tt (home v))
  have et : home t = gmul tt (home v) := reach _
  have ht := (together P t).mp (d t (by rw [et]; exact (contact_toggle k s u _).mpr n))
  have hv := (together P v).mp h
  have same : project k (home t) = project k (home v) ∨
      project (!k) (home t) = project (!k) (home v) := by
    rw [et]
    exact (by decide +kernel : ∀ k g, project k (gmul tt g) = project k g ∨
      project (!k) (gmul tt g) = project (!k) g) _ _
  have eq : P t = P v := by
    apply (ext _ _ _).mpr
    rcases same with f|f
    · have l := J.radial _ _ ((q.1 _ _).mpr f)
      exact ⟨l,(Eq.symm ht).trans (l.trans hv)⟩
    · have l := J.vertical _ _ ((q.2 _ _).mpr f)
      exact ⟨(Eq.trans ht l).trans (Eq.symm hv),l⟩
  have bad := (Joint.same m (m.regular_iff.mpr reg) x t v).mp ((p _ _).mp eq)
  rw [et] at bad
  exact (by decide : ∀ g, gmul tt g ≠ g) _ bad

theorem run_of_sound (J : Join m x A P c e) (reg : m.Regular)
    (q : Quotients c e k) (p : FaithfulPoint m x P) (h : Certificate P k) : Runs P := by
  obtain ⟨a,d,w,u⟩ := h
  have f := contact_signs J reg q p d u
  have common (g : G) : signal k a (gmul z g) = signal k a g := by
    have zed : ∀ k g, project k (gmul z g) = vary true (project k g) := by decide +kernel
    rw [signal,zed,zed,vary_word,response_add,f.1,f.2]; rfl
  apply one_run
  intro s b i n
  apply d
  change signal k a (spot s b (i.val+3)) = 0
  have flip := (contact_toggle k f u (spot s b i.val)).mpr (fun l => n (d _ l))
  rcases repeated s b i with r|r
  · rwa [r]
  · rwa [r,common]

def TwoAxes (P : Chart) := ∃ j l, j ≠ l ∧ Arrives P j ∧ Arrives P l

theorem seen_arrives {s : Label} {n : Nat} (h : SeenBy P s b n j) : Arrives P j := by
  obtain ⟨t,_,a,v⟩ := h
  exact ⟨_,a,v⟩

theorem run_two (h : Runs P) : TwoAxes P := by
  obtain ⟨j,l,d,u,v⟩ := (h 0 false).1
  exact ⟨j,l,d,seen_arrives u,seen_arrives v⟩

theorem independent_run (r : Reuse m x) (h : Runs P) (s : Label) (b : Bool) :
    ∃ i l : Nat, i ≤ 4 ∧ l ≤ 4 ∧ EqualFeet P (atStep s b i) ∧ EqualFeet P (atStep s b l) ∧
      Two.pairing (plus x.1 (eval (moves m) x (atStep s b i)).1)
        (plus x.1 (eval (moves m) x (atStep s b l)).1) = true := by
  obtain ⟨j,t,n,⟨i,u,a,y⟩,⟨l,v,g,f⟩⟩ := (h s b).1
  refine ⟨i,l,u,v,a,g,?_⟩
  unfold visibleAt at y f
  rw [displacement r,displacement r,y,f]
  exact (by decide : ∀ j t, j ≠ t →
    Two.pairing (Context.visible (mark j)) (Context.visible (mark t)) = true) _ _ n

#print axioms complete_test
#print axioms run_of_sound
#print axioms seen_arrives
#print axioms run_two
#print axioms independent_run
end TwistStudy.Memory.React.Formation.Handoff.Meridian
