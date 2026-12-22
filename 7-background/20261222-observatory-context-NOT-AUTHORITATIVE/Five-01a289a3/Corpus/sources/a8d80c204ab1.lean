import SourceCopies

/-! Connect the stream result to the two original setpoints. An optional restriction lets the slot decision see only whether the feet coincide. Classify that restriction without assuming a graph or preferring one answer. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 18000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

variable {r : Rule} {s : Key} {k : Bool} {P : Chart} {i : Fin 4}
variable {m : Return.Machine} {x : Point} {A : Dec} {c e : Kit}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

/-- No clock, naming of a depth level, or access to either numerical depth
beyond the answer to their comparison. All four Boolean functions are allowed. -/
def FromComparison (P : Chart) (r : Rule) :=
  Recovers (EqualFeet P) (fun w => r (home w))

def CanDrive (P : Chart) := ∃ r, FromComparison P r ∧ Complete r

theorem alignment (a : Diagonal P []) :
    CanDrive P ↔ ∃ i : Fin 4, i ≠ 0 ∧ Shape P i := by
  constructor
  · rintro ⟨r,f,b⟩
    obtain ⟨i,n,d,rfl⟩ := (classification r).mp b
    have sound (u v : Path) (h : Diagonal P u ↔ Diagonal P v) :
        Graph i (home u) ↔ Graph i (home v) := by
      have eq := criterion.mp f u v (propext ((together _ _).trans
        (h.trans (together _ _).symm)))
      have y := (by decide : ∀ d b c : Bool, (d ^^ b) = (d ^^ c) → b = c)
        d _ _ eq
      rw [← graph_true,← graph_true,y]
    have z : Graph i (home []) := (by unfold Graph; decide : ∀ i, Graph i (home [])) i
    have keep (w : Path) (l : Diagonal P w) : Graph i (home w) :=
      (sound [] w (iff_of_true a l)).mp z
    have off : ¬ Graph i (home (spell tt)) := by
      rw [reach]
      exact (by unfold Graph; decide : ∀ i, ¬Graph i tt) i
    refine ⟨i,n,fun w => ⟨keep w,fun u => ?_⟩⟩
    apply Classical.byContradiction
    intro no
    exact off ((sound w (spell tt) (iff_of_false no (fun v => off (keep _ v)))).mp u)
  · rintro ⟨i,n,h⟩
    refine ⟨graphBit i,criterion.mpr ?_,(classification _).mpr ⟨i,n,false,?_⟩⟩
    · intro u v eq
      exact Bool.eq_iff_iff.mpr ((graph_true i _).trans ((h u).symm.trans
        ((together _ _).symm.trans ((Iff.of_eq eq).trans
        ((together _ _).trans ((h v).trans (graph_true _ _).symm))))))
    · funext g
      simp [orient]

theorem explicit_rule (h : Shape P i) :
    ∀ w, (graphBit i (home w) = true ↔ EqualFeet P w) :=
  fun w => (graph_true _ _).trans ((h w).symm.trans (together _ _).symm)

theorem realization (i : Fin 4) : CanDrive (model i) ↔ i ≠ 0 := by
  rw [alignment (graph_idle (model_shape i))]
  constructor
  · rintro ⟨j,b,q⟩
    exact (graph_unique (model_shape i) q).symm ▸ b
  · exact fun n => ⟨i,n,model_shape i⟩

theorem boundary (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (reuse : Reuse m x) (u : Candidate m x A c e P) :
    m.Regular ∧ Matches F twist ∧ Table A H ∧
    (CanDrive P ↔ TwoAxes P ∧ ¬ Shape P 0) ∧
    (CanDrive P ↔ ¬Rectangle P ∧ ¬ Shape P 0) := by
  obtain ⟨reg,w,T,_,_,_,_,_,shapes,grid⟩ := axis_criterion hf hz a ha reuse u
  have start := idle_of_feet u.1 (t := true) T u.2.2.1 u.2.2.2.1
  have test : CanDrive P ↔ TwoAxes P ∧ ¬ Shape P 0 := by
    rw [alignment start,shapes]
    constructor
    · rintro ⟨i,n,q⟩
      exact ⟨⟨i,q⟩,fun z => n (graph_unique q z)⟩
    · rintro ⟨⟨i,q⟩,no⟩
      exact ⟨i,fun e => no (e ▸ q),q⟩
  exact ⟨reg,w,T,test,by rw [← grid]; exact test⟩

def atTime (P : Chart) (r : Rule) (s : Key) (n : Nat) := P (spell (point r s n))

theorem needs_both (D : Data P k) (all : Covers r s) (h : Local r s) :
    Recovers (atTime P r s) (emits r s) ∧
    ¬Recovers (fun n => left P (spell (point r s n))) (emits r s) ∧
    ¬Recovers (fun n => right P (spell (point r s n))) (emits r s) := by
  have no (f : Depth) (o : Bool) (p : Reads o f)
      (b : Recovers (fun n => f (spell (point r s n))) (emits r s)) : False := by
    apply (neither all h o).1
    apply criterion.mpr
    intro i j eq
    exact criterion.mp b i j (p.via _ _ (by unfold output; rw [reach,reach]; exact eq))
  refine ⟨criterion.mpr ?_,no _ _ D.first,no _ _ D.second⟩
  intro i j e
  have p := (D.point _ _).mp e
  rw [reach,reach] at p
  exact criterion.mp h i j p

#print axioms alignment
#print axioms explicit_rule
#print axioms realization
#print axioms boundary
#print axioms needs_both
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
