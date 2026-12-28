import Bare

/-! The actual comparison table on A–B–C–D can be extended by different
families of admissible restrictions. Even full symmetry of each family,
activity and separation do not settle whether AB can survive without C. -/
set_option autoImplicit false
namespace Worlds
open Bare

abbrev Site := Fin 4
abbrev View := Site → Bool
abbrev Family := View → Prop
abbrev A : Site := 0
abbrev B : Site := 1
abbrev C : Site := 2
abbrev D : Site := 3

def whole : View := fun _ => true
def two (i j : Site) : View := fun t => (t == i) || (t == j)
def F (w : View) := w = whole ∨ w = two B C
def G (w : View) := F w ∨ w = two A B ∨ w = two C D

/-- Every view uses the restriction of the same path. -/
def Sound (w : View) :=
  (∃ i, w i = true) ∧
  (∀ i, w i = true → ∃ t, w t = true ∧ path i t = true) ∧
  (∀ i j, w i = true → w j = true →
    (∀ t, w t = true → path i t = path j t) → i = j)

theorem views_sound : ∀ w, G w → Sound w := by
  rintro _ ((rfl|rfl)|rfl|rfl) <;> unfold Sound <;> decide +kernel

theorem path_witness :
    path A B = true ∧ Witness path A B A ∧ Witness path A B B ∧
    (∀ t, t ≠ A → t ≠ B → (Witness path A B t ↔ t = C)) := by
  unfold Witness
  decide +kernel

/-- Any relabeling preserving all comparisons acts by identity or reversal.
Injection already follows from separation in the full path. -/
def reverse : Site → Site := fun i => ⟨3-i.val,by omega⟩

theorem all_relabelings {f : Site → Site} (h : ∀ i j, path (f i) (f j) = path i j) :
    f = id ∨ f = reverse := by
  have inj (i j : Site) (e : f i = f j) : i = j := by
    apply path_example.2.2.2.2.2
    intro t
    rw [← h i t,← h j t,e]
  have enumeration : ∀ a b c d : Site, path a b = true → path b c = true →
      path c d = true → a ≠ c → b ≠ d →
      (a = A ∧ b = B ∧ c = C ∧ d = D) ∨ (a = D ∧ b = C ∧ c = B ∧ d = A) := by
    decide +kernel
  have ext (g : Site → Site) (eq : f A = g A ∧ f B = g B ∧ f C = g C ∧ f D = g D) :
      f = g := by
    funext t
    have cover : ∀ i : Site, i = A ∨ i = B ∨ i = C ∨ i = D := by decide
    rcases cover t with rfl|rfl|rfl|rfl
    · exact eq.1
    · exact eq.2.1
    · exact eq.2.2.1
    · exact eq.2.2.2
  exact (enumeration _ _ _ _ (h A B) (h B C) (h C D)
    (fun e => (by decide : A ≠ C) (inj _ _ e))
    (fun e => (by decide : B ≠ D) (inj _ _ e))).imp (ext id) (ext reverse)

def Invariant (family : Family) :=
  ∀ f : Site → Site, (∀ i j, path (f i) (f j) = path i j) →
    ∀ w : View, family w ↔ family (w ∘ f)

theorem families_invariant : Invariant F ∧ Invariant G := by
  have bc : two B C ∘ reverse = two B C := funext (by decide +kernel)
  have ab : two A B ∘ reverse = two C D := funext (by decide +kernel)
  have cd : two C D ∘ reverse = two A B := funext (by decide +kernel)
  have invol : ∀ w : View, (w ∘ reverse) ∘ reverse = w := by
    have inv : ∀ t, reverse (reverse t) = t := by decide +kernel
    intro w
    funext i
    simp [inv]
  have rule (family : Family) (closed : ∀ w, family w → family (w ∘ reverse)) :
      Invariant family := by
    intro f h w
    rcases all_relabelings h with rfl|rfl
    · exact Iff.rfl
    exact ⟨closed w,fun e => invol w ▸ closed _ e⟩
  have small : ∀ w, F w → F (w ∘ reverse) := by
    rintro _ (rfl|rfl)
    · exact Or.inl rfl
    · exact Or.inr bc
  refine ⟨rule F small,rule G ?_⟩
  rintro w (m|rfl|rfl)
  · exact Or.inl (small _ m)
  · exact Or.inr (Or.inr ab)
  · exact Or.inr (Or.inl cd)

def RequiresC (family : Family) :=
  ∀ w, family w → w A = true → w B = true → w C = true

/-- Same actual domain and relation, both families invariant, every
allowed domain internally active and separated, opposite modal verdicts. -/
theorem modal_counterexample :
    F whole ∧ G whole ∧ Invariant F ∧ Invariant G ∧
    (∀ w, F w → Sound w) ∧ (∀ w, G w → Sound w) ∧
    RequiresC F ∧ ¬ RequiresC G := by
  refine ⟨.inl rfl,.inl (.inl rfl),families_invariant.1,families_invariant.2,
    fun w m => views_sound w (.inl m),views_sound,?_,?_⟩
  · rintro _ (rfl|rfl) _ _ <;> rfl
  · intro h
    have e := h (two A B) (.inr (.inl rfl)) rfl rfl
    exact (by decide : two A B C ≠ true) e

end Worlds
#print axioms Worlds.views_sound
#print axioms Worlds.path_witness
#print axioms Worlds.all_relabelings
#print axioms Worlds.families_invariant
#print axioms Worlds.modal_counterexample
