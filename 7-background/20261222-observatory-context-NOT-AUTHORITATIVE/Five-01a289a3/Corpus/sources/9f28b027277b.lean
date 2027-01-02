import CarryActivity

/-! A depth that cannot continue by itself still supplies a nonconstant compositional input. On a band this two-valued projection is maximal among all readings of the depth that remain predictable under composition. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}
variable {P : Chart} {j : Key} {b o : Bool} {L R : Path → Path} {s : Fin 4}

variable {a : Path → Y}

def available (f : Depth) (a : Path → Y) :=
  ∀ t : Path, Recovers f (fun w => a (t++w))

def part (j : Key) (s : Fin 4) (w : Path) := foldTo j s (visibleAt w)

theorem projects (D : Data P k) (l : Leg P f L)
    (fold : ∀ w, visibleAt (L w) = foldTo j s (visibleAt w)) :
    Recovers f (part j s) := by
  refine criterion.mpr fun u v e => ?_
  unfold part; rw [← fold,← fold]
  exact congrArg Context.visible ((leg_iff D l _ _).mp e)

theorem part_mul (n : ¬onLine j s) (u v : Path) :
    part j s (u++v) = Circuit.xor (part j s u) (part j s v) := by
  unfold part visibleAt
  rw [(Joint.append true (wired false) _ _).1]
  have p : ∀ g t, Context.visible (gmul g t) =
      Circuit.xor (Context.visible g) (Context.visible t) := by decide +kernel
  rw [p,(linear_fold j s n).1]

theorem part_runs (n : ¬onLine j s) : runs (wire (part j s)) := by
  apply executable.mpr
  intro i
  apply criterion.mpr
  intro u v eq
  change part j s ([i]++u) = part j s ([i]++v)
  rw [part_mul n,part_mul n,eq]

theorem two_values (n : ¬onLine j s) :
    part j s [] ≠ part j s [j] ∧
    ∀ w, part j s w = part j s [] ∨ part j s w = part j s [j] := by
  have h : ∀ j s, ¬onLine j s → part j s [] ≠ part j s [j] ∧
      ∀ x, foldTo j s x = part j s [] ∨ foldTo j s x = part j s [j] := by
    unfold onLine; decide +kernel
  exact ⟨(h j s n).1,fun _ => (h j s n).2 _⟩

theorem forget_sign (h : Reads o f) (bad : ¬forecasts f f) (p : available f a) :
    Recovers visibleAt a := by
  have now : Recovers f a := p []
  have via (u v : Path) (e : output o u = output o v) :=
    criterion.mp now _ _ (h.via _ _ e)
  have quiet (w : Path) : a w = a ([0,0]++w) := by
    apply Classical.byContradiction
    intro e
    apply bad
    apply (terminal_iff h (a := a) ⟨via,w,e⟩).mp
    exact criterion.mpr fun u v d => funext fun i => criterion.mp (p (trial i)) u v d
  apply criterion.mpr
  intro u v eq
  have two : ∀ k g l, Context.visible g = Context.visible l →
      project k g = project k l ∨ flip true (project k g) = project k l := by decide +kernel
  rcases two o (home u) (home v) eq with d | d
  · exact via _ _ d
  · exact (quiet u).trans (via _ _ (by rw [repeated]; exact d))

theorem band_bad (D : Data P k) (l : Leg P f L) (h : Reads o f) (B : Band P j b)
    (n : ¬onLine j s) (fold : ∀ w, visibleAt (L w) = foldTo j s (visibleAt w)) :
    ¬forecasts f f := by
  obtain ⟨v,e,_,d⟩ := everywhere D l h B n fold []
  exact fun z => d ((step_equiv h v []).mpr (criterion.mp ((recover_output h).mp z) v [] e))

theorem maximum (D : Data P k) (l : Leg P f L) (h : Reads o f) (B : Band P j b)
    (n : ¬onLine j s) (fold : ∀ w, visibleAt (L w) = foldTo j s (visibleAt w)) :
    available f a ↔ Recovers (part j s) a := by
  constructor
  · intro p
    have quiet := forget_sign h (band_bad D l h B n fold) p
    refine criterion.mpr fun u v e => ?_
    obtain ⟨w,q,t⟩ := twin_sign D l B fold h u (visibleAt v) e
    exact (criterion.mp (p []) _ _ t).symm.trans (criterion.mp quiet _ _ q)
  · intro c t
    apply criterion.mpr
    intro u v e
    apply criterion.mp c
    rw [part_mul n,part_mul n,criterion.mp (projects D l fold) _ _ e]

theorem through_depth (D : Data P k) (l : Leg P f L) (h : Reads o f) (B : Band P j b)
    (n : ¬onLine j s) (fold : ∀ w, visibleAt (L w) = foldTo j s (visibleAt w))
    (c : Recovers f a) (p : runs (wire a)) : Recovers (part j s) a := by
  apply (maximum D l h B n fold).mp
  intro t
  have recov : Recovers a (fun w => a (t++w)) :=
    wire_keeps.mp (leads p (wire_keeps.mpr (criterion.mpr fun _ _ e => e)) t)
  exact criterion.mpr fun u v e => criterion.mp recov _ _ (criterion.mp c u v e)

#print axioms projects
#print axioms part_mul
#print axioms part_runs
#print axioms two_values
#print axioms forget_sign
#print axioms band_bad
#print axioms maximum
#print axioms through_depth
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
