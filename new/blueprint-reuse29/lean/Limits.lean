import Compiler
import Transport

namespace Reuse
namespace Limits

/-- Two parallel one-way edges with different labels. Both states accept. -/
def E : Rel Bool Bool := fun x _ y => x = true ∧ y = false
def A : Bool → Prop := fun _ => True
def pulse : Bool → Bits 1 := fun _ _ => true
def mark : Transport.Weight Bool Bool 1 := fun _ a _ _ => a

theorem both_live (x : Bool) :
    live (residual E A pulse x (zero 1) (zero 1)) := by
  exact ⟨[],trivial,add_zero _⟩

theorem gross_diff : ¬ same (run E A true) (run E A false) := by
  intro e
  have one : run E A true [false] := ⟨false,⟨rfl,rfl⟩,trivial⟩
  obtain ⟨_,k,_⟩ := (e [false]).mp one
  exact Bool.false_ne_true k.1

theorem trimmed_same :
    same (residual E A pulse true (zero 1) (zero 1))
      (residual E A pulse false (zero 1) (zero 1)) := by
  intro w
  cases w with
  | nil => exact Iff.rfl
  | cons a w =>
    have impossible : ¬ residual E A pulse false (zero 1) (zero 1) (a::w) := by
      rintro ⟨⟨_,k,_⟩,_⟩
      exact Bool.false_ne_true k.1
    refine ⟨?_,fun k => False.elim (impossible k)⟩
    rintro ⟨⟨u,k,last⟩,ok⟩
    cases w with
    | nil =>
      rw [zero_add, delta, delta, add_zero] at ok
      exact False.elim ((Ne.symm Bool.false_ne_true) (congrFun ok 0))
    | cons b w =>
      obtain ⟨_,e,_⟩ := last
      exact False.elim (Bool.false_ne_true (k.2.symm.trans e.1))

theorem other_target_diff (w : List Bool) (h : w = [true]) :
    residual E A pulse true (zero 1) (pulse true) w ∧
    ¬ residual E A pulse false (zero 1) (pulse true) w := by
  subst w
  refine ⟨⟨⟨false,⟨rfl,rfl⟩,trivial⟩,?_⟩,?_⟩
  · rw [zero_add, delta, delta, add_zero]
  · rintro ⟨⟨_,e,_⟩,_⟩
    exact Bool.false_ne_true e.1

open Transport

/-- Closed tests alone miss a distinction on a disconnected-direction graph. -/
theorem neutral_loops (x : Bool) (t : Route Bool Bool) (p : path E x t x) :
    disp mark x t = zero 1 := by
  cases t with
  | nil => rfl
  | cons e t =>
    rcases e with ⟨a,y⟩
    rw [path] at p
    cases t with
    | nil =>
      have q := p.2
      rw [path] at q
      exact False.elim (Bool.false_ne_true (p.1.2.symm.trans (q.trans p.1.1)))
    | cons e t =>
      rcases e with ⟨b,z⟩
      have q := p.2
      rw [path] at q
      exact False.elim (Bool.false_ne_true (p.1.2.symm.trans q.1.1))

theorem no_gauge : ¬ ∃ f, ∀ i a j, E i a j → gauge mark f i a j = zero 1 := by
  rintro ⟨f,h⟩
  have e := (h true true false ⟨rfl,rfl⟩).trans (h true false false ⟨rfl,rfl⟩).symm
  unfold gauge at e
  have q := (cancel _ _ (f false)).mp e
  rw [add_comm (f true),add_comm (f true)] at q
  exact (Ne.symm Bool.false_ne_true) (congrFun ((cancel _ _ (f true)).mp q) 0)

end Limits
end Reuse
