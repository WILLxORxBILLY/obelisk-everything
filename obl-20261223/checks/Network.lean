/- Agent-written, 2026-12-26. Conservation for a whole network of states and ports, and what a limit forces.
Joined to `Conservation.lean` (obl-final-20261220): there, for one device, the transcript and the state left give back
the first state. Here: many states and many ports, and the acts that the tool in running/sessions allows. -/
import Init
set_option autoImplicit false
set_option linter.deprecated false
namespace Network
variable {X : Type}
/-- A fact: a question with its answer -/
abbrev Fact (X : Type) := (X → Bool) × Bool
def Holds (F : List (Fact X)) (x : X) : Prop := ∀ f, f ∈ F → f.1 x = f.2
/-- F gives f back: in every case that fits F, f holds -/
def Gives (F : List (Fact X)) (f : Fact X) : Prop := ∀ x, Holds F x → f.1 x = f.2

theorem holds_append {F G : List (Fact X)} {x : X} : Holds (F ++ G) x ↔ Holds F x ∧ Holds G x := by
  constructor
  · intro h; exact ⟨fun f m => h f (List.mem_append_left _ m), fun f m => h f (List.mem_append_right _ m)⟩
  · rintro ⟨a, b⟩ f m
    rcases List.mem_append.mp m with m | m
    · exact a f m
    · exact b f m
theorem holds_cons {f : Fact X} {F : List (Fact X)} {x : X} : Holds (f :: F) x ↔ f.1 x = f.2 ∧ Holds F x := by
  constructor
  · intro h; exact ⟨h f (List.mem_cons_self ..), fun g m => h g (List.mem_cons_of_mem _ m)⟩
  · rintro ⟨a, b⟩ g m
    rcases List.mem_cons.mp m with rfl | m
    · exact a
    · exact b g m

set_option linter.unusedSectionVars false
variable {I J : Type} [DecidableEq I] [DecidableEq J]
/-- A network: each state is a list of facts, each port is a list of facts, and who holds which port -/
structure Net (X I J : Type) where
  mem : I → List (Fact X)
  port : J → List (Fact X)
  holds : I → J → Bool
/-- What the network as a whole holds: every state and every port -/
def Whole (N : Net X I J) (x : X) : Prop := (∀ i, Holds (N.mem i) x) ∧ (∀ j, Holds (N.port j) x)

def setMem (N : Net X I J) (i : I) (F : List (Fact X)) : Net X I J := { N with mem := fun k => if k = i then F else N.mem k }
def setPort (N : Net X I J) (j : J) (F : List (Fact X)) : Net X I J := { N with port := fun k => if k = j then F else N.port k }
/-- All that a state can read back: the ports it holds -/
def readable (N : Net X I J) (i : I) (ports : List J) : List (Fact X) := (ports.filter fun j => N.holds i j).flatMap N.port

/-- The acts the tool allows. Tell only what is forced. Take only from a port held. Keep only what is forced. Let go
only of what the rest, with the ports one holds, gives back -/
inductive Step (ports : List J) (Limit : I → (X → Prop) → Prop) : Net X I J → Net X I J → Prop where
  | tell (N : Net X I J) (i : I) (j : J) (f : Fact X) (h : N.holds i j = true) (g : Gives (N.mem i) f) :
      Step ports Limit N (setPort N j (f :: N.port j))
  | take (N : Net X I J) (i : I) (j : J) (f : Fact X) (h : N.holds i j = true) (m : f ∈ N.port j)
      (ok : Limit i (Holds (f :: N.mem i))) : Step ports Limit N (setMem N i (f :: N.mem i))
  | keep (N : Net X I J) (i : I) (f : Fact X) (g : Gives (N.mem i) f) : Step ports Limit N (setMem N i (f :: N.mem i))
  | drop (N : Net X I J) (i : I) (A B : List (Fact X)) (f : Fact X) (e : N.mem i = A ++ f :: B)
      (g : Gives (A ++ B ++ readable N i ports) f) : Step ports Limit N (setMem N i (A ++ B))

/-- **One act changes nothing of what the whole holds.** Nothing is learned by the whole, and nothing is lost -/
theorem step_whole {ports : List J} {Limit : I → (X → Prop) → Prop} {N N' : Net X I J} (s : Step ports Limit N N') (x : X) :
    Whole N' x ↔ Whole N x := by
  cases s with
  | tell i j f h g =>
    constructor
    · rintro ⟨a, b⟩; refine ⟨a, fun k => ?_⟩
      by_cases e : k = j
      · subst e; have := b k; simp only [setPort, ite_true] at this; exact (holds_cons.mp this).2
      · have := b k; simp only [setPort, if_neg e] at this; exact this
    · rintro ⟨a, b⟩; refine ⟨a, fun k => ?_⟩
      by_cases e : k = j
      · subst e; simp only [setPort, ite_true]; exact holds_cons.mpr ⟨g x (a i), b k⟩
      · simp only [setPort, if_neg e]; exact b k
  | take i j f h m _ =>
    constructor
    · rintro ⟨a, b⟩; refine ⟨fun k => ?_, b⟩
      by_cases e : k = i
      · subst e; have := a k; simp only [setMem, ite_true] at this; exact (holds_cons.mp this).2
      · have := a k; simp only [setMem, if_neg e] at this; exact this
    · rintro ⟨a, b⟩; refine ⟨fun k => ?_, b⟩
      by_cases e : k = i
      · subst e; simp only [setMem, ite_true]; exact holds_cons.mpr ⟨b j f m, a k⟩
      · simp only [setMem, if_neg e]; exact a k
  | keep i f g =>
    constructor
    · rintro ⟨a, b⟩; refine ⟨fun k => ?_, b⟩
      by_cases e : k = i
      · subst e; have := a k; simp only [setMem, ite_true] at this; exact (holds_cons.mp this).2
      · have := a k; simp only [setMem, if_neg e] at this; exact this
    · rintro ⟨a, b⟩; refine ⟨fun k => ?_, b⟩
      by_cases e : k = i
      · subst e; simp only [setMem, ite_true]; exact holds_cons.mpr ⟨g x (a k), a k⟩
      · simp only [setMem, if_neg e]; exact a k
  | drop i A B f e g =>
    have split : ∀ y, Holds (N.mem i) y ↔ Holds (A ++ B) y ∧ f.1 y = f.2 := by
      intro y; rw [e]; constructor
      · intro h; have h := holds_append.mp h; have t := holds_cons.mp h.2
        exact ⟨holds_append.mpr ⟨h.1, t.2⟩, t.1⟩
      · rintro ⟨h, k⟩; have h := holds_append.mp h; exact holds_append.mpr ⟨h.1, holds_cons.mpr ⟨k, h.2⟩⟩
    constructor
    · rintro ⟨a, b⟩
      have ai : Holds (A ++ B) x := by have := a i; simp only [setMem, ite_true] at this; exact this
      have rd : Holds (readable N i ports) x := by
        intro f' m; simp only [readable, List.mem_flatMap] at m; obtain ⟨j, _, m⟩ := m; exact b j f' m
      refine ⟨fun k => ?_, b⟩
      by_cases ek : k = i
      · subst ek; exact (split x).mpr ⟨ai, g x (holds_append.mpr ⟨ai, rd⟩)⟩
      · have := a k; simp only [setMem, if_neg ek] at this; exact this
    · rintro ⟨a, b⟩; refine ⟨fun k => ?_, b⟩
      by_cases ek : k = i
      · subst ek; simp only [setMem, ite_true]; exact ((split x).mp (a k)).1
      · simp only [setMem, if_neg ek]; exact a k

inductive Steps (ports : List J) (Limit : I → (X → Prop) → Prop) : Net X I J → Net X I J → Prop where
  | refl (N : Net X I J) : Steps ports Limit N N
  | more {N N' N'' : Net X I J} : Steps ports Limit N N' → Step ports Limit N' N'' → Steps ports Limit N N''

/-- **Conservation for the whole network.** After any acts, in any order, the states and the ports together hold
exactly what was there at the start: what each saw. No act adds a distinction to the whole, and none takes one away -/
theorem conservation {ports : List J} {Limit : I → (X → Prop) → Prop} {N N' : Net X I J} (s : Steps ports Limit N N') (x : X) :
    Whole N' x ↔ Whole N x := by
  induction s with
  | refl => exact Iff.rfl
  | more _ t ih => exact (step_whole t x).trans ih

/-- So whatever any state let go is still given back by the whole -/
theorem nothing_lost {ports : List J} {Limit : I → (X → Prop) → Prop} {N N' : Net X I J} (s : Steps ports Limit N N') (i : I)
    (f : Fact X) (m : f ∈ N.mem i) (x : X) (w : Whole N' x) : f.1 x = f.2 :=
  ((conservation s x).mp w).1 i f m

/-- **What a limit forces.** A limit says which sets of cases a state may narrow to; a bigger set is always allowed.
At the limit, no strictly smaller set is allowed. Then a take is allowed only of what the state already forces -/
def Tight (Limit : (X → Prop) → Prop) (F : List (Fact X)) : Prop :=
  ∀ G : List (Fact X), (∀ x, Holds G x → Holds F x) → (∃ x, Holds F x ∧ ¬ Holds G x) → ¬ Limit (Holds G)
theorem frozen {Limit : (X → Prop) → Prop} {F : List (Fact X)} (t : Tight Limit F) (f : Fact X)
    (ok : Limit (Holds (f :: F))) : Gives F f := by
  intro x hx
  exact Classical.byContradiction fun n =>
    t (f :: F) (fun y h => (holds_cons.mp h).2) ⟨x, hx, fun h => n (holds_cons.mp h).1⟩ ok
/-- **Stuck.** A state at its limit, of which nothing is given back by the rest of it with the ports it holds, can not
change what it holds by any act at all. A take adds only what it forces, and a drop is not allowed. Only a tell can
change that, because what is told is then given back by a port. So to learn more, it must tell -/
theorem stuck {ports : List J} {Limit : I → (X → Prop) → Prop} {N N' : Net X I J} {i : I}
    (t : Tight (Limit i) (N.mem i))
    (priv : ∀ A B f, N.mem i = A ++ f :: B → ¬ Gives (A ++ B ++ readable N i ports) f)
    (s : Step ports Limit N N') (x : X) : Holds (N'.mem i) x ↔ Holds (N.mem i) x := by
  cases s with
  | tell => exact Iff.rfl
  | take i' j f h m ok =>
    by_cases e : i = i'
    · subst e; simp only [setMem, ite_true]
      exact ⟨fun h => (holds_cons.mp h).2, fun h => holds_cons.mpr ⟨frozen t f ok x h, h⟩⟩
    · simp only [setMem, if_neg e]
  | keep i' f g =>
    by_cases e : i = i'
    · subst e; simp only [setMem, ite_true]
      exact ⟨fun h => (holds_cons.mp h).2, fun h => holds_cons.mpr ⟨g x h, h⟩⟩
    · simp only [setMem, if_neg e]
  | drop i' A B f e g =>
    by_cases ei : i = i'
    · subst ei; exact absurd g (priv A B f e)
    · simp only [setMem, if_neg ei]
/-- Once a fact is told at a port the state holds, it is given back, and it may go -/
theorem told_may_go {ports : List J} {N : Net X I J} {i : I} {j : J} (hj : j ∈ ports) (h : N.holds i j = true)
    {A B : List (Fact X)} {f : Fact X} (m : f ∈ N.port j) : Gives (A ++ B ++ readable N i ports) f := by
  intro x hx
  have r := (holds_append.mp hx).2
  exact r f (by simp only [readable, List.mem_flatMap, List.mem_filter]; exact ⟨j, ⟨hj, h⟩, m⟩)
end Network
#print axioms Network.step_whole
#print axioms Network.conservation
#print axioms Network.nothing_lost
#print axioms Network.frozen
#print axioms Network.stuck
#print axioms Network.told_may_go
