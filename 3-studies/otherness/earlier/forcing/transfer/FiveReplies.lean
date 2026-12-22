import ColumnWords

/-! Exactly five distinct one-letter outputs are needed to predict even
the silence of longer counts. The lower bound allows arbitrary decoders
on lists of labels, with no arithmetic or group requirement on labels.
The fixed reference a already attains it. -/
namespace Obelisk.Transfer.FiveReplies
open Obelisk.Grouping Obelisk.Grouping.Orbit
open Obelisk.Grouping.CountFromContrast (count)
open Obelisk.Transfer.Words (Word bag)

def reply (w : Word) : ℤ × ℤ := (bag w 1,bag w 2 - bag w 3)
def dark (w : Word) := count Bags.a (bag w) = 0

theorem add (w z : Word) : reply (w ++ z) = reply w + reply z := by
  simp [reply,Words.bag_append,Prod.mk_add_mk]
  omega

theorem silent (w : Word) : dark w ↔ reply w = 0 := by
  have nn (x : ℤ) : 0 ≤ x*x := mul_self_nonneg _
  have zero (x y : ℤ) : 2*x^2 + y^2 = 0 ↔ x = 0 ∧ y = 0 := by
    constructor
    · intro h
      rw [sq,sq] at h
      have X := nn x
      have Y := nn y
      exact ⟨mul_self_eq_zero.mp (by omega : x*x = 0),mul_self_eq_zero.mp (by omega : y*y = 0)⟩
    · rintro ⟨e,f⟩
      simp [e,f]
  unfold dark count
  rw [zero]
  simp [reply,CountFromContrast.dot_raw,CountFromContrast.flipPair,H,Bags.a,
    Prod.ext_iff,sub_eq_add_neg]

theorem residual (w v : Word) :
    (∀ t, dark (w ++ t) ↔ dark (v ++ t)) ↔ reply w = reply v := by
  constructor
  · intro indist
    obtain ⟨t,ht⟩ := Words.surjective (-bag v)
    have hv : reply v + reply t = 0 := by rw [← add]; simp [reply,Words.bag_append,ht]
    have same := indist t
    rw [silent,silent,add,add] at same
    exact add_right_cancel ((same.mpr hv).trans hv.symm)
  · intro eq t
    rw [silent,silent,add,add,eq]

/-- One representative per reply at the fixed reference. -/
def sample : Fin 5 → Atom :=
  ![rep .a,rep .s,C (rep .s),rep .b,C (rep .b)]

theorem distinct : Function.Injective (fun i => reply [sample i]) := by
  intro i j
  fin_cases i <;> fin_cases j <;> decide

theorem enough (p : Atom) : ∃ i, reply [p] = reply [sample i] := by
  obtain ⟨j,k⟩ := p
  cases j <;> cases k <;> first
    | exact ⟨0,rfl⟩
    | exact ⟨1,rfl⟩
    | exact ⟨2,rfl⟩
    | exact ⟨3,rfl⟩
    | exact ⟨4,rfl⟩

/-- Only zero versus nonzero outputs are supplied to the lower bound. -/
theorem minimum {D : Type*} (label : Atom → D) (decode : List D → Prop)
    (ok : ∀ w : Word, decode (w.map label) ↔ dark w) :
    Function.Injective (fun i => label (sample i)) := by
  intro i j eq
  apply distinct
  apply (residual _ _).mp
  intro t
  rw [← ok,← ok]
  change label (sample i) = label (sample j) at eq
  simp only [List.cons_append,List.nil_append,List.map_cons,eq]

/-- The actual compiler has no more than these five emissions, globally. -/
theorem budget (x y : Atom) :
    ∃ i, ColumnWords.entry x y = ColumnWords.entry (rep .a) (sample i) := by
  obtain ⟨ix,b⟩ := x
  obtain ⟨c,d⟩ := y
  cases ix <;> cases b <;> cases c <;> cases d <;> first
    | exact ⟨0,rfl⟩
    | exact ⟨1,rfl⟩
    | exact ⟨2,rfl⟩
    | exact ⟨3,rfl⟩
    | exact ⟨4,rfl⟩

end Obelisk.Transfer.FiveReplies
#print axioms Obelisk.Transfer.FiveReplies.residual
#print axioms Obelisk.Transfer.FiveReplies.distinct
#print axioms Obelisk.Transfer.FiveReplies.minimum
#print axioms Obelisk.Transfer.FiveReplies.budget
