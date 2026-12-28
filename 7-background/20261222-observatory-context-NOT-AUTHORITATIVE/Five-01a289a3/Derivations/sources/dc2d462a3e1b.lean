import Rewire
import RouteGeneration

/-! Join choice: arbitrary assignment of the four crossing rows to
prepared two-field records. The same orbit sites must suffice to
predict the field responses. No identification is built into a bulk. -/
namespace Erasure
open Obelisk.Readings.MixedWrites.Persistent (State)
open Resolve Junction Cross Med TwistStudy

abbrev Placement := K4 → Bool × Bool
def uniform (f : Placement) := ∀ i, parity (f i) = parity (f 0)
def fieldTest (a b : Fin 4) (f : Placement) (h : State) (i : K4) := relative a b (f i) h
def amplitudeTest (a b : Fin 4) (f : Placement) (i : K4) := project a b (ray a b (f i))
variable {a b : Fin 4} {t : Fin 2} (B : Box t) (s r : Bool) {X : Type} (T : X → X) (x : X)
def joint (a b : Fin 4) (f : Placement) (h : State) :=
  Generated B s r T x ∧ predicts (act T x) (fieldTest a b f h)

theorem sameDemand (k : active a b) (f : Placement) (h : State) :
    predicts (act T x) (fieldTest a b f h) ↔ predicts (act T x) (amplitudeTest a b f) := by
  unfold predicts
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  simp only [fieldTest,amplitudeTest,relative_iff a b a b k k,sharp k]

theorem fullCriterion (k : active a b) (f : Placement) (h : State) (d : Fourth T) :
    joint B s r T x a b f h ↔
      (t = 0 ∨ T x ≠ x) ∧ ∀ i j, act T x i = act T x j → parity (f i) = parity (f j) := by
  unfold joint predicts
  rw [criterion B s r T x d,Obelisk.recovery_iff_constant_on_fibres]
  simp only [fieldTest,relative_iff a b a b k k]

theorem singletonRule (k : active a b) (f : Placement) (h : State) :
    joint B s r id () a b f h ↔ t = 0 ∧ uniform f := by
  rw [fullCriterion _ _ _ _ _ k f h (fun _ => rfl)]
  simp only [id_eq,ne_eq,not_true_eq_false,or_false,fixed id () rfl,forall_const]
  exact and_congr_right fun _ => ⟨fun p i => p i 0,fun p i j => (p i).trans (p j).symm⟩

theorem allBulks (k : active a b) (f : Placement) (h : State) (d : Fourth T)
    (v : ¬ uniform f) :
    joint B s r T x a b f h ↔ predicts (act T x) (fieldTest a b f h) := by
  refine ⟨And.right,fun p => ⟨(criterion B s r T x d).mpr (.inr ?_),p⟩⟩
  intro z
  apply v
  intro i
  have u := (Obelisk.recovery_iff_constant_on_fibres _ _).mp p i 0
    ((fixed T x z i).trans (fixed T x z 0).symm)
  exact (relative_iff a b a b k k _ _ _ _).mp u

theorem indistinguishable {t' : Fin 2} (B' : Box t') (k : active a b)
    (f : Placement) (h : State) (d : Fourth T) (v : ¬ uniform f) :
    joint B s r T x a b f h ↔ joint B' s r T x a b f h :=
  (allBulks B s r T x k f h d v).trans (allBulks B' s r T x k f h d v).symm

def together (i : K4) := (bit i,bit i)
def againstFixed (i : K4) := (bit i,false)

theorem movingReference (k : active a b) (h : State) (d : Fourth T) :
    joint B s r T x a b againstFixed h ↔ T x ≠ x := by
  have v : ¬ uniform againstFixed := fun q => Bool.noConfusion (show true = false from q 1)
  rw [allBulks B s r T x k _ h d v]
  unfold predicts
  rw [Obelisk.recovery_iff_constant_on_fibres]
  simp only [fieldTest,relative_iff a b a b k k,againstFixed,parity,Bool.xor_false]
  refine ⟨fun p z => ?_, fun m i j e => orbitBit T x d m e⟩
  exact Bool.noConfusion (show true = false from
    p 1 0 ((fixed T x z 1).trans (fixed T x z 0).symm))

theorem alternatives (k : active a b) (h : State) (g : Bulk) (bl : Blind g)
    (m : Matches g (Contact.repr t)) :
    (joint B s r id () a b together h ↔ Matches g zero) ∧
    (¬ joint B s r id () a b together h ↔ Matches g twist) ∧
    ¬ joint B s r id () a b againstFixed h ∧
    joint B s r Bool.not false a b againstFixed h := by
  have q := (Contact.normal g bl).2 t m
  have u : uniform together := by intro i; simp [together,parity]
  rw [singletonRule B s r k together h, and_iff_left u,
      movingReference B s r id () k h (fun _ => rfl),
      movingReference B s r Bool.not false k h (by intro x; cases x <;> rfl)]
  rw [← q.2,← q.1]
  refine ⟨Iff.rfl,by omega,fun p => p rfl,by decide⟩
end Erasure
#print axioms Erasure.sameDemand
#print axioms Erasure.fullCriterion
#print axioms Erasure.singletonRule
#print axioms Erasure.allBulks
#print axioms Erasure.indistinguishable
#print axioms Erasure.movingReference
#print axioms Erasure.alternatives
