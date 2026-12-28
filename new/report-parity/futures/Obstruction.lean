import Hidden
import Signs
import Conjugacy

/-!
A local output twist leaves a visible invariant even if the alphabet
and the states are renamed independently. An actor has a two-cycle
precisely when its gap is incident with the edited gap.
-/
set_option autoImplicit false
namespace Obstruction
open Turns Conjugacy

abbrev twist (r : G) := Hidden.change Signs.base r

def Short (c : Table) (a : X) : Prop :=
  ∃ x, Active x a ∧ R c a (R c a x) = x

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 50000 in
private theorem toggles : ∀ g a : G, B g a = true →
    (Signs.base g a ^^ Signs.base (T a g) a) = true := by decide +kernel

theorem square_iff (r : G) (a x : X) (active : Active x a) :
    R (twist r) a (R (twist r) a x) = x ↔
      (decide (T a.2 x.2 = r) ^^ decide (x.2 = r)) = true := by
  have e := toggles x.2 a.2 active
  have eq : R (twist r) a (R (twist r) a x) = x ↔
      (R (twist r) a (R (twist r) a x)).1 = x.1 :=
    ⟨fun h => congrArg Prod.fst h,fun h => Prod.ext h (invol _ _)⟩
  rw [eq]
  unfold Active at active
  simp only [R,offset,peer,active,↓reduceIte,twist,Hidden.change,invol]
  exact (show ∀ u p s t i j : Bool, (s ^^ t) = true →
    ((u ^^ (p ^^ (s ^^ i)) ^^ (p ^^ (t ^^ j))) = u ↔ (i ^^ j) = true)
    by decide) _ _ _ _ _ _ e

theorem short_iff (r : G) (a : X) : Short (twist r) a ↔ B r a.2 = true := by
  constructor
  · rintro ⟨x,h,eq⟩
    have hit := (square_iff r a x h).mp eq
    by_cases he : T a.2 x.2 = r
    · rw [← he,peer]
      exact h
    · have ex : x.2 = r := by simpa [he] using hit
      rw [← ex]
      exact h
  · intro h
    have ne : T a.2 r ≠ r := fun e => Bool.noConfusion (h.symm.trans ((move r a.2).mp e))
    refine ⟨(false,r),h,(square_iff r a (false,r) h).mpr ?_⟩
    simp [ne]

variable {c d : Table} {F H : X → X}

theorem short_invariant (fi : Function.Injective F) (fs : Function.Surjective F)
    (h : Intertwines c d F H) (a : X) : Short d (H a) ↔ Short c a := by
  constructor
  · rintro ⟨z,active,ret⟩
    obtain ⟨x,rfl⟩ := fs z
    refine ⟨x,(incidence fi h x a).symm.trans active,fi ?_⟩
    rw [h,h]
    exact ret
  · rintro ⟨x,active,ret⟩
    refine ⟨F x,(incidence fi h x a).trans active,?_⟩
    rw [← h,← h,ret]

/-- Every conjugacy of twists carries the edited gap to the edited gap. -/
theorem marked {r s : G} (fi : Function.Injective F) (fs : Function.Surjective F)
    (hs : Function.Surjective H) (h : Intertwines (twist r) (twist s) F H)
    (x : X) (hx : x.2 = r) : (F x).2 = s ∧ (H x).2 = s := by
  have test (a : X) : B s (H a).2 = B r a.2 := by
    have e := short_invariant fi fs h a
    rw [short_iff,short_iff] at e
    exact (show ∀ u v : Bool, (u = true ↔ v = true) → u = v by decide) _ _ e
  have left : (F x).2 = s := by
    apply Classical.byContradiction
    intro ne
    obtain ⟨g,e,f⟩ := separate _ _ ne
    obtain ⟨a,ha⟩ := hs (false,g)
    have q := incidence fi h x a
    rw [hx,← test a,ha] at q
    exact Bool.noConfusion (e.symm.trans (q.trans f))
  exact ⟨left,(same_gap fi hs h x).symm.trans left⟩

/-- Even allowing two renamings, the symmetries do not act transitively
on the gaps. This concerns symmetries, not reachability by words. -/
theorem not_transitive (r : G) :
    ¬ (∀ g k : G, ∃ F H : X → X, Function.Injective F ∧ Function.Surjective F ∧
      Function.Surjective H ∧ Intertwines (twist r) (twist r) F H ∧ (F (false,g)).2 = k) := by
  intro trans
  obtain ⟨k,hk,_⟩ := common r r
  obtain ⟨F,H,fi,fs,hs,h,e⟩ := trans r k
  have eq := e.symm.trans (marked fi fs hs h (false,r) rfl).1
  rw [eq,self] at hk
  contradiction

#print axioms square_iff
#print axioms short_iff
#print axioms short_invariant
#print axioms marked
#print axioms not_transitive

end Obstruction
