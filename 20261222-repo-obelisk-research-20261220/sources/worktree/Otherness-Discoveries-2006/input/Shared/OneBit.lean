/-! Static elimination of the common argument of two comparisons. -/
namespace OneBit
variable {A : Type} {D : A → A → Bool} {u v : A}

/-- An unknown decoder. There is no path parameter or update operation. -/
def Joins (D : A → A → Bool) (f : Bool → Bool → Bool) :=
  ∀ x y z, f (D x y) (D y z) = D x z

theorem forced (diagonal : ∀ a, D a a = false) (hit : D u v = true)
    {f : Bool → Bool → Bool} (h : Joins D f) : f = xor := by
  have h₀ := h u u u
  have h₁ := h u u v
  have h₂ := h u v v
  simp only [diagonal, hit] at h₀ h₁ h₂
  have h₃ := h u v u
  rw [hit, diagonal] at h₃
  cases e : D v u with
  | false => rw [e,h₂] at h₃; contradiction
  | true =>
    rw [e] at h₃
    funext i j
    cases i <;> cases j
    · exact h₀
    · exact h₁
    · exact h₂
    · exact h₃

theorem binary_cut_iff (diagonal : ∀ a, D a a = false) (hit : D u v = true) :
    (∃ f, Joins D f) ↔ ∃ b : A → Bool, ∀ x y, D x y = xor (b x) (b y) := by
  constructor
  · rintro ⟨f,hf⟩
    rw [forced diagonal hit hf] at hf
    refine ⟨D u, fun x y => ?_⟩
    have e := hf u x y
    rw [← e]
    cases D u x <;> cases D x y <;> rfl
  · rintro ⟨b,hb⟩
    refine ⟨xor, fun x y z => ?_⟩
    rw [hb,hb,hb]
    cases b x <;> cases b y <;> cases b z <;> rfl

theorem common_flip {b c : A → Bool} (reference : A)
    (h : ∀ x y, xor (b x) (b y) = xor (c x) (c y)) :
    ∃ k : Bool, ∀ x, c x = xor k (b x) := by
  refine ⟨xor (b reference) (c reference), fun x => ?_⟩
  have e := h reference x
  revert e
  cases b reference <;> cases c reference <;> cases b x <;> cases c x <;> decide

theorem three_fail [DecidableEq A] {x y z : A} (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z) :
    ¬∃ f, Joins (fun a b : A => decide (a ≠ b)) f := by
  rintro ⟨f,h⟩
  have h₁ := h x y x
  have h₂ := h x y z
  simp [xy,Ne.symm xy,yz,xz] at h₁ h₂
  simp [h₁] at h₂

end OneBit
#print axioms OneBit.forced
#print axioms OneBit.binary_cut_iff
#print axioms OneBit.common_flip
#print axioms OneBit.three_fail
