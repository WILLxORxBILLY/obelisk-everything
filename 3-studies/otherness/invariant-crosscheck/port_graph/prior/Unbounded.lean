import ObeliskV6.Analysis.Port.Derive
import Mathlib.Data.Fintype.EquivFin

namespace Obelisk.One
open Universal Forcing.Progression
noncomputable section
variable {P Q : Type}

def transfer (E : Q ≃ P) (H : Op P) : Op Q :=
  fun a b x => E.symm (s H (E a) (E b) (E x))

theorem transfer_s (E : Q ≃ P) (H : Op P) (a b x) :
    E (s (transfer E H) a b x) = s H (E a) (E b) (E x) := by
  by_cases d : a = b
  · simp [d]
  rw [s,ite_eq_right d]
  exact E.apply_symm_apply _

def conjugated (E : Q ≃ P) (f : Q → Q) (u : P) := E (f (E.symm u))

@[simp] theorem at_image (E : Q ≃ P) (f : Q → Q) (u : Q) :
    conjugated E f (E u) = E (f u) := by simp [conjugated]

theorem transfer_law (E : Q ≃ P) {H : Op P} (h : Law H) : Law (transfer E H) := by
  have pair {a b : Q} {f} (k : atPair (transfer E H) a b f) :
      atPair H (E a) (E b) (conjugated E f) := by
    rcases k with rfl | rfl
    · left; funext x; simp [conjugated,transfer_s]
    · right; funext x; simp [conjugated,transfer_s]
  intro a b c ab ac f g hf hg p q hp hq x y z
  have read {w} (k : sample (transfer E H) a b f g w) :
      sample H (E a) (E b) (conjugated E f) (conjugated E g) (E w) := by
    rcases k with rfl | ⟨wa,t,ta,tb,rfl⟩
    · exact .inl rfl
    · exact .inr ⟨E.injective.ne wa,E t,E.injective.ne ta,E.injective.ne tb,
        by simp only [at_image,transfer_s]⟩
  have l : E (pull (transfer E H) a b p z) = pull H (E a) (E b) (E p) (E z) := by
    by_cases e : p = b <;> simp [pull,e,transfer_s]
  have r : E (push (transfer E H) a b q z) = push H (E a) (E b) (E q) (E z) := by
    by_cases e : q = b <;> simp [push,e,transfer_s]
  have v := h _ _ _ (E.injective.ne ab) (E.injective.ne ac) _ _
    (pair hf) (pair hg) _ _ (read hp) (read hq) (E x) (E y) (E z)
  rw [← l,← r,at_image,← transfer_s,at_image,at_image,at_image,← transfer_s] at v
  simpa only [E.injective.eq_iff] using v

/-- Name one arbitrary port by none. No enlargement of the carrier. -/
def name (a : P) : Option {x : P // x ≠ a} ≃ P := by
  classical
  refine ⟨fun x => match x with | none => a | some y => y.val,
    fun x => if h : x = a then none else some ⟨x,h⟩, ?_,?_⟩
  · rintro (_|⟨x,h⟩)
    · simp
    · simp [h]
  · intro x
    by_cases e : x = a <;> simp [e]

theorem Axiom.infinite {H : Op P} (h : Axiom H) {a b e : P}
    (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e) : Infinite P := by
  let A := {x : P // x ≠ a}
  let _ : Zero A := ⟨⟨b,ab.symm⟩⟩
  let u : A := ⟨e,ae.symm⟩
  have nonzero : u ≠ 0 := fun t => be (congrArg Subtype.val t.symm)
  let k := transfer_law (name a) ((axiom_iff H).mp h)
  let L := k.exchange (room nonzero)
  have inj := index_injective L.generated u (k.free u nonzero)
  exact Infinite.of_injective (fun n => (N L.T n u).val)
    (fun _ _ t => inj (Subtype.ext t))

end
end Obelisk.One
#print axioms Obelisk.One.Axiom.infinite
#print axioms Obelisk.One.transfer_s
#print axioms Obelisk.One.at_image
#print axioms Obelisk.One.transfer_law
