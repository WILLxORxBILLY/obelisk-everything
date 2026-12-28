import Fan

/-! Preserve the two endpoint multisets of EACH row, plus the two endpoint
multisets counting each distinct name once. Forget their alignment. -/
namespace Anon.Fan
open Anon Anon.Corner Word Obelisk Forcing
noncomputable section

abbrev Lists := Multiset ℝ × Multiset ℝ
def lists (a b : ℝ) (xs : List Corner) : Lists :=
  (↑(xs.map fun c => (point a b c).1), ↑(xs.map fun c => (point a b c).2))
def separate (a b : ℝ) (w : Word) : Lists × Lists × Lists :=
  let (u,v,s,t) := labels w
  (lists a b [u,v,s],lists a b [u,v,t],lists a b [u,v,s,t])
def fraction (w : Word) := mean inside (w,axis 0)

theorem erased (a b : ℝ) : separate a b bacc = separate a b iccc := by
  simp only [separate,lists,labels,point,List.map_cons,List.map_nil,Prod.mk.injEq]
  have eq (l : List ℝ) : (↑(b::a::l) : Multiset ℝ) = ↑(a::b::l) :=
    Quot.sound (List.Perm.swap a b l)
  exact ⟨⟨trivial,eq [b]⟩,⟨trivial,eq [b]⟩,⟨trivial,eq [b,b]⟩⟩

theorem gap : fraction bacc = 0 ∧ fraction iccc = 1/4 := by
  norm_num [fraction,mean,labels,inside]

theorem impossible (a b : ℝ) : ¬ Recovers (separate a b) fraction := by
  intro h
  have e := (recovery_iff_constant_on_fibres _ _).mp h _ _ (erased a b)
  rw [gap.1,gap.2] at e
  norm_num at e

theorem calibrated {a b : ℝ} (ha : 0 < a) (hab : a < b) (d : Dir) :
    mean (readout a b (chosen ha hab)) (bacc,d) = 1/2 ∧
    mean (readout a b (chosen ha hab)) (iccc,d) = 1/2+(b-a)^2/48 := by
  obtain ⟨aa,bb,ab,ba⟩ := four ha hab d
  simp only [mean,labels,readout,aa,bb,ab,ba]
  constructor <;> ring

/-- Charge confusion is different from linkage. The geometrical swap carries
the meridian label exactly. Assigning Bloch directions to labels is extra. -/
theorem same_direction {Θ : Type} (direction : Θ → Dir) (p : Pt ℝ Θ) :
    direction (swap p).θ = direction p.θ := rfl

end
end Anon.Fan
#print axioms Anon.Fan.erased
#print axioms Anon.Fan.gap
#print axioms Anon.Fan.impossible
#print axioms Anon.Fan.calibrated
#print axioms Anon.Fan.same_direction
