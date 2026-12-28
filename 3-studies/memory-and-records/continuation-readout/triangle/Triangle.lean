import Restriction
open ObeliskV6.Bridges.QuaternionFourClass ObeliskV6.Cited.PointedMorita
open RestrictionAudit
namespace Triangle
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
def vis (g : G) := g.val % 4
def tag (g : G) := vis g + 4 * aa g
def Closed (A : G → Bool) :=
  ∀ a b, A a = true → A b = true → A (gmul a b) = true
def Fits (A : G → Bool) (a b c : G) :=
  A 0 = true ∧ Closed A ∧ A a = true ∧ A b = true ∧ A c = true
def Least (A : G → Bool) (a b c : G) :=
  ∀ U : G → Bool, Fits U a b c → ∀ x, A x = true → U x = true
def graph (u v : Bool) (g : G) : Bool :=
  let p := match vis g with | 0 => false | 1 => u | 2 => v | _ => u ^^ v
  decide (aa g = p.toNat)

theorem graphs : ∀ u v, Closed (graph u v) := by unfold Closed; decide +kernel
theorem neutral : ∀ u v, graph u v 0 = true ∧ graph u v 8 = false := by decide +kernel
theorem compatible : ∀ a b c, vis a = 1 → vis b = 2 → vis c = 3 →
    aa (gmul (gmul a b) c) ≠ 1 →
    ∃ u v, graph u v a = true ∧ graph u v b = true ∧ graph u v c = true := by decide +kernel
theorem toggle : ∀ a b c, vis a = 1 → vis b = 2 → vis c = 3 →
    aa (gmul (gmul a b) c) = 1 → gmul (gmul a b) c = 8 ∨ gmul (gmul a b) c = 12 := by decide +kernel
theorem cover : ∀ t : Fin 8, ∀ z g : G, (z = 8 ∨ z = 12) → vis g = t.val%4 →
    tag g = t.val ∨ tag (gmul z g) = t.val := by decide +kernel

theorem test (A : G → Bool) (a b c : G) (ha : vis a = 1) (hb : vis b = 2) (hc : vis c = 3)
    (fits : Fits A a b c) (least : Least A a b c) :
    ¬ TrivialOn gmul A (half4 om) ↔ aa (gmul (gmul a b) c) = 1 := by
  obtain ⟨h0,cl,h1,h2,h3⟩ := fits
  constructor
  · intro h
    have eq := (Classical.not_not.mp (mt (restriction A h0 cl).mpr h))
    by_cases hz : aa (gmul (gmul a b) c) = 1
    · exact hz
    obtain ⟨u,v,hx,hy,hw⟩ := compatible a b c ha hb hc hz
    have h8 : A 8 = true := by rw [eq]; rfl
    have impossible := least _ ⟨(neutral u v).1,graphs u v,hx,hy,hw⟩ 8 h8
    rw [(neutral u v).2] at impossible
    contradiction
  · intro h
    apply (full_iff A h0 cl).mpr
    intro t
    have lift : ∃ g, A g = true ∧ vis g = t.val%4 := by
      have cases4 : ∀ j : Fin 8, j.val%4 = 0 ∨ j.val%4 = 1 ∨ j.val%4 = 2 ∨ j.val%4 = 3 := by decide
      rcases cases4 t with e|e|e|e
      · exact ⟨0,h0,e.symm⟩
      · exact ⟨a,h1,ha.trans e.symm⟩
      · exact ⟨b,h2,hb.trans e.symm⟩
      · exact ⟨c,h3,hc.trans e.symm⟩
    obtain ⟨g,hg,eg⟩ := lift
    rcases cover t _ g (toggle a b c ha hb hc h) eg with e|e
    · exact ⟨g,hg,e⟩
    · exact ⟨_,cl _ _ (cl _ _ (cl _ _ h1 h2) h3) hg,e⟩

#print axioms test
end Triangle

namespace Triangle
set_option maxHeartbeats 16000000
set_option maxRecDepth 8000
def mismatch (a b c : G) := gmul a b ≠ c ∧ gmul b a ≠ c

theorem comparisons : ∀ a b c : G, vis a = 1 → vis b = 2 → vis c = 3 →
    (aa (gmul (gmul a b) c) = 1 ↔ (gmul a b ≠ c ∧ gmul b a ≠ c)) ∧
    (aa (gmul (gmul a b) c) = 1 ↔ (gmul b c ≠ a ∧ gmul c b ≠ a)) ∧
    (aa (gmul (gmul a b) c) = 1 ↔ (gmul c a ≠ b ∧ gmul a c ≠ b)) := by decide +kernel

theorem internal (A : G → Bool) (a b c : G) (ha : vis a = 1) (hb : vis b = 2) (hc : vis c = 3)
    (fits : Fits A a b c) (least : Least A a b c) :
    ¬ TrivialOn gmul A (half4 om) ↔ mismatch a b c := by
  exact (test A a b c ha hb hc fits least).trans (comparisons a b c ha hb hc).1
theorem collision :
    vis 3 = vis 11 ∧ mismatch 9 10 11 ∧ ¬ mismatch 9 10 3 ∧ ¬ mismatch 9 10 7 ∧
    gmul 9 10 = 3 ∧ gmul 10 9 = 7 := by unfold mismatch; decide +kernel
#print axioms internal
#print axioms comparisons
#print axioms collision
end Triangle
