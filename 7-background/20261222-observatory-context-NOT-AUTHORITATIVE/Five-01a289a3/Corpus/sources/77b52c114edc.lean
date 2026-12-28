import ContactClasses

/-! No specified response values or parity constraint. A response may
have any codomain. We ask what can be changed exclusively at a contact.
The nonconstant case forces every contact to change the response. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation
open Return Joint Privilege Circuit React
variable {m : Machine} {x y z : X} {i j k : Key} {u v d : Path}
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

variable {Y : Type} {f : X → Y} {q : X → Bool}

def Stable (m : Machine) (f : X → Y) :=
  ∀ a y, hit m a y = false → f (step m a y) = f y
def Varies (f : X → Y) := ∃ y z, f y ≠ f z

theorem preserve (s : Stable m f) (w : Path) (a : Quiet m x w) :
    f (act m w x) = f x := by
  induction w with
  | nil => rfl
  | cons i w ih => exact (s i _ a.2).trans (ih a.1)

theorem participation (r : Reuse m x) (s : Stable m f) (v : Varies f) :
    m.Regular := by
  obtain ⟨y,z,d⟩ := v
  refine (necessary r).mp ⟨y,z,?_⟩
  rintro ⟨w,a,rfl⟩
  exact d (preserve s w a).symm

theorem constant_on (p : Counts m q) (s : Stable m f) (e : q y = q z) : f y = f z := by
  obtain ⟨w,a,rfl⟩ := (exactly p _ _).mpr e
  exact (preserve s w a).symm

theorem only_bit (p : Counts m q) (s : Stable m f) (v : Varies f) (y z : X) :
    f y = f z ↔ q y = q z := by
  refine ⟨fun eq => ?_,constant_on p s⟩
  apply Classical.byContradiction
  intro no
  have same (t) : f t = f z := by
    rcases (by decide : ∀ a b c : Bool, a ≠ b → c = a ∨ c = b) _ _ (q t) no with l|l
    · exact (constant_on p s l).trans eq
    · exact constant_on p s l
  obtain ⟨a,b,n⟩ := v
  exact n ((same a).trans (same b).symm)

theorem response (r : Reuse m x) (s : Stable m f) (v : Varies f)
    (y : X) (w : Path) :
    f (act m w y) ≠ f y ↔ trace m y w = true := by
  obtain ⟨q,p⟩ := has_bit r (participation r s v)
  rw [ne_eq,only_bit p s v,integrate p]
  exact (by decide : ∀ a b : Bool, (a ^^ b) ≠ a ↔ b = true) _ _

theorem at_formation (r : Reuse m x) (s : Stable m f) (v : Varies f)
    (a : Key) (y : X) :
    f (step m a y) ≠ f y ↔ hit m a y = true := by
  have h := response r s v y [a]
  simp only [trace,Bool.false_xor] at h
  exact h

theorem realizable (r : Reuse m x) :
    (∃ f : X → Bool, Stable m f ∧ Varies f) ↔ UsesContact m := by
  rw [necessary r]
  constructor
  · rintro ⟨f,s,v⟩; exact participation r s v
  · intro reg
    obtain ⟨q,p⟩ := has_bit r reg
    refine ⟨q,fun a y e => ?_,x,act m [0,1,2] x,?_⟩
    · rw [p,e,Bool.xor_false]
    · rw [(pair_count p x).2]; cases q x <;> decide

-- A contact cannot be hidden by any common continuation applied to the
-- two candidates for the same visible endpoint. No observable of this
-- kind distinguishes the two histories within a repeat pair.
def Future (m : Machine) (f : X → Y) (y z : X) :=
  ∀ w, f (act m w y) = f (act m w z)

theorem zeroth_or_first (r : Reuse m x) (s : Stable m f) (v : Varies f) (y z : X) :
    (f y = f z ∧ ∀ a, f (step m a y) = f (step m a z)) ↔
    y.1 = z.1 ∧ f y = f z := by
  obtain ⟨q,p⟩ := has_bit r (participation r s v)
  have iff (e : f y = f z) (a : Key) : f (step m a y) = f (step m a z) ↔
      Two.chi y.1 (key a) = Two.chi z.1 (key a) := by
    rw [only_bit p s v,p,p,(only_bit p s v _ _).mp e,
      (local_rule _ _ _).1,(local_rule _ _ _).1]
    exact (by decide : ∀ a b c : Bool, (a ^^ b) = (a ^^ c) ↔ b = c) _ _ _
  constructor
  · rintro ⟨e,k⟩
    exact ⟨(by decide +kernel : ∀ u v : V, (∀ a, Two.chi u (key a) = Two.chi v (key a)) →
      u = v) _ _ (fun a => (iff e a).mp (k a)),e⟩
  · exact fun ⟨l,e⟩ => ⟨e,fun a => (iff e a).mpr (by rw [l])⟩

theorem futures (r : Reuse m x) (s : Stable m f) (v : Varies f) (y z : X) :
    Future m f y z ↔ z = y ∨ z = sq m 0 y := by
  obtain ⟨q,p⟩ := has_bit r (participation r s v)
  constructor
  · intro a
    obtain ⟨l,e⟩ := (zeroth_or_first r s v y z).mp ⟨a [],fun b => a [b]⟩
    exact (slots p l.symm).mp ((only_bit p s v _ _).mp e)
  · intro e
    have l : y.1 = z.1 := by
      rcases e with rfl|rfl
      · rfl
      · exact (closedSq _ _ _).symm
    have k := (slots p l.symm).mpr e
    intro w
    rw [only_bit p s v,integrate p,integrate p,k,telescope,telescope,l,first_same _ _ _ _ l]

theorem lasting (r : Reuse m x) (s : Stable m f) (v : Varies f)
    (e : y.1 = z.1) (n : f y ≠ f z) (w : Path) : f (act m w y) ≠ f (act m w z) := by
  obtain ⟨q,p⟩ := has_bit r (participation r s v)
  rw [ne_eq,only_bit p s v,integrate p,integrate p,telescope,telescope,e,first_same _ _ _ _ e]
  exact (by decide : ∀ a b c : Bool, a ≠ b → (a ^^ c) ≠ (b ^^ c)) _ _ _
    (mt (only_bit p s v y z).mpr n)

#print axioms preserve
#print axioms participation
#print axioms constant_on
#print axioms only_bit
#print axioms response
#print axioms at_formation
#print axioms realizable
#print axioms zeroth_or_first
#print axioms futures
#print axioms lasting
end TwistStudy.Memory.React.Formation
