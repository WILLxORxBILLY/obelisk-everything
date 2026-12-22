import Continuation
set_option autoImplicit false
noncomputable section
namespace Interior.Adequacy
open Interior.Encounter Interior.Mutual Interior.Value Interior.Continuation
variable {X M : Type}
def correct (h : X × X) : Prop := h.1 = h.2

-- All forecast/outcome pairs admitted. The outcome arrives after saving.
theorem before_iff (save : X → M) :
    Recovers (fun h : X × X => (save h.1,h.2)) correct ↔ Function.Injective save := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y e
    have d := h (x,y) (y,y) (Prod.ext e rfl)
    exact Eq.mpr d (show correct (y,y) from rfl)
  · intro h p q e
    exact congrArg correct (Prod.ext (h (congrArg Prod.fst e)) (congrArg (fun t : M × X => t.2) e))

theorem before_min [Fintype X] [Fintype M] :
    (∃ save : X → M, Recovers (fun h : X × X => (save h.1,h.2)) correct) ↔
      Fintype.card X ≤ Fintype.card M := by
  constructor
  · rintro ⟨save,h⟩
    exact Fintype.card_le_of_injective save ((before_iff save).mp h)
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le h
    exact ⟨f,(before_iff _).mpr f.injective⟩

theorem after_min [Fintype M] [DecidableEq X] (x y : X) (ne : x ≠ y) :
    (∃ save : X × X → M, Recovers save correct) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨save,h⟩
    have n : save (x,x) ≠ save (x,y) := by
      intro e
      have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ e
      exact ne (Eq.mp k (show correct (x,x) from rfl))
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,n⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card Bool ≤ Fintype.card M by simpa using h)
    refine ⟨fun p => f (decide (p.1 = p.2)),(Obelisk.recovery_iff_constant_on_fibres _ _).mpr ?_⟩
    intro p q e
    have k := f.injective e
    exact propext (by simpa [correct] using congrArg (fun b : Bool => b = true) k)

-- A one-bit verdict can also be consumed by a decision, with no later log.
theorem no_log (x y : X) (ne : x ≠ y) : ¬ Recovers (fun _ : X × X => ()) correct := by
  intro h
  have k := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h (x,x) (x,y) rfl
  exact ne (Eq.mp k (show correct (x,x) from rfl))

variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (s : V) (alt : ∀ v, B v v = 0)
def wire (x : Slot B s) (e : F) := x.val + e • s

include alt in
theorem compare_wire (x : Slot B s) (p a : F) :
    B (wire B s x p) (wire B s x a) = p+a := by
  have h := blind B s alt x p 1 a 1
  simpa only [wire,one_smul,mul_one,one_mul,add_comm] using h

include alt in
theorem compare_ok (x : Slot B s) (p a : F) :
    B (wire B s x p) (wire B s x a) = 0 ↔ p=a := by
  rw [compare_wire B s alt]
  exact (by decide +kernel : ∀ i j : F, i+j=0 ↔ i=j) p a

-- Three possible two-test transcripts.
def code (e : Option F) : F × F :=
  match e with
  | none => (1,1)
  | some b => (1+b,b)

theorem code_inj : Function.Injective code := by
  intro x y
  exact (by decide +kernel : ∀ i j : Option F, code i = code j → i=j) x y

include alt in
theorem native (x z : Slot B s) (c : Bool) :
    trace B s alt x z c = code (if c then some (B x.val z.val) else none) := by
  rw [report B s alt]
  cases c <;> rfl

theorem three [Fintype M] :
    (∃ save : Option F → M, Recovers
      (fun h : Option F × Option F => (save h.1,h.2)) correct) ↔
      3 ≤ Fintype.card M := by
  rw [before_min,Fintype.card_option,show Fintype.card F = 2 by decide]

-- The forecast for closing is correct for every context, yet the rank
-- from the counterfactual live response still cannot be recovered.
include alt in
theorem closure (x : Slot B s) :
    (∀ w : World B s, trace B s alt w.1 w.2 false = code none) ∧
    ¬ replay B s alt judge (fun _ => false) := by
  refine ⟨?_,(counterexample B s alt x).2⟩
  intro w
  exact native B s alt w.1 w.2 false

#print axioms before_iff
#print axioms before_min
#print axioms after_min
#print axioms no_log
#print axioms compare_ok
#print axioms code_inj
#print axioms three
#print axioms closure
end Interior.Adequacy

namespace Interior.Adequacy
-- Realized outcome may restrict which predictions were possible.
variable {X M : Type} (possible : X → X → Prop)
abbrev History := {p : X × X // possible p.1 p.2}
theorem restricted (save : X → M) :
    Recovers (fun h : History possible => (save h.val.1,h.val.2))
      (fun h => correct h.val) ↔
    ∀ p q a, possible p a → possible q a → save p = save q → (p = a ↔ q = a) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h p q a l r e
    exact Iff.of_eq (h ⟨(p,a),l⟩ ⟨(q,a),r⟩ (Prod.ext e rfl))
  · rintro h ⟨⟨p,a⟩,hp⟩ ⟨⟨q,b⟩,hq⟩ e
    change (save p,a) = (save q,b) at e
    obtain ⟨k,rfl⟩ := Prod.mk.inj e
    exact propext (h p q a hp hq k)

-- Even with both input values available, checking that a comparison ran
-- needs a surviving distinction between running and skipping it.
theorem ran [Fintype M] [Nonempty X] :
    (∃ save : (X × X) × Bool → M, Recovers
       (fun h => (h.1,save h)) Prod.snd) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨save,dec⟩
    obtain ⟨x⟩ := ‹Nonempty X›
    have ne : save ((x,x),true) ≠ save ((x,x),false) := by
      intro e
      exact (by decide : true ≠ false) ((Obelisk.recovery_iff_constant_on_fibres _ _).mp dec
        ((x,x),true) ((x,x),false) (Prod.ext rfl e))
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card Bool ≤ Fintype.card M by simpa using h)
    exact ⟨fun p => f p.2,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => f.injective (congrArg Prod.snd e))⟩
#print axioms restricted
#print axioms ran
end Interior.Adequacy
