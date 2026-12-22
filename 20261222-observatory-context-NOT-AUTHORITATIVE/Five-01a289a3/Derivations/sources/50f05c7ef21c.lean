import LiveRivals

/-! Forget the preparation, field names and any specified memory task.
Ask whether there is any inaccessible destination under the two strict
writes. In the split case each orbit contains one lift of every write.
In the other case even a silent exchange is reachable from everywhere. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
open Privilege
variable {m : Return.Machine} {x y : Point} {s i j k : Label} {b d : Bool}

variable {g : Moves} {u v : Full}

inductive Reach (g : Moves) (u : Full) : Full → Prop where
  | start : Reach g u u
  | next {v : Full} (p : Reach g u v) (d : Bool) : Reach g u (push g d v)

def twin (u : Full) : Full := (u.1,!u.2)
def origin (g : Moves) (x : Point) (s : Label) (b : Bool) : Full := ((g s x,s),b)

theorem reaches (g : Moves) (x : Point) (b : Bool) (h : Hist s) :
    Reach g (origin g x s b) (edgePlus g x b h) := by
  rcases h with ⟨i,w,p⟩
  induction p with
  | beginAt =>
    change Reach _ _ ((g s x,s),color b [s])
    rw [start_color]; exact .start
  | @append i w p j n ih =>
    obtain ⟨d,rfl⟩ := (options i (color b w) j).mpr n
    change Reach _ _ (edgePlus g x b (advance b d ⟨i,w,p⟩))
    rw [push_ok]; exact .next ih d

theorem realization (g : Moves) (x : Point) (s : Label) (b : Bool) (v : Full) :
    Reach g (origin g x s b) v ↔ ∃ h : Hist s, edgePlus g x b h = v := by
  constructor
  · intro p
    induction p with
    | start =>
      exact ⟨initial s,Prod.ext rfl (start_color _)⟩
    | next _ d ih =>
      obtain ⟨h,rfl⟩ := ih
      exact ⟨advance b d h,push_ok g x b d h⟩
  · rintro ⟨h,rfl⟩; exact reaches g x b h

theorem reset (r : Reuse m x) (u : Full) :
    ∃ y s b, Reuse m y ∧ origin (moves m) y s b = u := by
  obtain ⟨n,e⟩ := periodic (moves m u.1.2) ((abc r).cancel u.1.2) u.1.1
  exact ⟨power (moves m u.1.2) u.1.1 n,u.1.2,u.2,reusable (unif r) _,
    Prod.ext (Prod.ext e rfl) rfl⟩

theorem transitive (r : Reuse m x) (bad : ¬m.Regular) (u v : Full) :
    Reach (moves m) u v := by
  obtain ⟨y,s,b,p,rfl⟩ := reset r u
  obtain ⟨h,l,a⟩ := all_fibres (abc p) (doubled p bad) s b v.1.1 v.1.2 v.2
  exact (realization _ _ _ _ _).mpr ⟨h,Prod.ext l a⟩

theorem covers (r : Reuse m x) (u : Full) (e : Point × Label) :
    ∃ c, Reach (moves m) u (e,c) := by
  obtain ⟨y,s,b,p,rfl⟩ := reset r u
  obtain ⟨h,l⟩ := all_edges (abc p) s e.1 e.2
  exact ⟨color b h.path,(realization _ _ _ _ _).mpr ⟨h,Prod.ext l rfl⟩⟩

theorem unique_lift (r : Reuse m x) (a : m.Regular) (u : Full) (e : Point × Label)
    (b c : Bool) (l : Reach (moves m) u (e,b)) (h : Reach (moves m) u (e,c)) : b = c := by
  obtain ⟨y,s,d,p,rfl⟩ := reset r u
  obtain ⟨U,k⟩ := (realization _ _ _ _ _).mp l
  obtain ⟨V,t⟩ := (realization _ _ _ _ _).mp h
  have q := predictable (abc p) ((fixed_iff p).mpr a) d U V
    ((observed (abc p) _ _).mpr ((congrArg Prod.fst k).trans (congrArg Prod.fst t).symm))
  exact congrArg Prod.snd (k.symm.trans (q.trans t))

theorem silent_swap (r : Reuse m x) (u : Full) :
    Reach (moves m) u (twin u) ↔ ¬m.Regular :=
  ⟨fun h a => (by decide : ∀ c : Bool, c ≠ !c) _
    (unique_lift r a u u.1 u.2 (!u.2) .start h),fun bad => transitive r bad _ _⟩

theorem compose_reach {w : Full} (p : Reach g u v) (q : Reach g v w) : Reach g u w := by
  induction q with
  | start => exact p
  | next _ d ih => exact .next ih d

theorem partition (r : Reuse m x) (a : m.Regular) (u v : Full) :
    Reach (moves m) u v ↔ ¬Reach (moves m) u (twin v) := by
  constructor
  · intro l h
    exact (by decide : ∀ c : Bool, c ≠ !c) _ (unique_lift r a u v.1 _ _ l h)
  · intro h
    obtain ⟨c,t⟩ := covers r u v.1
    rcases (by decide : ∀ b c : Bool, c = b ∨ c = !b) v.2 c with e|e
    · rw [e] at t; exact t
    · rw [e] at t; exact False.elim (h t)

-- One-sided closure alone, with no chosen quantity or readout.
def Closed (g : Moves) (P : Full → Prop) :=
  ∀ v d, P v → P (push g d v)
def Proper (P : Full → Prop) := (∃ u, P u) ∧ (∃ v, ¬P v)
def Split (g : Moves) := ∃ P, Proper P ∧ Closed g P

theorem stay {P : Full → Prop} (p : Closed g P) (l : P u) (h : Reach g u v) : P v := by
  induction h with
  | start => exact l
  | next _ d ih => exact p _ d ih

theorem split_iff (r : Reuse m x) : Split (moves m) ↔ m.Regular := by
  constructor
  · rintro ⟨P,⟨⟨u,l⟩,⟨v,h⟩⟩,p⟩
    exact Classical.byContradiction fun bad => h (stay p l (transitive r bad u v))
  · intro a
    let u : Full := ((x,0),false)
    exact ⟨Reach (moves m) u,⟨⟨u,.start⟩,⟨twin u,fun h => (silent_swap r u).mp h a⟩⟩,
      fun _ d l => .next l d⟩

#print axioms reaches
#print axioms realization
#print axioms reset
#print axioms transitive
#print axioms covers
#print axioms unique_lift
#print axioms silent_swap
#print axioms compose_reach
#print axioms partition
#print axioms stay
#print axioms split_iff
end TwistStudy.Memory.React.Formation.Handoff
