import AxisContact

/-! A fixed physical run. The first write comes from the initial mixed pair. Subsequent choices specify which input to replace, with no resets. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j : Key} {b : Bool}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

def itinerary : List Bool := [false,false,true,false,true]
def travel (s : Label) (b : Bool) (ds : List Bool) : Hist s :=
  ds.foldl (fun h d => advance b d h) (initial s)
def atStep (s : Label) (b : Bool) (n : Nat) :=
  (travel s b (itinerary.take n)).path

theorem step_actual (s : Label) (b d : Bool) (ds : List Bool) :
    let h := travel s b ds
    live b (travel s b (ds ++ [d])) = write h.last (color b h.path) d ∧
    (travel s b (ds ++ [d])).last = reply (follow d) b h := by
  simp only [travel,List.foldl_append,List.foldl_cons,List.foldl_nil]
  exact advance_ok _ _ _

def spot (s : Label) (b : Bool) (n : Nat) := home (atStep s b n)

theorem repeated :
    ∀ (s : Label) (b : Bool) (i : Fin 3),
      spot s b (i.val+3) = gmul tt (spot s b i.val) ∨
      spot s b (i.val+3) = gmul z (gmul tt (spot s b i.val)) := by decide +kernel

theorem visits :
    ∀ (s : Label) (b : Bool),
      (∀ j : Key, ∃ i : Fin 3, Context.visible (spot s b i.val) = Context.visible (mark j)) ∧
      (∃ j l : Key, j ≠ l ∧ Context.visible (spot s b 0) = Context.visible (mark j) ∧
        Context.visible (spot s b 1) = Context.visible (mark l)) := by decide +kernel

def SeenBy (P : Chart) (s : Label) (b : Bool) (n : Nat) (j : Key) :=
  ∃ t, t ≤ n ∧ EqualFeet P (atStep s b t) ∧ visibleAt (atStep s b t) = Context.visible (mark j)

def Runs (P : Chart) := ∀ s b,
  (∃ j l, j ≠ l ∧ SeenBy P s b 4 j ∧ SeenBy P s b 4 l) ∧ ∀ j, SeenBy P s b 5 j

theorem one_run (P : Chart)
    (h : ∀ s b (i : Fin 3), ¬ EqualFeet P (atStep s b i.val) →
      EqualFeet P (atStep s b (i.val+3))) : Runs P := by
  intro s b
  have pick (n : Nat) (i : Fin 3) (j : Key) (t : i.val+3 ≤ n)
      (v : Context.visible (spot s b i.val) = Context.visible (mark j)) : SeenBy P s b n j := by
    by_cases a : EqualFeet P (atStep s b i.val)
    · exact ⟨i.val,by omega,a,v⟩
    refine ⟨i.val+3,t,h _ _ _ a,?_⟩
    change Context.visible (spot s b (i.val+3)) = _
    rcases repeated s b i with r|r <;> rw [r,← v]
    · exact (by decide : ∀ g, Context.visible (gmul tt g) = Context.visible g) _
    · exact (by decide : ∀ g, Context.visible (gmul z (gmul tt g)) = Context.visible g) _
  obtain ⟨all,j,l,n,u,v⟩ := visits s b
  refine ⟨⟨j,l,n,pick 4 0 j (by decide) u,pick 4 1 l (by decide) v⟩,fun a => ?_⟩
  obtain ⟨i,r⟩ := all a
  exact pick _ i _ (by omega) r

#print axioms step_actual
#print axioms repeated
#print axioms visits
#print axioms one_run
end TwistStudy.Memory.React.Formation.Handoff.Meridian
