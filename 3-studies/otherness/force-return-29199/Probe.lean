import Obelisk
set_option autoImplicit false
namespace SelfReturn
variable {A Q X R : Type}
def MaximalCoverage (s : A → Q → Prop) (a : A) : Prop :=
  ∀ b q, s b q → s a q

def Preserves (s : A → Q → Prop) (a : A) : Prop :=
  ∀ p : (Q → Prop) → Prop,
  (∀ u v : Q → Prop, (∀ q, u q → v q) → p u → p v) →
  ∀ b, p (s b) → p (s a)

theorem all_tests (s : A → Q → Prop) (a : A) :
    Preserves s a ↔ MaximalCoverage s a := by
  constructor
  · intro h b q hb
    exact h (fun u => u q) (fun _ _ h' => h' q) b hb
  · intro h p mono b
    exact mono (s b) (s a) (h b)

theorem unique_iff (ok : A → Prop) (a : A) :
    ((∃ b, ok b) ∧ ∀ b, ok b → b = a) ↔
    ok a ∧ ¬ ∃ b, ok b ∧ b ≠ a := by
  constructor
  · rintro ⟨⟨b,hb⟩,h⟩
    exact ⟨h b hb ▸ hb,fun ⟨c,hc,ne⟩ => ne (h c hc)⟩
  · rintro ⟨ha,h⟩
    exact ⟨⟨a,ha⟩,fun b hb => Classical.byContradiction fun ne => h ⟨b,hb,ne⟩⟩

theorem ambiguous (b : X → R) (q : X → Bool)
    (x y : X) (e : b x = b y) (d : q x ≠ q y) :
    ¬ ∃ f : {r // ∃ z, b z = r} → Bool, ∀ z, f ⟨b z,z,rfl⟩ = q z :=
  fun h => d ((Obelisk.recovery_iff_constant_on_fibres b q).mp h x y e)

theorem self_closure (step : (X → Prop) → (X → Prop))
    (seeds closed tail : X → Prop)
    (least : ∀ z : X → Prop, (∀ x, seeds x → z x) → (∀ x, step z x → z x) →
       ∀ x, closed x → z x)
    (base : ∀ x, seeds x → closed x)
    (fixed : ∀ x, step tail x → tail x)
    (inside : ∀ x, tail x → closed x) :
    (∀ x, seeds x → tail x) ↔ (∀ x, tail x ↔ closed x) := by
  constructor
  · exact fun h x => ⟨inside x,least tail h fixed x⟩
  · exact fun h x hx => (h x).mpr (base x hx)
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms all_tests
#print axioms unique_iff
#print axioms ambiguous
#print axioms self_closure
end SelfReturn

namespace SelfReturn
variable {A Q : Type}
def Must (s : A → Q → Prop) (a : A) : Prop :=
  (∃ b, Preserves s b) ∧ ∀ b, Preserves s b → b = a
def Forbidden (s : A → Q → Prop) (a : A) : Prop :=
  (∃ b, Preserves s b) ∧ ¬ Preserves s a

theorem must_iff (s : A → Q → Prop) (a : A) :
    Must s a ↔ MaximalCoverage s a ∧
      ∀ b, b ≠ a → ∃ q, s a q ∧ ¬ s b q := by
  classical
  constructor
  · intro h
    obtain ⟨ha,hn⟩ := (unique_iff (Preserves s) a).mp h
    have cov := (all_tests s a).mp ha
    refine ⟨cov, ?_⟩
    intro b ne
    apply Classical.byContradiction
    intro fail
    apply hn
    refine ⟨b, (all_tests s b).mpr ?_, ne⟩
    intro c q hc
    exact Classical.byContradiction fun no => fail ⟨q, cov c q hc, no⟩
  · rintro ⟨ha,h⟩
    refine ⟨⟨a,(all_tests s a).mpr ha⟩, ?_⟩
    intro b hb
    apply Classical.byContradiction
    intro ne
    obtain ⟨q,yes,no⟩ := h b ne
    exact no ((all_tests s b).mp hb a q yes)

theorem forbidden_iff (s : A → Q → Prop) (a : A) :
    Forbidden s a ↔ (∃ b, MaximalCoverage s b) ∧
      ∃ c q, s c q ∧ ¬ s a q := by
  classical
  constructor
  · rintro ⟨⟨b,hb⟩,h⟩
    refine ⟨⟨b,(all_tests s b).mp hb⟩, ?_⟩
    apply Classical.byContradiction
    intro fail
    apply h
    apply (all_tests s a).mpr
    intro c q hc
    exact Classical.byContradiction fun no => fail ⟨c,q,hc,no⟩
  · rintro ⟨⟨b,hb⟩,c,q,yes,no⟩
    exact ⟨⟨b,(all_tests s b).mpr hb⟩,fun ha => no ((all_tests s a).mp ha c q yes)⟩
#print axioms must_iff
#print axioms forbidden_iff
end SelfReturn
