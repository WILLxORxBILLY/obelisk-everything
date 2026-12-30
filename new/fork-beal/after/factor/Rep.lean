import Std
namespace GateTransfer
variable {X Y B : Type}

def bits {A : Type} (f : A → Bool) : List A → Bool
  | [] => false
  | a :: l => f a ^^ bits f l

theorem congrBits {A : Type} (l : List A) {f g : A → Bool}
    (h : ∀ a, f a = g a) : bits f l = bits g l := by
  rw [funext h]

theorem sum_append {A : Type} (l r : List A) (f : A → Bool) :
    bits f (l ++ r) = (bits f l ^^ bits f r) := by
  induction l with
  | nil => simp [bits]
  | cons a l ih => simp [bits, ih]

theorem linear {A : Type} (l : List A) (f g : A → Bool) :
    (bits f l ^^ bits g l) = bits (fun a => f a ^^ g a) l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [bits, ← ih]
    generalize f a = u
    generalize g a = v
    generalize bits f l = w
    generalize bits g l = t
    cases u <;> cases v <;> cases w <;> cases t <;> rfl

theorem transpose {A C : Type} (f : A → C → Bool) (l : List A) (r : List C) :
    bits (fun a => bits (f a) r) l = bits (fun c => bits (fun a => f a c) l) r := by
  induction l with
  | nil =>
    induction r with
    | nil => rfl
    | cons _ _ ih => simp [bits] at ih ⊢; exact ih
  | cons a l ih =>
    rw [bits, ih]
    exact linear r (f a) (fun c => bits (fun a => f a c) l)

def Rows (f : X → Y → Bool) (s : X → Prop) : Prop :=
  ∀ x, ∃ l : List (Subtype s), ∀ y, f x y = bits (fun a => f a.val y) l

/-- A pairing checked only against retained suffixes holds at every suffix. -/
theorem liftPair {f : X → Y → Bool} {s : X → Prop} {t : Y → Prop}
    (col : Rows (fun y x => f x y) t) (x : X) (l : List (Subtype s))
    (test : ∀ y, t y → f x y = bits (fun a => f a.val y) l) (y : Y) :
    f x y = bits (fun a => f a.val y) l := by
  obtain ⟨r,hr⟩ := col y
  dsimp only at hr
  rw [hr x]
  calc
    _ = bits (fun b => bits (fun a => f a.val b.val) l) r :=
      congrBits r (fun b => test b.val b.property)
    _ = _ := by
      rw [transpose (fun (b : Subtype t) (a : Subtype s) => f a.val b.val) r l]
      exact congrBits l (fun a => (hr a.val).symm)

/-- After reading a bit one need consider only children of retained prefixes. -/
theorem step {f : X → B × Y → Bool} {s : X → Prop} (h : Rows f s) :
    Rows (fun (p : X × B) y => f p.1 (p.2,y)) (fun p => s p.1) := by
  rintro ⟨x,b⟩
  obtain ⟨l,hl⟩ := h x
  refine ⟨l.map (fun a => ⟨(a.val,b),a.property⟩), fun y => ?_⟩
  change f x (b,y) = _
  rw [hl (b,y)]
  clear hl
  induction l with
  | nil => rfl
  | cons a l ih => simp [bits,ih]

theorem transfer {f : X → Y → Bool} {s t : X → Prop}
    (h : Rows f s)
    (g : ∀ x, s x → ∃ l : List (Subtype t), ∀ y, f x y = bits (fun a => f a.val y) l) :
    Rows f t := by
  intro x
  obtain ⟨l,hl⟩ := h x
  suffices ∃ r : List (Subtype t), ∀ y,
      bits (fun a => f a.val y) l = bits (fun a => f a.val y) r by
    obtain ⟨r,hr⟩ := this
    exact ⟨r,fun y => (hl y).trans (hr y)⟩
  clear hl
  induction l with
  | nil => exact ⟨[],fun _ => rfl⟩
  | cons a l ih =>
    obtain ⟨u,hu⟩ := g a.val a.property
    obtain ⟨r,hr⟩ := ih
    exact ⟨u ++ r, by intro y; rw [sum_append,bits,hu y,hr y]⟩

theorem recover {f : X → Y → Bool} {s : X → Prop} (h : Rows f s)
    (y : Y) : (∃ x, f x y = true) ↔ ∃ x, s x ∧ f x y = true := by
  constructor
  · rintro ⟨x,hx⟩
    obtain ⟨l,hl⟩ := h x
    rw [hl y] at hx
    clear hl
    induction l with
    | nil => contradiction
    | cons a l ih =>
      cases ha : f a.val y with
      | true => exact ⟨_,a.property,ha⟩
      | false =>
        apply ih
        simpa [bits,ha] using hx
  · rintro ⟨x,_,hx⟩
    exact ⟨x,hx⟩

theorem distribute {A : Type} (f : A → Bool) (l : List A) (b : Bool) :
    (bits f l && b) = bits (fun a => f a && b) l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [bits, ← ih]
    cases b <;> simp

theorem product {A C : Type} (l : List A) (r : List C) (f : A → Bool) (g : C → Bool) :
    (bits f l && bits g r) = bits (fun a => bits (fun c => f a && g c) r) l := by
  rw [distribute]
  apply congrBits
  intro a
  rw [Bool.and_comm, distribute]
  exact congrBits r (fun c => Bool.and_comm _ _)

#print axioms liftPair
#print axioms step
#print axioms transfer
#print axioms recover
#print axioms product
end GateTransfer
