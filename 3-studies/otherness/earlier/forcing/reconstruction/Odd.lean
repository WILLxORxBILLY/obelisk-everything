import Frame
import Mathlib.Tactic.LinearCombination

/-! Real differences of answers on the actual signed marks from Quarter.lean.
This construction uses no preassigned complex conjugation or imaginary unit. -/
namespace Forcing.Reconstruction
noncomputable section
open Obelisk.Paired (Mark rev)
abbrev Record := Mark × Mark
abbrev flip := Obelisk.Paired.C rev
abbrev turnX := @Obelisk.Paired.X Mark
abbrev turnZ := Obelisk.Paired.Z rev
def Odd (f : Record → ℝ) : Prop := ∀ p, f (flip p) = - f p

def contrast (f : Record → ℝ) (p : Record) := f p - f (flip p)
theorem contrast_odd (f : Record → ℝ) : Odd (contrast f) := by
  intro p
  have h : flip (flip p) = p := by
    rcases p with ⟨x,y⟩; cases x <;> cases y <;> rfl
  simp [contrast,h]

def readV (f : Record → ℝ) : V :=
  ⟨f (.here,.pair), f (.pair,.here), f (.here,.here), f (.here,.there)⟩

def writeV (u : V) : Record → ℝ
  | (.here,.pair) => u.a
  | (.there,.pair) => -u.a
  | (.pair,.here) => u.b
  | (.pair,.there) => -u.b
  | (.here,.here) => u.c
  | (.there,.there) => -u.c
  | (.here,.there) => u.d
  | (.there,.here) => -u.d
  | (.pair,.pair) => 0

theorem full (u : V) : Odd (writeV u) ∧ readV (writeV u) = u := by
  refine ⟨?_, rfl⟩
  rintro ⟨x,y⟩; cases x <;> cases y <;> simp [flip,Obelisk.Paired.C,rev,writeV]

theorem exact_record {f : Record → ℝ} (h : Odd f) : writeV (readV f) = f := by
  have k : f (.pair,.pair) = - f (.pair,.pair) := h (.pair,.pair)
  funext ⟨x,y⟩
  cases x <;> cases y
  · rfl
  · rfl
  · rfl
  · exact (h (.here,.there)).symm
  · exact (h (.here,.here)).symm
  · exact (h (.here,.pair)).symm
  · rfl
  · exact (h (.pair,.here)).symm
  · change (0:ℝ) = f (.pair,.pair)
    linarith

def rawX (u : V) : V := ⟨u.b,u.a,u.c,-u.d⟩
def rawZ (u : V) : V := ⟨u.a,-u.b,u.d,u.c⟩

theorem pullback (u : V) :
    writeV (rawX u) = writeV u ∘ turnX ∧ writeV (rawZ u) = writeV u ∘ turnZ ∧
    writeV (revV u) = writeV u ∘ flip := by
  refine ⟨?_,?_,?_⟩ <;> funext ⟨x,y⟩ <;> cases x <;> cases y <;>
    simp [Function.comp,turnX,turnZ,flip,Obelisk.Paired.X,Obelisk.Paired.Z,
      Obelisk.Paired.C,rev,rawX,rawZ,revV,writeV]

def k : ℝ := Real.sqrt (1/2)
theorem kk : k*k = 1/2 := by unfold k; rw [← sq]; exact Real.sq_sqrt (by norm_num)
def align (u : V) : V := ⟨u.a,u.b,k*(u.c+u.d),k*(u.c-u.d)⟩

theorem aligned (u : V) :
    align (rawX u) = X (align u) ∧ align (rawZ u) = Z (align u) ∧
    align (revV u) = revV (align u) := by
  refine ⟨?_,?_,?_⟩ <;> ext <;> simp only [align,rawX,rawZ,X,Z,revV] <;> ring

theorem involutive : Function.Involutive align := by
  intro u; ext <;> simp [align]
  · linear_combination 2 * u.c * kk
  · linear_combination 2 * u.d * kk

theorem orthogonal : Idot align := by
  intro u v
  simp only [dot,align]
  linear_combination (2*u.c*v.c + 2*u.d*v.d) * kk

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.exact_record
#print axioms Forcing.Reconstruction.pullback
#print axioms Forcing.Reconstruction.aligned
#print axioms Forcing.Reconstruction.involutive
#print axioms Forcing.Reconstruction.orthogonal
