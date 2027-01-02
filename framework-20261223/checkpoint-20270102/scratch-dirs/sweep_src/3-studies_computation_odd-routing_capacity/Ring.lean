import Cycles
namespace Future
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
variable {I : Type} {side : I → Bool}
def iterateStep (f : I → I) : Nat → I → I
  | 0, i => i
  | n+1, i => iterateStep f n (f i)
-- One cycle on the near field. Every write also reads a common far site.
structure Ring (side : I → Bool) where
  far : I
  other : side far = false
  near : ∃ i, side i = true
  next : I → I
  moves : ∀ i, side i = true → next i ≠ i
  stays : ∀ i, side i = true → side (next i) = true
  reaches : ∀ i j, side i = true → side j = true →
    ∃ n : Nat, iterateStep next n i = j

namespace Ring
variable (r : Ring side)
def wires (take : I → Bool) : Plan side where
  src i := if side i && take i then some (r.next i,r.far) else none
  legal := by
    intro d i j h
    split at h
    · rename_i t
      cases h
      have a := (Bool.and_eq_true _ _).mp t |>.1
      exact ⟨by simp [Opp,r.stays d a,r.other], Ne.symm (r.moves d a),
        fun e => by rw [e,r.other] at a; contradiction⟩
    · contradiction

theorem cut (take : I → Bool) (omitOne : ∃ i, side i = true ∧ take i = false) :
    Acyclic (r.wires take) := by
  obtain ⟨j,b,h⟩ := omitOne
  have off : Settled (r.wires take) r.far := .root _ (by simp [wires,r.other])
  intro i
  cases e : side i with
  | false => exact .root _ (by simp [wires,e])
  | true =>
    obtain ⟨n,eq⟩ := r.reaches i j e b
    induction n generalizing i with
    | zero =>
      change i = j at eq
      subst i
      exact .root _ (by simp [wires,h])
    | succ n ih =>
      cases c : take i with
      | false => exact .root _ (by simp [wires,c])
      | true =>
        apply Settled.via i (r.next i) r.far (by simp [wires,e,c]) _ off
        exact ih _ (r.stays i e) eq

def colours (side : I → Bool) (h : I → V) : Board I :=
  fun i => (if side i then 2 else 1,h i)

variable [DecidableEq I]
theorem obstruction (k : Law) (h : I → V) :
    let s := colours side h
    let t := snap k (r.wires (fun _ => true)) s
    (∀ d, (t d).1 = 1) ∧ Live side t ∧ ¬ Walk k side t s := by
  intro s t
  have same (d : I) : (t d).1 = 1 := by
    cases e : side d with
    | false => simp [t,s,snap,wires,colours,e]
    | true =>
      simp only [t,s,snap,wires,colours,e,Bool.and_self,ite_true,k.showAdd,cmd,
        r.stays d e,r.other,Bool.false_eq_true,ite_false]
      exact (by decide : xor 2 (F 2 1) = 1)
  obtain ⟨i,hi⟩ := r.near
  refine ⟨same,⟨i,r.far,by simp [Opp,hi,r.other],by rw [same];decide,by rw [same];decide⟩,?_⟩
  intro w
  have c := (serialFacts w).2 1 (fun d => .inr (same d)) i
  simp [s,colours,hi] at c
