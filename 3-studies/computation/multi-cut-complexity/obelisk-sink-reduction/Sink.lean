import Obelisk.Recovery
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Abel

namespace Sink
open Function
open scoped Classical
noncomputable section
abbrev K := ZMod 2
def sg (x : K) : ℤ := if x=0 then 1 else -1
theorem bit (x : K) : x=0 ∨ x=1 := by revert x; decide
@[simp] theorem two (x : K) : x+x=0 := CharTwo.add_self_eq_zero _
theorem parity (x y z : K)
    (e : (sg x - sg y - 2*(if z=0 then 0 else 1)) % 4 = 0) : x=y+z := by
  rcases bit x with rfl|rfl <;> rcases bit y with rfl|rfl <;>
    rcases bit z with rfl|rfl <;> revert e <;> decide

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
    rw [Nat.pow_lt_pow_iff_right (by decide : 1 < 2)] at l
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
  rw [size,Fintype.card_fun,ZMod.card,Nat.pow_le_pow_iff_right (by decide : 1 < 2)] at up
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

-- An elementary finite Walsh collision. False selects f and true selects g.
abbrev Five := Bool × Bool × Bool × Bool × Bool
def family (mode : Bool) (x : Five) : Bool :=
  let (a,b,c,d,e) := x
  if a then xor (b && c) (d && e) else mode && b
def dot (x t : Five) : Bool :=
  let (a,b,c,d,e) := x
  let (p,q,r,s,u) := t
  xor (a && p) (xor (b && q) (xor (c && r) (xor (d && s) (e && u))))
def both (f : Bool → ℤ) := f false + f true
def walsh (mode : Bool) (t : Five) : ℤ :=
  both fun a => both fun b => both fun c => both fun d => both fun e =>
    let x := (a,b,c,d,e)
    if xor (family mode x) (dot x t) then -1 else 1

def short (m : Bool) (t : Five) := (walsh m t / 4) % 4
def origin : Five := (false,false,false,false,false)
def extra (m : Bool) := decide ((walsh m origin / 4) % 8 = 5)
set_option maxHeartbeats 2000000 in
theorem sameSpectrum : short false = short true := by
  funext t
  rcases t with ⟨a,b,c,d,e⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide +kernel

def Recover {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

/-- The target labels for this pair are certified by the separate gate exclusions.
    The statement works with any further constant-on-pair kernel record. -/
theorem collision_repair {Y : Type} (Kern : Bool → Y) (same : Kern false = Kern true)
    (target : Bool → Bool) (opp : target false ≠ target true) :
    let read := fun m => (short m,Kern m)
    (¬ Recover read target) ∧
    (∀ {A : Type} (p : Bool → A), Recover (fun m => (read m,p m)) target → p false ≠ p true) ∧
    Recover (fun m => (read m,extra m)) target := by
  intro read
  have eq : read false = read true := Prod.ext sameSpectrum same
  refine ⟨fun h => opp ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true eq),?_,?_⟩
  · intro A p h e
    exact opp ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true (Prod.ext eq e))
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    have n : extra false ≠ extra true := by decide +kernel
    intro x y e
    have a := congrArg Prod.snd e
    cases x <;> cases y
    · rfl
    · exact (n a).elim
    · exact (n a.symm).elim
    · rfl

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

-- The two circuits even agree on the raw output bypass b.
-- The common linear masks are b,c,d,e,a,b in order.
def rawRecord (x : Five) : Bool × Bool × Bool × Bool × Bool × Bool × Bool :=
  let (a,b,c,d,e) := x
  (b,b,c,d,e,a,b)

def circuit (mode : Bool) (x : Five) : Bool :=
  let (a,b,c,d,e) := x
  let u := b && xor c (!mode)
  let v := d && e
  let t := xor a (!mode) && xor (xor u v) b
  xor (xor b t) (if mode then false else xor u v)

theorem circuits (mode : Bool) (x : Five) : circuit mode x = family mode x := by
  rcases x with ⟨a,b,c,d,e⟩
  cases mode <;> cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> rfl

theorem actualPair :
    (¬ Recover (fun m => (short m,rawRecord)) (fun m => !m)) ∧
    Recover (fun m => ((short m,rawRecord),extra m)) (fun m => !m) := by
  have t := collision_repair (fun _ => rawRecord) rfl (fun m => !m) (by decide)
  exact ⟨t.1,t.2.2⟩
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms polarBound
#print axioms rigid
#print axioms signedRigid
#print axioms routed
#print axioms sameSpectrum
#print axioms collision_repair
#print axioms circuits
#print axioms actualPair
end
end Sink
