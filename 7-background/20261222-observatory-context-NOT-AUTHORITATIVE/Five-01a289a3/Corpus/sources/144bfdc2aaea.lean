import HistoryClassification

/-! A record needs all three commands if no execution of any length
omitting one command gives that record. Failure of a single local
test lets us eliminate that letter from every word. -/
namespace TwistStudy.Memory.Privilege
open Joint Return Circuit
variable {m : Machine} {x : X} {i j k : Key}

def Essential (m : Machine) (x : X) :=
  ∃ w, ∀ v, Joint.actual m x v = Joint.actual m x w → ∀ i : Key, i ∈ v

theorem eliminate (un : Uniform m) (h : perm i j k)
    (eq : step m i x = step m j (step m k x)) (w : Path) :
    ∃ v, i ∉ v ∧ Joint.actual m x v = Joint.actual m x w := by
  induction w with
  | nil => exact ⟨[],by simp,rfl⟩
  | cons a w ih =>
    obtain ⟨v,n,e⟩ := ih
    by_cases sameKey : i = a
    · subst a
      refine ⟨j::k::v,by simp [h.1,h.2.1,n],?_⟩
      change step m j (step m k (Joint.actual m x v)) = step m i (Joint.actual m x w)
      rw [e]
      exact (un [i] [j,k] x eq _).symm
    · refine ⟨a::v,by simp [sameKey,n],?_⟩
      exact congrArg (step m a) e

theorem origin_of_essential (r : Reuse m x) (e : Essential m x) (h : perm i j k) :
    Pass m x i j k := by
  obtain ⟨w,need⟩ := e
  apply (decode _ _ _ _).mpr
  constructor
  · intro fail
    obtain ⟨v,n,q⟩ := eliminate (unif r) h fail w
    exact n (need v q i)
  · intro fail
    obtain ⟨v,n,q⟩ := eliminate (unif r) h.swap.turn fail w
    exact n (need v q i)

def sensor (i : Key) : Send := fun j => if i = j then 1 else 0

theorem missing (i : Key) (w : Path) (n : i ∉ w) : away true (sensor i) w = 0 := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    simp only [List.mem_cons,not_or] at n
    rw [away,ih n.2,sensor,ite_eq_right n.1]
    rfl

theorem triangle_needs (ok : m.Test) (x : X) (w : Path)
    (eq : Joint.actual m x w = Joint.actual m x [0,1,2]) (i : Key) : i ∈ w := by
  apply Classical.byContradiction; intro n
  have e := (same m ok x _ _).mp eq
  have k : Two.vis (away true (sensor i) [0,1,2]) = Two.vis (0:E) := by
    rw [← missing i w n,visible_word,visible_word true (sensor i) w,e]
  exact (by decide +kernel : ∀ i, Two.vis (away true (sensor i) [0,1,2]) ≠ Two.vis (0:E)) i k

theorem essential_iff (r : Reuse m x) : Essential m x ↔ m.Test := by
  constructor
  · intro e
    exact test_of_three r (all_of_two r ⟨0,1,2,by unfold perm; decide,
      origin_of_essential r e (by unfold perm; decide),
      origin_of_essential r e (by unfold perm; decide)⟩)
  · exact fun ok => ⟨[0,1,2],triangle_needs ok x⟩

-- A failed direct test is a global redundancy of one generating
-- command. This conclusion permits a different spelling at each word.
theorem redundancy (r : Reuse m x) :
    Lone m x ↔ ∃ i : Key, ∀ w, ∃ v, i ∉ v ∧ Joint.actual m x v = Joint.actual m x w := by
  have remove {i j k} (h : perm i j k) (q : ¬Pass m x i j k) :
      ∀ w, ∃ v, i ∉ v ∧ Joint.actual m x v = Joint.actual m x w := by
    rw [Pass,decode,Origin] at q
    by_cases e : step m i x = step m j (step m k x)
    · exact eliminate (unif r) h e
    · exact eliminate (unif r) h.swap.turn (Classical.byContradiction (fun z => q ⟨e,z⟩))
  constructor
  · rintro (⟨_,q,_⟩|⟨q,_,_⟩|⟨q,_,_⟩)
    · exact ⟨1,remove (j := 0) (k := 2) (by unfold perm; decide) q⟩
    · exact ⟨0,remove (j := 1) (k := 2) (by unfold perm; decide) q⟩
    · exact ⟨0,remove (j := 1) (k := 2) (by unfold perm; decide) q⟩
  · rintro ⟨i,h⟩
    apply (classification r).2.2.mpr
    obtain ⟨v,n,e⟩ := h [0,1,2]
    exact fun ok => n (triangle_needs ok x v e i)

#print axioms eliminate
#print axioms triangle_needs
#print axioms essential_iff
#print axioms redundancy
end TwistStudy.Memory.Privilege
