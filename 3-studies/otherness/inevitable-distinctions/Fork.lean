import Cycle
import Erase

/-! The Reset or Identity Theorem and the Common Record Theorem.
Both instruments can be fixed before any proposed feature is chosen. -/
namespace ChangeQuestion.Fork
open Return Record Conflict
set_option autoImplicit false
variable {Q S : Type} [DecidableEq Q] (M : Machine Q S) (s : S) (n : Nat) (x z : Q)

def word (n : Nat) (x z : Q) :=
  List.replicate (Cycle.period (n+2)) x ++ List.replicate (Cycle.period (n+2)) z

theorem restore (p : List Q) :
    go (Cycle.machine M s n) p (word n x z) = p := by
  rw [word,Return.append,Cycle.identity,Cycle.identity]

omit [DecidableEq Q] in
theorem reset (ne : x ≠ z) (p : Erase.State Q) :
    go (Erase.machine M s n) p (word n x z) = none := by
  let k := Cycle.period (n+2)
  have l : n+2 ≤ k := Nat.le_of_dvd (Cycle.pos _) (Cycle.divides _ _ (by omega) (Nat.le_refl _))
  have a : k-(n+2)+(n+2) = k := by omega
  have b : k-1+1 = k := by omega
  have e : word n x z = List.replicate (k-(n+2)) x ++ (List.replicate (n+2) x ++ [z])
      ++ List.replicate (k-1) z := by
    rw [← List.append_assoc,List.replicate_append_replicate,a,List.append_assoc]
    change _ = List.replicate k x ++ (z :: List.replicate (k-1) z)
    rw [← List.replicate_succ,b]
    rfl
  rw [e,Erase.after_reset _ _ _ _ _ ne]

/- Both rivals fit every individual answer in the observation window.
The reversible rival can undo every word. The other rival has a sink. -/
theorem opposite (ne : x ≠ z) :
    let A := Cycle.machine M s n
    let B := Erase.machine M s n
    (∀ w, w.length ≤ n+2 → Agrees M A s [] w ∧ Agrees M B s (Erase.root Q) w) ∧
    (Raw.Allowed true M → Raw.Allowed true A ∧ Raw.Allowed true B) ∧
    (∀ w, ∃ v, ∀ p, go A p (w ++ v) = p) ∧
    (∀ p, go A p (word n x z) = p) ∧ (∀ q, go B q (word n x z) = none) := by
  exact ⟨fun w h => ⟨Cycle.through M s n w h,Erase.through M s n w h⟩,
    fun h => ⟨Cycle.repeats M s n h,Erase.repeats M s n h⟩,Cycle.undo M s n,
    restore M s n x z,reset M s n x z ne⟩

/- If two fixed rivals have the same word acting as a return at one
start and as an absorbing reset at the other, any shared state-readable
function of the past is constant. The decoders may differ. -/
omit [DecidableEq Q] in
theorem common {T C : Type} {A : Machine Q S} {B : Machine Q T} {a : S} {b sink : T}
    {w : List Q} (loop : go A a w = a) (erase : go B b w = sink)
    (absorbs : ∀ v, go B sink v = sink)
    {F : List Q → C} (left : S → C) (right : T → C)
    (la : ∀ v, left (go A a v) = F v) (lb : ∀ v, right (go B b v) = F v)
    (u : List Q) : F u = F [] := by
  have c (v : List Q) : F v = right sink := by
    calc
      F v = left (go A a v) := (la v).symm
      _ = left (go A a (w ++ v)) := by rw [Return.append,loop]
      _ = F (w ++ v) := la _
      _ = right (go B b (w ++ v)) := (lb _).symm
      _ = right sink := by rw [Return.append,erase,absorbs]
  exact (c u).trans (c []).symm

omit [DecidableEq Q] in
theorem reads_of_window {T : Type} {A : Machine Q S} {B : Machine Q T} {a : S} {b : T}
    {E : Data Q} {d : Nat} (bound : ∀ u i j t, E u i j t → u.length ≤ d)
    (r : Reads E A a) (window : ∀ w, w.length ≤ d+2 → Agrees A B a b w) : Reads E B b := by
  intro u i j t h
  have e := window (u ++ [i,j]) (by simpa using bound _ _ _ _ h) u i j [] rfl
  exact e.symm.trans (r u i j t h)

omit [DecidableEq Q] in
def Decodable {C : Type} (E : Data Q) (strict : Bool) (F : List Q → C) :=
  ∀ (T : Type) (A : Machine Q T) (a : T), Reads E A a → Raw.Allowed strict A →
    ∃ f : T → C, ∀ u, f (go A a u) = F u

/- No nonconstant feature of all histories is recoverable in every
completion of bounded evidence, even allowing model-specific decoders. -/
include M s n x z in
theorem constant {E : Data Q} {strict : Bool} (ne : x ≠ z)
    (bound : ∀ u i j t, E u i j t → u.length ≤ n)
    (r : Reads E M s) (a : Raw.Allowed strict M) {C : Type} (F : List Q → C) :
    Decodable E strict F ↔ ∀ u, F u = F [] := by
  constructor
  · intro all
    have ha : Raw.Allowed strict (Cycle.machine M s n) := by
      intro e; subst strict; exact Cycle.repeats M s n a rfl
    have hb : Raw.Allowed strict (Erase.machine M s n) := by
      intro e; subst strict; exact Erase.repeats M s n a rfl
    obtain ⟨l,h⟩ := all _ _ _ (reads_of_window bound r (Cycle.through M s n)) ha
    obtain ⟨k,g⟩ := all _ _ _ (reads_of_window bound r (Erase.through M s n)) hb
    exact common (restore M s n x z []) (reset M s n x z ne (Erase.root Q))
      (Erase.stays M s n) l k h g
  · exact fun h _ _ _ _ _ => ⟨fun _ => F [],fun u => (h u).symm⟩

end ChangeQuestion.Fork
#print axioms ChangeQuestion.Fork.restore
#print axioms ChangeQuestion.Fork.reset
#print axioms ChangeQuestion.Fork.opposite
#print axioms ChangeQuestion.Fork.common
#print axioms ChangeQuestion.Fork.reads_of_window
#print axioms ChangeQuestion.Fork.constant
