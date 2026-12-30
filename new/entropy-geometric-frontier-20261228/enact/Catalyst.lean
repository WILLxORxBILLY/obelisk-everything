import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Linarith
import Mathlib.Data.Nat.Prime.Basic

/-! F19 with one distinguished target restored to the end of a word.
Full transformations are composed in their displayed order. The private
controller is allowed any transformation of its register and arbitrary
dependence on the target. -/
set_option autoImplicit false
noncomputable section
namespace Catalyst

open Equiv Finset

variable {V X : Type*}

/-- Forward and inverse rewrites anywhere, followed by arbitrary further
rewrites. The hypothesis is precisely F19 on the paired profiles. -/
inductive Braid (T : V → Perm V) : List V → List V → Prop
  | refl (a : List V) : Braid T a a
  | step (l r : List V) (a b : V) :
      Braid T (l ++ a :: b :: r) (l ++ (T a b) :: a :: r)
  | symm {a b} : Braid T a b → Braid T b a
  | trans {a b c} : Braid T a b → Braid T b c → Braid T a c

def prodWord (T : V → Perm V) (a : List V) : Perm V := (a.map T).prod

theorem factor (T : V → Perm V) (rule : ∀ a b, T a * T b = T (T a b) * T a)
    {a b} (e : Braid T a b) : prodWord T a = prodWord T b := by
  induction e with
  | refl => rfl
  | step l r x y =>
    simp only [prodWord,List.map_append,List.map_cons,List.prod_append,List.prod_cons]
    rw [← mul_assoc (T x), rule, mul_assoc]
  | symm _ ih => exact ih.symm
  | trans _ _ ih jh => exact ih.trans jh

theorem end_slot (T : V → Perm V) (rule : ∀ a b, T a * T b = T (T a b) * T a)
    {l r : List V} {x y : V} (e : Braid T (l ++ [x]) (r ++ [y])) :
    prodWord T l * T x = prodWord T r * T y := by
  simpa [prodWord] using factor T rule e

theorem restored (T : V → Perm V) (inj : Function.Injective T)
    {C D : Perm V} {x y : V} (eq : C * T x = D * T y) (h : D = C) : x=y :=
  inj (mul_left_cancel (h ▸ eq : C * T x = C * T y))

/-- On the charge plane index (1,0),(0,1),(1,1) by 0,1,2. An active
target has charge (1,b). The quotient in the packet star is the centre
coefficient and the sum of leaf coefficients. -/
def code (z : Bool × Bool) : Option (Fin 3) :=
  match z with
  | (false,false) => none
  | (true,false) => some 0
  | (false,true) => some 1
  | (true,true) => some 2

def star (b : Bool) (z : Bool × Bool) : Bool × Bool :=
  let t := xor z.2 (b && z.1)
  (xor z.1 t,xor z.2 (b && t))

def turn (b : Bool) (i : Fin 3) : Fin 3 :=
  if b then (if i=0 then 1 else if i=1 then 0 else 2)
  else (if i=1 then 2 else if i=2 then 1 else 0)

theorem plane : ∀ b z, code (star b z) = (code z).map (turn b) := by decide

def advance (i : Fin 3) : Fin 3 := if i=2 then 0 else i+1

theorem cycle :
    (∀ i, turn true (turn false i) = advance i) ∧
    (∀ i, advance (advance (advance i)) = i ∧ advance i ≠ i) ∧
    (∀ i j, advance i = advance j ↔ i = j) := by decide

variable (q : V → Option (Fin 3))

/-- The private transformation need not preserve the target span.
Choose one element in its image of the three nonzero charge classes. -/
def live (C : Perm V) : V → Prop := fun w => q (C.symm w) ≠ none

theorem exists_live (hq : ∃ u, q u ≠ none) (C : Perm V) : ∃ w, live q C w := by
  obtain ⟨u,h⟩ := hq
  exact ⟨C u,by simpa [live] using h⟩

def phase (hq : ∃ u, q u ≠ none) (C : Perm V) : Fin 3 :=
  (q (C.symm (Classical.choose (exists_live q hq C)))).getD 0

theorem phase_shift (hq : ∃ u, q u ≠ none) (C D A B : Perm V)
    (a : ∀ u, q (A u) = (q u).map (turn false))
    (b : ∀ u, q (B u) = (q u).map (turn true))
    (ha : A * A = 1) (h : C*A = D*B) :
    phase q hq D = advance (phase q hq C) := by
  have hC : C = D*B*A := by rw [← h, mul_assoc,ha,mul_one]
  have eq (w) : D.symm w = B (A (C.symm w)) := by
    apply D.injective
    rw [Equiv.apply_symm_apply]
    change w = (D*B*A) (C.symm w)
    rw [← hC, Equiv.apply_symm_apply]
  have val (w) : q (D.symm w) = (q (C.symm w)).map advance := by
    rw [eq,b,a,Option.map_map, show turn true ∘ turn false = advance from funext cycle.1]
  have leq : live q D = live q C := by
    funext w
    unfold live
    rw [val]
    cases q (C.symm w) <;> simp
  have same : Classical.choose (exists_live q hq D) = Classical.choose (exists_live q hq C) := by
    congr 1
  unfold phase
  rw [same,val]
  have ne := Classical.choose_spec (exists_live q hq C)
  unfold live at ne
  cases h0 : q (C.symm (Classical.choose (exists_live q hq C))) with
  | none => exact False.elim (ne h0)
  | some => rfl


/- All plus roots and all minus roots have the same nonempty rank set X.
K labels equal private seed atoms. The memory transformation C may
repeat on several seeds. -/
variable {K : Type*} [Fintype K]
def count (f : K → Fin 3) (i : Fin 3) : ℕ := ∑ k, if f k = i then 1 else 0

theorem count_all (f : K → Fin 3) :
    Fintype.card K = count f 0 + count f 1 + count f 2 := by
  unfold count
  rw [← sum_add_distrib,← sum_add_distrib]
  have e : ∀ j : Fin 3, (if j = 0 then 1 else 0 : ℕ) +
       (if j = 1 then 1 else 0) + (if j = 2 then 1 else 0) = 1 := by decide
  simp only [e, sum_const, card_univ, smul_eq_mul,mul_one]

theorem unbalanced (f : K → Fin 3) (bad : ¬ 3 ∣ Fintype.card K) :
    ∃ i, count f (advance i) < count f i := by
  by_contra! he
  apply bad
  have x : count f 0 ≤ count f 1 := he 0
  have y : count f 1 ≤ count f 2 := he 1
  have z : count f 2 ≤ count f 0 := he 2
  exact ⟨count f 0, by linarith [count_all f]⟩

theorem opposite (f : K → Fin 3) (bad : ¬ 3 ∣ Fintype.card K) :
    ∃ i, count f i < count f (advance i) := by
  by_contra! he
  apply bad
  have x : count f 1 ≤ count f 0 := he 0
  have y : count f 2 ≤ count f 1 := he 1
  have z : count f 0 ≤ count f 2 := he 2
  exact ⟨count f 0, by linarith [count_all f]⟩

theorem binary (n : ℕ) : ¬ 3 ∣ 2^n :=
  fun h => (show ¬ 3 ∣ 2 by decide) (Nat.prime_three.dvd_of_dvd_pow h)

variable [Fintype X]
abbrev Ω (X K : Type*) := Bool × X × K

def hit (P : Perm (Ω X K)) (x : Ω X K) : ℕ :=
  if x.1 ≠ (P x).1 then 1 else 0

def event (f : K → Fin 3) (b : Bool) (i : Fin 3) (w : Ω X K) : ℕ :=
  if w.1 = b ∧ f w.2.2 = i then 1 else 0

theorem event_total (f : K → Fin 3) (b : Bool) (i : Fin 3) :
    (∑ w : Ω X K, event f b i w) = Fintype.card X * count f i := by
  simp only [Ω,Fintype.sum_prod_type, Fintype.sum_bool]
  cases b <;> simp [event,count]

omit [Fintype K] [Fintype X] in
theorem rise (P : Perm (Ω X K)) (f : K → Fin 3)
    (hf : ∀ x, x.1 = false → (P x).1 = true → f (P x).2.2 = advance (f x.2.2))
    (ht : ∀ x, x.1 = true → (P x).1 = false → f x.2.2 = advance (f (P x).2.2))
    (i j : Fin 3) (x : Ω X K) :
    hit P x + (event f false i x + event f true (advance j) x) ≤
       1 + (event f true (advance i) (P x) + event f false j (P x)) := by
  unfold hit event
  cases a : x.1 <;> cases b : (P x).1
  · simp; split <;> split <;> decide
  · simp [hf x a b,cycle.2.2]
  · simp [ht x a b,cycle.2.2]
  · simp; split <;> split <;> decide

theorem cap (P : Perm (Ω X K)) (f : K → Fin 3)
    (hf : ∀ x, x.1 = false → (P x).1 = true → f (P x).2.2 = advance (f x.2.2))
    (ht : ∀ x, x.1 = true → (P x).1 = false → f x.2.2 = advance (f (P x).2.2))
    (bad : ¬ 3 ∣ Fintype.card K) :
    (∑ w, hit P w) + 2 * Fintype.card X ≤ Fintype.card (Ω X K) := by
  obtain ⟨i,h⟩ := unbalanced f bad
  obtain ⟨j,hj⟩ := opposite f bad
  have g := sum_le_sum (s:=univ) (fun x _ => rise P f hf ht i j x)
  simp only [sum_add_distrib,sum_const,card_univ,smul_eq_mul,mul_one,
    Equiv.sum_comp P,event_total] at g
  have u : Fintype.card X * (count f (advance i) + 1) ≤ Fintype.card X * count f i :=
    Nat.mul_le_mul_left _ h
  have v : Fintype.card X * (count f j + 1) ≤ Fintype.card X * count f (advance j) :=
    Nat.mul_le_mul_left _ hj
  rw [Nat.mul_add, Nat.mul_one] at u v
  linarith


/-- Transition constraints may depend on the entire seed, with the sole
algebraic requirement that the realized products match at the slot. -/
theorem private_bound
    (hq : ∃ u, q u ≠ none) (P : Perm (Ω X K))
    (C : K → Perm V) (A : Bool → X → Perm V)
    (inv : ∀ b x, A b x * A b x = 1)
    (act : ∀ b x u, q (A b x u) = (q u).map (turn b))
    (preserve : ∀ w, C w.2.2 * A w.1 w.2.1 = C (P w).2.2 * A (P w).1 (P w).2.1)
    (bad : ¬ 3 ∣ Fintype.card K) :
    (∑ w, hit P w) + 2 * Fintype.card X ≤ Fintype.card (Ω X K) := by
  refine cap P (fun k => phase q hq (C k)) ?_ ?_ bad
  · intro w hw hp
    have e := preserve w
    rw [hw,hp] at e
    exact phase_shift q hq _ _ _ _ (act false _) (act true _) (inv false _) e
  · intro w hw hp
    have e := preserve w
    rw [hw,hp] at e
    exact phase_shift q hq _ _ _ _ (act false _) (act true _) (inv false _) e.symm

theorem divisible [Nonempty X]
    (hq : ∃ u, q u ≠ none) (P : Perm (Ω X K))
    (C : K → Perm V) (A : Bool → X → Perm V)
    (inv : ∀ b x, A b x * A b x = 1)
    (act : ∀ b x u, q (A b x u) = (q u).map (turn b))
    (preserve : ∀ w, C w.2.2 * A w.1 w.2.1 = C (P w).2.2 * A (P w).1 (P w).2.1)
    (all : ∀ w, w.1 ≠ (P w).1) :
    3 ∣ Fintype.card K := by
  by_contra bad
  have h := private_bound q hq P C A inv act preserve bad
  have e (w : Ω X K) : hit P w = 1 := by simp [hit,all w]
  simp only [e,sum_const,card_univ,smul_eq_mul,mul_one] at h
  linarith [Fintype.card_pos (α:=X)]

#print axioms factor
#print axioms end_slot
#print axioms restored
#print axioms plane
#print axioms cycle
#print axioms exists_live
#print axioms phase_shift
#print axioms count_all
#print axioms unbalanced
#print axioms opposite
#print axioms binary
#print axioms event_total
#print axioms rise
#print axioms cap
#print axioms private_bound
#print axioms divisible
end Catalyst
