import VolumeCount

/-!
The signed ordered products already exhaust the generated subgroup.
Multiplication adds their five masks by XOR modulo the common sign.
-/
set_option autoImplicit false
namespace Volume

variable {G : Type*} [Group G] {g : I → G} {t : G}

def plus (u v : Bits) : Bits := fun i => u i ^^ v i
def zero : Bits := fun _ => false
abbrev Generated (g : I → G) := Subgroup.closure (Set.range g)

variable (h : Star g t)
include h

theorem reverse_cross (i : I) (u : Bits) (l : List I) :
    word g u l * g i = tag t (cross i u l) * (g i * word g u l) := by
  rw [crossing h,← mul_assoc,← tag_xor h]
  simp [tag]

theorem combine_word (u v : Bits) (l : List I) :
    ∃ s, word g u l * word g v l = tag t s * word g (plus u v) l := by
  induction l with
  | nil => exact ⟨false,rfl⟩
  | cons i l ih =>
    obtain ⟨s,eq⟩ := ih
    let r := cross i u l ^^ s
    have step : word g u l * (g i * word g v l) =
        tag t r * (g i * word g (plus u v) l) := by
      unfold r
      rw [← mul_assoc,reverse_cross h,tag_xor h]
      simp only [mul_assoc]
      rw [eq,← mul_assoc (g i),(tag_commutes h s i).eq,mul_assoc]
    have bit : plus u v i = (u i ^^ v i) := rfl
    rw [word,word,word,bit]
    cases u i <;> cases v i
    · exact ⟨s,eq⟩
    · exact ⟨r,step⟩
    · refine ⟨s,?_⟩
      change g i * word g u l * word g v l = tag t s * (g i * word g (plus u v) l)
      rw [mul_assoc,eq,← mul_assoc,(tag_commutes h s i).eq,mul_assoc]
    · refine ⟨r ^^ true,?_⟩
      change g i * word g u l * (g i * word g v l) = tag t (r ^^ true) * word g (plus u v) l
      rw [mul_assoc,step,← mul_assoc,(tag_commutes h r i).eq,mul_assoc,
        ← mul_assoc (g i),← pow_two,h.sq,tag_xor h r true,mul_assoc]
      rfl

theorem combine (p q : Code) :
    ∃ s, signed g t p * signed g t q = signed g t (s,plus p.2 q.2) := by
  obtain ⟨r,eq⟩ := combine_word h p.2 q.2 indices
  have centralTag : Commute (word g p.2 indices) (tag t q.1) := by
    cases q.1
    · exact Commute.one_right _
    · exact (word_commutes h p.2 indices).symm
  refine ⟨p.1 ^^ (q.1 ^^ r),?_⟩
  change tag t p.1 * word g p.2 indices * (tag t q.1 * word g q.2 indices) =
    tag t (p.1 ^^ (q.1 ^^ r)) * word g (plus p.2 q.2) indices
  rw [mul_assoc,← mul_assoc (word g p.2 indices),centralTag.eq,tag_xor h,tag_xor h]
  simp only [mul_assoc,eq]

theorem inverse_code (p : Code) :
    (signed g t p)⁻¹ = signed g t (quad p.2 indices ^^ p.1,p.2) := by
  let r := quad p.2 indices
  have eq : signed g t (r ^^ p.1,p.2) = tag t r * signed g t p := by
    change tag t (r ^^ p.1) * word g p.2 indices = _
    rw [tag_xor h,mul_assoc]
    rfl
  rw [eq]
  apply mul_right_cancel (b := signed g t p)
  rw [inv_mul_cancel,mul_assoc,← pow_two,signed_square h]
  change 1 = tag t r * tag t r
  rw [← tag_xor h]
  simp [tag]

theorem generated_eq : (Generated g : Set G) = Set.range (signed g t) := by
  ext a
  constructor
  · intro ha
    change a ∈ Subgroup.closure (Set.range g) at ha
    induction ha using Subgroup.closure_induction with
    | mem a ha =>
      obtain ⟨i,rfl⟩ := ha
      refine ⟨(false,fun j => decide (i = j)),?_⟩
      fin_cases i <;> norm_num [signed,tag,word,indices]
    | one =>
      exact ⟨(false,zero),by simp [signed,tag,word,zero,indices]⟩
    | mul a b _ _ ha hb =>
      obtain ⟨p,rfl⟩ := ha
      obtain ⟨q,rfl⟩ := hb
      obtain ⟨s,eq⟩ := combine h p q
      exact ⟨_,eq.symm⟩
    | inv a _ ha =>
      obtain ⟨p,rfl⟩ := ha
      exact ⟨_,(inverse_code h p).symm⟩
  · rintro ⟨p,rfl⟩
    exact signed_mem h p

theorem exact_order : Nat.card (Generated g) = 64 := by
  change (Generated g : Set G).ncard = 64
  rw [generated_eq h,Set.ncard_range_of_injective (signed_injective h),Nat.card_eq_fintype_card]
  norm_num [Code,Bits,I,Fintype.card_fun]

#print axioms combine
#print axioms inverse_code
#print axioms generated_eq
#print axioms exact_order
end Volume
