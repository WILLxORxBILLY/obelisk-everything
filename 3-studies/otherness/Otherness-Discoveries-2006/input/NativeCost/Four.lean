import Native

/-! The four original questions of the linked example. All distinct
originals compare positively. We do not mark one as the control.
We keep the set, and require invariance under all its transpositions.
The resulting rule acts on the completion, not on the original set alone. -/
set_option synthInstance.maxSize 4096
set_option maxHeartbeats 2000000
namespace Quartet
open Three Native
attribute [local instance] Three.prodAll

def A : W := (q,p)
def B0 : W := (q,q)
def C : W := (q,plus p q)
def D : W := (p,zero)
def sum : W := add (add A B0) (add C D)
def original (x : W) : Prop := x=A ∨ x=B0 ∨ x=C ∨ x=D
instance (x : W) : Decidable (original x) := by unfold original; infer_instance

theorem clique : ∀ x y, original x → original y → (B x y = true ↔ x ≠ y) := by
  decide

theorem dual : ∀ x, original x →
    (T sum x = add x sum ∧ ¬ original (T sum x) ∧
      ∀ t, original t → (B (T sum x) t = true ↔ x=t)) := by
  decide

theorem transpositions : ∀ x y z, original x → original y → original z →
    T (add x y) z = (if z = x then y else if z = y then x else z) := by
  decide

def unchanged (F : W → W) : Prop :=
  ∀ x y, original x → original y → ∀ z, F (T (add x y) z) = T (add x y) (F z)

theorem even_cases : ∀ z, T sum z = z →
    z = add A A ∨ z = add A B0 ∨ z = add A C ∨ z = add A D ∨
    z = add B0 C ∨ z = add B0 D ∨ z = add C D ∨ z = sum := by decide

theorem canonical (F : W → W) (h : cells.IsAuto F) (moves : F ≠ id)
    (h0 : unchanged F) : F = T sum := by
  have pairFixed (x y : W) (ox : original x) (oy : original y) :
      F (add x y) = add x y := by
    apply cells.center_unique
    intro t
    obtain ⟨v,rfl⟩ := h.1 t
    rw [← cells.push h _ v]
    exact h0 x y ox oy v
  have oa : original A := by decide
  have ob : original B0 := by decide
  have oc : original C := by decide
  have od : original D := by decide
  apply cells.rigidity h moves (v:=sum)
  intro z hz
  rcases even_cases z hz with hz | hz | hz | hz | hz | hz | hz | hz
  · rw [hz]; exact pairFixed A A oa oa
  · rw [hz]; exact pairFixed A B0 oa ob
  · rw [hz]; exact pairFixed A C oa oc
  · rw [hz]; exact pairFixed A D oa od
  · rw [hz]; exact pairFixed B0 C ob oc
  · rw [hz]; exact pairFixed B0 D ob od
  · rw [hz]; exact pairFixed C D oc od
  · rw [hz]
    have u := cells.respects h (add A B0) (add C D)
    rw [pairFixed A B0 oa ob,pairFixed C D oc od] at u
    exact u

theorem exists_unique :
    cells.IsAuto (T sum) ∧ T sum ≠ id ∧ unchanged (T sum) ∧
    ∀ F, cells.IsAuto F → F ≠ id → unchanged F → F = T sum := by
  refine ⟨cells.flip_auto sum, ?_, ?_, canonical⟩
  · intro h
    exact (by decide : T sum A ≠ A) (congrFun h A)
  · unfold unchanged
    decide

theorem acts_on_one_cell :
    T sum D = (q,zero) ∧ T sum (q,zero) = D ∧
    (∀ z, T sum z = (plus z.1 (if B z sum then plus p q else zero),z.2)) := by decide

#print axioms clique
#print axioms dual
#print axioms transpositions
#print axioms canonical
#print axioms exists_unique
#print axioms acts_on_one_cell
end Quartet
