import LiveDevices

/-! The two tests for the combined system use no interpreter for
history, no parity observable, and no specified field question.
One compares a product after two uses of a local device. The other
asks whether every destination is attainable. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
open Privilege
variable {m : Return.Machine} {x y : Point} {s i j k : Label} {b d : Bool}

open Circuit.Routes
variable {g : Moves} {u v : Full} {f : Devices} {w : Routing} {o : Bool}

-- Evaluate the term outputs themselves. The new active pair supplies
-- its mixed label for the next persistent write.
inductive Run (f : Devices) (g : Moves) (u : Full) : Full → Prop where
  | start : Run f g u u
  | next {v : Full} (h : Run f g u v) (a : Bool) {i : Label} {c : Bool}
      (p : applyTo (f a) (inputs v.1.2 v.2) = inputs i c) :
      Run f g u ((g i v.1.1,i),c)

theorem input_eq : ∀ i b j c, inputs i b = inputs j c → i = j ∧ b = c := by decide +kernel

theorem literal (h : Wired f o w) : Run f g u v ↔ Routed w g u v := by
  constructor
  · intro a
    induction a with
    | start => exact .start
    | @next v _ a i c p ih =>
      obtain ⟨d,rfl⟩ := (by decide : ∀ a b : Bool, ∃ d, (d ^^ b) = a) a o
      rw [h] at p
      obtain ⟨rfl,rfl⟩ := input_eq _ _ _ _ p
      exact .next ih d
  · intro a
    induction a with
    | start => exact .start
    | @next v _ d ih => exact .next ih (d ^^ o) (h d v.1.2 v.2)

def LocalReturn (f : Devices) := ∃ a i c, Twice (f a) i c
def Missing (f : Devices) (g : Moves) := ∃ u v, ¬Run f g u v

theorem test_return (h : Wired f o w) : LocalReturn f ↔ ∃ d, w d = false := by
  constructor
  · rintro ⟨a,i,c,p⟩
    obtain ⟨d,rfl⟩ := (by decide : ∀ a b : Bool, ∃ d, (d ^^ b) = a) a o
    exact ⟨d,(two_uses h _ _ _).mp p⟩
  · rintro ⟨d,p⟩
    exact ⟨_,_,_,(two_uses h d 0 false).mpr p⟩

theorem missing_iff (r : Reuse m x) (h : Wired f o w) :
    Missing f (moves m) ↔ w = crossed ∨ (w = straight ∧ m.Regular) := by
  constructor
  · rintro ⟨u,v,l⟩
    have n := mt (literal h).mpr l
    rcases routes w with p|p|p
    · subst w
      exact .inr ⟨rfl,Classical.byContradiction fun bad => n (strict_route.mpr (transitive r bad u v))⟩
    · exact .inl p
    · exact False.elim (n (mixed_full _ p r u v))
  · intro H
    let u : Full := ((x,0),false)
    have k := (routing_test w r u u.1 false).mpr H
    exact ⟨u,twin u,fun t => Bool.false_ne_true ((unique_color _ _ _ _).mp
      (k false true .start ((literal h).mp t)))⟩

def Asked (g : Moves) (f : Devices) (u : Full) (e : Point × Label) (a : Bool) :=
  ∀ b c, Run f g u (e,b) → Run f g u (e,c) →
    readPair (applyTo (f a) (inputs e.2 b)) = readPair (applyTo (f a) (inputs e.2 c))

theorem operational (r : Reuse m x) (p : Tests f) (u : Full) (e : Point × Label) (a : Bool) :
    Missing f (moves m) ↔ Asked (moves m) f u e a := by
  obtain ⟨o,w,h⟩ := recover_wiring f p
  obtain ⟨d,rfl⟩ := (by decide : ∀ a b : Bool, ∃ d, (d ^^ b) = a) a o
  rw [missing_iff r h,← routing_test w r u e d]
  unfold Asked Determines
  simp only [literal h,h d,decoded]
  exact ⟨fun q b c l t => congrArg symbol (q b c l t),
    fun q b c l t => symbol_inj _ _ (q b c l t)⟩

theorem exact_boundary (r : Reuse m x) (h : Wired f o w) :
    LocalReturn f ∧ Missing f (moves m) ↔ w = straight ∧ m.Regular := by
  rw [test_return h,missing_iff r h]
  constructor
  · rintro ⟨⟨d,t⟩,k⟩
    rcases k with rfl|a
    · cases t
    · exact a
  · rintro ⟨rfl,l⟩; exact ⟨⟨false,rfl⟩,.inr ⟨rfl,l⟩⟩

-- All mixed routes, even over the regular machine, are transitive.
-- Cross both wires and the regularity conclusion disappears.
theorem route_controls (r : Reuse m x) :
    (Tests (build crossed) ∧ Missing (build crossed) (moves m) ∧ ¬LocalReturn (build crossed)) ∧
    (Tests (build id) ∧ LocalReturn (build id) ∧ ∀ u v, Run (build id) (moves m) u v) :=
  ⟨⟨tested _,(missing_iff r (built _)).mpr (.inl rfl),
      fun p => by obtain ⟨_,t⟩ := (test_return (built _)).mp p; cases t⟩,
    tested _,(test_return (built _)).mpr ⟨false,rfl⟩,fun u v =>
      (literal (built _)).mpr (mixed_full _ (by decide : id false ≠ id true) r u v)⟩

def Capability (g : Moves) := ∃ f, Tests f ∧ LocalReturn f ∧ Missing f g

theorem capability (r : Reuse m x) : Capability (moves m) ↔ m.Regular := by
  constructor
  · rintro ⟨f,p,k⟩
    obtain ⟨_,_,a⟩ := recover_wiring f p
    exact ((exact_boundary r a).mp k).2
  · intro a
    exact ⟨build straight,tested _,(exact_boundary r (built _)).mpr ⟨rfl,a⟩⟩

theorem conclusion {F : Bulk} {z : G} {a : Fin 4} {l : I} {A : Dec}
    (hf : Blind F) (hg : Central z) (odd : aa z = 1) (ha : Decorates F z a l A)
    {rules : Raw.Rules} (r : Raw.Tests rules x) (orders : Raw.OtherOrders rules) :
    let m := Raw.machine r orders
    (Capability (moves m) ∧ ∃ kit, Reading m x A kit) ↔
      m.Regular ∧ Matches F twist := by
  have p := Raw.composed r orders
  dsimp only
  rw [(capability p).trans (necessary p).symm]
  exact to_bulk F hf z hg odd a l ha p

#print axioms input_eq
#print axioms literal
#print axioms test_return
#print axioms missing_iff
#print axioms operational
#print axioms exact_boundary
#print axioms route_controls
#print axioms capability
#print axioms conclusion
end TwistStudy.Memory.React.Formation.Handoff
