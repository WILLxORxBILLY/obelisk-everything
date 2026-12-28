import Triangle

/-! The tables of outer and second changes. A state of the constructed
machine consists of a binary potential b and a raw answer function a.
The raw answers need not agree with the potential. -/
namespace ChangeQuestion.Realize
open Return Triangle
set_option autoImplicit false

variable {Q S : Type} {M : Machine Q S} {s : S}

theorem diagonal (st : Stable M s) (co : Coherent M s) (i : Q) : outer M s i i = false := by
  have off (u : List Q) : last M (go M s u) i i = false := by
    have h := co u i i i
    rw [Bool.xor_self] at h
    exact h.symm
  have eq := anchor M s i i
  have h0 : last M s i i = false := off []
  have h1 : last M (M.step i s) i i = false := off [i]
  rw [h1,h0,Bool.false_xor] at eq
  exact (st [i] i i).symm.trans eq.symm

abbrev Carrier (Q : Type) := (Q → Bool) × (Q → Bool)

def machine (E : Q → Q → Bool) : Machine Q (Carrier Q) where
  answer i p := p.2 i
  step i p := (fun j => xor (p.1 j) (E j i),
    fun j => xor (p.2 i) (xor (E i j) (xor (p.1 i) (p.1 j))))

variable (E : Q → Q → Bool)

theorem first_bit (p : Carrier Q) (i j : Q) :
    diff (machine E) p i j = xor (E i j) (xor (p.1 i) (p.1 j)) := by
  simp [diff,machine]

theorem second_bit (d : ∀ i, E i i = false) (p : Carrier Q) (i j : Q) :
    last (machine E) p i j = xor (p.1 i) (p.1 j) := by
  rw [last,first_bit]
  change xor (E j i) (xor (xor (p.1 j) (E j i)) (xor (p.1 i) (E i i))) = _
  rw [d]
  cases E j i <;> cases p.1 j <;> cases p.1 i <;> rfl

theorem outer_bit (d : ∀ i, E i i = false) (p : Carrier Q) (i j : Q) :
    outer (machine E) p i j = E i j := by
  rw [outer,first_bit,second_bit E d]
  simp

theorem laws (d : ∀ i, E i i = false) (p : Carrier Q) :
    Stable (machine E) p ∧ Coherent (machine E) p := by
  constructor
  · intro u i j
    rw [outer_bit E d,outer_bit E d]
  · intro u
    exact (binary_iff _).mpr ⟨_,second_bit E d _⟩

theorem realize (C : Q → Q → Bool) (d : ∀ i, E i i = false) (b : Binary C)
    (a : Q → Bool) :
    ∃ p : Carrier Q, Stable (machine E) p ∧ Coherent (machine E) p ∧
      outer (machine E) p = E ∧ last (machine E) p = C ∧
      ∀ i, (machine E).answer i p = a i := by
  obtain ⟨f,h⟩ := (binary_iff C).mp b
  have z := laws E d (f,a)
  refine ⟨(f,a),z.1,z.2,funext fun i => funext fun j => outer_bit E d _ i j,
    funext fun i => funext fun j => ?_,fun _ => rfl⟩
  exact (second_bit E d _ i j).trans (h i j).symm

theorem classification (C : Q → Q → Bool) :
    (∃ (H : Type) (A : Machine Q H) (t : H),
      Stable A t ∧ Coherent A t ∧ outer A t = E ∧ last A t = C) ↔
    (∀ i, E i i = false) ∧ Binary C := by
  constructor
  · rintro ⟨H,A,t,st,co,rfl,rfl⟩
    exact ⟨diagonal st co,co []⟩
  · rintro ⟨d,h⟩
    obtain ⟨p,st,co,e,c,_⟩ := realize E C d h (fun _ => false)
    exact ⟨_,_,p,st,co,e,c⟩

def skew (i j : Q) := xor (E i j) (E j i)

private theorem mix (a b c x y z : Bool) :
    xor (xor a (xor b (xor x y))) (xor a (xor c (xor x z))) =
      xor (xor y z) (xor b c) := by
  cases a <;> cases b <;> cases c <;> cases x <;> cases y <;> cases z <;> rfl

theorem trace (st : Stable M s) (co : Coherent M s) (u : List Q) (i j k : Q) :
    let p := go M s (u ++ [i])
    xor (M.answer j p) (M.answer k p) =
      xor (last M p j k) (xor (skew (outer M s) i j) (skew (outer M s) i k)) := by
  dsimp only
  have a (r : Q) : M.answer r (go M s (u ++ [i])) =
      xor (M.answer i (go M s u)) (xor (outer M s i r) (last M (go M s u) i r)) := by
    rw [← st u i r,← first,Return.append,go,go,diff]
    simp
  rw [a j,a k,advance st co]
  obtain ⟨f,h⟩ := (binary_iff _).mp (co u)
  rw [h,h,h,mix]
  simp only [skew]
  generalize outer M s i j = b
  generalize outer M s i k = c
  generalize outer M s j i = d
  generalize outer M s k i = e
  generalize xor (f j) (f k) = v
  cases b <;> cases c <;> cases d <;> cases e <;> cases v <;> rfl

theorem skew_symm (i j : Q) : skew E i j = skew E j i := Bool.xor_comm _ _

theorem skew_diag (i : Q) : skew E i i = false := Bool.xor_self _

def twice (M : Machine Q S) (s : S) (u : List Q) (i : Q) :=
  go M s ((u ++ [i]) ++ [i])

theorem twice_same (st : Stable M s) (co : Coherent M s) (u : List Q) (i : Q) :
    Record.Same M (twice M s u i) (go M s u) := by
  apply same st co
  intro f
  simp [parity_append,parity]

/-- The last question determines its row of skew up to a constant.
Two double questions ending in the same state force their skew rows
to differ by the constant at the two endpoints. -/
theorem equal_rows (st : Stable M s) (co : Coherent M s) (u : List Q) (i j : Q)
    (hit : twice M s u i = twice M s u j) (k : Q) :
    xor (skew (outer M s) i j) (skew (outer M s) j k) = skew (outer M s) i k := by
  have a := trace st co (u ++ [i]) i i k
  have b := trace st co (u ++ [j]) j i k
  dsimp only at a b
  unfold twice at hit
  rw [hit,skew_diag,Bool.false_xor,b,skew_symm _ j i] at a
  exact Bool.xor_right_inj.mp a

private theorem rotate {x y z : Bool} (bad : xor x y ≠ z) : xor y z ≠ x := by
  revert bad
  cases x <;> cases y <;> cases z <;> decide

/-- One odd skew triangle forces three distinct reachable states
over every reachable disagreement profile, even for infinite menus. -/
theorem three (st : Stable M s) (co : Coherent M s) (u : List Q) (i j k : Q)
    (odd : xor (skew (outer M s) i j) (skew (outer M s) j k) ≠ skew (outer M s) i k) :
    let h := twice M s u
    h i ≠ h j ∧ h j ≠ h k ∧ h k ≠ h i ∧
    ∀ r, Record.Same M (h r) (go M s u) := by
  refine ⟨fun e => odd (equal_rows st co u i j e k),?_,?_,twice_same st co u⟩
  · intro e
    have a := equal_rows st co u j k e i
    rw [skew_symm _ k i,skew_symm _ j i] at a
    exact rotate odd a
  · intro e
    have a := equal_rows st co u k i e j
    rw [skew_symm _ k i,skew_symm _ k j] at a
    exact rotate (rotate odd) a

end ChangeQuestion.Realize
#print axioms ChangeQuestion.Realize.skew_symm
#print axioms ChangeQuestion.Realize.skew_diag
#print axioms ChangeQuestion.Realize.twice_same
#print axioms ChangeQuestion.Realize.equal_rows
#print axioms ChangeQuestion.Realize.three
#print axioms ChangeQuestion.Realize.trace
#print axioms ChangeQuestion.Realize.diagonal
#print axioms ChangeQuestion.Realize.first_bit
#print axioms ChangeQuestion.Realize.second_bit
#print axioms ChangeQuestion.Realize.outer_bit
#print axioms ChangeQuestion.Realize.laws
#print axioms ChangeQuestion.Realize.realize
#print axioms ChangeQuestion.Realize.classification
