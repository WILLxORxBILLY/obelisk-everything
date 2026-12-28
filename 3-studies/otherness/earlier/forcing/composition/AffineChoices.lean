import AffineWord

/-!
For arbitrary choices of signed records, translations alone have
exactly the testing power of all one-input affine expressions.
-/
namespace Obelisk.Composition.AffineChoices
open Obelisk.Duplication.Names Obelisk.Composition.Kernels Obelisk.Composition.AffineWord

def diff (p : Expr) (x : Bag) : Bag := eval p x - eval p 0

theorem diff_sub (p : Expr) (a b : Bag) : diff p (a-b) = diff p a - diff p b := by
  unfold diff
  rw [← displacement p a b]
  abel

theorem diff_add (p : Expr) (a b : Bag) : diff p (a+b) = diff p a + diff p b := by
  have h := diff_sub p (a+b) b
  rw [show a+b-b = a by abel] at h
  exact (eq_sub_iff_add_eq.mp h).symm

theorem diff_H (p : Expr) (a : Bag) : diff p (H a) = H (diff p a) := by
  unfold diff
  obtain ⟨c,n,m,h⟩ := form p
  rw [h]
  funext j
  fin_cases j <;> simp [affine,H] <;> ring

theorem preimage {z : Bag} {N : Bag → Prop} (k : Closed z N) (p : Expr) :
    Closed z (fun x => N (diff p x)) where
  label := preserves k p (by simpa using k.label : N (z-0))
  add := by
    intro a b ha hb
    rw [diff_add]
    exact k.add ha hb
  sub := by
    intro a b ha hb
    rw [diff_sub]
    exact k.sub ha hb
  lift := by
    intro a ha
    rw [diff_H]
    exact k.lift ha
  cancel := by
    intro a ha
    rw [diff_add] at ha
    exact k.cancel ha

def Covered (A : Set Bag) (c : Bag) (N : Bag → Prop) : Prop := ∀ x ∈ A, N (x-c)

def Reach (z : Bag) (A B : Set Bag) : Prop :=
  (A.Nonempty ↔ B.Nonempty) ∧ ∀ c N, Closed z N → (Covered A c N ↔ Covered B c N)

def Observe (z : Bag) (A B : Set Bag) : Prop :=
  ∀ p : Expr, ∀ Q, Valid z Q → ((∃ x ∈ A, Q (eval p x)) ↔ ∃ y ∈ B, Q (eval p y))

def Offsets (z : Bag) (A B : Set Bag) : Prop :=
  ∀ c : Bag, ∀ Q, Valid z Q → ((∃ x ∈ A, Q (x-c)) ↔ ∃ y ∈ B, Q (y-c))

variable {z : Bag} {A B : Set Bag}

theorem from_offsets (ok : Offsets z A B) : Reach z A B := by
  constructor
  · simpa [Set.Nonempty] using ok 0 (fun _ => True) (valid_iff.mpr (.inl (fun _ => trivial)))
  intro c N k
  have q : Valid z (fun v => ¬N v) := valid_iff.mpr (.inr (by simpa only [not_not] using k))
  simpa [Covered] using not_iff_not.mpr (ok c _ q)

theorem forward (ok : Reach z A B) (p : Expr) (Q : Bag → Prop) (valid : Valid z Q)
    (yes : ∃ x ∈ A, Q (eval p x)) : ∃ y ∈ B, Q (eval p y) := by
  obtain ⟨x,hx,hit⟩ := yes
  obtain ⟨c,hc⟩ := ok.1.mp ⟨x,hx⟩
  by_contra miss
  push Not at miss
  rcases valid_iff.mp valid with top|k
  · exact miss c hc (top _)
  have cover : Covered B c (fun t => ¬Q (diff p t)) := by
    intro y hy
    unfold diff
    rw [← displacement p y c]
    exact k.sub (miss y hy) (miss c hc)
  have no := (ok.2 c _ (preimage k p)).mpr cover x hx
  change ¬Q (eval p (x-c) - eval p 0) at no
  rw [← displacement p x c] at no
  have impossible := k.add no (miss c hc)
  simp only [sub_add_cancel] at impossible
  exact impossible hit

theorem observe_iff : Observe z A B ↔ Reach z A B := by
  constructor
  · intro ok
    exact from_offsets (fun c => ok (.minus .input (.fixed c)))
  · intro ok p Q valid
    have rev : Reach z B A := ⟨ok.1.symm,fun c N k => (ok.2 c N k).symm⟩
    exact ⟨forward ok p Q valid, forward rev p Q valid⟩

theorem offsets_complete : Observe z A B ↔ Offsets z A B :=
  ⟨fun ok c => ok (.minus .input (.fixed c)),fun ok => observe_iff.mpr (from_offsets ok)⟩

end Obelisk.Composition.AffineChoices
#print axioms Obelisk.Composition.AffineChoices.preimage
#print axioms Obelisk.Composition.AffineChoices.observe_iff
#print axioms Obelisk.Composition.AffineChoices.offsets_complete
