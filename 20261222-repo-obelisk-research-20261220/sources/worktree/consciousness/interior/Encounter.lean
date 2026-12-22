import Interior
set_option autoImplicit false
noncomputable section
namespace Interior.Encounter
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (s : V)
abbrev Slot := {x : V // B s x = 1}
def pair (x : Slot B s) := (x.val,s+x.val)
def sum (p : V × V) := p.1+p.2
def nextSum (x : Slot B s) := sum (step B (pair B s x))
def answer (x z : Slot B s) := B (nextSum B s x) (nextSum B s z)
variable (alt : ∀ v, B v v = 0)

theorem now (x : Slot B s) : sum (pair B s x) = s := by
  unfold sum pair
  dsimp
  rw [add_left_comm,twice,add_zero]

include alt in
theorem next_eq (x : Slot B s) : nextSum B s x = x.val := by
  have h := (active B alt s x.val x.property).2.2.1
  simp only [nextSum,sum,step,pair,turn,h,one_smul,add_assoc,twice,add_zero]

include alt in
theorem meet (x z : Slot B s) : answer B s x z = B x.val z.val := by
  unfold answer
  rw [next_eq B s alt,next_eq B s alt]

-- If a functional vanishes on this affine half, it vanishes everywhere.
variable (nd : ∀ u v, (∀ q, B u q = B v q) → u = v)
include alt nd in
theorem separates : Function.Injective (answer B s) := by
  intro x y same
  have h (z : Slot B s) : B x.val z.val = B y.val z.val := by
    simpa only [meet B s alt] using congrFun same z
  apply Subtype.ext
  apply nd
  intro q
  rcases (by decide +kernel : ∀ t : F, t = 0 ∨ t = 1) (B s q) with hq|hq
  · have p := h ⟨q+x.val,by rw [map_add,hq,x.property,zero_add]⟩
    change B x.val (q+x.val) = B y.val (q+x.val) at p
    rw [map_add,map_add,h x] at p
    exact add_right_cancel p
  · exact h ⟨q,hq⟩

include alt nd in
theorem exact_record {M : Type} (read : Slot B s → M) :
    Recovers read (answer B s) ↔ Function.Injective read := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ e => separates B s alt nd (h _ _ e),
    fun h _ _ e => congrArg _ (h e)⟩

include alt nd in
theorem minimum {M : Type} [Fintype M] [Fintype (Slot B s)] :
    (∃ save : Slot B s → M,
      Recovers (fun x => (sum (pair B s x),save x)) (answer B s)) ↔
       Fintype.card (Slot B s) ≤ Fintype.card M := by
  constructor
  · rintro ⟨save,h⟩
    apply Fintype.card_le_of_injective save
    intro x y e
    apply separates B s alt nd
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp h x y (by simp only [now,e])
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le h
    refine ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr ?_⟩
    intro x y e
    exact congrArg _ (f.injective (congrArg Prod.snd e))

include alt in
theorem opposite (x z : Slot B s) :
    ∃ y : Slot B s, sum (pair B s x) = sum (pair B s y) ∧
      answer B s y z = 1 + answer B s x z := by
  refine ⟨⟨s+x.val, by rw [map_add,alt,zero_add,x.property]⟩,by rw [now,now],?_⟩
  rw [meet B s alt,meet B s alt]
  exact (show B (s+x.val) z.val = 1+B x.val z.val by
    rw [map_add B,LinearMap.add_apply,z.property])

include alt in
theorem fixed_failure (z : Slot B s) :
    ¬ Recovers (fun x => sum (pair B s x)) (fun x => answer B s x z) := by
  intro dec
  obtain ⟨y,e,h⟩ := opposite B s alt z z
  have l := (Obelisk.recovery_iff_constant_on_fibres _ _).mp dec z y e
  change answer B s z z = answer B s y z at l
  rw [h,meet B s alt,alt,add_zero] at l
  exact zero_ne_one l

#print axioms next_eq
#print axioms separates
#print axioms exact_record
#print axioms minimum
#print axioms fixed_failure
end Interior.Encounter

namespace Interior.Encounter
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (s : V) (alt : ∀ v, B v v = 0)
include alt in
theorem blind (x : Slot B s) (a b c d : F) :
    B (a • s + b • x.val) (c • s + d • x.val) = a*d + b*c := by
  have k : B x.val s = 1 := by
    have e := (active B alt s x.val x.property).2.2.1
    rwa [map_add,alt,add_zero] at e
  simp only [map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,
    alt,k,x.property,smul_eq_mul,mul_zero,mul_one,zero_add,add_zero]
  simp [mul_comm,add_comm]

include alt in
theorem one_bit (z : Slot B s) {M : Type} [Fintype M] :
    (∃ save : Slot B s → M, Recovers (fun x => (sum (pair B s x),save x))
      (fun x => answer B s x z)) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨save,dec⟩
    obtain ⟨y,e,h⟩ := opposite B s alt z z
    have ne : save z ≠ save y := by
      intro same
      have l := (Obelisk.recovery_iff_constant_on_fibres _ _).mp dec z y
        (Prod.ext e same)
      change answer B s z z = answer B s y z at l
      rw [h,meet B s alt,alt,add_zero] at l
      exact zero_ne_one l
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card F ≤ Fintype.card M by simpa [F,ZMod.card] using h)
    exact ⟨fun x => f (answer B s x z),(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => f.injective (congrArg Prod.snd e))⟩
#print axioms one_bit
#print axioms blind
end Interior.Encounter
