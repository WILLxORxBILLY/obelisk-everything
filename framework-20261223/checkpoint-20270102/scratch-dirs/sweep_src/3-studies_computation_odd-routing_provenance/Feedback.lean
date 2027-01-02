import Echo
import Producer
namespace Provenance
open Compatibility Continuing Act Port
open Moving (axis active compose)
open ObeliskV6.Bridges.QuaternionFourClass (G)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 80000000
set_option maxRecDepth 12000

def probe (k r : Bool) (s : Sites) (t q : Act) := allow k r (attempt k r s t) q
def roundTrip (k r : Bool) (s : Sites) (t : Act) :=
  validPath k r s [t,t,t,t] && decide (act k r s [t,t,t,t] = s)

-- Each probe looks at one permission after the first write.
-- Three further writes return to the starting state.
theorem twoTests : ∀ u v, active u v → ∀ k r e,
    let s := seat r u v e
    roundTrip k r s D = true ∧ roundTrip k r s c = true ∧
    probe k r s D C = ((k == r) ^^ e) ∧ probe k r s c D = (k == r) := by
  decide +kernel

structure Event where
  u : G
  v : G
  live : active u v
  k : Bool
  r : Bool
  path : List Port
  ready : axis (act k r (initial u v) (path.map cmd)).a = axis u

def board (x : Event) := act x.k x.r (initial x.u x.v) (x.path.map cmd)
def net (x : Event) := extendsNow (board x)
def response (x : Event) := signal x.k x.r (board x)
def forward (x : Event) := probe x.k x.r (board x) D C
def reverseOne (x : Event) := probe x.k x.r (board x) c D
def record (x : Event) :=
  (forward x,x.u,x.v,x.path,fun ps => logAt x.k x.r (initial x.u x.v) (x.path ++ ps))

theorem normal (x : Event) : board x = seat x.r x.u x.v (net x) := by
  unfold net board
  have g := x.ready
  rw [reach x.u x.v x.live] at g ⊢
  exact comparable _ _ x.live _ _ _ g

theorem classify (x : Event) :
    (net x = false ↔ redistribution (board x)) ∧ response x = net x ∧
    restore x.k x.r (board x) = board x ∧
    roundTrip x.k x.r (board x) D = true ∧ roundTrip x.k x.r (board x) c = true ∧
    (forward x ^^ reverseOne x) = net x := by
  have t := sound x.u x.v x.live x.k x.r (net x)
  have g := twoTests x.u x.v x.live x.k x.r (net x)
  unfold response forward reverseOne
  rw [normal x]
  refine ⟨?_,t.1,t.2.2.1,g.1,g.2.1,?_⟩
  · rw [← t.2.1,t.1]
  · rw [g.2.2.1,g.2.2.2]
    exact (by decide : ∀ a b : Bool, ((a ^^ b) ^^ a) = b) _ _

def witness (r : Bool) : Event :=
  ⟨9,10,by decide,true,r,[direct,form,cross],by cases r <;> decide⟩

theorem hidden : record (witness true) = record (witness false) := by
  have g : ∀ ps, logAt true false (initial 9 10) ps = logAt true true (initial 9 10) ps :=
    blind 9 10 (by decide) true false 0
  unfold record
  exact Prod.ext (by decide) (Prod.ext rfl (Prod.ext rfl (Prod.ext rfl (funext (fun w => (g ([direct,form,cross] ++ w)).symm)))))

theorem minimum :
    ¬ Reads record net ∧ Reads (fun x => (record x,reverseOne x)) net ∧
    Reads response net ∧ Reads (fun x => (forward x,reverseOne x)) net ∧
    ∀ (Z : Type) (extra : Event → Z), Reads (fun x => (record x,extra x)) net →
      extra (witness true) ≠ extra (witness false) := by
  have d : net (witness true) ≠ net (witness false) := by decide
  refine ⟨fun a => d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp a _ _ hidden),?_,?_,?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y h
    have eq : forward x = forward y := congrArg (fun z => z.1.1) h
    rw [← (classify x).2.2.2.2.2,← (classify y).2.2.2.2.2,eq,show reverseOne x = reverseOne y from congrArg Prod.snd h]
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y e;exact (classify x).2.1.symm.trans (e.trans (classify y).2.1)
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y h
    rw [← (classify x).2.2.2.2.2,← (classify y).2.2.2.2.2]
    exact congrArg (fun p : Bool × Bool => p.1 ^^ p.2) h
  · intro Z extra a e
    exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp a _ _ (Prod.ext hidden e))
