import TwoSelectors

/-! Joint realizability of return and transport endpoints. No decoder,
axis matching, functional dependence or equality of products is supplied.
A paired experiment concatenates in the same order in the two records. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Joint
set_option maxHeartbeats 14000000
set_option maxRecDepth 10000

abbrev Rel := G → E → Prop
structure System (t : Bool) (J : Rel) : Prop where
  left : ∀ g, ∃ x, J g x
  right : ∀ x, ∃ g, J g x
  join : ∀ {g h x y}, J g x → J h y → J (gmul g h) (prod t x y)

def Single (J : Rel) := ∀ g x y, J g x → J g y → x = y
def flip (t : Bool) (x : E) := prod t 2 x
def neg (g : G) := gmul z g
def inv (t : Bool) (x : E) := prod t (prod t x x) x
def rev (g : G) := gmul (gmul g g) g

theorem unitG : ∀ g, gmul 0 g = g ∧ gmul g 0 = g ∧ gmul (rev g) g = 0 ∧ neg g ≠ g :=
  by decide +kernel
theorem unitE : ∀ t x, prod t 0 x = x ∧ prod t x 0 = x ∧ flip t x ≠ x ∧
    flip t (flip t x) = x ∧ ∀ y, prod t (inv t x) y = 0 ↔ x = y := by decide +kernel

variable {t : Bool} {J : Rel}
theorem reverse (h : System t J) {g x} (p : J g x) : J (rev g) (inv t x) :=
  h.join (h.join p p) p

-- Squaring a noncentral rotation, or commuting a reflection past a
-- suitable partner, extracts the central sign.
theorem hidden (h : System t J) (n : ¬ Single J) : J 0 2 := by
  have key (r : E) (ne : r ≠ 0) (e : J 0 r) : J 0 2 := by
    have casesR : ∀ t r, r ≠ 0 → r = 2 ∨ prod t r r = 2 ∨
        ∃ y, prod t (inv t (prod t r y)) (prod t y r) = 2 := by decide +kernel
    rcases casesR t r ne with rfl|a|⟨y,hy⟩
    · exact e
    · rw [← a]; exact h.join e e
    · obtain ⟨g,p⟩ := h.right y
      have u := h.join e p
      have v := h.join p e
      rw [(unitG g).1] at u
      rw [(unitG g).2.1] at v
      have w := h.join (reverse h u) v
      rwa [(unitG g).2.2.1,hy] at w
  apply Classical.byContradiction; intro no
  apply n; intro g x y p q
  have e := h.join (reverse h p) q
  rw [(unitG g).2.2.1] at e
  exact Classical.byContradiction fun d => no (key _ (fun r =>
    d (((unitE t x).2.2.2.2 y).mp r)) e)

theorem double (h : System t J) (n : ¬ Single J) {g x} (e : J g x) : J g (flip t x) := by
  have r := h.join (hidden h n) e
  rwa [(unitG g).1] at r

theorem both (h : System t J) (n : ¬ Single J) : J z 0 := by
  obtain ⟨x,p⟩ := h.left a
  obtain ⟨y,q⟩ := h.left b
  have e := h.join (reverse h (h.join p q)) (h.join q p)
  rw [show gmul (rev (gmul a b)) (gmul b a) = z by decide] at e
  have comm : ∀ t x y, prod t (inv t (prod t x y)) (prod t y x) = 0 ∨
      prod t (inv t (prod t x y)) (prod t y x) = 2 := by decide +kernel
  rcases comm t x y with r|r <;> rw [r] at e
  · exact e
  · have k := double h n e
    rwa [show flip t 2 = 0 from (by decide : ∀ s, flip s 2 = 0) t] at k

theorem blind (h : System t J) (n : ¬ Single J) {g x} (e : J g x) : J (neg g) x := by
  have r := h.join (both h n) e
  rwa [(unitE t x).1] at r

def Observable (J : Rel) := ∃ u : G → Bool, ∃ v : E → Bool,
  (∀ g x, J g x → u g = v x) ∧ ∃ g, u (neg g) ≠ u g

theorem determined (h : System t J) (p : Observable J) : Single J := by
  obtain ⟨u,v,s,g,d⟩ := p
  obtain ⟨x,e⟩ := h.left g
  exact Classical.byContradiction fun n => d ((s _ _ (blind h n e)).trans (s _ _ e).symm)

#print axioms hidden
#print axioms double
#print axioms both
#print axioms blind
#print axioms determined
end TwistStudy.Memory.Joint
