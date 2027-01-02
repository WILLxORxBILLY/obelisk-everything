import Calculus

namespace LogicOfSigns
open Perp
noncomputable section

/-- Deleting the conditional sign comparison leaves the affine fragment. -/
inductive Plain where
  | bit : Bool → Plain
  | left | right
  | other : Plain → Plain → Plain

def Plain.run : Plain → Bool → Bool → Bool
  | .bit b, _, _ => b
  | .left, x, _ => x
  | .right, _, y => y
  | .other a b, x, y => xor (a.run x y) (b.run x y)

def evenTable (f : Bool → Bool → Bool) :=
  xor (f false false) (f false true) = xor (f true false) (f true true)

theorem even_plain (a : Plain) : evenTable a.run := by
  induction a with
  | bit b => rfl
  | left => rfl
  | right => rfl
  | other a b ha hb =>
    have interchange (i j k l : Bool) : xor (xor i j) (xor k l) = xor (xor i k) (xor j l) := by
      cases i <;> cases j <;> cases k <;> cases l <;> rfl
    simp only [evenTable,Plain.run] at *
    rw [interchange,ha,hb,interchange (a.run true false)]

theorem no_and : ¬∃ a : Plain, a.run = changed := by
  rintro ⟨a,e⟩
  have h := even_plain a
  rw [e] at h
  simp [evenTable,signed_and] at h

/-- Even with all point readings, a global property may lack finite support. -/
abbrev Stream := ℕ → Bool
def atBit (n : ℕ) : Question Stream := fun x => x n
def bits : Set (Question Stream) := Set.range atBit
def ever (x : Stream) : Bool := by
  classical
  exact decide (∃ n, x n = true)

theorem stream_complete : close bits = Set.univ := by
  apply (Perp.complete bits).mpr
  intro x y h
  funext n
  exact congrFun h ⟨atBit n,n,rfl⟩

def blank : Stream := fun _ => false
def spike (n : ℕ) : Stream := fun k => decide (k = n)

theorem beyond (L : List bits) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ q ∈ L, q.val blank = q.val (spike n) := by
  induction L with
  | nil => exact ⟨0,by simp⟩
  | cons a L ih =>
    obtain ⟨N,h⟩ := ih
    obtain ⟨j,hj⟩ := a.property
    refine ⟨max N (j+1),?_⟩
    intro n hn q hq
    rcases List.mem_cons.mp hq with rfl|e
    · rw [← hj]
      simp [atBit,blank,spike,show j ≠ n by omega]
    · exact h n (by omega) q e

theorem obstruction : ever ∈ close bits ∧ ¬ Derives bits ever := by
  classical
  refine ⟨by rw [stream_complete]; trivial,?_⟩
  intro h
  obtain ⟨L,k⟩ := (finite_support ever).mp h
  obtain ⟨n,hn⟩ := beyond L
  have wrong := k blank (spike n) (hn n le_rfl)
  have one : ∃ i, spike n i = true := ⟨n,by simp [spike]⟩
  simp [ever,blank,one] at wrong
end
end LogicOfSigns
#print axioms LogicOfSigns.no_and
#print axioms LogicOfSigns.stream_complete
#print axioms LogicOfSigns.obstruction

namespace LogicOfSigns
variable {A : Type}

/-- Input selects a mark. The second bit controls whether to act.
Read only whether this action moved the selected mark. -/
noncomputable def movement (f : A → A) (e : Bool → A) (x y : Bool) : Bool := by
  classical
  exact decide ((if y then f (e x) else e x) ≠ e x)

theorem movement_iff (f : A → A) (e : Bool → A) :
    (∀ x y, movement f e x y = (x && y)) ↔
      f (e false) = e false ∧ f (e true) ≠ e true := by
  classical
  constructor
  · intro h
    exact ⟨by simpa [movement] using h false true,by simpa [movement] using h true true⟩
  · rintro ⟨h,k⟩ x y
    cases x <;> cases y <;> simp [movement,h,k]

theorem three_marks (f : A → A) (e : Bool → A) (inj : Function.Injective f)
    (h : ∀ x y, movement f e x y = (x && y)) :
    e false ≠ e true ∧ e false ≠ f (e true) ∧ e true ≠ f (e true) := by
  obtain ⟨p,q⟩ := (movement_iff f e).mp h
  have d : e false ≠ e true := by
    intro k
    rw [k] at p
    exact q p
  exact ⟨d,fun k => d (inj (p.trans k)),Ne.symm q⟩

theorem three_suffice :
    ∃ (f : Fin 3 → Fin 3) (e : Bool → Fin 3), Function.Involutive f ∧
      ∀ x y, movement f e x y = (x && y) := by
  refine ⟨fun a => if a = 0 then 0 else if a = 1 then 2 else 1,
    fun b => if b then 1 else 0,?_,(movement_iff _ _).mpr ?_⟩
  · intro a
    fin_cases a <;> decide
  · decide
end LogicOfSigns
#print axioms LogicOfSigns.movement_iff
#print axioms LogicOfSigns.three_marks
#print axioms LogicOfSigns.three_suffice
