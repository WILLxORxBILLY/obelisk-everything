import Terms
import Detector
import Unbounded

/-!
The code and input both range over ports. The only representation
required of the proposed total evaluator U is a finite expression for
x ↦ U x x. A different finite expression disagrees with every code
on its own port. Even outputs confined to two fixed ports suffice.
-/
namespace Obelisk.Execution.Diagonal
open Obelisk.One Obelisk.Composition

variable {P : Type} {H : Op P} {i o e : P}

/-- Apply the partner map to the reply. -/
def partnerTerm (i o e : P) (t : Term P Unit) : Term P Unit :=
  .op (.fixed i) (.fixed o)
    (.op (.fixed e) (.op (.fixed i) (.fixed o) (.fixed e)) t)

/-- Two-valued term. The input t appears twice in its expansion. -/
def switchTerm (i o e : P) (t : Term P Unit) : Term P Unit :=
  .op (.fixed e)
    (.op t (.op (.fixed i) (.op (.fixed o) t (.fixed i)) (.fixed o)) (.fixed e))
    (.fixed i)

variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem partner_diagonal (U : P → P → P) (t : Term P Unit)
    (code : ∀ x, eval H t (fun _ => x) = U x x) :
    ∃ d : Term P Unit, ∀ p, eval H d (fun _ => p) ≠ U p p := by
  refine ⟨partnerTerm i o e t, fun p => ?_⟩
  change J H i o e (eval H t (fun _ => p)) ≠ U p p
  rw [code]
  exact h.no_fixed io ie oe _

/-- The two-valued map interchanges i and o and always avoids its input. -/
theorem switch_values (t : Term P Unit) (v : Unit → P) :
    (eval H (switchTerm i o e t) v = i ∨ eval H (switchTerm i o e t) v = o) ∧
    eval H (switchTerm i o e t) v ≠ eval H t v := by
  let y := eval H t v
  let z := s H e (reply H i o e y) i
  change (z = i ∨ z = o) ∧ z ≠ y
  obtain ⟨atI,away⟩ := two_values h io ie oe
  by_cases yi : y = i
  · have zo : z = o := by
      unfold z
      rw [yi,atI]
      exact (h.fourth i o e io ie oe).2.2.2.2.1
    exact ⟨.inr zo, by rw [zo,yi]; exact io.symm⟩
  · have zi : z = i := by unfold z; rw [away y yi]; simp
    exact ⟨.inl zi,fun eq => yi (eq.symm.trans zi)⟩

theorem binary_diagonal (U : P → P → P) (t : Term P Unit)
    (code : ∀ x, eval H t (fun _ => x) = U x x) :
    ∃ d : Term P Unit, (∀ x, eval H d (fun _ => x) = i ∨ eval H d (fun _ => x) = o) ∧
      ∀ p, eval H d (fun _ => p) ≠ U p p := by
  refine ⟨switchTerm i o e t, fun x => (switch_values h io ie oe t _).1, fun p => ?_⟩
  rw [← code]
  exact (switch_values h io ie oe t _).2

/-- A single code port cannot select all binary-valued unary terms. -/
theorem no_universal (U : P → P → P) (t : Term P Unit)
    (code : ∀ x, eval H t (fun _ => x) = U x x) :
    ¬ ∀ d : Term P Unit, (∀ x, eval H d (fun _ => x) = i ∨ eval H d (fun _ => x) = o) →
      ∃ p, ∀ x, eval H d (fun _ => x) = U p x := by
  intro all
  obtain ⟨d,binary,miss⟩ := binary_diagonal h io ie oe U t code
  obtain ⟨p,run⟩ := all d binary
  exact miss p (run p)


omit h io ie oe in
/-- Count expanded occurrences of the single variable. -/
def uses : Term P Unit → ℕ
  | .var _ => 1
  | .fixed _ => 0
  | .op a b c => uses a + uses b + uses c

omit h io ie oe in
theorem zero_uses {t : Term P Unit} (empty : uses t = 0) :
    ∃ v, ∀ x, eval H t (fun _ => x) = v := by
  induction t with
  | var => simp [uses] at empty
  | fixed p => exact ⟨p,fun _ => rfl⟩
  | op a b c ha hb hc =>
    simp only [uses] at empty
    obtain ⟨u,au⟩ := ha (by omega)
    obtain ⟨v,bv⟩ := hb (by omega)
    obtain ⟨w,cw⟩ := hc (by omega)
    exact ⟨s H u v w,fun x => by simp only [eval,au,bv,cw]⟩

omit io ie oe in
/-- A single occurrence follows one path through the expression. -/
theorem one_use {t : Term P Unit} (one : uses t = 1) :
    ∃ k, Cost H k (fun x => eval H t (fun _ => x)) := by
  induction t with
  | var => exact ⟨0,.id⟩
  | fixed => simp [uses] at one
  | op a b c ha hb hc =>
    simp only [uses] at one
    by_cases live : uses a = 1
    · obtain ⟨k,word⟩ := ha live
      obtain ⟨v,bv⟩ := zero_uses (H:=H) (t:=b) (by omega)
      obtain ⟨w,cw⟩ := zero_uses (H:=H) (t:=c) (by omega)
      have eq : (fun x => eval H (.op a b c) (fun _ => x)) =
          (fun x => s H v (eval H a (fun _ => x)) w) := by
        funext x
        rw [eval,bv,cw,((axiom_iff H).mp h).sym]
      rw [eq]
      exact ⟨k+1,.anchor v w word⟩
    obtain ⟨u,au⟩ := zero_uses (H:=H) (t:=a) (by omega)
    by_cases second : uses b = 1
    · obtain ⟨k,word⟩ := hb second
      obtain ⟨w,cw⟩ := zero_uses (H:=H) (t:=c) (by omega)
      simp only [eval,au,cw]
      exact ⟨k+1,.anchor u w word⟩
    obtain ⟨v,bv⟩ := zero_uses (H:=H) (t:=b) (by omega)
    obtain ⟨k,word⟩ := hc (by omega)
    simp only [eval,au,bv]
    exact ⟨k,.probe u v word⟩

/-- A finite-valued term avoiding every input needs at least two expanded
occurrences. This is about the postprocessing term, independent of the
number of times an implementation computes a shared intermediate value. -/
theorem finite_lower (t : Term P Unit) (palette : Finset P)
    (finite : ∀ x, eval H t (fun _ => x) ∈ palette)
    (avoid : ∀ x, eval H t (fun _ => x) ≠ x) : 2 ≤ uses t := by
  classical
  have nc : ∃ x y, eval H t (fun _ => x) ≠ eval H t (fun _ => y) :=
    ⟨eval H t (fun _ => i),i,avoid _⟩
  by_contra low
  have nz : uses t ≠ 0 := by
    intro zero
    obtain ⟨v,atV⟩ := zero_uses (H:=H) zero
    exact avoid v (atV v)
  obtain ⟨k,word⟩ := one_use h (t:=t) (by omega)
  let _ : Infinite P := h.infinite io ie oe
  obtain ⟨u,card⟩ := Infinite.exists_subset_card_eq P (palette.card+k+1)
  have bound := image_bound h io ie oe word nc u
  have sub : u.image (fun x => eval H t (fun _ => x)) ⊆ palette := by
    intro y hy
    obtain ⟨x,_,rfl⟩ := Finset.mem_image.mp hy
    exact finite x
  have size := Finset.card_le_card sub
  omega

theorem binary_optimal :
    (uses (switchTerm i o e (.var ())) = 2) ∧
    (∀ x, (eval H (switchTerm i o e (.var ())) (fun _ => x) = i ∨
            eval H (switchTerm i o e (.var ())) (fun _ => x) = o) ∧
          eval H (switchTerm i o e (.var ())) (fun _ => x) ≠ x) ∧
    ∀ t : Term P Unit, (∀ x, eval H t (fun _ => x) = i ∨ eval H t (fun _ => x) = o) →
      (∀ x, eval H t (fun _ => x) ≠ x) → 2 ≤ uses t := by
  classical
  refine ⟨rfl,fun x => switch_values h io ie oe (.var ()) (fun _ => x),fun t binary away => ?_⟩
  exact finite_lower h io ie oe t {i,o} (fun x => by simpa using binary x) away

end Obelisk.Execution.Diagonal
#print axioms Obelisk.Execution.Diagonal.partner_diagonal
#print axioms Obelisk.Execution.Diagonal.switch_values
#print axioms Obelisk.Execution.Diagonal.binary_diagonal
#print axioms Obelisk.Execution.Diagonal.no_universal
#print axioms Obelisk.Execution.Diagonal.one_use
#print axioms Obelisk.Execution.Diagonal.finite_lower
#print axioms Obelisk.Execution.Diagonal.binary_optimal
