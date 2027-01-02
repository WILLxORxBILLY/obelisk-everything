namespace Capacity
open Obelisk.One
noncomputable section
variable {P Y Z : Type} {H : Op P}

-- Every finite collection of ports can be avoided.
theorem fresh (j : ℕ → P) (k : Function.Injective j) {F : Set P} (u : F.Finite) :
    ∃ x, x ∉ F := by
  by_contra! g
  let f := fun n => (⟨j n,g (j n)⟩ : F)
  have i : Function.Injective f := fun _ _ t => k (congrArg Subtype.val t)
  have := u.to_subtype
  have : Finite ℕ := Finite.of_injective f i
  exact not_finite ℕ
theorem smallSupport (h : Axiom H) (j : ℕ → P) (k : Function.Injective j)
    (f : P → P) (i : Function.Injective f)
    (pres : ∀ a b x, f (s H a b x) = s H (f a) (f b) (f x))
    {F : Set P} (u : F.Finite) (same : ∀ x, x ∉ F → f x = x) (y : P) : f y = y := by
  have L := (axiom_iff H).mp h
  obtain ⟨o,oF⟩ := fresh j k (u.insert y)
  have oy : o ≠ y := fun t => oF (Or.inl t)
  have O := same o (fun t => oF (Or.inr t))
  have m : Function.Involutive (s H o y) := L.twice o y
  obtain ⟨x,xF⟩ := fresh j k ((u.union (u.preimage m.injective.injOn)).insert o)
  have xo : x ≠ o := fun t => xF (Or.inl t)
  have X := same x (fun t => xF (Or.inr (Or.inl t)))
  have M := same (s H o y x) (fun t => xF (Or.inr (Or.inr t)))
  rw [pres,O,X] at M
  have ofy : o ≠ f y := by rw [← O];exact i.ne oy
  have g : s H o (f y) (s H o y x) = x := by rw [← M,L.twice]
  exact ((L.contact ofy oy (.inl rfl) (.inl rfl) x).mp g).resolve_right xo

structure Edge (P : Type) where
  a : P
  b : P
  ne : a ≠ b
def ends (p : Edge P) : Set P := {p.a,p.b}
def act (H : Op P) (p : Edge P) := s H p.a p.b
def apart (p q : Edge P) := q.a ∉ ends p ∧ q.b ∉ ends p
def answer (H : Op P) (p q : Edge P) := act H p q.a = q.b
def keeps (r : Edge P → Y) := ∀ p q, r p = r q → ends p = ends q

theorem apartFlip {p q : Edge P} (e : apart p q) : apart q p := by
  simp only [apart,ends,Set.mem_insert_iff,Set.mem_singleton_iff,not_or] at e ⊢
  exact ⟨⟨Ne.symm e.1.1,Ne.symm e.2.1⟩,Ne.symm e.1.2,Ne.symm e.2.2⟩

theorem reciprocal (h : Axiom H) (m : Room P) (p q : Edge P) :
    answer H p q ↔ answer H q p := by
  let L := ((axiom_iff H).mp h).exchange m
  exact ⟨L.reciprocal p.ne q.ne,L.reciprocal q.ne p.ne⟩

theorem faithful (h : Axiom H) (m : Room P) (p q : Edge P) :
    act H p = act H q ↔ ends p = ends q := by
  have L := (axiom_iff H).mp h
  constructor
  · intro u
    ext x
    change x=p.a ∨ x=p.b ↔ x=q.a ∨ x=q.b
    rw [← L.fixed m _ _ p.ne,← L.fixed m _ _ q.ne]
    unfold act at u;rw [u]
  · intro u
    have a : p.a ∈ ends q := u ▸ (show p.a ∈ ends p from Or.inl rfl)
    have b : p.b ∈ ends q := u ▸ (show p.b ∈ ends p from Or.inr rfl)
    funext x;unfold act
    rcases a with a|a <;> rcases b with b|b
    · exact (p.ne (a.trans b.symm)).elim
    · rw [a,b]
    · rw [a,b,L.sym]
    · exact (p.ne (a.trans b.symm)).elim

-- One and the same fresh partner distinguishes the two inputs.
theorem witness (h : Axiom H) (m : Room P) (p q : Edge P)
    (u : ends p ≠ ends q) {F : Set P} (v : F.Finite) :
    ∃ r, apart p r ∧ apart q r ∧ r.a ∉ F ∧ r.b ∉ F ∧ answer H p r ∧ ¬answer H q r := by
  have L := (axiom_iff H).mp h
  obtain ⟨c,ac,bc⟩ := m p.a p.b p.ne
  have j := (Coordinates.infinite h p.ne ac bc).1
  have A : Function.Involutive (act H p) := L.twice _ _
  have B : Function.Involutive (act H q) := L.twice _ _
  let E := F ∪ (ends p ∪ ends q)
  have fin (x : Edge P) : (ends x).Finite :=
    (Set.finite_singleton x.b).insert x.a
  have e : E.Finite := v.union ((fin p).union (fin q))
  by_contra bad
  apply u;apply (faithful h m p q).mp
  have g (x : P) (t : x ∉ E ∪ (act H p ⁻¹' E)) : act H q (act H p x) = x := by
    have l : x ∉ E := fun k => t (Or.inl k)
    have r : act H p x ∉ E := fun k => t (Or.inr k)
    have a : x ∉ ends p := fun k => l (Or.inr (Or.inl k))
    have b : x ≠ act H p x := fun eq => a ((L.fixed m _ _ p.ne x).mp eq.symm)
    have m' : answer H q ⟨x,act H p x,b⟩ := by
      by_contra z
      exact bad ⟨⟨x,act H p x,b⟩,
        ⟨a,fun k => r (Or.inr (Or.inl k))⟩,
        ⟨fun k => l (Or.inr (Or.inr k)),fun k => r (Or.inr (Or.inr k))⟩,
        fun k => l (Or.inl k),fun k => r (Or.inl k),rfl,z⟩
    change act H q x = act H p x at m'
    rw [← m',B]
  have pres (a b x) : act H q (act H p (s H a b x)) =
      s H (act H q (act H p a)) (act H q (act H p b)) (act H q (act H p x)) := by
    unfold act;rw [L.carry p.a p.b,L.carry q.a q.b]
  funext x
  have d := smallSupport h _ j (act H q ∘ act H p) (B.injective.comp A.injective)
    pres (e.union (e.preimage A.injective.injOn)) g x
  exact B.injective (d.trans (B x).symm)

abbrev Input (P : Type) := {z : Edge P × Edge P // apart z.1 z.2}
def input {p q : Edge P} (k : apart p q) : Input P := ⟨(p,q),k⟩
def message (r : Edge P → Y) (t : Edge P → Z) (x : Input P) := (r x.val.1,t x.val.2)
def bit (H : Op P) (x : Input P) := answer H x.val.1 x.val.2
theorem exact (h : Axiom H) (m : Room P) (r : Edge P → Y) (t : Edge P → Z) :
    Return.solve (message r t) (bit H) ↔ keeps r ∧ keeps t := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f
    constructor
    · intro p q e;by_contra bad
      obtain ⟨u,l,g,_,_,a,b⟩ := witness h m p q bad Set.finite_empty
      have v : answer H p u = answer H q u := f (input l) (input g) (Prod.ext e rfl)
      exact b (v ▸ a)
    · intro p q e;by_contra bad
      obtain ⟨u,l,g,_,_,a,b⟩ := witness h m p q bad Set.finite_empty
      have v : answer H u p = answer H u q :=
        f (input (apartFlip l)) (input (apartFlip g)) (Prod.ext rfl e)
      rw [reciprocal h m u p,reciprocal h m u q] at v
      exact b (v ▸ a)
  · rintro ⟨l,g⟩ ⟨⟨p,q⟩,_⟩ ⟨⟨u,v⟩,_⟩ e
    have a := (faithful h m p u).mpr (l _ _ (Prod.mk.inj e).1)
    have b := (faithful h m q v).mpr (g _ _ (Prod.mk.inj e).2)
    change answer H p q = answer H u v
    apply propext
    calc
      answer H p q ↔ answer H u q := by unfold answer;rw [a]
      _ ↔ answer H q u := reciprocal h m _ _
      _ ↔ answer H v u := by unfold answer;rw [b]
      _ ↔ answer H u v := reciprocal h m _ _
theorem attain (h : Axiom H) (m : Room P) : Return.solve (message ends ends) (bit H) :=
  (exact h m _ _).mpr ⟨fun _ _ e => e,fun _ _ e => e⟩
theorem least (h : Axiom H) (m : Room P) (r : Edge P → Y) (t : Edge P → Z) :
    Return.solve (message r t) (bit H) ↔ Return.solve r ends ∧ Return.solve t ends := by
  rw [exact h m,Return.solve,Return.solve,Obelisk.recovery_iff_constant_on_fibres,
    Obelisk.recovery_iff_constant_on_fibres]
  rfl
end
end Capacity
