import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Sharp density via packing on the quotient by central directions.
The rank hypotheses are supplied as four distinct images. No field
cardinality or polynomial identity testing assumption is needed.
-/
open Finset
set_option autoImplicit false

namespace ReuseAudit

variable {Q W V I : Type} [AddCommGroup Q] [AddCommGroup W] [AddCommGroup V]

-- Given four distinct evaluated images and a nonzero invisible
-- increment, translating the four witnesses produces eight images.
theorem eight (R : Q → W) (E : W → V)
    (addR : ∀ a b, R (a+b) = R a + R b)
    (addE : ∀ a b, E (a+b) = E a + E b)
    (r : Fin 4 → Q) (hi : Function.Injective (fun i => E (R (r i))))
    (y : Q) (ny : R y ≠ 0) (ey : E (R y) = 0) :
    ∃ s : Fin 4 × Bool → Q, Function.Injective (fun i => R (s i)) := by
  let s : Fin 4 × Bool → Q := fun p => if p.2 then r p.1 + y else r p.1
  have stay : ∀ i b, E (R (s (i,b))) = E (R (r i)) := by
    intro i b
    cases b <;> simp [s,addR,addE,ey]
  refine ⟨s,?_⟩
  rintro ⟨i,b⟩ ⟨j,c⟩ e
  have ij : i = j := hi ((stay i b).symm.trans ((congrArg E e).trans (stay j c)))
  subst j
  cases b <;> cases c
  · rfl
  · change R (r i) = R (r i + y) at e
    rw [addR] at e
    exact (ny (add_left_cancel (e.symm.trans (add_zero _).symm))).elim
  · change R (r i + y) = R (r i) at e
    rw [addR] at e
    exact (ny (add_left_cancel (e.trans (add_zero _).symm))).elim
  · rfl

variable [DecidableEq Q]

def bucket (G : Finset Q) (x : Q) := (G ×ˢ G).filter fun p => p.1 + p.2 = x

theorem first {G : Finset Q} {x : Q} (p q : ↥(bucket G x))
    (a : p.val.1 = q.val.1) : p = q := by
  have b := (mem_filter.mp p.property).2.trans (mem_filter.mp q.property).2.symm
  rw [a] at b
  exact Subtype.ext (Prod.ext a (add_left_cancel b))

theorem at_zero (G : Finset Q) : (bucket G 0).card ≤ G.card := by
  let proj : ↥(bucket G 0) → ↥G := fun p =>
    ⟨p.val.1,(mem_product.mp (mem_filter.mp p.property).1).1⟩
  have inj : Function.Injective proj := fun p q h => first p q (congrArg Subtype.val h)
  simpa only [Fintype.card_coe] using Fintype.card_le_of_injective proj inj

variable [Fintype Q]

theorem ordered (G : Finset Q) :
    ∑ x : Q, (bucket G x).card = G.card * G.card := by
  rw [← card_product]
  exact (card_eq_sum_card_fiberwise (f := fun p : Q × Q => p.1 + p.2)
    (s := G ×ˢ G) (t := univ) (fun _ _ => mem_univ _)).symm

theorem pack [Fintype I] (G : Finset Q) (x : Q)
    (R : Q → W) (addR : ∀ a b, R (a+b) = R a + R b)
    (w : W) (constant : ∀ p : ↥(bucket G x), R p.val.1 = w)
    (r : I → Q) (hi : Function.Injective (fun i => R (r i))) :
    Fintype.card I * (bucket G x).card ≤ Fintype.card Q := by
  let put : I × ↥(bucket G x) → Q := fun p => r p.1 + p.2.val.1
  have inj : Function.Injective put := by
    rintro ⟨i,p⟩ ⟨j,q⟩ e
    change r i + p.val.1 = r j + q.val.1 at e
    have t := congrArg R e
    rw [addR,addR,constant,constant] at t
    have ij : i = j := hi (add_right_cancel t)
    subst j
    exact Prod.ext rfl (first p q (add_left_cancel e))
  simpa only [Fintype.card_prod,Fintype.card_coe] using Fintype.card_le_of_injective put inj

-- K is the reuse defect, R its polarization, E evaluation at a lift
-- of a quotient element. The two rank inputs are kept explicit.
structure Panel (Q W V : Type) [AddCommGroup Q] [AddCommGroup W] [AddCommGroup V]
    [DecidableEq Q] (G : Finset Q) where
  K : Q → W
  R : Q → Q → W
  E : Q → W → V
  wt : ∀ w : W, w + w = 0
  qt : ∀ x : Q, x + x = 0
  good : ∀ x, x ∈ G ↔ K x = 0
  base : 0 ∈ G
  polar : ∀ x y, K (x+y) = K x + K y + R x y
  addR : ∀ x a b, R x (a+b) = R x a + R x b
  addE : ∀ x a b, E x (a+b) = E x a + E x b
  vanish : ∀ x, E x (K x) = 0
  central_removed : ∀ x ∈ G, x ≠ 0 →
    ∃ r : Fin 4 → Q, Function.Injective (fun i => R x (r i))
  bad_rank : ∀ x ∉ G,
    ∃ r : Fin 4 → Q, Function.Injective (fun i => E x (R x (r i)))

variable {G : Finset Q}

omit [Fintype Q] in
theorem Panel.collision (P : Panel Q W V G) (x : Q) (p : ↥(bucket G x)) :
    P.R x p.val.1 = P.K x := by
  obtain ⟨mem,s⟩ := mem_filter.mp p.property
  obtain ⟨a,b⟩ := mem_product.mp mem
  have h : x + p.val.1 = p.val.2 := by
    apply (congrArg (fun t => t + p.val.1) s.symm).trans
    rw [add_comm p.val.1, add_assoc, P.qt, add_zero]
  have e := P.polar x p.val.1
  rw [h, (P.good _).mp b, (P.good _).mp a, add_zero] at e
  apply add_left_cancel (a := P.K x)
  rw [P.wt, ← e]

theorem Panel.bad (P : Panel Q W V G) (x : Q) (hx : x ∉ G) :
    8 * (bucket G x).card ≤ Fintype.card Q := by
  rcases (bucket G x).eq_empty_or_nonempty with empty | ⟨p,hp⟩
  · simp [empty]
  let y : ↥(bucket G x) := ⟨p,hp⟩
  have n : P.R x y.val.1 ≠ 0 := by rw [P.collision]; exact fun e => hx ((P.good x).mpr e)
  have e : P.E x (P.R x y.val.1) = 0 := by rw [P.collision,P.vanish]
  obtain ⟨r,hi⟩ := P.bad_rank x hx
  obtain ⟨s,hs⟩ := eight _ _ (P.addR x) (P.addE x) r hi _ n e
  have t := pack G x _ (P.addR x) _ (P.collision x) s hs
  simpa only [Fintype.card_prod,Fintype.card_bool,Fintype.card_fin] using t

theorem Panel.noncentral (P : Panel Q W V G) (x : Q) (hx : x ∈ G) (ne : x ≠ 0) :
    4 * (bucket G x).card ≤ Fintype.card Q := by
  obtain ⟨r,hi⟩ := P.central_removed x hx ne
  have t := pack G x _ (P.addR x) _ (P.collision x) r hi
  simpa only [Fintype.card_fin] using t

theorem Panel.count (P : Panel Q W V G) :
    8 * (G.card * G.card) + 2 * Fintype.card Q ≤
      Fintype.card Q * Fintype.card Q + G.card * Fintype.card Q + 8 * G.card := by
  let n := Fintype.card Q
  have row : ∀ x : Q,
      8 * (bucket G x).card + (if x = 0 then 2*n else 0) ≤
        n + (if x ∈ G then n else 0) + (if x = 0 then 8*G.card else 0) := by
    intro x
    by_cases e : x = 0
    · subst x
      rw [ite_eq_left rfl,ite_eq_left P.base,ite_eq_left rfl]
      have h := at_zero G
      omega
    rw [ite_eq_right e,ite_eq_right e,add_zero,add_zero]
    by_cases g : x ∈ G
    · rw [ite_eq_left g]
      have h := P.noncentral x g e
      unfold n
      omega
    rw [ite_eq_right g,add_zero]
    exact P.bad x g
  have t := sum_le_sum (s := (univ : Finset Q)) (fun x _ => row x)
  have gp : ∑ x : Q, (if x ∈ G then n else 0) = G.card*n := by
    rw [← sum_filter]
    have eq : univ.filter (fun x => x ∈ G) = G := by ext; simp
    rw [eq,sum_const,nsmul_eq_mul,Nat.cast_id]
  simp only [sum_add_distrib, ← mul_sum, ordered, gp, sum_ite_eq', mem_univ,
      ↓reduceIte, sum_const, nsmul_eq_mul, card_univ,n] at t
  exact t

-- Exact endpoint. No power-of-two assumption enters the arithmetic.
theorem endpoint (m n : ℕ) (large : 16 ≤ n)
    (h : 8 * (m*m) + 2*n ≤ n*n + m*n + 8*m) :
    16*m ≤ 7*n ∧ (16*m = 7*n → n = 16) := by
  have h' : 8 * ((m:ℤ)*m) + 2*n ≤ (n:ℤ)*n + (m:ℤ)*n + 8*m := by exact_mod_cast h
  have j : (16*(m:ℤ)-7*n)*(16*m+5*n-16) + 3*(n:ℤ)*(n-16) ≤ 0 := by
    linarith
  have pos : 0 < 16*(m:ℤ)+5*n-16 := by omega
  constructor
  · by_contra! bad
    have a := mul_pos (show 0 < 16*(m:ℤ)-7*n by omega) pos
    have b := mul_nonneg (show 0 ≤ 3*(n:ℤ) by omega) (show 0 ≤ (n:ℤ)-16 by omega)
    linarith
  · intro eq
    by_contra ne
    have a := mul_pos (show 0 < 3*(n:ℤ) by omega) (show 0 < (n:ℤ)-16 by omega)
    rw [show 16*(m:ℤ)-7*n=0 by omega,zero_mul,zero_add] at j
    exact (not_lt_of_ge j) a

theorem Panel.sharp (P : Panel Q W V G) (large : 16 ≤ Fintype.card Q) :
    16*G.card ≤ 7*Fintype.card Q ∧ (16*G.card = 7*Fintype.card Q → Fintype.card Q = 16) :=
  endpoint _ _ large P.count

variable [DecidableEq V]

-- Count ordered (challenge, continuation) pairs on the quotient.
def misses (P : Panel Q W V G) (x : Q) :=
  univ.filter fun y => P.E x (P.R x y) = 0

def rejects (P : Panel Q W V G) (x : Q) :=
  univ.filter fun y => P.E x (P.R x y) ≠ 0

theorem Panel.per_bad (P : Panel Q W V G) (x : Q) (hx : x ∉ G) :
    3*Fintype.card Q ≤ 4*(rejects P x).card := by
  obtain ⟨r,hi⟩ := P.bad_rank x hx
  let packer : Fin 4 × ↥(misses P x) → Q := fun p => r p.1 + p.2.val
  have inj : Function.Injective packer := by
    rintro ⟨i,p⟩ ⟨j,q⟩ e
    change r i + p.val = r j + q.val at e
    have u := congrArg (fun y => P.E x (P.R x y)) e
    rw [P.addR,P.addR,P.addE,P.addE,(mem_filter.mp p.property).2,
        (mem_filter.mp q.property).2,add_zero,add_zero] at u
    have ij : i = j := hi u
    subst j
    exact Prod.ext rfl (Subtype.ext (add_left_cancel e))
  have t := Fintype.card_le_of_injective _ inj
  rw [Fintype.card_prod,Fintype.card_fin,Fintype.card_coe] at t
  have both : (misses P x).card + (rejects P x).card = Fintype.card Q := by
    rw [← card_univ]
    exact card_filter_add_card_filter_not (fun y => P.E x (P.R x y) = 0)
  omega

theorem Panel.rate (P : Panel Q W V G) (large : 16 ≤ Fintype.card Q) :
    27 * (Fintype.card Q * Fintype.card Q) ≤
      64 * ∑ x : Q, (rejects P x).card := by
  have row : ∀ x : Q, 3*Fintype.card Q ≤
      4*(rejects P x).card + (if x ∈ G then 3*Fintype.card Q else 0) := by
    intro x
    by_cases h : x ∈ G
    · rw [ite_eq_left h]
      omega
    rw [ite_eq_right h,add_zero]
    exact P.per_bad x h
  have t := sum_le_sum (s := (univ : Finset Q)) (fun x _ => row x)
  rw [sum_const,nsmul_eq_mul,Nat.cast_id,card_univ,sum_add_distrib,← mul_sum,← sum_filter] at t
  have eq : univ.filter (fun x => x ∈ G) = G := by ext; simp
  rw [eq,sum_const,nsmul_eq_mul,Nat.cast_id] at t
  have u := Nat.mul_le_mul_right (Fintype.card Q) (P.sharp large).1
  linarith

-- Pointwise identities before passage to the quotient. The law of
-- multiplication is commutative and calibrated, with no associativity premise.
structure Product (U : Type) [AddCommGroup U] where
  mul : U → U → U
  swap : ∀ x y, mul x y = mul y x
  dist : ∀ x y z, mul x (y+z) = mul x y + mul x z
  sq : ∀ x, mul x x = x
  twice : ∀ x : U, x+x = 0

variable {U : Type} [AddCommGroup U]

namespace Product
def defect (p : Product U) (x y : U) := p.mul x (p.mul x y) + p.mul x y
def bracket (p : Product U) (x y z : U) :=
  p.mul x (p.mul y z) + p.mul y (p.mul x z)

theorem left (p : Product U) (x y z : U) :
    p.mul (x+y) z = p.mul x z + p.mul y z := by
  rw [p.swap, p.dist, p.swap z x, p.swap z y]

theorem polar (p : Product U) (x y z : U) :
    p.defect (x+y) z = p.defect x z + p.defect y z + p.bracket x y z := by
  unfold defect bracket
  simp only [p.left, p.dist]
  ac_rfl

theorem linear (p : Product U) (x y z w : U) :
    p.bracket x (y+z) w = p.bracket x y w + p.bracket x z w := by
  unfold bracket
  simp only [p.left, p.dist]
  ac_rfl

theorem evaluate (p : Product U) (x y : U) : p.bracket x y x = p.defect x y := by
  unfold bracket defect
  rw [p.sq, p.swap y x]

theorem null (p : Product U) (x : U) : p.defect x x = 0 := by
  rw [defect,p.sq,p.sq,p.twice]

theorem central_good (p : Product U) (x : U) (h : ∀ y z, p.bracket x y z = 0) :
    ∀ y, p.defect x y = 0 := fun y => (p.evaluate x y).symm.trans (h y x)

theorem descend (p : Product U) (x h : U) (c : ∀ y z, p.bracket h y z = 0) :
    (∀ z, p.defect (h+x) z = p.defect x z) ∧
    (∀ y z, p.bracket x (h+y) z = p.bracket x y z) ∧
    (∀ y z, p.bracket (h+x) y z = p.bracket x y z) := by
  have sym : ∀ u v w, p.bracket u v w = p.bracket v u w :=
    fun _ _ _ => add_comm _ _
  refine ⟨fun z => ?_,fun y z => ?_, fun y z => ?_⟩
  · rw [p.polar, p.central_good h c, c, zero_add, add_zero]
  · rw [p.linear, sym x h, c, zero_add]
  · rw [sym, p.linear, sym y h, c, zero_add, sym]

end Product

#print axioms eight
#print axioms first
#print axioms at_zero
#print axioms ordered
#print axioms pack
#print axioms Panel.collision
#print axioms Panel.bad
#print axioms Panel.noncentral
#print axioms Panel.count
#print axioms endpoint
#print axioms Panel.sharp
#print axioms Panel.per_bad
#print axioms Panel.rate
#print axioms Product.left
#print axioms Product.polar
#print axioms Product.linear
#print axioms Product.evaluate
#print axioms Product.null
#print axioms Product.central_good
#print axioms Product.descend

end ReuseAudit
