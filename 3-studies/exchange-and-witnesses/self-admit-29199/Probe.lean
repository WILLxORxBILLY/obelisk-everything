import Obelisk
set_option autoImplicit false
namespace Admit
variable {X A : Type}
def Inc (p q : X → Prop) := ∀ x, p x → q x
variable (r : X → X → X → Prop)
def live (p : X → Prop) (x y : X) := p x ∧ p y ∧ x ≠ y ∧ ∃ z, r x y z
def D (p : X → Prop) (z : X) := ∃ x y, live r p x y ∧ r x y z
theorem mono {p q : X → Prop} (h : Inc p q) : Inc (D r p) (D r q) := by
  rintro z ⟨x,y,⟨a,b,c,d⟩,e⟩
  exact ⟨x,y,⟨h x a,h y b,c,d⟩,e⟩
theorem recover {p q : X → Prop} (hp : D r (D r p) = p) (hq : D r (D r q) = q) :
    (∀ x y, live r p x y → live r q x y) ↔ Inc p q := by
  constructor
  · intro h
    have h' : Inc (D r p) (D r q) := by
      rintro z ⟨x,y,a,b⟩
      exact ⟨x,y,h x y a,b⟩
    have t := mono r h'
    rwa [hp,hq] at t
  · rintro h x y ⟨a,b,c,d⟩
    exact ⟨h x a,h y b,c,d⟩
def pool (s : A → X → Prop) (x : X) := ∃ a, s a x
theorem realization (s : A → X → Prop) (hs : ∀ i, D r (D r (s i)) = s i) (a : A) :
    (∀ x y, live r (s a) x y ↔ ∃ i, live r (s i) x y) ↔ s a = pool s := by
  constructor
  · intro h
    funext x
    apply propext
    refine ⟨fun hx => ⟨a,hx⟩, ?_⟩
    rintro ⟨i,hi⟩
    exact (recover r (hs i) (hs a)).mp (fun u v t => (h u v).mpr ⟨i,t⟩) x hi
  · intro h x y
    refine ⟨fun t => ⟨a,t⟩, ?_⟩
    rintro ⟨i,hi⟩
    have le : Inc (s i) (s a) := by
      rw [h]
      exact fun u t => ⟨i,t⟩
    exact (recover r (hs i) (hs a)).mpr le x y hi
theorem two_phases (p q t : X → Prop) (pair : ∀ x, p x → ∃ y, p y ∧ x ≠ y)
    (h : ∀ x y, p x → p y → x ≠ y → (q x ∧ q y) ∨ (t x ∧ t y)) :
    Inc p q ∨ Inc p t := by
  classical
  by_cases a : Inc p q
  · exact Or.inl a
  unfold Inc at a
  have ex : ∃ x, p x ∧ ¬ q x := by
    apply Classical.byContradiction
    intro bad
    exact a fun x hx => Classical.byContradiction fun n => bad ⟨x,hx,n⟩
  obtain ⟨x,hx,no⟩ := ex
  have aux : ∀ y, p y → x ≠ y → t x ∧ t y := by
    intro y hy ne
    exact (h x y hx hy ne).resolve_left fun b => no b.1
  right
  intro y hy
  by_cases e : x = y
  · obtain ⟨z,hz,ne⟩ := pair x hx
    exact e ▸ (aux z hz ne).1
  exact (aux y hy e).2
theorem mixed (s : A → X → Prop) (x y z : X) (hx : pool s x) (hy : pool s y)
    (ne : x ≠ y) (hit : r x y z) (miss : ¬ pool (fun i => D r (s i)) z) :
    ¬ ∃ a, s a = pool s := by
  rintro ⟨a,ha⟩
  apply miss
  refine ⟨a,?_⟩
  change D r (s a) z
  rw [ha]
  exact ⟨x,y,⟨hx,hy,ne,⟨z,hit⟩⟩,hit⟩
#print axioms recover
#print axioms realization
#print axioms two_phases
#print axioms mixed
#print axioms Obelisk.recovery_iff_constant_on_fibres
end Admit
namespace Erase
variable {A X : Type}
def possible (q : A → Prop) := ∃ a, q a
def joint (s : A → X → Prop) (l : List X) (a : A) := ∀ x ∈ l, s a x
def Law (s : A → X → Prop) :=
  ∀ (l : List X) (y : X), possible (joint s l) → possible (fun a => s a y) →
    possible (fun a => joint s l a ∧ s a y)
theorem collapse (s : A → X → Prop) (a0 : A) (xs : List X)
    (full : ∀ x, possible (fun i => s i x) ↔ x ∈ xs) :
    Law s ↔ ∃ a, ∀ x, possible (fun i => s i x) → s a x := by
  constructor
  · intro h
    have aux : ∀ l : List X, (∀ x ∈ l, possible (fun i => s i x)) → possible (joint s l) := by
      intro l
      induction l with
      | nil => exact fun _ => ⟨a0, fun x hx => False.elim (List.not_mem_nil hx)⟩
      | cons y l ih =>
        intro good
        obtain ⟨a,u,v⟩ := h l y (ih fun x hx => good x (List.mem_cons_of_mem y hx))
          (good y List.mem_cons_self)
        refine ⟨a, fun x hx => ?_⟩
        rcases List.mem_cons.mp hx with e | m
        · exact e.symm ▸ v
        exact u x m
    obtain ⟨a,u⟩ := aux xs fun x hx => (full x).mpr hx
    exact ⟨a,fun x hx => u x ((full x).mp hx)⟩
  · rintro ⟨a,h⟩ l y ⟨b,hb⟩ hy
    exact ⟨a,fun x hx => h x ⟨b,hb x hx⟩, h y hy⟩
theorem complement (q : A → Prop) (a0 : A) :
    (possible (fun a => ¬ q a) ↔ ¬ possible q) ↔ ∀ a b, q a → q b := by
  constructor
  · intro h a b ha
    exact Classical.byContradiction fun no => h.mp ⟨b,no⟩ ⟨a,ha⟩
  · intro h
    exact ⟨fun ⟨b,no⟩ ⟨a,ha⟩ => no (h a b ha),fun no => ⟨a0,fun hp => no ⟨a0,hp⟩⟩⟩
#print axioms collapse
#print axioms complement
end Erase
