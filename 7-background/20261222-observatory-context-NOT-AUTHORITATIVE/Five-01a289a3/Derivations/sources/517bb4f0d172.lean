import Obelisk
import Obelisk.Readings.Continuations

namespace JointCuts

/-- If the product is recoverable from visible bits, a joint pair cannot fill
    even one fibre. Signs are encoded as bits, with product encoded by XOR. -/
theorem pair_exclusion {X Y : Type} (read : X → Y) (a b : X → Bool)
    (predict : ∀ x y, read x = read y → (a x ^^ b x) = (a y ^^ b y))
    (v : Y) : ¬ ∀ i j : Bool, ∃ x, read x = v ∧ a x = i ∧ b x = j := by
  intro fill
  obtain ⟨x,hx,hxa,hxb⟩ := fill false false
  obtain ⟨y,hy,hya,hyb⟩ := fill false true
  have h := predict x y (hx.trans hy.symm)
  rw [hxa, hxb, hya, hyb] at h
  exact Bool.false_ne_true h

theorem product_decoder {X Y : Type} (read : X → Y) (a b : X → Bool)
    (predict : ∀ x y, read x = read y → (a x ^^ b x) = (a y ^^ b y)) :
    ∃ d : {v // ∃ x, read x = v} → Bool, ∀ x, d ⟨read x,x,rfl⟩ = (a x ^^ b x) :=
  (Obelisk.recovery_iff_constant_on_fibres read (fun x => a x ^^ b x)).mpr predict

open ObeliskSearch
/-- Each private cut is a probe rejecting only its own candidate. -/
theorem exact_future {I P : Type} (E : I → P → Prop) (w : I → P)
    (uniqueHit : ∀ i j, E i (w j) ↔ i = j) (s t : P → Prop) :
    SameFuture E s t ↔ ∀ i, Hit (E i) s ↔ Hit (E i) t := by
  apply memory_iff
  intro i j h
  exact ⟨w j, (uniqueHit j j).mpr rfl, fun he => h ((uniqueHit i j).mp he)⟩

theorem all_profiles {I P : Type} (E : I → P → Prop) (w : I → P)
    (uniqueHit : ∀ i j, E i (w j) ↔ i = j) (u : I → Prop) :
    ∃ s, ∀ i, Hit (E i) s ↔ u i := by
  refine ⟨fun p => ∃ j, u j ∧ w j = p, fun i => ⟨?_, ?_⟩⟩
  · rintro ⟨_,hi,j,hj,rfl⟩
    exact ((uniqueHit i j).mp hi).symm ▸ hj
  · intro h
    exact ⟨w i,(uniqueHit i i).mpr rfl,i,h,rfl⟩

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms pair_exclusion
#print axioms product_decoder
#print axioms exact_future
#print axioms all_profiles
end JointCuts
