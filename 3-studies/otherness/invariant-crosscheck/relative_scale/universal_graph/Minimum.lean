import Equations

namespace Blind
open Obelisk.One PortPairs PortChoice Anonymous Classical
noncomputable section
variable {V : Type} {G R : Graph V}
def Certifies (G R : Graph V) (T : V → V ≃ V) :=
  ∀ x, pinned G x (T x) ∧ T x ≠ Equiv.refl V ∧ rename R (T x) = R

theorem canonical_turns (r : Represents G R) :
    ∃! T, Certifies G R T := by
  obtain ⟨_,_,h,m,n,e,g,i⟩ := r
  let _ := n
  refine ⟨conj e (turn h),?_,?_⟩
  · intro x
    obtain ⟨p,d⟩ := canonical_pin h m e g x
    refine ⟨p,d,?_⟩
    funext a b
    apply propext
    rw [rename,i,i,one,one,shared h m,shared h m]
    simp only [conj,Equiv.trans_apply,Equiv.apply_symm_apply,ne_eq,(turn h _).injective.eq_iff]
    apply and_congr_left'
    constructor
    · rintro ⟨p,ap,bp⟩
      have t := image_fix h (e x) _ ap
      have u := image_fix h (e x) _ bp
      rw [turn_twice h (e x) (e a)] at t
      rw [turn_twice h (e x) (e b)] at u
      exact ⟨_,t,u⟩
    · rintro ⟨p,ap,bp⟩
      exact ⟨_,image_fix h (e x) _ ap,image_fix h (e x) _ bp⟩
  intro T ht
  exact funext (fun x => only_turn h m e g i (ht x).1 (ht x).2.1 (ht x).2.2)

theorem reads_turns {T : V → V ≃ V} (r : Represents G R) (c : Certifies G R T) :
    read G T = R := by
  obtain ⟨_,_,h,m,n,e,g,i⟩ := r
  let _ := n
  have eq : T = conj e (turn h) := funext
    (fun x => only_turn h m e g i (c x).1 (c x).2.1 (c x).2.2)
  funext x y
  rw [eq]
  exact propext ((read_exact h m e g x y).trans (i x y).symm)

def turns (w : World V) := choose (canonical_turns w.property).exists
theorem valid (w : World V) : Certifies (graph w) (answer w) (turns w) :=
  choose_spec (canonical_turns w.property).exists

theorem lossless (w z : World V) (g : graph w = graph z) :
    answer w = answer z ↔ turns w = turns z := by
  constructor
  · intro eq
    have hz := valid z
    rw [← g,← eq] at hz
    exact (canonical_turns w.property).unique (valid w) hz
  · intro eq
    have a : read (graph w) (turns w) = answer w := reads_turns w.property (valid w)
    rw [g,eq] at a
    exact a.symm.trans (reads_turns z.property (valid z))

theorem least {A : Type} (tag : World V → A) :
    (∃ d : {g // ∃ w, (graph w,tag w) = g} → Graph V,
      ∀ w, d ⟨(graph w,tag w),w,rfl⟩ = answer w) ↔
    ∀ w z, graph w = graph z → tag w = tag z → turns w = turns z := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun w => (graph w,tag w)) answer]
  exact ⟨fun f w z g t => (lossless w z g).mp (f _ _ (Prod.ext g t)),
    fun f w z h => (lossless w z (Prod.mk.inj h).1).mpr
      (f w z (Prod.mk.inj h).1 (Prod.mk.inj h).2)⟩

theorem attaining :
    ∃ d : {g // ∃ w : World V, (graph w,turns w) = g} → Graph V,
      ∀ w, d ⟨(graph w,turns w),w,rfl⟩ = answer w := by
  rw [least]
  exact fun _ _ _ h => h

theorem one_bit (G : Graph V) (x y : V) :
    ∃ d : {g // ∃ w : Answers G, (rec G w,decide (w.val x y)) = g} → Bool,
      ∀ w, d ⟨(rec G w,decide (w.val x y)),w,rfl⟩ = decide (w.val x y) := by
  rw [exact_question]
  intro a b h
  simpa only [decide_eq_decide] using h
end
end Blind
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms Blind.canonical_turns
#print axioms Blind.reads_turns
#print axioms Blind.valid
#print axioms Blind.lossless
#print axioms Blind.least
#print axioms Blind.attaining
#print axioms Blind.one_bit
