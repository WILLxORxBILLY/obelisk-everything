import LiveWindow

/-! A productive local map is a strict handoff up to a fixed routing
of its output wires. Keeping the live pair lets either field act even
on both untwisted rivals. Predicting that action from a write alone
is stronger. When it is possible, the induced action is reversible. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
open Privilege
variable {m : Return.Machine} {x y : Point} {s i j k : Label} {b d : Bool}

open Circuit.Routes

def outputs (u v : Term) (i : Label) (b : Bool) :=
  (output u i b,output v i b)

theorem wiring (u v : Term) : Productive u v ↔
    ∃ d sw : Bool, ∀ i b,
      let p := write i b d
      outputs u v i b = if sw then (symbol p.2,symbol p.1) else (symbol p.1,symbol p.2) := by
  rw [productive_class]
  unfold outputs
  rw [forms,forms]
  generalize run 1 2 0 u = a
  generalize run 1 2 0 v = t
  revert a t; decide +kernel

def Reversible (g : Moves) (x : Point) (s : Label) (b d : Bool) :=
  ∃ f : Point × Label → Point × Label,
    (∀ h : Hist s, f (edge g x h) = edge g x (advance b d h)) ∧
    (∀ u v, f u = f v → u = v) ∧ (∀ v, ∃ u, f u = v)

theorem reversible (r : Reuse m x) (s : Label) (b d : Bool) :
    Reversible (moves m) x s b d ↔ m.Regular := by
  have p := abc r
  have eq := (key_results r s b d).2.2.1
  constructor
  · rintro ⟨f,k,_⟩; exact eq.mp ⟨f,k⟩
  intro a
  obtain ⟨f,k⟩ := eq.mpr a
  refine ⟨f,k,?_,?_⟩
  · intro u v e
    obtain ⟨U,l⟩ := all_edges p s u.1 u.2
    obtain ⟨V,h⟩ := all_edges p s v.1 v.2
    rw [← Prod.eta u,← Prod.eta v,← l,← h,k,k] at e
    have t := predictable p ((fixed_iff r).mpr a) b _ _ ((observed p _ _).mpr e)
    rw [push_ok,push_ok] at t
    exact l.symm.trans ((congrArg Prod.fst (push_injective p.cancel d _ _ t)).trans h)
  · intro v
    obtain ⟨V,h⟩ := all_edges p s v.1 v.2
    obtain ⟨n,l,q,_⟩ := restore_both p b d V V
    cases n with
    | zero => omega
    | succ n =>
      exact ⟨_,(k (advance b d (twiceRun b d V n))).trans ((congrArg Prod.fst q).trans h)⟩

def Failure (m : Return.Machine) (x : Point) :=
  ∀ (s : Label) (b d : Bool),
    (∀ i c, result (nested d) i c 0 = symbol (answer i c d)) ∧
    ¬Descends (moves m) x s b d ∧
    ∀ n, ¬Recovers (fun h : Hist s => window (moves m) x (n+1) h.path) (reply (follow d) b)

theorem fails (r : Reuse m x) (a : ¬m.Regular) : Failure m x :=
  fun s b d => ⟨fun i c => implemented i c d 0,
    mt (key_results r s b d).2.2.1.mp a,fun n => mt (every_window r s b d n).mp a⟩

theorem rivals (x : Point) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧
      Reading Return.Control.machine x A c ∧ Reading Long.machine x A c ∧
      Bypassed Return.Control.machine x ∧ Bypassed Long.machine x ∧
      Failure Return.Control.machine x ∧ Failure Long.machine x ∧
      (∀ s b d, Reversible (moves Return.example16) x s b d) := by
  obtain ⟨A,c,a,t,k,h,u,v,_⟩ := Formation.controls x
  exact ⟨A,c,a,t,k,h,u,v,fails (witnesses x).2.1.1 Return.Control.failure.2,
    fails (witnesses x).2.2.1 Long.bad,fun s b d =>
    (reversible (witnesses x).1.1 s b d).mpr (Return.example16.regular_iff.mp Return.realized)⟩

-- Chronological BACB and BABAB. Both start with the ordered pair A,C.
def shortA : Hist 1 := ⟨1,[1,2,0,1],
  (((Goes.beginAt (s := 1)).append 0 (by decide)).append 2 (by decide)).append 1 (by decide)⟩
def shortB : Hist 1 := ⟨1,[1,0,1,0,1],
  ((((Goes.beginAt (s := 1)).append 0 (by decide)).append 1 (by decide)).append 0
    (by decide)).append 1 (by decide)⟩

theorem explicit_collision :
    pair 1 true = (0,2) ∧
    ends rivalMoves (0,0) shortA = ((0,2),(2,2)) ∧
    ends rivalMoves (0,0) shortB = ((0,2),(2,2)) ∧
    live true shortA = (2,0) ∧ live true shortB = (0,2) ∧
    reply (follow false) true shortA = 2 ∧ reply (follow false) true shortB = 0 := by
  decide +kernel

#print axioms wiring
#print axioms reversible
#print axioms fails
#print axioms rivals
#print axioms explicit_collision
end TwistStudy.Memory.React.Formation.Handoff
