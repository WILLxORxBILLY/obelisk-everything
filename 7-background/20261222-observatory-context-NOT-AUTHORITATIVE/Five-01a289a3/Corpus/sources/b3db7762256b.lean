import BoundaryRepeat

/-! The three direct-versus-composed questions in the existing
sixteen-state machine. Reuse means the reading can be used to compose
independently recorded words. We derive preparation independence. -/
namespace TwistStudy.Memory.Privilege
set_option synthInstance.maxSize 4096
open Return Joint Circuit
variable {m : Machine}

def step (m : Machine) (i : Key) : Move := fun x => Joint.actual m x [i]
def Origin (A B C : Move) (x : X) := A x ≠ B (C x) ∧ A x ≠ C (B x)
def trial (A B C : Move) (x : X) (j : Key) :=
  if j = 0 then A x else if j = 1 then B (C x) else C (B x)
def direct (i : Key) := decide (i = 0)

theorem decode (A B C : Move) (x : X) :
    Reads (trial A B C x) direct ↔ Origin A B C x := by
  rw [fibres]
  constructor
  · intro h
    exact ⟨fun e => (by decide : direct 0 ≠ direct 1) (h 0 1 e),
      fun e => (by decide : direct 0 ≠ direct 2) (h 0 2 e)⟩
  · intro h i j
    have cases3 : ∀ i : Key, i = 0 ∨ i = 1 ∨ i = 2 := by decide
    rcases cases3 i with rfl|rfl|rfl <;> rcases cases3 j with rfl|rfl|rfl <;>
      simp [direct,trial] <;> unfold Origin at h <;> grind

def Reuse (m : Machine) (x : X) := Reads
  (fun p : Path × Path => (Joint.actual m x p.1,Joint.actual m x p.2))
  (fun p => Joint.actual m x (p.1 ++ p.2))

def Uniform (m : Machine) := ∀ u v y, Joint.actual m y u = Joint.actual m y v →
  ∀ z, Joint.actual m z u = Joint.actual m z v

theorem reusable (h : Uniform m) (x : X) : Reuse m x := by
  rw [Reuse,fibres]
  rintro ⟨u,v⟩ ⟨w,r⟩ p
  obtain ⟨l,k⟩ := Prod.mk.inj p
  simp only [Auxiliary.at_append]
  rw [show Joint.actual m x v = Joint.actual m x r from k]
  exact h u w x l _

theorem uniform (x : X) (h : Reuse m x) (reach : ∀ y, ∃ w, Joint.actual m x w = y) :
    Uniform m := by
  have shift (u v : Path) (e : Joint.actual m x u = Joint.actual m x v) (y : X) :
      Joint.actual m y u = Joint.actual m y v := by
    obtain ⟨w,rfl⟩ := reach y
    rw [← Auxiliary.at_append,← Auxiliary.at_append]
    exact (fibres _ _).mp h (u,w) (v,w) (congrArg (fun z => (z,Joint.actual m x w)) e)
  have onto (w : Path) (y : X) : ∃ q, Joint.actual m q w = y := by
    induction w generalizing y with
    | nil => exact ⟨y,rfl⟩
    | cons i w ih =>
      have sur : ∀ y, ∃ z, step m i z = y := by
        rcases (by decide : ∀ j : Key, j = 0 ∨ j = 1 ∨ j = 2) i with rfl|rfl|rfl
        · exact m.p.2.2
        · exact m.q.2.2
        · exact m.r.2.2
      obtain ⟨z,rfl⟩ := sur y
      obtain ⟨r,rfl⟩ := ih z
      exact ⟨r,rfl⟩
  intro u v y e z
  obtain ⟨w,rfl⟩ := reach y
  obtain ⟨q,rfl⟩ := onto w z
  rw [← Auxiliary.at_append,← Auxiliary.at_append] at e ⊢
  exact shift _ _ e q

def perm (i j k : Key) := i ≠ j ∧ i ≠ k ∧ j ≠ k

theorem six {i j k : Key} (h : perm i j k) :
    (i = 0 ∧ j = 1 ∧ k = 2) ∨ (i = 1 ∧ j = 2 ∧ k = 0) ∨
    (i = 2 ∧ j = 0 ∧ k = 1) ∨ (i = 1 ∧ j = 0 ∧ k = 2) ∨
    (i = 2 ∧ j = 1 ∧ k = 0) ∨ (i = 0 ∧ j = 2 ∧ k = 1) := by
  generalize i = a, j = b, k = c at h ⊢; revert a b c; unfold perm; decide

def Inj (A : Move) := ∀ x y, A x = A y → x = y
theorem inj (m : Machine) (i : Key) : Inj (step m i) :=
  Auxiliary.Back.injective_word m [i]

theorem order (m : Machine) {i j k : Key} (h : perm i j k) (x : X) :
    step m i (step m j x) ≠ step m j (step m i x) := by
  rcases six h with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩
  · exact m.order x
  · exact m.qr x
  · exact Ne.symm (m.pr x)
  · exact Ne.symm (m.order x)
  · exact Ne.symm (m.qr x)
  · exact m.pr x

theorem square (m : Machine) (i : Key) (x : X) : step m i (step m i x) ≠ x := by
  rcases (by decide : ∀ j : Key, j = 0 ∨ j = 1 ∨ j = 2) i with rfl|rfl|rfl
  · exact (m.repeats x).1
  · exact (m.repeats x).2.1
  · exact (m.repeats x).2.2

theorem triangle (m : Machine) {i j k : Key} (h : perm i j k) (x : X) :
    step m i (step m j (step m k x)) ≠ x := by
  rcases six h with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩
  · exact (m.persists x).1
  · exact fun e => (m.persists (m.P x)).1 (congrArg m.P e)
  · exact (m.persists x).2.2.2
  · exact (m.persists x).2.1
  · exact (m.persists x).2.2.1
  · exact fun e => (m.persists (m.Q x)).2.1 (congrArg m.Q e)

theorem closedSq (m : Machine) (i : Key) (x : X) : (step m i (step m i x)).1 = x.1 := by
  rcases (by decide : ∀ j : Key, j = 0 ∨ j = 1 ∨ j = 2) i with rfl|rfl|rfl
  · exact (m.home x).1
  · exact (m.home x).2.1
  · exact (m.home x).2.2.1

theorem closedTri (m : Machine) {i j k : Key} (h : perm i j k) (x : X) :
    (step m i (step m j (step m k x))).1 = x.1 := by
  rcases six h with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩ <;>
    simp [step,Joint.actual,m.p.1,m.q.1,m.r.1] <;> generalize x.1 = v <;> revert v <;> decide

#print axioms decode
#print axioms reusable
#print axioms uniform
#print axioms triangle
end TwistStudy.Memory.Privilege
