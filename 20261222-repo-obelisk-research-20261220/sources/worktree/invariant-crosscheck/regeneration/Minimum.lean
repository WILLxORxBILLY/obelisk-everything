import Obelisk
import Mathlib.Data.Fintype.Pigeonhole

namespace Banks

def Rec {X Y Z : Type} (r : X → Y) (t : X → Z) : Prop :=
  ∃ d : {v // ∃ x, r x = v} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x

abbrev Phase := Fin 6
def succ (i : Phase) : Phase := ⟨(i.val+1)%6, by omega⟩
def indexed (i : Phase) := (decide (i.val = 2),decide (i.val = 5))
def either (i : Phase) := decide (i.val%3 = 2)
def time (i : Phase) (n : ℕ) : Phase := ⟨(i.val+n)%6,by omega⟩
def future {T : Type} (f : Phase → T) (i : Phase) (n : ℕ) := f (time i n)
def shape (i : Phase) : Fin 3 := ⟨i.val%3,by omega⟩

theorem windows : ∀ i j : Phase,
    (indexed i = indexed j ∧ indexed (succ i) = indexed (succ j) ∧
       indexed (succ (succ i)) = indexed (succ (succ j)) ↔ i = j) ∧
    (either i = either j ∧ either (succ i) = either (succ j) ↔ shape i = shape j) := by
  decide

theorem reflects (i j : Phase) :
    future indexed i = future indexed j ↔ i = j := by
  constructor
  · intro h
    apply (windows i j).1.mp
    have e : ∀ k : Phase, time k 0 = k ∧ time k 1 = succ k ∧
        time k 2 = succ (succ k) := by decide
    simpa only [future,(e i).1,(e i).2.1,(e i).2.2,(e j).1,(e j).2.1,(e j).2.2] using
      And.intro (congrFun h 0) (And.intro (congrFun h 1) (congrFun h 2))
  rintro rfl
  rfl

theorem forget (i j : Phase) : future either i = future either j ↔ shape i = shape j := by
  constructor
  · intro h
    apply (windows i j).2.mp
    have e : ∀ k : Phase, time k 0 = k ∧ time k 1 = succ k := by decide
    simpa only [future,(e i).1,(e i).2,(e j).1,(e j).2] using
      And.intro (congrFun h 0) (congrFun h 1)
  intro e
  have r : i.val%3 = j.val%3 := congrArg Fin.val e
  funext n
  simp only [future,either,time]
  have h : (i.val+n)%6%3 = (j.val+n)%6%3 := by omega
  exact congrArg (fun k : ℕ => decide (k = 2)) h

-- The control tag is all that can distinguish worlds at the equal-triple cut.
theorem six_lower {R K : Type} [Fintype K] (frame : R) (tag : Phase → K)
    (ok : Rec (fun i => (frame,tag i)) (future indexed)) : 6 ≤ Fintype.card K := by
  have h : Function.Injective tag := fun i j e => (reflects i j).mp
    ((Obelisk.recovery_iff_constant_on_fibres _ _).mp ok i j (Prod.ext rfl e))
  simpa using Fintype.card_le_of_injective tag h

theorem six_upper {R : Type} (frame : R) :
    Rec (fun i : Phase => (frame,i)) (future indexed) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j e
  exact (reflects i j).mpr (congrArg Prod.snd e)

theorem three_lower {K : Type} [Fintype K] (tag : Phase → K)
    (ok : Rec tag (future either)) : 3 ≤ Fintype.card K := by
  let emb (i : Fin 3) : Phase := ⟨i.val,by omega⟩
  have inv (i : Fin 3) : shape (emb i) = i := Fin.ext (Nat.mod_eq_of_lt i.isLt)
  have h : Function.Injective (tag ∘ emb) := by
    intro i j e
    have a := (forget (emb i) (emb j)).mp
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp ok _ _ e)
    rwa [inv,inv] at a
  simpa using Fintype.card_le_of_injective _ h

theorem three_upper : Rec shape (future either) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  exact fun i j => (forget i j).mpr

theorem no_fixed_fact {T : Type} (a : Phase → T) (fixed : ∀ i, a (succ i) = a i)
    (i j : Phase) : a i = a j := by
  have eq : ∀ k : Phase, a k = a 0 := by
    intro k
    have h : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 := by
      revert k
      decide
    rcases h with rfl | rfl | rfl | rfl | rfl | rfl
    · rfl
    · exact fixed 0
    · exact (fixed 1).trans (fixed 0)
    · exact (fixed 2).trans ((fixed 1).trans (fixed 0))
    · exact (fixed 3).trans ((fixed 2).trans ((fixed 1).trans (fixed 0)))
    · exact (fixed 4).trans ((fixed 3).trans ((fixed 2).trans ((fixed 1).trans (fixed 0))))
  exact (eq i).trans (eq j).symm

-- A narrow present answer can miss a distinction that the next answer uses.
theorem one_miss : ¬ Rec either (future either) := by
  intro ok
  have e := (forget 0 1).mp ((Obelisk.recovery_iff_constant_on_fibres _ _).mp ok 0 1 rfl)
  exact (by decide : shape 0 ≠ shape 1) e

-- Fixed sensor sets. Inputs include arbitrary substitutions of the stated kind.
section
variable {W I X L : Type} (raw : W → I → X) (target : W → L)
def read (s : I → Prop) (w : W) := fun i : Subtype s => raw w i.val

-- Any nonconstant relabeling of the intrinsic three-way state needs all wires.
-- The witnesses come from aligning a triple then supplying the two mixed rows.
theorem all_positions {Y : Type} (f : L → Y)
    (different : ∃ a b, f a ≠ f b)
    (full : Rec raw target)
    (mix : ∀ i a b, ∃ x y, target x = a ∧ target y = b ∧ ∀ k, k ≠ i → raw x k = raw y k)
    (s : I → Prop) : Rec (read raw s) (f ∘ target) ↔ ∀ i, s i := by
  constructor
  · intro ok i
    by_contra absent
    obtain ⟨a,b,h⟩ := different
    obtain ⟨x,y,l,r,d⟩ := mix i a b
    have eq : read raw s x = read raw s y := funext fun k =>
      d k.val (fun e => absent (e ▸ k.property))
    exact h (by simpa [l,r] using
      (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok x y eq)
  intro all
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  exact congrArg f ((Obelisk.recovery_iff_constant_on_fibres _ _).mp full x y
    (funext fun i => congrFun e ⟨i,all i⟩))
end

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms windows
#print axioms reflects
#print axioms forget
#print axioms six_lower
#print axioms six_upper
#print axioms three_lower
#print axioms three_upper
#print axioms no_fixed_fact
#print axioms one_miss
#print axioms all_positions
end Banks
