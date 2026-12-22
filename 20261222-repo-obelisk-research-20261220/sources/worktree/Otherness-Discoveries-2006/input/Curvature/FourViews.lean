import Std

/-!
Four pairwise distinguishable originals, deleting one from each view.
A view has three surviving labels and a silent profile. For uniform indexing
the deleted label d codes the zero of view d. It is NOT a surviving original.
Two candidate transports are both natural under all renamings of the four
originals. Only one keeps each common survivor. No motion or clock is assumed.
-/
set_option autoImplicit false
set_option synthInstance.maxSize 60000
set_option maxHeartbeats 6000000
namespace FourViews

inductive Label where
  | A | B | C | D
  deriving DecidableEq, Repr

open Label

local instance allLabels (p : Label → Prop) [h : Decidable (p A ∧ p B ∧ p C ∧ p D)] :
    Decidable (∀ x : Label, p x) :=
  match h with
  | isTrue y => isTrue (fun x => by cases x; exact y.1; exact y.2.1; exact y.2.2.1; exact y.2.2.2)
  | isFalse n => isFalse (fun k => n ⟨k A,k B,k C,k D⟩)

/-- An arbitrary encoding of four labels for computing the fourth label.
The proofs of equivariance below remove any dependence on this encoding. -/
def add : Label → Label → Label
  | A, x => x
  | B, A => B | B, B => A | B, C => D | B, D => C
  | C, A => C | C, B => D | C, C => A | C, D => B
  | D, A => D | D, B => C | D, C => B | D, D => A

/-- In the view deleting d, its three survivors form the nonzero cell.
Every pair of distinct nonzero profiles compares positively. -/
def test (d x y : Label) := decide (x ≠ d ∧ y ≠ d ∧ x ≠ y)
def join (d x y : Label) := add (add x y) d

theorem cell :
    (∀ d x, join d x d = x ∧ join d x x = d) ∧
    (∀ d x y t, test d (join d x y) t = (test d x t ^^ test d y t)) ∧
    (∀ d x y, (∀ t, test d x t = test d y t) → x = y) := by decide

abbrev Rule := Label → Label → Label → Label
/-- Canonical common-survivor identification. -/
def keep (d e x : Label) := if x = d then e else if x = e then d else x
/-- Also exchange the two survivors common to both distinct views. -/
def flat (d e x : Label) := add (add d e) x

def Valid (f : Rule) : Prop :=
  (∀ d x, f d d x = x) ∧ (∀ d e, f d e d = e) ∧
  (∀ d e x, f e d (f d e x) = x) ∧
  (∀ d e x y, test e (f d e x) (f d e y) = test d x y) ∧
  (∀ d e x y, join e (f d e x) (f d e y) = f d e (join d x y))

theorem keep_valid : Valid keep := by unfold Valid; decide
theorem flat_valid : Valid flat := by unfold Valid; decide

def Common (f : Rule) := ∀ d e t, t ≠ d → t ≠ e → f d e t = t

theorem common_kept : Common keep := by unfold Common; decide
theorem common_changed : ∀ d e t, d ≠ e → t ≠ d → t ≠ e → flat d e t ≠ t := by decide

/-- Agreement on readings made on the common probes already determines
the transported profile pointwise, even for the profile coded as zero. -/
theorem readings : ∀ d e x y,
    (∀ t, t ≠ d → t ≠ e → test e y t = test d x t) ↔ y = keep d e x := by decide

theorem unique_common {f : Rule} (valid : Valid f) (common : Common f) : f = keep := by
  funext d e x
  apply (readings d e x _).mp
  intro t hd he
  have h := valid.2.2.2.1 d e x t
  rw [common d e t hd he] at h
  exact h

def Injective (s : Label → Label) := ∀ x y, s x = s y → x = y
def Natural (f : Rule) :=
  ∀ s, Injective s → ∀ d e x, s (f d e x) = f (s d) (s e) (s x)

theorem keep_natural : Natural keep := by
  intro s h d e x
  have inj (a b) : s a = s b ↔ a = b := ⟨h a b,congrArg s⟩
  simp only [keep,inj,apply_ite s]

theorem flat_natural : Natural flat := by
  intro s h d e x
  have inj (a b) : s a = s b ↔ a = b := ⟨h a b,congrArg s⟩
  have invariant (d₁ e₁ x₁ y₁ d₂ e₂ x₂ y₂ : Label)
      (de : d₁ = e₁ ↔ d₂ = e₂) (dx : d₁ = x₁ ↔ d₂ = x₂)
      (ex : e₁ = x₁ ↔ e₂ = x₂) (dy : d₁ = y₁ ↔ d₂ = y₂)
      (ey : e₁ = y₁ ↔ e₂ = y₂) (xy : x₁ = y₁ ↔ x₂ = y₂)
      (hy : flat d₁ e₁ x₁ = y₁) : flat d₂ e₂ x₂ = y₂ := by
    have char : ∀ a b c z, flat a b c = z ↔
        (a=b ∧ c=z) ∨ (a=c ∧ b=z) ∨ (a=z ∧ b=c) ∨
          (a≠b ∧ a≠c ∧ a≠z ∧ b≠c ∧ b≠z ∧ c≠z) := by decide
    rw [char] at hy ⊢
    simpa only [ne_eq, ← de, ← dx, ← ex, ← dy, ← ey, ← xy] using hy
  symm
  exact invariant d e x (flat d e x) _ _ _ _ (inj _ _).symm (inj _ _).symm
    (inj _ _).symm (inj _ _).symm (inj _ _).symm (inj _ _).symm rfl


/-- Natural isomorphisms of the survivor cells come in exactly two
families. The stabilizer of A,B includes the exchange of C,D. -/
theorem on_reference {f : Rule} (h : Valid f) (n : Natural f) :
    f A B = keep A B ∨ f A B = flat A B := by
  have inj {x y} (eq : f A B x = f A B y) : x = y :=
    (h.2.2.1 A B x).symm.trans ((congrArg (f B A) eq).trans (h.2.2.1 A B y))
  have z : f A B A = B := h.2.1 A B
  have t := n (keep C D) (by unfold Injective; decide) A B
  have atB : keep C D (f A B B) = f A B B := t B
  have atC : keep C D (f A B C) = f A B D := t C
  have bne : f A B B ≠ B := fun e => (by decide : B ≠ A) (inj (e.trans z.symm))
  have cne : f A B C ≠ B := fun e => (by decide : C ≠ A) (inj (e.trans z.symm))
  have cb : f A B C ≠ f A B B := fun e => (by decide : C ≠ B) (inj e)
  have few : ∀ u v w, keep C D u = u → keep C D v = w →
      u ≠ B → v ≠ B → v ≠ u →
      (u = A ∧ v = C ∧ w = D) ∨ (u = A ∧ v = D ∧ w = C) := by decide
  rcases few _ _ _ atB atC bne cne cb with ⟨ub,vc,wd⟩ | ⟨ub,vc,wd⟩
  · left; funext x; cases x; exact z; exact ub; exact vc; exact wd
  · right; funext x; cases x; exact z; exact ub; exact vc; exact wd

def frame (d e x : Label) := keep (keep A d B) e (keep A d x)

theorem frame_ok : ∀ d e, d ≠ e →
    Injective (frame d e) ∧ frame d e A = d ∧ frame d e B = e ∧
    (∀ x, frame d e (keep A d (keep (keep A d B) e x)) = x) := by
  unfold Injective
  decide

theorem determined {f g : Rule} (hf : Valid f) (nf : Natural f)
    (hg : Valid g) (ng : Natural g) (same : f A B = g A B) : f = g := by
  funext d e x
  by_cases h : d=e
  · subst e; rw [hf.1,hg.1]
  obtain ⟨hi,a,b,inv⟩ := frame_ok d e h
  have agree (t : Label) : f d e (frame d e t) = g d e (frame d e t) := by
    have v := nf (frame d e) hi A B t
    have u := ng (frame d e) hi A B t
    rw [a,b,same] at v
    rw [a,b] at u
    exact v.symm.trans u
  rw [← inv x, agree]

theorem classify (f : Rule) : Valid f ∧ Natural f ↔ f = keep ∨ f = flat := by
  constructor
  · rintro ⟨h,n⟩
    rcases on_reference h n with p | p
    · exact Or.inl (determined h n keep_valid keep_natural p)
    · exact Or.inr (determined h n flat_valid flat_natural p)
  · rintro (rfl | rfl)
    · exact ⟨keep_valid,keep_natural⟩
    · exact ⟨flat_valid,flat_natural⟩

def triangle (f : Rule) (d e g x : Label) := f g d (f e g (f d e x))

theorem flat_composes : ∀ d e g x, flat e g (flat d e x) = flat d g x := by decide
theorem flat_loop : ∀ d e g x, triangle flat d e g x = x := by decide
theorem keep_loop : ∀ d e g x, d ≠ e → e ≠ g → g ≠ d →
    triangle keep d e g x = keep e g x := by decide

theorem concrete :
    triangle keep D A B A = B ∧ triangle keep D A B B = A ∧
    triangle keep D A B C = C ∧ triangle keep D A B D = D ∧
    test D A (triangle keep D A B A) = true ∧
    test D A (triangle flat D A B A) = false ∧
    test D A A = false := by decide

#print axioms cell
#print axioms keep_valid
#print axioms flat_valid
#print axioms common_kept
#print axioms common_changed
#print axioms readings
#print axioms unique_common
#print axioms keep_natural
#print axioms flat_natural
#print axioms flat_composes
#print axioms flat_loop
#print axioms keep_loop
#print axioms concrete
#print axioms classify
end FourViews
