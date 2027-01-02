import CarryProbe

/-! The terminal event is a question about one current arm. Hitting any one attained depth supplies such an event, even where that arm identifies distinct histories. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 16000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {k : Bool} {u v w : Path} {f : Depth} {Y : Type}

variable {B : Type} {a : Path → B}

def observes (k : Bool) (a : Path → B) :=
  (∀ u v, output k u = output k v → a u = a v) ∧ ∃ u, a u ≠ a ([0,0]++u)

def panel (a : Path → B) (u : Path) := fun i => a (trial i ++ u)

def hit (f : Depth) (w u : Path) := decide (f u = f w)

def forecasts (r : Path → Y) (f : Depth) :=
  ∀ t : Path, Recovers r (fun w => f (t++w))

theorem repeated (k : Bool) (w : Path) :
    output k ([0,0]++w) = flip true (output k w) := by
  rw [multiply,show output k [0,0] = 2 by cases k <;> decide]; rfl

theorem attained (h : Reads k f) (w : Path) : observes k (hit f w) := by
  refine ⟨fun u v p => by unfold hit; rw [h.via _ _ p],w,?_⟩
  have n : f ([0,0]++w) ≠ f w := by
    intro e
    have eq := h.sign ([0,0]++w) w (by
      rw [← vis_value k,← vis_value k w,repeated]
      exact (by decide : ∀ a, Two.vis (flip true a) = Two.vis a) _) e
    rw [repeated] at eq
    exact (unitE true _).2.2.1 eq
  unfold hit; rw [decide_eq_false n,decide_eq_true (Eq.refl (f w))]; decide

theorem of_reversal (h : Reads k f) (q : Recovers f a) (n : OrderTest a) :
    observes k a := by
  have t (u v : Path) (p : output k u = output k v) :=
    criterion.mp q u v (h.via _ _ p)
  obtain ⟨u,v,d⟩ := n
  have s : output k (u++v) ≠ output k (v++u) := fun e => d (t _ _ e)
  refine ⟨t,u++v,fun e => d (e.trans (t _ _ ?_))⟩
  rw [repeated,multiply,multiply]
  rw [multiply,multiply] at s
  exact (by decide +kernel : ∀ x y : E, H x y ≠ H y x → flip true (H x y) = H y x) _ _ s

theorem panel_iff (h : observes k a) :
    panel a u = panel a v ↔ output k u = output k v := by
  let b := fun x => a (rep x)
  have run (t) : b (output k t) = a t := h.1 _ _ (represented k _)
  have change : seesSign b := by
    obtain ⟨w,d⟩ := h.2
    exact ⟨output k w,by rw [← repeated,run,run]; exact d⟩
  have eq : panel a = profile k b := by
    funext w i; exact (run _).symm
  rw [eq,profile_iff change]

theorem recover_output {r : Path → Y} (h : Reads k f) :
    forecasts r f ↔ Recovers r (output k) := by
  constructor
  · intro p
    exact criterion.mpr fun u v eq =>
      (context_exact h u v).mp fun t => criterion.mp (p t) _ _ eq
  · intro p t
    exact criterion.mpr fun u v eq =>
      (context_exact h u v).mpr (criterion.mp p u v eq) t

theorem terminal_iff {r : Path → Y} (h : Reads k f) (o : observes k a) :
    Recovers r (panel a) ↔ forecasts r f := by
  rw [recover_output h,criterion,criterion]
  exact forall_congr' fun _ => forall_congr' fun _ =>
    imp_congr_right fun _ => panel_iff o

theorem eight (k : Bool) : Wide (output k) 8 := by
  refine ⟨rep,fun x y e => ?_⟩
  rwa [represented,represented] at e

theorem exact_cost {r : Path → Y} (o : observes k a) (p : Recovers r (panel a)) :
    Wide r 8 ∧ Recovers (output k) (panel a) := by
  obtain ⟨l,d⟩ := eight k
  exact ⟨⟨l,fun i j e => d _ _ ((panel_iff o).mp (criterion.mp p _ _ e))⟩,
    criterion.mpr fun _ _ e => (panel_iff o).mpr e⟩

#print axioms repeated
#print axioms attained
#print axioms of_reversal
#print axioms panel_iff
#print axioms recover_output
#print axioms terminal_iff
#print axioms eight
#print axioms exact_cost
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Carry
