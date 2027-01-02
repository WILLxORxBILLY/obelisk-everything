import Std
namespace Identification

-- Equality of the entire transformations recovers any live actor.
theorem faithful {V : Type} (B : V → V → Bool) (add : V → V → V)
    (cancel : ∀ x a b, add x a = add x b → a = b)
    (moves : ∀ a x, B a x = true → add x a ≠ x)
    (a b x : V) (hot : B a x = true)
    (same : ∀ y, (if B a y then add y a else y) = (if B b y then add y b else y)) :
    a = b := by
  have h := same x
  cases t : B b x with
  | false =>
    simp [hot,t] at h
    exact False.elim (moves a x hot h)
  | true =>
    simp [hot,t] at h
    exact cancel x a b h

-- A is the set of acts. The value of P on a silent pair is never used.
structure Family (A : Type) where
  B : A → A → Bool
  P : A → A → A
  sym : ∀ a b, B a b = B b a
  polar : ∀ a b c, B a b = true → B c (P a b) = xor (B c a) (B c b)
  back : ∀ a b, B a b = true → P a (P a b) = b

variable {A : Type} (F : Family A)

inductive Path (x : A) : A → Prop
  | base : Path x x
  | step {y z : A} : Path x y → F.B y z = true → Path x z

theorem near (x z : A) (h : Path F x z) :
    z = x ∨ F.B x z = true ∨ ∃ a, F.B x a = true ∧ F.B a z = true := by
  induction h with
  | base => exact Or.inl rfl
  | @step y z _ yz ih =>
    rcases ih with rfl | xy | ⟨a,xa,ay⟩
    · exact Or.inr (Or.inl yz)
    · exact Or.inr (Or.inr ⟨y,xy,yz⟩)
    cases xy : F.B x y with
    | true => exact Or.inr (Or.inr ⟨y,xy,yz⟩)
    | false =>
      cases az : F.B a z with
      | true => exact Or.inr (Or.inr ⟨a,xa,az⟩)
      | false =>
        refine Or.inr (Or.inr ⟨F.P a y, ?_, ?_⟩)
        · rw [F.polar a y x ay, xa, xy]; rfl
        · rw [F.sym, F.polar a y z ay, F.sym z a, F.sym z y, az, yz]; rfl

theorem finiteStar (x : A) (connected : ∀ z, Path F x z)
    (N : List A) (cover : ∀ a, F.B x a = true → a ∈ N) :
    ∃ L : List A, ∀ z : A, z ∈ L := by
  refine ⟨x :: (N ++ N.flatMap (fun a => N.map (F.P a))), ?_⟩
  intro z
  simp only [List.mem_cons, List.mem_append, List.mem_flatMap, List.mem_map]
  cases xz : F.B x z with
  | true => exact Or.inr (Or.inl (cover z xz))
  | false =>
    rcases near F x z (connected z) with h | h | ⟨a,xa,az⟩
    · exact Or.inl h
    · simp [xz] at h
    · have xb : F.B x (F.P a z) = true := by rw [F.polar a z x az, xa, xz]; rfl
      exact Or.inr (Or.inr ⟨a,cover a xa,F.P a z,cover _ xb,F.back a z az⟩)

variable (R : A → A → Prop)
theorem minimum (total : ∀ a b, R a b ∨ R b a)
    (trans : ∀ a b c, R a b → R b c → R a c) (x : A) (L : List A) :
    ∃ m, R m x ∧ ∀ z ∈ L, R m z := by
  induction L with
  | nil =>
    have h := total x x
    exact ⟨x,h.elim id id,by simp⟩
  | cons a l ih =>
    obtain ⟨m,mx,ml⟩ := ih
    cases total m a with
    | inl ma =>
      refine ⟨m,mx,?_⟩
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hz
      · exact ma
      · exact ml z hz
    | inr am =>
      refine ⟨a,trans a m x am mx,?_⟩
      intro z hz
      rcases List.mem_cons.mp hz with rfl | hz
      · exact (total _ _).elim id id
      · exact trans a m z am (ml z hz)

-- R is non-strict chronological precedence. Totality includes reflexivity.
theorem first (x : A) (connected : ∀ z, Path F x z)
    (N : List A) (cover : ∀ a, F.B x a = true → a ∈ N)
    (total : ∀ a b, R a b ∨ R b a) (trans : ∀ a b c, R a b → R b c → R a c)
    (anti : ∀ a b, R a b → R b a → a = b) :
    ∃ m, (∀ z, R m z) ∧ ∀ n, (∀ z, R n z) → n = m := by
  obtain ⟨L,l⟩ := finiteStar F x connected N cover
  obtain ⟨m,_,ml⟩ := minimum R total trans x L
  exact ⟨m,fun z => ml z (l z),fun n hn => anti n m (hn m) (ml n (l n))⟩

theorem firstPositive (f : A → Bool)
    (law : ∀ a b, F.B a b = true → f (F.P a b) = xor (f a) (f b))
    (x : A) (pos : f x = true) (early : ∀ y, R y x → f y = false) :
    ¬ ∃ a b, R a x ∧ R b x ∧ F.B a b = true ∧ F.P a b = x := by
  rintro ⟨a,b,ax,bx,ab,e⟩
  have t := law a b ab
  simp [e,pos,early a ax,early b bx] at t

#print axioms faithful
#print axioms near
#print axioms finiteStar
#print axioms first
#print axioms firstPositive
end Identification
