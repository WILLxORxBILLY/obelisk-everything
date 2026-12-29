import Origin

/-!
The six readings keep the meaning and whether a legal tree is a seed
or a direct product of the two seeds. The original turn definitions
read only the meanings when checking whether to fire.
-/
namespace LocalSplit
open TwoIsForced Origin
set_option autoImplicit false
set_option maxHeartbeats 3000000

abbrev S := M × Bool
def product (a b : S) : S :=
  (third a.1 b.1, a.2 && b.2 && decide (third a.1 b.1 = M.z))

def read : Reading where
  S := S
  m := Prod.fst
  op := product
  m_op _ _ _ := rfl
  X := (.x,true)
  Y := (.y,true)
  mX := rfl
  mY := rfl

def xy := Th.made .x .y
def yx := Th.made .y .x

private theorem leaf (w : Th) (bit : (read.say w).2 = true)
    (outside : (read.say w).1 ≠ M.z) : w = .x ∨ w = .y := by
  cases w with
  | x => exact .inl rfl
  | y => exact .inr rfl
  | made u v =>
    change third (read.say u).1 (read.say v).1 ≠ M.z at outside
    change (product (read.say u) (read.say v)).2 = true at bit
    simp [product,outside] at bit

/-- Among legal trees, exactly these four receive a true bit. -/
theorem marker (w : Th) (h : Made w) :
    (read.say w).2 = true ↔ w = .x ∨ w = .y ∨ w = xy ∨ w = yx := by
  constructor
  · intro bit
    cases h with
    | x => exact .inl rfl
    | y => exact .inr (.inl rfl)
    | fire u v hu hv ne =>
      have e : (read.say u).1 ≠ (read.say v).1 := by
        change read.m (read.say u) ≠ read.m (read.say v)
        rw [read.say_mean _ hu,read.say_mean _ hv]
        exact ne
      change (product (read.say u) (read.say v)).2 = true at bit
      simp only [product,Bool.and_eq_true,decide_eq_true_eq] at bit
      have first := leaf u bit.1.1 (bit.2 ▸ (Reading.third_ne e).1.symm)
      have second := leaf v bit.1.2 (bit.2 ▸ (Reading.third_ne e).2.1.symm)
      rcases first with rfl|rfl <;> rcases second with rfl|rfl
      · exact (ne rfl).elim
      · exact .inr (.inr (.inl rfl))
      · exact .inr (.inr (.inr rfl))
      · exact (ne rfl).elim
  · rintro (rfl|rfl|rfl|rfl) <;> rfl

theorem generated (s : S) : ∃ w : Th, Made w ∧ read.say w = s := by
  have e : Made xy := .fire _ _ .x .y (by decide)
  obtain ⟨i,b⟩ := s
  cases i <;> cases b
  · exact ⟨_,.fire _ _ e .y (by decide),rfl⟩
  · exact ⟨_,.x,rfl⟩
  · exact ⟨_,legal.1,rfl⟩
  · exact ⟨_,.y,rfl⟩
  · exact ⟨_,.fire _ _ .x legal.1 (by decide),rfl⟩
  · exact ⟨_,e,rfl⟩

/-- Both states of either seed meaning carry every active product. -/
theorem outside (a s t : S) (h : a.1 ≠ .z) (ne : s.1 ≠ t.1) :
    second read a s t ∧ first read a s t := by
  obtain ⟨i,r⟩ := a
  obtain ⟨j,p⟩ := s
  obtain ⟨k,q⟩ := t
  cases i <;> cases j <;> cases k <;> first | exact (h rfl).elim | exact (ne rfl).elim |
    (cases r <;> cases p <;> cases q <;> exact ⟨rfl,rfl⟩)

theorem seeds (s t : S) (ne : s.1 ≠ t.1) :
    (second read read.X s t ∧ first read read.X s t) ∧
    (second read read.Y s t ∧ first read read.Y s t) :=
  ⟨outside _ _ _ (by decide) ne,outside _ _ _ (by decide) ne⟩

/-- With either actor over z, turning the original product holds its
true bit. Turning both seeds first gives a product with a false bit. -/
theorem routes (b : Bool) :
    let a : S := (.z,b)
    read.turn a (read.op read.X read.Y) = (M.z,true) ∧
    read.op (read.turn a read.X) (read.turn a read.Y) = (M.z,false) ∧
    read.turnFirst a (read.op read.X read.Y) = (M.z,true) ∧
    read.op (read.turnFirst a read.X) (read.turnFirst a read.Y) = (M.z,false) := by
  cases b <;> exact ⟨rfl,rfl,rfl,rfl⟩

theorem fails (b : Bool) :
    ¬ second read (M.z,b) read.X read.Y ∧ ¬ first read (M.z,b) read.X read.Y := by
  obtain ⟨a,b,c,d⟩ := routes b
  have different : (M.z,true) ≠ (M.z,false) := by decide
  exact ⟨fun h => different (a.symm.trans (h.trans b)),
    fun h => different (c.symm.trans (h.trans d))⟩

theorem split :
    Made xy ∧ read.say xy = read.op read.X read.Y ∧
    ¬ second read (read.say xy) read.X read.Y ∧ ¬ first read (read.say xy) read.X read.Y ∧
    ¬ read.Carries ∧ ¬ read.CarriesFirst := by
  have h := fails true
  exact ⟨.fire _ _ .x .y (by decide),rfl,h.1,h.2,
    fun c => h.1 (c _ _ _ (by decide)),fun c => h.2 (c _ _ _ (by decide))⟩

/-- The seed turns do lose information. Distinct z readings coalesce. -/
theorem loss :
    read.turn read.X (M.z,true) = read.turn read.X (M.z,false) ∧
    read.turnFirst read.X (M.z,true) = read.turnFirst read.X (M.z,false) ∧
    ¬ read.KeepsSecond := by
  exact ⟨rfl,rfl,fun h => (show (M.z,true) ≠ (M.z,false) by decide)
    (h read.X (M.z,true) (M.z,false) (by decide) (by decide) rfl)⟩

#print axioms marker
#print axioms generated
#print axioms outside
#print axioms seeds
#print axioms routes
#print axioms fails
#print axioms split
#print axioms loss
end LocalSplit
