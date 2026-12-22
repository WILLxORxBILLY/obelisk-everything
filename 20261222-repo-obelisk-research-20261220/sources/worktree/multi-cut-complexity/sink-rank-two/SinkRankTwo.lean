import Obelisk.Recovery
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Fintype.BigOperators
namespace SinkTwo
open Function
open scoped Classical
noncomputable section
abbrev K := ZMod 2
def sg (x : K) : ℤ := if x=0 then 1 else -1
theorem bit (x : K) : x=0 ∨ x=1 := by revert x; decide +kernel
@[simp] theorem two (x : K) : x+x=0 := CharTwo.add_self_eq_zero _
theorem parity (x y z : K)
    (e : (sg x - sg y - 2*(if z=0 then 0 else 1)) % 4 = 0) : x=y+z := by
  rcases bit x with rfl|rfl <;> rcases bit y with rfl|rfl <;>
    rcases bit z with rfl|rfl <;> revert e <;> decide +kernel

variable {T : Type} [AddCommGroup T] [Fintype T]
def pol (p : T → K) (x y : T) := p (x+y) + p x + p y + p 0

omit [Fintype T] in
theorem prodPol (a b : T →+ K) (c d : K) (x y : T) :
    pol (fun z => (a z+c)*(b z+d)) x y = a x*b y+a y*b x := by
  simp only [pol,map_add,map_zero,zero_add,add_mul,mul_add]
  calc
    _ = a x*b y+a y*b x +
        (a x*b x+a x*b x) + (a y*b y+a y*b y) +
        (a x*d+a x*d) + (a y*d+a y*d) +
        (c*b x+c*b x) + (c*b y+c*b y) + (c*d+c*d) + (c*d+c*d) := by abel
    _ = _ := by simp

variable {G : Type} [Fintype G]
def unit (i : G) : G → K := fun j => if i=j then 1 else 0
abbrev active (W : Set (G → K)) := {i : G // unit i ∈ W}
def supported (W : Set (G → K)) (j : G) := ∃ u ∈ W, u j ≠ 0

/-- The one-omission tests can carry at most two bits of polar row per feasible index. -/
theorem polarBound (W : Set (G → K)) (P D : T → K)
    (a b : active W → T →+ K) (c d : active W → K)
    (h : ∀ t, let z := ∑ i, (a i t+c i)*(b i t+d i)
              (sg (D t)-sg (P t)-2*(if z=0 then 0 else 1)) % 4 = 0) :
    Fintype.card (Set.range (pol (fun t => P t + D t))) ≤
      2^(2*Fintype.card (active W)) := by
  let A (i : active W) (t : T) := (a i t+c i)*(b i t+d i)
  have e : (fun t => P t+D t) = (fun t => ∑ i, A i t) := by
    funext t
    have r : D t = P t + ∑ i, A i t := parity _ _ _ (h t)
    rw [r,← add_assoc,two,zero_add]
  rw [e]
  let read (x : T) (i : active W) := (a i x,b i x)
  let decode (l : active W → K × K) (y : T) :=
    ∑ i, ((l i).1*b i y+a i y*(l i).2)
  have sur : Set.range (pol (fun t => ∑ i, A i t)) ⊆ Set.range decode := by
    rintro _ ⟨x,rfl⟩
    refine ⟨read x,?_⟩
    funext y
    change (∑ i, (a i x*b i y+a i y*b i x)) = _
    unfold pol
    rw [← Finset.sum_add_distrib,← Finset.sum_add_distrib,← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => (prodPol (a i) (b i) (c i) (d i) x y).symm
  have r := (Fintype.card_le_of_injective _ (Set.inclusion_injective sur)).trans
    (Fintype.card_range_le decode)
  rw [Fintype.card_fun,Fintype.card_prod,ZMod.card] at r
  rw [pow_mul]
  exact r

theorem rigid (W : Set (G → K)) (r : ℕ) (size : Fintype.card W = 2^r)
    (zero : 0 ∈ W) (closed : ∀ u ∈ W, ∀ v ∈ W, u+v ∈ W)
    (P D : T → K) (a b : active W → T →+ K) (c d : active W → K)
    (h : ∀ t, let z := ∑ i, (a i t+c i)*(b i t+d i)
              (sg (D t)-sg (P t)-2*(if z=0 then 0 else 1)) % 4 = 0)
    (large : r=0 ∨ 2^(2*(r-1)) < Fintype.card (Set.range (pol (fun t => P t+D t)))) :
    Fintype.card (active W) = r ∧
    (∀ j, supported W j ↔ unit j ∈ W) ∧
    Fintype.card {j // ¬ supported W j} + r = Fintype.card G := by
  classical
  have le : r ≤ Fintype.card (active W) := by
    rcases large with hz | hl
    · omega
    have l := hl.trans_le (polarBound W P D a b c d h)
    rw [Nat.pow_lt_pow_iff_right (by decide +kernel : 1 < 2)] at l
    omega
  let F (l : active W → K) (j : G) := if hj : unit j ∈ W then l ⟨j,hj⟩ else 0
  have mem (l : active W → K) : F l ∈ W := by
    have all (s : Finset G) : (fun j => if j ∈ s then F l j else 0) ∈ W := by
      induction s using Finset.induction_on with
      | empty => simp only [Finset.notMem_empty,ite_false]; exact zero
      | @insert j s hj ih =>
        have one : (fun k => if k=j then F l j else 0) ∈ W := by
          by_cases ez : F l j = 0
          · simp only [ez,ite_self]; exact zero
          have m : unit j ∈ W := by
            by_contra no
            exact ez (by simp [F,no])
          have eq : (fun k => if k=j then F l j else 0) = unit j := by
            funext k
            simp [unit,eq_comm,(bit _).resolve_left ez]
          rwa [eq]
        convert closed _ ih _ one using 1
        funext k
        by_cases ek : k=j
        · subst k; simp [hj]
        · simp [ek]
    simpa using all Finset.univ
  let put (l : active W → K) : W := ⟨F l,mem l⟩
  have inj : Injective put := by
    intro l m eq
    funext j
    have e := congrFun (congrArg Subtype.val eq) j.val
    simpa [put,F,j.property] using e
  have up := Fintype.card_le_of_injective _ inj
  rw [size,Fintype.card_fun,ZMod.card,Nat.pow_le_pow_iff_right (by decide +kernel : 1 < 2)] at up
  have card : Fintype.card (active W) = r := by omega
  have sur := ((Fintype.bijective_iff_injective_and_card put).mpr
    ⟨inj,by rw [size,Fintype.card_fun,ZMod.card,card]⟩).2
  have eq (j : G) : supported W j ↔ unit j ∈ W := by
    constructor
    · rintro ⟨u,hu,e⟩
      obtain ⟨l,hl⟩ := sur ⟨u,hu⟩
      have t : F l j = u j := congrFun (congrArg Subtype.val hl) j
      by_contra no
      exact e (t.symm.trans (by simp [F,no]))
    · exact fun e => ⟨unit j,e,by simp [unit]⟩
  refine ⟨card,eq,?_⟩
  have same : supported W = (fun j => unit j ∈ W) := funext fun j => propext (eq j)
  rw [same,← card,add_comm]
  have small := Fintype.card_subtype_le (fun j => unit j ∈ W)
  rw [Fintype.card_subtype_compl]
  exact Nat.add_sub_of_le small

omit [Fintype G] in
theorem routed (W : Set (G → K)) (b : G → K)
    (top : (fun j => b j+1) ∈ W) (j : G) (dead : ¬supported W j) :
    b j = 1 := by
  rcases bit (b j) with e|e
  · exact (dead ⟨_,top,by simp [e]⟩).elim
  · exact e

-- Congruence for one omitted gate. Its sign may depend arbitrarily on frequency.
def val (z : K) : ℤ := if z=0 then 0 else 1
theorem sumParity {I : Type} (s : Finset I) (v : I → K) (eps : I → ℤ)
    (sign : ∀ i, eps i = 1 ∨ eps i = -1) :
    ((∑ i ∈ s, eps i * val (v i)) - val (∑ i ∈ s, v i)) % 2 = 0 := by
  induction s using Finset.induction_on with
  | empty => simp [val]
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi,Finset.sum_insert hi]
    rcases sign i with h|h <;> rcases bit (v i) with e|e <;>
      rcases bit (∑ j ∈ s, v j) with r|r <;>
      rw [r] at ih <;> rw [e,h,r] <;> simp [val] at ih ⊢ <;> omega

/-- Sharp cardinal threshold: strict excess over the previous even polar rank suffices.
    The congruence is supplied as the top sign plus signed single omissions and a tail. -/
theorem signedRigid (W : Set (G → K)) (r : ℕ) (size : Fintype.card W = 2^r)
    (zero : 0 ∈ W) (closed : ∀ u ∈ W, ∀ v ∈ W, u+v ∈ W)
    (P D : T → K) (a b : active W → T →+ K) (c d : active W → K)
    (eps : T → active W → ℤ) (sign : ∀ t i, eps t i = 1 ∨ eps t i = -1)
    (h : ∀ t, ∃ z : ℤ, sg (D t) = sg (P t) +
      2 * (∑ i, eps t i * val ((a i t+c i)*(b i t+d i))) + 4*z)
    (large : r=0 ∨ 2^(2*(r-1)) < Fintype.card (Set.range (pol (fun t => P t+D t))))
    (out : G → K) (top : (fun j => out j+1) ∈ W) :
    Fintype.card (active W) = r ∧ (∀ j, supported W j ↔ unit j ∈ W) ∧
    Fintype.card {j // ¬ supported W j} + r = Fintype.card G ∧
    ∀ j, ¬supported W j → out j = 1 := by
  have mod4 (t : T) :
      (sg (D t) - sg (P t) - 2*val (∑ i, (a i t+c i)*(b i t+d i))) % 4 = 0 := by
    obtain ⟨z,hz⟩ := h t
    have hh := sumParity Finset.univ (fun i => (a i t+c i)*(b i t+d i)) (eps t) (sign t)
    omega
  obtain ⟨a1,a2,a3⟩ := rigid W r size zero closed P D a b c d mod4 large
  exact ⟨a1,a2,a3,routed W out top⟩

open Finset
theorem sgAdd (a b : K) : sg (a+b) = sg a * sg b := by
  rcases bit a with rfl|rfl <;> rcases bit b with rfl|rfl <;> decide +kernel
theorem sgSum {I : Type} (s : Finset I) (f : I → K) :
    sg (∑ i ∈ s, f i) = ∏ i ∈ s, sg (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [sg]
  | @insert i s hi ih => rw [sum_insert hi,prod_insert hi,sgAdd,ih]

theorem orth (f : T → K) (h : ∀ x y, f (x+y) = f x + f y) :
    (∑ x, sg (f x)) = if f=0 then (Fintype.card T : ℤ) else 0 := by
  split
  · subst f; simp [sg]
  · rename_i ne
    obtain ⟨u,hu⟩ : ∃ u, f u ≠ 0 := by
      by_contra! hn
      exact ne (funext hn)
    have e := Equiv.sum_comp (Equiv.addRight u) (fun x => sg (f x))
    simp only [Equiv.coe_addRight,h,sgAdd,(bit _).resolve_left hu,
      show sg 1 = -1 by decide +kernel,mul_neg, mul_one,sum_neg_distrib] at e
    omega

abbrev Pair := K × K
abbrev X (n : ℕ) := Fin n → K
abbrev V (n s : ℕ) := X n × X s
abbrev L (s : ℕ) := Fin s → Pair
def inner (p q : Pair) := p.1*q.1 + p.2*q.2
def piece (l : Pair) (y : K) := if l=0 then 2 * sg y else 0
def block (a : Pair) (y : K) (l : Pair) :=
  sg (l.1*l.2 + inner l a + y) * (piece l y + 1)
theorem four (a : Pair) (y : K) :
    (if y=a.1*a.2 then (4:ℤ) else 0) = ∑ l, block a y l := by
  rcases a with ⟨u,v⟩
  rcases bit u with rfl|rfl <;> rcases bit v with rfl|rfl <;>
    rcases bit y with rfl|rfl <;> decide +kernel

variable {n s : ℕ}
def dot (x y : X n) := ∑ i, x i*y i
theorem dotAdd (x y z : X n) : dot (x+y) z = dot x z + dot y z := by
  simp [dot,add_mul,sum_add_distrib]
theorem dotRight (x y z : X n) : dot x (y+z) = dot x y + dot x z := by
  simp [dot,mul_add,sum_add_distrib]

/-- Linear operand rows on the concatenated input and wire vector, with constants separate.
    The run field supplies a forward evaluation, uniqueness follows from triangularity. -/
structure Dag (n s : ℕ) where
  row : Fin s → V n s →+ Pair
  d : L s
  p : X n
  b : X s
  e : K
  tri : ∀ i x y z, (∀ j : Fin s, j < i → y j = z j) → row i (x,y) = row i (x,z)
  run : X n → X s
  ok : ∀ x i, run x i = (row i (x,run x)+d i).1 * (row i (x,run x)+d i).2

namespace Dag
variable (D : Dag n s)
def z (w : V n s) (i : Fin s) := D.row i w + D.d i
def base (t : X n) (w : V n s) := dot (t+D.p) w.1 + dot D.b w.2
def walsh (t : X n) := ∑ x : X n, sg (D.e + D.base t (x,D.run x))
def M (l : L s) (w : V n s) := ∑ i, inner (l i) (D.row i w)
def phase (l : L s) := D.e + ∑ i, ((l i).1*(l i).2 + inner (l i) (D.d i))
def mask (m : Finset (Fin s)) (y : X s) := ∑ i ∈ m, y i
def rhs (t : X n) (m : Finset (Fin s)) (w : V n s) :=
  D.base t w + (∑ i, w.2 i) + mask m w.2
def passes (m : Finset (Fin s)) (l : L s) := ∀ i ∈ m, l i = 0
def coeff (t : X n) (m : Finset (Fin s)) (l : L s) : ℤ :=
  if passes m l ∧ D.M l = D.rhs t m then sg (D.phase l) else 0
def layer (t : X n) (m : Finset (Fin s)) := ∑ l, D.coeff t m l
def series (t : X n) := ∑ m ∈ (univ : Finset (Fin s)).powerset, 2^m.card * D.layer t m

theorem unique (x : X n) (y : X s)
    (hy : ∀ i, y i = (D.z (x,y) i).1 * (D.z (x,y) i).2) : y = D.run x := by
  funext i
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    rw [hy i,D.ok x i]
    unfold z
    rw [D.tri i x y (D.run x) ih]

theorem MAdd (l k : L s) : D.M (l+k) = D.M l + D.M k := by
  funext w
  simp only [M,Pi.add_apply,inner,Prod.fst_add,Prod.snd_add,add_mul,sum_add_distrib]
  abel

theorem prodCheck (w : V n s) :
    (∏ i, if w.2 i=(D.z w i).1*(D.z w i).2 then (4:ℤ) else 0) =
    if w.2=D.run w.1 then (4:ℤ)^s else 0 := by
  rcases w with ⟨x,y⟩
  change _ = if y = D.run x then _ else _
  split
  · subst y
    simp only [z,← D.ok,ite_true,prod_const,card_univ,Fintype.card_fin]
  · rename_i ne
    have no : ¬∀ i, y i=(D.z (x,y) i).1*(D.z (x,y) i).2 :=
      fun h => ne (D.unique x y h)
    push Not at no
    obtain ⟨i,hi⟩ := no
    exact prod_eq_zero (mem_univ i) (ite_eq_right hi)

theorem pieces (m : Finset (Fin s)) (l : L s) (y : X s) :
    (∏ i ∈ m, piece (l i) (y i)) =
      if passes m l then 2^m.card * sg (mask m y) else 0 := by
  split
  · rename_i h
    unfold mask
    rw [sgSum,← prod_const,← prod_mul_distrib]
    exact prod_congr rfl fun i hi => by simp [piece,h i hi]
  · rename_i h
    unfold passes at h
    push Not at h
    obtain ⟨i,hi,ne⟩ := h
    exact prod_eq_zero hi (by simp [piece,ne])

def term (t : X n) (m : Finset (Fin s)) (l : L s) (w : V n s) : ℤ :=
  if passes m l then
    2^m.card * sg (D.phase l) * sg (D.M l w + D.rhs t m w) else 0

theorem localExpand (t : X n) (w : V n s) (l : L s) :
    sg (D.e + D.base t w) * (∏ i, block (D.z w i) (w.2 i) (l i)) =
    ∑ m ∈ (univ : Finset (Fin s)).powerset, D.term t m l w := by
  unfold block
  rw [prod_mul_distrib,prod_add_one,← sgSum,← mul_assoc,← sgAdd, mul_sum]
  refine sum_congr rfl fun m _ => ?_
  rw [pieces]
  unfold term
  split
  · have a : D.e + D.base t w +
        ∑ i, ((l i).1*(l i).2 + inner (l i) (D.z w i) + w.2 i) =
        D.phase l + (D.M l w + (D.base t w + ∑ i, w.2 i)) := by
      simp only [phase,M,z,inner,Prod.fst_add,Prod.snd_add,mul_add,sum_add_distrib]
      abel
    rw [a,rhs,sgAdd,sgAdd,sgAdd (D.M l w) (_ + mask m w.2),
      sgAdd (_ + ∑ i, w.2 i) (mask m w.2)]
    ring
  · rw [mul_zero]

theorem termSum (t : X n) (m : Finset (Fin s)) (l : L s) :
    (∑ w, D.term t m l w) = Fintype.card (V n s) * (2^m.card * D.coeff t m l) := by
  have h : ∀ x y : V n s, D.M l (x+y) + D.rhs t m (x+y) =
      (D.M l x+D.rhs t m x)+(D.M l y+D.rhs t m y) := by
    intro x y
    simp only [M,inner,map_add,Prod.fst_add,Prod.snd_add,mul_add,rhs,base,dotRight,
      mask,Pi.add_apply,sum_add_distrib]
    abel
  have iff0 : (fun w => D.M l w + D.rhs t m w) = 0 ↔ D.M l = D.rhs t m := by
    constructor
    · intro e
      funext w
      have g : D.M l w + D.rhs t m w = 0 := congrFun e w
      exact add_right_cancel (g.trans (two _).symm)
    · intro e; funext w; rw [e,two]; rfl
  by_cases a : passes m l
  · simp only [term,coeff,a,ite_true,true_and,← mul_sum]
    rw [orth (fun w => D.M l w+D.rhs t m w) h, if_congr iff0 rfl rfl]
    split <;> ring
  · simp [term,coeff,a]

theorem expansion (t : X n) :
    (4:ℤ)^s * D.walsh t = (Fintype.card (V n s) : ℤ) * D.series t := by
  let kernel (w : V n s) := sg (D.e + D.base t w) *
    (∏ i, if w.2 i=(D.z w i).1*(D.z w i).2 then (4:ℤ) else 0)
  have hx : (∑ w, kernel w) = 4^s * D.walsh t := by
    rw [Fintype.sum_prod_type]
    simp only [kernel,prodCheck,mul_ite,mul_zero,walsh,mul_sum]
    refine sum_congr rfl fun x _ => ?_
    rw [sum_ite_eq',ite_eq_left (mem_univ _),mul_comm]
  rw [← hx]
  simp only [kernel,four,Fintype.prod_sum (κ := fun _ : Fin s => Pair),mul_sum,localExpand]
  rw [sum_comm]
  simp_rw [show ∀ l : L s, (∑ w, ∑ m ∈ (univ : Finset (Fin s)).powerset, D.term t m l w) =
    ∑ m ∈ (univ : Finset (Fin s)).powerset, ∑ w, D.term t m l w from fun _ => sum_comm]
  rw [sum_comm]
  simp only [termSum,series,layer,mul_sum]

theorem normalized (hs : s ≤ n) (t : X n) :
    D.walsh t = (2:ℤ)^(n-s) * D.series t := by
  apply mul_left_cancel₀ (show (4:ℤ)^s ≠ 0 from pow_ne_zero _ (by decide +kernel))
  rw [expansion,← mul_assoc]
  congr 1
  simp only [V,X,K,Fintype.card_prod,Fintype.card_fun,Fintype.card_fin,ZMod.card,
    Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]
  rw [show (4:ℤ) = 2^2 by decide +kernel,← pow_mul,← pow_add,← pow_add]
  congr 1
  omega

theorem logTwo (t : X n) :
    4 ∣ D.series t - (D.layer t ∅ + 2 * ∑ i : Fin s, D.layer t {i}) := by
  let u := (univ : Finset (Fin s)).powerset
  let g (m : Finset (Fin s)) :=
    (if m=∅ then D.layer t ∅ else 0) +
    2 * ∑ i : Fin s, if m={i} then D.layer t {i} else 0
  have eq : (∑ m ∈ u, g m) = D.layer t ∅ + 2 * ∑ i : Fin s, D.layer t {i} := by
    unfold g
    rw [sum_add_distrib,← mul_sum,sum_comm]
    simp [u]
  rw [← eq,series,← sum_sub_distrib]
  apply dvd_sum
  intro m _
  by_cases e : m = ∅
  · subst m; simp [g]
  by_cases d : m.card = 1
  · obtain ⟨i,rfl⟩ := card_eq_one.mp d
    simp [g]
  have ne : ∀ i, m ≠ {i} := fun i hi => d (by simp [hi])
  simp only [g,e,ne,↓reduceIte,sum_const_zero,mul_zero,add_zero,sub_zero]
  have h := card_pos.mpr (nonempty_iff_ne_empty.mpr e)
  exact dvd_mul_of_dvd_left (show (4:ℤ) ∣ 2^m.card from
    pow_dvd_pow (2:ℤ) (show 2 ≤ m.card by omega)) _

theorem sgUnit (x : K) : sg x = 1 ∨ sg x = -1 := by
  unfold sg; split <;> simp

theorem singleton (t : X n) (odd : D.series t % 2 = 1) :
    Injective D.M ∧ ∃ l, D.M l = D.rhs t ∅ := by
  obtain ⟨z,hz⟩ := D.logTwo t
  have odd0 : D.layer t ∅ % 2 = 1 := by omega
  let A := D.rhs t ∅
  have existsL : ∃ l, D.M l = A := by
    by_contra! no
    have zero : D.layer t ∅ = 0 := by
      unfold layer
      exact sum_eq_zero fun l _ => by simp [coeff,show D.M l ≠ D.rhs t ∅ from no l]
    omega
  refine ⟨?_,existsL⟩
  intro l k eq
  by_contra ne
  let v := l+k
  have hv : D.M v = 0 := by
    rw [show v=l+k from rfl,MAdd,eq]
    funext w
    exact two _
  obtain ⟨i,hi⟩ : ∃ i, l i ≠ k i := by
    by_contra! he; exact ne (funext he)
  obtain ⟨p,hp⟩ : ∃ p : Pair → K, (∀ a b, p (a+b) = p a + p b) ∧ p (v i) = 1 := by
    have diff (a b : K) (h : a ≠ b) : a+b=1 :=
      (bit _).resolve_left fun e => h (add_right_cancel (e.trans (two _).symm))
    by_cases h : (l i).1=(k i).1
    · exact ⟨Prod.snd,fun _ _ => rfl,diff _ _ fun e => hi (Prod.ext h e)⟩
    · exact ⟨Prod.fst,fun _ _ => rfl,diff _ _ h⟩
  let f (q : L s) : ℤ := if D.M q=A then sg (p (q i)) else 0
  have neg (q : L s) : f (q+v) = - f q := by
    simp [f,MAdd,hv,hp.1,hp.2,sgAdd,show sg 1 = -1 by decide +kernel]
    split <;> simp
  have e := Equiv.sum_comp (Equiv.addRight v) f
  simp only [Equiv.coe_addRight,neg,sum_neg_distrib] at e
  have dvd : 2 ∣ D.layer t ∅ - ∑ q, f q := by
    rw [layer,← sum_sub_distrib]
    apply dvd_sum
    intro q _
    simp only [coeff,passes,notMem_empty,false_implies,implies_true,true_and,f,A]
    split
    · rcases sgUnit (D.phase q) with h|h <;> rcases sgUnit (p (q i)) with g|g <;> omega
    · simp
  omega

def Y (u : X s) (w : V n s) := dot u w.2
def W : Set (X s) := {u | ∃ l, D.M l = Y u}

theorem yadd (u v : X s) : Y (n:=n) (u+v) = Y u + Y v :=
  funext fun _ => dotAdd _ _ _
theorem Wzero : 0 ∈ D.W := by
  refine ⟨0,?_⟩
  funext w; simp [M,Y,inner,dot]
theorem Wadd (u : X s) (hu : u ∈ D.W) (v : X s) (hv : v ∈ D.W) :
    u+v ∈ D.W := by
  obtain ⟨l,hl⟩ := hu
  obtain ⟨k,hk⟩ := hv
  exact ⟨l+k,by rw [MAdd,hl,hk,yadd]⟩
theorem rhsOne (t : X n) (i : Fin s) : D.rhs t {i} = D.rhs t ∅ + Y (unit i) := by
  funext w
  simp [rhs,Y,mask,dot,unit,ite_mul]
theorem zeroTwo (a : V n s → K) : a+a=0 := funext fun _ => two _
theorem layerAt (t : X n) (m : Finset (Fin s)) (l : L s) (inj : Injective D.M)
    (hl : D.M l = D.rhs t m) :
    D.layer t m = if passes m l then sg (D.phase l) else 0 := by
  unfold layer
  rw [sum_eq_single l]
  · simp [coeff,hl]
  · intro k _ ne
    have h : D.M k ≠ D.rhs t m := fun e => ne (inj (e.trans hl.symm))
    simp [coeff,h]
  · simp

theorem off (t : X n) (l : L s) (hl : D.M l = D.rhs t ∅) (i : Fin s)
    (bad : unit i ∉ D.W) : D.layer t {i} = 0 := by
  apply sum_eq_zero
  intro k _
  have h : D.M k ≠ D.rhs t {i} := by
    intro e
    apply bad
    exact ⟨l+k,by rw [MAdd,hl,e,rhsOne,← add_assoc,zeroTwo,zero_add]⟩
  simp [coeff,h]

def Top (l : X n → L s) := ∀ t, D.M (l t) = D.rhs t ∅

theorem centered (l : X n → L s) (top : D.Top l) (inj : Injective D.M) (x y : X n) :
    l (x+y) + l 0 = (l x + l 0) + (l y + l 0) := by
  apply inj
  rw [MAdd,MAdd,MAdd,MAdd,top,top,top,top]
  funext w
  have aux (t : X n) : D.rhs t ∅ w + D.rhs 0 ∅ w = dot t w.1 := by
    have e : D.rhs t ∅ w = dot t w.1 + D.rhs 0 ∅ w := by
      simp only [rhs,base,zero_add,dotAdd,add_assoc]
    rw [e,add_assoc,two,add_zero]
  simp only [Pi.add_apply,aux,dotAdd]

theorem oneTest (l : X n → L s) (top : D.Top l) (inj : Injective D.M)
    (i : active D.W) :
    ∃ (a b : X n →+ K) (c d : K) (eps : X n → ℤ),
      (∀ t, eps t=1 ∨ eps t= -1) ∧
      ∀ t, D.layer t {i.val} = eps t * val ((a t+c)*(b t+d)) := by
  obtain ⟨k,hk⟩ := i.property
  let L0 : X n →+ L s := {
    toFun := fun t => l t+l 0
    map_zero' := by funext j; exact Prod.ext (two _) (two _)
    map_add' := D.centered l top inj }
  let a : X n →+ K := {
    toFun := fun t => (L0 t i).1
    map_zero' := by simp
    map_add' := by intros; simp }
  let b : X n →+ K := {
    toFun := fun t => (L0 t i).2
    map_zero' := by simp
    map_add' := by intros; simp }
  refine ⟨a,b,(l 0 i).1 + (k i).1 + 1, (l 0 i).2 + (k i).2 + 1,
    fun t => sg (D.phase (l t+k)),fun _ => sgUnit _,?_⟩
  intro t
  have h : D.M (l t+k) = D.rhs t {i.val} := by rw [MAdd,top,hk,rhsOne]
  rw [D.layerAt t _ _ inj h]
  have ca : ∀ u v z : K, u+v+(v+z+1)=u+z+1 := by
    intro u v z
    rw [← add_assoc,← add_assoc,add_assoc u v v,two,add_zero]
  have test (x y : K) (e : ℤ) :
      (if x=0 ∧ y=0 then e else 0) = e * val ((x+1)*(y+1)) := by
    rcases bit x with rfl|rfl <;> rcases bit y with rfl|rfl <;> simp [val]
  simp only [passes,mem_singleton,forall_eq,Prod.ext_iff,Prod.fst_zero,Prod.snd_zero]
  change _ = _ * val ((((l t i).1+(l 0 i).1)+_) * (((l t i).2+(l 0 i).2)+_))
  rw [ca,ca]
  exact test _ _ _

theorem fromWalsh (hs : s ≤ n) (delta : X n → K)
    (spec : ∀ t, ∃ z : ℤ, D.walsh t = 2^(n-s) * (sg (delta t) + 4*z)) :
    Injective D.M ∧ ∃ l, D.Top l := by
  have step (t : X n) : Injective D.M ∧ ∃ a, D.M a = D.rhs t ∅ := by
    apply D.singleton
    obtain ⟨z,h⟩ := spec t
    rw [D.normalized hs] at h
    have he := mul_left_cancel₀ (show (2:ℤ)^(n-s) ≠ 0 from pow_ne_zero _ (by decide +kernel)) h
    rcases sgUnit (delta t) with h|h <;> omega
  choose l hl using fun t => (step t).2
  exact ⟨(step 0).1,l,hl⟩

structure Probe (n : ℕ) where
  a : X n →+ K
  b : X n →+ K
  c : K
  d : K
  eps : X n → ℤ

theorem package (l : X n → L s) (top : D.Top l) (inj : Injective D.M)
    (i : active D.W) : ∃ p : Probe n,
      (∀ t, p.eps t=1 ∨ p.eps t= -1) ∧
      ∀ t, D.layer t {i.val} = p.eps t * val ((p.a t+p.c)*(p.b t+p.d)) := by
  obtain ⟨a,b,c,d,e,h,g⟩ := D.oneTest l top inj i
  exact ⟨⟨a,b,c,d,e⟩,h,g⟩

theorem sumUnits (t : X n) (l : L s) (h : D.M l = D.rhs t ∅) :
    (∑ i : Fin s, D.layer t {i}) = ∑ i : active D.W, D.layer t {i.val} := by
  let I := univ.filter (fun i : Fin s => unit i ∈ D.W)
  have eq : (∑ i ∈ I, D.layer t {i}) = ∑ i : Fin s, D.layer t {i} := by
    apply sum_subset (subset_univ _)
    intro i _ ne
    exact D.off t _ h i (by simpa [I] using ne)
  rw [← eq]
  exact sum_subtype I (p:=fun i => unit i ∈ D.W) (by simp [I]) (fun i => D.layer t {i})

theorem contains {l : X n → L s} : D.Top l → (fun j => D.b j + 1) ∈ D.W := by
  intro top
  refine ⟨l D.p, (top D.p).trans ?_⟩
  funext w
  simp [rhs,base,dot,mask,Y,add_mul,sum_add_distrib]

theorem tail (A B C Z K : ℤ) (h : A=B+4*Z) (e : A-C=4*K) :
    B=C+4*(K-Z) := by omega

theorem congruence (hs : s ≤ n) (delta : X n → K)
    (spec : ∀ t, ∃ z : ℤ, D.walsh t = 2^(n-s) * (sg (delta t) + 4*z))
    (l : X n → L s) (top : D.Top l) (inj : Injective D.M)
    (p : active D.W → Probe n)
    (hp : ∀ i t, D.layer t {i.val} =
      (p i).eps t * val (((p i).a t+(p i).c)*((p i).b t+(p i).d))) :
    ∀ t, ∃ z : ℤ, sg (delta t) = sg (D.phase (l t)) +
      2 * (∑ i : active D.W, (p i).eps t *
        val (((p i).a t+(p i).c)*((p i).b t+(p i).d))) + 4*z := by
  intro t
  have zer : D.layer t ∅ = sg (D.phase (l t)) := by
    rw [D.layerAt _ _ _ inj (top t)]
    simp [passes]
  obtain ⟨z,h⟩ := spec t
  rw [D.normalized hs] at h
  have heq := mul_left_cancel₀ (show (2:ℤ)^(n-s) ≠ 0 from pow_ne_zero _ (by decide +kernel)) h
  obtain ⟨k,hk⟩ := D.logTwo t
  rw [zer,D.sumUnits t _ (top t)] at hk
  have one (i : active D.W) : D.layer t {i.val} =
      (p i).eps t * val (((p i).a t+(p i).c)*((p i).b t+(p i).d)) := hp i t
  have summ : (∑ i : active D.W, D.layer t {i.val}) =
      ∑ i : active D.W, (p i).eps t * val (((p i).a t+(p i).c)*((p i).b t+(p i).d)) :=
    sum_congr rfl fun i _ => one i
  rw [summ] at hk
  exact ⟨k-z,tail _ _ _ _ _ heq hk⟩

-- Keep the generic Fintype instances of signedRigid when specializing to word spaces.
def rowTest (P D : T → K) (r : ℕ) :=
  r=0 ∨ 2^(2*(r-1)) < Fintype.card (Set.range (pol (fun t => P t+D t)))
def spaceSize (U : Set (G → K)) (r : ℕ) := Fintype.card U = 2^r
def terminal (U : Set (G → K)) (r : ℕ) (out : G → K) :=
  Fintype.card (active U) = r ∧ (∀ j, supported U j ↔ unit j ∈ U) ∧
  Fintype.card {j // ¬supported U j} + r = Fintype.card G ∧
  ∀ j, ¬supported U j → out j = 1

theorem gateRigidity (hs : s ≤ n) (delta : X n → K)
    (spec : ∀ t, ∃ z : ℤ, D.walsh t = 2^(n-s) * (sg (delta t) + 4*z))
    (r : ℕ) (size : spaceSize D.W r)
    (large : ∀ l, D.Top l → rowTest (fun t => D.phase (l t)) delta r) :
    terminal D.W r D.b := by
  obtain ⟨inj,l,top⟩ := D.fromWalsh hs delta spec
  choose p h using D.package l top inj
  exact signedRigid (T:=X n) (G:=Fin s) D.W r size D.Wzero D.Wadd
    (fun t => D.phase (l t)) delta (fun i => (p i).a) (fun i => (p i).b)
    (fun i => (p i).c) (fun i => (p i).d)
    (fun t i => (p i).eps t) (fun t i => (h i).1 t)
    (D.congruence hs delta spec l top inj p (fun i => (h i).2))
    (large l top) D.b (D.contains top)
end Dag

namespace PairCase
abbrev Freq := Pair × Pair × Pair × Pair
def q (x : Pair) := x.1*x.2
def mode (m : Bool) : K := if m then 1 else 0
def value (m : Bool) (h x y z : Pair) :=
  if h=(1,1) then q x + q y + q z else mode m * x.1
def spectrum (m : Bool) (t : Freq) : ℤ :=
  ∑ h : Pair, ∑ x : Pair, ∑ y : Pair, ∑ z : Pair,
    sg (inner t.1 h + (value m h x y z +
      (inner t.2.1 x + (inner t.2.2.1 y + inner t.2.2.2 z))))
def low (t : Freq) := sg (inner t.1 (1,1)) * sg (q t.2.1) *
  sg (q t.2.2.1) * sg (q t.2.2.2)
def high (m : Bool) (t : Freq) : ℤ :=
  (∑ h : Pair, if h=(1,1) then 0 else sg (inner t.1 h)) *
    (if t.2.1=(mode m,0) then 1 else 0) *
    (if t.2.2.1=0 then 1 else 0) * (if t.2.2.2=0 then 1 else 0)

theorem quadratic (t : Pair) : (∑ x, sg (q x + inner t x)) = 2 * sg (q t) := by
  rcases t with ⟨a,b⟩
  rcases bit a with rfl|rfl <;> rcases bit b with rfl|rfl <;> decide +kernel
theorem linear (t : Pair) (u : K) : (∑ x : Pair, sg (u*x.1 + inner t x)) =
    4 * (if t=(u,0) then 1 else 0) := by
  rcases t with ⟨a,b⟩
  rcases bit a with rfl|rfl <;> rcases bit b with rfl|rfl <;>
    rcases bit u with rfl|rfl <;> decide +kernel

theorem split3 (c : K) (f g h : Pair → K) :
    (∑ x, ∑ y, ∑ z, sg (c + (f x + (g y + h z)))) =
    sg c * ((∑ x, sg (f x)) * ((∑ y, sg (g y)) * (∑ z, sg (h z)))) := by
  simp only [sgAdd,← mul_sum,← sum_mul]

theorem formula (m : Bool) (t : Freq) :
    spectrum m t = 8 * low t + 64 * high m t := by
  let main := fun h : Pair => if h=(1,1) then 8*low t else 0
  let side := fun h : Pair => (if h=(1,1) then 0 else sg (inner t.1 h)) *
    (if t.2.1=(mode m,0) then 1 else 0) *
    (if t.2.2.1=0 then 1 else 0) * (if t.2.2.2=0 then 1 else 0)
  have eq : 8*low t + 64*high m t = ∑ h, (main h + 64*side h) := by
    simp only [main,side,sum_add_distrib,← mul_sum,← sum_mul,high]
    simp
  rw [eq,spectrum]
  apply sum_congr rfl
  intro h _
  by_cases e : h=(1,1)
  · subst h
    have aux (x y z : Pair) :
        value m (1,1) x y z + (inner t.2.1 x + (inner t.2.2.1 y + inner t.2.2.2 z)) =
        (q x + inner t.2.1 x) + ((q y + inner t.2.2.1 y) + (q z + inner t.2.2.2 z)) := by
      simp only [value,ite_true]
      abel
    simp only [aux]
    rw [split3 _ (fun x => q x + inner t.2.1 x)
      (fun y => q y + inner t.2.2.1 y) (fun z => q z + inner t.2.2.2 z)]
    simp only [quadratic,main,side,ite_true,low]
    ring
  · have aux (x y z : Pair) :
        value m h x y z + (inner t.2.1 x + (inner t.2.2.1 y + inner t.2.2.2 z)) =
        (mode m*x.1 + inner t.2.1 x) + ((0*y.1 + inner t.2.2.1 y) + (0*z.1 + inner t.2.2.2 z)) := by
      simp [value,e,add_assoc]
    simp only [aux]
    rw [split3 _ (fun x => mode m*x.1 + inner t.2.1 x)
      (fun y => 0*y.1 + inner t.2.2.1 y) (fun z => 0*z.1 + inner t.2.2.2 z)]
    simp only [linear,main,side,e,↓reduceIte,show ((0,0) : Pair)=0 from rfl]
    ring

def short (m : Bool) (t : Freq) := (spectrum m t / 8) % 8
def extra (m : Bool) := decide ((spectrum m 0 / 8) % 16 = 9)
theorem same : short false = short true := by
  funext t
  unfold short
  rw [formula,formula]
  omega
theorem repairBit (m : Bool) : extra m = !m := by
  unfold extra
  rw [formula]
  cases m <;> decide +kernel

def recover {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

theorem collisionRepair {Y : Type} (r : Bool → Y) (h : r false = r true) :
    let obs := fun m => (short m,r m)
    (¬ recover obs (fun m => !m)) ∧
    (∀ {A : Type} (p : Bool → A), recover (fun m => (obs m,p m)) (fun m => !m) →
      p false ≠ p true) ∧
    recover (fun m => (obs m,extra m)) (fun m => !m) := by
  intro obs
  have e : obs false = obs true := Prod.ext same h
  refine ⟨fun z => ?_,?_,?_⟩
  · have no := (Obelisk.recovery_iff_constant_on_fibres _ _).mp z false true e
    contradiction
  · intro A p hp ep
    have no := (Obelisk.recovery_iff_constant_on_fibres _ _).mp hp false true (Prod.ext e ep)
    contradiction
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j eq
    exact (repairBit i).symm.trans ((congrArg Prod.snd eq).trans (repairBit j))
end PairCase
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms signedRigid
#print axioms Dag.unique
#print axioms Dag.expansion
#print axioms Dag.normalized
#print axioms Dag.logTwo
#print axioms Dag.singleton
#print axioms Dag.oneTest
#print axioms Dag.congruence
#print axioms Dag.fromWalsh
#print axioms Dag.gateRigidity
#print axioms PairCase.formula
#print axioms PairCase.same
#print axioms PairCase.repairBit
#print axioms PairCase.collisionRepair
end
end SinkTwo
