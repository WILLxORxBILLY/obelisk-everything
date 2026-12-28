import Recurrence
open ConfinementClock Centers
namespace Origin
abbrev Signal := Option Bool
def move (q : Triple) (s : Signal) := match s with
  | none => q
  | some b => update q b
def route (i : V) (s : Signal) := match s with
  | none => i
  | some b => step i b
def swap (q : Triple) : Triple := (q.2.1,q.1,q.2.2)
def mirror (i : V) : V := -i
def Flip (s : Signal) := s.map Bool.not
theorem covariant : (∀ i s, mirror (route i s) = route (mirror i) (Flip s)) ∧
    (∀ q s, swap (move q s) = move (swap q) (Flip s)) := by decide +kernel
def Policy := V → Triple → Signal
def equivariant (f : Policy) := ∀ i q, f (mirror i) (swap q) = Flip (f i q)
theorem silence (f : Policy) (h : equivariant f) : f 0 full = none := by
  have a := h 0 full
  rw [show mirror 0 = 0 by rfl,show swap full = full by rfl] at a
  exact (by decide +kernel : ∀ s, s = Flip s → s = none) _ a
def advance (f : Policy) (z : V × Triple) :=
  (route z.1 (f z.1 z.2),move z.2 (f z.1 z.2))
theorem dormant (f : Policy) (h : f 0 full = none) (n : ℕ) :
    (advance f)^[n] (0,full) = (0,full) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih]
    simp [advance,h,route,move]
theorem still : equivariant (fun _ _ => none) := by intro i q;rfl
theorem first (q : Triple) (s : Signal) : move q s = full ↔ q = full ∧ s = none :=
  (by decide +kernel : ∀ q s, move q s = full ↔ q = full ∧ s = none) q s
def active (f : Policy) : Bool := (f 0 full).isSome
theorem alternatives (f : Policy) :
    (∀ n, (advance f)^[n] (0,full) = (0,full)) ∨
    (∀ n, ((advance f)^[n+1] (0,full)).2 ≠ full) := by
  cases h : f 0 full with
  | none => exact .inl (dormant f h)
  | some b =>
    right
    intro n
    induction n with
    | zero =>
      change move full (f 0 full) ≠ full
      simp [first,h]
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      intro e
      exact ih ((first _ _).mp e).1
-- Same two nondegenerate pairings and same initial preparation.
def physical (_ : Policy) := (Return.pairing, (0 : V),full)
theorem decision {A : Type} (r : Policy → A) :
    Return.solve (fun f => (physical f,r f)) active ↔
      ∀ f g, r f = r g → active f = active g := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h f g e => h f g (Prod.ext rfl e),
    fun h f g e => h f g (congrArg Prod.snd e)⟩
def constant (s : Signal) : Policy := fun _ _ => s
theorem uncertified : ¬ Return.solve physical active := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro e
  exact Bool.false_ne_true (e (constant none) (constant (some false)) rfl)
theorem bit {A : Type} [Fintype A] (r : Policy → A)
    (h : Return.solve (fun f => (physical f,r f)) active) : 2 ≤ Fintype.card A := by
  let f : Bool → Policy := fun b => constant (if b then some false else none)
  have a (b) : active (f b) = b := by cases b <;> rfl
  have inj : Function.Injective (fun b => r (f b)) := by
    intro b c v
    exact (a b).symm.trans (((decision r).mp h _ _ v).trans (a c))
  simpa using Fintype.card_le_of_injective _ inj
theorem oneBit : Return.solve (fun f => (physical f,active f)) active :=
  (decision _).mpr (fun _ _ h => h)
theorem portRead (b : Bool) : (move full (some b)).1 = b := by cases b <;> rfl
theorem exchange {A : Type} (r : Bool → A) :
    Return.solve r (fun b => move full (some b)) ↔ Function.Injective r := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h i j e => (portRead i).symm.trans
    ((congrArg Prod.fst (h i j e)).trans (portRead j)),fun h _ _ e => congrArg (fun b => move full (some b)) (h e)⟩
-- No clock or external label in this transition system.
structure Device (X : Type) where
  run : X → X
  send : X → Signal
  site : X → V
  view : X → Triple
  sites : ∀ x, site (run x) = route (site x) (send x)
  record : ∀ x, view (run x) = move (view x) (send x)
def rank (q : Triple) : ℕ := q.1.toNat + q.2.1.toNat + q.2.2.toNat
theorem drop : ∀ q s, rank (move q s) ≤ rank q := by decide +kernel
theorem irreversible {X : Type} (M : Device X) (x : X) (n : ℕ)
    (h : M.send x ≠ none) : M.view (M.run^[n+1] x) ≠ full := by
  induction n with
  | zero =>
    change M.view (M.run x) ≠ full
    rw [M.record];exact fun e => h ((first _ _).mp e).2
  | succ n ih =>
    rw [Function.iterate_succ_apply',M.record]
    exact fun e => ih ((first _ _).mp e).1
theorem closed {X : Type} [Fintype X] (M : Device X) (rev : Function.Bijective M.run)
    (x : X) : rank (M.view (M.run x)) = rank (M.view x) := by
  let a := fun y => rank (M.view y)
  have sum : ∑ y, a (M.run y) = ∑ y, a y := Equiv.sum_comp (Equiv.ofBijective M.run rev) a
  have le (y) : a (M.run y) ≤ a y := by dsimp [a];rw [M.record];apply drop
  exact (Finset.sum_eq_sum_iff_of_le (fun y _ => le y)).mp sum x (Finset.mem_univ _)
theorem noStart {X : Type} [Fintype X] (M : Device X) (rev : Function.Bijective M.run)
    (x : X) (h : M.view x = full) : M.send x = none := by
  have a := closed M rev x
  rw [M.record,h] at a
  exact (by decide +kernel : ∀ s, rank (move full s) = rank full → s = none) _ a
def runner : Device V where
  run i := step i false
  send _ := some false
  site i := i
  view _ := (false,true,true)
  sites _ := rfl
  record _ := rfl
theorem motion : Function.Bijective runner.run ∧
    ∀ i, runner.run i ≠ i ∧ runner.view (runner.run i) = runner.view i ∧
      Centers.any (runner.view i) = true :=
  ⟨(show Function.Involutive runner.run from (Return.pairing false).involutive).bijective,
    fun i => ⟨(Return.pairing false).noFixed i,rfl,rfl⟩⟩
-- audit lines
#print axioms covariant
#print axioms silence
#print axioms dormant
#print axioms still
#print axioms first
#print axioms alternatives
#print axioms decision
#print axioms uncertified
#print axioms bit
#print axioms oneBit
#print axioms portRead
#print axioms exchange
#print axioms drop
#print axioms irreversible
#print axioms closed
#print axioms noStart
#print axioms motion
