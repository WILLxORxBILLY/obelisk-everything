import VolumeOrder

/-!
Among the 64 signed words, exactly the two signs and the two signed
volume elements are central. The quotient by this centre keeps a
five-bit mask modulo complementation.
-/
set_option autoImplicit false
namespace Volume

variable {G : Type*} [Group G] {g : I → G} {t : G}

def element (h : Star g t) (p : Code) : Generated g := ⟨signed g t p,signed_mem h p⟩

theorem radical : ∀ v : Bits,
    (∀ k, cross k v indices = false) ↔ v = zero ∨ v = full := by decide +kernel

variable (h : Star g t)
include h

theorem element_surjective : Function.Surjective (element h) := by
  intro x
  have hx : x.val ∈ (Generated g : Set G) := x.property
  rw [generated_eq h] at hx
  obtain ⟨p,hp⟩ := hx
  exact ⟨p,Subtype.ext hp⟩

theorem central_iff (p : Code) :
    element h p ∈ Subgroup.center (Generated g) ↔ p.2 = zero ∨ p.2 = full := by
  rw [Subgroup.mem_center_iff,← radical]
  constructor
  · intro cen i
    let y : Generated g := ⟨g i,Subgroup.subset_closure ⟨i,rfl⟩⟩
    have eq : g i * signed g t p = signed g t p * g i := congrArg Subtype.val (cen y)
    apply tag_injective h
    apply mul_right_cancel (b := signed g t p * g i)
    rw [← signed_cross h,eq,show tag t false = 1 from rfl,one_mul]
  · intro trivial x
    apply Subtype.ext
    change x.val * signed g t p = signed g t p * x.val
    suffices ∀ z ∈ Generated g, Commute z (signed g t p) from (this _ x.property).eq
    intro z hz
    change z ∈ Subgroup.closure (Set.range g) at hz
    induction hz using Subgroup.closure_induction with
    | mem a ha =>
      obtain ⟨i,rfl⟩ := ha
      have eq := signed_cross h i p
      rw [trivial i,show tag t false = 1 from rfl,one_mul] at eq
      exact eq
    | one => exact Commute.one_left _
    | mul _ _ _ _ a b => exact a.mul_left b
    | inv _ _ a => exact a.inv_left

def centralCode (b : Bool × Bool) : Code := (b.1, if b.2 then full else zero)

def centralElement (b : Bool × Bool) : Subgroup.center (Generated g) :=
  ⟨element h (centralCode b), (central_iff h _).mpr (by
    change (if b.2 then full else zero) = zero ∨ (if b.2 then full else zero) = full
    cases b.2 <;> simp)⟩

theorem center_card : Nat.card (Subgroup.center (Generated g)) = 4 := by
  have bij : Function.Bijective (centralElement h) := by
    constructor
    · intro x y e
      have eq : signed g t (centralCode x) = signed g t (centralCode y) :=
        congrArg (fun z : Subgroup.center (Generated g) => z.val.val) e
      have inj : Function.Injective centralCode := by unfold Function.Injective; decide +kernel
      exact inj (signed_injective h eq)
    · intro x
      obtain ⟨p,hp⟩ := element_surjective h x.val
      have central : element h p ∈ Subgroup.center (Generated g) := hp.symm ▸ x.property
      rcases (central_iff h p).mp central with zero_eq | full_eq
      · refine ⟨(p.1,false),Subtype.ext ?_⟩
        change element h (p.1,zero) = x.val
        rw [← zero_eq]
        exact hp
      · refine ⟨(p.1,true),Subtype.ext ?_⟩
        change element h (p.1,full) = x.val
        rw [← full_eq]
        exact hp
  rw [← Nat.card_congr (Equiv.ofBijective _ bij),Nat.card_eq_fintype_card]
  decide +kernel

theorem quotient_order :
    Nat.card (Generated g ⧸ Subgroup.center (Generated g)) = 16 := by
  have eq := (Subgroup.center (Generated g)).index_mul_card
  rw [Subgroup.index_eq_card,center_card h,exact_order h] at eq
  omega

/-- Two masks give the same central coset precisely when they agree
or are bitwise complementary. -/
theorem quotient_relation (p q : Code) :
    (element h p : Generated g ⧸ Subgroup.center (Generated g)) = element h q ↔
      plus p.2 q.2 = zero ∨ plus p.2 q.2 = full := by
  rw [QuotientGroup.eq]
  let r : Code := (quad p.2 indices ^^ p.1,p.2)
  obtain ⟨s,eq⟩ := combine h r q
  have rep : (element h p)⁻¹ * element h q = element h (s,plus p.2 q.2) := by
    apply Subtype.ext
    change (signed g t p)⁻¹ * signed g t q = signed g t (s,plus p.2 q.2)
    rw [inverse_code h]
    exact eq
  rw [rep,central_iff h]

#print axioms radical
#print axioms central_iff
#print axioms center_card
#print axioms quotient_order
#print axioms quotient_relation
end Volume
