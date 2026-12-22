import Std

/-!
One more edge. The palette is normalized to 0 = false, 1 = true, 2 = spare.
We work with the extension semantics of local graph pieces. Private vertices
are existential variables, fresh for each occurrence. An inequality is one
graph edge. The translation from a channel to this language is a paper proof.
-/
set_option autoImplicit false
namespace Inevitable

abbrev C := Fin 3
def bit (x : Bool) : C := if x then 1 else 0

-- One vertex connected to color 2, or two such vertices joined to one another.
theorem rail : ∀ i : C, i ≠ 2 ↔ ∃ x : Bool, i = bit x := by decide
theorem opposite : ∀ x : Bool, ∀ j : C, (j ≠ 2 ∧ j ≠ bit x) ↔ j = bit (!x) := by
  decide

-- Each corner of a fresh triangle is joined to a different input position.
def corner (a b c : Bool) : Prop :=
  ∃ i j k : C, i ≠ j ∧ j ≠ k ∧ k ≠ i ∧ i ≠ bit a ∧ j ≠ bit b ∧ k ≠ bit c

def nae (a b c : Bool) : Prop := a ≠ b ∨ b ≠ c

theorem test : ∀ a b c : Bool, corner a b c ↔ nae a b c := by
  unfold corner nae
  decide

-- A local binary gate deciding whether an unrestricted color is 0.
def detector (x y : C) : Prop :=
  y ≠ 2 ∧ (∃ d : C, d ≠ x ∧ d ≠ y ∧ d ≠ 2) ∧ (∃ e : C, e ≠ x ∧ e ≠ y ∧ e ≠ 1)

theorem detects : ∀ x y : C, detector x y ↔
    ((x = 0 ∧ y = 0) ∨ (x ≠ 0 ∧ y = 1)) := by
  unfold detector
  decide

def clauseGraph (s a b c : Bool) : Prop :=
  ∃ u v : Bool, corner (!s) a u ∧ corner (!u) b v ∧ corner (!v) c false

theorem clauseLaw (s a b c : Bool) :
    clauseGraph s a b c ↔ (s = false ∨ a = true ∨ b = true ∨ c = true) := by
  simp only [clauseGraph, test]
  revert s a b c
  unfold nae
  decide

abbrev Literal := Nat × Bool
abbrev Clause := Literal × Literal × Literal
def readLit (x : Nat → Bool) (l : Literal) : Bool := xor (x l.1) l.2

def satisfied (x : Nat → Bool) (t : Clause) : Prop :=
  readLit x t.1 = true ∨ readLit x t.2.1 = true ∨ readLit x t.2.2 = true

def Sat (F : List Clause) : Prop := ∃ x, ∀ t ∈ F, satisfied x t

def Extend (F : List Clause) (s : Bool) : Prop :=
  ∃ x, ∀ t ∈ F, clauseGraph s (readLit x t.1) (readLit x t.2.1) (readLit x t.2.2)

theorem contract (F : List Clause) (s : Bool) :
    Extend F s ↔ s = false ∨ Sat F := by
  constructor
  · rintro ⟨x,h⟩
    by_cases hs : s = false
    · exact Or.inl hs
    · exact Or.inr ⟨x,fun t ht => ((clauseLaw s _ _ _).mp (h t ht)).resolve_left hs⟩
  · rintro (hs | ⟨x,hx⟩)
    · exact ⟨fun _ => false, fun _ _ => (clauseLaw s _ _ _).mpr (Or.inl hs)⟩
    · exact ⟨x, fun t ht => (clauseLaw s _ _ _).mpr (Or.inr (hx t ht))⟩

theorem supplied (F : List Clause) : Extend F false :=
  (contract F false).mpr (Or.inl rfl)

-- Adding a single edge between the switch and the false palette vertex.
theorem oneEdge (F : List Clause) :
    (∃ s, Extend F s ∧ bit s ≠ bit false) ↔ Sat F := by
  constructor
  · rintro ⟨s,h,ne⟩
    exact ((contract F s).mp h).resolve_left (fun e => ne (congrArg bit e))
  · intro h
    exact ⟨true,(contract F true).mpr (Or.inr h),by decide⟩

theorem inevitable (F : List Clause) :
    (∀ s, Extend F s → bit s = bit false) ↔ ¬Sat F := by
  constructor
  · intro h sat
    obtain ⟨s,hs,ne⟩ := (oneEdge F).mpr sat
    exact ne (h s hs)
  · intro h s hs
    exact congrArg bit (((contract F s).mp hs).resolve_right h)

-- A three-color pattern is determined up to relabeling by its kernel.
abbrev Assignment (n : Nat) := Fin n → C
def same {n : Nat} (x y : Assignment n) : Prop := ∀ i j, x i = x j ↔ y i = y j
def Invariant {n : Nat} (R : Assignment n → Prop) : Prop :=
  ∀ x y, same x y → R x → R y

-- A fresh palette triangle, with two forbidden colors at each named port.
def probe {n : Nat} (x y : Assignment n) : Prop :=
  ∃ p : C → C, (∀ i j, p i = p j → i = j) ∧
    ∀ i j, j ≠ x i → y i ≠ p j

theorem threeOnto (p : C → C) (h : ∀ i j, p i = p j → i = j) (b : C) :
    ∃ j, b = p j := by
  have h01 := h 0 1
  have h02 := h 0 2
  have h12 := h 1 2
  by_cases e : b = p 0
  · exact ⟨0,e⟩
  by_cases f : b = p 1
  · exact ⟨1,f⟩
  have last : ∀ a b c x : C, (a = b → (0 : C) = 1) → (a = c → (0 : C) = 2) →
      (b = c → (1 : C) = 2) → x ≠ a → x ≠ b → x = c := by decide
  exact ⟨2,last _ _ _ _ h01 h02 h12 e f⟩

theorem pin {n : Nat} (x y : Assignment n) (h : probe x y) : same x y := by
  obtain ⟨p,hp,h⟩ := h
  have hy : ∀ i, y i = p (x i) := by
    intro i
    obtain ⟨j,e⟩ := threeOnto p hp (y i)
    have hj : j = x i := Classical.byContradiction (fun hn => h i j hn e)
    rw [← hj]
    exact e
  intro i j
  rw [hy i,hy j]
  exact ⟨fun e => congrArg p e, hp _ _⟩

def passes {n : Nat} (R : Assignment n → Prop) (x : Assignment n) : Prop :=
  ∃ y, R y ∧ probe x y

theorem recover {n : Nat} (R : Assignment n → Prop) (h : Invariant R)
    (x : Assignment n) : passes R x ↔ R x := by
  constructor
  · rintro ⟨y,r,hp⟩
    exact h y x (fun i j => (pin x y hp i j).symm) r
  · intro r
    exact ⟨x,r,id,fun _ _ e => e,fun _ _ ne e => ne e.symm⟩

theorem complete {n : Nat} (R S : Assignment n → Prop)
    (hr : Invariant R) (hs : Invariant S) :
    (∀ x, passes R x ↔ passes S x) ↔ R = S := by
  constructor
  · intro h
    exact funext (fun x => propext (((recover R hr x).symm.trans (h x)).trans (recover S hs x)))
  · rintro rfl x
    rfl

#print axioms test
#print axioms detects
#print axioms clauseLaw
#print axioms contract
#print axioms supplied
#print axioms oneEdge
#print axioms inevitable
#print axioms complete
end Inevitable
