import Obelisk.Recovery
import Obelisk.Primitives
import Mathlib.Analysis.Complex.Norm
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.IntervalCases
/-!
Public record stabilizer ceiling, three-qubit witness and phase obstruction.
The finite partition verifier through 'eight' is adapted from the v7
record-future/Histogram.lean file. The rest of this file uses Choi amplitudes
in the eight-coordinate charge frame, including the redundant parity bit.
See README.md for the operational dictionary and the two phase conventions.
 A block is encoded by (size minus one, parity).
The function total sums the score over independent parity blocks.
-/
namespace RecordFuture.Histogram

def score : Nat → Nat
  | 0 => 0
  | 1 => 1
  | 2 => 4
  | 3 => 11
  | 4 => 24
  | 5 => 45
  | 6 => 60
  | 7 => 55
  | _ => 112

abbrev Block := Nat × Bool

def foldBlock (f : Nat → Nat) : Nat → Bool → Nat → Nat
  | 0, b, w => f (w + b.toNat)
  | k+1, b, w => foldBlock f k b w + foldBlock f k (!b) (w+1)

def total (f : Nat → Nat) : List Block → Nat
  | [] => f 0
  | (k,b)::xs => total (foldBlock f k b) xs

def pairs : List Block → Nat
  | [] => 0
  | (k,_)::xs => k*(k+1)/2 + pairs xs

def mass : List Block → Nat
  | [] => 1
  | (k,_)::xs => 2^k * mass xs

inductive Fits : Nat → Nat → List Block → Prop
  | nil (m) : Fits 0 m []
  | cons {n m k b xs} (small : k < m) (tail : Fits n (k+1) xs) :
      Fits (n+k+1) m ((k,b)::xs)

def verify : Nat → Nat → Nat → List Block → Bool
  | 0, n, _, acc => decide (n = 0 ∧ pairs acc * mass acc ≤ total score acc)
  | fuel+1, n, m, acc =>
    if n = 0 then decide (pairs acc * mass acc ≤ total score acc)
    else (List.range (min n m)).all fun k =>
      [false,true].all fun b => verify fuel (n-k-1) (k+1) (acc ++ [(k,b)])

theorem sound {n m xs} (h : Fits n m xs) (acc : List Block) (fuel : Nat)
    (enough : n ≤ fuel) (ok : verify fuel n m acc = true) :
    pairs (acc ++ xs) * mass (acc ++ xs) ≤ total score (acc ++ xs) := by
  induction h generalizing acc fuel with
  | nil => cases fuel <;> simp [verify] at ok ⊢ <;> exact ok
  | @cons n m k b xs small tail ih =>
    cases fuel with
    | zero => omega
    | succ fuel =>
      simp only [verify, Nat.succ_ne_zero, ↓reduceIte, List.all_eq_true] at ok
      have a := ok k (List.mem_range.mpr (by omega)) b (by cases b <;> simp)
      rw [show n+k+1-k-1 = n by omega] at a
      simpa using ih (acc ++ [(k,b)]) fuel (by omega) a

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem eight (xs : List Block) (h : Fits 8 8 xs) :
    pairs xs * mass xs ≤ total score xs := by
  exact sound h [] 8 (by decide) (by decide +kernel)

#print axioms eight
open Finset
abbrev I := Fin 8
abbrev Bit := ZMod 2
abbrev X := I → Bit
abbrev Sub := Finset I
def e (i : I) : X := fun j => if j = i then 1 else 0
def wt (S : Sub) (x : X) := ∑ i ∈ S, (x i).val
def par (S : Sub) (x : X) := ∑ i ∈ S, x i
def flag (t : Bit) : Bool := decide (t = 1)

lemma twice (x : X) : x + x = 0 := by
  funext i
  exact (show ∀ t : Bit, t + t = 0 by decide) (x i)

lemma weigh (S : Sub) (i : I) (hi : i ∉ S) (x : X) :
    wt (insert i S) x = wt S x + (x i).val := by simp [wt,hi,add_comm]

lemma off (S : Sub) (i : I) (hi : i ∉ S) (x : X) :
    wt S (x + e i) = wt S x := by
  apply sum_congr rfl
  intro j hj
  have ne : j ≠ i := by grind
  simp [e,ne]

lemma parity (S : Sub) (i j : I) (h : i ∈ S ↔ j ∈ S) (x : X) :
    par S (x + (e i + e j)) = par S x := by
  simp only [par, Pi.add_apply, sum_add_distrib, e]
  simp [h, show (1:Bit) + 1 = 0 by decide, ite_add_ite]

def swap (i j : I) := e i + e j
def stable (p : X → ℝ) (i j : I) := ∀ x, p (x + swap i j) = p x
def price (p : X → ℝ) (S : Sub) (f : Nat → Nat) :=
  ∑ x, p x * (f (wt S x) : ℝ)

/-- Free bits inside a block, pivot determined by the requested parity. -/
def eval (f : Nat → Nat) (b : Bool) (A R : Sub) (x : X) :=
  f (wt R x + wt A x + (b ^^ flag (par A x)).toNat)

lemma avg (p : X → ℝ) (j : I) (A R : Sub)
    (dj : j ∉ A) (dr : j ∉ R) (dis : Disjoint A R)
    (inv : ∀ i ∈ A, stable p i j) (f : Nat → Nat) (b : Bool) :
    (2:ℝ)^A.card * (∑ x, p x * (eval f b A R x : ℝ)) =
      price p R (foldBlock f A.card b) := by
  induction A using Finset.induction_on generalizing f b with
  | empty => simp [eval, wt, par, flag, price, foldBlock]
  | @insert i A hi ih =>
    have ji : j ≠ i := by grind
    have ja : j ∉ A := by grind
    rw [disjoint_insert_left] at dis
    have inv' : ∀ k ∈ A, stable p k j := fun k hk => inv k (mem_insert_of_mem hk)
    have tr := Equiv.sum_comp (Equiv.addRight (swap i j))
      (fun x => p x * (eval f b (insert i A) R x : ℝ))
    have step : 2 * (∑ x, p x * (eval f b (insert i A) R x : ℝ)) =
        (∑ x, p x * (eval f b A R x : ℝ)) +
        (∑ x, p x * (eval (fun w => f (w+1)) (!b) A R x : ℝ)) := by
      rw [two_mul, ← tr] -- replace both, then restore one
      conv => lhs; rhs; rw [tr]
      rw [← sum_add_distrib, ← sum_add_distrib]
      apply sum_congr rfl
      intro x _
      change p (x + swap i j) * _ + _ = _
      rw [inv i (mem_insert_self ..)]
      have hp := parity A i j (by simp [hi,ja]) x
      have pr (z : X) : par (insert i A) z = z i + par A z := sum_insert hi
      have wa : wt A (x + swap i j) = wt A x := by
        rw [swap, ← add_assoc, off _ _ ja, off _ _ hi]
      have wr : wt R (x + swap i j) = wt R x := by
        rw [swap, ← add_assoc, off _ _ dr, off _ _ dis.1]
      have xi : (x + swap i j) i = x i + 1 := by simp [swap,e,Ne.symm ji]
      change par A (x + swap i j) = _ at hp
      simp only [Equiv.coe_addRight, eval, weigh _ _ hi, pr, xi, wa, wr, hp]
      have cases2 : ∀ t : Bit, t = 0 ∨ t = 1 := by decide
      rcases cases2 (x i) with h|h <;> rcases cases2 (par A x) with k|k <;>
        cases b <;> simp [h,k,flag,show (1:Bit).val = 1 by decide,show (1:Bit)+1=0 by decide,add_comm,add_left_comm]
    have aux : ∀ n b w, foldBlock (fun w => f (w+1)) n b w =
        foldBlock f n b (w+1) := by
      intro n
      induction n with
      | zero => intros; simp [foldBlock,add_assoc,add_comm,add_left_comm]
      | succ n h => intros; simp [foldBlock,h]
    rw [card_insert_of_notMem hi,pow_succ,mul_assoc,step,mul_add,
      ih ja dis.2 inv' f b, ih ja dis.2 inv' _ (!b)]
    simp [price, foldBlock, aux, mul_add,sum_add_distrib]

#print axioms avg
end RecordFuture.Histogram

/-! ## Graphic -/
namespace RecordFuture.Histogram
open Finset
noncomputable section
open scoped Classical

def cl {Y : Type} (g : I → Y) (S : Sub) (i : I) := S.filter fun j => g j = g i
def cost {Y : Type} (g : I → Y) (S : Sub) := ∑ i ∈ S, (cl g S i).card

lemma evenprod (k : ℕ) : 2 * (k*(k+1)/2) = k*(k+1) := by
  have : 2 ∣ k*(k+1) := by
    rcases Nat.even_or_odd k with h|h
    · exact dvd_mul_of_dvd_left (even_iff_two_dvd.mp h) _
    · exact dvd_mul_of_dvd_right (even_iff_two_dvd.mp h.add_one) _
  exact Nat.mul_div_cancel' this

set_option maxHeartbeats 1600000 in
theorem graphic {Y : Type} (g : I → Y) (S : Sub) (m : ℕ)
    (bound : ∀ i ∈ S, (cl g S i).card ≤ m)
    (p : X → ℝ) (pos : ∀ x, 0 ≤ p x)
    (inv : ∀ i ∈ S, ∀ j ∈ S, g i = g j → stable p i j)
    (f : ℕ → ℕ) (L : ℝ)
    (cert : ∀ xs, Fits S.card m xs → 2*pairs xs + S.card = cost g S →
      L * mass xs ≤ (total f xs : ℝ)) :
    L * ∑ x, p x ≤ price p S f := by
  induction S using Finset.strongInductionOn generalizing m p f L with
  | _ S ih =>
    rcases S.eq_empty_or_nonempty with rfl|hne
    · have h := cert [] (Fits.nil m) (by simp [pairs,cost])
      simp [mass,total] at h
      simpa [price,wt,← sum_mul,mul_comm] using
        mul_le_mul_of_nonneg_right h (sum_nonneg (s := univ) fun x _ => pos x)
    obtain ⟨j,hj,mx⟩ := S.exists_max_image (fun i => (cl g S i).card) hne
    let B := cl g S j
    let A := B.erase j
    let R := S \ B
    have jb : j ∈ B := by simp [B,cl,hj]
    have sub : B ⊆ S := filter_subset ..
    have jr : j ∉ R := by simp [R,jb]
    have ja : j ∉ A := by simp [A]
    have eq : insert j A = B := insert_erase jb
    have sz : B.card = A.card+1 := by rw [← card_insert_of_notMem ja,eq]
    have szS : S.card = R.card + A.card + 1 := by
      have h : R.card = S.card - B.card := card_sdiff_of_subset sub
      have := card_le_card sub
      omega
    have rs : R ⊆ S := sdiff_subset
    have strict : R ⊂ S := ⟨rs, fun bad => jr (bad hj)⟩
    have gr (i) (hi : i ∈ R) : g i ≠ g j := by
      exact fun h => (mem_sdiff.mp hi).2 (mem_filter.mpr ⟨rs hi,h⟩)
    have same (i) (hi : i ∈ R) : cl g R i = cl g S i := by
      ext t
      have := gr i hi
      simp only [cl,R,B,mem_filter,mem_sdiff]
      grind
    have cnt : cost g S = cost g R + B.card * B.card := by
      unfold cost
      rw [← sum_sdiff sub]
      congr 1
      · exact sum_congr rfl fun i hi => congrArg Finset.card (same i hi).symm
      · rw [← smul_eq_mul, ← sum_const]
        apply sum_congr rfl
        intro i hi
        have he : g i = g j := (mem_filter.mp hi).2
        simp [cl,B,he]
    have cut (b : Bool) :
        let q := fun x => if flag (par B x) = b then p x else 0
        L * ∑ x, q x ≤ price q S f := by
      intro q
      have qb (i k) (hi : i ∈ S) (hk : k ∈ S) (he : g i = g k) : stable q i k := by
        have h : i ∈ B ↔ k ∈ B := by simp [B,cl,hi,hk,he]
        intro x
        unfold q
        rw [inv i hi k hk he, swap, parity B i k h]
      have recu := ih R strict (A.card+1)
        (fun i hi => by rw [same i hi, ← sz]; exact mx i (rs hi))
        q (fun x => by unfold q; split <;> simp [pos])
        (fun i hi k hk he => qb i k (rs hi) (rs hk) he)
        (foldBlock f A.card b) ((2:ℝ)^A.card * L)
        (by
          intro xs fits count
          have fit : Fits S.card m ((A.card,b)::xs) := by
            rw [szS]
            exact Fits.cons (by have : B.card ≤ m := bound j hj; omega) fits
          have h := cert _ fit (by
            rw [pairs,cnt,szS,sz,mul_add,evenprod]
            nlinarith)
          simp only [mass,total,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat] at h
          linarith)
      have dis : Disjoint A R := disjoint_left.mpr fun i hi h =>
        (mem_sdiff.mp h).2 (mem_of_mem_erase hi)
      rw [← avg q j A R ja jr dis (fun i hi =>
        qb i j (sub (mem_of_mem_erase hi)) hj (mem_filter.mp (mem_of_mem_erase hi)).2) f b,
        mul_assoc] at recu
      apply le_trans (le_of_mul_le_mul_left recu (by positivity))
      apply le_of_eq
      apply sum_congr rfl
      intro x _
      by_cases hx : flag (par B x) = b
      · have hp : par B x = x j + par A x := by rw [← eq]; exact sum_insert ja
        have hw : wt S x = wt R x + wt A x + (x j).val := by
          have t : wt R x + wt B x = wt S x := sum_sdiff sub
          rw [← t, ← eq,weigh _ _ ja,add_assoc]
        have bit : ∀ u v : Bit, (flag (u+v) ^^ flag v).toNat = u.val := by decide
        simp only [eval,hw,← hx,hp,bit]
      · simp [q,hx]
    have h := add_le_add (cut false) (cut true)
    simp only [price,← mul_add,← sum_add_distrib,← add_mul] at h
    have spl (x : X) : (if flag (par B x) = false then p x else 0) +
        (if flag (par B x) = true then p x else 0) = p x := by
      cases flag (par B x) <;> simp
    simp only [spl] at h
    exact h

#print axioms graphic
end
end RecordFuture.Histogram

/-! ## Choi -/
namespace RecordFuture.Histogram
open Finset
noncomputable section
open scoped Classical
abbrev Qub (m : ℕ) := (Fin m → Bit)
variable {m : ℕ}
abbrev Ket (m : ℕ) := Qub m → ℂ
abbrev Row (m : ℕ) := X → Ket m
def power (v : Ket m) := ∑ y, ‖v y‖^2
lemma ppos (v : Ket m) : 0 ≤ power v := sum_nonneg fun _ _ => sq_nonneg _
lemma pzero (v : Ket m) (h : power v = 0) : v = 0 := by
  funext y
  have := single_le_sum (f := fun z => ‖v z‖^2) (fun _ _ => sq_nonneg _) (mem_univ y)
  change _ ≤ power v at this
  simpa using (sq_eq_zero_iff.mp (le_antisymm (this.trans_eq h) (sq_nonneg _)))

/-- Monomial symmetry. Includes every signed Pauli, even after relabeling
the reference by the public report. No linearity of the phase is needed. -/
structure SymmOp (m : ℕ) where
  dx : X
  dy : Qub m
  phase : X → Ket m
  unitary : ∀ x y, ‖phase x y‖ = 1

def Fixed (a : SymmOp m) (v : Row m) :=
  ∀ x y, v (x+a.dx) (y+a.dy) = a.phase x y * v x y

/-- Pure Choi branch specified by a one-dimensional joint eigenspace.
The rows are in error coordinates and can be unnormalized. -/
def Stabilized (v : Row m) :=
  ∃ ops : Set (SymmOp m), (∀ a ∈ ops, Fixed a v) ∧
    ∀ w : Row m, (∀ a ∈ ops, Fixed a w) → ∃ c : ℂ, ∀ x y, w x y = c * v x y

def periods (p : X → ℝ) : AddSubgroup X where
  carrier := {s | ∀ x, p (x+s) = p x}
  zero_mem' := by simp
  add_mem' := by
    intro a b ha hb x
    rw [← add_assoc,hb,ha]
  neg_mem' := by
    intro a ha x
    have h := ha (x + -a)
    simpa using h.symm

lemma invariant {a : SymmOp m} {v : Row m} (h : Fixed a v) :
    a.dx ∈ periods (fun x => power (v x)) := by
  intro x
  unfold power
  dsimp only
  unfold Fixed at h
  rw [← Equiv.sum_comp (Equiv.addRight a.dy) (fun y => ‖v (x+a.dx) y‖^2)]
  simp [h,a.unitary]

theorem affine {v : Row m} (hv : Stabilized v) (x : X) (hx : power (v x) ≠ 0) :
    ∀ z, power (v z) = if z-x ∈ periods (fun t => power (v t)) then power (v x) else 0 := by
  obtain ⟨ops,fix,unique⟩ := hv
  let U := periods (fun t => power (v t))
  let w : Row m := fun z y => if z-x ∈ U then v z y else 0
  have hw : ∀ a ∈ ops, Fixed a w := by
    intro a ha z y
    have hu : a.dx ∈ U := invariant (fix a ha)
    have iff : z+a.dx-x ∈ U ↔ z-x ∈ U := by
      rw [show z+a.dx-x = z-x+a.dx by abel]
      exact U.add_mem_cancel_right hu
    simp [w,iff,fix a ha z y]
  obtain ⟨c,hc⟩ := unique w hw
  have cn : c ≠ 0 := by
    intro h
    apply hx
    unfold power
    apply sum_eq_zero
    intro y _
    have := hc x y
    simp [w,h] at this
    simp [this]
  intro z
  split
  · rename_i hz
    simpa using hz x
  · rename_i hz
    unfold power
    apply sum_eq_zero
    intro y _
    have h := hc z y
    have hz' : z-x ∉ U := hz
    simp [w,hz',cn] at h
    simp [h]

/-- Real part of the matrix element of an arbitrary norm-one-or-less
binary observable, expressed through the dual norm on a pair of vectors. -/
structure Reader (m : ℕ) where
  entry : Ket m → Ket m → ℝ
  contract : ∀ u v, (entry u v)^2 ≤ power u * power v

def label (v : Row m) (i : I) := fun x => power (v (x + e i))

lemma labels (v : Row m) (i j : I) :
    label v i = label v j ↔ stable (fun t => power (v t)) i j := by
  constructor
  · intro h x
    have h' := congrFun h (x+e i)
    simpa [label,swap,add_assoc,twice] using h'.symm
  · intro h
    funext x
    have h' := h (x+e i)
    simpa [label,swap,← add_assoc,show x+e i+e i = x by rw [add_assoc,twice,add_zero]] using h'.symm

def term (v : Row m) (H : I → I → Reader m) (x : X) (i j : I) :=
  if i = j then 0 else (H i j).entry (v x) (v (x+swap i j))

lemma entry_bound {v : Row m} (hv : Stabilized v) (H : I → I → Reader m)
    (x : X) (i j : I) :
    term v H x i j ≤ (if label v j = label v i then power (v x) else 0) -
                      (if j = i then power (v x) else 0) := by
  by_cases eq : i = j
  · simp [eq,term]
  simp only [term, ite_eq_right eq, ite_eq_right (Ne.symm eq),sub_zero]
  have h := (H i j).contract (v x) (v (x+swap i j))
  by_cases h0 : power (v x) = 0
  · simp [h0] at h ⊢
    exact le_of_eq h
  rw [affine hv x h0 (x+swap i j),add_sub_cancel_left] at h
  have iff : swap i j ∈ periods (fun t => power (v t)) ↔ label v j = label v i :=
    (labels v i j).symm.trans eq_comm
  rw [iff] at h
  split <;> rename_i he <;> simp [he] at h <;> nlinarith [ppos (v x)]

def contrast (v : Row m) (H : I → I → Reader m) :=
  ∑ x, ∑ i, ∑ j, term v H x i j

theorem branchBound {v : Row m} (hv : Stabilized v) (H : I → I → Reader m) :
    contrast v H ≤ 2 * price (fun x => power (v x)) univ score := by
  let g := label v
  have hg := graphic g univ 8 (fun _ _ => (card_le_univ _).trans (by simp [I]))
    (fun x => power (v x)) (fun _ => ppos _) (fun i _ j _ h => (labels v i j).mp h)
    score (((cost g univ : ℝ)-8)/2)
    (by
      intro xs fits he
      simp [I] at fits he
      have h := eight xs fits
      rw [← he]
      push_cast
      have t : (pairs xs : ℝ) * mass xs ≤ total score xs := by exact_mod_cast h
      linarith)
  have ub (x : X) : (∑ i, ∑ j, term v H x i j) ≤
      ((cost g univ : ℝ)-8) * power (v x) := by
    apply (sum_le_sum (s := univ) (fun i _ =>
      sum_le_sum (s := univ) fun j _ => entry_bound hv H x i j)).trans
    simp only [sum_sub_distrib,sum_ite_eq',mem_univ,↓reduceIte]
    simp only [← sum_filter,sum_const,nsmul_eq_mul,← sum_mul]
    simp [cost,cl,g,I,sub_mul]
  unfold contrast
  apply (sum_le_sum fun x _ => ub x).trans
  rw [← mul_sum]
  linarith
#print axioms affine
#print axioms branchBound
end
end RecordFuture.Histogram

/-! ## Cube -/
namespace RecordFuture.Histogram
open Finset
noncomputable section
open scoped Classical

def pascal : ℕ → (ℕ → ℕ) → ℕ
  | 0, f => f 0
  | n+1, f => pascal n (fun w => f w + f (w+1))

lemma separate (i : I) (g : X → Bit → ℕ)
    (h : ∀ x t, g (x+e i) t = g x t) :
    2 * (∑ x, g x (x i)) = ∑ x, (g x 0 + g x 1) := by
  have tr := Equiv.sum_comp (Equiv.addRight (e i)) (fun x => g x (x i))
  rw [two_mul]
  conv => lhs; rhs; rw [← tr]
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro x _
  simp only [Equiv.coe_addRight,h]
  have cases2 : ∀ t : Bit, t = 0 ∨ t = 1 := by decide
  rcases cases2 (x i) with k|k <;> simp [e,k,show (1:Bit)+1=0 by decide,add_comm]

lemma cube (S : Sub) (f : ℕ → ℕ) :
    2^S.card * (∑ x, f (wt S x)) = 256 * pascal S.card f := by
  induction S using Finset.induction_on generalizing f with
  | empty =>
    have h : Fintype.card X = 256 := by simp [X,I,Bit,ZMod.card]
    simp [wt,h,pascal]
  | @insert i S hi ih =>
    have t := separate i (fun x b => f (wt S x + b.val)) (by intros; rw [off _ _ hi])
    simp only [ZMod.val_zero,Nat.add_zero,show (1:Bit).val = 1 by decide] at t
    simp only [card_insert_of_notMem hi,weigh _ _ hi,pow_succ,mul_assoc,t,pascal]
    exact ih (fun w => f w + f (w+1))

def law (w : ℕ) := 4^(8-w)
def bill (w : ℕ) := law w * score w
lemma fifthBill : ∑ x, bill (wt univ x) = 1840720 := by
  have h := cube univ bill
  rw [show (univ : Sub).card = 8 by simp [I],
    show pascal 8 bill = 1840720 by decide +kernel] at h
  omega

/-- Normalized Choi rows, indexed by the complete refined flag.
The law is only the aggregate error marginal, weaker than a BSC per input. -/
theorem ceiling {m : ℕ} {F : Type} [Fintype F] (v : F → Row m)
    (H : F → I → I → Reader m)
    (stab : ∀ a, Stabilized (v a))
    (bsc : ∀ x, ∑ a, power (v a x) = (law (wt univ x) : ℝ) / 390625) :
    (∑ a, contrast (v a) (H a)) / 56 ≤ (13148:ℝ)/78125 := by
  have h := sum_le_sum (s := univ) (fun a _ => branchBound (stab a) (H a))
  simp only [price,← mul_sum] at h
  rw [sum_comm (s := (univ : Finset F)) (t := (univ : Finset X))] at h
  have hb : (∑ x, (law (wt univ x) : ℝ) * score (wt univ x)) = 1840720 := by
    have t := fifthBill; unfold bill at t
    exact_mod_cast t
  simp only [← sum_mul,bsc,div_mul_eq_mul_div] at h
  simp only [div_eq_mul_inv,← sum_mul,hb] at h
  linarith
#print axioms ceiling
end
end RecordFuture.Histogram

/-! ## Device -/
namespace RecordFuture.Histogram
open Finset
noncomputable section
open scoped Classical
variable {m : ℕ}

/-- Computational form of a signed Pauli equation on reference and output.
The scalar absorbs the Y factors and eigenvalue. -/
structure Check (m : ℕ) where
  a : X
  b : Qub m
  z : X
  t : Qub m
  c : ℂ
  unit : ‖c‖ = 1

def Check.op (P : Check m) : SymmOp m where
  dx := P.a
  dy := P.b
  phase := fun x y => if (∑ i, P.z i * x i) + (∑ j, P.t j * y j) = 0 then P.c else -P.c
  unitary := by intros; split <;> simp [P.unit]

def PureStabilizer (v : Row m) :=
  ∃ checks : Set (Check m), (∀ a ∈ checks, Fixed a.op v) ∧
    ∀ w : Row m, (∀ a ∈ checks, Fixed a.op w) → ∃ c : ℂ, ∀ x y, w x y = c * v x y

theorem translated {v : Row m} (hv : PureStabilizer v) (g : X) :
    Stabilized (fun x => v (x+g)) := by
  obtain ⟨checks,h,u⟩ := hv
  let tr := fun P : Check m => { P.op with phase := fun x => P.op.phase (x+g),
                                           unitary := fun x => P.op.unitary (x+g) }
  refine ⟨tr '' checks,?_,?_⟩
  · rintro _ ⟨P,hP,rfl⟩ x y
    change v (x+P.op.dx+g) (y+P.op.dy) = P.op.phase (x+g) y * v (x+g) y
    rw [add_right_comm,h P hP (x+g) y]
  · intro w hw
    have H : ∀ P ∈ checks, Fixed P.op (fun x => w (x+g)) := by
      intro P hp x y
      have a := hw (tr P) ⟨P,hp,rfl⟩ (x+g) y
      change w (x+g+P.op.dx) (y+P.op.dy) = P.op.phase (x+g+g) y * w (x+g) y at a
      rw [add_right_comm x g P.op.dx,add_assoc x g g,twice,add_zero] at a
      exact a
    obtain ⟨c,hc⟩ := u _ H
    exact ⟨c,fun x y => by simpa [add_assoc,twice] using hc (x+g) y⟩

/-- Unnormalized Kraus rows, including the zero extension off the input
sector. The input indicator can be any nonempty sector. -/
theorem publicCeiling {F : Type} [Fintype F] (A : F → Row m)
    (report : F → X) (H : F → I → I → Reader m)
    (sector : Finset X) (nonempty : sector.Nonempty)
    (stab : ∀ a, PureStabilizer (A a))
    (release : ∀ x g, (∑ a, if report a = g then power (A a x) else 0) =
       if x ∈ sector then (law (wt univ (x+g)) : ℝ) / 390625 else 0) :
    (∑ a, contrast (A a) (H a)) / (56*sector.card) ≤ (13148:ℝ)/78125 := by
  let V := fun (a : F) (x : X) => A a (x+report a)
  have marg (z : X) : (∑ a, power (V a z)) =
      (sector.card : ℝ) * ((law (wt univ z) : ℝ) / 390625) := by
    calc
      _ = ∑ x, ∑ a, if report a = x+z then power (A a x) else 0 := by
        rw [sum_comm]
        apply sum_congr rfl
        intro a _
        have he (x : X) : report a = x+z ↔ x = z+report a := by
          constructor
          · intro ha
            rw [ha,add_comm x z,← add_assoc,twice,zero_add]
          · intro hx
            rw [hx,add_right_comm,twice,zero_add]
        simp [he,V]
      _ = _ := by
        simp only [release,← add_assoc,twice,zero_add,← sum_filter]
        simp
  have same (a : F) : contrast (A a) (H a) = contrast (V a) (H a) := by
    unfold contrast
    rw [← Equiv.sum_comp (Equiv.addRight (report a))
      (fun x => ∑ i, ∑ j, term (A a) (H a) x i j)]
    simp only [Equiv.coe_addRight,term,V,add_right_comm _ (report a)]
  have h := sum_le_sum (s := univ) fun a _ => branchBound (translated (stab a) (report a)) (H a)
  rw [← mul_sum] at h
  change (∑ a, contrast (V a) (H a)) ≤ 2 * ∑ a, price (fun x => power (V a x)) univ score at h
  have hb : (∑ x, (law (wt univ x) : ℝ) * score (wt univ x)) = 1840720 := by
    have t := fifthBill
    unfold bill at t
    exact_mod_cast t
  have q : 0 < (sector.card : ℝ) := by exact_mod_cast card_pos.mpr nonempty
  simp only [same]
  rw [div_le_iff₀ (by positivity)]
  apply h.trans
  simp only [price]
  rw [sum_comm]
  simp only [← sum_mul,marg,mul_assoc,div_mul_eq_mul_div,← mul_sum]
  simp only [div_eq_mul_inv,← sum_mul,hb]
  linarith
#print axioms translated
#print axioms publicCeiling
end
end RecordFuture.Histogram

/-! ## Magic -/
namespace RecordFuture.Histogram
open Finset
noncomputable section

def down : ℕ → ℕ
  | 1 => 12210421 | 2 => 4317036 | 3 => 1762422 | 4 => 763151
  | 5 => 341291 | 6 => 155777 | 7 => 72111 | 8 => 35355 | _ => 0
def up : ℕ → ℕ
  | 0 => 9050966 | 1 => 1451383 | 2 => 783836 | 3 => 429325
  | 4 => 240000 | 5 => 138564 | 6 => 84852 | 7 => 60000 | _ => 0

def amp (z : X) (i : I) :=
  if z i = 0 then up (wt univ z) else down (wt univ z)
def spent (w : ℕ) := (8-w)*up w^2 + w*down w^2
def residual (w : ℕ) := law w * 10^10 - spent w

lemma bitcases : ∀ t : Bit, t = 0 ∨ t = 1 := by decide
lemma budget (z : X) :
    (∑ i, amp z i ^ 2) + residual (wt univ z) = law (wt univ z) * 10^10 := by
  have h : ∀ i, (z i).val ≤ 1 := fun i => Nat.le_of_lt_succ (ZMod.val_lt _)
  have ht : wt univ z ≤ 8 := by
    simpa [I,wt] using sum_le_sum (s := univ) (fun i _ => h i)
  have h1 : (∑ i, (1 - (z i).val)) = 8 - wt univ z := by
    have a := sum_congr (s₁ := univ) (s₂ := univ) rfl
      (fun i _ => Nat.sub_add_cancel (h i))
    rw [sum_add_distrib] at a
    have a2 : (∑ i, (1 - (z i).val)) + wt univ z = 8 := a.trans (by simp [I])
    omega
  have tot : (∑ i, amp z i ^ 2) = spent (wt univ z) := by
    unfold spent
    rw [← h1]
    conv => rhs; rhs; lhs; unfold wt
    rw [sum_mul,sum_mul,← sum_add_distrib]
    apply sum_congr rfl
    intro i _
    rcases bitcases (z i) with h0|h0 <;> simp [amp,h0,show (1:Bit).val = 1 by decide]
  rw [tot,residual,Nat.add_sub_of_le]
  exact (show ∀ w : Fin 9, spent w.val ≤ law w.val * 10^10 by decide +kernel)
    ⟨wt univ z, Nat.lt_succ_of_le ht⟩

/-- The non-singleton Kraus row at report g and center c maps
g+c+e_i to level i. Other inputs are killed. -/
def input (g c : X) (i : I) := g + c + e i
lemma injective (g c : X) : Function.Injective (input g c) := by
  intro i j h
  have he := congrFun (add_left_cancel h : e i = e j) i
  by_contra ne
  simp [e,ne] at he

lemma recover (x g : X) (i : I) : input g (x+g+e i) i = x := by
  unfold input
  rw [show g+(x+g+e i)+e i = x+(g+g)+(e i+e i) by abel, twice,twice,add_zero,add_zero]

lemma pair (g c : X) (i j : I) : input g c i + swap i j = input g c j := by
  unfold input swap
  rw [← add_assoc,add_assoc (g+c), twice,add_zero]

def edge (i j : I) (c : X) := 2 * amp (c+e i) i * amp (c+e j) j
def valAt (w : ℕ) (a b : Bit) :=
  if a = 1 then up (w+b.val) else down (w+b.val+1)
def part (w : ℕ) (a b : Bit) := 2 * valAt w a b * valAt w b a
def four (w : ℕ) := part w 0 0 + part w 1 0 + (part w 0 1 + part w 1 1)

lemma localAmp (i j : I) (ne : i ≠ j) (S : Sub)
    (hi : i ∉ S) (hj : j ∉ S) (hs : insert i (insert j S) = univ) (c : X) :
    amp (c+e i) i = valAt (wt S c) (c i) (c j) := by
  have w : wt univ (c+e i) =
      wt S c + (c j).val + (c i + 1).val := by
    rw [← hs,weigh _ _ (by simp [ne,hi]),weigh _ _ hj,off _ _ hi]
    simp [e,Ne.symm ne]
  unfold amp
  rw [w]
  rcases bitcases (c i) with h|h <;>
    simp [valAt,e,h,show (1:Bit)+1=0 by decide,show (1:Bit).val=1 by decide]

lemma edgeSum (i j : I) (ne : i ≠ j) :
    (∑ c, edge i j c) = pascal 6 four := by
  let S := ((univ : Sub).erase i).erase j
  have hi : i ∉ S := by simp [S]
  have hj : j ∉ S := by simp [S]
  have sz : S.card = 6 := by
    simp [S,card_erase_of_mem,Ne.symm ne,I]
  have hs : insert i (insert j S) = univ := by
    ext k
    simp [S]
    grind
  have he : ∀ c, edge i j c = part (wt S c) (c i) (c j) := by
    intro c
    unfold edge
    rw [localAmp i j ne S hi hj hs,localAmp j i ne.symm S hj hi (by rw [insert_comm,hs])]
    rfl
  have a := separate i (fun c b => part (wt S c) b (c j)) (by
    intros; rw [off _ _ hi]; simp [e,Ne.symm ne])
  have b := separate j (fun c b => part (wt S c) 0 b + part (wt S c) 1 b)
    (by intros; rw [off _ _ hj])
  have t := cube S four
  rw [sz,show (2:ℕ)^6 = 64 by decide] at t
  unfold four at t ⊢
  simp only [he]
  omega

/-- Exact interference of a level swap, in squared amplitude units.
Translation by the input just permutes reports. -/
theorem magic (i j : I) (ne : i ≠ j) :
    (13148:ℝ)/78125 < 2380078/10000000 ∧
    (2380078:ℝ)/10000000 < (↑(∑ c, edge i j c) : ℝ) / 62500000^2 := by
  rw [edgeSum i j ne]
  have t : 2380078 * 62500000^2 < pascal 6 four * 10000000 := by decide +kernel
  constructor
  · norm_num
  · rw [div_lt_div_iff₀ (by norm_num) (by norm_num)]
    exact_mod_cast t

#print axioms budget
#print axioms injective
#print axioms recover
#print axioms pair
#print axioms magic
end
end RecordFuture.Histogram

/-! ## Channel -/
namespace RecordFuture.Histogram
open Finset
noncomputable section
open scoped Classical

def levels : I ≃ Qub 3 :=
  Fintype.equivOfCardEq (by simp [I,Qub,Bit,ZMod.card])

/-- Integer matrix entries before dividing each amplitude by 62500000.
A separate diagonal singleton restores residual mass for each input/report. -/
def coeff (g c x : X) (i : I) :=
  if input g c i = x then amp (x+g) i else 0

lemma totalNoise : ∑ z, law (wt univ z) = 390625 := by
  have h := cube univ law
  rw [show (univ : Sub).card = 8 by simp [I],
    show pascal 8 law = 390625 by decide +kernel] at h
  omega

lemma locator (x g c : X) (i : I) :
    input g c i = x ↔ c = x+g+e i := by
  constructor
  · rintro rfl
    unfold input
    rw [show g+c+e i+g+e i = c+(g+g)+(e i+e i) by abel, twice,twice,add_zero,add_zero]
  · rintro rfl
    exact recover x g i

def publicMass (x g : X) :=
  (∑ c, ∑ i, coeff g c x i ^ 2) + residual (wt univ (x+g))

theorem publication (x g : X) :
    publicMass x g = law (wt univ (x+g)) * 10^10 := by
  unfold publicMass
  rw [sum_comm,← budget]
  apply congrArg (fun n => n + residual (wt univ (x+g)))
  apply sum_congr rfl
  intro i _
  rw [sum_eq_single (x+g+e i)]
  · simp [coeff,recover]
  · intro c _ hc
    simp [coeff,locator,hc]
  · simp

theorem normalized (x : X) : ∑ g, publicMass x g = 62500000^2 := by
  simp only [publication,← sum_mul]
  have t := Equiv.sum_comp (Equiv.addLeft x) (fun z => law (wt univ z))
  change ∑ g, law (wt univ (x+g)) = _ at t
  rw [t,totalNoise]
  rfl

lemma aligned (g c x y : X) (i j : I) (h : y ≠ x+swap i j) :
    coeff g c x i * coeff g c y j = 0 := by
  by_cases hi : input g c i = x
  · have hj : input g c j ≠ y := by rw [← pair g c i j,hi]; exact Ne.symm h
    simp [coeff,hj]
  · simp [coeff,hi]

def orient (x : X) (i j : I) :=
  ∑ g, ∑ c, coeff g c x i * coeff g c (x+swap i j) j

lemma pull (x : X) (i j : I) :
    orient x i j = ∑ c, amp (c+e i) i * amp (c+e j) j := by
  unfold orient
  rw [sum_comm]
  apply sum_congr rfl
  intro c _
  have uniq (g : X) : input g c i = x ↔ g = x+c+e i := by
    rw [show input g c i = input c g i by simp [input,add_comm g c]]
    exact locator x c g i
  rw [sum_eq_single (x+c+e i)]
  · have t := (uniq (x+c+e i)).mpr rfl
    have t2 : input (x+c+e i) c j = x + swap i j := by rw [← pair _ _ i j,t]
    have a : x+(x+c+e i) = c+e i := by
      rw [show x+(x+c+e i) = x+x+(c+e i) by abel,twice,zero_add]
    have b : x+swap i j+(x+c+e i) = c+e j := by
      unfold swap
      rw [show x+(e i+e j)+(x+c+e i) = x+x+(e i+e i)+(c+e j) by abel,
          twice,twice,zero_add,zero_add]
    simp only [coeff,t,t2,↓reduceIte,a,b]
  · intro g _ hg
    simp [coeff,uniq,hg]
  · simp

theorem threeQubit (x : X) (i j : I) (ne : i ≠ j) :
    Function.Injective levels ∧ (∑ g, publicMass x g) = 62500000^2 ∧
    (∀ g, publicMass x g = law (wt univ (x+g))*10^10) ∧
    (13148:ℝ)/78125 < 2380078/10000000 ∧
    (2380078:ℝ)/10000000 <
       (↑(orient x i j + orient x j i) : ℝ) / 62500000^2 := by
  have eq : orient x i j + orient x j i = ∑ c, edge i j c := by
    rw [pull,pull,← sum_add_distrib]
    apply sum_congr rfl
    intro c _
    unfold edge
    ring
  rw [eq]
  exact ⟨levels.injective, normalized x, publication x, magic i j ne⟩
#print axioms publication
#print axioms normalized
#print axioms aligned
#print axioms threeQubit
end
end RecordFuture.Histogram

/-! ## Phase -/
namespace RecordFuture.Histogram
open Finset
noncomputable section
namespace Twist

variable {k : ℕ}
abbrev W (k : ℕ) := Fin k → Bit
def unit (i : Fin k) : W k := fun j => if j = i then 1 else 0
def tri (a b : W k) : Bit :=
  ∑ i, ∑ j, if i < j then a i * b j else 0

theorem cocycle (x y z : W k) :
    tri x y + tri (x+y) z = tri y z + tri x (y+z) := by
  unfold tri
  simp only [← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  simp only [Pi.add_apply]
  split <;> ring

def phase (i : Fin k) (x : W k) : ℝ :=
  if tri (unit i) x = 0 then 1 else -1

lemma update (i j : Fin k) (x : W k) :
    phase i (x+unit j) = if i < j then -phase i x else phase i x := by
  have h : tri (unit i) (x+unit j) =
      tri (unit i) x + (if i < j then 1 else 0) := by
    have l : tri (unit i) (x+unit j) =
        tri (unit i) x + tri (unit i) (unit j) := by
      unfold tri
      simp [Pi.add_apply,mul_add,ite_add_zero, sum_add_distrib]
    rw [l]
    congr 1
    unfold tri
    rw [sum_eq_single i]
    · rw [sum_eq_single j]
      · simp [unit]
      · intro l _ hl
        simp [unit,hl]
      · simp
    · intro l _ hl
      simp [unit,hl]
    · simp
  unfold phase
  rw [h]
  rcases bitcases (tri (unit i) x) with h'|h' <;> by_cases hl : i < j <;>
    simp [h',hl,show (1:Bit)+1=0 by decide]

/- One variable endpoint and a fixed common core, encoded by tau. -/
variable {Z : Type} (tau : Z → Z)
abbrev V (k : ℕ) (Z : Type) := W k × Z → ℝ
def act (i : Fin k) (v : V k Z) : V k Z :=
  fun p => phase i p.1 * v (p.1 + unit i, tau p.2)

lemma invol (ht : Function.Involutive tau) (i : Fin k) (v : V k Z) :
    act tau i (act tau i v) = v := by
  funext ⟨x,z⟩
  have hh : unit i + unit i = 0 := by
    funext j
    exact (show ∀ t : Bit, t+t=0 by decide) _
  simp [act,update,add_assoc,hh,ht z]
  unfold phase
  split <;> ring

theorem anti (i j : Fin k) (ne : i ≠ j) (v : V k Z) :
    act tau i (act tau j v) = -act tau j (act tau i v) := by
  funext ⟨x,z⟩
  simp only [act,update,Pi.neg_apply,add_assoc,add_comm (unit j) (unit i)]
  rcases lt_or_gt_of_ne ne with h|h <;> simp [h,not_lt_of_ge h.le] <;> ring

variable [Fintype Z]
def ip (u v : V k Z) : ℝ := ∑ x, u x * v x

lemma sym (u v : V k Z) : ip u v = ip v u := by simp [ip,mul_comm]

lemma iso (ht : Function.Involutive tau) (i : Fin k) (u v : V k Z) :
    ip (act tau i u) (act tau i v) = ip u v := by
  let t : Equiv.Perm Z := ⟨tau,tau,ht,ht⟩
  apply Fintype.sum_equiv ((Equiv.addRight (unit i)).prodCongr t)
  intro p
  change phase i p.1 * u (p.1+unit i,tau p.2) *
    (phase i p.1 * v (p.1+unit i,tau p.2)) = u (p.1+unit i,tau p.2) * v (p.1+unit i,tau p.2)
  unfold phase
  split <;> ring

lemma orth (ht : Function.Involutive tau) (i j : Fin k) (ne : i ≠ j) (v : V k Z) :
    ip (act tau i v) (act tau j v) = 0 := by
  have move (a : Fin k) (w : V k Z) :
      ip (act tau a v) w = ip v (act tau a w) := by
    rw [← iso tau ht a v (act tau a w),invol tau ht]
  have h := sym (act tau i v) (act tau j v)
  rw [move,move,anti tau i j ne] at h
  have neg (w : V k Z) : ip v (-w) = -ip v w := by simp [ip]
  rw [neg] at h
  rw [move,anti tau i j ne,neg]
  linarith

lemma row (ht : Function.Involutive tau) (v : V k Z) (a : Fin k → ℝ)
    (ha : ∀ i, |a i| ≤ 1) (r : ℝ) :
    2*r * (∑ i, a i * ip v (act tau i v)) ≤ (1 + k*r^2) * ip v v := by
  let u : V k Z := fun x => ∑ i, a i * act tau i v x
  have bil (w : V k Z) : ip w u = ∑ i, a i * ip w (act tau i v) := by
    unfold ip u
    simp only [mul_sum]
    rw [sum_comm]
    apply sum_congr rfl
    intro i _
    apply sum_congr rfl
    intros
    ring
  have hu (i : Fin k) : ip u (act tau i v) = a i * ip v v := by
    rw [sym,bil,sum_eq_single i,iso tau ht]
    · intro j _ hj
      rw [orth tau ht i j hj.symm,mul_zero]
    · simp
  have nn : 0 ≤ ip v v := sum_nonneg fun x _ => mul_self_nonneg _
  have h : ip u u ≤ k * ip v v := by
    rw [bil]
    calc
      _ ≤ ∑ _i : Fin k, ip v v := by
        apply sum_le_sum
        intro i _
        rw [hu,← mul_assoc]
        apply mul_le_of_le_one_left nn
        nlinarith [(abs_le.mp (ha i)).1,(abs_le.mp (ha i)).2]
      _ = _ := by simp
  have sq : 0 ≤ ip v v + r^2 * ip u u - 2*r * ip v u := by
    unfold ip
    rw [mul_sum,mul_sum,← sum_add_distrib,← sum_sub_distrib]
    exact sum_nonneg fun x _ => by nlinarith [sq_nonneg (v x-r*u x)]
  rw [← bil]
  nlinarith [mul_le_mul_of_nonneg_left h (sq_nonneg r)]

/-- Any classical message, refined into real rank-one terms with
total trace one. The public transcript can be included in the outcome. -/
theorem obstruction {F : Type} [Fintype F] (ht : Function.Involutive tau)
    (v : F → V k Z) (a : F → Fin k → ℝ) (ha : ∀ f i, |a f i| ≤ 1)
    (norm : ∑ f, ip (v f) (v f) = 1) (r : ℝ) (hr : 0 ≤ r)
    (contrast : ∀ i, r ≤ ∑ f, a f i * ip (v f) (act tau i (v f))) :
    (k:ℝ) * r^2 ≤ 1 := by
  have h := sum_le_sum (s := univ) fun f _ => row tau ht (v f) (a f) (ha f) r
  rw [← mul_sum,← mul_sum,norm,sum_comm] at h
  have l := sum_le_sum (s := univ) fun i _ => contrast i
  simp only [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul] at l
  nlinarith [mul_le_mul_of_nonneg_left l hr]
#print axioms cocycle
#print axioms anti
#print axioms obstruction

end Twist
end
end RecordFuture.Histogram

/-! ## Extra -/
namespace RecordFuture.Histogram

/-- Matching primal. Weights are per assignment in units of 5^-8. -/
def primal : List (Nat × List Block) :=
  [(40545,List.replicate 8 (0,false)),
   (45360,(1,true)::List.replicate 6 (0,false)),
   (13020,(2,false)::List.replicate 5 (0,false)),
   (11550,(3,false)::List.replicate 4 (0,false)),
   (5880,(3,true)::List.replicate 4 (0,false)),
   (3360,(4,true)::List.replicate 3 (0,false)),
   (420,(5,false)::List.replicate 2 (0,false)),
   (1,[(7,false)]),(4,[(7,true)])]

theorem attained :
    (∀ w : Fin 9, (primal.map (fun a =>
       a.1 * total (fun t => if t = w.val then 1 else 0) a.2)).sum =
       Nat.choose 8 w.val * law w.val) ∧
    (primal.map (fun a => a.1 * mass a.2)).sum = 390625 ∧
    (primal.map (fun a => a.1 * pairs a.2 * mass a.2)).sum * 78125 =
       13148 * 28 * 390625 ∧
    primal.all (fun a => decide ((a.2.map (fun b => b.1+1)).sum = 8)) = true := by
  decide +kernel
#print axioms attained

namespace Twist
variable {k : ℕ}

/-- A symmetric sign cocycle which is not a normalized sign coboundary. -/
def diagonal (i : Fin k) (a b : W k) := a i * b i
theorem symmetricClass (i : Fin k) :
    (∀ a b c, diagonal i a b + diagonal i (a+b) c =
      diagonal i b c + diagonal i a (b+c)) ∧
    (∀ a b, diagonal i a b = diagonal i b a) ∧
    ¬ ∃ f : W k → Bit, f 0 = 0 ∧ ∀ a b, diagonal i a b = f a + f b - f (a+b) := by
  refine ⟨by intros; simp [diagonal]; ring,by intros; simp [diagonal,mul_comm],?_⟩
  rintro ⟨f,h,hf⟩
  have hu : unit i + unit i = 0 := by
    funext j
    exact (show ∀ t : Bit, t+t=0 by decide) _
  have t := hf (unit i) (unit i)
  rw [hu,h,show ∀ t : Bit, t+t=0 by decide] at t
  simp [diagonal,unit] at t

theorem gauge (a b : Bit) :
    (if a = 1 then Complex.I else 1) * (if b = 1 then Complex.I else 1) =
      (if a*b = 1 then (-1:ℂ) else 1) * (if a+b = 1 then Complex.I else 1) := by
  rcases bitcases a with h|h <;> rcases bitcases b with g|g <;>
    simp [h,g,show (1:Bit)+1=0 by decide,Complex.I_mul_I]

theorem strict {Z F : Type} [Fintype Z] [Fintype F] (tau : Z → Z)
    (ht : Function.Involutive tau) (v : F → V k Z)
    (a : F → Fin k → ℝ) (ha : ∀ f i, |a f i| ≤ 1)
    (norm : ∑ f, ip (v f) (v f) = 1) (r target : ℝ) (hr : 0 ≤ r)
    (contrast : ∀ i, r ≤ ∑ f, a f i * ip (v f) (act tau i (v f)))
    (enough : 1 < (k:ℝ)*target^2) (pos : 0 < target) : r < target := by
  have h := obstruction tau ht v a ha norm r hr contrast
  by_contra! bad
  have := mul_le_mul_of_nonneg_left (show target^2 ≤ r^2 by nlinarith)
    (show 0 ≤ (k:ℝ) by positivity)
  linarith
#print axioms symmetricClass
#print axioms gauge
#print axioms strict

end Twist
end RecordFuture.Histogram
