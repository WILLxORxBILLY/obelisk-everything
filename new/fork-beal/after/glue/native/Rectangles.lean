/- Boolean answer relations, with no finiteness assumption on the common port.
   The singleton-at-a-port argument uses independent private completions. -/
set_option autoImplicit false
namespace PortRect
variable {H : Type} (A B : H → Bool → Prop)

def joint (x y : Bool) := ∃ h, A h x ∧ B h y

def active (h : H) := ∃ x y, A h x ∧ B h y

def forces (d : Bool) :=
  (∃ x y, joint A B x y) ∧ ∀ x y, joint A B x y → (x ^^ y) = d

def row (h : H) (x y : Bool) :=
  (∀ a, A h a ↔ a = x) ∧ (∀ b, B h b ↔ b = y)

theorem singleton (d : Bool) (f : forces A B d) {h : H} {x y : Bool}
    (a : A h x) (b : B h y) : row A B h x y := by
  have p := f.2 x y ⟨h,a,b⟩
  constructor
  · intro t
    refine ⟨fun u => ?_,fun e => e.symm ▸ a⟩
    have k := (f.2 t y ⟨h,u,b⟩).trans p.symm
    cases t <;> cases x <;> cases y <;> simp_all
  · intro t
    refine ⟨fun u => ?_,fun e => e.symm ▸ b⟩
    have k := (f.2 x t ⟨h,a,u⟩).trans p.symm
    cases t <;> cases x <;> cases y <;> simp_all

theorem criterion (d : Bool) :
    forces A B d ↔ (∃ h, active A B h) ∧
      ∀ h, active A B h → ∃ x, row A B h x (x ^^ d) := by
  constructor
  · rintro f
    obtain ⟨x,y,h,a,b⟩ := f.1
    refine ⟨⟨h,x,y,a,b⟩,?_⟩
    rintro k ⟨u,v,c,e⟩
    refine ⟨u,?_⟩
    have l := f.2 u v ⟨k,c,e⟩
    rw [← l, ← Bool.xor_assoc, Bool.xor_self, Bool.false_xor]
    exact singleton A B d f c e
  · rintro ⟨⟨h,x,y,a,b⟩,g⟩
    refine ⟨⟨x,y,h,a,b⟩,?_⟩
    rintro u v ⟨k,c,e⟩
    obtain ⟨z,r,s⟩ := g k ⟨u,v,c,e⟩
    rw [(r u).mp c, (s v).mp e, ← Bool.xor_assoc, Bool.xor_self, Bool.false_xor]

def both := (∀ x, ∃ y, joint A B x y) ∧ ∀ y, ∃ x, joint A B x y

/-- A genuinely shared bit must be present in each local answer, up to
    complement, even when no individual boundary coordinate is recoverable.
    The predicate A h true need not be decidable. -/
theorem necessary_split (d : Bool) (f : forces A B d) (m : both A B) :
    (∃ h, active A B h ∧ A h true) ∧ (∃ k, active A B k ∧ ¬ A k true) ∧
    ∀ h x y, A h x → B h y → ((A h true ↔ x = true) ∧ (A h true ↔ y = !d)) := by
  obtain ⟨u,h,a,b⟩ := m.1 true
  obtain ⟨v,k,c,e⟩ := m.1 false
  refine ⟨⟨h,⟨true,u,a,b⟩,a⟩,⟨k,⟨false,v,c,e⟩,?_⟩,?_⟩
  · intro t
    exact Bool.noConfusion (((singleton A B d f c e).1 true).mp t)
  · intro i x y g l
    rw [(singleton A B d f g l).1 true, ← f.2 x y ⟨i,g,l⟩]
    cases x <;> cases y <;> decide

theorem binary (R S : Bool → Bool → Prop) (d : Bool) :
    (forces R S d ∧ both R S) ↔
      ∃ b, ∀ h, row R S h (h ^^ b) ((h ^^ b) ^^ d) := by
  constructor
  · rintro ⟨f,m⟩
    obtain ⟨y,i,a,b⟩ := m.1 false
    obtain ⟨v,j,c,e⟩ := m.1 true
    have n : i ≠ j := by
      rintro rfl
      exact Bool.noConfusion (((singleton R S d f a b).1 true).mp c)
    have u : row R S i false (false ^^ d) := by
      rw [← f.2 false y ⟨i,a,b⟩, ← Bool.xor_assoc, Bool.xor_self, Bool.false_xor]
      exact singleton R S d f a b
    have w : row R S j true (true ^^ d) := by
      rw [← f.2 true v ⟨j,c,e⟩, ← Bool.xor_assoc, Bool.xor_self, Bool.false_xor]
      exact singleton R S d f c e
    refine ⟨i,fun h => ?_⟩
    cases i <;> cases j <;> cases h <;> first | exact u | exact w | exact (n rfl).elim
  · rintro ⟨b,k⟩
    have allx (x : Bool) : joint R S x (x ^^ d) := by
      have h := k (x ^^ b)
      rw [Bool.xor_assoc, Bool.xor_self, Bool.xor_false] at h
      exact ⟨x ^^ b,(h.1 _).mpr rfl,(h.2 _).mpr rfl⟩
    obtain ⟨h,a,c⟩ := allx false
    refine ⟨(criterion R S d).mpr ⟨⟨h,_,_,a,c⟩,fun t _ => ⟨_,k t⟩⟩,
      fun x => ⟨_,allx x⟩,fun y => ⟨y ^^ d,?_⟩⟩
    have h' := allx (y ^^ d)
    rwa [Bool.xor_assoc, Bool.xor_self, Bool.xor_false] at h'

def view (h k p q : Bool) := (h ^^ k ^^ p,h ^^ k ^^ q,p,q)

theorem twins (h k p q : Bool) :
    view h k p q = view (!h) (!k) p q ∧ h ≠ (!h) ∧ k ≠ (!k) := by
  cases h <;> cases k <;> simp [view]

theorem no_first (f : Bool × Bool × Bool × Bool → Bool) :
    ¬ ∀ h k p q, f (view h k p q) = h := by
  intro good
  have h := good false false false false
  rw [(twins false false false false).1, good] at h
  contradiction

theorem no_second (f : Bool × Bool × Bool × Bool → Bool) :
    ¬ ∀ h k p q, f (view h k p q) = k := by
  intro good
  have h := good false false false false
  rw [(twins false false false false).1, good] at h
  contradiction

theorem shared_bit (h k p q : Bool) :
    ((view h k p q).1 ^^ p) = (h ^^ k) ∧
    ((view h k p q).2.1 ^^ q) = (h ^^ k) ∧
    ((view h k p q).1 ^^ (view h k p q).2.1) = (p ^^ q) := by
  cases h <;> cases k <;> cases p <;> cases q <;> decide

#print axioms singleton
#print axioms criterion
#print axioms necessary_split
#print axioms binary
#print axioms twins
#print axioms no_first
#print axioms no_second
#print axioms shared_bit
end PortRect
