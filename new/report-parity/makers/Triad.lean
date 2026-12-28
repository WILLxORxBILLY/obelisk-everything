import Std

/-!
Eight signed tables. A meaning has two states distinguished by a Boolean.
For different meanings, the output sign is XOR of the input signs and an
orientation bit. Reversing the inputs flips that bit. To define R everywhere,
mul t x y returns x for equal meanings. L preserves its own input there.
-/
namespace Triad
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

inductive M where
  | X | Y | Z
deriving DecidableEq, Repr
open M
abbrev V := Bool × M
abbrev Table := Bool × Bool × Bool

instance instForallM (p : M → Prop) [DecidablePred p] :
    Decidable (∀ m, p m) :=
  decidable_of_iff (p X ∧ p Y ∧ p Z) ⟨fun h m => by cases m <;> simp_all,
    fun h => ⟨h X,h Y,h Z⟩⟩

local instance forallProd {α β : Type} {p : α × β → Prop}
    [Decidable (∀ a b, p (a,b))] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h ⟨a,b⟩ => h a b, fun h a b => h (a,b)⟩

def cycle : M → M | X => Y | Y => Z | Z => X
def third : M → M → M
  | X,Y | Y,X => Z
  | Y,Z | Z,Y => X
  | Z,X | X,Z => Y
  | a,_ => a

/-- Forward bits A,B,C on X→Y→Z→X. The diagonal is never consulted. -/
def bit (t : Table) : M → M → Bool
  | X,Y => t.1
  | Y,Z => t.2.1
  | Z,X => t.2.2
  | Y,X => !t.1
  | Z,Y => !t.2.1
  | X,Z => !t.2.2
  | _,_ => false

abbrev Active (x y : V) := x.2 ≠ y.2
def flip (x : V) : V := (!x.1,x.2)
def mul (t : Table) (x y : V) : V :=
  if Active x y then (x.1 ^^ y.1 ^^ bit t x.2 y.2,third x.2 y.2) else x
def R (t : Table) (c x : V) := mul t x c
def L (t : Table) (c x : V) := if Active c x then mul t c x else x

def undoR (t : Table) (c w : V) : V :=
  let i := third w.2 c.2
  if Active w c then (w.1 ^^ c.1 ^^ bit t i c.2,i) else w
def undoL (t : Table) (c w : V) : V :=
  let i := third c.2 w.2
  if Active c w then (w.1 ^^ c.1 ^^ bit t c.2 i,i) else w

theorem silent : ∀ t c x, ¬ Active x c → R t c x = x ∧ L t c x = x := by decide +kernel

theorem active_recovery : ∀ t x y, Active x y →
    undoR t y (mul t x y) = x ∧ undoL t x (mul t x y) = y := by decide +kernel

theorem turns_reversible : ∀ t c x,
    undoR t c (R t c x) = x ∧ R t c (undoR t c x) = x ∧
    undoL t c (L t c x) = x ∧ L t c (undoL t c x) = x := by decide +kernel

theorem order_sign : ∀ t x y, Active x y →
    mul t y x = flip (mul t x y) ∧ mul t y x ≠ mul t x y := by decide +kernel

theorem active_output : ∀ t x y, Active x y → Active (mul t x y) x ∧ Active (mul t x y) y :=
  by decide +kernel

def axisBit (t : Table) (m : M) : Bool :=
  bit t (cycle m) m ^^ bit t (cycle (cycle m)) m

theorem axis_coordinates : ∀ t, axisBit t X = (t.1 == t.2.2) ∧
    axisBit t Y = (t.2.1 == t.1) ∧ axisBit t Z = (t.2.2 == t.2.1) := by decide +kernel

theorem twice : ∀ t c x, Active x c →
    R t c (R t c x) = if axisBit t c.2 then flip x else x := by decide +kernel

theorem four : ∀ t c x, R t c (R t c (R t c (R t c x))) = x := by decide +kernel

theorem exact_order : ∀ t c x, Active x c →
    R t c x ≠ x ∧
    (R t c (R t c x) = flip x ↔ axisBit t c.2 = true) ∧
    (R t c (R t c x) = x ↔ axisBit t c.2 = false) ∧
    R t c (R t c (R t c x)) ≠ x := by decide +kernel

theorem local_return : ∀ t x y, Active x y →
    mul t y (mul t x y) = if axisBit t y.2 then x else flip x := by decide +kernel

theorem local_transport : ∀ t c, (∀ x y, Active x y →
    R t c (mul t x y) = mul t (R t c x) (R t c y)) ↔ axisBit t c.2 = true :=
  by decide +kernel

abbrev Uniform (t : Table) := t.1 = t.2.1 ∧ t.2.1 = t.2.2
abbrev Returns (t : Table) := ∀ x y, Active x y → mul t y (mul t x y) = x
abbrev Transports (t : Table) := ∀ c x y, Active x y →
  R t c (mul t x y) = mul t (R t c x) (R t c y)
abbrev Toggles (t : Table) := ∀ c x, Active x c → R t c (R t c x) = flip x

theorem uniform_iff_returns : ∀ t, Uniform t ↔ Returns t := by unfold Returns; decide +kernel
theorem uniform_iff_transports : ∀ t, Uniform t ↔ Transports t := by unfold Transports; decide +kernel
theorem uniform_iff_toggles : ∀ t, Uniform t ↔ Toggles t := by unfold Toggles; decide +kernel
theorem uniform_iff_axes : ∀ t, Uniform t ↔ ∀ m, axisBit t m = true := by decide +kernel

def exceptional (t : Table) : M :=
  if axisBit t X then X else if axisBit t Y then Y else Z

theorem exactly_one : ∀ t, ¬ Uniform t → ∀ m,
    axisBit t m = true ↔ m = exceptional t := by decide +kernel

theorem nonuniform_orders : ∀ t, ¬ Uniform t → ∀ c x, Active x c →
    R t c (R t c x) = if c.2 = exceptional t then flip x else x := by decide +kernel

def allTables : List Table := [false,true].flatMap fun a =>
  [false,true].flatMap fun b => [false,true].map fun c => (a,b,c)

theorem census : allTables.length = 8 ∧ allTables.Nodup ∧ (∀ t, t ∈ allTables) ∧
    allTables.filter (fun t => decide (Uniform t)) = [(false,false,false),(true,true,true)] ∧
    ∀ m, (allTables.filter fun t => decide (¬ Uniform t ∧ exceptional t = m)).length = 2 :=
  by decide +kernel

theorem preserves_activity : ∀ t c x y, Active (R t c x) (R t c y) ↔ Active x y :=
  by decide +kernel

-- Symmetries can relabel the signs as well as meanings. Both maps are
-- injections on finite sets, hence permutations. Only active products
-- are required to be preserved.
structure Symmetry (t : Table) (σ : M → M) (F : V → V) : Prop where
  labels : Function.Injective σ
  states : Function.Injective F
  over : ∀ x, (F x).2 = σ x.2
  product : ∀ x y, Active x y → F (mul t x y) = mul t (F x) (F y)

def Transitive (t : Table) : Prop :=
  ∀ i j, ∃ σ F, Symmetry t σ F ∧ σ i = j
def NoPreferred (t : Table) : Prop :=
  ∀ i, ∃ σ F, Symmetry t σ F ∧ σ i ≠ i

theorem symmetry_axis {t : Table} {σ F} (h : Symmetry t σ F) (m : M) :
    axisBit t (σ m) = axisBit t m := by
  let c : V := (false,m)
  let x : V := (false,cycle m)
  have a : Active x c := (show ∀ i, cycle i ≠ i by decide) m
  have fa : Active (F x) (F c) := by
    intro eq
    rw [h.over, h.over] at eq
    exact a (h.labels eq)
  have e : F (R t c (R t c x)) = R t (F c) (R t (F c) (F x)) := by
    unfold R
    rw [h.product _ _ (active_output t x c a).2, h.product _ _ a]
  have eq : R t (F c) (R t (F c) (F x)) = F x ↔ R t c (R t c x) = x := by
    rw [← e]
    exact ⟨fun v => h.states v,congrArg F⟩
  rw [(exact_order _ _ _ fa).2.2.1,(exact_order _ _ _ a).2.2.1,h.over] at eq
  exact (show ∀ u v : Bool, (u = false ↔ v = false) → u = v by decide) _ _ eq

theorem preferred_fixed {t : Table} (n : ¬ Uniform t) {σ F} (h : Symmetry t σ F) :
    σ (exceptional t) = exceptional t :=
  (exactly_one t n _).mp ((symmetry_axis h _).trans ((exactly_one t n _).mpr rfl))

theorem no_preferred_uniform {t : Table} (h : NoPreferred t) : Uniform t := by
  by_cases n : Uniform t
  · exact n
  obtain ⟨_,_,h,move⟩ := h (exceptional t)
  exact (move (preferred_fixed n h)).elim

theorem transitive_no_preferred {t : Table} (h : Transitive t) : NoPreferred t := by
  intro i
  obtain ⟨σ,F,s,e⟩ := h i (cycle i)
  exact ⟨σ,F,s,by rw [e]; exact (show ∀ j,cycle j ≠ j by decide) i⟩

def rot (x : V) : V := (x.1,cycle x.2)
theorem cycle_symmetry {t : Table} (h : Uniform t) : Symmetry t cycle rot where
  labels := by unfold Function.Injective; decide
  states := by unfold Function.Injective; decide
  over _ := rfl
  product := (show ∀ u, Uniform u → ∀ x y, Active x y →
    rot (mul u x y) = mul u (rot x) (rot y) by decide +kernel) t h

theorem uniform_transitive {t : Table} (h : Uniform t) : Transitive t := by
  intro i j
  have s := cycle_symmetry h
  have s2 : Symmetry t (fun k => cycle (cycle k)) (fun x => rot (rot x)) := by
    refine ⟨fun _ _ e => s.labels (s.labels e),fun _ _ e => s.states (s.states e),
      fun _ => rfl,?_⟩
    intro x y a
    rw [s.product _ _ a, s.product _ _ (fun e => a (s.labels e))]
  have alternatives : ∀ u v, u = v ∨ cycle u = v ∨ cycle (cycle u) = v := by decide
  rcases alternatives i j with e|e|e
  · exact ⟨id,id,⟨fun _ _ k => k,fun _ _ k => k, fun _ => rfl,fun _ _ _ => rfl⟩,e⟩
  · exact ⟨cycle,rot,s,e⟩
  · exact ⟨_,_,s2,e⟩

theorem uniform_iff_transitive (t : Table) : Uniform t ↔ Transitive t :=
  ⟨uniform_transitive,fun h => no_preferred_uniform (transitive_no_preferred h)⟩

theorem uniform_iff_no_preferred (t : Table) : Uniform t ↔ NoPreferred t :=
  ⟨fun h => transitive_no_preferred (uniform_transitive h),no_preferred_uniform⟩

/-- The two uniform rows differ by changing the sign of every state. -/
theorem reverse_uniform : ∀ x y, Active x y →
    flip (mul (false,false,false) x y) = mul (true,true,true) (flip x) (flip y) :=
  by decide +kernel

def bad : Table := (false,true,false)
def x0 : V := (false,X)
def y0 : V := (false,Y)
def z0 : V := (false,Z)

theorem counterexample :
    (∀ x y, Active x y → undoR bad y (mul bad x y) = x ∧ undoL bad x (mul bad x y) = y) ∧
    (∀ x y, Active x y → mul bad y x ≠ mul bad x y) ∧
    exceptional bad = X ∧ ¬ Uniform bad ∧
    mul bad x0 y0 = z0 ∧ mul bad y0 z0 = flip x0 ∧
    mul bad y0 (mul bad x0 y0) ≠ x0 ∧
    R bad z0 (mul bad x0 y0) ≠ mul bad (R bad z0 x0) (R bad z0 y0) ∧
    R bad y0 (R bad y0 x0) = x0 := by decide +kernel

end Triad
#print axioms Triad.silent
#print axioms Triad.active_recovery
#print axioms Triad.turns_reversible
#print axioms Triad.order_sign
#print axioms Triad.active_output
#print axioms Triad.axis_coordinates
#print axioms Triad.twice
#print axioms Triad.four
#print axioms Triad.exact_order
#print axioms Triad.local_return
#print axioms Triad.local_transport
#print axioms Triad.uniform_iff_returns
#print axioms Triad.uniform_iff_transports
#print axioms Triad.uniform_iff_toggles
#print axioms Triad.uniform_iff_axes
#print axioms Triad.exactly_one
#print axioms Triad.nonuniform_orders
#print axioms Triad.census
#print axioms Triad.preserves_activity
#print axioms Triad.symmetry_axis
#print axioms Triad.preferred_fixed
#print axioms Triad.no_preferred_uniform
#print axioms Triad.transitive_no_preferred
#print axioms Triad.cycle_symmetry
#print axioms Triad.uniform_transitive
#print axioms Triad.uniform_iff_transitive
#print axioms Triad.uniform_iff_no_preferred
#print axioms Triad.reverse_uniform
#print axioms Triad.counterexample
