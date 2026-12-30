import Init
namespace Glue.Context
set_option autoImplicit false
variable {P Q X Y Z A : Type}

def joint (L : P → X → Prop) (R : P → Y → Prop) (x : X) (y : Y) :=
  ∃ p, L p x ∧ R p y
def early (L : P → X → Prop) (R : P → Y → Prop) (x : X) (y : Y) :=
  (∃ p, L p x) ∧ (∃ q, R q y)

theorem exact_hide (L : P → X → Prop) (R : P → Y → Prop) :
    (∀ x y, joint L R x y ↔ early L R x y) ↔
    ∀ p q x y, L p x → R q y → ∃ z, L z x ∧ R z y := by
  constructor
  · intro h p q x y l r
    exact (h x y).mpr ⟨⟨p,l⟩,q,r⟩
  · intro h x y
    constructor
    · rintro ⟨p,l,r⟩
      exact ⟨⟨p,l⟩,p,r⟩
    · rintro ⟨⟨p,l⟩,q,r⟩
      exact h p q x y l r

theorem reassoc (L : P → X → Prop) (B : P → Q → Prop) (R : Q → Z → Prop) (x : X) (z : Z) :
    (∃ p, L p x ∧ ∃ q, B p q ∧ R q z) ↔ (∃ q, (∃ p, L p x ∧ B p q) ∧ R q z) := by
  constructor
  · rintro ⟨p,l,q,b,r⟩
    exact ⟨q,⟨p,l,b⟩,r⟩
  · rintro ⟨q,⟨p,l,b⟩,r⟩
    exact ⟨p,l,q,b,r⟩

def hit (s t : P → Prop) := ∃ p, s p ∧ t p
abbrev Menu (P : Type) := (P → Prop) → Prop
def agree (M : Menu P) (s u : P → Prop) := ∀ t, M t → (hit s t ↔ hit u t)
def generated (M : Menu P) (t : P → Prop) :=
  ∀ p, t p → ∃ r, M r ∧ r p ∧ ∀ q, r q → t q

theorem transfer {M : Menu P} {s u t : P → Prop} (a : agree M s u)
    (g : generated M t) (h : hit s t) : hit u t := by
  obtain ⟨p,l,r⟩ := h
  obtain ⟨z,ok,m,sub⟩ := g p r
  obtain ⟨q,v,w⟩ := (a z ok).mp ⟨p,l,m⟩
  exact ⟨q,v,sub q w⟩

/-- Exact redundant tests on unrestricted supports. The reverse direction
    uses classical logic for predicates, without selecting a history. -/
theorem redundancy (M : Menu P) (t : P → Prop) :
    (∀ s u, agree M s u → (hit s t ↔ hit u t)) ↔ generated M t := by
  constructor
  · intro stable p tp
    apply Classical.byContradiction
    intro missing
    let s := fun q => ¬t q
    let u := fun q => s q ∨ q = p
    have a : agree M s u := by
      intro r ok
      constructor
      · rintro ⟨q,h,l⟩
        exact ⟨q,Or.inl h,l⟩
      · rintro ⟨q,h,l⟩
        rcases h with v|rfl
        · exact ⟨q,v,l⟩
        apply Classical.byContradiction
        intro no
        exact missing ⟨r,ok,l,fun i hi => Classical.byContradiction fun neg =>
          no ⟨i,neg,hi⟩⟩
    obtain ⟨q,z,w⟩ := (stable s u a).mpr ⟨p,Or.inr rfl,tp⟩
    exact z w
  · intro g s u a
    exact ⟨transfer a g,transfer (fun q l => (a q l).symm) g⟩

def image (C : P → Q → Prop) (s : P → Prop) (q : Q) := ∃ p, s p ∧ C p q
def pull (C : P → Q → Prop) (t : Q → Prop) (p : P) := ∃ q, C p q ∧ t q

theorem pull_hit (C : P → Q → Prop) (s : P → Prop) (t : Q → Prop) :
    hit (image C s) t ↔ hit s (pull C t) := by
  constructor
  · rintro ⟨q,⟨p,l,c⟩,r⟩
    exact ⟨p,l,q,c,r⟩
  · rintro ⟨p,l,q,c,r⟩
    exact ⟨q,⟨p,l,c⟩,r⟩

theorem compatible (M : Menu P) (N : Menu Q) (C : P → Q → Prop) :
    (∀ s u, agree M s u → agree N (image C s) (image C u)) ↔
    ∀ t, N t → generated M (pull C t) := by
  constructor
  · intro ok t nt
    apply (redundancy ..).mp
    intro s u a
    rw [← pull_hit, ← pull_hit]
    exact ok s u a t nt
  · intro ok s u a t nt
    rw [pull_hit,pull_hit]
    exact (redundancy ..).mpr (ok t nt) s u a

abbrev Future (A P : Type) := List A → P → Prop
def same (M : List A → Menu P) (s u : Future A P) :=
  ∀ w, agree (M w) (s w) (u w)
def next (v : List A) (s : Future A P) : Future A P := fun w => s (v ++ w)
def connect (C : List A → P → Q → Prop) (s : Future A P) : Future A Q :=
  fun w => image (C w) (s w)

/-- Word-indexed contexts followed by hiding. -/
theorem residual (M : List A → Menu P) (N : List A → Menu Q)
    (v : List A) (C : List A → P → Q → Prop) :
    (∀ s u, same M s u → same N (connect C (next v s)) (connect C (next v u))) ↔
    ∀ w t, N w t → generated (M (v ++ w)) (pull (C w) t) := by
  constructor
  · intro ok w
    apply (compatible ..).mp
    intro s u ag
    let atW := fun (r : P → Prop) (l : List A) (p : P) => l = v ++ w ∧ r p
    have a : same M (atW s) (atW u) := by
      intro l
      by_cases e : l = v ++ w
      · subst l
        simpa [atW] using ag
      intro t _
      simp [hit,atW,e]
    have h := ok _ _ a w
    simpa [connect,next,atW] using h
  · intro ok s u a w
    exact (compatible ..).mpr (ok w) _ _ (a (v ++ w))

#print axioms exact_hide
#print axioms reassoc
#print axioms transfer
#print axioms redundancy
#print axioms pull_hit
#print axioms compatible
#print axioms residual
end Glue.Context
