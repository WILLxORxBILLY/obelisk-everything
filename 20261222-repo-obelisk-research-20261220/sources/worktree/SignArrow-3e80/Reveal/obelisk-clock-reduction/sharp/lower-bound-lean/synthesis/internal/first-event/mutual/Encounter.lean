import FirstEvent
open ObeliskV6.Bridges.PairingLoopSemantics
namespace Encounter
variable {X : Type} (F : Bool → X → X)
def turn (x : X) := F true (F false x)
def meets (x y : X) (n : ℕ) (b : Bool) :=
  (turn F)^[n] y = F b ((turn F)^[n] x)
def slot (n : ℕ) (b : Bool) := if b then 2*n else 2*n+1
def colour (m : ℕ) : Bool := decide (m % 2 = 0)
def delay (x y : X) (m : ℕ) :=
  (turn F)^[m] y = F true x ∧ ∀ j < m, (turn F)^[j] y ≠ F true x
def first (x y : X) (n : ℕ) :=
  (∃ b, meets F x y n b) ∧ ∀ j < n, ∀ b, ¬meets F x y j b
variable (h : Return.involutions F)
include h
lemma bijective : Function.Bijective (turn F) :=
  (h true).bijective.comp (h false).bijective
lemma reflect (x : X) (b : Bool) : turn F (F b (turn F x)) = F b x := by
  cases b <;> simp [turn,h false _,h true _]
lemma transport (x : X) (n : ℕ) (b : Bool) :
    (turn F)^[n] (F b ((turn F)^[n] x)) = F b x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply,Function.iterate_succ_apply',reflect F h,ih]
theorem half (x y : X) (n : ℕ) (b : Bool) :
    meets F x y n b ↔ (turn F)^[slot n b] y = F true x := by
  unfold meets
  rw [← ((bijective F h).1.iterate n).eq_iff,transport F h,← Function.iterate_add_apply]
  cases b
  · have e : turn F (F false x) = F true x := by simp [turn,h false _]
    simp only [slot,Bool.false_eq_true,ite_false,two_mul,Function.iterate_succ_apply']
    exact ((bijective F h).1.eq_iff (a := (turn F)^[n+n] y) (b := F false x)).symm.trans
      (by rw [e])
  · simp [slot,two_mul]
theorem reciprocal (x y : X) (n : ℕ) (b : Bool) :
    meets F x y n b ↔ meets F y x n b := by
  unfold meets
  exact ⟨fun e => by rw [e,h b _],fun e => by rw [e,h b _]⟩
omit h in
lemma decode (m : ℕ) : slot (m/2) (colour m) = m := by
  unfold slot colour
  split <;> simp_all <;> omega
theorem contact (x y : X) :
    (∃ n b, meets F x y n b) ↔ ∃ m, (turn F)^[m] y = F true x := by
  constructor
  · rintro ⟨n,b,e⟩;exact ⟨_,(half F h x y n b).mp e⟩
  · rintro ⟨m,e⟩
    exact ⟨m/2,colour m,(half F h _ _ _ _).mpr (by rw [decode,e])⟩
theorem exactTime {x y : X} {m : ℕ} (d : delay F x y m) :
    first F x y (m/2) ∧ meets F x y (m/2) (colour m) := by
  have atM := (half F h x y (m/2) (colour m)).mpr (by rw [decode,d.1])
  refine ⟨⟨⟨_,atM⟩,?_⟩,atM⟩
  intro j lt b g
  exact d.2 (slot j b) (by unfold slot;split <;> omega) ((half F h x y j b).mp g)
theorem unique {x y : X} (free : Function.Injective (fun k : ℕ => (turn F)^[k] y))
    {i j : ℕ} {a b : Bool} (s : meets F x y i a) (r : meets F x y j b) :
    i = j ∧ a = b := by
  have e : slot i a = slot j b :=
    free (((half F h _ _ _ _).mp s).trans ((half F h _ _ _ _).mp r).symm)
  cases a <;> cases b <;> simp [slot] at * <;> omega
theorem ceiling {x y : X} {m p : ℕ} (pos : 0 < p)
    (per : (turn F)^[p] y = y) (d : delay F x y m) :
    first F x y (m/2) ∧ m/2 ≤ (p-1)/2 := by
  refine ⟨(exactTime F h d).1,?_⟩
  have u : m < p := by
    by_contra! a
    apply d.2 (m-p) (by omega)
    have k := d.1
    rw [← Nat.sub_add_cancel a,Function.iterate_add_apply,per] at k
    exact k
  omega
theorem sharp {y : X} {p : ℕ} (pos : 0 < p)
    (base : ∀ i, 0 < i → i < p → (turn F)^[i] y ≠ y) :
    ∃ x, first F x y ((p-1)/2) := by
  let x := F true ((turn F)^[p-1] y)
  have d : delay F x y (p-1) := by
    unfold delay x
    rw [h true _]
    refine ⟨rfl,?_⟩
    intro j hj e
    apply base (p-1-j) (by omega) (by omega)
    apply (bijective F h).1.iterate j
    rw [← Function.iterate_add_apply,show j+(p-1-j)=p-1 by omega,e]
  exact ⟨x,(exactTime F h d).1⟩
theorem repeats {x y : X} {n p : ℕ} {b : Bool} (per : (turn F)^[p] y = y)
    (e : meets F x y n b) : meets F x y (n+p) b := by
  rw [half F h]
  have k : slot (n+p) b = slot n b + p + p := by cases b <;> simp [slot] <;> omega
  rw [k,Function.iterate_add_apply,per,Function.iterate_add_apply,per]
  exact (half F h _ _ _ _).mp e
theorem finitePeriod [Finite X] (y : X) : ∃ p : ℕ, 0 < p ∧ (turn F)^[p] y = y := by
  by_contra! g
  apply not_injective_infinite_finite (fun i : ℕ => (turn F)^[i] y)
  have ne (i j : ℕ) (lt : i < j) : (turn F)^[i] y ≠ (turn F)^[j] y := by
    intro e
    apply g (j-i) (by omega)
    apply (bijective F h).1.iterate i
    rw [← Function.iterate_add_apply,show i+(j-i)=j by omega,e]
  intro i j e
  exact le_antisymm (le_of_not_gt (fun a => ne _ _ a e.symm)) (le_of_not_gt (fun a => ne _ _ a e))
omit h in
theorem hexagon : (∀ x y : Fin 6,
    (∃ n : Fin 2, ∃ b, meets (fun u => (Return.pairing u).mate) x y n.val b) ↔
      x.val % 2 ≠ y.val % 2) ∧
    (∀ y : Fin 6, (turn (fun u => (Return.pairing u).mate))^[3] y = y) := by
  unfold meets
  decide +kernel
-- audit lines
#print axioms bijective
#print axioms reflect
#print axioms transport
#print axioms half
#print axioms reciprocal
#print axioms decode
#print axioms contact
#print axioms exactTime
#print axioms unique
#print axioms ceiling
#print axioms sharp
#print axioms repeats
#print axioms finitePeriod
#print axioms hexagon
