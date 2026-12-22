import Relation
open ChangeQuestion Return Physical Physical.Twist
namespace Reuse

def add (a b : P) := match b with
  | none => a
  | some i => N.step i a

def change (t p : P) (odd : Bool) : P :=
  add (if odd then p else none)
      (if t = none then none else add p (if B p t then t else none))

def act (t : T) (odd : Bool) (s : T) : T :=
  (add s.1 t.1,add (add s.2 t.2) (change t.1 s.1 odd))

def par : Word → Bool
  | [] => false
  | _::w => !(par w)

def atStart (w : Word) := go machine origin w

set_option maxHeartbeats 4000000
set_option synthInstance.maxSize 4096
theorem step : ∀ t b i s, machine.step i (act t b s) =
    act (machine.step i t) (!b) s := by
  simp only [Prod.forall,Option.forall]; decide +kernel

theorem all_words (w : Word) (s : T) :
    go machine s w = act (atStart w) (par w) s := by
  have aux (v : Word) (t : T) (b : Bool) :
      go machine (act t b s) v = act (go machine t v) (xor (par v) b) s := by
    induction v generalizing t b with
    | nil => simp [go,par]
    | cons i v ih =>
      rw [go,step,ih,go,par]
      cases par v <;> cases b <;> rfl
  have base : ∀ u, act origin false u = u := by
    simp only [Prod.forall,Option.forall]; decide +kernel
  simpa only [base, Bool.xor_false, atStart] using aux w origin false

def probe (w : Word) := combine B (go machine (atStart [0]) w) (atStart [0,1])
def bit (w v : Word) := combine B (atStart w) (atStart v)

theorem decoder (w : Word) :
    par w = !(xor (probe w) (xor (bit w [0,1]) (bit w [2]))) := by
  unfold probe bit
  rw [all_words w]
  have h : ∀ t b, b = !(xor (combine B (act t b (atStart [0])) (atStart [0,1]))
        (xor (combine B t (atStart [0,1])) (combine B t (atStart [2])))) := by
    simp only [Prod.forall,Option.forall]; decide +kernel
  exact h _ _

theorem reuse (u v : Word) :
    (∀ s, go machine s u = go machine s v) ↔ atStart u = atStart v ∧ probe u = probe v := by
  constructor
  · intro h
    exact ⟨h origin,by unfold probe; rw [h]⟩
  · rintro ⟨e,f⟩ s
    have g : par u = par v := by rw [decoder u,decoder v,f]; unfold bit; rw [e]
    rw [all_words u, all_words v,e,g]

theorem loop : ∀ s, go machine s [0,1,0,2,0] = (s.1,add s.2 s.1) := by
  simp only [Prod.forall,Option.forall]; decide +kernel

theorem example_pair : atStart [0,1] = atStart [0,2,0] ∧
    probe [0,1] = true ∧ probe [0,2,0] = false := by decide +kernel

end Reuse
#print axioms Reuse.all_words
#print axioms Reuse.decoder
#print axioms Reuse.reuse
#print axioms Reuse.loop
#print axioms Reuse.example_pair

namespace Reuse
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 4000000
def row4 (t : T) := (combine B t (atStart [0]),combine B t (atStart [1]),
  combine B t (atStart [0,1]),combine B t (atStart [1,0]))
def row5 (w : Word) := (row4 (atStart w),probe w)
theorem row4_inj : ∀ t u, row4 t = row4 u → t = u := by
  simp only [Prod.forall,Option.forall]; decide +kernel

theorem five (u v : Word) :
    (∀ s, go machine s u = go machine s v) ↔ row5 u = row5 v := by
  rw [reuse]
  simp only [row5,Prod.mk.injEq]
  exact ⟨fun ⟨e,h⟩ => ⟨congrArg row4 e,h⟩,fun ⟨e,h⟩ => ⟨row4_inj _ _ e,h⟩⟩

theorem loop_bit (t : T) : ∃ u v, atStart u = t ∧ atStart v = t ∧ par u ≠ par v := by
  obtain ⟨w,e⟩ := full t
  exact ⟨w,[0,1,0,2,0] ++ w,e,by
    unfold atStart; rw [Return.append,loop]; exact e,by
    simp [par]⟩
end Reuse
#print axioms Reuse.five
#print axioms Reuse.loop_bit
