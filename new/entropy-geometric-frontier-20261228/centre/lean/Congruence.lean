import Mathlib.Data.Fintype.EquivFin

/-! A refusal terminates the currently tested word. E as a committed refusal
    is instead an observed transition to another controller state. -/
namespace C42
variable {X O S T A : Type*}

def Covers (r : X → O) (t : X → S) : Prop :=
  ∀ x y, r x = r y → t x = t y

def Both (r : X → O) (t : X → Bool) (o : O) : Prop :=
  (∃ x, r x = o ∧ t x = true) ∧ (∃ y, r y = o ∧ t y = false)

theorem force (r : X → O) (t : X → Bool) :
    Covers r t ↔ ∀ o, ¬ Both r t o := by
  constructor
  · rintro h o ⟨⟨x,hx,px⟩,y,hy,py⟩
    have c := h x y (hx.trans hy.symm)
    simp [px,py] at c
  · intro h x y he
    cases h1 : t x <;> cases h2 : t y
    · rfl
    · exact (h (r y) ⟨⟨y,rfl,h2⟩,x,he,h1⟩).elim
    · exact (h (r y) ⟨⟨x,he,h1⟩,y,rfl,h2⟩).elim
    · rfl

theorem derive [Nonempty S] (r : X → O) (t : X → S) :
    Covers r t ↔ ∃ d : O → S, ∀ x, d (r x) = t x := by
  classical
  constructor
  · intro h
    refine ⟨fun o => if hx : ∃ x, r x = o then t hx.choose else Classical.arbitrary S, ?_⟩
    intro x
    have ex : ∃ z, r z = r x := ⟨x,rfl⟩
    exact (dite_eq_left ex).trans (h _ _ ex.choose_spec)
  · rintro ⟨d,hd⟩ x y e
    exact (hd x).symm.trans ((congrArg d e).trans (hd y))

theorem strip (r : X → O) (t : X → S) (g : O → T) :
    Covers (fun x => (r x,g (r x))) t ↔ Covers r t :=
  ⟨fun h x y e => h x y (Prod.ext e (congrArg g e)),
   fun h x y e => h x y (congrArg Prod.fst e)⟩

def Stable (δ : A → X → Option X) (r : X → O) : Prop :=
  ∀ x y, r x = r y → ∀ a, (δ a x).map r = (δ a y).map r

def future (δ : A → X → Option X) (r : X → O) (x : X) : List A → Option O
  | [] => some (r x)
  | a :: w => (δ a x).bind (fun z => future δ r z w)

variable (δ : A → X → Option X) (r : X → O)

theorem old_read : Covers (future δ r) r := by
  intro x y e
  exact Option.some.inj (congrFun e [])

theorem right_congruence : Stable δ (future δ r) := by
  intro x y e a
  have h (w : List A) := congrFun e (a :: w)
  cases hx : δ a x <;> cases hy : δ a y
  · rfl
  · simpa [future,hx,hy] using h []
  · simpa [future,hx,hy] using h []
  · simp only [Option.map_some,Option.some.injEq]
    funext w
    simpa only [future,hx,hy,Option.bind_some] using h w

theorem least (s : X → S) (hs : Stable δ s) (hr : Covers s r) :
    Covers s (future δ r) := by
  intro x y e
  funext w
  induction w generalizing x y with
  | nil => exact congrArg some (hr x y e)
  | cons a w ih =>
    have h := hs x y e a
    rw [future,future]
    cases hx : δ a x <;> cases hy : δ a y <;> simp [hx,hy] at h ⊢
    exact ih _ _ h

def joint (s : X → S) (x : X) := (r x,s x)

/-- Every repair must separate the distinct future rows above one old value. -/
def Row (o : O) := {f : List A → Option O // ∃ x, r x = o ∧ future δ r x = f}

instance [Finite X] (o : O) : Finite (Row δ r o) := by
  classical
  let get (f : Row δ r o) := f.property.choose
  exact Finite.of_injective get (by
    intro f g e
    apply Subtype.ext
    exact f.property.choose_spec.2.symm.trans
      ((congrArg (future δ r) e).trans g.property.choose_spec.2))

noncomputable def width [Finite X] (o : O) := @Fintype.card (Row δ r o) (Fintype.ofFinite _)

theorem lower [Finite X] (k : ℕ) (s : X → Fin k)
    (hs : Stable δ (joint r s)) (o : O) : width δ r o ≤ k := by
  classical
  have h := least δ r (joint r s) hs (fun _ _ e => congrArg Prod.fst e)
  let := Fintype.ofFinite (Row δ r o)
  let read (f : Row δ r o) := s f.property.choose
  have hi : Function.Injective read := by
    intro f g e
    apply Subtype.ext
    have hr := f.property.choose_spec.1.trans g.property.choose_spec.1.symm
    exact f.property.choose_spec.2.symm.trans ((h _ _ (Prod.ext hr e)).trans
        g.property.choose_spec.2)
  simpa [width] using Fintype.card_le_of_injective read hi

theorem realize [Finite X] (k : ℕ) (bound : ∀ o, width δ r o ≤ k) :
    ∃ s : X → Fin k, Stable δ (joint r s) ∧ Covers (future δ r) (joint r s) := by
  classical
  let (o : O) := Fintype.ofFinite (Row δ r o)
  let enc (o : O) (f : Row δ r o) : Fin k :=
    Fin.castLE (by simpa [width] using bound o)
      (Fintype.equivFin (Row δ r o) f)
  let s (x : X) := enc (r x) ⟨future δ r x,x,rfl,rfl⟩
  have same (x : X) (o : O) (h : r x = o) :
      s x = enc o ⟨future δ r x,x,h,rfl⟩ := by subst o; rfl
  have so : Covers (future δ r) (joint r s) := by
    intro x y e
    have he := old_read δ r x y e
    apply Prod.ext he
    change s x = s y
    rw [same x _ he]
    exact congrArg (enc (r y)) (Subtype.ext e)
  refine ⟨s,?_,so⟩
  intro x y e a
  have he : r x = r y := congrArg Prod.fst e
  have h : s x = s y := congrArg Prod.snd e
  rw [same x _ he,same y _ rfl] at h
  have hi (f g : Row δ r (r y)) (heq : enc (r y) f = enc (r y) g) : f.val = g.val := by
    apply congrArg Subtype.val
    apply (Fintype.equivFin (Row δ r (r y))).injective
    have hv := congrArg Fin.val heq
    exact Fin.ext hv
  have hf : future δ r x = future δ r y := hi _ _ h
  have h' := right_congruence δ r x y hf a
  cases hx : δ a x <;> cases hy : δ a y <;> simp [hx,hy] at h' ⊢
  exact so _ _ h'

end C42

#print axioms C42.force
#print axioms C42.derive
#print axioms C42.strip
#print axioms C42.old_read
#print axioms C42.right_congruence
#print axioms C42.least
#print axioms C42.lower
#print axioms C42.realize
