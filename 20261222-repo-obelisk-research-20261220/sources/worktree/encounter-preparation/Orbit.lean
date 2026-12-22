import Prepare
open Physical Physical.Twist ChangeQuestion Return Joint Prepare Reuse
namespace Orbit
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 6000000

abbrev mark (s : T) := xor (B X s.2) (decide (s.1 = X))
def turn (s : T) := go machine s [1,2]
def gate (s : T) := B X s.1
def select (s : T) := if gate s then s else machine.step 1 s

theorem phase : ∀ t : T, ∀ i : Q, i ≠ 0 → mark (machine.step i t) = mark t ∧
    gate (machine.step i t) = !(gate t) := by
  simp only [Prod.forall, Option.forall]; decide +kernel

theorem period : ∀ s : T, turn (turn (turn (turn s))) = s ∧
      turn s ≠ s ∧ turn (turn s) ≠ s ∧ turn (turn (turn s)) ≠ s := by
  simp only [Prod.forall, Option.forall]; decide +kernel

def count (s t : T) : Nat :=
  (decide (s = t)).toNat + (decide (turn s = t)).toNat +
    (decide (turn (turn s) = t)).toNat + (decide (turn (turn (turn s)) = t)).toNat

theorem visits : ∀ s t : T, count (select s) t =
    if gate t && (B X t.2 == mark s) then 1 else 0 := by
  simp only [Prod.forall,Option.forall]; decide +kernel

theorem decoder : ∀ s : T, gate s = true →
    read (f s) = mark s ∧ read (g s) = !(mark s) := by
  simp only [Prod.forall,Option.forall]; decide +kernel

def counts (s : T) : Law := count (select s)

end Orbit
#print axioms Orbit.phase
#print axioms Orbit.period
#print axioms Orbit.visits
#print axioms Orbit.decoder

namespace Orbit
def classLaw (b : Bool) : Law := fun t => if gate t && (B X t.2 == b) then 1 else 0
theorem classify (s : T) : counts s = classLaw (mark s) := funext (visits s)
theorem clean : classLaw false = pop 1 1 1 1 := by
  have e : ∀ t, classLaw false t = pop 1 1 1 1 t := by
    simp only [Prod.forall,Option.forall]; decide +kernel
  exact funext e

theorem exchange : left (classLaw true) = right (classLaw false) ∧
    right (classLaw true) = left (classLaw false) := by
  constructor <;> apply funext <;> simp only [Prod.forall,Option.forall] <;> decide +kernel

theorem local_laws (s : T) : first (left (counts s)) = first (right (counts s)) ∧
    marginal (left (counts s)) = marginal (right (counts s)) := by
  refine ⟨same_first _,?_⟩
  have e := (fair 1 1 1 1 (by decide) (by decide)).mpr ⟨rfl,rfl⟩
  rw [classify]
  cases mark s
  · rw [clean]; exact e
  · rw [exchange.1,exchange.2,clean]; exact e.symm

theorem no_overlap (s t : T) : left (counts s) t = 0 ∨ right (counts s) t = 0 := by
  rw [classify]
  cases mark s
  · rw [clean]; exact no_common _ _ _ _ _
  · rw [exchange.1,exchange.2,clean]; exact (no_common _ _ _ _ _).symm

theorem pool (t : T) : left (classLaw false) t + left (classLaw true) t =
    right (classLaw false) t + right (classLaw true) t := by
  rw [exchange.1,exchange.2,Nat.add_comm]

theorem aligned (s : T) (b c : Bool) : counts (clear s b c) = pop 1 1 1 1 := by
  obtain ⟨p,h⟩ := all_starts s b c
  rw [classify]; unfold mark; rw [p,h]; exact clean

/-- Any fixed incoming word or any policy blind to H commutes with
translation of the second coordinate by Z. -/
def shift (s : T) : T := (s.1, add s.2 Z)
theorem shift_step : ∀ s i, machine.step i (shift s) = shift (machine.step i s) := by
  simp only [Prod.forall,Option.forall]; decide +kernel
theorem shift_word (w : Word) (s : T) : go machine (shift s) w = shift (go machine s w) := by
  induction w generalizing s with
  | nil => rfl
  | cons i w ih => rw [go,shift_step,ih,go]

inductive Plan where
  | stop
  | ask (q : Q) (next : Bool → Plan)

def run : Plan → T → T
  | .stop, s => s
  | .ask q k, s => run (k (machine.answer q s)) (machine.step q s)

theorem blind (p : Plan) (s : T) : run p (shift s) = shift (run p s) := by
  induction p generalizing s with
  | stop => rfl
  | ask q k ih =>
    have eq : machine.answer q (shift s) = machine.answer q s := rfl
    rw [run,eq,shift_step,ih,run]

theorem impossible (p : Plan) (s : T) : ¬ (legal (run p s) ∧ legal (run p (shift s))) := by
  have e : ∀ t, B X (shift t).2 = !(B X t.2) := by
    simp only [Prod.forall,Option.forall]; decide +kernel
  rw [blind]
  rintro ⟨h,k⟩
  have a := k.2
  rw [e,h.2] at a
  contradiction
end Orbit
#print axioms Orbit.classify
#print axioms Orbit.clean
#print axioms Orbit.exchange
#print axioms Orbit.local_laws
#print axioms Orbit.no_overlap
#print axioms Orbit.pool
#print axioms Orbit.aligned
#print axioms Orbit.blind
#print axioms Orbit.impossible

namespace Orbit
/-- The changes inside XZY locate P. Only the two XORs feed the correction. -/
def steer (i : Q) (s : T) := machine.step i s
def aim (s : T) : T :=
  let t := steer 0 s
  let v := steer 1 t
  let u := steer 2 v
  let a := diff machine s 0 1
  let b := diff machine t 1 2
  if a then (if b then steer 0 u else steer 1 u) else (if b then u else steer 2 u)
theorem aimed : ∀ t, (aim t).1 = X := by
  simp only [Prod.forall,Option.forall]; decide +kernel

def align (s : T) : T :=
  let u := aim s
  if B u.1 u.2 then u else steer 0 u

theorem one (t : T) : counts (align t) = pop 1 1 1 1 := by
  have e : ∀ u : T, u.1 = X → mark (if B u.1 u.2 then u else steer 0 u) = false := by
    simp only [Prod.forall,Option.forall]; decide +kernel
  rw [classify, show mark (align t) = false from e _ (aimed t),clean]
end Orbit
#print axioms Orbit.aimed
#print axioms Orbit.one

namespace Orbit
def sample (t : T) (a b : Bool) : T :=
  let u := aim t
  if B u.1 u.2 then
    let v := lead u a
    lead (machine.step (letter v.1) v) b
  else make (steer 0 u) a b

set_option synthInstance.maxSize 4096
theorem hot : ∀ s : T, s.1 = X → B s.1 s.2 = true → ∀ a b : Bool,
    (let v := lead s a
     lead (machine.step (letter v.1) v) b) = targets b (xor a (decide (s.2 = Y))) := by
  simp only [Prod.forall,Option.forall]; decide +kernel

theorem single (s : T) : uniform (sample s) := by
  let u := aim s
  have p : u.1 = X := aimed s
  by_cases e : B u.1 u.2 = true
  · have eq (a b : Bool) : sample s a b = targets b (xor a (decide (u.2 = Y))) := by
      simp only [sample,show aim s = u from rfl,ite_eq_left e]
      exact hot u p e a b
    constructor
    · intro a b; exact (legal_iff _).mpr ⟨_,_,(eq a b).symm⟩
    · intro t h
      obtain ⟨i,j,rfl⟩ := (legal_iff _).mp h
      let k := decide (u.2 = Y)
      refine ⟨xor j k,i,?_,?_⟩
      · rw [eq]; change targets i (xor (xor j k) k) = _; simp
      · intro d f h
        obtain ⟨a,b⟩ := distinct _ _ _ _ ((eq d f).symm.trans h)
        exact ⟨(show ∀ d j k : Bool, xor d k = j → d = xor j k by decide) d j k b,a⟩
  · have r : ∀ t : T, t.1 = X → B t.1 t.2 ≠ true →
        (steer 0 t).1 = none ∧ B X (steer 0 t).2 = false := by
      simp only [Prod.forall,Option.forall]; decide +kernel
    have eq : sample s = make (steer 0 u) := by
      funext a b; simp only [sample,show aim s = u from rfl,ite_eq_right e]
    rw [eq]; exact generation _ (r u p e)
end Orbit
#print axioms Orbit.single
