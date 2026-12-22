import Obelisk.Recovery
import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace Dependencies

def Recovers {W Y Z : Type} (read : W → Y) (target : W → Z) : Prop :=
  ∃ f : {y // ∃ w, read w = y} → Z, ∀ w, f ⟨read w, w, rfl⟩ = target w

/- A payload path runs from the selected raw input to the returned port.
   An exchange is injective in its payload only with the controls fixed.
   Nothing is assumed about the transport of different gates. -/
section
variable {I P : Type} (S : P → P → P → P)

inductive Term (I : Type) where
  | source (i : I)
  | gate (a b z : Term I)
  | branch (a b yes no : Term I)

open Term
variable [DecidableEq P] (x y : I → P)

def run : Term I → P
  | source i => x i
  | gate a b z => S (run a) (run b) (run z)
  | branch a b l r => if run a = run b then run l else run r

def origin : Term I → I
  | source i => i
  | gate _ _ z => origin z
  | branch a b l r => if run S x a = run S x b then origin l else origin r

-- The constructors going inward certify reachability on both payload paths.
inductive Meet : Term I → Prop where
  | switch {a b l r} (change : ¬ (run S x a = run S x b ↔ run S y a = run S y b)) :
      Meet (branch a b l r)
  | join {a b z} (input : run S x z ≠ run S y z)
      (output : run S x (gate a b z) = run S y (gate a b z))
      (anchor : run S x a ≠ run S y a ∨ run S x b ≠ run S y b)
      (relative : run S x (gate a b z) ≠ S (run S y a) (run S y b) (run S x z)) :
      Meet (gate a b z)
  | underGate {a b z} (h : Meet z) : Meet (gate a b z)
  | left {a b l r} (e : run S x a = run S x b) (f : run S y a = run S y b)
      (h : Meet l) : Meet (branch a b l r)
  | right {a b l r} (e : run S x a ≠ run S x b) (f : run S y a ≠ run S y b)
      (h : Meet r) : Meet (branch a b l r)

theorem merger (inj : ∀ a b, Function.Injective (S a b)) (p : Term I)
    (diff : x (origin S x p) ≠ y (origin S x p))
    (restored : run S x p = run S y p) : Meet S x y p := by
  induction p with
  | source i => exact (diff restored).elim
  | gate a b z _ _ ih =>
    by_cases e : run S x z = run S y z
    · exact .underGate (ih diff e)
    have d : run S x (gate a b z) ≠ S (run S y a) (run S y b) (run S x z) := by
      rw [restored]
      exact fun h => e ((inj _ _ h).symm)
    refine .join e restored ?_ d
    by_contra! same
    apply d
    simp only [run, same.1, same.2]
  | branch a b l r _ _ il ir =>
    by_cases h : run S x a = run S x b ↔ run S y a = run S y b
    · by_cases e : run S x a = run S x b
      · have f := h.mp e
        simp only [origin,run,ite_eq_left e,ite_eq_left f] at diff restored
        exact .left e f (il diff restored)
      · have f := mt h.mpr e
        simp only [origin,run,ite_eq_right e,ite_eq_right f] at diff restored
        exact .right e f (ir diff restored)
    · exact .switch h

-- The input chosen for the substitution is derived from this execution.
theorem repair_dependency [DecidableEq I] (inj : ∀ a b, Function.Injective (S a b))
    (p : Term I) (correct : ∀ i v, run S (Function.update x i v) p = run S x p)
    (v : P) (hv : v ≠ x (origin S x p)) :
    Meet S x (Function.update x (origin S x p) v) p := by
  apply merger S x _ inj p
  · simpa using hv.symm
  · exact (correct _ _).symm
/- Here we explicitly count the guards comparing the payload with each anchor.
   Same records which tests agree on the executed part, including guards. -/
def Same : Term I → Prop
  | source _ => True
  | gate a b z => Same a ∧ Same b ∧ Same z ∧
      (run S x a = run S x z ↔ run S y a = run S y z) ∧
      (run S x b = run S x z ↔ run S y b = run S y z)
  | branch a b l r => Same a ∧ Same b ∧
      (run S x a = run S x b ↔ run S y a = run S y b) ∧
      (if run S x a = run S x b then Same l else Same r)


-- Data that enter the selected result as ports, excluding tests used only to
-- choose a branch. This support is computed from the actual execution at x.
def feeds : Term I → I → Prop
  | source j, i => j = i
  | gate a b z, i => feeds a i ∨ feeds b i ∨ feeds z i
  | branch a b l r, i => if run S x a = run S x b then feeds l i else feeds r i

theorem carry (f : P → P) (pres : ∀ a b z, f (S a b z) = S (f a) (f b) (f z))
    (p : Term I) (same : Same S x y p)
    (on_input : ∀ i, feeds S x p i → f (x i) = y i) :
    f (run S x p) = run S y p := by
  induction p with
  | source i => exact on_input i rfl
  | gate a b z ia ib iz =>
    have u := ia same.1 (fun i e => on_input i (.inl e))
    have v := ib same.2.1 (fun i e => on_input i (.inr (.inl e)))
    have w := iz same.2.2.1 (fun i e => on_input i (.inr (.inr e)))
    simp only [run,pres,u,v,w]
  | branch a b l r _ _ il ir =>
    have eq := same.2.2.1
    have sub := same.2.2.2
    by_cases e : run S x a = run S x b
    · simp only [run,feeds,e,eq.mp e,↓reduceIte] at sub on_input ⊢
      exact il sub on_input
    · simp only [run,feeds,e,mt eq.mpr e,↓reduceIte] at sub on_input ⊢
      exact ir sub on_input

theorem obstruction {J : Type} (out : J → Term I)
    (diff : ¬∃ f : P → P, (∀ a b z, f (S a b z) = S (f a) (f b) (f z)) ∧
      ∀ j, f (run S x (out j)) = run S y (out j)) :
    (∃ j, ¬ Same S x y (out j)) ∨
    ¬∃ f : P → P, (∀ a b z, f (S a b z) = S (f a) (f b) (f z)) ∧
      ∀ j i, feeds S x (out j) i → f (x i) = y i := by
  by_cases h : ∀ j, Same S x y (out j)
  · right
    rintro ⟨f,p,a⟩
    exact diff ⟨f,p,fun j => carry S x y f p (out j) (h j) (a j)⟩
  exact .inl (not_forall.mp h)

variable [DecidableEq I]

omit [DecidableEq P] in
private theorem follow {i j k : I} {a b : P} {f g : P → P}
    (u : ∀ v, f v = if j = i then v else a)
    (v : ∀ w, g w = if k = i then w else b)
    (stable : ∀ w, a = b ↔ f w = g w) :
    ∀ w, f w = if k = i then w else a := by
  intro w
  by_cases e : j = i <;> by_cases h : k = i
  · simpa [e,h] using u w
  · have ab := (stable b).mpr (by simp [u,v,e,h])
    rw [(stable w).mp ab,v,ab]
  · have ab := (stable a).mpr (by simp [u,v,e,h])
    rw [(stable w).mp ab,v,ab]
  · simpa [e,h] using u w

theorem track (diag : ∀ v, S v v v = v) (p : Term I) (i : I)
    (same : ∀ w, Same S x (Function.update x i w) p) :
    ∀ w, run S (Function.update x i w) p = if origin S x p = i then w else run S x p := by
  induction p with
  | source j =>
    intro w
    by_cases e : j = i <;> simp [run,origin,e]
  | gate a b z ia ib iz =>
    have ha := ia fun w => (same w).1
    have hb := ib fun w => (same w).2.1
    have hz := iz fun w => (same w).2.2.1
    have fa := follow ha hz fun w => (same w).2.2.2.1
    have fb := follow hb hz fun w => (same w).2.2.2.2
    intro w
    by_cases e : origin S x z = i <;> simp only [origin,run,fa,fb,hz,e,↓reduceIte,diag]
  | branch a b l r _ _ il ir =>
    intro w
    have eq := (same w).2.2.1
    by_cases e : run S x a = run S x b
    · have sub : ∀ v, Same S x (Function.update x i v) l :=
        fun v => by simpa only [e,↓reduceIte] using (same v).2.2.2
      simpa only [run,origin,e,eq.mp e,↓reduceIte] using il sub w
    · have sub : ∀ v, Same S x (Function.update x i v) r :=
        fun v => by simpa only [e,↓reduceIte] using (same v).2.2.2
      simpa only [run,origin,e,mt eq.mpr e,↓reduceIte] using ir sub w

-- Some single substitution at the chosen input must change an executed
-- equality. This uses neither a diagnosis output nor an explicit error flag.
theorem sensitive [Nontrivial P] (diag : ∀ v, S v v v = v)
    (p : Term I) (correct : ∀ i v, run S (Function.update x i v) p = run S x p) :
    ∃ w, ¬ Same S x (Function.update x (origin S x p) w) p := by
  by_contra! stable
  obtain ⟨v,hv⟩ := exists_ne (run S x p)
  have h := track S x diag p (origin S x p) stable v
  simp only [correct,↓reduceIte] at h
  exact hv h.symm
end

/- A discrete action controlled by an adaptive series of internal questions. -/
section
variable {W A : Type}
inductive Tree (W A : Type) where
 | result (a : A)
 | ask (b : W → Bool) (yes no : Tree W A)
open Dependencies.Tree

def action (x : W) : Tree W A → A
 | result a => a
 | ask b l r => if b x then action x l else action x r

def bits (x : W) : Tree W A → List Bool
 | result _ => []
 | ask b l r => b x :: (if b x then bits x l else bits x r)

inductive First (x y : W) : Tree W A → Prop where
 | now {b l r} (d : b x ≠ b y) : First x y (ask b l r)
 | yes {b l r} (p : b x = true) (q : b y = true) (h : First x y l) : First x y (ask b l r)
 | no {b l r} (p : b x = false) (q : b y = false) (h : First x y r) : First x y (ask b l r)

theorem first_question (x y : W) (p : Tree W A) (d : action x p ≠ action y p) :
    First x y p := by
  induction p with
  | result a => exact (d rfl).elim
  | ask b l r il ir =>
    by_cases e : b x = b y
    · cases f : b y with
      | false => exact .no (e.trans f) f (ir (by simpa [action,e,f] using d))
      | true => exact .yes (e.trans f) f (il (by simpa [action,e,f] using d))
    · exact .now e

theorem discrete (p : Tree W A) : Recovers (fun x => bits x p) (fun x => action x p) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  induction p with
  | result a => rfl
  | ask b l r il ir =>
    simp only [bits,List.cons.injEq] at h
    cases f : b y with
    | false =>
      simp only [action,h.1,f,Bool.false_eq_true,↓reduceIte]
      exact ir (by simpa [h.1,f] using h.2)
    | true =>
      simp only [action,h.1,f,↓reduceIte]
      exact il (by simpa [h.1,f] using h.2)
end

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Dependencies.merger
#print axioms Dependencies.repair_dependency
#print axioms Dependencies.first_question
#print axioms Dependencies.discrete
#print axioms Dependencies.carry
#print axioms Dependencies.obstruction
#print axioms Dependencies.track
#print axioms Dependencies.sensitive
end Dependencies
