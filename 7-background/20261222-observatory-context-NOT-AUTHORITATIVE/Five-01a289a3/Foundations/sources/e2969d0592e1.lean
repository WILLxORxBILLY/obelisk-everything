import IdleSeparation

/-! Compile endpoint maps using only original words and the second
field's idle test. Every probe is undone before the next instruction.
The finite control tree can depend on the machine and preparation.
No label, transport measurement, order oracle or word log is an input. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000

inductive Tree where
  | finish (w : Path)
  | query (probe undo : Path) (yes no : Tree)

def eval (m : Machine) : Tree → Move
  | .finish w, y => act m w y
  | .query p u a b, y =>
    let z := act m p y
    if idle z then eval m a (act m u z) else eval m b (act m u z)

def Restores (m : Machine) : Tree → Prop
  | .finish _ => True
  | .query p u a b => (∀ y, act m u (act m p y) = y) ∧ Restores m a ∧ Restores m b

def branch (p u : Path) (yes : Bool) (a b : Tree) :=
  if yes then Tree.query p u a b else Tree.query p u b a

theorem guarded (p u : Path) (b : Bool) {s t : Tree}
    (back : ∀ y, act m u (act m p y) = y) (a : Restores m s) (l : Restores m t) :
    Restores m (branch p u b s t) ∧ ∀ y, eval m (branch p u b s t) y =
      if idle (act m p y) = b then eval m s y else eval m t y := by
  cases b <;> simp only [branch,Restores,eval,back,Bool.false_eq_true,ite_false,ite_true]
  · refine ⟨⟨fun _ => trivial,l,a⟩,fun y => ?_⟩
    cases idle (act m p y) <;> simp
  · refine ⟨⟨fun _ => trivial,a,l⟩,fun y => ?_⟩
    cases idle (act m p y) <;> simp

theorem override_at (r : Reuse m x) (ok : NoVisibleInvolution m) (y v : X) {fallback : Tree}
    (base : Restores m fallback) (l : List X) :
    ∃ pl, Restores m pl ∧ eval m pl y = v ∧
      ∀ z ∈ l, z ≠ y → eval m pl z = eval m fallback z := by
  induction l with
  | nil =>
    obtain ⟨w,e⟩ := onto r y v
    exact ⟨.finish w,by simp [Restores],by rw [eval]; exact e,by simp⟩
  | cons z l ih =>
    obtain ⟨a,good,h,t⟩ := ih
    by_cases f : y = z
    · refine ⟨a,good,h,fun s mem ne => ?_⟩
      exact t s ((List.mem_cons.mp mem).resolve_left (by grind)) ne
    obtain ⟨p,sep⟩ := separate_idle r ok y z f
    obtain ⟨u,back,_⟩ := inverse r p
    obtain ⟨safe,e⟩ := guarded p u (idle (act m p y)) back good base
    refine ⟨_,safe,by rw [e,ite_eq_left rfl,h],fun s mem ne => ?_⟩
    rw [e]
    split
    · rename_i g
      exact t s ((List.mem_cons.mp mem).resolve_left (by grind)) ne
    · rfl

theorem compile_list (r : Reuse m x) (ok : NoVisibleInvolution m) (f : Move) (l : List X) :
    ∃ pl, Restores m pl ∧ ∀ y ∈ l, eval m pl y = f y := by
  induction l with
  | nil => exact ⟨.finish [],by simp [Restores],by simp⟩
  | cons y l ih =>
    obtain ⟨prev,good,t⟩ := ih
    obtain ⟨pl,safe,h,e⟩ := override_at r ok y (f y) good l
    refine ⟨pl,safe,fun z mem => ?_⟩
    by_cases ne : z = y
    · rw [ne,h]
    have a := (List.mem_cons.mp mem).resolve_left ne
    exact (e z a ne).trans (t _ a)

theorem all_maps (r : Reuse m x) (ok : NoVisibleInvolution m) (f : Move) :
    ∃ pl, Restores m pl ∧ eval m pl = f := by
  obtain ⟨pl,safe,e⟩ := compile_list r ok f ((List.finRange 16).map state)
  exact ⟨pl,safe,funext fun y => e _ (List.mem_map.mpr ⟨name y,List.mem_finRange _,pack_state y⟩)⟩

def CanAct (m : Machine) (x : X) (d : Path) :=
  ∃ pl, Restores m pl ∧ Implements m x d (eval m pl)

theorem field_iff (r : Reuse m x) (h : Swap m i j d) : CanAct m x d ↔ m.Regular := by
  constructor
  · rintro ⟨_,_,p⟩
    exact (switch_iff r h).mp ⟨_,p⟩
  · intro reg
    obtain ⟨f,p⟩ := (switch_iff r h).mpr reg
    obtain ⟨pl,safe,e⟩ := all_maps r (squared (m.regular_iff.mpr reg)) f
    exact ⟨pl,safe,e.symm ▸ p⟩

theorem field_bulk (f : Bulk) (hf : Blind f) (g : G) (hg : Central g) (odd : aa g = 1)
    (a : Fin 4) (l : Routes.I) {A : Dec} (ha : Decorates f g a l A)
    (r : Reuse m x) (h : Swap m i j d) :
    (CanAct m x d ∧ ∃ kit, Reading m x A kit) ↔ m.Regular ∧ Matches f twist := by
  rw [field_iff r h]
  have goal := bulk_iff f hf g hg odd a l ha r h
  rw [works_iff r h] at goal
  exact goal

#print axioms guarded
#print axioms all_maps
#print axioms field_iff
#print axioms field_bulk
#print axioms override_at
#print axioms compile_list
end TwistStudy.Memory.React
