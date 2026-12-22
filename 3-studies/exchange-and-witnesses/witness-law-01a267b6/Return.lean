import Obelisk
import Split
import Mathlib.LinearAlgebra.Matrix.Charpoly.FiniteField
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
open Finset Matrix
namespace Return
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Readings.PortRecovery.invol
#print axioms ZMod.trace_pow_card

variable {X : Type} [Fintype X] [DecidableEq X]
abbrev Table (X : Type) := X → X → ℕ
def degree (A : Table X) (i : X) := ∑ j, A i j
def overlap (A : Table X) (i j : X) := ∑ k, A i k * A j k

structure Uniform (A : Table X) (m : ℕ) : Prop where
  simple : ∀ i j, A i j = 0 ∨ A i j = 1
  diag : ∀ i, A i i = 0
  symm : ∀ i j, A i j = A j i
  meet : ∀ i j, i ≠ j → overlap A i j = m

variable {A : Table X} {m : ℕ}

omit [DecidableEq X] in
theorem diagCount (g : Uniform A m) (i : X) : overlap A i i = degree A i := by
  apply Finset.sum_congr rfl
  intro j _
  rcases g.simple i j with h|h <;> simp [h]

theorem weighted (g : Uniform A m) (j : X) (w : X → ℕ) :
    (∑ k, w k * overlap A k j) + w j * m =
      (∑ k, w k) * m + w j * degree A j := by
  have eq (n : ℕ) : ∑ k, (if k = j then w k * n else 0) = w j * n := by simp
  rw [← eq m,← eq (degree A j),← Finset.sum_add_distrib] -- expand the distinguished summand
  rw [Finset.sum_mul,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro k _
  by_cases h : k = j
  · subst k
    simp [diagCount g,Nat.add_comm]
  · simp [g.meet k j h,h]

omit [DecidableEq X] in
theorem triple (g : Uniform A m) (i j : X) :
    ∑ k, A i k * overlap A k j = ∑ k, A j k * overlap A k i := by
  simp only [overlap,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro l _
  rw [g.symm l k]
  ring1

theorem rowCount (g : Uniform A m) (n : Fintype.card X = 256) (i : X) :
    ∑ k, A i k * degree A k = degree A i + 255*m := by
  have e := weighted g i (fun _ => 1)
  simp only [one_mul,Finset.sum_const,Finset.card_univ,n,smul_eq_mul,mul_one] at e
  have w : ∑ k, overlap A k i = ∑ k, A i k * degree A k := by
    unfold overlap degree
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro k _
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    rw [g.symm j k,Nat.mul_comm]
  rw [w] at e
  omega

-- If every distinct pair had exactly one common partner then every
-- degree would be even, by exchanging the last two vertices of a triangle.
theorem oneEven (g : Uniform A 1) (i : X) : (degree A i : ZMod 2) = 0 := by
  have d : degree A i = ∑ k, A i k * overlap A k i := by
    apply Finset.sum_congr rfl
    intro k _
    by_cases h : k = i
    · subst k; simp [g.diag]
    · rw [g.meet _ _ h,Nat.mul_one]
  rw [d]
  let f (p : X × X) : ZMod 2 := ↑(A i p.1 * (A p.1 p.2 * A i p.2))
  have h : ∑ p, f p = 0 := by
    apply Finset.sum_ninvolution Prod.swap
    · rintro ⟨j,k⟩
      have u : f (k,j) = f (j,k) := by
        simp only [f,g.symm k j,Nat.cast_mul]
        ring1
      change f (j,k) + f (k,j) = 0
      rw [u,← two_mul,show (2 : ZMod 2) = 0 by decide,zero_mul]
    · rintro ⟨j,k⟩ ne eq
      have t : k = j := congrArg Prod.fst eq
      subst k
      exact ne (by simp [f,g.diag])
    · intro p; exact Finset.mem_univ _
    · intro p; rfl
  rw [Fintype.sum_prod_type] at h
  simpa only [overlap,Finset.mul_sum,Nat.cast_sum,f] using h

theorem noOne (g : Uniform A m) (n : Fintype.card X = 256) (i : X) : m ≠ 1 := by
  rintro rfl
  have h := congrArg (fun k : ℕ => (k : ZMod 2)) (rowCount g n i)
  simp only [Nat.cast_sum,Nat.cast_mul,Nat.cast_add,oneEven g,mul_zero,Finset.sum_const_zero,
      zero_add,mul_one] at h
  exact (by decide : (0 : ZMod 2) ≠ ↑(255 : ℕ)) h

theorem regular (g : Uniform A m) (n : Fintype.card X = 256)
    (live : 0 < m) (i j : X) : degree A i = degree A j := by
  have a := weighted g j (A i)
  have b := weighted g i (A j)
  rw [triple g i j,g.symm i j] at a
  change _ = degree A i * m + _ at a
  change _ = degree A j * m + _ at b
  have e := a.symm.trans b
  rcases g.simple j i with v|v
  · rw [v,zero_mul,zero_mul,add_zero,add_zero] at e
    exact Nat.eq_of_mul_eq_mul_right live e
  · rw [v,one_mul,one_mul] at e
    have t := noOne g n i
    have u : 0 < m-1 := by omega
    apply Nat.eq_of_mul_eq_mul_right u
    rw [Nat.mul_sub,Nat.mul_sub,mul_one,mul_one]
    omega

theorem budget (g : Uniform A m) (n : Fintype.card X = 256)
    (live : 0 < m) (i : X) : degree A i * degree A i = degree A i + 255*m := by
  have k := rowCount g n i
  have e : (∑ j, A i j * degree A j) = (∑ j, A i j) * degree A i := by
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro j _
    rw [regular g n live j i]
  exact e.symm.trans k

abbrev K := ZMod 11
def liftTable (A : Table X) : Matrix X X K := Matrix.of (fun i j => ↑(A i j))
def allOnes (X : Type) : Matrix X X K := Matrix.of (fun _ _ => 1)

theorem square (g : Uniform A m) (n : Fintype.card X = 256)
    (live : 0 < m) (i : X) :
    liftTable A ^ 2 = ((degree A i : K) - (m : K)) • (1 : Matrix X X K) + (m : K) • allOnes X := by
  ext x y
  have e : (liftTable A ^ 2) x y = (overlap A x y : K) := by
    rw [sq,Matrix.mul_apply]
    unfold overlap
    rw [Nat.cast_sum]
    apply Finset.sum_congr rfl
    intro k _
    simp only [liftTable,Matrix.of_apply,Nat.cast_mul,g.symm k y]
  rw [e]
  by_cases h : x = y
  · subst y
    rw [diagCount g,regular g n live x i]
    simp [allOnes]
  · rw [g.meet x y h]
    simp [allOnes,h]

theorem flat (g : Uniform A m) (n : Fintype.card X = 256)
    (live : 0 < m) (i : X) (k : ℕ) :
    liftTable A ^ k * allOnes X = ((degree A i : K)^k) • allOnes X := by
  have h : liftTable A * allOnes X = (degree A i : K) • allOnes X := by
    ext x y
    rw [Matrix.mul_apply,← regular g n live x i]
    simp [liftTable,allOnes,degree]
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ,Matrix.mul_assoc,h,Matrix.mul_smul,ih,smul_smul,pow_succ,mul_comm (↑(degree A i) : K)]

theorem oddReturn (g : Uniform A m) (n : Fintype.card X = 256)
    (live : 0 < m) (i : X) (k : ℕ) :
    Matrix.trace (liftTable A ^ (2*k+1)) + (degree A i : K) * ((degree A i : K) - (m : K))^k =
      (degree A i : K) ^ (2*k+1) := by
  have z : Matrix.trace (liftTable A) = 0 := by simp [Matrix.trace,liftTable,Matrix.diag,g.diag]
  have u : Matrix.trace (allOnes X) = (256 : K) := by simp [Matrix.trace,allOnes,Matrix.diag,n]
  have eq := congrArg (fun j : ℕ => (j : K)) (budget g n live i)
  simp only [Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat] at eq
  induction k with
  | zero => simp [z]
  | succ k ih =>
    rw [show 2*(k+1)+1 = 2*k+1+2 by omega,pow_add,square g n live i,
        Matrix.mul_add,Matrix.mul_smul,Matrix.mul_one,Matrix.mul_smul,flat g n live i,
        Matrix.trace_add,Matrix.trace_smul,Matrix.trace_smul,Matrix.trace_smul,u]
    simp only [smul_eq_mul]
    rw [show Matrix.trace (liftTable A ^ (2*k+1)) =
        (degree A i : K) ^ (2*k+1) - (degree A i : K) * ((degree A i : K) - (m : K))^k
        from eq_sub_of_add_eq ih,pow_add (↑(degree A i) : K) (2*k+1),pow_succ _ k]
    have step : (degree A i : K)^2 = (degree A i : K) + 255 * (m : K) := by rw [sq,eq]
    rw [step]
    ring1

theorem eleven (g : Uniform A m) (n : Fintype.card X = 256)
    (live : 0 < m) (i : X) :
    (degree A i : K) * ((degree A i : K) - (m : K))^5 = (degree A i : K)^11 := by
  have e := oddReturn g n live i 5
  change Matrix.trace (liftTable A ^ 11) + _ = _ at e
  have : Fact (Nat.Prime 11) := ⟨by decide⟩
  have z : Matrix.trace (liftTable A) = 0 := by simp [Matrix.trace,liftTable,Matrix.diag,g.diag]
  rw [ZMod.trace_pow_card,z,zero_pow (by decide : 11 ≠ 0),zero_add] at e
  exact e

theorem sieve : ∀ j : Fin 257, let d := j.val; let m := (d*d-d)/255
    0 < m → d*d = d + 255*m → d ≠ 255 →
    (d : K) * ((d : K) - (m : K))^5 = (d : K)^11 →
    (d = 120 ∧ m = 56) ∨ (d = 136 ∧ m = 72) := by decide +kernel

theorem forced (g : Uniform A m) (n : Fintype.card X = 256) (live : 0 < m)
    (i j : X) (ij : i ≠ j) (gap : A i j = 0) :
    (degree A i = 120 ∧ m = 56) ∨ (degree A i = 136 ∧ m = 72) := by
  have u : degree A i + 2 ≤ 256 := by
    have r : ∑ k, (A i k + (if k = i then 1 else 0) + (if k = j then 1 else 0)) ≤
        ∑ _ : X, (1 : ℕ) := by
      apply Finset.sum_le_sum
      intro k _
      by_cases x : k = i
      · subst k; simp [g.diag,ij]
      by_cases y : k = j
      · subst k; simp [gap,Ne.symm ij]
      rcases g.simple i k with w|w <;> simp [x,y,w]
    simpa [Finset.sum_add_distrib,degree,n,add_assoc] using r
  have b := budget g n live i
  have e := sieve ⟨degree A i,by omega⟩
  change let t := (degree A i * degree A i - degree A i)/255; 0 < t → _ at e
  have h : (degree A i * degree A i - degree A i)/255 = m := by omega
  simp only [h] at e
  exact e live b (by omega) (eleven g n live i)

theorem balanced (g : Uniform A m) (n : Fintype.card X = 256) (live : 0 < m)
    (i j : X) (ij : i ≠ j) (gap : A i j = 0) (x y : X) (xy : x ≠ y) :
    (∑ k, if A x k = A y k then (0 : ℕ) else 1) = 128 := by
  have h : (∑ k, if A x k = A y k then (0 : ℕ) else 1) + 2 * overlap A x y =
      degree A x + degree A y := by
    unfold overlap degree
    rw [Finset.mul_sum,← Finset.sum_add_distrib,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro k _
    rcases g.simple x k with a|a <;> rcases g.simple y k with b|b <;> simp [a,b]
  rw [g.meet x y xy,regular g n live x i,regular g n live y i] at h
  have z := forced g n live i j ij gap
  omega

-- No names of participants or dimensions are used by the output.
def World (X : Type) [Fintype X] := {p : Table X × ℕ //
  Uniform p.1 p.2 ∧ 0 < p.2 ∧ ∃ i j, i ≠ j ∧ p.1 i j = 0}

def small (i : X) (w : World X) := min (degree w.val.1 i) (256 - degree w.val.1 i)

theorem anonymous (n : Fintype.card X = 256) (x : X) (w : World X) : small x w = 120 := by
  obtain ⟨g,h,i,j,ij,gap⟩ := w.property
  unfold small
  rw [regular g n h x i]
  have b := forced g n h i j ij gap
  omega

theorem noExtra (n : Fintype.card X = 256) (x : X) :
    Split.Recovers (fun _ : World X => ()) (small x) := by
  rw [Split.Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro a b _
  rw [anonymous n x a,anonymous n x b]
end Return

namespace Routes
variable {X : Type}
abbrev Report (X : Type) := X → X → Bool → Prop
inductive Path (E : Report X) : X → X → Bool → Prop where
  | stay (x) : Path E x x false
  | hop {x y b} : E x y b → Path E x y b
  | back {x y b} : Path E x y b → Path E y x b
  | join {x y z b c} : Path E x y b → Path E y z c → Path E x z (b ^^ c)

def Connected (E : Report X) := ∀ x y, ∃ b, Path E x y b
def Coherent (E : Report X) := ∃ s : X → Bool, ∀ x y b, E x y b → b = (s x ^^ s y)
variable {E : Report X}

theorem undo (a b : Bool) : (a ^^ (a ^^ b)) = b := by
  have e := congrArg Prod.snd (Obelisk.Readings.PortRecovery.invol true (a,b))
  simp only [Obelisk.Readings.PortRecovery.shear,Bool.and_true] at e
  rw [Bool.xor_comm a b,Bool.xor_comm a]
  exact e

theorem consistent (s : X → Bool) (h : ∀ x y b, E x y b → b = (s x ^^ s y))
    {x y b} (p : Path E x y b) : b = (s x ^^ s y) := by
  induction p with
  | stay x => simp
  | hop e => exact h _ _ _ e
  | back _ ih => exact ih.trans (Bool.xor_comm _ _)
  | join _ _ l r => rw [l,r,Bool.xor_assoc,undo]

theorem obstruction (o : X) (c : Connected E) :
    ¬ Coherent E ↔ Path E o o true := by
  constructor
  · intro bad
    by_contra nope
    choose s p using c o
    apply bad
    refine ⟨s,?_⟩
    intro x y b e
    have loop := ((p x).join (.hop e)).join (p y).back
    have rule : ∀ i j k : Bool, (i ^^ j ^^ k) ≠ true → j = (i ^^ k) := by decide +kernel
    apply rule
    intro eq
    rw [eq] at loop
    exact nope loop
  · rintro p ⟨s,h⟩
    have z := consistent s h p
    simp at z

theorem saturation (o : X) (c : Connected E) :
    ¬ Coherent E ↔ ∀ x y b, Path E x y b := by
  rw [obstruction o c]
  refine ⟨?_,fun h => h o o true⟩
  intro loop x y b
  obtain ⟨u,p⟩ := c x o
  obtain ⟨v,q⟩ := c o y
  have flip := (p.join loop).join q
  have keep := p.join q
  cases b <;> cases u <;> cases v <;> first | exact flip | exact keep

theorem price {W R Y : Type} (r : W → R) (t : W → Y) (u v : W)
    (same : r u = r v) (diff : t u ≠ t v) :
    ¬ Split.Recovers r t ∧ Split.Recovers (fun w => (r w,t w)) t := by
  simp only [Split.Recovers,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h => diff (h u v same),fun _ _ eq => (Prod.mk.inj eq).2⟩
end Routes

namespace Ternary
variable {X : Type} [Fintype X] [DecidableEq X]

abbrev Pass (p k a : ℕ) :=
  ((255+a*a : ℕ) : ZMod p)^k * (256*(a : ZMod p)) = (256*(a : ZMod p))^p

theorem test (p k : ℕ) [Fact p.Prime] (odd : 2*k+1 = p)
    (M : Matrix X X ℤ) (a : ℕ) (n : Fintype.card X = 256)
    (diag : ∀ i, M i i = (a : ℤ)) (sqM : M^2 = ↑(255+a*a : ℕ)) : Pass p k a := by
  let R : Matrix X X (ZMod p) := (Int.castRingHom (ZMod p)).mapMatrix M
  have s : R^2 = ((255+a*a : ℕ) : ZMod p) • (1 : Matrix X X (ZMod p)) := by
    unfold R
    rw [← map_pow,sqM,map_natCast,Nat.cast_smul_eq_nsmul,nsmul_eq_mul,mul_one]
  have h : Matrix.trace R = 256 * (a : ZMod p) := by
    simp [Matrix.trace,Matrix.diag,R,diag,n]
  have z := ZMod.trace_pow_card R
  have power : R^p = R^(2*k+1) := congrArg (fun t : ℕ => R^t) odd.symm
  rw [power,pow_succ,pow_mul,s,smul_pow,one_pow,Matrix.smul_mul,Matrix.one_mul,
    Matrix.trace_smul,smul_eq_mul] at z
  rw [h] at z
  exact z

theorem sieve : ∀ j : Fin 63, let a := 2*j.val+1
    Pass 7 3 a → Pass 11 5 a → Pass 13 6 a → Pass 37 18 a → a = 1 := by decide +kernel

theorem rigid (M : Matrix X X ℤ) (j : Fin 63) (n : Fintype.card X = 256)
    (diag : ∀ i, M i i = ↑(2*j.val+1 : ℕ))
    (sqM : M^2 = ↑(255+(2*j.val+1)*(2*j.val+1) : ℕ)) :
    2*j.val+1 = 1 ∧ M^2 = (256 : Matrix X X ℤ) := by
  have : Fact (Nat.Prime 7) := ⟨by decide⟩
  have : Fact (Nat.Prime 11) := ⟨by decide⟩
  have : Fact (Nat.Prime 13) := ⟨by decide⟩
  have : Fact (Nat.Prime 37) := ⟨by decide⟩
  have e := sieve j (test 7 3 rfl M _ n diag sqM) (test 11 5 rfl M _ n diag sqM)
    (test 13 6 rfl M _ n diag sqM) (test 37 18 rfl M _ n diag sqM)
  change 2*j.val+1 = 1 at e
  exact ⟨e,by rw [sqM,e]; norm_num⟩
end Ternary

namespace Bounds
variable {X : Type} [Fintype X] [DecidableEq X]

theorem energy (H : Matrix X X ℤ) (n : Fintype.card X = 256)
    (sym : ∀ i j, H i j = H j i) (sqH : H^2 = (256 : Matrix X X ℤ)) :
    ∑ i, (∑ j, H i j)^2 = 65536 := by
  have h (i j : X) : ∑ k, H k i * H k j = if i = j then (256 : ℤ) else 0 := by
    have t := congrArg (fun A : Matrix X X ℤ => A i j) sqH
    simp only [sq,Matrix.mul_apply] at t
    calc
      _ = ∑ k, H i k * H k j := by
        apply Finset.sum_congr rfl
        intro k _
        rw [sym k i]
      _ = (256 : Matrix X X ℤ) i j := t
      _ = _ := by simp [Matrix.ofNat_apply]
  simp only [sq,Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  calc
    _ = ∑ _i : X, (256 : ℤ) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [Finset.sum_comm]
      simp [h]
    _ = _ := by norm_num [n]

omit [DecidableEq X] in
theorem exactBound (d : X → ℤ) (n : Fintype.card X = 256)
    (mass : ∑ i, (256 - 2*d i)^2 = 65536) (c : ℤ) (branch : c = 120 ∨ c = 136) :
    0 ≤ (128-c)*((∑ i, d i) - 256*c) ∧
    ((∑ i, d i) = 256*c ↔ ∀ i, d i = c) := by
  have t : ∑ i, (d i - c)^2 = 2*(128-c)*((∑ i, d i) - 256*c) := by
    have q : ∑ i, (256 - 2*d i)^2 =
        ∑ i, (4*(d i - c)^2 - 8*(128-c)*d i + (65536-4*c^2)) := by
      apply Finset.sum_congr rfl
      intro i _
      ring
    rw [Finset.sum_add_distrib,Finset.sum_sub_distrib,← Finset.mul_sum,← Finset.mul_sum,
        Finset.sum_const,Finset.card_univ,n,nsmul_eq_mul] at q
    rcases branch with rfl|rfl <;> norm_num at q <;> linarith
  have pos : ∀ i ∈ (Finset.univ : Finset X), 0 ≤ (d i - c)^2 := fun _ _ => sq_nonneg _
  constructor
  · linarith [Finset.sum_nonneg pos]
  · constructor
    · intro e i
      rw [e,sub_self,mul_zero] at t
      have w := (Finset.sum_eq_zero_iff_of_nonneg pos).mp t i (Finset.mem_univ i)
      exact sub_eq_zero.mp (sq_eq_zero_iff.mp w)
    · intro h
      simp [h,n]
end Bounds

namespace Witness
variable {X : Type}
-- Uniformity via pairwise bijections. No finiteness or distinguished pair.
def Fibre (W : X → X → X → Prop) (a b : X) := {c // W a b c}

theorem total (E : X → X → Prop) (W : X → X → X → Prop)
    (uses : ∀ a b c, W a b c → E a b)
    (uniform : ∀ a b i j, a ≠ b → i ≠ j → Nonempty (Fibre W a b ≃ Fibre W i j))
    (a b c : X) (ab : a ≠ b) (w : W a b c) (i j : X) (ij : i ≠ j) : E i j := by
  obtain ⟨f⟩ := uniform a b i j ab ij
  let t : Fibre W i j := f ⟨c,w⟩
  exact uses i j t.val t.property
end Witness
-- Printed dependencies
#print axioms Return.diagCount
#print axioms Return.weighted
#print axioms Return.triple
#print axioms Return.rowCount
#print axioms Return.oneEven
#print axioms Return.noOne
#print axioms Return.regular
#print axioms Return.budget
#print axioms Return.square
#print axioms Return.flat
#print axioms Return.oddReturn
#print axioms Return.eleven
#print axioms Return.sieve
#print axioms Return.forced
#print axioms Return.balanced
#print axioms Return.anonymous
#print axioms Return.noExtra
#print axioms Routes.undo
#print axioms Routes.consistent
#print axioms Routes.obstruction
#print axioms Routes.saturation
#print axioms Routes.price
#print axioms Ternary.test
#print axioms Ternary.sieve
#print axioms Ternary.rigid
#print axioms Bounds.energy
#print axioms Bounds.exactBound
#print axioms Witness.total
