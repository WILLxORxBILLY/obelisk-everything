import Std
namespace Moving
set_option autoImplicit false
set_option maxHeartbeats 1000000
-- A high input is a vector of Boolean test coefficients.
abbrev Vec (ι : Type) := ι → Bool
def add {ι : Type} (x y : Vec ι) : Vec ι := fun i => x i ^^ y i
def Lin {ι : Type} (f : Vec ι → Bool) : Prop :=
  ∀ x y, f (add x y) = (f x ^^ f y)
def tx {ι : Type} (u : Vec ι) (z : Vec ι → Bool) (x : Vec ι) :=
  if z x then add x u else x

theorem inverse {ι : Type} (u : Vec ι) (z : Vec ι → Bool) (lin : Lin z)
    (iso : z u = false) (x : Vec ι) : tx u z (tx u z x) = x := by
  unfold tx
  cases h : z x with
  | false => simp [h]
  | true =>
    simp only [ite_true, lin x u, h, iso]
    funext i
    simp [add]

theorem exclusive {ι : Type} (u e : Vec ι) (z : Vec ι → Bool) (lin : Lin z)
    (iso : z u = false) (unit : z e = true) : tx u z (add e u) = e := by
  have h := inverse u z lin iso e
  simpa only [show tx u z e = add e u by simp [tx,unit]] using h

-- The rank change from extending any row list by row a is witnessed
-- by an input killed by all prior rows and detected by a.
variable {ι : Type}
abbrev Row (ι : Type) := Vec ι → Bool
def Fresh (R : List (Row ι)) (a : Row ι) : Prop :=
  ∃ x, (∀ f ∈ R, f x = false) ∧ a x = true
noncomputable def price (R : List (Row ι)) (a : Row ι) : Nat := by
  classical exact if Fresh R a then 1 else 0

theorem weaken (R : List (Row ι)) (a b : Row ι) :
    Fresh (a::R) b → Fresh R b := by
  rintro ⟨x,h,u⟩
  exact ⟨x,fun f hf => h f (by simp [hf]),u⟩

theorem dead (R : List (Row ι)) (a : Row ι) (ha : ¬ Fresh R a) :
    ∀ x, (∀ f ∈ R, f x = false) → a x = false := by
  intro x z
  cases t : a x
  · rfl
  · exact False.elim (ha ⟨x,z,t⟩)

theorem redundant (R : List (Row ι)) (a b : Row ι) (ha : ¬ Fresh R a) :
    Fresh (a::R) b ↔ Fresh R b := by
  refine ⟨weaken R a b, ?_⟩
  rintro ⟨x,h,t⟩
  exact ⟨x,by simp [dead R a ha x h]; exact h,t⟩

theorem exchange (R : List (Row ι)) (a b : Row ι) (rl : ∀ f ∈ R, Lin f)
    (al : Lin a) (bl : Lin b) (ha : Fresh R a)
    (hb : Fresh (a::R) b) : Fresh (b::R) a := by
  obtain ⟨x,hx,u⟩ := ha
  obtain ⟨y,hy,v⟩ := hb
  have ay := hy a (by simp)
  cases bx : b x with
  | false => exact ⟨x, by simp [bx]; exact hx,u⟩
  | true =>
    refine ⟨add x y, ?_, by simp [al x y,u,ay]⟩
    intro f hf
    rcases List.mem_cons.mp hf with e|e
    · subst f; simp [bl x y,bx,v]
    · simp [rl f e x y,hx f e,hy f (by simp [e])]

-- At every priority threshold a physical adjacent swap preserves the two
-- increments as a multiset, and can only interchange them or leave them.
theorem swap (R : List (Row ι)) (a b : Row ι) (rl : ∀ f ∈ R, Lin f)
    (al : Lin a) (bl : Lin b) :
    price R a + price (a::R) b = price R b + price (b::R) a := by
  classical
  unfold price
  by_cases h : Fresh R a
  · by_cases k : Fresh R b
    · have iff1 : Fresh (a::R) b ↔ Fresh (b::R) a :=
        ⟨exchange R a b rl al bl h, exchange R b a rl bl al k⟩
      simp [h,k,iff1]
    · have no : ¬ Fresh (a::R) b := fun g => k (weaken R a b g)
      simp [h,k,no,redundant R b a k]
  · have no : ¬ Fresh (b::R) a := fun g => h (weaken R b a g)
    simp [h,no,redundant R a b h]

-- One quotient payment reverses (low,high) and excludes every final
-- row equal to the common projection. No assumption that the pivots
-- follow physical tags is made.
theorem quotientPayment (R : List (Row ι)) (common E a : Row ι)
    (zero : ∀ x, E x = false) (gain : Fresh (common::R) a) :
    price R E = 0 ∧ price (E::R) a = 1 ∧
    price R a = 1 ∧ price (a::R) E = 0 ∧ a ≠ common := by
  have none (S : List (Row ι)) : ¬ Fresh S E := by
    rintro ⟨x,_,h⟩
    simp [zero] at h
  have u := weaken R common a gain
  have v := (redundant R E a (none R)).mpr u
  have ne : a ≠ common := by
    intro h
    obtain ⟨x,hx,k⟩ := gain
    have t := hx common (by simp)
    simp [h,t] at k
  simp [price,none,u,v,ne]
#print axioms inverse
#print axioms swap
#print axioms quotientPayment

noncomputable def height : List (Row ι) → Nat
  | [] => 0
  | a::R => height R + price R a

theorem priceBound (R : List (Row ι)) (a : Row ι) : price R a ≤ 1 := by
  unfold price
  split <;> omega

-- Scanning with a common row preinstalled computes growth modulo its span.
noncomputable def modHeight (z : Row ι) : List (Row ι) → Nat
  | [] => 0
  | a::R => modHeight z R + price (z::R) a

theorem telescope (z : Row ι) (lz : Lin z) (L : List (Row ι))
    (ll : ∀ f ∈ L, Lin f) :
    modHeight z L + price [] z = height L + price L z := by
  induction L with
  | nil => simp [height,modHeight]
  | cons a R ih =>
    have lr : ∀ f ∈ R, Lin f := fun f hf => ll f (by simp [hf])
    have e := ih lr
    have h := swap R z a lr lz (ll a (by simp))
    rw [modHeight,height]
    omega

theorem quotientLoss (z : Row ι) (lz : Lin z) (L : List (Row ι))
    (ll : ∀ f ∈ L, Lin f) :
    height L ≤ modHeight z L + 1 ∧ modHeight z L ≤ height L := by
  have t := telescope z lz L ll
  have s := priceBound [] z
  have d := priceBound L z
  by_cases hz : Fresh L z
  · obtain ⟨x,_,k⟩ := hz
    have he : Fresh [] z := ⟨x,by simp,k⟩
    have : price [] z = 1 := by simp [price,he]
    omega
  · have : price L z = 0 := by simp [price,hz]
    omega

-- A common change of all test rows changes the total high rank by at most one.
-- 'same' means equality on the hyperplane z = 0.
theorem restrictPrice (z : Row ι) (a b : Row ι) (R S : List (Row ι))
    (same : ∀ x, z x = false → a x = b x)
    (sub : ∀ x, z x = false → ((∀ f ∈ R, f x = false) ↔ (∀ f ∈ S, f x = false))) :
    price (z::R) a = price (z::S) b := by
  have hh : Fresh (z::R) a ↔ Fresh (z::S) b := by
    constructor
    · rintro ⟨x,h,k⟩
      have hx := h z (by simp)
      have aux := (sub x hx).mp (fun f hf => h f (by simp [hf]))
      exact ⟨x,by simp [hx]; exact aux,by rw [← same x hx];exact k⟩
    · rintro ⟨x,h,k⟩
      have hx := h z (by simp)
      have aux := (sub x hx).mpr (fun f hf => h f (by simp [hf]))
      exact ⟨x,by simp [hx];exact aux,by rw [same x hx];exact k⟩
  unfold price
  split <;> split <;> grind

def agrees (z : Row ι) (a b : Row ι) := ∀ x, z x = false → a x = b x

inductive PairwiseRows (r : Row ι → Row ι → Prop) : List (Row ι) → List (Row ι) → Prop where
  | nil : PairwiseRows r [] []
  | cons {a b R S} : r a b → PairwiseRows r R S → PairwiseRows r (a::R) (b::S)

theorem change (z : Row ι) (lz : Lin z) (L K : List (Row ι))
    (ll : ∀ f ∈ L, Lin f) (lk : ∀ f ∈ K, Lin f)
    (matchRows : PairwiseRows (agrees z) L K) :
    height L ≤ height K + 1 ∧ height K ≤ height L + 1 := by
  have key : ∀ (A B : List (Row ι)), PairwiseRows (agrees z) A B →
      modHeight z A = modHeight z B ∧
      ∀ x, z x = false → ((∀ f ∈ A, f x = false) ↔ (∀ f ∈ B, f x = false)) := by
    intro A B e
    induction e with
    | nil => simp [modHeight]
    | @cons a b R S ab _ ih =>
      constructor
      · rw [modHeight,modHeight,ih.1,restrictPrice z a b R S ab ih.2]
      · intro x ex
        simp only [List.forall_mem_cons,ab x ex,ih.2 x ex]
  have a := quotientLoss z lz L ll
  have b := quotientLoss z lz K lk
  have h := (key L K matchRows).1
  omega

#print axioms quotientLoss
#print axioms change
end Moving
