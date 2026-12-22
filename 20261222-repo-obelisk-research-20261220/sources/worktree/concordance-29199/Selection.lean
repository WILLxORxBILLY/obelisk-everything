set_option autoImplicit false
namespace Selection
variable {X R H : Type}
def Sat (b : X → R) (M : X → Prop) (x : X) : Prop :=
  ∃ i, M i ∧ b i = b x

def Legal (family : X → H) (M F grant : X → Prop) : Prop :=
  (∀ i, M i → grant i) ∧
  (∀ i, F i → ¬ grant i) ∧
  (∀ i j, family i = family j → grant i → grant j → i = j)

theorem least (b : X → R) (M : X → Prop) (d : R → Prop)
    (h : ∀ i, M i → d (b i)) : ∀ x, Sat b M x → d (b x) := by
  intro x hx
  obtain ⟨i,hi,e⟩ := hx
  rw [← e]
  exact h i hi

theorem policy (b : X → R) (family : X → H) (M F : X → Prop) :
    (∃ d : R → Prop, Legal family M F (fun x => d (b x))) ↔
    Legal family M F (Sat b M) := by
  constructor
  · rintro ⟨d,h,k,u⟩
    have l := least b M d h
    exact ⟨fun i hi => ⟨i,hi,rfl⟩, fun x fx sx => k x fx (l x sx),
      fun i j e a c => u i j e (l i a) (l j c)⟩
  · intro h
    exact ⟨fun r => ∃ i, M i ∧ b i = r,h⟩

theorem conflicts (b : X → R) (family : X → H) (M F : X → Prop) :
    Legal family M F (Sat b M) ↔
    (∀ x i, F x → M i → b i ≠ b x) ∧
    (∀ x y i j, family x = family y → M i → M j →
      b i = b x → b j = b y → x = y) := by
  constructor
  · rintro ⟨_,k,u⟩
    exact ⟨fun x i fx mi e => k x fx ⟨i,mi,e⟩,
      fun x y i j eq mi mj a c => u x y eq ⟨i,mi,a⟩ ⟨j,mj,c⟩⟩
  · rintro ⟨k,u⟩
    refine ⟨fun i hi => ⟨i,hi,rfl⟩,?_,?_⟩
    · rintro x fx ⟨i,mi,e⟩
      exact k x i fx mi e
    · rintro x y eq ⟨i,mi,a⟩ ⟨j,mj,c⟩
      exact u x y i j eq mi mj a c

theorem refinement {S : Type} (b : X → R) (s : X → S) (M : X → Prop)
    (h : ∀ x y, s x = s y → b x = b y) :
    ∀ x, Sat s M x → Sat b M x := by
  rintro x ⟨i,hi,e⟩
  exact ⟨i,hi,h i x e⟩
#print axioms least
#print axioms policy
#print axioms conflicts
#print axioms refinement
end Selection
