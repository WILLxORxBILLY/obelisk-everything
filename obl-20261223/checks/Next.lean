/- Agent-written, 2026-12-29. If the next act is a function of the trace, the state fixes it (DERIVATION step 12;
obl/README.md, "One state, one next act"). Step 12 assumed it ("`put` is a function of S"); the register calls this A2 and
leaves it out. It is not removed here, only moved: the behaviour f below is a function of the trace, and that is A2. With it,
the rest is from the register: F21, a trace is a query whose outcomes are what is seen after each continuation, the next act included; F22, two
traces are one state when every continuation gives the same outcome. For any behaviour f:
- one state, one next act (act_fixed), and one state and one input, one next state (next_fixed);
- every machine that does f holds at least the state of F22 (machine_refines), and the states of F22 are themselves such a
  machine (f22_machine, f22_exact): the least one. Before, checked on 200 machines.
With Futures.lean (the full state with replies is the state of F22), the state that fixes the next act is the full state.
act_fixed is close to the definition of the state (F22 with the empty continuation); the content is in f22_machine and
f22_exact, and it largely repeats Obl.lean's present_is_enough and least_state. -/
set_option autoImplicit false
namespace Next
/-! F20 to F22. A trace is a list of what came in (I). After each trace the expression gives an outcome (O): what is seen
of it, its next act included (F21: the outcomes are the observations resulting from the continuations). F22: two traces are
one state when every continuation gives the same outcome -/
variable {I O : Type} (f : List I → O)
def same (h h' : List I) : Prop := ∀ t, f (h ++ t) = f (h' ++ t)
theorem same_refl (h : List I) : same f h h := fun _ => rfl
theorem same_symm {h h' : List I} (e : same f h h') : same f h' h := fun t => (e t).symm
theorem same_trans {h h' h'' : List I} (e : same f h h') (e' : same f h' h'') : same f h h'' := fun t => (e t).trans (e' t)
/-- **One state, one next act** (act_fixed): if what an expression does next is a function f of its trace (A2), it is
fixed by its state -/
theorem act_fixed {h h' : List I} (e : same f h h') : f h = f h' := by
  have := e []; simpa using this
/-- **One state and one input, one next state** (next_fixed) -/
theorem next_fixed {h h' : List I} (e : same f h h') (x : I) : same f (h ++ [x]) (h' ++ [x]) := by
  intro t; have := e (x :: t); simpa using this
/-- A machine: states S, a start, a step for each input, and an outcome for each state -/
structure Machine (I O : Type) where
  S : Type
  start : S
  step : S → I → S
  out : S → O
def Machine.run {I O : Type} (M : Machine I O) : List I → M.S
  | h => h.foldl M.step M.start
theorem Machine.run_append {I O : Type} (M : Machine I O) (h t : List I) :
    M.run (h ++ t) = t.foldl M.step (M.run h) := by simp [Machine.run, List.foldl_append]
/-- **Every machine that does f holds at least the state of F22** (machine_refines): two traces that bring it to the same
state are one state of F22 -/
theorem machine_refines (M : Machine I O) (hM : ∀ h, M.out (M.run h) = f h) {h h' : List I} (e : M.run h = M.run h') :
    same f h h' := by
  intro t; rw [← hM, ← hM, M.run_append, M.run_append, e]
def setoid : Setoid (List I) where
  r := same f
  iseqv := ⟨same_refl f, same_symm f, same_trans f⟩
theorem eqv {a b : List I} (e : @HasEquiv.Equiv _ (@instHasEquivOfSetoid _ (setoid f)) a b) : same f a b := e
/-- The states of F22 -/
abbrev QS := Quotient (setoid f)
def qstep (q : QS f) (x : I) : QS f :=
  Quotient.lift (fun h => Quotient.mk (setoid f) (h ++ [x])) (fun a b e => Quotient.sound (next_fixed f (h := a) (h' := b) (eqv f e) x)) q
def qout (q : QS f) : O := Quotient.lift f (fun a b e => act_fixed f (h := a) (h' := b) (eqv f e)) q
theorem qfold : ∀ (t h : List I), t.foldl (qstep f) (Quotient.mk (setoid f) h) = Quotient.mk (setoid f) (h ++ t)
  | [], h => by simp
  | x :: t, h => by
    simp only [List.foldl]
    have : qstep f (Quotient.mk (setoid f) h) x = Quotient.mk (setoid f) (h ++ [x]) := rfl
    rw [this, qfold t (h ++ [x])]; simp
/-- **The states of F22 are a machine that does f** (f22_machine): from the start, each input steps, and the outcome of the
state reached is f of the trace. So it is the least machine: nothing more needs to be held -/
def f22 : Machine I O := ⟨QS f, Quotient.mk (setoid f) [], qstep f, qout f⟩
theorem f22_run (h : List I) : (f22 f).run h = Quotient.mk (setoid f) h := by
  have := qfold f h []
  simp only [List.nil_append] at this
  exact this
theorem f22_machine (h : List I) : (f22 f).out ((f22 f).run h) = f h := by
  rw [f22_run]; rfl
/-- **Two traces are one state of the F22 machine exactly when they are one state of F22** (f22_exact) -/
theorem f22_exact (h h' : List I) : (f22 f).run h = (f22 f).run h' ↔ same f h h' := by
  rw [f22_run, f22_run]
  exact ⟨fun e => Quotient.exact e, fun e => Quotient.sound (s := setoid f) e⟩
end Next
#print axioms Next.act_fixed
#print axioms Next.next_fixed
#print axioms Next.machine_refines
#print axioms Next.f22_machine
#print axioms Next.f22_exact
