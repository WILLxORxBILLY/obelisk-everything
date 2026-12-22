import Obelisk
import PairwiseOtherness
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Fin
open scoped Classical
open Finset
noncomputable section
namespace Ten
variable {X I J Q : Type} [Fintype I]
def Works (r : X → J) := ∃ d : {j // ∃ x, r x = j} → X, ∀ x, d ⟨r x,x,rfl⟩ = x

theorem criterion (r : X → J) : Works r ↔ Function.Injective r := by
  unfold Works
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h _ _ => h _ _,fun h _ _ e => h e⟩

def Capacity (X : Type) (b : ℕ) := ∃ r : X → (Fin b → Bool), Works r

theorem exactBits [Fintype X] (b : ℕ) : Capacity X b ↔ Fintype.card X ≤ 2^b := by
  unfold Capacity
  simp only [criterion]
  have c : Fintype.card (Fin b → Bool) = 2^b := by simp
  rw [←c]
  constructor
  · exact fun ⟨_,h⟩ => Fintype.card_le_of_injective _ h
  intro h
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le h
  exact ⟨e,e.injective⟩

abbrev Box (n : I → ℕ) := ∀ i, Fin (n i)
theorem boxSize (n : I → ℕ) : Fintype.card (Box n) = ∏ i, n i := by
  simp [Box,Fintype.card_pi]

def ReadsOne (n : I → ℕ) (e : X ≃ Box n) (r : X → J → Bool) :=
  ∃ own : J → I, ∀ j x y, e x (own j) = e y (own j) → r x j = r y j

variable [Fintype J]
omit [Fintype I] in
theorem localCount (n : I → ℕ) (e : X ≃ Box n) (s : X)
    (r : X → J → Bool) (h : Works r) (own : J → I)
    (locality : ∀ j x y, e x (own j) = e y (own j) → r x j = r y j) (i : I) :
    n i ≤ 2 ^ (univ.filter (fun j => own j = i)).card := by
  let P := univ.filter (fun j => own j = i)
  let ins (t : Fin (n i)) := e.symm (Function.update (e s) i t)
  let test (t : Fin (n i)) (j : ↥P) := r (ins t) j.val
  have inj : Function.Injective test := by
    intro a b he
    have same : ins a = ins b := by
      apply (criterion _).mp h
      funext j
      by_cases k : own j = i
      · exact congrFun he (⟨j,mem_filter.mpr ⟨mem_univ _,k⟩⟩ : ↥P)
      apply locality
      simp [ins,k]
    have v := congrArg (fun x => e x i) same
    simpa [ins] using v
  have le := Fintype.card_le_of_injective _ inj
  simpa only [P,Fintype.card_fun,Fintype.card_bool,Fintype.card_fin,Fintype.card_coe] using le

theorem sumBound (n l : I → ℕ) (e : X ≃ Box n) (s : X)
    (r : X → J → Bool) (h : Works r) (fixed : ReadsOne n e r)
    (min : ∀ i b, n i ≤ 2^b → l i ≤ b) : ∑ i, l i ≤ Fintype.card J := by
  obtain ⟨own,w⟩ := fixed
  have v (i : I) := min i _ (localCount n e s r h own w i)
  refine (sum_le_sum (s := univ) (fun i _ => v i)).trans ?_
  rw [←card_eq_sum_card_fiberwise (f := own) (s := univ) (t := univ) (by simp),card_univ]

theorem fixedBound (n l : I → ℕ) (e : X ≃ Box n) (s : X)
    (test : X → Q → Bool) (owner : Q → I)
    (loc : ∀ q x y, e x (owner q) = e y (owner q) → test x q = test y q)
    (min : ∀ i b, n i ≤ 2^b → l i ≤ b)
    (qs : J → Q) (dec : Works (fun x j => test x (qs j))) : ∑ i, l i ≤ Fintype.card J :=
  sumBound n l e s _ dec ⟨owner ∘ qs,fun j => loc (qs j)⟩ min
abbrev Row := Fin 5
def lens (a : Row) (i : Fin 16) : ℕ :=
  if i.val < 4 then
    if a.val = 0 then (if i.val < 2 then 82944 else 1146617856)
    else if a.val = 1 then
      (if i.val = 0 then 82944 else if i.val = 1 then 576 else if i.val = 2 then 3456 else 1146617856)
    else if a.val < 4 then (if i.val = 0 then 82944 else if i.val = 1 then 1146617856 else 147456)
    else (if i.val = 0 then 82944 else if i.val = 1 then 147456 else 3456)
  else 2048
def bits (a : Row) : ℕ :=
  if a.val = 0 then 225 else if a.val = 1 then 200 else if a.val < 4 then 213 else 190
def separate (a : Row) : ℕ :=
  if a.val = 0 then 228 else if a.val = 1 then 202 else if a.val < 4 then 216 else 191
def fee (n : ℕ) :=
  if n = 2048 then 11 else if n = 82944 then 17 else if n = 1146617856 then 31
  else if n = 576 then 10 else if n = 3456 then 12 else 18

theorem prices (a : Row) (i : Fin 16) :
    2^(fee (lens a i)-1) < lens a i ∧ lens a i ≤ 2^(fee (lens a i)) := by
  unfold lens
  split
  · split_ifs <;> decide
  decide

theorem feeMin (a : Row) (i : Fin 16) (b : ℕ)
    (h : lens a i ≤ 2^b) : fee (lens a i) ≤ b := by
  by_contra! v
  exact (prices a i).1.not_ge (h.trans (Nat.pow_le_pow_right (by decide) (by omega)))


theorem totals (a : Row) :
    2^(bits a-1) < (∏ i, lens a i) ∧ (∏ i, lens a i) ≤ 2^(bits a) ∧
    (∑ i, fee (lens a i)) = separate a ∧ bits a < separate a := by
  simp only [Fin.prod_univ_succ,Fin.sum_univ_succ,Fin.prod_univ_zero,Fin.sum_univ_zero]
  have ha : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 := by
    exact (by decide : ∀ i : Fin 5, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4) a
  rcases ha with rfl|rfl|rfl|rfl|rfl <;> decide

theorem exactFive (a : Row) (b : ℕ) : Capacity (Box (lens a)) b ↔ bits a ≤ b := by
  rw [exactBits]
  simp only [Box,Fintype.card_pi,Fintype.card_fin]
  constructor
  · intro h
    by_contra! bad
    exact (totals a).1.not_ge (h.trans (Nat.pow_le_pow_right (by decide) (by omega)))
  exact fun h => (totals a).2.1.trans (Nat.pow_le_pow_right (by decide) h)

def seed (a : Row) : Box (lens a) :=
  fun i => ⟨0,lt_of_le_of_lt (Nat.zero_le _) (prices a i).1⟩

theorem separateLower (a : Row) (e : X ≃ Box (lens a)) (r : X → J → Bool)
    (f : ReadsOne (lens a) e r) (h : Works r) :
    separate a ≤ Fintype.card J := by
  rw [←(totals a).2.2.1]
  exact sumBound _ _ e (e.symm (seed a)) _ h f (feeMin a)

theorem forcedCollision (a : Row) (e : X ≃ Box (lens a)) (r : X → J → Bool)
    (f : ReadsOne (lens a) e r) (short : Fintype.card J < separate a) :
    ∃ x y, r x = r y ∧ x ≠ y := by
  by_contra! k
  exact short.not_ge (separateLower a e r f ((criterion r).mpr (fun {_ _} v => k _ _ v)))

abbrev Digit (a : Row) := Σ i, Fin (fee (lens a i))

theorem separateAchieves (a : Row) : Fintype.card (Digit a) = separate a ∧
    ∃ r : Box (lens a) → Digit a → Bool,
    ReadsOne _ (Equiv.refl _) r ∧ Works r := by
  constructor
  · simp only [Digit,Fintype.card_sigma,Fintype.card_fin,(totals a).2.2.1]
  have get (i : Fin 16) : Capacity (Fin (lens a i)) (fee (lens a i)) := by
    rw [exactBits,Fintype.card_fin]
    exact (prices a i).2
  choose read h using get
  refine ⟨fun x p => read p.1 (x p.1) p.2,⟨Sigma.fst,fun j x y eq => ?_⟩,?_⟩
  · change x j.1 = y j.1 at eq
    dsimp only
    rw [eq]
  rw [criterion]
  intro x y same
  funext i
  apply (criterion _).mp (h i)
  exact funext (fun d => congrFun same ⟨i,d⟩)

variable {N : Type}
abbrev Query (N : Type) := N × N × N
def ask (t : Orbit.Input N) (x : Orbit.fibre t) (q : Query N) :=
  decide (x.val.val q.1 q.2.1 q.2.2)

/-- The finite certificates supply factorization and ownership.
The obstruction applies to arbitrary fixed lists. -/
structure Chart (a : Row) (t : Orbit.Input N) where
  coords : Orbit.fibre t ≃ Box (lens a)
  owner : Query N → Fin 16
  localizes : ∀ q x y, coords x (owner q) = coords y (owner q) → ask t x q = ask t y q

theorem namedCost (a : Row) (t : Orbit.Input N) (c : Chart a t) (b : ℕ) :
    Orbit.Repair.Fits (fun y : Orbit.fibre t => y.val.val) (Fin b → Bool) ↔ bits a ≤ b := by
  rw [←exactFive a b]
  unfold Orbit.Repair.Fits Capacity
  simp only [Works,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨r,h⟩
    refine ⟨r ∘ c.coords.symm,fun x y k => c.coords.symm.injective ?_⟩
    exact Subtype.ext (Subtype.ext (h _ _ k))
  rintro ⟨r,h⟩
  exact ⟨r ∘ c.coords,fun x y k => congrArg (fun u : Orbit.fibre t => u.val.val)
    (c.coords.injective (h _ _ k))⟩

theorem noFixed (a : Row) (t : Orbit.Input N) (c : Chart a t) (qs : J → Query N)
    (h : Fintype.card J ≤ bits a) :
    ∃ x y : Orbit.fibre t, (∀ j, ask t x (qs j) = ask t y (qs j)) ∧ x.val.val ≠ y.val.val := by
  obtain ⟨x,y,k,n⟩ := forcedCollision a c.coords (fun x j => ask t x (qs j))
    ⟨c.owner ∘ qs,fun j => c.localizes (qs j)⟩ (h.trans_lt (totals a).2.2.2)
  exact ⟨x,y,fun j => congrFun k j,fun s => n (Subtype.ext (Subtype.ext s))⟩

theorem cardSplit {U V W : Type} [Fintype U] [Fintype V] [Fintype W]
    (e : U ≃ V × W) : Fintype.card U = Fintype.card V * Fintype.card W := by
  rw [Fintype.card_congr e,Fintype.card_prod]

open Orbit Orbit.Repair
variable [Fintype N]
/-- Every relabelled target is attainable, by the earlier rigidity proof. -/
theorem fromMoves (a : Row) (t : Input N)
    (moves : Box (lens a) → Aut (reading t))
    (inj : Function.Injective (fun z => pull (reading t) t.val (moves z)))
    (upper : Repair.index (reading t) t.val ≤ ∏ i, lens a i)
    (owner : Query N → Fin 16)
    (loc : ∀ (q : Query N) (x y : Box (lens a)), x (owner q) = y (owner q) →
      (pull (reading t) t.val (moves x) q.1 q.2.1 q.2.2 ↔
       pull (reading t) t.val (moves y) q.1 q.2.1 q.2.2)) :
    Nonempty (Chart a t) := by
  let F : Box (lens a) → Label (reading t) t.val :=
    fun x => ⟨_,moves x,rfl⟩
  have i : Function.Injective F := fun _ _ h => inj (congrArg Subtype.val h)
  have card : Fintype.card (Label (reading t) t.val) ≤ Fintype.card (Box (lens a)) := by
    have idx (G : N → N → Prop) (T : N → N → N → Prop) :
        Repair.index G T = Fintype.card (Label G T) := by
      have pos : 0 < Fintype.card (Stab G T) := Fintype.card_pos_iff.mpr ⟨⟨idAut _,rfl⟩⟩
      rw [Repair.index,cardSplit (splitAut G T),Nat.mul_div_cancel _ pos]
    rw [idx] at upper
    simpa only [Box,Fintype.card_pi,Fintype.card_fin] using upper
  have onto : Function.Surjective F := by
    have eq := le_antisymm (Fintype.card_le_of_injective _ i) card
    exact (Fintype.bijective_iff_injective_and_card F).mpr ⟨i,eq⟩ |>.2
  let R := Equiv.ofBijective F ⟨i,onto⟩
  have valid (y : fibre t) : ∃ f, pull (reading t) t.val f = y.val.val :=
    (fullFibre t _).mp ⟨y.val,y.property,rfl⟩
  let get : fibre t → Label (reading t) t.val := fun y => ⟨_,valid y⟩
  have bij : Function.Bijective get := by
    constructor
    · exact fun x y k => Subtype.ext (Subtype.ext (congrArg (fun z : Label (reading t) t.val => z.val) k))
    intro z
    obtain ⟨w,h,j⟩ := (fullFibre t _).mpr z.property
    exact ⟨⟨w,h⟩,Subtype.ext j⟩
  let e := (Equiv.ofBijective get bij).trans R.symm
  have ev (x : fibre t) : pull (reading t) t.val (moves (e x)) = x.val.val :=
    congrArg Subtype.val (R.apply_symm_apply (get x))
  refine ⟨e,owner,fun q x y h => ?_⟩
  have k := loc q (e x) (e y) h
  rw [ev,ev] at k
  simp only [ask,k]
end Ten
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Ten.criterion
#print axioms Ten.exactBits
#print axioms Ten.boxSize
#print axioms Ten.localCount
#print axioms Ten.sumBound
#print axioms Ten.fixedBound
#print axioms Ten.prices
#print axioms Ten.feeMin
#print axioms Ten.totals
#print axioms Ten.exactFive
#print axioms Ten.separateLower
#print axioms Ten.forcedCollision
#print axioms Ten.separateAchieves
#print axioms Ten.namedCost
#print axioms Ten.noFixed
#print axioms Ten.fromMoves
#print axioms Ten.cardSplit
/- Exact composition law for fixed membership questions. -/
namespace Ten
variable {I J : Type} [Fintype I]
variable (n : I → ℕ) (Q : I → Type) (askOne : ∀ i, Fin (n i) → Q i → Bool)
def together (q : (i : I) × Q i) (x : Box n) := askOne q.1 (x q.1) q.2

def Optimal {A U : Type} (test : A → U → Bool) (k : ℕ) :=
  (∀ (J : Type) [Fintype J] (p : J → U), Works (fun x j => test x (p j)) → k ≤ Fintype.card J) ∧
  ∃ p : Fin k → U, Works (fun x j => test x (p j))

theorem addOptimal (z : Box n) (k : I → ℕ) (o : ∀ i, Optimal (askOne i) (k i)) :
    Optimal (fun x q => together n Q askOne q x) (∑ i, k i) := by
  constructor
  · intro J fj p ok
    let g (j : J) := (p j).1
    have bound (i : I) : k i ≤ (univ.filter (fun j => g j = i)).card := by
      let D := univ.filter (fun j => g j = i)
      have h (j : ↥D) : (p j.val).1 = i := (mem_filter.mp j.property).2
      let r (j : ↥D) : Q i := h j ▸ (p j.val).2
      have link (j : ↥D) (u : Fin (n i)) :
          together n Q askOne (p j.val) (Function.update z i u) = askOne i u (r j) := by
        unfold r together
        generalize h j = w
        revert w
        generalize p j.val = q
        rcases q with ⟨b,v⟩
        dsimp only
        rintro rfl
        simp
      have w : Works (fun x j => askOne i x (r j)) := by
        apply (criterion _).mpr
        intro a b e
        have t : Function.update z i a = Function.update z i b := by
          apply (criterion _).mp ok
          funext j
          by_cases v : g j = i
          · let s : ↥D := ⟨j,mem_filter.mpr ⟨mem_univ _,v⟩⟩
            exact (link s a).trans ((congrFun e s).trans (link s b).symm)
          change (p j).1 ≠ i at v
          simp [together,v]
        simpa using congrFun t i
      simpa only [Fintype.card_coe] using (o i).1 _ r w
    refine (sum_le_sum (s := univ) (fun i _ => bound i)).trans ?_
    rw [←card_eq_sum_card_fiberwise (f := g) (s := univ) (t := univ) (by simp),card_univ]
  have t (i : I) := (o i).2
  choose p h using t
  have sz : Fintype.card (Σ i, Fin (k i)) = ∑ i, k i := by simp
  let e := (Fintype.equivFinOfCardEq sz).symm
  refine ⟨fun j => ⟨(e j).1,p (e j).1 (e j).2⟩,(criterion _).mpr ?_⟩
  intro x y eq
  funext i
  apply (criterion _).mp (h i)
  funext a
  obtain ⟨j,w⟩ := e.surjective ⟨i,a⟩
  have m := congrFun eq j
  dsimp only at m
  rw [w] at m
  exact m

def cost (r s n : ℕ) : ℕ :=
  if n = 2048 then 11 else if n = 82944 then r else if n = 1146617856 then s
  else if n = 576 then 18 else if n = 3456 then 22 else 26

theorem formulas (r s : ℕ) :
    (∑ i, cost r s (lens 0 i)) = 132 + 2*r + 2*s ∧
    (∑ i, cost r s (lens 1 i)) = 172 + r + s ∧
    (∑ i, cost r s (lens 2 i)) = 184 + r + s ∧
    (∑ i, cost r s (lens 3 i)) = 184 + r + s ∧
    (∑ i, cost r s (lens 4 i)) = 202 + r := by
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero]
  change r+(r+(s+(s+132))) = _ ∧ r+(18+(22+(s+132))) = _ ∧
    r+(s+(26+(26+132))) = _ ∧ r+(s+(26+(26+132))) = _ ∧
    r+(26+(22+(22+132))) = _
  omega
end Ten
#print axioms Ten.addOptimal
#print axioms Ten.formulas

namespace Ten
/-- Each size-35 component contributes one independent ternary digit. -/
def threes (a : Row) : ℕ := if a.val = 1 then 1 else if a.val = 4 then 2 else 0
def direct (a : Row) : ℕ := if a.val < 2 then 132 else if a.val < 4 then 148 else 140
def maxReads (a : Row) := direct a + 2 * threes a
def leftBits (a : Row) := bits a - maxReads a
def mass (a : Row) := ∏ i, lens a i
def alphabet (a : Row) := 2^direct a * 3^threes a
def rest (a : Row) := mass a / alphabet a
def cutoff (a : Row) : ℕ := if threes a = 0 then 3 else 4

theorem budgets (a : Row) :
    alphabet a * rest a = mass a ∧ rest a ≤ 2^leftBits a ∧
    maxReads a + leftBits a = bits a ∧ 2 * 2^bits a < cutoff a * mass a ∧
    (maxReads a,leftBits a) =
      (if a.val = 0 then (132,93) else if a.val = 1 then (134,66)
      else if a.val < 4 then (148,65) else (144,46)) := by
  unfold rest mass
  simp only [Fin.prod_univ_succ, Fin.prod_univ_zero]
  have ha : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 := by
    exact (by decide : ∀ i : Fin 5, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4) a
  rcases ha with rfl|rfl|rfl|rfl|rfl <;> decide

variable {X : Type}
/-- A subset of states on which k binary answers have been frozen.
Only the remaining b-k bits can separate these states. -/
def Heavy (a : Row) {U : Type} (read : X → U) :=
  ∃ (k n : ℕ) (ins : Fin n → X) (short : Fin n → Fin (bits a-k) → Bool),
    k ≤ bits a ∧ Function.Injective ins ∧
    (∀ i j, short i = short j → read (ins i) = read (ins j)) ∧
    cutoff a * mass a ≤ 2 * 2^k * n

theorem heavyCollision (a : Row) {U : Type} (read : X → U) (heavy : Heavy a read) :
    ∃ x y, read x = read y ∧ x ≠ y := by
  obtain ⟨k,n,ins,short,h,inj,t,big⟩ := heavy
  by_contra! ok
  have w : Works short := (criterion _).mpr (fun {i j} e => inj (ok _ _ (t i j e)))
  have bound := (exactBits (X := Fin n) (bits a-k)).mp ⟨short,w⟩
  rw [Fintype.card_fin] at bound
  apply (budgets a).2.2.2.1.not_ge
  calc
    _ ≤ 2 * 2^k * n := big
    _ ≤ 2 * 2^k * 2^(bits a-k) := Nat.mul_le_mul_left _ bound
    _ = _ := by rw [Nat.mul_assoc,←Nat.pow_add,Nat.add_sub_of_le h]

/-- Finite menu analysis supplies the heavy subset if the direct quota is exceeded. -/
theorem minSupplement (a : Row) (q b : ℕ) (total : q+b = bits a)
    (read : X → (Fin q → Bool) × (Fin b → Bool))
    (obstruction : maxReads a < q → Heavy a read) (works : Works read) :
    leftBits a ≤ b := by
  have h := (budgets a).2.2.1
  by_contra! small
  obtain ⟨x,y,t,n⟩ := heavyCollision a read (obstruction (by omega))
  exact n ((criterion _).mp works t)

/-- The supplied fixed answers distinguish the first coordinate.
One arbitrary index in the second coordinate then attains the budget. -/
theorem mixedAttains (a : Row) (e : X ≃ Fin (alphabet a) × Fin (rest a))
    (tests : X → Fin (maxReads a) → Bool)
    (sep : ∀ x y, tests x = tests y → (e x).1 = (e y).1) :
    ∃ tailCode : X → Fin (leftBits a) → Bool, Works (fun x => (tests x,tailCode x)) := by
  obtain ⟨f,h⟩ := (exactBits (X := Fin (rest a)) (leftBits a)).mpr
    (by rw [Fintype.card_fin]; exact (budgets a).2.1)
  refine ⟨fun x => f (e x).2,(criterion _).mpr ?_⟩
  intro x y eq
  exact e.injective (Prod.ext (sep x y (congrArg Prod.fst eq))
    ((criterion _).mp h (congrArg Prod.snd eq)))
end Ten
#print axioms Ten.budgets
#print axioms Ten.heavyCollision
#print axioms Ten.minSupplement
#print axioms Ten.mixedAttains
