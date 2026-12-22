import JointRelation

/-! Derive the endpoint map and determine its entire ambiguity. The
unmarked central C2 coordinate may contribute the quaternion sign. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Joint
open Return
set_option maxHeartbeats 12000000
set_option maxRecDepth 8000
variable {t : Bool} {J : Rel}

def sec (x : E) : G := ⟨(toQ x).val,by omega⟩
def project (k : Bool) (g : G) : E :=
  if k && (aa g == 1) then H (index g) 2 else index g

theorem section_law :
    (∀ x y, sec (H x y) = gmul (sec x) (sec y)) ∧
    (∀ k x, project k (sec x) = x) ∧ sec 0 = 0 ∧ sec 2 = z ∧
    (∀ g, g = gmul (sec (index g)) (if aa g = 1 then tt else 0)) ∧
    (∀ k g h, project k (gmul g h) = H (project k g) (project k h)) := by decide +kernel

def Onto (t : Bool) (f : G → E) :=
  (∀ g h, f (gmul g h) = prod t (f g) (f h)) ∧ ∀ x, ∃ g, f g = x

theorem graph (h : System t J) (p : Single J) :
    ∃ f, Onto t f ∧ ∀ g x, J g x ↔ f g = x := by
  let f := fun g => Classical.choose (h.left g)
  have ok (g) : J g (f g) := Classical.choose_spec (h.left g)
  refine ⟨f,⟨fun g k => p _ _ _ (ok _) (h.join (ok g) (ok k)),?_⟩,?_⟩
  · intro x
    obtain ⟨g,e⟩ := h.right x
    exact ⟨g,p _ _ _ (ok _) e⟩
  · intro g x
    exact ⟨fun e => p _ _ _ (ok _) e, fun e => e ▸ ok g⟩

theorem forced {f : G → E} (h : Onto t f) :
    f 0 = 0 ∧ f z = 2 ∧ t = true := by
  have zero : f 0 = 0 :=
    (by decide : ∀ t x, x = prod t x x → x = 0) t _ (h.1 0 0)
  obtain ⟨g,hg⟩ := h.2 1
  have sq : ∀ u, gmul u u = 0 ∨ gmul u u = z := by decide
  have two := h.1 g g
  rw [hg,show prod t 1 1 = 2 from (by decide : ∀ s, prod s 1 1 = 2) t] at two
  have sign : f z = 2 := by
    rcases sq g with r|r <;> rw [r] at two
    · rw [zero] at two; contradiction
    · exact two
  refine ⟨zero,sign,?_⟩
  cases t
  · obtain ⟨u,hu⟩ := h.2 4
    have eq := h.1 u u
    rw [hu] at eq
    rcases sq u with r|r
    · have central : ∀ x y, gmul x x = 0 → gmul x y = gmul y x := by decide +kernel
      have bad := congrArg f (central u g r)
      rw [h.1,h.1,hu,hg] at bad
      exact False.elim ((by decide : D 4 1 ≠ D 1 4) bad)
    · rw [r,sign] at eq; contradiction
  · rfl

def Iso (t : Bool) (p : E → E) :=
  (∀ x y, p (H x y) = prod t (p x) (p y)) ∧
  (∀ x y, p x = p y → x = y) ∧ (∀ y, ∃ x, p x = y)

def Shared (t : Bool) (J : Rel) := ∃ k p, Iso t p ∧ ∀ g x, J g x ↔ p (project k g) = x

theorem normal_form {f : G → E} (h : Onto t f) :
    ∃ k, Iso t (fun x => f (sec x)) ∧ ∀ g, f (sec (project k g)) = f g := by
  obtain ⟨hz,hs,rfl⟩ := forced h
  have kt : f tt = 0 ∨ f tt = 2 := by
    have e := h.1 tt tt
    rw [show gmul tt tt = 0 by decide,hz] at e
    exact (by decide : ∀ a, 0 = H a a → a = 0 ∨ a = 2) _ e
  let k := f tt == 2
  have eq (g) : f (sec (project k g)) = f g := by
    have decomp := congrArg f (section_law.2.2.2.2.1 g)
    rw [h.1] at decomp
    unfold project k
    split
    · rename_i p
      simp at p
      rw [section_law.1,h.1,section_law.2.2.2.1,hs]
      simpa [p.2,p.1,H] using decomp.symm
    · rename_i p
      have e : f (if aa g = 1 then tt else 0) = 0 := by
        split <;> simp_all
      rw [e,(unitE true _).2.1] at decomp
      exact decomp.symm
  refine ⟨k,⟨fun x y => by simp only [section_law.1,h.1],?_,?_⟩,eq⟩
  · intro x y e
    change f (sec x) = f (sec y) at e
    have test (w : E) (p : f (sec w) = 0) : w = 0 := by
      by_cases d : w = 0
      · exact d
      have q := congrArg f (section_law.1 w w)
      rw [h.1,p] at q
      have law : ∀ v, v ≠ 0 → v = 2 ∨ H v v = 2 := by decide
      rcases law w d with rfl|r
      · rw [section_law.2.2.2.1,hs] at p; contradiction
      · rw [r,section_law.2.2.2.1,hs] at q; contradiction
    apply ((unitE true x).2.2.2.2 y).mp
    apply test
    rw [section_law.1,h.1,← e,← h.1,← section_law.1,
      H,((unitE true x).2.2.2.2 x).mpr rfl,section_law.2.2.1,hz]
  · intro y
    obtain ⟨g,hg⟩ := h.2 y
    exact ⟨project k g,(eq g).trans hg⟩

theorem shared_iff (h : System t J) : Shared t J ↔ Single J := by
  constructor
  · rintro ⟨k,p,_,e⟩ g x y a b
    exact ((e _ _).mp a).symm.trans ((e _ _).mp b)
  · intro s
    obtain ⟨f,hf,e⟩ := graph h s
    obtain ⟨k,iso,eq⟩ := normal_form hf
    exact ⟨k,_,iso,fun g x => by rw [e,eq]⟩

#print axioms graph
#print axioms forced
#print axioms normal_form
#print axioms shared_iff
end TwistStudy.Memory.Joint
