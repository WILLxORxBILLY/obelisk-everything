import AxisSignal

/-! For the actual measured pair, a single coincidence and point separation force both sign responses. Neither cut invariance, product closure nor any count of readable levels is needed. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j : Key} {b : Bool}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

variable {a : Experiment}

theorem independent_signs (k : Bool) (g : G) (l r : Bool) :
    ∃ h, project k h = vary l (project k g) ∧
      project (!k) h = vary r (project (!k) g) := by
  revert k g l r; decide +kernel

def SoundAt (P : Chart) (k : Bool) (a : Experiment) :=
  ∀ w, signal k a (home w) = 0 → EqualFeet P w

def Certificate (P : Chart) (k : Bool) :=
  ∃ a, SoundAt P k a ∧ ∃ w, signal k a (home w) = 0

theorem contact_signs (J : Join m x A P c e) (reg : m.Regular)
    (q : Quotients c e k) (p : FaithfulPoint m x P)
    (d : SoundAt P k a) {w : Path} (hit : signal k a (home w) = 0) :
    response true false a = true ∧ response false true a = true := by
  have u := d w hit
  have diag := (together P w).mp u
  have separate (v : Path) (y : signal k a (home v) = 0)
      (z : project k (home v) = project k (home w) ∨
        project (!k) (home v) = project (!k) (home w)) : home v = home w := by
    have j := (together P v).mp (d v y)
    apply (Joint.same m (m.regular_iff.mpr reg) x v w).mp
    apply (p v w).mp
    apply (ext _ _ _).mpr
    rcases z with l|l
    · have b := J.radial v w ((q.1 v w).mpr l)
      exact ⟨b,(Eq.symm j).trans (b.trans diag)⟩
    · have b := J.vertical v w ((q.2 v w).mpr l)
      exact ⟨(Eq.trans j b).trans (Eq.symm diag),b⟩
  have toggle (l r : Bool) (n : l ≠ r) : response l r a = true := by
    obtain ⟨h,f,y⟩ := independent_signs k (home w) l r
    cases s : response l r a with
    | true => rfl
    | false =>
      have good : signal k a (home (spell h)) = 0 := by
        rw [reach,signal,f,y,vary_word,s]
        exact hit
      have e := separate (spell h) good (by
        rw [reach,f,y]
        cases l <;> cases r <;> first | exact .inl rfl | exact .inr rfl | exact False.elim (n rfl))
      rw [reach] at e; subst h
      cases l <;> cases r
      · contradiction
      · exact False.elim ((unitE true _).2.2.1 y.symm)
      · exact False.elim ((unitE true _).2.2.1 f.symm)
      · contradiction
  exact ⟨toggle true false (by decide),toggle false true (by decide)⟩

theorem signal_visible (k : Bool) (a : Experiment)
    (s : response true false a = true ∧ response false true a = true) (g : G) :
    Two.vis (signal k a g) = Two.vis (runE 0 0 a) := by
  rw [signal,compare_vis,s.1,s.2]
  have eq : Two.vis (project k g) = Two.vis (project (!k) g) := by revert k g; decide
  rw [eq]
  exact (by decide : ∀ i j, Circuit.xor i (Circuit.xor j j) = i) _ _

theorem contact_toggle {a : Experiment} (k : Bool)
    (s : response true false a = true ∧ response false true a = true)
    {w : G} (u : signal k a w = 0) (g : G) :
    signal k a (gmul tt g) = 0 ↔ signal k a g ≠ 0 := by
  have e := (signal_visible k a s g).trans (signal_visible k a s w).symm
  rw [u] at e
  have t : ∀ k g, project k (gmul tt g) = vary k (project k g) := by decide +kernel
  have b : response k (!k) a = true := by cases k; exact s.2; exact s.1
  rw [signal,t,t,vary_word,b]
  exact (by decide : ∀ x, Two.vis x = Two.vis 0 → (vary true x = 0 ↔ x ≠ 0)) _ e

#print axioms independent_signs
#print axioms contact_signs
#print axioms signal_visible
#print axioms contact_toggle
end TwistStudy.Memory.React.Formation.Handoff.Meridian
