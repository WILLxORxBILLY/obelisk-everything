set_option exponentiation.threshold 512

/-!
# Intermediate Permutation-Group Tightness for Self-Dual CSS Codes (6 ≤ k ≤ 8)

Standalone Lean 4.36.0 formalization (zero external imports, zero `sorry`, zero `admit`,
zero `native_decide`, zero custom axioms) settling the open intermediate range `6 ≤ k ≤ 8`
of arXiv:2609.19250 ("Achieving the limits of automorphism gates").

## Contents
1. General binary linear algebra (`Vec n := Fin n → Bool`, `Mat k`) and strictly self-dual
   (SSD) CSS code definitions (`IsSSDCode`, `IsCSSLogicalBasis`, `InducesLogicalAction`).
2. Subgroup closure of permutation-realizable logical actions, odd-`k` direct-sum lifting
   (`ssd_sp_to_orth_odd`), and diagonal-cancellation gluing (`ssd_diagonal_glue`).
3. Constructive full group-generation theorems (for EVERY matrix `M`, no finite enumeration):
   - `sp6_generated_by_transvections`: all of `Sp(6, 𝔽₂)` (order 1,451,520)
   - `orth6_generated_by_transvections`: all of `O(6, 𝔽₂)` (order 23,040)
   - `orth7_iso_sp6_generated`: all of `O(7, 𝔽₂) ≅ Sp(6, 𝔽₂)` (order 1,451,520)
   - `orth8_generated_by_transvections`: all of `O(8, 𝔽₂)` (order 185,794,560)
4. Base-`B` zero-carry Kronecker-substitution bridge lemmas proving exact equivalence between
   kernel-verified GMP `Nat` certificates and mathematical `Fin n → Bool` vector operations.
-/

namespace CSSPermGroups

/-! ## Section 1: Binary Vectors, Matrices, and Classical Groups over 𝔽₂ -/

abbrev Vec (n : Nat) := Fin n → Bool
abbrev Mat (k : Nat) := Fin k → Vec k

def vzero (n : Nat) : Vec n := fun _ => false
def allOnes (n : Nat) : Vec n := fun _ => true
def eVec (n : Nat) (i : Fin n) : Vec n := fun j => decide (j = i)
def vadd {n : Nat} (u v : Vec n) : Vec n := fun i => xor (u i) (v i)

/-- Parity fold over `Fin n`. -/
def xorFold {n : Nat} (f : Fin n → Bool) : Bool :=
  let rec go : (m : Nat) → (m ≤ n) → Bool → Bool
    | 0, _, acc => acc
    | m + 1, hm, acc => go m (Nat.le_of_lt hm) (xor acc (f ⟨m, hm⟩))
  go n (Nat.le_refl n) false

/-- Standard 𝔽₂ dot product on `Vec n`. -/
def bdot {n : Nat} (u v : Vec n) : Bool :=
  xorFold (fun i => u i && v i)

/-- Row-vector times matrix over 𝔽₂: `(u M)_j = ∑_i u_i M_{i,j}`. -/
def vmul {k : Nat} (u : Vec k) (M : Mat k) : Vec k :=
  fun j => xorFold (fun i => u i && M i j)

/-- Matrix multiplication over 𝔽₂. -/
def mmul {k : Nat} (A B : Mat k) : Mat k :=
  fun i => vmul (A i) B

def mId (k : Nat) : Mat k := fun i j => decide (i = j)
def mT {k : Nat} (M : Mat k) : Mat k := fun i j => M j i

/-- Orthogonal group `O(k, 𝔽₂) = { M ∈ GL(k, 𝔽₂) : M Mᵀ = I_k ∧ Mᵀ M = I_k }`. -/
def IsOrth (k : Nat) (M : Mat k) : Prop :=
  mmul M (mT M) = mId k ∧ mmul (mT M) M = mId k

/-- Standard 6×6 symplectic form `Ω₃` with blocks `[[0,1],[1,0]]` on `(0,1), (2,3), (4,5)`. -/
def omega6 : Mat 6 := fun i j =>
  decide ((i.val == 0 && j.val == 1) || (i.val == 1 && j.val == 0) ||
          (i.val == 2 && j.val == 3) || (i.val == 3 && j.val == 2) ||
          (i.val == 4 && j.val == 5) || (i.val == 5 && j.val == 4))

def sympDot6 (u v : Vec 6) : Bool :=
  xor (xor (u ⟨0, by decide⟩ && v ⟨1, by decide⟩) (u ⟨1, by decide⟩ && v ⟨0, by decide⟩))
      (xor (xor (u ⟨2, by decide⟩ && v ⟨3, by decide⟩) (u ⟨3, by decide⟩ && v ⟨2, by decide⟩))
           (xor (u ⟨4, by decide⟩ && v ⟨5, by decide⟩) (u ⟨5, by decide⟩ && v ⟨4, by decide⟩)))

/-- Symplectic group `Sp(6, 𝔽₂) = { M : M Ω₃ Mᵀ = Ω₃ ∧ Mᵀ Ω₃ M = Ω₃ }`. -/
def IsSp6 (M : Mat 6) : Prop :=
  mmul (mmul M omega6) (mT M) = omega6 ∧ mmul (mmul (mT M) omega6) M = omega6

/-- Symplectic transvection `t_v(x) = x + ω(x, v) v` (row matrix). -/
def sympTv (v : Vec 6) : Mat 6 :=
  fun i j => xor (decide (i = j)) (sympDot6 (eVec 6 i) v && v j)

/-- Orthogonal transvection `T_v(x) = x + (x · v) v` (row matrix). -/
def orthTv (k : Nat) (v : Vec k) : Mat k :=
  fun i j => xor (decide (i = j)) (v i && v j)

/-- Inductive closure of a generating set of `k × k` binary matrices under multiplication. -/
inductive InSubgroup {k : Nat} (gens : List (Mat k)) : Mat k → Prop where
  | id : InSubgroup gens (mId k)
  | gen {M : Mat k} : M ∈ gens → InSubgroup gens M
  | mul {A B : Mat k} : InSubgroup gens A → InSubgroup gens B → InSubgroup gens (mmul A B)

/-! ### Basic `xorFold` & Matrix Algebra Lemmas -/

private theorem xorFold_go_acc {n : Nat} (f : Fin n → Bool) :
    ∀ (m : Nat) (hm : m ≤ n) (acc : Bool),
      xorFold.go f m hm acc = xor acc (xorFold.go f m hm false) := by
  intro m
  induction m with
  | zero =>
    intro hm acc
    simp [xorFold.go]
  | succ m ih =>
    intro hm acc
    simp only [xorFold.go]
    rw [ih (Nat.le_of_lt hm) (xor acc (f ⟨m, hm⟩)), ih (Nat.le_of_lt hm) (xor false (f ⟨m, hm⟩))]
    cases acc <;> cases f ⟨m, hm⟩ <;> cases xorFold.go f m (Nat.le_of_lt hm) false <;> rfl

theorem xorFold_congr {n : Nat} {f g : Fin n → Bool} (h : ∀ i, f i = g i) :
    xorFold f = xorFold g := by
  have hg : f = g := funext h
  rw [hg]

theorem xorFold_false {n : Nat} : xorFold (fun _ : Fin n => false) = false := by
  unfold xorFold
  have : ∀ (m : Nat) (hm : m ≤ n), xorFold.go (fun _ : Fin n => false) m hm false = false := by
    intro m
    induction m with
    | zero => intro _; rfl
    | succ m ih =>
      intro hm
      simp only [xorFold.go, Bool.false_xor]
      exact ih (Nat.le_of_lt hm)
  exact this n (Nat.le_refl n)

theorem xorFold_xor {n : Nat} (f g : Fin n → Bool) :
    xorFold (fun i => xor (f i) (g i)) = xor (xorFold f) (xorFold g) := by
  unfold xorFold
  have : ∀ (m : Nat) (hm : m ≤ n),
      xorFold.go (fun i => xor (f i) (g i)) m hm false =
        xor (xorFold.go f m hm false) (xorFold.go g m hm false) := by
    intro m
    induction m with
    | zero => intro _; rfl
    | succ m ih =>
      intro hm
      simp only [xorFold.go, Bool.false_xor]
      rw [xorFold_go_acc (fun i => xor (f i) (g i)) m (Nat.le_of_lt hm),
          xorFold_go_acc f m (Nat.le_of_lt hm),
          xorFold_go_acc g m (Nat.le_of_lt hm),
          ih (Nat.le_of_lt hm)]
      cases f ⟨m, hm⟩ <;> cases g ⟨m, hm⟩ <;>
        cases xorFold.go f m (Nat.le_of_lt hm) false <;>
        cases xorFold.go g m (Nat.le_of_lt hm) false <;> rfl
  exact this n (Nat.le_refl n)

theorem xorFold_and_left {n : Nat} (c : Bool) (f : Fin n → Bool) :
    xorFold (fun i => c && f i) = (c && xorFold f) := by
  cases c
  · simp [xorFold_false]
  · simp

theorem xorFold_and_right {n : Nat} (f : Fin n → Bool) (c : Bool) :
    xorFold (fun i => f i && c) = (xorFold f && c) := by
  cases c
  · simp [xorFold_false]
  · simp

theorem xorFold_single {n : Nat} (k : Fin n) (f : Fin n → Bool) :
    xorFold (fun i => decide (i = k) && f i) = f k := by
  unfold xorFold
  have hbelow : ∀ (m : Nat) (hm : m ≤ n), k.val < m →
      xorFold.go (fun i => decide (i = k) && f i) m hm false = f k := by
    intro m
    induction m with
    | zero => intro _ hk; exact absurd hk (Nat.not_lt_zero _)
    | succ m ih =>
      intro hm hk
      simp only [xorFold.go, Bool.false_xor]
      rw [xorFold_go_acc _ m (Nat.le_of_lt hm)]
      by_cases hmk : m = k.val
      · have heq : (⟨m, hm⟩ : Fin n) = k := Fin.ext hmk
        have hzero : ∀ (t : Nat) (ht : t ≤ n), t ≤ k.val →
            xorFold.go (fun i => decide (i = k) && f i) t ht false = false := by
          intro t
          induction t with
          | zero => intro _ _; rfl
          | succ t iht =>
            intro ht htk
            simp only [xorFold.go, Bool.false_xor]
            have hne : (⟨t, ht⟩ : Fin n) ≠ k := fun h => by
              have : t = k.val := congrArg Fin.val h
              omega
            simp [hne, iht (Nat.le_of_lt ht) (Nat.le_of_lt htk)]
        rw [hzero m (Nat.le_of_lt hm) (Nat.le_of_eq hmk)]
        simp [heq]
      · have hne : (⟨m, hm⟩ : Fin n) ≠ k := fun h => hmk (congrArg Fin.val h)
        have hlt : k.val < m := by omega
        simp [hne, ih (Nat.le_of_lt hm) hlt]
  exact hbelow n (Nat.le_refl n) k.isLt

theorem xorFold_swap {n m : Nat} (f : Fin n → Fin m → Bool) :
    xorFold (fun i => xorFold (fun j => f i j)) =
      xorFold (fun j => xorFold (fun i => f i j)) := by
  unfold xorFold
  have : ∀ (a : Nat) (ha : a ≤ n),
      xorFold.go (fun i => xorFold.go (fun j => f i j) m (Nat.le_refl m) false) a ha false =
        xorFold.go (fun j => xorFold.go (fun i => f i j) a ha false) m (Nat.le_refl m) false := by
    intro a
    induction a with
    | zero =>
      intro ha
      simp only [xorFold.go]
      exact (xorFold_false (n := m)).symm
    | succ a ih =>
      intro ha
      simp only [xorFold.go, Bool.false_xor]
      rw [xorFold_go_acc _ a (Nat.le_of_lt ha), ih (Nat.le_of_lt ha)]
      have hstep : (fun j : Fin m => xorFold.go (fun i => f i j) a (Nat.le_of_lt ha) (f ⟨a, ha⟩ j)) =
          (fun j : Fin m => xor (f ⟨a, ha⟩ j) (xorFold.go (fun i => f i j) a (Nat.le_of_lt ha) false)) := by
        funext j
        exact xorFold_go_acc (fun i => f i j) a (Nat.le_of_lt ha) (f ⟨a, ha⟩ j)
      rw [hstep]
      exact (xorFold_xor (fun j => f ⟨a, ha⟩ j)
        (fun j => xorFold.go (fun i => f i j) a (Nat.le_of_lt ha) false)).symm
  exact this n (Nat.le_refl n)

theorem bdot_comm {n : Nat} (u v : Vec n) : bdot u v = bdot v u :=
  xorFold_congr fun i => Bool.and_comm (u i) (v i)

theorem bdot_vadd_left {n : Nat} (u v w : Vec n) :
    bdot (vadd u v) w = xor (bdot u w) (bdot v w) := by
  unfold bdot vadd
  rw [← xorFold_xor]
  exact xorFold_congr fun i => by cases u i <;> cases v i <;> cases w i <;> rfl

theorem bdot_vadd_right {n : Nat} (u v w : Vec n) :
    bdot u (vadd v w) = xor (bdot u v) (bdot u w) := by
  rw [bdot_comm, bdot_vadd_left, bdot_comm v u, bdot_comm w u]

theorem bdot_zero_left {n : Nat} (v : Vec n) : bdot (vzero n) v = false := by
  unfold bdot vzero
  simp [xorFold_false]

theorem bdot_zero_right {n : Nat} (u : Vec n) : bdot u (vzero n) = false := by
  rw [bdot_comm]; exact bdot_zero_left u

theorem vadd_comm {n : Nat} (u v : Vec n) : vadd u v = vadd v u :=
  funext fun i => Bool.xor_comm (u i) (v i)

theorem vadd_assoc {n : Nat} (u v w : Vec n) : vadd (vadd u v) w = vadd u (vadd v w) :=
  funext fun i => Bool.xor_assoc (u i) (v i) (w i)

theorem vadd_self {n : Nat} (u : Vec n) : vadd u u = vzero n :=
  funext fun i => Bool.xor_self (u i)

theorem vadd_zero_left {n : Nat} (u : Vec n) : vadd (vzero n) u = u :=
  funext fun i => Bool.false_xor (u i)

theorem vadd_zero_right {n : Nat} (u : Vec n) : vadd u (vzero n) = u :=
  funext fun i => Bool.xor_false (u i)

theorem vmul_id {k : Nat} (u : Vec k) : vmul u (mId k) = u := by
  funext j
  unfold vmul mId
  have h : (fun i : Fin k => u i && decide (i = j)) = (fun i : Fin k => decide (i = j) && u i) :=
    funext fun i => Bool.and_comm _ _
  rw [h, xorFold_single]

theorem mmul_id_right {k : Nat} (A : Mat k) : mmul A (mId k) = A :=
  funext fun i => vmul_id (A i)

theorem mmul_id_left {k : Nat} (A : Mat k) : mmul (mId k) A = A := by
  funext i j
  unfold mmul vmul mId
  have h : (fun r : Fin k => decide (i = r) && A r j) = (fun r : Fin k => decide (r = i) && A r j) :=
    funext fun r => by
      by_cases hir : i = r
      · subst hir; rfl
      · have hri : r ≠ i := fun h => hir h.symm
        simp [hir, hri]
  rw [h, xorFold_single]

theorem vmul_mmul {k : Nat} (u : Vec k) (A B : Mat k) :
    vmul u (mmul A B) = vmul (vmul u A) B := by
  funext j
  unfold vmul mmul
  have h1 : (fun i : Fin k => u i && xorFold (fun r => A i r && B r j)) =
      (fun i : Fin k => xorFold (fun r => (u i && A i r) && B r j)) := by
    funext i
    rw [← xorFold_and_left]
    exact xorFold_congr fun r => (Bool.and_assoc _ _ _).symm
  change xorFold (fun i : Fin k => u i && xorFold (fun r => A i r && B r j)) = _
  rw [h1, xorFold_swap]
  exact xorFold_congr fun r => xorFold_and_right (fun i => u i && A i r) (B r j)

theorem mmul_assoc {k : Nat} (A B C : Mat k) : mmul (mmul A B) C = mmul A (mmul B C) :=
  funext fun i => (vmul_mmul (A i) B C).symm

theorem mT_mT {k : Nat} (A : Mat k) : mT (mT A) = A := rfl

theorem mT_mmul {k : Nat} (A B : Mat k) : mT (mmul A B) = mmul (mT B) (mT A) := by
  funext i j
  unfold mT mmul vmul
  exact xorFold_congr fun r => Bool.and_comm (A j r) (B r i)

theorem bdot_vmul {k : Nat} (u v : Vec k) (M : Mat k) :
    bdot (vmul u M) v = bdot u (vmul v (mT M)) := by
  unfold bdot vmul mT
  have h1 : (fun j : Fin k => xorFold (fun i => u i && M i j) && v j) =
      (fun j : Fin k => xorFold (fun i => u i && (v j && M i j))) := by
    funext j
    rw [← xorFold_and_right]
    exact xorFold_congr fun i => by cases u i <;> cases M i j <;> cases v j <;> rfl
  rw [h1, xorFold_swap]
  exact xorFold_congr fun i => xorFold_and_left (u i) (fun j => v j && M i j)

theorem isOrth_bdot {k : Nat} {M : Mat k} (hM : IsOrth k M) (u v : Vec k) :
    bdot (vmul u M) (vmul v M) = bdot u v := by
  rw [bdot_vmul, ← vmul_mmul, hM.1, vmul_id]

theorem isOrth_mul {k : Nat} {A B : Mat k} (hA : IsOrth k A) (hB : IsOrth k B) :
    IsOrth k (mmul A B) := by
  refine ⟨?_, ?_⟩
  · rw [mT_mmul, mmul_assoc, ← mmul_assoc B (mT B) (mT A), hB.1, mmul_id_left, hA.1]
  · rw [mT_mmul, mmul_assoc, ← mmul_assoc (mT A) A B, hA.2, mmul_id_left, hB.2]

/-! ### Section 2: SSD CSS Codes, Permutations, and Abstract Lifting / Gluing Theorems -/

/-- Linear combination of rows of `H` selected by coefficient list `c`. -/
def rowSpan {n : Nat} : List (Vec n) → List Bool → Vec n
  | [], _ => vzero n
  | _, [] => vzero n
  | h :: hs, b :: bs => if b then vadd h (rowSpan hs bs) else rowSpan hs bs

def InSpan {n : Nat} (H : List (Vec n)) (v : Vec n) : Prop :=
  ∃ c : List Bool, rowSpan H c = v

theorem rowSpan_zero_mem {n : Nat} (H : List (Vec n)) : InSpan H (vzero n) :=
  ⟨[], by cases H <;> rfl⟩

theorem inSpan_vadd {n : Nat} {H : List (Vec n)} {u v : Vec n}
    (hu : InSpan H u) (hv : InSpan H v) : InSpan H (vadd u v) := by
  rcases hu with ⟨cu, rfl⟩
  rcases hv with ⟨cv, rfl⟩
  have hcombine : ∀ (L : List (Vec n)) (a b : List Bool),
      ∃ c, rowSpan L c = vadd (rowSpan L a) (rowSpan L b) := by
    intro L
    induction L with
    | nil =>
      intro a b
      exact ⟨[], by simp [rowSpan, vadd_zero_left]⟩
    | cons h hs ih =>
      intro a b
      cases a with
      | nil =>
        exact ⟨b, by simp [rowSpan, vadd_zero_left]⟩
      | cons ba as =>
        cases b with
        | nil =>
          exact ⟨ba :: as, by simp [rowSpan, vadd_zero_right]⟩
        | cons bb bs =>
          obtain ⟨cs, hcs⟩ := ih as bs
          refine ⟨xor ba bb :: cs, ?_⟩
          funext q
          cases ba <;> cases bb <;> simp [rowSpan, hcs, vadd] <;>
            cases h q <;> cases rowSpan hs as q <;> cases rowSpan hs bs q <;> rfl
  exact hcombine H cu cv

theorem bdot_rowSpan_eq_false {n : Nat} {H : List (Vec n)} {u : Vec n}
    (horth : ∀ h ∈ H, bdot u h = false) :
    ∀ c, bdot u (rowSpan H c) = false := by
  induction H with
  | nil => intro c; simp [rowSpan, bdot_zero_right]
  | cons h hs ih =>
    intro c
    cases c with
    | nil => simp [rowSpan, bdot_zero_right]
    | cons b bs =>
      have hh : bdot u h = false := horth h (List.Mem.head _)
      have hhs : ∀ x ∈ hs, bdot u x = false := fun x hx => horth x (List.Mem.tail _ hx)
      cases b
      · simp [rowSpan, ih hhs bs]
      · simp [rowSpan, bdot_vadd_right, hh, ih hhs bs]

/-- Certificate for `1_n ∉ span(H)`: any vector orthogonal to `H` of odd weight certifies it. -/
theorem not_inSpan_allOnes_of_odd_orth {n : Nat} {H : List (Vec n)} (u : Vec n)
    (horth : ∀ h ∈ H, bdot u h = false) (hodd : bdot u (allOnes n) = true) :
    ¬ InSpan H (allOnes n) := by
  rintro ⟨c, hc⟩
  have h0 := bdot_rowSpan_eq_false horth c
  rw [hc, hodd] at h0
  exact Bool.noConfusion h0

/-- A strictly self-dual (SSD) CSS code is a binary self-orthogonal stabilizer generator list `H`. -/
def IsSSDCode {n : Nat} (H : List (Vec n)) : Prop :=
  ∀ a ∈ H, ∀ b ∈ H, bdot a b = false

/-- Physical qubit permutation `(σ, σInv)` on `Fin n`. -/
def IsPerm (n : Nat) (σ σInv : Fin n → Fin n) : Prop :=
  (∀ i, σ (σInv i) = i) ∧ (∀ i, σInv (σ i) = i)

/-- Action of a physical permutation `σ` on a binary Pauli support vector `v : Vec n`:
    bit `i` moves to position `σ i`, so `(applyPerm σInv v) j = v (σInv j)`. -/
def applyPerm {n : Nat} (σInv : Fin n → Fin n) (v : Vec n) : Vec n :=
  fun j => v (σInv j)

theorem applyPerm_id {n : Nat} (v : Vec n) : applyPerm id v = v := rfl

theorem applyPerm_comp {n : Nat} (f g : Fin n → Fin n) (v : Vec n) :
    applyPerm f (applyPerm g v) = applyPerm (fun i => g (f i)) v := rfl

theorem applyPerm_vadd {n : Nat} (σInv : Fin n → Fin n) (u v : Vec n) :
    applyPerm σInv (vadd u v) = vadd (applyPerm σInv u) (applyPerm σInv v) := rfl

theorem applyPerm_vzero {n : Nat} (σInv : Fin n → Fin n) :
    applyPerm σInv (vzero n) = vzero n := rfl

theorem applyPerm_rowSpan {n : Nat} (σInv : Fin n → Fin n) (H : List (Vec n)) (c : List Bool) :
    applyPerm σInv (rowSpan H c) = rowSpan (H.map (applyPerm σInv)) c := by
  induction H generalizing c with
  | nil => simp [rowSpan, applyPerm_vzero]
  | cons h hs ih =>
    cases c with
    | nil => simp [rowSpan, applyPerm_vzero]
    | cons b bs =>
      cases b <;> simp [rowSpan, applyPerm_vadd, ih]

/-- Linear combination of a `Fin k`-indexed logical basis `L` with coefficient vector `c : Vec k`. -/
def finSpan {n k : Nat} (L : Fin k → Vec n) (c : Vec k) : Vec n :=
  fun q => xorFold (fun i => c i && L i q)

theorem finSpan_eVec {n k : Nat} (L : Fin k → Vec n) (i : Fin k) :
    finSpan L (eVec k i) = L i := by
  funext q
  exact xorFold_single i (fun r => L r q)

theorem finSpan_vmul {n k : Nat} (L : Fin k → Vec n) (c : Vec k) (M : Mat k) :
    finSpan (fun i => finSpan L (M i)) c = finSpan L (vmul c M) := by
  funext q
  unfold finSpan vmul
  have h1 : (fun i : Fin k => c i && xorFold (fun j => M i j && L j q)) =
      (fun i : Fin k => xorFold (fun j => (c i && M i j) && L j q)) := by
    funext i
    rw [← xorFold_and_left]
    exact xorFold_congr fun j => (Bool.and_assoc _ _ _).symm
  rw [h1, xorFold_swap]
  exact xorFold_congr fun j => xorFold_and_right (fun i => c i && M i j) (L j q)

theorem applyPerm_finSpan {n k : Nat} (σInv : Fin n → Fin n) (L : Fin k → Vec n) (c : Vec k) :
    applyPerm σInv (finSpan L c) = finSpan (fun i => applyPerm σInv (L i)) c := rfl

theorem finSpan_vadd_inSpan {n k : Nat} {H : List (Vec n)} (L L' : Fin k → Vec n)
    (hdiff : ∀ i, InSpan H (vadd (L i) (L' i))) (c : Vec k) :
    InSpan H (vadd (finSpan L c) (finSpan L' c)) := by
  have hgo : ∀ (m : Nat) (hm : m ≤ k),
      InSpan H (fun q => xorFold.go (fun i => c i && xor (L i q) (L' i q)) m hm false) := by
    intro m
    induction m with
    | zero =>
      intro _
      exact rowSpan_zero_mem H
    | succ m ih =>
      intro hm
      have hrest := ih (Nat.le_of_lt hm)
      have hstep : (fun q => xorFold.go (fun i => c i && xor (L i q) (L' i q)) (m + 1) hm false) =
          vadd (if c ⟨m, hm⟩ then vadd (L ⟨m, hm⟩) (L' ⟨m, hm⟩) else vzero n)
               (fun q => xorFold.go (fun i => c i && xor (L i q) (L' i q)) m (Nat.le_of_lt hm) false) := by
        funext q
        simp only [xorFold.go, Bool.false_xor]
        rw [xorFold_go_acc _ m (Nat.le_of_lt hm)]
        cases c ⟨m, hm⟩ <;> simp [vadd, vzero]
      rw [hstep]
      cases c ⟨m, hm⟩
      · exact inSpan_vadd (rowSpan_zero_mem H) hrest
      · exact inSpan_vadd (hdiff ⟨m, hm⟩) hrest
  have heq : vadd (finSpan L c) (finSpan L' c) =
      (fun q => xorFold (fun i => c i && xor (L i q) (L' i q))) := by
    funext q
    unfold vadd finSpan
    rw [← xorFold_xor]
    exact xorFold_congr fun i => by cases c i <;> cases L i q <;> cases L' i q <;> rfl
  rw [heq]
  exact hgo k (Nat.le_refl k)

/-- A physical permutation `(σ, σInv)` preserves `C = span(H)` and induces logical action `M : Mat k`
    on the CSS logical basis `L : Fin k → Vec n` (i.e. `σ(L_i) ≡ (M L)_i (mod span(H))`). -/
def InducesLogicalAction {n k : Nat} (H : List (Vec n)) (L : Fin k → Vec n)
    (σInv : Fin n → Fin n) (M : Mat k) : Prop :=
  (∀ h ∈ H, InSpan H (applyPerm σInv h)) ∧
  (∀ i : Fin k, InSpan H (vadd (applyPerm σInv (L i)) (finSpan L (M i))))

theorem inSpan_applyPerm_of_preserves {n : Nat} {H : List (Vec n)} {σInv : Fin n → Fin n}
    (hpres : ∀ h ∈ H, InSpan H (applyPerm σInv h)) {v : Vec n} (hv : InSpan H v) :
    InSpan H (applyPerm σInv v) := by
  rcases hv with ⟨c, rfl⟩
  induction H generalizing c with
  | nil => simp [rowSpan, applyPerm_vzero]; exact rowSpan_zero_mem _
  | cons h hs ih =>
    cases c with
    | nil => simp [rowSpan, applyPerm_vzero]; exact rowSpan_zero_mem _
    | cons b bs =>
      have h1 : InSpan (h :: hs) (applyPerm σInv h) := hpres h (List.Mem.head _)
      have hrest : ∀ x ∈ hs, InSpan (h :: hs) (applyPerm σInv x) :=
        fun x hx => hpres x (List.Mem.tail _ hx)
      have hsub : ∀ (L0 : List (Vec n)) (c0 : List Bool),
          (∀ x ∈ L0, InSpan (h :: hs) (applyPerm σInv x)) →
          InSpan (h :: hs) (applyPerm σInv (rowSpan L0 c0)) := by
        intro L0
        induction L0 with
        | nil => intro c0 _; simp [rowSpan, applyPerm_vzero]; exact rowSpan_zero_mem _
        | cons x xs ihx =>
          intro c0 hx0
          cases c0 with
          | nil => simp [rowSpan, applyPerm_vzero]; exact rowSpan_zero_mem _
          | cons b0 bs0 =>
            have hxx := hx0 x (List.Mem.head _)
            have hxs := ihx bs0 (fun y hy => hx0 y (List.Mem.tail _ hy))
            cases b0
            · simp [rowSpan]; exact hxs
            · simp [rowSpan, applyPerm_vadd]; exact inSpan_vadd hxx hxs
      cases b
      · simp [rowSpan]; exact hsub hs bs hrest
      · simp [rowSpan, applyPerm_vadd]; exact inSpan_vadd h1 (hsub hs bs hrest)

theorem inducesLogicalAction_id {n k : Nat} (H : List (Vec n)) (L : Fin k → Vec n) :
    InducesLogicalAction H L id (mId k) := by
  refine ⟨fun h hh => ?_, fun i => ?_⟩
  · -- h ∈ H → InSpan H h
    induction H with
    | nil => cases hh
    | cons x xs ih =>
      cases hh with
      | head => exact ⟨[true], by cases xs <;> simp [rowSpan, vadd_zero_right, applyPerm_id]⟩
      | tail _ hmem =>
        obtain ⟨c, hc⟩ := ih hmem
        exact ⟨false :: c, by simp [rowSpan, hc]⟩
  · have h1 : finSpan L (mId k i) = L i := by
      have hm : mId k i = eVec k i := funext fun j => by
        unfold mId eVec
        by_cases h : i = j <;> simp [h, eq_comm]
      rw [hm, finSpan_eVec]
    rw [applyPerm_id, h1, vadd_self]
    exact rowSpan_zero_mem H

theorem inducesLogicalAction_comp {n k : Nat} {H : List (Vec n)} {L : Fin k → Vec n}
    {σ₁Inv σ₂Inv : Fin n → Fin n} {M₁ M₂ : Mat k}
    (h1 : InducesLogicalAction H L σ₁Inv M₁)
    (h2 : InducesLogicalAction H L σ₂Inv M₂) :
    InducesLogicalAction H L (fun q => σ₁Inv (σ₂Inv q)) (mmul M₁ M₂) := by
  -- Note: if σ₁ has inverse σ₁Inv and σ₂ has inverse σ₂Inv, then (σ₂ ∘ σ₁) has inverse (σ₁Inv ∘ σ₂Inv)!
  -- And applyPerm (σ₁Inv ∘ σ₂Inv) v = applyPerm σ₂Inv (applyPerm σ₁Inv v)!
  refine ⟨fun h hh => inSpan_applyPerm_of_preserves h2.1 (h1.1 h hh), fun i => ?_⟩
  have ha : InSpan H (vadd (applyPerm σ₂Inv (applyPerm σ₁Inv (L i))) (applyPerm σ₂Inv (finSpan L (M₁ i)))) := by
    rw [← applyPerm_vadd]
    exact inSpan_applyPerm_of_preserves h2.1 (h1.2 i)
  have hb : InSpan H (vadd (applyPerm σ₂Inv (finSpan L (M₁ i))) (finSpan L (mmul M₁ M₂ i))) := by
    rw [applyPerm_finSpan]
    have hmm : finSpan L (mmul M₁ M₂ i) = finSpan (fun j => finSpan L (M₂ j)) (M₁ i) :=
      (finSpan_vmul L (M₁ i) M₂).symm
    rw [hmm]
    exact finSpan_vadd_inSpan _ _ h2.2 (M₁ i)
  have hc := inSpan_vadd ha hb
  have hsimp : vadd (vadd (applyPerm σ₂Inv (applyPerm σ₁Inv (L i))) (applyPerm σ₂Inv (finSpan L (M₁ i))))
      (vadd (applyPerm σ₂Inv (finSpan L (M₁ i))) (finSpan L (mmul M₁ M₂ i))) =
      vadd (applyPerm (fun q => σ₁Inv (σ₂Inv q)) (L i)) (finSpan L (mmul M₁ M₂ i)) := by
    funext q
    simp only [vadd, applyPerm]
    cases L i (σ₁Inv (σ₂Inv q)) <;> cases finSpan L (M₁ i) (σ₂Inv q) <;> cases finSpan L (mmul M₁ M₂ i) q <;> rfl
  rw [hsimp] at hc
  exact hc

theorem isPerm_id (n : Nat) : IsPerm n id id := ⟨fun _ => rfl, fun _ => rfl⟩

theorem isPerm_comp {n : Nat} {σ₁ σ₁Inv σ₂ σ₂Inv : Fin n → Fin n}
    (h1 : IsPerm n σ₁ σ₁Inv) (h2 : IsPerm n σ₂ σ₂Inv) :
    IsPerm n (fun i => σ₂ (σ₁ i)) (fun i => σ₁Inv (σ₂Inv i)) :=
  ⟨fun i => by dsimp only; rw [h1.1, h2.1], fun i => by dsimp only; rw [h2.2, h1.2]⟩

/-- Any matrix in `InSubgroup realized` is realized by a physical qubit permutation! -/
theorem subgroup_realized {n k : Nat} {H : List (Vec n)} {L : Fin k → Vec n}
    {gens : List (Mat k)}
    (hgens : ∀ M ∈ gens, ∃ σ σInv, IsPerm n σ σInv ∧ InducesLogicalAction H L σInv M)
    {M : Mat k} (hM : InSubgroup gens M) :
    ∃ σ σInv, IsPerm n σ σInv ∧ InducesLogicalAction H L σInv M := by
  induction hM with
  | id => exact ⟨id, id, isPerm_id n, inducesLogicalAction_id H L⟩
  | gen hm => exact hgens _ hm
  | mul _ _ ihA ihB =>
    rcases ihA with ⟨σ₁, σ₁Inv, hp1, hi1⟩
    rcases ihB with ⟨σ₂, σ₂Inv, hp2, hi2⟩
    exact ⟨fun i => σ₂ (σ₁ i), fun i => σ₁Inv (σ₂Inv i),
      isPerm_comp hp1 hp2, inducesLogicalAction_comp hi1 hi2⟩

/-! ### Section 3: Base-`B` Zero-Carry Kronecker Bridge Lemmas -/

def digit (B x i : Nat) : Nat := (x / B ^ i) % B

def vecOfGMP (n B x : Nat) : Vec n :=
  fun i => digit B x i.val % 2 == 1

def digitsBound (n B bound x : Nat) : Bool :=
  let rec go : Nat → Nat → Bool
    | 0, rem => rem == 0
    | k + 1, rem => (rem % B < bound) && go k (rem / B)
  go n x

def polyVal (B : Nat) (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | m + 1 => polyVal B f m + f m * B ^ m

private theorem polyVal_lt (B : Nat) (f : Nat → Nat) :
    ∀ m, (∀ i, i < m → f i < B) → polyVal B f m < B ^ m := by
  intro m
  induction m with
  | zero => intro _; simp [polyVal]
  | succ m ih =>
    intro hf
    simp only [polyVal]
    have h1 := ih (fun i hi => hf i (Nat.lt_succ_of_lt hi))
    have h2 : f m < B := hf m (Nat.lt_succ_self m)
    have h3 : f m + 1 ≤ B := h2
    have h4 : (f m + 1) * B ^ m ≤ B * B ^ m := Nat.mul_le_mul_right (B ^ m) h3
    rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm B (B ^ m), ← Nat.pow_succ] at h4
    change polyVal B f m + f m * B ^ m < B ^ (m + 1)
    have hpow_eq : B ^ m.succ = B ^ (m + 1) := rfl
    omega

private theorem polyVal_eq_of_digitsBound (B bound : Nat) :
    ∀ n x, digitsBound.go B bound n x = true →
      x = polyVal B (digit B x) n ∧ ∀ i, i < n → digit B x i < bound := by
  intro n
  induction n with
  | zero =>
    intro x hx
    simp only [digitsBound.go, beq_iff_eq] at hx
    subst hx
    exact ⟨rfl, fun i hi => absurd hi (Nat.not_lt_zero i)⟩
  | succ k ih =>
    intro x hx
    simp only [digitsBound.go, Bool.and_eq_true, decide_eq_true_eq] at hx
    rcases hx with ⟨h0, hrest⟩
    obtain ⟨hdiv_eq, hdig_rest⟩ := ih (x / B) hrest
    have hdig_shift : ∀ j, digit B (x / B) j = digit B x (j + 1) := by
      intro j
      simp only [digit, Nat.pow_succ', ← Nat.div_div_eq_div_mul]
    have hpoly_shift : ∀ m, B * polyVal B (digit B (x / B)) m + x % B =
        polyVal B (digit B x) (m + 1) := by
      intro m
      induction m with
      | zero => simp [polyVal, digit]
      | succ m ihm =>
        have hstep : polyVal B (digit B x) (m + 2) =
            polyVal B (digit B x) (m + 1) + digit B x (m + 1) * B ^ (m + 1) := rfl
        rw [hstep, ← ihm]
        simp only [polyVal, Nat.mul_add]
        rw [← hdig_shift m]
        have : B * (digit B (x / B) m * B ^ m) = digit B (x / B) m * B ^ (m + 1) := by
          rw [Nat.pow_succ', ← Nat.mul_assoc, Nat.mul_comm B (digit B (x / B) m), Nat.mul_assoc]
        rw [this]
        omega
    have hx_eq : x = polyVal B (digit B x) (k + 1) := by
      calc x = B * (x / B) + x % B := (Nat.div_add_mod x B).symm
        _ = B * polyVal B (digit B (x / B)) k + x % B := by rw [← hdiv_eq]
        _ = polyVal B (digit B x) (k + 1) := hpoly_shift k
    refine ⟨hx_eq, fun i hi => ?_⟩
    cases i with
    | zero => simpa [digit] using h0
    | succ j =>
      rw [← hdig_shift j]
      exact hdig_rest j (Nat.lt_of_succ_lt_succ hi)

private theorem digit_polyVal (B : Nat) (hB : 0 < B) (f : Nat → Nat) :
    ∀ m, (∀ i, i < m → f i < B) → ∀ k, k < m → digit B (polyVal B f m) k = f k := by
  intro m
  induction m with
  | zero => intro _ k hk; exact absurd hk (Nat.not_lt_zero k)
  | succ m ih =>
    intro hf k hk
    have hlow_lt : polyVal B f m < B ^ m := polyVal_lt B f m (fun i hi => hf i (Nat.lt_succ_of_lt hi))
    by_cases hkm : k = m
    · subst hkm
      simp only [digit, polyVal]
      have hdiv : (polyVal B f k + f k * B ^ k) / B ^ k = f k := by
        rw [Nat.add_mul_div_right _ _ (Nat.pow_pos hB), Nat.div_eq_of_lt hlow_lt, Nat.zero_add]
      rw [hdiv, Nat.mod_eq_of_lt (hf k (Nat.lt_succ_self k))]
    · have hlt : k < m := by omega
      simp only [digit, polyVal]
      have hpow : B ^ m = B ^ k * B ^ (m - k) := by rw [← Nat.pow_add, Nat.add_sub_of_le (Nat.le_of_lt hlt)]
      have hmk : 1 ≤ m - k := by omega
      have hpow2 : B ^ (m - k) = B * B ^ (m - k - 1) := by
        conv => lhs; rw [← Nat.sub_add_cancel hmk, Nat.pow_succ']
      have hdiv : (polyVal B f m + f m * B ^ m) / B ^ k =
          polyVal B f m / B ^ k + f m * B ^ (m - k) := by
        rw [hpow, ← Nat.mul_assoc, Nat.mul_comm (f m) (B ^ k), Nat.mul_assoc,
            Nat.mul_comm (B ^ k) (f m * B ^ (m - k)),
            Nat.add_mul_div_right _ _ (Nat.pow_pos hB)]
      rw [hdiv, hpow2, ← Nat.mul_assoc, Nat.mul_comm (f m) B, Nat.mul_assoc, Nat.add_mul_mod_self_left]
      exact ih (fun i hi => hf i (Nat.lt_succ_of_lt hi)) k hlt

/-- Exact zero-carry addition of two base-`B` polynomials! -/
theorem polyVal_add (B : Nat) (f g : Nat → Nat) :
    ∀ m, polyVal B f m + polyVal B g m = polyVal B (fun i => f i + g i) m := by
  intro m
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [polyVal]
    rw [Nat.add_mul]
    omega

/-- Key zero-carry parity witness lemma: if `x` and `y` have digits `< bound` and `x + y = 2 * w`
    with `w` having digits `< B / 2` (and `2 * (B / 2) ≤ B`, `2 * bound ≤ B`),
    then `x` and `y` have IDENTICAL digit parities on all `0..n-1`! -/
theorem vecOfGMP_eq_of_double_witness {n B x y w : Nat}
    (hB : 0 < B) (h2B : 2 * (B / 2) ≤ B)
    (hx : x = polyVal B (digit B x) n) (hxd : ∀ i, i < n → digit B x i < B / 2)
    (hy : y = polyVal B (digit B y) n) (hyd : ∀ i, i < n → digit B y i < B / 2)
    (hw : digitsBound n B (B / 2) w = true)
    (heq : x + y = 2 * w) :
    vecOfGMP n B x = vecOfGMP n B y := by
  obtain ⟨hw_eq, hwd⟩ := polyVal_eq_of_digitsBound B (B / 2) n w hw
  have h2w : 2 * w = polyVal B (fun i => 2 * digit B w i) n := by
    conv => lhs; rw [hw_eq]
    have hmul : ∀ m, 2 * polyVal B (digit B w) m = polyVal B (fun i => 2 * digit B w i) m := by
      intro m
      induction m with
      | zero => rfl
      | succ m ih =>
        simp only [polyVal, Nat.mul_add, ih, Nat.mul_assoc]
    exact hmul n
  have hxy : x + y = polyVal B (fun i => digit B x i + digit B y i) n := by
    conv => lhs; rw [hx, hy]
    exact polyVal_add B (digit B x) (digit B y) n
  funext i
  have hdx : digit B x i.val + digit B y i.val < B := by
    have := hxd i.val i.isLt
    have := hyd i.val i.isLt
    omega
  have hdw : 2 * digit B w i.val < B := by
    have := hwd i.val i.isLt
    omega
  have hsum_eq : digit B x i.val + digit B y i.val = 2 * digit B w i.val := by
    have h1 := digit_polyVal B hB (fun j => digit B x j + digit B y j) n
      (fun j hj => by have := hxd j hj; have := hyd j hj; omega) i.val i.isLt
    have h2 := digit_polyVal B hB (fun j => 2 * digit B w j) n
      (fun j hj => by have := hwd j hj; omega) i.val i.isLt
    rw [← hxy, heq, h2w] at h1
    rw [h2] at h1
    exact h1.symm
  unfold vecOfGMP
  have : digit B x i.val % 2 = digit B y i.val % 2 := by omega
  rw [this]

/-- Check that `y` is the exact digit-reversal of `x` in base `B` of length `n`. -/
def isRevNat (n B x y : Nat) : Bool :=
  let rec go : Nat → Nat → Nat → Bool
    | 0, rx, ry => rx == 0 && ry == 0
    | k + 1, rx, ry => (rx % B == (ry / B ^ k) % B) && go k (rx / B) (ry % B ^ k)
  go n x y

private theorem isRevNat_spec (B : Nat) (hB : 0 < B) :
    ∀ n x y, isRevNat.go B n x y = true →
      ∀ i, i < n → digit B y (n - 1 - i) = digit B x i := by
  intro n
  induction n with
  | zero =>
    intro x y _ i hi
    exact absurd hi (Nat.not_lt_zero i)
  | succ k ih =>
    intro x y h
    simp only [isRevNat.go, Bool.and_eq_true, beq_iff_eq] at h
    rcases h with ⟨h0, hrest⟩
    have hrev := ih (x / B) (y % B ^ k) hrest
    have hdig_shift : ∀ j, digit B (x / B) j = digit B x (j + 1) := fun j => by
      simp only [digit, Nat.pow_succ', ← Nat.div_div_eq_div_mul]
    have hdig_ymod : ∀ j, j < k → digit B (y % B ^ k) j = digit B y j := by
      intro j hj
      have hpow : B ^ k = B ^ j * B ^ (k - j) := by rw [← Nat.pow_add, Nat.add_sub_of_le (Nat.le_of_lt hj)]
      have hkj : 1 ≤ k - j := by omega
      have hpow2 : B ^ (k - j) = B * B ^ (k - j - 1) := by
        conv => lhs; rw [← Nat.sub_add_cancel hkj, Nat.pow_succ']
      have hsplit : y = y % B ^ k + (y / B ^ k * B ^ (k - j)) * B ^ j := by
        have h1 : y = B ^ k * (y / B ^ k) + y % B ^ k := (Nat.div_add_mod y (B ^ k)).symm
        have h2 : B ^ k * (y / B ^ k) = (y / B ^ k * B ^ (k - j)) * B ^ j := by
          calc B ^ k * (y / B ^ k) = (B ^ j * B ^ (k - j)) * (y / B ^ k) := by rw [hpow]
            _ = (y / B ^ k * B ^ (k - j)) * B ^ j := by
              rw [Nat.mul_comm (B ^ j) (B ^ (k - j)), Nat.mul_assoc,
                  Nat.mul_comm (B ^ j) (y / B ^ k), ← Nat.mul_assoc,
                  Nat.mul_comm (B ^ (k - j)) (y / B ^ k)]
        rw [h2, Nat.add_comm] at h1
        exact h1
      have hdiv_y : y / B ^ j = (y % B ^ k) / B ^ j + y / B ^ k * B ^ (k - j) := by
        conv => lhs; rw [hsplit]
        rw [Nat.add_mul_div_right _ _ (Nat.pow_pos hB)]
      unfold digit
      rw [hdiv_y, hpow2]
      have hmulB : y / B ^ k * (B * B ^ (k - j - 1)) = B * (y / B ^ k * B ^ (k - j - 1)) := by
        rw [← Nat.mul_assoc, Nat.mul_comm (y / B ^ k) B, Nat.mul_assoc]
      rw [hmulB, Nat.add_mul_mod_self_left]
    intro i hi
    cases i with
    | zero =>
      simp only [Nat.add_sub_cancel, Nat.sub_zero, digit, Nat.pow_zero, Nat.div_one]
      exact h0.symm
    | succ j =>
      have hj : j < k := Nat.lt_of_succ_lt_succ hi
      have hsub : k + 1 - 1 - (j + 1) = k - 1 - j := by omega
      rw [hsub, ← hdig_ymod (k - 1 - j) (by omega), hrev j hj, hdig_shift j]

/-- Convolution coefficient `c_k = ∑_{i < m, i ≤ k, k - i < n} f i * g (k - i)`. -/
def convCoeff (f g : Nat → Nat) (n : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | m + 1, k =>
    convCoeff f g n m k + if m ≤ k ∧ k - m < n then f m * g (k - m) else 0

private theorem polyVal_congr (B : Nat) {f g : Nat → Nat} (m : Nat)
    (h : ∀ i, i < m → f i = g i) : polyVal B f m = polyVal B g m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [polyVal, ih (fun i hi => h i (Nat.lt_succ_of_lt hi)), h m (Nat.lt_succ_self m)]

private theorem polyVal_extend_zero (B : Nat) (f : Nat → Nat) (m : Nat) :
    ∀ extra, (∀ i, m ≤ i → f i = 0) → polyVal B f (m + extra) = polyVal B f m := by
  intro extra
  induction extra with
  | zero => intro _; rfl
  | succ e ih =>
    intro h0
    have hstep : polyVal B f (m + (e + 1)) = polyVal B f (m + e) + f (m + e) * B ^ (m + e) := rfl
    rw [hstep, h0 (m + e) (Nat.le_add_right m e), Nat.zero_mul, Nat.add_zero]
    exact ih h0

private theorem polyVal_shift_mul (B c : Nat) (g : Nat → Nat) (m n : Nat) :
    c * B ^ m * polyVal B g n =
      polyVal B (fun k => if m ≤ k ∧ k - m < n then c * g (k - m) else 0) (m + n) := by
  induction n with
  | zero =>
    simp only [polyVal, Nat.mul_zero, Nat.add_zero]
    have : ∀ t, polyVal B (fun _ => 0) t = 0 := by
      intro t; induction t with
      | zero => rfl
      | succ t iht => simp [polyVal, iht]
    symm
    rw [polyVal_congr B m (g := fun _ => 0) (fun i _ => by simp)]
    exact this m
  | succ n ih =>
    have h1 : c * B ^ m * polyVal B g (n + 1) =
        c * B ^ m * polyVal B g n + c * g n * B ^ (m + n) := by
      simp only [polyVal, Nat.mul_add]
      congr 1
      rw [Nat.pow_add]
      have : c * B ^ m * (g n * B ^ n) = c * g n * (B ^ m * B ^ n) := by
        rw [Nat.mul_assoc, Nat.mul_comm (B ^ m) (g n * B ^ n), Nat.mul_assoc (g n),
            Nat.mul_comm (B ^ n) (B ^ m), ← Nat.mul_assoc c]
      exact this
    have h2 : polyVal B (fun k => if m ≤ k ∧ k - m < n + 1 then c * g (k - m) else 0) (m + (n + 1)) =
        polyVal B (fun k => if m ≤ k ∧ k - m < n + 1 then c * g (k - m) else 0) (m + n) +
        (if m ≤ m + n ∧ m + n - m < n + 1 then c * g (m + n - m) else 0) * B ^ (m + n) := rfl
    rw [h1, ih, h2]
    have hcond1 : m ≤ m + n := Nat.le_add_right m n
    have hcond2 : n < n + 1 := Nat.lt_succ_self n
    simp only [Nat.add_sub_cancel_left, hcond1, hcond2, and_self, ↓reduceIte]
    congr 1
    apply polyVal_congr
    intro k hk
    by_cases hmk : m ≤ k
    · have hlt1 : k - m < n := by omega
      have hlt2 : k - m < n + 1 := by omega
      simp [hmk, hlt1, hlt2]
    · simp [hmk]

private theorem polyVal_mul (B : Nat) (f g : Nat → Nat) (m n : Nat) :
    polyVal B f m * polyVal B g n = polyVal B (convCoeff f g n m) (m + n) := by
  induction m with
  | zero =>
    simp only [polyVal, Nat.zero_mul, Nat.zero_add]
    have : ∀ t, polyVal B (fun _ => 0) t = 0 := by
      intro t; induction t with
      | zero => rfl
      | succ t iht => simp [polyVal, iht]
    symm
    exact this n
  | succ m ih =>
    have hmul : polyVal B f (m + 1) * polyVal B g n =
        polyVal B f m * polyVal B g n + f m * B ^ m * polyVal B g n := by
      simp only [polyVal, Nat.add_mul]
    rw [hmul, ih, polyVal_shift_mul]
    have hext : polyVal B (convCoeff f g n m) (m + n) =
        polyVal B (convCoeff f g n m) (m + n + 1) := by
      symm
      apply polyVal_extend_zero B (convCoeff f g n m) (m + n) 1
      intro i hi
      have h0 : ∀ a, a + n ≤ i → convCoeff f g n a i = 0 := by
        intro a
        induction a with
        | zero => intro _; rfl
        | succ a iha =>
          intro ha
          simp only [convCoeff]
          rw [iha (by omega)]
          have hfalse : ¬ (a ≤ i ∧ i - a < n) := by omega
          simp [hfalse]
      exact h0 m hi
    have hext2 : polyVal B (fun k => if m ≤ k ∧ k - m < n then f m * g (k - m) else 0) (m + n) =
        polyVal B (fun k => if m ≤ k ∧ k - m < n then f m * g (k - m) else 0) (m + n + 1) := by
      symm
      apply polyVal_extend_zero B _ (m + n) 1
      intro i hi
      have hfalse : ¬ (m ≤ i ∧ i - m < n) := by omega
      simp [hfalse]
    have hlen : m + 1 + n = m + n + 1 := by omega
    rw [hext, hext2, polyVal_add, hlen]
    apply polyVal_congr
    intro k _
    rfl

private theorem convCoeff_le (f g : Nat → Nat) (n : Nat)
    (hf : ∀ i, i < n → f i ≤ 1) (hg : ∀ j, j < n → g j ≤ 1) :
    ∀ m, m ≤ n → ∀ k, convCoeff f g n m k ≤ m := by
  intro m
  induction m with
  | zero => intro _ _; simp [convCoeff]
  | succ m ih =>
    intro hmn k
    simp only [convCoeff]
    have h1 := ih (Nat.le_of_lt hmn) k
    by_cases hc : m ≤ k ∧ k - m < n
    · simp only [hc.1, hc.2, and_self, ↓reduceIte]
      have hfm : f m ≤ 1 := hf m hmn
      have hgk : g (k - m) ≤ 1 := hg (k - m) hc.2
      have hprod : f m * g (k - m) ≤ 1 := Nat.mul_le_mul hfm hgk
      omega
    · simp only [hc, ↓reduceIte]; omega

/-- Exact parity of `convCoeff f g n m (n - 1)` matches `xorFold.go` on `bdot`. -/
private theorem convCoeff_parity_eq_bdot {n : Nat} (f g : Nat → Nat)
    (hf : ∀ i, i < n → f i < 2) (hg : ∀ j, j < n → g j < 2) :
    ∀ (m : Nat) (hm : m ≤ n),
      (convCoeff f g n m (n - 1) % 2 == 1) =
        xorFold.go (fun i : Fin n => (f i.val % 2 == 1) && (g (n - 1 - i.val) % 2 == 1)) m hm false := by
  intro m
  induction m with
  | zero => intro _; rfl
  | succ m ih =>
    intro hm
    have hcond : m ≤ n - 1 ∧ n - 1 - m < n := by omega
    simp only [convCoeff, hcond, and_self, ↓reduceIte, xorFold.go, Bool.false_xor]
    rw [xorFold_go_acc _ m (Nat.le_of_lt hm), ← ih (Nat.le_of_lt hm)]
    have hfm := hf m hm
    have hgm := hg (n - 1 - m) (by omega)
    have hpar : ∀ a b c : Nat, b < 2 → c < 2 →
        ((a + b * c) % 2 == 1) = xor ((b % 2 == 1) && (c % 2 == 1)) (a % 2 == 1) := by
      intro a b c hb hc
      have hmod : a % 2 = 0 ∨ a % 2 = 1 := by omega
      have hb' : b = 0 ∨ b = 1 := by omega
      have hc' : c = 0 ∨ c = 1 := by omega
      rcases hb' with rfl | rfl <;> rcases hc' with rfl | rfl <;> rcases hmod with h0 | h1
      · simp [h0]
      · simp [h1]
      · simp [h0]
      · simp [h1]
      · simp [h0]
      · simp [h1]
      · have : (a + 1) % 2 = 1 := by omega
        simp [this, h0]
      · have : (a + 1) % 2 = 0 := by omega
        simp [this, h1]
    exact hpar (convCoeff f g n m (n - 1)) (f m) (g (n - 1 - m)) hfm hgm

/-- **Kronecker Dot-Product Bridge Theorem**:
    For even base `B > n ≥ 1` and base-`B` binary encodings `x`, `y` with exact reversal `yRev`,
    a single GMP multiply-divide `((x * yRev) / B ^ (n - 1)) % 2 == 1` equals `bdot (vecOfGMP x) (vecOfGMP y)`! -/
theorem bdot_vecOfGMP_eq {n B x y yRev : Nat}
    (hn : 0 < n) (hnB : n < B) (hBeven : B % 2 = 0)
    (hx : digitsBound n B 2 x = true)
    (hy : digitsBound n B 2 y = true)
    (hyRev : digitsBound n B 2 yRev = true)
    (hrev : isRevNat n B y yRev = true) :
    (((x * yRev) / B ^ (n - 1)) % 2 == 1) =
      bdot (vecOfGMP n B x) (vecOfGMP n B y) := by
  have hB : 0 < B := Nat.lt_trans hn hnB
  obtain ⟨hx_eq, hxd⟩ := polyVal_eq_of_digitsBound B 2 n x hx
  obtain ⟨_, _⟩ := polyVal_eq_of_digitsBound B 2 n y hy
  obtain ⟨hyR_eq, hyRd⟩ := polyVal_eq_of_digitsBound B 2 n yRev hyRev
  have hrev_spec := isRevNat_spec B hB n y yRev hrev
  have hmul : x * yRev = polyVal B (convCoeff (digit B x) (digit B yRev) n n) (n + n) := by
    conv => lhs; rw [hx_eq, hyR_eq]
    exact polyVal_mul B (digit B x) (digit B yRev) n n
  have hconv_lt : ∀ k, k < n + n → convCoeff (digit B x) (digit B yRev) n n k < B := fun k _ => by
    have hle := convCoeff_le (digit B x) (digit B yRev) n
      (fun i hi => Nat.le_of_lt_succ (hxd i hi))
      (fun j hj => Nat.le_of_lt_succ (hyRd j hj)) n (Nat.le_refl n) k
    omega
  have hdig : digit B (x * yRev) (n - 1) = convCoeff (digit B x) (digit B yRev) n n (n - 1) := by
    rw [hmul]
    exact digit_polyVal B hB _ (n + n) hconv_lt (n - 1) (by omega)
  have hmod2_eq : ((x * yRev) / B ^ (n - 1)) % 2 =
      convCoeff (digit B x) (digit B yRev) n n (n - 1) % 2 := by
    rw [← hdig]
    unfold digit
    have h2divB : 2 ∣ B := Nat.dvd_of_mod_eq_zero hBeven
    exact (Nat.mod_mod_of_dvd ((x * yRev) / B ^ (n - 1)) h2divB).symm
  rw [hmod2_eq, convCoeff_parity_eq_bdot (digit B x) (digit B yRev) hxd hyRd n (Nat.le_refl n)]
  unfold bdot xorFold vecOfGMP
  have hfn : (fun i : Fin n => (digit B x i.val % 2 == 1) && (digit B yRev (n - 1 - i.val) % 2 == 1)) =
      (fun i : Fin n => (digit B x i.val % 2 == 1) && (digit B y i.val % 2 == 1)) := by
    funext i
    rw [hrev_spec i.val i.isLt]
  rw [hfn]

end CSSPermGroups

/-! ## Section 4: Constructive Group-Generation Theorems for `Sp(6, 𝔽₂)` and `O(k, 𝔽₂)` (`k = 6, 7, 8`) -/

namespace CSSPermGroups

/-- Convert a bitmask `m : Nat` to `Vec k`. -/
def vecOfMask (k m : Nat) : Vec k :=
  fun i => (m / 2 ^ i.val) % 2 == 1

/-- Convert `v : Vec k` to its bitmask `< 2^k`. -/
def maskOfVec (k : Nat) (v : Vec k) : Nat :=
  let rec go : (m : Nat) → (m ≤ k) → Nat
    | 0, _ => 0
    | m + 1, hm => go m (Nat.le_of_lt hm) + if v ⟨m, hm⟩ then 2 ^ m else 0
  go k (Nat.le_refl k)

private theorem maskOfVec_go_lt (k : Nat) (v : Vec k) :
    ∀ (m : Nat) (hm : m ≤ k), maskOfVec.go k v m hm < 2 ^ m := by
  intro m
  induction m with
  | zero => intro _; simp [maskOfVec.go]
  | succ m ih =>
    intro hm
    simp only [maskOfVec.go]
    have h1 := ih (Nat.le_of_lt hm)
    have hpow : 2 ^ (m + 1) = 2 ^ m + 2 ^ m := by rw [Nat.pow_succ]; omega
    cases v ⟨m, hm⟩ <;> simp <;> omega

theorem maskOfVec_lt (k : Nat) (v : Vec k) : maskOfVec k v < 2 ^ k :=
  maskOfVec_go_lt k v k (Nat.le_refl k)

private theorem vecOfMask_maskOfVec_go (k : Nat) (v : Vec k) :
    ∀ (m : Nat) (hm : m ≤ k) (i : Fin k), i.val < m →
      ((maskOfVec.go k v m hm / 2 ^ i.val) % 2 == 1) = v i := by
  intro m
  induction m with
  | zero => intro _ i hi; exact absurd hi (Nat.not_lt_zero _)
  | succ m ih =>
    intro hm i hi
    have hlow := maskOfVec_go_lt k v m (Nat.le_of_lt hm)
    simp only [maskOfVec.go]
    by_cases him : i.val = m
    · have heq : (⟨m, hm⟩ : Fin k) = i := Fin.ext him.symm
      rw [heq, him]
      cases hvi : v i
      · simp [Nat.div_eq_of_lt hlow]
      · simp only [↓reduceIte]
        have hdiv : (maskOfVec.go k v m (Nat.le_of_lt hm) + 2 ^ m) / 2 ^ m = 1 := by
          have : maskOfVec.go k v m (Nat.le_of_lt hm) + 2 ^ m =
              maskOfVec.go k v m (Nat.le_of_lt hm) + 1 * 2 ^ m := by rw [Nat.one_mul]
          rw [this, Nat.add_mul_div_right _ _ (Nat.pow_pos (by decide : 0 < 2)),
              Nat.div_eq_of_lt hlow, Nat.zero_add]
        rw [hdiv]; rfl
    · have hlt : i.val < m := by omega
      have hpow : 2 ^ m = 2 ^ (m - i.val) * 2 ^ i.val := by
        rw [← Nat.pow_add, Nat.sub_add_cancel (Nat.le_of_lt hlt)]
      have hmi : 1 ≤ m - i.val := by omega
      have hpow2 : 2 ^ (m - i.val) = 2 * 2 ^ (m - i.val - 1) := by
        conv => lhs; rw [← Nat.sub_add_cancel hmi, Nat.pow_succ']
      cases v ⟨m, hm⟩
      · simp only [Bool.false_eq_true, ↓reduceIte, Nat.add_zero]
        exact ih (Nat.le_of_lt hm) i hlt
      · simp only [↓reduceIte]
        rw [hpow, Nat.add_mul_div_right _ _ (Nat.pow_pos (by decide : 0 < 2)),
            hpow2, Nat.add_mul_mod_self_left]
        exact ih (Nat.le_of_lt hm) i hlt

theorem vecOfMask_maskOfVec (k : Nat) (v : Vec k) : vecOfMask k (maskOfVec k v) = v :=
  funext fun i => vecOfMask_maskOfVec_go k v k (Nat.le_refl k) i i.isLt

/-! ### Orthogonal transvection identities (arbitrary `k`) -/

theorem vmul_orthTv {k : Nat} (u v : Vec k) :
    vmul u (orthTv k v) = if bdot u v then vadd u v else u := by
  funext j
  unfold vmul orthTv bdot
  have h1 : (fun i : Fin k => u i && xor (decide (i = j)) (v i && v j)) =
      (fun i : Fin k => xor (decide (i = j) && u i) ((u i && v i) && v j)) := by
    funext i
    cases u i <;> cases decide (i = j) <;> cases v i <;> cases v j <;> rfl
  rw [h1, xorFold_xor, xorFold_single, xorFold_and_right]
  cases xorFold (fun i => u i && v i) <;> simp [vadd]

theorem orthTv_symm {k : Nat} (v : Vec k) : mT (orthTv k v) = orthTv k v := by
  funext i j
  unfold mT orthTv
  by_cases h : j = i
  · subst h; simp
  · have h' : i ≠ j := fun he => h he.symm
    simp [h, h', Bool.and_comm]

theorem orthTv_invol {k : Nat} (v : Vec k) (heven : bdot v v = false) :
    mmul (orthTv k v) (orthTv k v) = mId k := by
  funext i j
  change vmul (orthTv k v i) (orthTv k v) j = mId k i j
  rw [vmul_orthTv]
  have hdot : bdot (orthTv k v i) v = v i := by
    have he : orthTv k v i = vmul (eVec k i) (orthTv k v) := by
      funext r
      unfold vmul eVec
      exact (xorFold_single i (fun s => orthTv k v s r)).symm
    rw [he, vmul_orthTv]
    have hde : bdot (eVec k i) v = v i := by
      unfold bdot eVec
      exact xorFold_single i v
    rw [hde]
    cases hvi : v i
    · simp only [Bool.false_eq_true, ↓reduceIte]; rw [hde, hvi]
    · simp only [↓reduceIte]; rw [bdot_vadd_left, hde, heven, hvi]; rfl
  rw [hdot]
  cases hvi : v i
  · simp [orthTv, hvi, mId]
  · simp [vadd, orthTv, hvi, mId]

theorem orthTv_isOrth {k : Nat} (v : Vec k) (heven : bdot v v = false) :
    IsOrth k (orthTv k v) := by
  unfold IsOrth
  rw [orthTv_symm]
  exact ⟨orthTv_invol v heven, orthTv_invol v heven⟩

theorem orthTv_zero (k : Nat) : orthTv k (vzero k) = mId k := by
  funext i j; simp [orthTv, vzero, mId]

theorem orthTv_conj {k : Nat} (v : Vec k) {g : Mat k} (hg : IsOrth k g) :
    mmul (mmul (mT g) (orthTv k v)) g = orthTv k (vmul v g) := by
  have heq_vec : ∀ u : Vec k, vmul u (mmul (mmul (mT g) (orthTv k v)) g) =
      vmul u (orthTv k (vmul v g)) := by
    intro u
    rw [vmul_mmul, vmul_mmul, vmul_orthTv, vmul_orthTv]
    have hdot : bdot (vmul u (mT g)) v = bdot u (vmul v g) := by
      rw [bdot_comm, ← bdot_vmul, bdot_comm]
    rw [hdot]
    have hlin : ∀ a b : Vec k, vmul (vadd a b) g = vadd (vmul a g) (vmul b g) := by
      intro a b; funext j; unfold vmul vadd
      rw [← xorFold_xor]
      exact xorFold_congr fun i => by cases a i <;> cases b i <;> cases g i j <;> rfl
    cases bdot u (vmul v g)
    · simp only [Bool.false_eq_true, ↓reduceIte]; rw [← vmul_mmul, hg.2, vmul_id]
    · simp only [↓reduceIte]; rw [hlin, ← vmul_mmul, hg.2, vmul_id]
  funext i j
  have hi := congrFun (heq_vec (eVec k i)) j
  have hL : ∀ M : Mat k, vmul (eVec k i) M j = M i j := fun M => xorFold_single i (fun r => M r j)
  rw [hL, hL] at hi
  exact hi

theorem bdot_allOnes {k : Nat} (u : Vec k) : bdot u (allOnes k) = bdot u u :=
  xorFold_congr fun i => by cases u i <;> rfl

theorem isOrth_fixes_allOnes {k : Nat} {M : Mat k} (hM : IsOrth k M) :
    vmul (allOnes k) M = allOnes k := by
  have hT : vmul (allOnes k) (mT M) = allOnes k := by
    funext j
    have h1 : bdot (eVec k j) (vmul (allOnes k) (mT M)) = bdot (eVec k j) (allOnes k) := by
      rw [← bdot_vmul, bdot_allOnes, isOrth_bdot hM, ← bdot_allOnes]
    have hL : ∀ w : Vec k, bdot (eVec k j) w = w j := fun w => xorFold_single j w
    rw [hL, hL] at h1
    exact h1
  calc vmul (allOnes k) M = vmul (vmul (allOnes k) (mT M)) M := by rw [hT]
    _ = vmul (allOnes k) (mmul (mT M) M) := (vmul_mmul _ _ _).symm
    _ = allOnes k := by rw [hM.2, vmul_id]

theorem isOrth_row_bdot {k : Nat} {M : Mat k} (hM : IsOrth k M) (i j : Fin k) :
    bdot (M i) (M j) = decide (i = j) := by
  have h := congrFun (congrFun hM.1 i) j
  unfold mmul vmul mT mId at h
  exact h

theorem isOrth_row_ne_tailOnes {k : Nat} {M : Mat k} (hM : IsOrth k M)
    (step : Fin k) (hrem : step.val + 2 < k)
    (hprev : ∀ i : Fin k, i.val < step.val → M i = eVec k i) :
    M step ≠ (fun j : Fin k => decide (step.val ≤ j.val)) := by
  intro heq
  -- Let w = allOnes k + sum_{i < step} eVec k i = (fun j => decide (step.val ≤ j.val))!
  -- Show vmul w M = w! First show bdot (allOnes k) (eVec k r) etc. via M(allOnes) = allOnes!
  -- Actually simpler: compute vmul (fun j => decide (step.val ≤ j.val)) M directly, OR use injectivity of M!
  -- Wait: M is orthogonal, so for u = fun j => decide (step.val ≤ j.val):
  -- Since M fixes allOnes k and fixes eVec k i for i < step, M fixes u!
  -- Check: (vmul u M) j = xor (vmul (allOnes k) M j) (vmul (fun i => decide (i.val < step.val)) M j)!
  have hsplit : (fun j : Fin k => decide (step.val ≤ j.val)) =
      vadd (allOnes k) (fun j : Fin k => decide (j.val < step.val)) := by
    funext j; unfold vadd allOnes
    by_cases h : step.val ≤ j.val
    · have h2 : ¬ (j.val < step.val) := by omega
      simp [h, h2]
    · have h2 : j.val < step.val := by omega
      simp [h, h2]
  have hlin : ∀ a b : Vec k, vmul (vadd a b) M = vadd (vmul a M) (vmul b M) := by
    intro a b; funext j; unfold vmul vadd; rw [← xorFold_xor]
    exact xorFold_congr fun i => by cases a i <;> cases b i <;> cases M i j <;> rfl
  have hprefix : vmul (fun i : Fin k => decide (i.val < step.val)) M =
      (fun j : Fin k => decide (j.val < step.val)) := by
    funext j
    unfold vmul
    have hterm : (fun i : Fin k => decide (i.val < step.val) && M i j) =
        (fun i : Fin k => decide (i = j) && decide (i.val < step.val)) := by
      funext i
      by_cases hi : i.val < step.val
      · rw [hprev i hi]; unfold eVec
        by_cases hij : i = j
        · subst hij; simp [hi]
        · have hji : j ≠ i := fun h => hij h.symm
          simp [hi, hij, hji]
      · simp [hi]
    rw [hterm, xorFold_single]
  have hfix : vmul (fun j : Fin k => decide (step.val ≤ j.val)) M =
      (fun j : Fin k => decide (step.val ≤ j.val)) := by
    rw [hsplit, hlin, isOrth_fixes_allOnes hM, hprefix]
  -- Now M step = vmul (eVec k step) M = (fun j => decide (step.val ≤ j.val)) = vmul u M!
  -- Multiply both sides on right by mT M to get eVec k step = u, contradiction at step.val + 1!
  have he_mul : vmul (eVec k step) M = M step := funext fun j => xorFold_single step (fun r => M r j)
  have h2 : vmul (eVec k step) M = vmul (fun j : Fin k => decide (step.val ≤ j.val)) M := by
    rw [he_mul, heq, hfix]
  have h3 := congrArg (fun x => vmul x (mT M)) h2
  rw [← vmul_mmul, ← vmul_mmul, hM.1, vmul_id, vmul_id] at h3
  have h4 := congrFun h3 ⟨step.val + 1, by omega⟩
  unfold eVec at h4
  have hne : (⟨step.val + 1, by omega⟩ : Fin k) ≠ step := fun h => by
    have hval : step.val + 1 = step.val := congrArg Fin.val h
    omega
  have hle : step.val ≤ step.val + 1 := Nat.le_succ _
  simp [hne, hle] at h4

/-! ### Bitmask-level 1-row Orthogonal Elimination (checked by pure kernel `decide +kernel`) -/

def maskBit (m i : Nat) : Bool := (m / 2 ^ i) % 2 == 1

def maskPopParity (k m : Nat) : Bool :=
  let rec go : Nat → Bool → Bool
    | 0, acc => acc
    | i + 1, acc => go i (xor acc (maskBit m i))
  go k false

def maskDot (k a b : Nat) : Bool :=
  let rec go : Nat → Bool → Bool
    | 0, acc => acc
    | i + 1, acc => go i (xor acc (maskBit a i && maskBit b i))
  go k false

def maskXor (k a b : Nat) : Nat :=
  let rec go : Nat → Nat
    | 0 => 0
    | i + 1 => go i + if xor (maskBit a i) (maskBit b i) then 2 ^ i else 0
  go k

def maskOrthTv (k v u : Nat) : Nat :=
  if maskDot k u v then maskXor k u v else u

/-- Find the first index `j` with `step < j < k` where `maskBit m j = false`. -/
def findZeroBit (k step m : Nat) : Nat :=
  let rec go : Nat → Nat
    | 0 => k
    | i + 1 =>
      let j := k - 1 - i
      if step < j && !maskBit m j then j else go i
  go k

/-- Single-step orthogonal transvection elimination returning `(v1, v2)` (mask `0` = identity). -/
def elimOrthStep (k step m : Nat) : Nat × Nat :=
  let es := 2 ^ step
  if m == es then (0, 0)
  else if !maskBit m step then (maskXor k m es, 0)
  else
    let j := findZeroBit k step m
    let ej := 2 ^ j
    (maskXor k m ej, maskXor k ej es)

def checkOrthElimAll (k : Nat) : Bool :=
  (List.range k).all fun step =>
    (List.range (2 ^ k)).all fun m =>
      let prevZero := (List.range step).all fun i => !maskBit m i
      let isOdd := maskPopParity k m
      let tailOnes := ((2 ^ k) - 1) - ((2 ^ step) - 1)
      let notForbidden := (step + 2 >= k) || (m != tailOnes)
      if prevZero && isOdd && notForbidden then
        let (v1, v2) := elimOrthStep k step m
        let ok1 := (v1 < 2 ^ k) && (!maskPopParity k v1) && ((List.range step).all fun i => !maskBit v1 i)
        let ok2 := (v2 < 2 ^ k) && (!maskPopParity k v2) && ((List.range step).all fun i => !maskBit v2 i)
        let res := maskOrthTv k v2 (maskOrthTv k v1 m)
        ok1 && ok2 && (res == 2 ^ step)
      else true

theorem orthElim_ok_6 : checkOrthElimAll 6 = true := by decide +kernel
theorem orthElim_ok_7 : checkOrthElimAll 7 = true := by decide +kernel
theorem orthElim_ok_8 : checkOrthElimAll 8 = true := by decide +kernel

-- Bridge between mask operations and `Vec k` operations!
private theorem maskBit_vecOfMask {k m : Nat} (i : Fin k) :
    maskBit m i.val = vecOfMask k m i := rfl

private theorem maskDot_eq_bdot (k a b : Nat) :
    maskDot k a b = bdot (vecOfMask k a) (vecOfMask k b) := by
  unfold maskDot bdot xorFold
  have h : ∀ (m : Nat) (hm : m ≤ k) (acc : Bool),
      maskDot.go a b m acc = xorFold.go (fun i : Fin k => vecOfMask k a i && vecOfMask k b i) m hm acc := by
    intro m
    induction m with
    | zero => intro _ _; rfl
    | succ m ih =>
      intro hm acc
      simp only [maskDot.go, xorFold.go]
      exact ih (Nat.le_of_lt hm) _
  exact h k (Nat.le_refl k) false

private theorem maskPopParity_eq_bdot (k m : Nat) :
    maskPopParity k m = bdot (vecOfMask k m) (vecOfMask k m) := by
  unfold maskPopParity bdot xorFold
  have h : ∀ (r : Nat) (hr : r ≤ k) (acc : Bool),
      maskPopParity.go m r acc = xorFold.go (fun i : Fin k => vecOfMask k m i && vecOfMask k m i) r hr acc := by
    intro r
    induction r with
    | zero => intro _ _; rfl
    | succ r ih =>
      intro hr acc
      simp only [maskPopParity.go, xorFold.go]
      have hb : maskBit m r = (vecOfMask k m ⟨r, hr⟩ && vecOfMask k m ⟨r, hr⟩) := by
        change vecOfMask k m ⟨r, hr⟩ = (vecOfMask k m ⟨r, hr⟩ && vecOfMask k m ⟨r, hr⟩)
        cases vecOfMask k m ⟨r, hr⟩ <;> rfl
      rw [hb]
      exact ih (Nat.le_of_lt hr) _
  exact h k (Nat.le_refl k) false

private theorem vecOfMask_maskXor (k a b : Nat) :
    vecOfMask k (maskXor k a b) = vadd (vecOfMask k a) (vecOfMask k b) := by
  have h : maskXor k a b = maskOfVec k (vadd (vecOfMask k a) (vecOfMask k b)) := by
    unfold maskXor maskOfVec
    have hgo : ∀ (r : Nat) (hr : r ≤ k),
        maskXor.go a b r = maskOfVec.go k (vadd (vecOfMask k a) (vecOfMask k b)) r hr := by
      intro r
      induction r with
      | zero => intro _; rfl
      | succ r ih =>
        intro hr
        simp only [maskXor.go, maskOfVec.go, ih (Nat.le_of_lt hr)]
        rfl
    exact hgo k (Nat.le_refl k)
  rw [h, vecOfMask_maskOfVec]

private theorem vecOfMask_maskOrthTv (k v u : Nat) :
    vecOfMask k (maskOrthTv k v u) = vmul (vecOfMask k u) (orthTv k (vecOfMask k v)) := by
  unfold maskOrthTv
  rw [vmul_orthTv, maskDot_eq_bdot]
  cases bdot (vecOfMask k u) (vecOfMask k v)
  · rfl
  · exact vecOfMask_maskXor k u v

private theorem vecOfMask_pow2 {k : Nat} (s : Fin k) :
    vecOfMask k (2 ^ s.val) = eVec k s := by
  funext i
  unfold vecOfMask eVec
  by_cases h : i = s
  · subst h
    simp [Nat.div_self (Nat.pow_pos (by decide : 0 < 2))]
  · have hne : i.val ≠ s.val := fun he => h (Fin.ext he)
    by_cases hlt : i.val < s.val
    · have hpow : 2 ^ s.val = 2 ^ (s.val - i.val) * 2 ^ i.val := by
        rw [← Nat.pow_add, Nat.sub_add_cancel (Nat.le_of_lt hlt)]
      have hsi : 1 ≤ s.val - i.val := by omega
      have hpow2 : 2 ^ (s.val - i.val) = 2 * 2 ^ (s.val - i.val - 1) := by
        conv => lhs; rw [← Nat.sub_add_cancel hsi, Nat.pow_succ']
      rw [hpow, Nat.mul_div_cancel _ (Nat.pow_pos (by decide : 0 < 2)), hpow2, Nat.mul_mod_right]
      simp [h]
    · have hgt : s.val < i.val := by omega
      have hltp : 2 ^ s.val < 2 ^ i.val := Nat.pow_lt_pow_right (by decide : 1 < 2) hgt
      rw [Nat.div_eq_of_lt hltp]
      simp [h]

private theorem vecOfMask_tailOnes {k : Nat} (step : Fin k) :
    vecOfMask k (((2 ^ k) - 1) - ((2 ^ step.val) - 1)) =
      (fun j : Fin k => decide (step.val ≤ j.val)) := by
  have hval : ((2 ^ k) - 1) - ((2 ^ step.val) - 1) =
      maskOfVec k (fun j : Fin k => decide (step.val ≤ j.val)) := by
    have hgo : ∀ (r : Nat) (hr : r ≤ k),
        maskOfVec.go k (fun j : Fin k => decide (step.val ≤ j.val)) r hr =
          if r ≤ step.val then 0 else (2 ^ r - 1) - (2 ^ step.val - 1) := by
      intro r
      induction r with
      | zero => intro _; simp [maskOfVec.go]
      | succ r ih =>
        intro hr
        simp only [maskOfVec.go, ih (Nat.le_of_lt hr)]
        have h2r : 2 ^ (r + 1) = 2 ^ r + 2 ^ r := by rw [Nat.pow_succ]; omega
        have hpos_r : 1 ≤ 2 ^ r := Nat.pow_pos (by decide : 0 < 2)
        have hpos_s : 1 ≤ 2 ^ step.val := Nat.pow_pos (by decide : 0 < 2)
        by_cases hle : r + 1 ≤ step.val
        · have hr1 : r ≤ step.val := by omega
          have hns : ¬ (step.val ≤ r) := by omega
          simp [hle, hr1, hns]
        · have hsr : step.val ≤ r := by omega
          by_cases heq : r = step.val
          · subst heq
            simp [hle]; omega
          · have hgt : ¬ (r ≤ step.val) := by omega
            have hpow_le : 2 ^ step.val ≤ 2 ^ r := Nat.pow_le_pow_right (by decide : 0 < 2) hsr
            simp [hle, hgt, hsr]; omega
    have hk := hgo k (Nat.le_refl k)
    have hnot : ¬ (k ≤ step.val) := Nat.not_le_of_gt step.isLt
    unfold maskOfVec
    rw [hk]
    simp [hnot]
  rw [hval, vecOfMask_maskOfVec]

private theorem orthTv_fixes_eVec_of_zero {k : Nat} (v : Vec k) (i : Fin k) (hv : v i = false) :
    vmul (eVec k i) (orthTv k v) = eVec k i := by
  rw [vmul_orthTv]
  have hd : bdot (eVec k i) v = false := by
    unfold bdot eVec; rw [xorFold_single]; exact hv
  rw [hd]; rfl

private theorem inSubgroup_of_elim_orth {k : Nat} (hok : checkOrthElimAll k = true)
    (gens : List (Mat k))
    (htv : ∀ v : Vec k, v ≠ vzero k → bdot v v = false → InSubgroup gens (orthTv k v)) :
    ∀ M : Mat k, IsOrth k M → InSubgroup gens M := by
  have hmem_tv : ∀ v : Vec k, bdot v v = false → InSubgroup gens (orthTv k v) := by
    intro v hv
    by_cases hz : v = vzero k
    · subst hz; rw [orthTv_zero]; exact InSubgroup.id
    · exact htv v hz hv
  -- Step-by-step induction: for any s ≤ k and M ∈ O(k, 2) fixing e_0..e_{s-1}, M ∈ InSubgroup gens!
  have hind : ∀ (rem : Nat) (M : Mat k), IsOrth k M →
      (∀ i : Fin k, i.val < k - rem → M i = eVec k i) → InSubgroup gens M := by
    intro rem
    induction rem with
    | zero =>
      intro M _ hprev
      have hId : M = mId k := funext fun i => by
        rw [hprev i (by omega)]
        funext j; unfold eVec mId
        by_cases h : i = j <;> simp [h, eq_comm]
      rw [hId]; exact InSubgroup.id
    | succ rem ih =>
      intro M hM hprev
      by_cases hks : k ≤ rem
      · exact ih M hM (fun i hi => by
          have : k - (rem + 1) = 0 := by omega
          have : k - rem = 0 := by omega
          omega)
      · have hstep_lt : k - (rem + 1) < k := by omega
        let step : Fin k := ⟨k - (rem + 1), hstep_lt⟩
        let m := maskOfVec k (M step)
        have hm_lt : m < 2 ^ k := maskOfVec_lt k (M step)
        have hm_vec : vecOfMask k m = M step := vecOfMask_maskOfVec k (M step)
        -- Extract the `checkOrthElimAll` verdict for `(step.val, m)`!
        have hstep_mem : step.val ∈ List.range k := List.mem_range.mpr step.isLt
        have hm_mem : m ∈ List.range (2 ^ k) := List.mem_range.mpr hm_lt
        have hall1 := List.all_eq_true.mp hok step.val hstep_mem
        have hall2 := List.all_eq_true.mp hall1 m hm_mem
        -- Verify the 3 preconditions: prevZero, isOdd, notForbidden!
        have hprevZero : ((List.range step.val).all fun i => !maskBit m i) = true := by
          apply List.all_eq_true.mpr
          intro i hi
          have hilt : i < step.val := List.mem_range.mp hi
          have hik : i < k := Nat.lt_trans hilt step.isLt
          have hdot0 : bdot (M ⟨i, hik⟩) (M step) = false := by
            rw [isOrth_row_bdot hM]
            have hne : (⟨i, hik⟩ : Fin k) ≠ step := fun h => by
              have hval : i = step.val := congrArg Fin.val h
              omega
            simp [hne]
          rw [hprev ⟨i, hik⟩ hilt] at hdot0
          have hmi : M step ⟨i, hik⟩ = false := by
            unfold bdot eVec at hdot0
            rw [xorFold_single] at hdot0
            exact hdot0
          have hbit : maskBit m i = M step ⟨i, hik⟩ := by
            change vecOfMask k m ⟨i, hik⟩ = M step ⟨i, hik⟩
            rw [hm_vec]
          rw [hbit, hmi]; rfl
        have hisOdd : maskPopParity k m = true := by
          rw [maskPopParity_eq_bdot, hm_vec, isOrth_row_bdot hM]
          simp
        have hnotForb : ((step.val + 2 >= k) || (m != ((2 ^ k) - 1) - ((2 ^ step.val) - 1))) = true := by
          by_cases h2 : step.val + 2 < k
          · have hne_vec := isOrth_row_ne_tailOnes hM step h2 hprev
            have hne_m : m ≠ ((2 ^ k) - 1) - ((2 ^ step.val) - 1) := by
              intro heq
              apply hne_vec
              rw [← hm_vec, heq, vecOfMask_tailOnes step]
            simp [hne_m]
          · have hge : step.val + 2 ≥ k := by omega
            simp [hge]
        have hcond : ((((List.range step.val).all fun i => !maskBit m i) && maskPopParity k m) &&
            ((step.val + 2 >= k) || (m != ((2 ^ k) - 1) - ((2 ^ step.val) - 1)))) = true := by
          simp [hprevZero, hisOdd, hnotForb]
        dsimp only at hall2
        rw [hcond] at hall2
        simp only [↓reduceIte, Bool.and_eq_true, beq_iff_eq] at hall2
        let v1 := (elimOrthStep k step.val m).1
        let v2 := (elimOrthStep k step.val m).2
        have hv1_even : bdot (vecOfMask k v1) (vecOfMask k v1) = false := by
          rw [← maskPopParity_eq_bdot]
          exact Bool.not_eq_true' _ |>.mp hall2.1.1.1.2
        have hv2_even : bdot (vecOfMask k v2) (vecOfMask k v2) = false := by
          rw [← maskPopParity_eq_bdot]
          exact Bool.not_eq_true' _ |>.mp hall2.1.2.1.2
        let T1 := orthTv k (vecOfMask k v1)
        let T2 := orthTv k (vecOfMask k v2)
        have hT1_orth : IsOrth k T1 := orthTv_isOrth _ hv1_even
        have hT2_orth : IsOrth k T2 := orthTv_isOrth _ hv2_even
        let M' := mmul (mmul M T1) T2
        have hM'_orth : IsOrth k M' := isOrth_mul (isOrth_mul hM hT1_orth) hT2_orth
        have hM'_prev : ∀ i : Fin k, i.val < k - rem → M' i = eVec k i := by
          intro i hi
          have hstep_val : step.val = k - (rem + 1) := rfl
          by_cases hilt : i.val < step.val
          · have hmi := hprev i hilt
            have hv1i : vecOfMask k v1 i = false :=
              Bool.not_eq_true' _ |>.mp (List.all_eq_true.mp hall2.1.1.2 i.val (List.mem_range.mpr hilt))
            have hv2i : vecOfMask k v2 i = false :=
              Bool.not_eq_true' _ |>.mp (List.all_eq_true.mp hall2.1.2.2 i.val (List.mem_range.mpr hilt))
            change vmul (vmul (M i) T1) T2 = eVec k i
            rw [hmi, orthTv_fixes_eVec_of_zero _ i hv1i, orthTv_fixes_eVec_of_zero _ i hv2i]
          · have his : i = step := Fin.ext (by omega)
            subst his
            change vmul (vmul (M step) T1) T2 = eVec k step
            rw [← hm_vec, ← vecOfMask_maskOrthTv, ← vecOfMask_maskOrthTv, hall2.2, vecOfMask_pow2 step]
        have hM'_in : InSubgroup gens M' := ih M' hM'_orth hM'_prev
        have hT1_in : InSubgroup gens T1 := hmem_tv _ hv1_even
        have hT2_in : InSubgroup gens T2 := hmem_tv _ hv2_even
        have hrec : mmul (mmul M' T2) T1 = M := by
          change mmul (mmul (mmul (mmul M T1) T2) T2) T1 = M
          rw [mmul_assoc (mmul M T1) T2 T2, orthTv_invol _ hv2_even, mmul_id_right,
              mmul_assoc M T1 T1, orthTv_invol _ hv1_even, mmul_id_right]
        rw [← hrec]
        exact InSubgroup.mul (InSubgroup.mul hM'_in hT2_in) hT1_in
  intro M hM
  exact hind k M hM (fun i hi => by omega)

/-- **Constructive Full Generation of `O(6, 𝔽₂)`**:
    Every matrix in `O(6, 𝔽₂)` (all 23,040) is a product of even-weight orthogonal transvections. -/
theorem orth6_generated_by_transvections (gens : List (Mat 6))
    (htv : ∀ v : Vec 6, v ≠ vzero 6 → bdot v v = false → InSubgroup gens (orthTv 6 v)) :
    ∀ M : Mat 6, IsOrth 6 M → InSubgroup gens M :=
  inSubgroup_of_elim_orth orthElim_ok_6 gens htv

/-- **Constructive Full Generation of `O(7, 𝔽₂)`**:
    Every matrix in `O(7, 𝔽₂)` (all 1,451,520) is a product of even-weight orthogonal transvections. -/
theorem orth7_generated_by_transvections (gens : List (Mat 7))
    (htv : ∀ v : Vec 7, v ≠ vzero 7 → bdot v v = false → InSubgroup gens (orthTv 7 v)) :
    ∀ M : Mat 7, IsOrth 7 M → InSubgroup gens M :=
  inSubgroup_of_elim_orth orthElim_ok_7 gens htv

/-- **Constructive Full Generation of `O(8, 𝔽₂)`**:
    Every matrix in `O(8, 𝔽₂)` (all 185,794,560) is a product of even-weight orthogonal transvections. -/
theorem orth8_generated_by_transvections (gens : List (Mat 8))
    (htv : ∀ v : Vec 8, v ≠ vzero 8 → bdot v v = false → InSubgroup gens (orthTv 8 v)) :
    ∀ M : Mat 8, IsOrth 8 M → InSubgroup gens M :=
  inSubgroup_of_elim_orth orthElim_ok_8 gens htv

/-! ### Symplectic `Sp(6, 𝔽₂)` transvection identities & full generation -/

def sp6Inv (g : Mat 6) : Mat 6 := mmul (mmul omega6 (mT g)) omega6

theorem omega6_symm : mT omega6 = omega6 := by
  funext i j; revert i j; decide +kernel

theorem omega6_invol : mmul omega6 omega6 = mId 6 := by
  funext i j; revert i j; decide +kernel

theorem sympDot6_eq_bdot (u v : Vec 6) : sympDot6 u v = bdot (vmul u omega6) v := by
  have hcheck : (List.range 64).all (fun a => (List.range 64).all (fun b =>
      sympDot6 (vecOfMask 6 a) (vecOfMask 6 b) ==
        bdot (vmul (vecOfMask 6 a) omega6) (vecOfMask 6 b))) = true := by decide +kernel
  have h1 := List.all_eq_true.mp hcheck (maskOfVec 6 u) (List.mem_range.mpr (maskOfVec_lt 6 u))
  have h2 := List.all_eq_true.mp h1 (maskOfVec 6 v) (List.mem_range.mpr (maskOfVec_lt 6 v))
  rw [beq_iff_eq, vecOfMask_maskOfVec, vecOfMask_maskOfVec] at h2
  exact h2

theorem isSp6_inv_right {g : Mat 6} (hg : IsSp6 g) : mmul g (sp6Inv g) = mId 6 := by
  unfold sp6Inv
  rw [← mmul_assoc, ← mmul_assoc, hg.1, omega6_invol]

theorem isSp6_inv_left {g : Mat 6} (hg : IsSp6 g) : mmul (sp6Inv g) g = mId 6 := by
  unfold sp6Inv
  rw [mmul_assoc, mmul_assoc, ← mmul_assoc (mT g) omega6 g, hg.2, omega6_invol]

theorem isSp6_mul {A B : Mat 6} (hA : IsSp6 A) (hB : IsSp6 B) : IsSp6 (mmul A B) := by
  refine ⟨?_, ?_⟩
  · rw [mT_mmul, mmul_assoc A B omega6, mmul_assoc A (mmul B omega6), ← mmul_assoc (mmul B omega6) (mT B) (mT A),
        hB.1, ← mmul_assoc A omega6 (mT A), hA.1]
  · rw [mT_mmul, mmul_assoc (mT B) (mT A) omega6, mmul_assoc (mT B) (mmul (mT A) omega6),
        ← mmul_assoc (mmul (mT A) omega6) A B, hA.2, ← mmul_assoc (mT B) omega6 B, hB.2]

theorem isSp6_sympDot {g : Mat 6} (hg : IsSp6 g) (u v : Vec 6) :
    sympDot6 (vmul u g) (vmul v g) = sympDot6 u v := by
  rw [sympDot6_eq_bdot, sympDot6_eq_bdot, bdot_comm (vmul (vmul u g) omega6),
      bdot_vmul, ← vmul_mmul, ← vmul_mmul, ← mmul_assoc g omega6 (mT g), hg.1, bdot_comm]

theorem vmul_sympTv (u v : Vec 6) :
    vmul u (sympTv v) = if sympDot6 u v then vadd u v else u := by
  funext j
  rw [sympDot6_eq_bdot]
  have hdot : ∀ i : Fin 6, sympDot6 (eVec 6 i) v = vmul v omega6 i := by
    intro i
    rw [sympDot6_eq_bdot, bdot_vmul, omega6_symm]
    unfold bdot eVec
    exact xorFold_single i (vmul v omega6)
  have hb : bdot (vmul u omega6) v = xorFold (fun i : Fin 6 => u i && vmul v omega6 i) := by
    rw [bdot_vmul, omega6_symm]; rfl
  rw [hb]
  have hL : vmul u (sympTv v) j =
      xor (u j) (xorFold (fun i : Fin 6 => u i && vmul v omega6 i) && v j) := by
    unfold vmul sympTv
    have h1 : (fun i : Fin 6 => u i && xor (decide (i = j)) (sympDot6 (eVec 6 i) v && v j)) =
        (fun i : Fin 6 => xor (decide (i = j) && u i) ((u i && vmul v omega6 i) && v j)) := by
      funext i
      rw [hdot i]
      cases u i <;> cases decide (i = j) <;> cases vmul v omega6 i <;> cases v j <;> rfl
    rw [h1, xorFold_xor, xorFold_single, xorFold_and_right]
    rfl
  rw [hL]
  cases xorFold (fun i : Fin 6 => u i && vmul v omega6 i)
  · simp
  · simp [vadd]

theorem sympTv_zero : sympTv (vzero 6) = mId 6 := by
  funext i j; simp [sympTv, vzero, mId]

theorem sympDot6_self (v : Vec 6) : sympDot6 v v = false := by
  unfold sympDot6
  cases v ⟨0, by decide⟩ <;> cases v ⟨1, by decide⟩ <;> cases v ⟨2, by decide⟩ <;>
    cases v ⟨3, by decide⟩ <;> cases v ⟨4, by decide⟩ <;> cases v ⟨5, by decide⟩ <;> rfl

theorem sympDot6_vadd_left (u v w : Vec 6) :
    sympDot6 (vadd u v) w = xor (sympDot6 u w) (sympDot6 v w) := by
  rw [sympDot6_eq_bdot, sympDot6_eq_bdot, sympDot6_eq_bdot, bdot_vmul, bdot_vmul, bdot_vmul,
      bdot_vadd_left]

theorem sympTv_invol (v : Vec 6) : mmul (sympTv v) (sympTv v) = mId 6 := by
  have heq : ∀ u : Vec 6, vmul u (mmul (sympTv v) (sympTv v)) = u := by
    intro u
    rw [vmul_mmul, vmul_sympTv]
    cases h : sympDot6 u v
    · simp [vmul_sympTv, h]
    · simp [vmul_sympTv, sympDot6_vadd_left, h, sympDot6_self, vadd_assoc, vadd_self, vadd_zero_right]
  funext i j
  have hi := congrFun (heq (eVec 6 i)) j
  have hL : vmul (eVec 6 i) (mmul (sympTv v) (sympTv v)) j = mmul (sympTv v) (sympTv v) i j :=
    xorFold_single i (fun r => mmul (sympTv v) (sympTv v) r j)
  rw [hL] at hi
  rw [hi]
  unfold eVec mId
  by_cases h : i = j <;> simp [h, eq_comm]

theorem sympTv_isSp6 (v : Vec 6) : IsSp6 (sympTv v) := by
  have hpres : ∀ u w : Vec 6, sympDot6 (vmul u (sympTv v)) (vmul w (sympTv v)) = sympDot6 u w := by
    intro u w
    rw [vmul_sympTv, vmul_sympTv]
    have hcomm : ∀ a b, sympDot6 a b = sympDot6 b a := fun a b => by
      rw [sympDot6_eq_bdot, sympDot6_eq_bdot, bdot_vmul, omega6_symm, bdot_comm]
    cases hu : sympDot6 u v <;> cases hw : sympDot6 w v
    · rfl
    · simp only [Bool.false_eq_true, ↓reduceIte]
      rw [hcomm u (vadd w v), sympDot6_vadd_left, hcomm w u, hcomm v u, hu]
      simp
    · simp only [Bool.false_eq_true, ↓reduceIte]
      rw [sympDot6_vadd_left, hcomm v w, hw]
      simp
    · simp only [↓reduceIte]
      rw [sympDot6_vadd_left, hcomm u (vadd w v), sympDot6_vadd_left,
          hcomm v (vadd w v), sympDot6_vadd_left, sympDot6_self,
          hcomm w u, hcomm v u, hu, hw]
      cases sympDot6 u w <;> rfl
  have h1 : mmul (mmul (sympTv v) omega6) (mT (sympTv v)) = omega6 := by
    funext i j
    have hij := hpres (eVec 6 i) (eVec 6 j)
    rw [sympDot6_eq_bdot, sympDot6_eq_bdot, bdot_comm (vmul (vmul (eVec 6 i) (sympTv v)) omega6),
        bdot_vmul, ← vmul_mmul, ← vmul_mmul, ← mmul_assoc (sympTv v) omega6 (mT (sympTv v)), bdot_comm] at hij
    have hL : ∀ M : Mat 6, bdot (vmul (eVec 6 i) M) (eVec 6 j) = M i j := fun M => by
      rw [bdot_comm]; unfold bdot eVec; rw [xorFold_single]
      exact xorFold_single i (fun r => M r j)
    rw [hL, hL] at hij
    exact hij
  have h2 : mmul (mmul (mT (sympTv v)) omega6) (sympTv v) = omega6 := by
    have hcomm : mmul omega6 (mT (sympTv v)) = mmul (sympTv v) omega6 := by
      have h := congrArg (fun X => mmul (sympTv v) X) h1
      rw [← mmul_assoc (sympTv v), ← mmul_assoc (sympTv v), sympTv_invol, mmul_id_left] at h
      exact h
    have hT : mT (sympTv v) = mmul (mmul omega6 (sympTv v)) omega6 := by
      have h := congrArg (fun X => mmul omega6 X) hcomm
      rw [← mmul_assoc omega6 omega6, omega6_invol, mmul_id_left, ← mmul_assoc omega6 (sympTv v) omega6] at h
      exact h
    rw [hT, mmul_assoc (mmul omega6 (sympTv v)) omega6 omega6, omega6_invol, mmul_id_right,
        mmul_assoc omega6 (sympTv v) (sympTv v), sympTv_invol, mmul_id_right]
  exact ⟨h1, h2⟩

theorem sympTv_conj (v : Vec 6) {g : Mat 6} (hg : IsSp6 g) :
    mmul (mmul (sp6Inv g) (sympTv v)) g = sympTv (vmul v g) := by
  have heq_vec : ∀ u : Vec 6, vmul u (mmul (mmul (sp6Inv g) (sympTv v)) g) =
      vmul u (sympTv (vmul v g)) := by
    intro u
    rw [vmul_mmul, vmul_mmul, vmul_sympTv, vmul_sympTv]
    have hdot : sympDot6 (vmul u (sp6Inv g)) v = sympDot6 u (vmul v g) := by
      rw [← isSp6_sympDot hg (vmul u (sp6Inv g)) v, ← vmul_mmul, isSp6_inv_left hg, vmul_id]
    rw [hdot]
    have hlin : ∀ a b : Vec 6, vmul (vadd a b) g = vadd (vmul a g) (vmul b g) := by
      intro a b; funext j; unfold vmul vadd; rw [← xorFold_xor]
      exact xorFold_congr fun i => by cases a i <;> cases b i <;> cases g i j <;> rfl
    cases sympDot6 u (vmul v g)
    · simp only [Bool.false_eq_true, ↓reduceIte]; rw [← vmul_mmul, isSp6_inv_left hg, vmul_id]
    · simp only [↓reduceIte]; rw [hlin, ← vmul_mmul, isSp6_inv_left hg, vmul_id]
  funext i j
  have hi := congrFun (heq_vec (eVec 6 i)) j
  have hL : ∀ M : Mat 6, vmul (eVec 6 i) M j = M i j := fun M => xorFold_single i (fun r => M r j)
  rw [hL, hL] at hi
  exact hi

/-! ### Bitmask-level 1-row Symplectic `Sp(6, 𝔽₂)` Elimination -/

def maskSymp6 (a b : Nat) : Bool :=
  xor (xor (maskBit a 0 && maskBit b 1) (maskBit a 1 && maskBit b 0))
      (xor (xor (maskBit a 2 && maskBit b 3) (maskBit a 3 && maskBit b 2))
           (xor (maskBit a 4 && maskBit b 5) (maskBit a 5 && maskBit b 4)))

def maskSympTv6 (v u : Nat) : Nat :=
  if maskSymp6 u v then maskXor 6 u v else u

def findSetBitFrom (start m : Nat) : Nat :=
  let rec go : Nat → Nat
    | 0 => 6
    | i + 1 =>
      let j := 5 - i
      if start ≤ j && maskBit m j then j else go i
  go 6

def elimSp6Step (step m : Nat) : Nat × Nat :=
  let es := 2 ^ step
  if m == es then (0, 0)
  else if maskSymp6 m es then (maskXor 6 m es, 0)
  else if step % 2 == 0 then
    let w :=
      if maskBit m step then
        2 ^ (step + 1)
      else
        let j := findSetBitFrom (step + 2) m
        let jDual := if j % 2 == 0 then j + 1 else j - 1
        maskXor 6 (2 ^ (step + 1)) (2 ^ jDual)
    (maskXor 6 m w, maskXor 6 w es)
  else
    let eprev := 2 ^ (step - 1)
    (eprev, maskXor 6 (maskXor 6 m eprev) es)

def checkSp6ElimAll : Bool :=
  (List.range 6).all fun step =>
    (List.range 64).all fun m =>
      let valid :=
        (m != 0) &&
        ((List.range step).all fun i =>
          let want := (step % 2 == 1) && (i == step - 1)
          maskSymp6 (2 ^ i) m == want)
      if valid then
        let (v1, v2) := elimSp6Step step m
        let ok1 := (v1 < 64) && ((List.range step).all fun i => !maskSymp6 (2 ^ i) v1)
        let ok2 := (v2 < 64) && ((List.range step).all fun i => !maskSymp6 (2 ^ i) v2)
        let res := maskSympTv6 v2 (maskSympTv6 v1 m)
        ok1 && ok2 && (res == 2 ^ step)
      else true

theorem sp6Elim_ok : checkSp6ElimAll = true := by decide +kernel

private theorem maskSymp6_eq_sympDot6 (a b : Nat) :
    maskSymp6 a b = sympDot6 (vecOfMask 6 a) (vecOfMask 6 b) := rfl

private theorem vecOfMask_maskSympTv6 (v u : Nat) :
    vecOfMask 6 (maskSympTv6 v u) = vmul (vecOfMask 6 u) (sympTv (vecOfMask 6 v)) := by
  unfold maskSympTv6
  rw [vmul_sympTv, maskSymp6_eq_sympDot6]
  cases sympDot6 (vecOfMask 6 u) (vecOfMask 6 v)
  · rfl
  · exact vecOfMask_maskXor 6 u v

private theorem sympTv_fixes_eVec_of_orth (v : Vec 6) (i : Fin 6) (hv : sympDot6 (eVec 6 i) v = false) :
    vmul (eVec 6 i) (sympTv v) = eVec 6 i := by
  rw [vmul_sympTv, hv]; rfl

theorem isSp6_row_sympDot {M : Mat 6} (hM : IsSp6 M) (i j : Fin 6) :
    sympDot6 (M i) (M j) = omega6 i j := by
  have he : ∀ r : Fin 6, M r = vmul (eVec 6 r) M := fun r =>
    funext fun q => (xorFold_single r (fun s => M s q)).symm
  rw [he i, he j, isSp6_sympDot hM, sympDot6_eq_bdot]
  have h1 : vmul (eVec 6 i) omega6 = omega6 i := funext fun q => xorFold_single i (fun s => omega6 s q)
  rw [h1, bdot_comm]
  unfold bdot eVec
  exact xorFold_single j (omega6 i)

theorem isSp6_row_ne_zero {M : Mat 6} (hM : IsSp6 M) (i : Fin 6) : M i ≠ vzero 6 := by
  intro h0
  let j : Fin 6 := if h : i.val % 2 = 0 then ⟨i.val + 1, by omega⟩ else ⟨i.val - 1, by omega⟩
  have hdot := isSp6_row_sympDot hM i j
  rw [h0] at hdot
  have hzero : sympDot6 (vzero 6) (M j) = false := by
    rw [sympDot6_eq_bdot]; unfold vmul vzero bdot; simp [xorFold_false]
  rw [hzero] at hdot
  have hom : ∀ a : Fin 6,
      omega6 a (if h : a.val % 2 = 0 then ⟨a.val + 1, by omega⟩ else ⟨a.val - 1, by omega⟩) = true := by
    decide +kernel
  rw [hom i] at hdot
  exact Bool.noConfusion hdot

/-- **Constructive Full Generation of `Sp(6, 𝔽₂)`**:
    Every matrix in `Sp(6, 𝔽₂)` (all 1,451,520) is a product of the 63 symplectic transvections. -/
theorem sp6_generated_by_transvections (gens : List (Mat 6))
    (htv : ∀ v : Vec 6, v ≠ vzero 6 → InSubgroup gens (sympTv v)) :
    ∀ M : Mat 6, IsSp6 M → InSubgroup gens M := by
  have hmem_tv : ∀ v : Vec 6, InSubgroup gens (sympTv v) := by
    intro v
    by_cases hz : v = vzero 6
    · subst hz; rw [sympTv_zero]; exact InSubgroup.id
    · exact htv v hz
  have hind : ∀ (rem : Nat) (M : Mat 6), IsSp6 M →
      (∀ i : Fin 6, i.val < 6 - rem → M i = eVec 6 i) → InSubgroup gens M := by
    intro rem
    induction rem with
    | zero =>
      intro M _ hprev
      have hId : M = mId 6 := funext fun i => by
        rw [hprev i (by omega)]
        funext j; unfold eVec mId
        by_cases h : i = j <;> simp [h, eq_comm]
      rw [hId]; exact InSubgroup.id
    | succ rem ih =>
      intro M hM hprev
      by_cases hks : 6 ≤ rem
      · exact ih M hM (fun i hi => by omega)
      · have hstep_lt : 6 - (rem + 1) < 6 := by omega
        let step : Fin 6 := ⟨6 - (rem + 1), hstep_lt⟩
        let m := maskOfVec 6 (M step)
        have hm_lt : m < 64 := maskOfVec_lt 6 (M step)
        have hm_vec : vecOfMask 6 m = M step := vecOfMask_maskOfVec 6 (M step)
        have hall1 := List.all_eq_true.mp sp6Elim_ok step.val (List.mem_range.mpr step.isLt)
        have hall2 := List.all_eq_true.mp hall1 m (List.mem_range.mpr hm_lt)
        have hm_nz : (m != 0) = true := by
          have hne : m ≠ 0 := by
            intro h0
            apply isSp6_row_ne_zero hM step
            rw [← hm_vec, h0]
            funext i; simp [vecOfMask, vzero]
          simp [hne]
        have hprevS : ((List.range step.val).all fun i =>
            maskSymp6 (2 ^ i) m == ((step.val % 2 == 1) && (i == step.val - 1))) = true := by
          apply List.all_eq_true.mpr
          intro i hi
          have hilt : i < step.val := List.mem_range.mp hi
          have hi6 : i < 6 := Nat.lt_trans hilt step.isLt
          have hdot := isSp6_row_sympDot hM ⟨i, hi6⟩ step
          rw [hprev ⟨i, hi6⟩ hilt, ← vecOfMask_pow2 ⟨i, hi6⟩, ← hm_vec] at hdot
          rw [← maskSymp6_eq_sympDot6] at hdot
          rw [hdot, beq_iff_eq]
          have hom_eq : ∀ (a b : Fin 6), a.val < b.val →
              omega6 a b = ((b.val % 2 == 1) && (a.val == b.val - 1)) := by decide +kernel
          exact hom_eq ⟨i, hi6⟩ step hilt
        have hcond : ((m != 0) && ((List.range step.val).all fun i =>
            maskSymp6 (2 ^ i) m == ((step.val % 2 == 1) && (i == step.val - 1)))) = true := by
          simp [hm_nz, hprevS]
        dsimp only at hall2
        rw [hcond] at hall2
        simp only [↓reduceIte, Bool.and_eq_true, beq_iff_eq] at hall2
        let v1 := (elimSp6Step step.val m).1
        let v2 := (elimSp6Step step.val m).2
        let T1 := sympTv (vecOfMask 6 v1)
        let T2 := sympTv (vecOfMask 6 v2)
        let M' := mmul (mmul M T1) T2
        have hM'_sp : IsSp6 M' := isSp6_mul (isSp6_mul hM (sympTv_isSp6 _)) (sympTv_isSp6 _)
        have hM'_prev : ∀ i : Fin 6, i.val < 6 - rem → M' i = eVec 6 i := by
          intro i hi
          have hstep_val : step.val = 6 - (rem + 1) := rfl
          by_cases hilt : i.val < step.val
          · have hmi := hprev i hilt
            have hv1i : sympDot6 (eVec 6 i) (vecOfMask 6 v1) = false := by
              rw [← vecOfMask_pow2 i, ← maskSymp6_eq_sympDot6]
              exact Bool.not_eq_true' _ |>.mp (List.all_eq_true.mp hall2.1.1.2 i.val (List.mem_range.mpr hilt))
            have hv2i : sympDot6 (eVec 6 i) (vecOfMask 6 v2) = false := by
              rw [← vecOfMask_pow2 i, ← maskSymp6_eq_sympDot6]
              exact Bool.not_eq_true' _ |>.mp (List.all_eq_true.mp hall2.1.2.2 i.val (List.mem_range.mpr hilt))
            change vmul (vmul (M i) T1) T2 = eVec 6 i
            rw [hmi, sympTv_fixes_eVec_of_orth _ i hv1i, sympTv_fixes_eVec_of_orth _ i hv2i]
          · have his : i = step := Fin.ext (by omega)
            subst his
            change vmul (vmul (M step) T1) T2 = eVec 6 step
            rw [← hm_vec, ← vecOfMask_maskSympTv6, ← vecOfMask_maskSympTv6, hall2.2, vecOfMask_pow2 step]
        have hM'_in : InSubgroup gens M' := ih M' hM'_sp hM'_prev
        have hrec : mmul (mmul M' T2) T1 = M := by
          change mmul (mmul (mmul (mmul M T1) T2) T2) T1 = M
          rw [mmul_assoc (mmul M T1) T2 T2, sympTv_invol, mmul_id_right,
              mmul_assoc M T1 T1, sympTv_invol, mmul_id_right]
        rw [← hrec]
        exact InSubgroup.mul (InSubgroup.mul hM'_in (hmem_tv _)) (hmem_tv _)
  intro M hM
  exact hind 6 M hM (fun i hi => by omega)

/-! ### Section 5: Structural Theorems (`Sp(6, 𝔽₂) → O(7, 𝔽₂)` Bare-Qubit Lift & Diagonal Gluing) -/

/-- Pad a length-`n` vector with a trailing `false` bit at coordinate `n`. -/
def extendZero {n : Nat} (v : Vec n) : Vec (n + 1) :=
  fun q => if h : q.val < n then v ⟨q.val, h⟩ else false

/-- The bare qubit indicator vector `e_n : Vec (n + 1)`. -/
def bareBit (n : Nat) : Vec (n + 1) :=
  fun q => decide (q.val = n)

/-- Extend a permutation `σ : Fin n → Fin n` to `Fin (n + 1)` by fixing the last qubit `n`. -/
def extendPerm {n : Nat} (σ : Fin n → Fin n) : Fin (n + 1) → Fin (n + 1) :=
  fun q => if h : q.val < n then ⟨(σ ⟨q.val, h⟩).val, Nat.lt_trans (σ ⟨q.val, h⟩).isLt (Nat.lt_succ_self n)⟩ else q

theorem isPerm_extendPerm {n : Nat} {σ σInv : Fin n → Fin n} (hp : IsPerm n σ σInv) :
    IsPerm (n + 1) (extendPerm σ) (extendPerm σInv) := by
  refine ⟨fun q => ?_, fun q => ?_⟩
  · unfold extendPerm
    by_cases h : q.val < n
    · have h1 : (σInv ⟨q.val, h⟩).val < n := (σInv ⟨q.val, h⟩).isLt
      simp only [h, h1, ↓reduceDIte]
      have h2 := hp.1 ⟨q.val, h⟩
      exact Fin.ext (by simpa using congrArg Fin.val h2)
    · simp [h]
  · unfold extendPerm
    by_cases h : q.val < n
    · have h1 : (σ ⟨q.val, h⟩).val < n := (σ ⟨q.val, h⟩).isLt
      simp only [h, h1, ↓reduceDIte]
      have h2 := hp.2 ⟨q.val, h⟩
      exact Fin.ext (by simpa using congrArg Fin.val h2)
    · simp [h]

theorem bdot_extendZero {n : Nat} (u v : Vec n) :
    bdot (extendZero u) (extendZero v) = bdot u v := by
  unfold bdot xorFold
  change xorFold.go (fun q : Fin (n + 1) => extendZero u q && extendZero v q) (n + 1) (Nat.le_refl _) false =
    xorFold.go (fun q : Fin n => u q && v q) n (Nat.le_refl _) false
  simp only [xorFold.go, extendZero, Nat.lt_irrefl, ↓reduceDIte, Bool.and_false, Bool.false_xor]
  have hgo : ∀ (m : Nat) (hm : m ≤ n),
      xorFold.go (fun q : Fin (n + 1) => (if h : q.val < n then u ⟨q.val, h⟩ else false) &&
        (if h : q.val < n then v ⟨q.val, h⟩ else false)) m (Nat.le_trans hm (Nat.le_succ n)) false =
      xorFold.go (fun q : Fin n => u q && v q) m hm false := by
    intro m
    induction m with
    | zero => intro _; rfl
    | succ m ih =>
      intro hm
      have hmlt : m < n := hm
      simp only [xorFold.go, hmlt, ↓reduceDIte, Bool.false_xor]
      rw [xorFold_go_acc (fun q : Fin (n + 1) => (if h : q.val < n then u ⟨q.val, h⟩ else false) &&
            (if h : q.val < n then v ⟨q.val, h⟩ else false)) m,
          xorFold_go_acc (fun q : Fin n => u q && v q) m,
          ih (Nat.le_of_lt hm)]
  exact hgo n (Nat.le_refl n)

theorem bdot_bareBit_extendZero {n : Nat} (v : Vec n) :
    bdot (bareBit n) (extendZero v) = false := by
  unfold bdot
  rw [xorFold_congr (g := fun _ => false) (fun q => by
    unfold bareBit extendZero
    by_cases h : q.val < n
    · have hne : q.val ≠ n := by omega
      simp [h, hne]
    · simp [h])]
  exact xorFold_false

theorem bdot_bareBit_self (n : Nat) : bdot (bareBit n) (bareBit n) = true := by
  unfold bdot bareBit
  have h : (fun q : Fin (n + 1) => decide (q.val = n) && decide (q.val = n)) =
      (fun q : Fin (n + 1) => decide (q = ⟨n, Nat.lt_succ_self n⟩) && true) := by
    funext q
    by_cases hq : q.val = n
    · have hqe : q = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext hq
      simp [hqe]
    · have hqe : q ≠ ⟨n, Nat.lt_succ_self n⟩ := fun he => hq (congrArg Fin.val he)
      simp [hq, hqe]
  rw [h, xorFold_single]

theorem bdot_bareBit_allOnes (n : Nat) : bdot (bareBit n) (allOnes (n + 1)) = true := by
  unfold bdot bareBit allOnes
  have h : (fun q : Fin (n + 1) => decide (q.val = n) && true) =
      (fun q : Fin (n + 1) => decide (q = ⟨n, Nat.lt_succ_self n⟩) && true) := by
    funext q
    by_cases hq : q.val = n
    · have hqe : q = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext hq
      simp [hqe]
    · have hqe : q ≠ ⟨n, Nat.lt_succ_self n⟩ := fun he => hq (congrArg Fin.val he)
      simp [hq, hqe]
  rw [h, xorFold_single]

theorem extendZero_vzero (n : Nat) : extendZero (vzero n) = vzero (n + 1) := by
  funext q; unfold extendZero vzero; split <;> rfl

theorem extendZero_vadd {n : Nat} (u v : Vec n) :
    extendZero (vadd u v) = vadd (extendZero u) (extendZero v) := by
  funext q; unfold extendZero vadd
  by_cases h : q.val < n <;> simp [h]

theorem extendZero_rowSpan {n : Nat} (H : List (Vec n)) (c : List Bool) :
    extendZero (rowSpan H c) = rowSpan (H.map extendZero) c := by
  induction H generalizing c with
  | nil => simp [rowSpan, extendZero_vzero]
  | cons h hs ih =>
    cases c with
    | nil => simp [rowSpan, extendZero_vzero]
    | cons b bs =>
      cases b <;> simp [rowSpan, extendZero_vadd, ih]

theorem inSpan_extendZero {n : Nat} {H : List (Vec n)} {v : Vec n} (hv : InSpan H v) :
    InSpan (H.map extendZero) (extendZero v) := by
  rcases hv with ⟨c, rfl⟩
  exact ⟨c, (extendZero_rowSpan H c).symm⟩

theorem applyPerm_extendPerm_extendZero {n : Nat} (σInv : Fin n → Fin n) (v : Vec n) :
    applyPerm (extendPerm σInv) (extendZero v) = extendZero (applyPerm σInv v) := by
  funext q
  unfold applyPerm extendPerm extendZero
  by_cases h : q.val < n
  · have h1 : (σInv ⟨q.val, h⟩).val < n := (σInv ⟨q.val, h⟩).isLt
    simp [h, h1]
  · simp [h]

theorem applyPerm_extendPerm_bareBit {n : Nat} (σInv : Fin n → Fin n) :
    applyPerm (extendPerm σInv) (bareBit n) = bareBit n := by
  funext q
  unfold applyPerm extendPerm bareBit
  by_cases h : q.val < n
  · have h1 : (σInv ⟨q.val, h⟩).val ≠ n := Nat.ne_of_lt (σInv ⟨q.val, h⟩).isLt
    have h2 : q.val ≠ n := Nat.ne_of_lt h
    simp [h, h1, h2]
  · simp [h]

/-- Exact 7×7 change-of-basis matrices between `diag(Ω₃, 1)` and `I₇` over `𝔽₂`. -/
def G7 : Mat 7 := fun i j =>
  if h1 : i.val < 6 then
    if h2 : j.val < 6 then omega6 ⟨i.val, h1⟩ ⟨j.val, h2⟩ else false
  else
    decide (j.val = 6)

def P7 : Mat 7 := fun i j =>
  match i.val with
  | 0 => decide (j.val = 0 ∨ j.val = 6)
  | 1 => decide (j.val = 1 ∨ j.val = 6)
  | 2 => decide (j.val = 0 ∨ j.val = 1 ∨ j.val = 2 ∨ j.val = 6)
  | 3 => decide (j.val = 0 ∨ j.val = 1 ∨ j.val = 3 ∨ j.val = 6)
  | 4 => decide (j.val = 0 ∨ j.val = 1 ∨ j.val = 2 ∨ j.val = 3 ∨ j.val = 4 ∨ j.val = 6)
  | 5 => decide (j.val = 0 ∨ j.val = 1 ∨ j.val = 2 ∨ j.val = 3 ∨ j.val = 5 ∨ j.val = 6)
  | _ => true

def P7inv : Mat 7 := mmul G7 (mT P7)

theorem P7_gram : mmul (mmul P7 G7) (mT P7) = mId 7 := by
  funext i j; revert i j; decide +kernel

theorem P7_mul_P7inv : mmul P7 P7inv = mId 7 := by
  funext i j; revert i j; decide +kernel

theorem P7inv_mul_P7 : mmul P7inv P7 = mId 7 := by
  funext i j; revert i j; decide +kernel

theorem P7T_mul_P7 : mmul (mT P7) P7 = G7 := by
  funext i j; revert i j; decide +kernel

theorem G7_symm : mT G7 = G7 := by
  funext i j; revert i j; decide +kernel

theorem G7_invol : mmul G7 G7 = mId 7 := by
  funext i j; revert i j; decide +kernel

/-- Auxiliary: any `B : Mat 7` preserving `G7` (both `B G7 B^T = G7` and `B^T G7 B = G7`)
    is block-diagonal `diag(g, 1)` with `g ∈ Sp(6, 𝔽₂)`. -/
theorem block_sp6_of_preserves_G7 {B : Mat 7}
    (h1 : mmul (mmul B G7) (mT B) = G7)
    (h2 : mmul (mmul (mT B) G7) B = G7) :
    (∀ i : Fin 7, B i ⟨6, by decide⟩ = decide (i.val = 6)) ∧
    (∀ j : Fin 7, B ⟨6, by decide⟩ j = decide (j.val = 6)) ∧
    IsSp6 (fun i j : Fin 6 => B ⟨i.val, by omega⟩ ⟨j.val, by omega⟩) := by
  have hdiag : ∀ v : Vec 7, bdot (vmul v G7) v = v ⟨6, by decide⟩ := by
    intro v
    have hchk : (List.range 128).all (fun m =>
        bdot (vmul (vecOfMask 7 m) G7) (vecOfMask 7 m) == vecOfMask 7 m ⟨6, by decide⟩) = true := by
      decide +kernel
    have hm := List.all_eq_true.mp hchk (maskOfVec 7 v) (List.mem_range.mpr (maskOfVec_lt 7 v))
    rw [beq_iff_eq, vecOfMask_maskOfVec] at hm
    exact hm
  have hcol6 : ∀ i : Fin 7, B i ⟨6, by decide⟩ = decide (i.val = 6) := by
    intro i
    have hbi : B i = vmul (eVec 7 i) B := funext fun j => (xorFold_single i (fun r => B r j)).symm
    have heq : bdot (vmul (B i) G7) (B i) = bdot (vmul (eVec 7 i) G7) (eVec 7 i) := by
      rw [hbi, bdot_comm (vmul (vmul (eVec 7 i) B) G7), bdot_vmul, ← vmul_mmul, ← vmul_mmul,
          ← mmul_assoc B G7 (mT B), h1, bdot_comm]
    rw [hdiag (B i), hdiag (eVec 7 i)] at heq
    rw [heq]
    unfold eVec
    by_cases hi : i = ⟨6, by decide⟩
    · subst hi; rfl
    · have hval : i.val ≠ 6 := fun h => hi (Fin.ext h)
      have hsym : (⟨6, by decide⟩ : Fin 7) ≠ i := fun h => hi h.symm
      rw [decide_eq_false hval, decide_eq_false hsym]
  have hrow6 : ∀ j : Fin 7, B ⟨6, by decide⟩ j = decide (j.val = 6) := by
    intro j
    have hbj : mT B j = vmul (eVec 7 j) (mT B) := funext fun i => (xorFold_single j (fun r => mT B r i)).symm
    have heq : bdot (vmul (mT B j) G7) (mT B j) = bdot (vmul (eVec 7 j) G7) (eVec 7 j) := by
      rw [hbj, bdot_comm (vmul (vmul (eVec 7 j) (mT B)) G7), bdot_vmul, ← vmul_mmul, ← vmul_mmul,
          mT_mT, ← mmul_assoc (mT B) G7 B, h2, bdot_comm]
    rw [hdiag (mT B j), hdiag (eVec 7 j)] at heq
    change mT B j ⟨6, by decide⟩ = decide (j.val = 6)
    rw [heq]
    unfold eVec
    by_cases hj : j = ⟨6, by decide⟩
    · subst hj; rfl
    · have hval : j.val ≠ 6 := fun h => hj (Fin.ext h)
      have hsym : (⟨6, by decide⟩ : Fin 7) ≠ j := fun h => hj h.symm
      rw [decide_eq_false hval, decide_eq_false hsym]
  let g : Mat 6 := fun i j => B ⟨i.val, by omega⟩ ⟨j.val, by omega⟩
  have hsp : IsSp6 g := by
    have hsplit7 : ∀ (f : Fin 7 → Bool), f ⟨6, by decide⟩ = false →
        xorFold f = xorFold (fun i : Fin 6 => f ⟨i.val, by omega⟩) := by
      intro f hf6
      unfold xorFold
      change xorFold.go f 7 (Nat.le_refl 7) false = xorFold.go (fun i : Fin 6 => f ⟨i.val, by omega⟩) 6 (Nat.le_refl 6) false
      simp only [xorFold.go, hf6, Bool.false_xor]
    refine ⟨?_, ?_⟩
    · funext i j
      have hij := congrFun (congrFun h1 ⟨i.val, by omega⟩) ⟨j.val, by omega⟩
      have hGij : G7 ⟨i.val, by omega⟩ ⟨j.val, by omega⟩ = omega6 i j := by
        unfold G7; simp [i.isLt, j.isLt]
      rw [hGij] at hij
      rw [← hij]
      unfold mmul vmul mT
      rw [hsplit7]
      · apply xorFold_congr; intro r
        congr 1
        rw [hsplit7]
        · apply xorFold_congr; intro s
          unfold G7; simp [s.isLt, r.isLt, g]
        · have hBi6 : B ⟨i.val, by omega⟩ ⟨6, by decide⟩ = false := by
            rw [hcol6]; exact decide_eq_false (by dsimp only; omega)
          change (B ⟨i.val, by omega⟩ ⟨6, by decide⟩ && G7 ⟨6, by decide⟩ ⟨r.val, by omega⟩) = false
          rw [hBi6]; rfl
      · have hBj6 : B ⟨j.val, by omega⟩ ⟨6, by decide⟩ = false := by
          rw [hcol6]; exact decide_eq_false (by dsimp only; omega)
        change (xorFold (fun s => B ⟨i.val, by omega⟩ s && G7 s ⟨6, by decide⟩) && B ⟨j.val, by omega⟩ ⟨6, by decide⟩) = false
        rw [hBj6, Bool.and_false]
    · funext i j
      have hij := congrFun (congrFun h2 ⟨i.val, by omega⟩) ⟨j.val, by omega⟩
      have hGij : G7 ⟨i.val, by omega⟩ ⟨j.val, by omega⟩ = omega6 i j := by
        unfold G7; simp [i.isLt, j.isLt]
      rw [hGij] at hij
      rw [← hij]
      unfold mmul vmul mT
      rw [hsplit7]
      · apply xorFold_congr; intro r
        congr 1
        rw [hsplit7]
        · apply xorFold_congr; intro s
          unfold G7; simp [s.isLt, r.isLt, g]
        · have hB6i : B ⟨6, by decide⟩ ⟨i.val, by omega⟩ = false := by
            rw [hrow6]; exact decide_eq_false (by dsimp only; omega)
          change (B ⟨6, by decide⟩ ⟨i.val, by omega⟩ && G7 ⟨6, by decide⟩ ⟨r.val, by omega⟩) = false
          rw [hB6i]; rfl
      · have hB6j : B ⟨6, by decide⟩ ⟨j.val, by omega⟩ = false := by
          rw [hrow6]; exact decide_eq_false (by dsimp only; omega)
        change (xorFold (fun s => B s ⟨i.val, by omega⟩ && G7 s ⟨6, by decide⟩) && B ⟨6, by decide⟩ ⟨j.val, by omega⟩) = false
        rw [hB6j, Bool.and_false]
  exact ⟨hcol6, hrow6, hsp⟩

/-- **Exact Bare-Qubit Lifting Theorem (`Sp(6, 𝔽₂) → O(7, 𝔽₂)`)**:
    Appending 1 bare qubit lifts ANY `[[n, 6]]` SSD CSS code attaining `Sp(6, 𝔽₂)` to an
    `[[n + 1, 7]]` SSD CSS code with `1_{n+1} ∉ C'`, orthonormal logical basis `L'`, and full
    logical permutation group `O(7, 𝔽₂)` (all 1,451,520 matrices)! -/
theorem ssd_sp_to_orth_odd {n : Nat} (H : List (Vec n)) (L : Fin 6 → Vec n)
    (hSSD : IsSSDCode H)
    (hHL : ∀ i : Fin 6, ∀ h ∈ H, bdot (L i) h = false)
    (hGram : ∀ i j : Fin 6, bdot (L i) (L j) = omega6 i j)
    (hReal : ∀ g : Mat 6, IsSp6 g → ∃ σ σInv, IsPerm n σ σInv ∧ InducesLogicalAction H L σInv g) :
    let H' : List (Vec (n + 1)) := H.map extendZero
    let Lext : Fin 7 → Vec (n + 1) := fun i =>
      if h : i.val < 6 then extendZero (L ⟨i.val, h⟩) else bareBit n
    let L' : Fin 7 → Vec (n + 1) := fun i => finSpan Lext (P7 i)
    IsSSDCode H' ∧
    ¬ InSpan H' (allOnes (n + 1)) ∧
    (∀ i : Fin 7, ∀ h ∈ H', bdot (L' i) h = false) ∧
    (∀ i j : Fin 7, bdot (L' i) (L' j) = mId 7 i j) ∧
    (∀ M : Mat 7, IsOrth 7 M → ∃ σ' σ'Inv, IsPerm (n + 1) σ' σ'Inv ∧ InducesLogicalAction H' L' σ'Inv M) := by
  intro H' Lext L'
  have hSSD' : IsSSDCode H' := by
    intro a ha b hb
    rcases List.mem_map.mp ha with ⟨a0, ha0, rfl⟩
    rcases List.mem_map.mp hb with ⟨b0, hb0, rfl⟩
    rw [bdot_extendZero]
    exact hSSD a0 ha0 b0 hb0
  have hNoOnes : ¬ InSpan H' (allOnes (n + 1)) := by
    apply not_inSpan_allOnes_of_odd_orth (bareBit n)
    · intro h hh
      rcases List.mem_map.mp hh with ⟨h0, _, rfl⟩
      exact bdot_bareBit_extendZero h0
    · exact bdot_bareBit_allOnes n
  have hLext_orth : ∀ i : Fin 7, ∀ h ∈ H', bdot (Lext i) h = false := by
    intro i h hh
    rcases List.mem_map.mp hh with ⟨h0, hh0, rfl⟩
    dsimp only [Lext]
    split
    · rw [bdot_extendZero]; exact hHL _ h0 hh0
    · exact bdot_bareBit_extendZero h0
  have hbdot_finSpan_left : ∀ {m : Nat} (B : Fin m → Vec (n + 1)) (c : Vec m) (v : Vec (n + 1)),
      bdot (finSpan B c) v = xorFold (fun i => c i && bdot (B i) v) := by
    intro m B c v
    unfold bdot finSpan
    have h1 : (fun q : Fin (n + 1) => xorFold (fun i => c i && B i q) && v q) =
        (fun q : Fin (n + 1) => xorFold (fun i => c i && (B i q && v q))) := by
      funext q
      rw [← xorFold_and_right]
      exact xorFold_congr fun i => Bool.and_assoc _ _ _
    rw [h1, xorFold_swap]
    exact xorFold_congr fun i => xorFold_and_left (c i) (fun q => B i q && v q)
  have hHL' : ∀ i : Fin 7, ∀ h ∈ H', bdot (L' i) h = false := by
    intro i h hh
    dsimp only [L']
    rw [hbdot_finSpan_left]
    rw [xorFold_congr (g := fun _ => false) (fun j => by rw [hLext_orth j h hh, Bool.and_false])]
    exact xorFold_false
  have hLext_gram : ∀ a b : Fin 7, bdot (Lext a) (Lext b) = G7 a b := by
    intro a b
    dsimp only [Lext, G7]
    split
    · next ha =>
      split
      · next hb => rw [bdot_extendZero]; exact hGram ⟨a.val, ha⟩ ⟨b.val, hb⟩
      · next hb => rw [bdot_comm]; exact bdot_bareBit_extendZero _
    · next ha =>
      split
      · next hb =>
        have hne : b.val ≠ 6 := by omega
        simp [hne, bdot_bareBit_extendZero]
      · next hb =>
        have h6 : b.val = 6 := by omega
        simp [h6, bdot_bareBit_self]
  have hGram' : ∀ i j : Fin 7, bdot (L' i) (L' j) = mId 7 i j := by
    intro i j
    dsimp only [L']
    rw [hbdot_finSpan_left]
    have hinner : ∀ a : Fin 7, bdot (Lext a) (finSpan Lext (P7 j)) = xorFold (fun b => P7 j b && G7 a b) := by
      intro a
      rw [bdot_comm, hbdot_finSpan_left]
      exact xorFold_congr fun b => by rw [bdot_comm, hLext_gram a b]
    have hstep : xorFold (fun a : Fin 7 => P7 i a && bdot (Lext a) (finSpan Lext (P7 j))) =
        mmul (mmul P7 G7) (mT P7) i j := by
      have hfn : (fun a : Fin 7 => P7 i a && bdot (Lext a) (finSpan Lext (P7 j))) =
          (fun a : Fin 7 => xorFold (fun b : Fin 7 => (P7 i a && G7 a b) && P7 j b)) := by
        funext a
        rw [hinner a, ← xorFold_and_left]
        exact xorFold_congr fun b => by cases P7 i a <;> cases P7 j b <;> cases G7 a b <;> rfl
      rw [hfn, xorFold_swap]
      unfold mmul vmul mT
      exact xorFold_congr fun b => xorFold_and_right (fun a => P7 i a && G7 a b) (P7 j b)
    rw [hstep, P7_gram]
  have hReal' : ∀ M : Mat 7, IsOrth 7 M →
      ∃ σ' σ'Inv, IsPerm (n + 1) σ' σ'Inv ∧ InducesLogicalAction H' L' σ'Inv M := by
    intro M hM
    let B : Mat 7 := mmul (mmul P7inv M) P7
    have hBG1 : mmul (mmul B G7) (mT B) = G7 := by
      have hP7invT : mT P7inv = mmul P7 G7 := by
        unfold P7inv; rw [mT_mmul, mT_mT, G7_symm]
      have hB1 : mmul B G7 = mmul (mmul P7inv M) (mmul P7 G7) := by
        dsimp only [B]; rw [mmul_assoc]
      have hBT : mT B = mmul (mmul (mT P7) (mT M)) (mT P7inv) := by
        dsimp only [B]; rw [mT_mmul, mT_mmul, mmul_assoc]
      rw [hB1, hBT]
      calc mmul (mmul (mmul P7inv M) (mmul P7 G7)) (mmul (mmul (mT P7) (mT M)) (mT P7inv))
          = mmul (mmul P7inv M) (mmul (mmul P7 G7) (mmul (mmul (mT P7) (mT M)) (mT P7inv))) := mmul_assoc _ _ _
        _ = mmul (mmul P7inv M) (mmul (mmul (mmul P7 G7) (mT P7)) (mmul (mT M) (mT P7inv))) := by
            rw [mmul_assoc (mT P7) (mT M) (mT P7inv), ← mmul_assoc (mmul P7 G7) (mT P7)]
        _ = mmul (mmul P7inv M) (mmul (mT M) (mT P7inv)) := by rw [P7_gram, mmul_id_left]
        _ = mmul (mmul P7inv (mmul M (mT M))) (mT P7inv) := by
            rw [← mmul_assoc, mmul_assoc P7inv M (mT M)]
        _ = mmul P7inv (mT P7inv) := by rw [hM.1, mmul_id_right]
        _ = G7 := by
            rw [hP7invT]; unfold P7inv
            rw [mmul_assoc, ← mmul_assoc (mT P7) P7 G7, P7T_mul_P7, G7_invol, mmul_id_right]
    have hBG2 : mmul (mmul (mT B) G7) B = G7 := by
      have hP7invT : mT P7inv = mmul P7 G7 := by
        unfold P7inv; rw [mT_mmul, mT_mT, G7_symm]
      have hBT : mT B = mmul (mmul (mT P7) (mT M)) (mT P7inv) := by
        dsimp only [B]; rw [mT_mmul, mT_mmul, mmul_assoc]
      rw [hBT]; dsimp only [B]
      have hmid : mmul (mmul (mT P7inv) G7) P7inv = mId 7 := by
        rw [hP7invT, mmul_assoc P7 G7 G7, G7_invol, mmul_id_right, P7_mul_P7inv]
      calc mmul (mmul (mmul (mmul (mT P7) (mT M)) (mT P7inv)) G7) (mmul (mmul P7inv M) P7)
          = mmul (mmul (mT P7) (mT M)) (mmul (mmul (mT P7inv) G7) (mmul P7inv (mmul M P7))) := by
            rw [mmul_assoc (mmul (mT P7) (mT M)) (mT P7inv) G7, mmul_assoc (mmul (mT P7) (mT M)), mmul_assoc P7inv M P7]
        _ = mmul (mmul (mT P7) (mT M)) (mmul (mmul (mmul (mT P7inv) G7) P7inv) (mmul M P7)) := by
            rw [← mmul_assoc (mmul (mT P7inv) G7) P7inv (mmul M P7)]
        _ = mmul (mmul (mT P7) (mT M)) (mmul M P7) := by rw [hmid, mmul_id_left]
        _ = mmul (mmul (mT P7) (mmul (mT M) M)) P7 := by
            rw [← mmul_assoc, mmul_assoc (mT P7) (mT M) M]
        _ = G7 := by rw [hM.2, mmul_id_right, P7T_mul_P7]
    obtain ⟨hcol6, hrow6, hsp⟩ := block_sp6_of_preserves_G7 hBG1 hBG2
    let g : Mat 6 := fun i j => B ⟨i.val, by omega⟩ ⟨j.val, by omega⟩
    obtain ⟨σ, σInv, hp, hact⟩ := hReal g hsp
    refine ⟨extendPerm σ, extendPerm σInv, isPerm_extendPerm hp, ?_, ?_⟩
    · intro h hh
      rcases List.mem_map.mp hh with ⟨h0, hh0, rfl⟩
      rw [applyPerm_extendPerm_extendZero]
      exact inSpan_extendZero (hact.1 h0 hh0)
    · have hLext_act : ∀ j : Fin 7, InSpan H' (vadd (applyPerm (extendPerm σInv) (Lext j)) (finSpan Lext (B j))) := by
        intro j
        by_cases hj : j.val < 6
        · have hj_eq : Lext j = extendZero (L ⟨j.val, hj⟩) := by simp [Lext, hj]
          have hfin_eq : finSpan Lext (B j) = extendZero (finSpan L (g ⟨j.val, hj⟩)) := by
            funext q
            unfold finSpan
            have hterm6 : (B j ⟨6, by decide⟩ && Lext ⟨6, by decide⟩ q) = false := by
              rw [hcol6 j, decide_eq_false (by omega)]; rfl
            have hsplit : xorFold (fun r : Fin 7 => B j r && Lext r q) =
                xorFold (fun r : Fin 6 => B j ⟨r.val, by omega⟩ && Lext ⟨r.val, by omega⟩ q) := by
              unfold xorFold
              change xorFold.go (fun r : Fin 7 => B j r && Lext r q) 7 (Nat.le_refl 7) false =
                xorFold.go (fun r : Fin 6 => B j ⟨r.val, by omega⟩ && Lext ⟨r.val, by omega⟩ q) 6 (Nat.le_refl 6) false
              simp only [xorFold.go, hterm6, Bool.false_xor]
            rw [hsplit]
            unfold extendZero
            by_cases hq : q.val < n
            · simp only [hq, ↓reduceDIte]
              apply xorFold_congr; intro r
              dsimp only [Lext, g]
              simp only [r.isLt, ↓reduceDIte, extendZero, hq]
            · simp only [hq, ↓reduceDIte]
              rw [xorFold_congr (g := fun _ => false) (fun r => by
                dsimp only [Lext]; simp [r.isLt, extendZero, hq])]
              exact xorFold_false
          rw [hj_eq, applyPerm_extendPerm_extendZero, hfin_eq, ← extendZero_vadd]
          exact inSpan_extendZero (hact.2 ⟨j.val, hj⟩)
        · have hj6 : j = ⟨6, by decide⟩ := Fin.ext (by dsimp only; have := j.isLt; omega)
          subst hj6
          have hL6 : Lext ⟨6, by decide⟩ = bareBit n := rfl
          have hB6 : B ⟨6, by decide⟩ = eVec 7 ⟨6, by decide⟩ := by
            funext r; rw [hrow6 r]; unfold eVec
            by_cases hr : r = ⟨6, by decide⟩
            · subst hr; rfl
            · have hval : r.val ≠ 6 := fun h => hr (Fin.ext h)
              rw [decide_eq_false hval, decide_eq_false hr]
          rw [hL6, applyPerm_extendPerm_bareBit, hB6, finSpan_eVec, hL6, vadd_self]
          exact rowSpan_zero_mem H'
      intro i
      dsimp only [L']
      have hcomm : mmul M P7 = mmul P7 B := by
        dsimp only [B]
        rw [← mmul_assoc P7 (mmul P7inv M) P7, ← mmul_assoc P7 P7inv M, P7_mul_P7inv, mmul_id_left]
      have htarget : finSpan (fun j => finSpan Lext (P7 j)) (M i) = finSpan Lext (vmul (P7 i) B) := by
        rw [finSpan_vmul]
        change finSpan Lext (mmul M P7 i) = finSpan Lext (mmul P7 B i)
        rw [hcomm]
      rw [applyPerm_finSpan, htarget, ← finSpan_vmul Lext (P7 i) B]
      exact finSpan_vadd_inSpan _ _ hLext_act (P7 i)
  exact ⟨hSSD', hNoOnes, hHL', hGram', hReal'⟩

/-! ### Section 5b: Diagonal Gluing Theorem (Lagrangian Cancellation of Common Quotient `W`) -/

/-- Concatenate two binary vectors `u : Vec n₁` and `v : Vec n₂` into `Vec (n₁ + n₂)`. -/
def concatVec {n₁ n₂ : Nat} (u : Vec n₁) (v : Vec n₂) : Vec (n₁ + n₂) :=
  fun q => if h : q.val < n₁ then u ⟨q.val, h⟩ else v ⟨q.val - n₁, by omega⟩

/-- Direct sum of two permutations `σ₁` on `Fin n₁` and `σ₂` on `Fin n₂`. -/
def sumPerm {n₁ n₂ : Nat} (σ₁ : Fin n₁ → Fin n₁) (σ₂ : Fin n₂ → Fin n₂) : Fin (n₁ + n₂) → Fin (n₁ + n₂) :=
  fun q =>
    if h : q.val < n₁ then
      ⟨(σ₁ ⟨q.val, h⟩).val, Nat.lt_of_lt_of_le (σ₁ ⟨q.val, h⟩).isLt (Nat.le_add_right n₁ n₂)⟩
    else
      ⟨n₁ + (σ₂ ⟨q.val - n₁, by omega⟩).val, Nat.add_lt_add_left (σ₂ ⟨q.val - n₁, by omega⟩).isLt n₁⟩

theorem isPerm_sumPerm {n₁ n₂ : Nat} {σ₁ σ₁Inv : Fin n₁ → Fin n₁} {σ₂ σ₂Inv : Fin n₂ → Fin n₂}
    (hp1 : IsPerm n₁ σ₁ σ₁Inv) (hp2 : IsPerm n₂ σ₂ σ₂Inv) :
    IsPerm (n₁ + n₂) (sumPerm σ₁ σ₂) (sumPerm σ₁Inv σ₂Inv) := by
  refine ⟨fun q => ?_, fun q => ?_⟩
  · unfold sumPerm
    by_cases h : q.val < n₁
    · have h1 : (σ₁Inv ⟨q.val, h⟩).val < n₁ := (σ₁Inv ⟨q.val, h⟩).isLt
      simp only [h, h1, ↓reduceDIte]
      exact Fin.ext (by simpa using congrArg Fin.val (hp1.1 ⟨q.val, h⟩))
    · have h1 : ¬ (n₁ + (σ₂Inv ⟨q.val - n₁, by omega⟩).val < n₁) := by omega
      simp only [h, h1, ↓reduceDIte, Nat.add_sub_cancel_left]
      have h2 := congrArg Fin.val (hp2.1 ⟨q.val - n₁, by omega⟩)
      dsimp only at h2
      apply Fin.ext; dsimp only; rw [h2]; omega
  · unfold sumPerm
    by_cases h : q.val < n₁
    · have h1 : (σ₁ ⟨q.val, h⟩).val < n₁ := (σ₁ ⟨q.val, h⟩).isLt
      simp only [h, h1, ↓reduceDIte]
      exact Fin.ext (by simpa using congrArg Fin.val (hp1.2 ⟨q.val, h⟩))
    · have h1 : ¬ (n₁ + (σ₂ ⟨q.val - n₁, by omega⟩).val < n₁) := by omega
      simp only [h, h1, ↓reduceDIte, Nat.add_sub_cancel_left]
      have h2 := congrArg Fin.val (hp2.2 ⟨q.val - n₁, by omega⟩)
      dsimp only at h2
      apply Fin.ext; dsimp only; rw [h2]; omega

theorem bdot_concatVec {n₁ n₂ : Nat} (u₁ v₁ : Vec n₁) (u₂ v₂ : Vec n₂) :
    bdot (concatVec u₁ u₂) (concatVec v₁ v₂) = xor (bdot u₁ v₁) (bdot u₂ v₂) := by
  let f : Fin (n₁ + n₂) → Bool := fun q => concatVec u₁ u₂ q && concatVec v₁ v₂ q
  have h1 : ∀ (m : Nat) (hm : m ≤ n₁),
      xorFold.go f m (Nat.le_trans hm (Nat.le_add_right n₁ n₂)) false =
      xorFold.go (fun q : Fin n₁ => u₁ q && v₁ q) m hm false := by
    intro m
    induction m with
    | zero => intro _; rfl
    | succ m ih =>
      intro hm
      have hlt : m < n₁ := hm
      simp only [xorFold.go, Bool.false_xor]
      rw [xorFold_go_acc f m, xorFold_go_acc (fun q : Fin n₁ => u₁ q && v₁ q) m, ih (Nat.le_of_lt hm)]
      simp [f, concatVec, hlt]
  have h2 : ∀ (m : Nat) (hm : m ≤ n₂),
      xorFold.go f (n₁ + m) (Nat.add_le_add_left hm n₁) false =
      xor (xorFold.go f n₁ (Nat.le_add_right n₁ n₂) false)
          (xorFold.go (fun q : Fin n₂ => u₂ q && v₂ q) m hm false) := by
    intro m
    induction m with
    | zero => intro _; simp [xorFold.go]
    | succ m ih =>
      intro hm
      change xorFold.go f (n₁ + m + 1) (by omega) false = _
      simp only [xorFold.go, Bool.false_xor]
      rw [xorFold_go_acc f (n₁ + m), xorFold_go_acc (fun q : Fin n₂ => u₂ q && v₂ q) m, ih (Nat.le_of_lt hm)]
      have hge : ¬ (n₁ + m < n₁) := by omega
      have hval : f ⟨n₁ + m, by omega⟩ = (u₂ ⟨m, hm⟩ && v₂ ⟨m, hm⟩) := by
        simp [f, concatVec, hge]
      rw [hval]
      cases (u₂ ⟨m, hm⟩ && v₂ ⟨m, hm⟩) <;> cases xorFold.go f n₁ (Nat.le_add_right n₁ n₂) false <;>
        cases xorFold.go (fun q : Fin n₂ => u₂ q && v₂ q) m (Nat.le_of_lt hm) false <;> rfl
  unfold bdot xorFold
  change xorFold.go f (n₁ + n₂) (Nat.le_refl _) false = _
  rw [h2 n₂ (Nat.le_refl n₂), h1 n₁ (Nat.le_refl n₁)]

theorem concatVec_vadd {n₁ n₂ : Nat} (u₁ v₁ : Vec n₁) (u₂ v₂ : Vec n₂) :
    concatVec (vadd u₁ v₁) (vadd u₂ v₂) = vadd (concatVec u₁ u₂) (concatVec v₁ v₂) := by
  funext q; unfold concatVec vadd; by_cases h : q.val < n₁ <;> simp [h]

theorem concatVec_vzero (n₁ n₂ : Nat) : concatVec (vzero n₁) (vzero n₂) = vzero (n₁ + n₂) := by
  funext q; unfold concatVec vzero; split <;> rfl

theorem applyPerm_sumPerm_concatVec {n₁ n₂ : Nat} (σ₁Inv : Fin n₁ → Fin n₁) (σ₂Inv : Fin n₂ → Fin n₂)
    (u₁ : Vec n₁) (u₂ : Vec n₂) :
    applyPerm (sumPerm σ₁Inv σ₂Inv) (concatVec u₁ u₂) =
      concatVec (applyPerm σ₁Inv u₁) (applyPerm σ₂Inv u₂) := by
  funext q
  unfold applyPerm sumPerm concatVec
  by_cases h : q.val < n₁
  · have h1 : (σ₁Inv ⟨q.val, h⟩).val < n₁ := (σ₁Inv ⟨q.val, h⟩).isLt
    simp [h, h1]
  · have h1 : ¬ (n₁ + (σ₂Inv ⟨q.val - n₁, by omega⟩).val < n₁) := by omega
    simp [h, h1]

theorem inSpan_append_left {n : Nat} {A B : List (Vec n)} {v : Vec n} (hv : InSpan A v) :
    InSpan (A ++ B) v := by
  rcases hv with ⟨c, rfl⟩
  have hgo : ∀ (L : List (Vec n)) (c : List Bool), ∃ c', rowSpan (L ++ B) c' = rowSpan L c := by
    intro L
    induction L with
    | nil => intro c; exact ⟨[], by cases B <;> rfl⟩
    | cons x xs ih =>
      intro c
      cases c with
      | nil => exact ⟨[], by simp [rowSpan]⟩
      | cons b bs =>
        obtain ⟨c', hc'⟩ := ih bs
        exact ⟨b :: c', by cases b <;> simp [rowSpan, hc']⟩
  exact hgo A c

theorem inSpan_append_right {n : Nat} {A B : List (Vec n)} {v : Vec n} (hv : InSpan B v) :
    InSpan (A ++ B) v := by
  rcases hv with ⟨c, rfl⟩
  exact ⟨List.replicate A.length false ++ c, by
    induction A with
    | nil => rfl
    | cons x xs ih =>
      simp only [List.length_cons, List.replicate_succ, List.cons_append, rowSpan, Bool.false_eq_true, ↓reduceIte]
      exact ih⟩

theorem inSpan_of_mem {n : Nat} {H : List (Vec n)} {v : Vec n} (hv : v ∈ H) : InSpan H v := by
  induction H with
  | nil => cases hv
  | cons x xs ih =>
    cases hv with
    | head => exact ⟨[true], by cases xs <;> simp [rowSpan, vadd_zero_right]⟩
    | tail _ hmem =>
      obtain ⟨c, hc⟩ := ih hmem
      exact ⟨false :: c, by simp [rowSpan, hc]⟩

theorem finSpan_inSpan_of_mem {n m : Nat} {H : List (Vec n)} (W : Fin m → Vec n)
    (hmem : ∀ i : Fin m, W i ∈ H) (c : Vec m) : InSpan H (finSpan W c) := by
  have hgo : ∀ (t : Nat) (ht : t ≤ m),
      InSpan H (fun q => xorFold.go (fun i : Fin m => c i && W i q) t ht false) := by
    intro t
    induction t with
    | zero => intro _; exact rowSpan_zero_mem H
    | succ t ih =>
      intro ht
      have hstep : (fun q => xorFold.go (fun i : Fin m => c i && W i q) (t + 1) ht false) =
          vadd (if c ⟨t, ht⟩ then W ⟨t, ht⟩ else vzero n)
               (fun q => xorFold.go (fun i : Fin m => c i && W i q) t (Nat.le_of_lt ht) false) := by
        funext q
        simp only [xorFold.go, Bool.false_xor]
        rw [xorFold_go_acc]
        cases c ⟨t, ht⟩ <;> simp [vadd, vzero]
      rw [hstep]
      cases c ⟨t, ht⟩
      · exact inSpan_vadd (rowSpan_zero_mem H) (ih (Nat.le_of_lt ht))
      · exact inSpan_vadd (inSpan_of_mem (hmem ⟨t, ht⟩)) (ih (Nat.le_of_lt ht))
  exact hgo m (Nat.le_refl m)

theorem concatVec_finSpan {n₁ n₂ m : Nat} (W₁ : Fin m → Vec n₁) (W₂ : Fin m → Vec n₂) (c : Vec m) :
    concatVec (finSpan W₁ c) (finSpan W₂ c) = finSpan (fun i => concatVec (W₁ i) (W₂ i)) c := by
  funext q
  unfold concatVec finSpan
  by_cases h : q.val < n₁ <;> simp only [h, ↓reduceDIte]

/-- **Equivariant Diagonal Gluing Theorem**:
    Given two SSD CSS codes `(H₁, A ⊥ W₁)` and `(H₂, W₂)` whose shared logical subspaces `W₁, W₂`
    have identical Gram matrix `G`, gluing along the diagonal `Δ(W) = {(W₁ i, W₂ i)}` yields a
    strictly self-dual CSS code `H_glue` with logicals `(A, 0)` such that every pair of equivariant
    permutations agreeing on `W₁, W₂` glues to a physical permutation inducing the same logical
    action `M` on `A`! (Used in both the `[[66, 6]]` `O(6, 𝔽₂)` and `[[2478, 8]]` `O(8, 𝔽₂)` codes.) -/
theorem ssd_diagonal_glue {n₁ n₂ k m : Nat}
    (H₁ : List (Vec n₁)) (A : Fin k → Vec n₁) (W₁ : Fin m → Vec n₁)
    (H₂ : List (Vec n₂)) (W₂ : Fin m → Vec n₂)
    (hSSD₁ : IsSSDCode H₁) (hSSD₂ : IsSSDCode H₂)
    (hAH₁ : ∀ i, ∀ h ∈ H₁, bdot (A i) h = false)
    (hWH₁ : ∀ i, ∀ h ∈ H₁, bdot (W₁ i) h = false)
    (hWH₂ : ∀ i, ∀ h ∈ H₂, bdot (W₂ i) h = false)
    (hAW₁ : ∀ i j, bdot (A i) (W₁ j) = false)
    (hGramW : ∀ i j, bdot (W₁ i) (W₁ j) = bdot (W₂ i) (W₂ j)) :
    let Hglue : List (Vec (n₁ + n₂)) :=
      H₁.map (fun h => concatVec h (vzero n₂)) ++
      H₂.map (fun h => concatVec (vzero n₁) h) ++
      (List.finRange m).map (fun i => concatVec (W₁ i) (W₂ i))
    let Lglue : Fin k → Vec (n₁ + n₂) := fun i => concatVec (A i) (vzero n₂)
    IsSSDCode Hglue ∧
    (∀ i, ∀ h ∈ Hglue, bdot (Lglue i) h = false) ∧
    (∀ i j, bdot (Lglue i) (Lglue j) = bdot (A i) (A j)) ∧
    (∀ {σ₁ σ₁Inv : Fin n₁ → Fin n₁} {σ₂ σ₂Inv : Fin n₂ → Fin n₂} {M : Mat k} {N : Mat m},
      IsPerm n₁ σ₁ σ₁Inv → IsPerm n₂ σ₂ σ₂Inv →
      InducesLogicalAction H₁ A σ₁Inv M →
      InducesLogicalAction H₁ W₁ σ₁Inv N →
      InducesLogicalAction H₂ W₂ σ₂Inv N →
      IsPerm (n₁ + n₂) (sumPerm σ₁ σ₂) (sumPerm σ₁Inv σ₂Inv) ∧
      InducesLogicalAction Hglue Lglue (sumPerm σ₁Inv σ₂Inv) M) := by
  intro Hglue Lglue
  have hSSDg : IsSSDCode Hglue := by
    intro a ha b hb
    simp only [Hglue, List.mem_append, List.mem_map] at ha hb
    rcases ha with (⟨h1, hh1, rfl⟩ | ⟨h2, hh2, rfl⟩) | ⟨i, _, rfl⟩ <;>
      rcases hb with (⟨h1', hh1', rfl⟩ | ⟨h2', hh2', rfl⟩) | ⟨j, _, rfl⟩
    · rw [bdot_concatVec, hSSD₁ _ hh1 _ hh1', bdot_zero_left]; rfl
    · rw [bdot_concatVec, bdot_zero_right, bdot_zero_left]; rfl
    · rw [bdot_concatVec, bdot_comm h1, hWH₁ j h1 hh1, bdot_zero_left]; rfl
    · rw [bdot_concatVec, bdot_zero_left, bdot_zero_right]; rfl
    · rw [bdot_concatVec, bdot_zero_left, hSSD₂ _ hh2 _ hh2']; rfl
    · rw [bdot_concatVec, bdot_zero_left, bdot_comm h2, hWH₂ j h2 hh2]; rfl
    · rw [bdot_concatVec, hWH₁ i h1' hh1', bdot_zero_right]; rfl
    · rw [bdot_concatVec, bdot_zero_right, hWH₂ i h2' hh2']; rfl
    · rw [bdot_concatVec, hGramW i j, Bool.xor_self]
  have hLHg : ∀ i, ∀ h ∈ Hglue, bdot (Lglue i) h = false := by
    intro i h hh
    simp only [Hglue, List.mem_append, List.mem_map] at hh
    rcases hh with (⟨h1, hh1, rfl⟩ | ⟨h2, _, rfl⟩) | ⟨j, _, rfl⟩
    · rw [bdot_concatVec, hAH₁ i h1 hh1, bdot_zero_left]; rfl
    · rw [bdot_concatVec, bdot_zero_right, bdot_zero_left]; rfl
    · rw [bdot_concatVec, hAW₁ i j, bdot_zero_left]; rfl
  have hLGram : ∀ i j, bdot (Lglue i) (Lglue j) = bdot (A i) (A j) := by
    intro i j; dsimp only [Lglue]; rw [bdot_concatVec, bdot_zero_left, Bool.xor_false]
  have hGluePerm : ∀ {σ₁ σ₁Inv : Fin n₁ → Fin n₁} {σ₂ σ₂Inv : Fin n₂ → Fin n₂} {M : Mat k} {N : Mat m},
      IsPerm n₁ σ₁ σ₁Inv → IsPerm n₂ σ₂ σ₂Inv →
      InducesLogicalAction H₁ A σ₁Inv M →
      InducesLogicalAction H₁ W₁ σ₁Inv N →
      InducesLogicalAction H₂ W₂ σ₂Inv N →
      IsPerm (n₁ + n₂) (sumPerm σ₁ σ₂) (sumPerm σ₁Inv σ₂Inv) ∧
      InducesLogicalAction Hglue Lglue (sumPerm σ₁Inv σ₂Inv) M := by
    intro σ₁ σ₁Inv σ₂ σ₂Inv M N hp1 hp2 hA hW1 hW2
    have hIn1 : ∀ v, InSpan H₁ v → InSpan Hglue (concatVec v (vzero n₂)) := by
      intro v ⟨c, hc⟩
      have hmap : ∀ (L : List (Vec n₁)) (c : List Bool),
          concatVec (rowSpan L c) (vzero n₂) = rowSpan (L.map (fun h => concatVec h (vzero n₂))) c := by
        intro L
        induction L with
        | nil => intro c; simp [rowSpan, concatVec_vzero]
        | cons x xs ih =>
          intro c
          cases c with
          | nil => simp [rowSpan, concatVec_vzero]
          | cons b bs =>
            cases b
            · simp only [List.map_cons, rowSpan, Bool.false_eq_true, ↓reduceIte, ih]
            · simp only [List.map_cons, rowSpan, ↓reduceIte, ← ih, ← concatVec_vadd, vadd_zero_left]
      apply inSpan_append_left; apply inSpan_append_left
      exact ⟨c, by rw [← hmap H₁ c, hc]⟩
    have hIn2 : ∀ v, InSpan H₂ v → InSpan Hglue (concatVec (vzero n₁) v) := by
      intro v ⟨c, hc⟩
      have hmap : ∀ (L : List (Vec n₂)) (c : List Bool),
          concatVec (vzero n₁) (rowSpan L c) = rowSpan (L.map (fun h => concatVec (vzero n₁) h)) c := by
        intro L
        induction L with
        | nil => intro c; simp [rowSpan, concatVec_vzero]
        | cons x xs ih =>
          intro c
          cases c with
          | nil => simp [rowSpan, concatVec_vzero]
          | cons b bs =>
            cases b
            · simp only [List.map_cons, rowSpan, Bool.false_eq_true, ↓reduceIte, ih]
            · simp only [List.map_cons, rowSpan, ↓reduceIte, ← ih, ← concatVec_vadd, vadd_zero_left]
      apply inSpan_append_left; apply inSpan_append_right
      exact ⟨c, by rw [← hmap H₂ c, hc]⟩
    refine ⟨isPerm_sumPerm hp1 hp2, ?_, ?_⟩
    · intro h hh
      simp only [Hglue, List.mem_append, List.mem_map] at hh
      rcases hh with (⟨h1, hh1, rfl⟩ | ⟨h2, hh2, rfl⟩) | ⟨i, _, rfl⟩
      · rw [applyPerm_sumPerm_concatVec, applyPerm_vzero]
        exact hIn1 _ (hA.1 h1 hh1)
      · rw [applyPerm_sumPerm_concatVec, applyPerm_vzero]
        exact hIn2 _ (hW2.1 h2 hh2)
      · rw [applyPerm_sumPerm_concatVec]
        have h1 := hIn1 _ (hW1.2 i)
        have h2 := hIn2 _ (hW2.2 i)
        have hWmem : ∀ j : Fin m, concatVec (W₁ j) (W₂ j) ∈ Hglue := fun j => by
          simp only [Hglue, List.mem_append, List.mem_map]
          exact Or.inr ⟨j, List.mem_finRange j, rfl⟩
        have h3 : InSpan Hglue (concatVec (finSpan W₁ (N i)) (finSpan W₂ (N i))) := by
          rw [concatVec_finSpan]
          exact finSpan_inSpan_of_mem _ hWmem (N i)
        have hcomb := inSpan_vadd (inSpan_vadd h1 h2) h3
        have heq : vadd (vadd (concatVec (vadd (applyPerm σ₁Inv (W₁ i)) (finSpan W₁ (N i))) (vzero n₂))
                              (concatVec (vzero n₁) (vadd (applyPerm σ₂Inv (W₂ i)) (finSpan W₂ (N i)))))
                        (concatVec (finSpan W₁ (N i)) (finSpan W₂ (N i))) =
            concatVec (applyPerm σ₁Inv (W₁ i)) (applyPerm σ₂Inv (W₂ i)) := by
          rw [← concatVec_vadd, ← concatVec_vadd, vadd_zero_right, vadd_zero_left,
              vadd_assoc, vadd_self, vadd_zero_right, vadd_assoc, vadd_self, vadd_zero_right]
        rw [heq] at hcomb
        exact hcomb
    · intro i
      dsimp only [Lglue]
      rw [applyPerm_sumPerm_concatVec, applyPerm_vzero]
      have hfin : finSpan (fun j => concatVec (A j) (vzero n₂)) (M i) = concatVec (finSpan A (M i)) (vzero n₂) := by
        rw [← concatVec_finSpan]
        congr 1
        funext q; unfold finSpan vzero
        rw [xorFold_congr (g := fun _ => false) (fun j => by simp)]
        exact xorFold_false
      rw [hfin, ← concatVec_vadd, vadd_zero_left]
      exact hIn1 _ (hA.2 i)
  exact ⟨hSSDg, hLHg, hLGram, hGluePerm⟩

/-! ### Section 6: Fast Bitmask & Kronecker Certificate Verification Helpers -/

theorem vecOfMask_eq_testBit (n m : Nat) (i : Fin n) :
    vecOfMask n m i = m.testBit i.val := by
  unfold vecOfMask
  rw [Nat.testBit_eq_decide_div_mod_eq]
  cases h : (m / 2 ^ i.val) % 2 == 1
  · simp at h; simp [h]
  · simp at h; simp [h]

theorem vecOfMask_xor (n a b : Nat) :
    vecOfMask n (a ^^^ b) = vadd (vecOfMask n a) (vecOfMask n b) := by
  funext i
  rw [vecOfMask_eq_testBit, vadd, vecOfMask_eq_testBit, vecOfMask_eq_testBit, Nat.testBit_xor]

def xorSumMask : List Nat → Nat → Nat
  | [], _ => 0
  | x :: xs, m => if m % 2 == 1 then x ^^^ xorSumMask xs (m / 2) else xorSumMask xs (m / 2)

def boolListOfMask : Nat → Nat → List Bool
  | 0, _ => []
  | k + 1, m => (m % 2 == 1) :: boolListOfMask k (m / 2)

theorem vecOfMask_zero (n : Nat) : vecOfMask n 0 = vzero n := by
  funext i; simp [vecOfMask, vzero]

theorem vecOfMask_xorSumMask (n : Nat) (xs : List Nat) (m : Nat) :
    vecOfMask n (xorSumMask xs m) = rowSpan (xs.map (vecOfMask n)) (boolListOfMask xs.length m) := by
  induction xs generalizing m with
  | nil => simp [xorSumMask, boolListOfMask, rowSpan, vecOfMask_zero]
  | cons x xs ih =>
    simp only [xorSumMask, List.length_cons, boolListOfMask, List.map_cons, rowSpan]
    cases hm : (m % 2 == 1)
    · simp only [Bool.false_eq_true, ↓reduceIte]; exact ih (m / 2)
    · simp only [↓reduceIte, vecOfMask_xor, ih (m / 2)]

theorem inSpan_vecOfMask_of_xorSum {n : Nat} {xs : List Nat} {m target : Nat}
    (h : xorSumMask xs m = target) :
    InSpan (xs.map (vecOfMask n)) (vecOfMask n target) := by
  refine ⟨boolListOfMask xs.length m, ?_⟩
  rw [← vecOfMask_xorSumMask, h]

def xorFinSpan {k : Nat} (Lbits : Fin k → Nat) (c : Vec k) : Nat :=
  let rec go : (t : Nat) → (t ≤ k) → Nat
    | 0, _ => 0
    | t + 1, ht => (if c ⟨t, ht⟩ then Lbits ⟨t, ht⟩ else 0) ^^^ go t (Nat.le_of_lt ht)
  go k (Nat.le_refl k)

theorem vecOfMask_xorFinSpan {n k : Nat} (Lbits : Fin k → Nat) (c : Vec k) :
    vecOfMask n (xorFinSpan Lbits c) = finSpan (fun i => vecOfMask n (Lbits i)) c := by
  have hgo : ∀ (t : Nat) (ht : t ≤ k),
      vecOfMask n (xorFinSpan.go Lbits c t ht) =
      fun q => xorFold.go (fun i : Fin k => c i && vecOfMask n (Lbits i) q) t ht false := by
    intro t
    induction t with
    | zero => intro _; funext q; simp [xorFinSpan.go, vecOfMask, xorFold.go]
    | succ t ih =>
      intro ht
      simp only [xorFinSpan.go]
      rw [vecOfMask_xor, ih (Nat.le_of_lt ht)]
      funext q
      simp only [xorFold.go, Bool.false_xor]
      rw [xorFold_go_acc]
      cases c ⟨t, ht⟩
      · simp [vadd, vecOfMask_zero, vzero]
      · simp [vadd]
  exact hgo k (Nat.le_refl k)

/-- Convert a list of target indices (length `n`, entries `< n`) into `Fin n → Fin n`. -/
def permOfList (n : Nat) (hn : 0 < n) (l : List Nat) : Fin n → Fin n :=
  fun i => ⟨l.getD i.val 0 % n, Nat.mod_lt _ hn⟩

def checkIsPermPair (n : Nat) (p inv : List Nat) : Bool :=
  (p.length == n) && (inv.length == n) &&
  (p.all (· < n)) && (inv.all (· < n)) &&
  ((List.range n).all fun i => p.getD (inv.getD i 0) 0 == i) &&
  ((List.range n).all fun i => inv.getD (p.getD i 0) 0 == i)

private theorem getD_lt_of_all_lt {n : Nat} :
    ∀ (l : List Nat), l.all (· < n) = true → ∀ i : Nat, i < l.length → l.getD i 0 < n := by
  intro l
  induction l with
  | nil => intro _ i hi; exact absurd hi (Nat.not_lt_zero _)
  | cons a as ih =>
    intro hall i hi
    simp only [List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at hall
    cases i with
    | zero => exact hall.1
    | succ k => exact ih hall.2 k (Nat.lt_of_succ_lt_succ hi)

theorem isPerm_of_checkIsPermPair {n : Nat} (hn : 0 < n) {p inv : List Nat}
    (h : checkIsPermPair n p inv = true) :
    IsPerm n (permOfList n hn p) (permOfList n hn inv) := by
  simp only [checkIsPermPair, Bool.and_eq_true, beq_iff_eq] at h
  rcases h with ⟨⟨⟨⟨⟨hpl, hil⟩, hp_lt⟩, hi_lt⟩, h1⟩, h2⟩
  have hp_get : ∀ i : Nat, i < n → p.getD i 0 < n := fun i hi =>
    getD_lt_of_all_lt p hp_lt i (by omega)
  have hi_get : ∀ i : Nat, i < n → inv.getD i 0 < n := fun i hi =>
    getD_lt_of_all_lt inv hi_lt i (by omega)
  refine ⟨fun i => ?_, fun i => ?_⟩
  · unfold permOfList
    have hi1 : inv.getD i.val 0 < n := hi_get i.val i.isLt
    have hmod1 : inv.getD i.val 0 % n = inv.getD i.val 0 := Nat.mod_eq_of_lt hi1
    have h1i : p.getD (inv.getD i.val 0) 0 = i.val :=
      beq_iff_eq.mp (List.all_eq_true.mp h1 i.val (List.mem_range.mpr i.isLt))
    apply Fin.ext
    dsimp only
    rw [hmod1, h1i, Nat.mod_eq_of_lt i.isLt]
  · unfold permOfList
    have hp1 : p.getD i.val 0 < n := hp_get i.val i.isLt
    have hmod1 : p.getD i.val 0 % n = p.getD i.val 0 := Nat.mod_eq_of_lt hp1
    have h2i : inv.getD (p.getD i.val 0) 0 = i.val :=
      beq_iff_eq.mp (List.all_eq_true.mp h2 i.val (List.mem_range.mpr i.isLt))
    apply Fin.ext
    dsimp only
    rw [hmod1, h2i, Nat.mod_eq_of_lt i.isLt]

/-- Fast kernel check that `applyPerm (permOfList n inv) (vecOfMask n x) = vecOfMask n y`. -/
def checkPermBits (invList : List Nat) (x y : Nat) : Bool :=
  let rec go : List Nat → Nat → Bool
    | [], _ => true
    | src :: rest, ry => (x.testBit src == (ry % 2 == 1)) && go rest (ry / 2)
  go invList y

theorem applyPerm_vecOfMask_of_check {n : Nat} (hn : 0 < n) {invList : List Nat} {x y : Nat}
    (hlen : invList.length = n) (hlt : invList.all (· < n) = true)
    (hchk : checkPermBits invList x y = true) :
    applyPerm (permOfList n hn invList) (vecOfMask n x) = vecOfMask n y := by
  have hgo : ∀ (l : List Nat) (ry : Nat), checkPermBits.go x l ry = true →
      ∀ j : Nat, j < l.length → x.testBit (l.getD j 0) = ry.testBit j := by
    intro l
    induction l with
    | nil => intro _ _ j hj; exact absurd hj (Nat.not_lt_zero _)
    | cons src rest ih =>
      intro ry hc j hj
      simp only [checkPermBits.go, Bool.and_eq_true, beq_iff_eq] at hc
      rcases hc with ⟨h0, hrest⟩
      cases j with
      | zero =>
        simp only [List.getD_cons_zero]
        rw [h0, Nat.testBit_zero]
        cases hmod : ry % 2 == 1
        · simp at hmod ⊢; omega
        · simp at hmod ⊢; omega
      | succ k =>
        simp only [List.getD_cons_succ, Nat.testBit_succ]
        exact ih (ry / 2) hrest k (Nat.lt_of_succ_lt_succ hj)
  funext j
  unfold applyPerm permOfList
  rw [vecOfMask_eq_testBit, vecOfMask_eq_testBit]
  have hj_lt : j.val < invList.length := by omega
  have hsrc_lt : invList.getD j.val 0 < n := getD_lt_of_all_lt invList hlt j.val hj_lt
  dsimp only
  rw [Nat.mod_eq_of_lt hsrc_lt]
  exact hgo invList y hchk j.val hj_lt

/-- Check that `xGmp` is the exact base-`B` binary encoding of bitmask `xBits` on `0..n-1`. -/
def isGMPofBits (n B xBits xGmp : Nat) : Bool :=
  let rec go : Nat → Nat → Nat → Bool
    | 0, _, g => g == 0
    | k + 1, b, g => (b % 2 == g % B) && go k (b / 2) (g / B)
  go n xBits xGmp

theorem isGMPofBits_spec (B : Nat) :
    ∀ n xBits xGmp, isGMPofBits.go B n xBits xGmp = true →
      digitsBound.go B 2 n xGmp = true ∧ vecOfGMP n B xGmp = vecOfMask n xBits := by
  intro n
  induction n with
  | zero =>
    intro xBits xGmp h
    simp only [isGMPofBits.go, beq_iff_eq] at h
    refine ⟨by simp [digitsBound.go, h], funext fun i => absurd i.isLt (Nat.not_lt_zero _)⟩
  | succ k ih =>
    intro xBits xGmp h
    simp only [isGMPofBits.go, Bool.and_eq_true, beq_iff_eq] at h
    rcases h with ⟨h0, hrest⟩
    obtain ⟨hdb, hvec⟩ := ih (xBits / 2) (xGmp / B) hrest
    have hlt2 : xGmp % B < 2 := by rw [← h0]; exact Nat.mod_lt xBits (by decide)
    refine ⟨by simp [digitsBound.go, hlt2, hdb], ?_⟩
    funext i
    cases hi : i.val with
    | zero =>
      simp only [vecOfGMP, vecOfMask, digit, hi, Nat.pow_zero, Nat.div_one]
      rw [← h0, Nat.mod_mod_of_dvd _ (Nat.dvd_refl 2)]
    | succ j =>
      have hj : j < k := by omega
      have hprev := congrFun hvec ⟨j, hj⟩
      simp only [vecOfGMP, vecOfMask, digit, hi, Nat.pow_succ', ← Nat.div_div_eq_div_mul] at hprev ⊢
      exact hprev

/-- Verify `vecOfMask n xBits` has all `n` bits equal to `true` (`allOnes n`). -/
theorem vecOfMask_allOnes (n : Nat) : vecOfMask n (2 ^ n - 1) = allOnes n := by
  funext i
  rw [vecOfMask_eq_testBit, allOnes]
  rw [Nat.testBit_two_pow_sub_one]
  simp [i.isLt]

/-- Fast zero-division construction of base-`B` forward and reversed binary encodings from bitmask `b`. -/
def gmpOfBits (B : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | k + 1, b => b % 2 + B * gmpOfBits B k (b / 2)

def gmpOfBitsRev (B : Nat) : Nat → Nat → Nat → Nat
  | 0, _, acc => acc
  | k + 1, b, acc => gmpOfBitsRev B k (b / 2) (acc * B + b % 2)

theorem isGMPofBits_of_gmpOfBits (B : Nat) (hB : 2 ≤ B) :
    ∀ n b, isGMPofBits.go B n b (gmpOfBits B n b) = true := by
  intro n
  induction n with
  | zero => intro _; rfl
  | succ k ih =>
    intro b
    have hlt : b % 2 < B := by omega
    have hBpos : 0 < B := by omega
    have hmod : (b % 2 + B * gmpOfBits B k (b / 2)) % B = b % 2 := by
      rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hlt]
    have hdiv : (b % 2 + B * gmpOfBits B k (b / 2)) / B = gmpOfBits B k (b / 2) := by
      rw [Nat.add_mul_div_left _ _ hBpos, Nat.div_eq_of_lt hlt, Nat.zero_add]
    simp only [isGMPofBits.go, gmpOfBits, hmod, hdiv, beq_self_eq_true, Bool.true_and]
    exact ih (b / 2)

private theorem gmpOfBitsRev_eq (B : Nat) :
    ∀ n b acc, gmpOfBitsRev B n b acc = acc * B ^ n + gmpOfBitsRev B n b 0 := by
  intro n
  induction n with
  | zero => intro _ acc; simp [gmpOfBitsRev]
  | succ k ih =>
    intro b acc
    simp only [gmpOfBitsRev]
    rw [ih (b / 2) (acc * B + b % 2), ih (b / 2) (0 * B + b % 2)]
    simp only [Nat.zero_mul, Nat.zero_add, Nat.add_mul, Nat.mul_assoc, ← Nat.pow_succ']
    have hpow : B ^ k.succ = B ^ (k + 1) := rfl
    rw [hpow]; omega

private theorem gmpOfBitsRev_lt (B : Nat) (hB : 2 ≤ B) :
    ∀ n b, gmpOfBitsRev B n b 0 < B ^ n := by
  intro n
  induction n with
  | zero => intro _; simp [gmpOfBitsRev]
  | succ k ih =>
    intro b
    simp only [gmpOfBitsRev, Nat.zero_mul, Nat.zero_add]
    rw [gmpOfBitsRev_eq B k (b / 2) (b % 2)]
    have h1 := ih (b / 2)
    have h2 : b % 2 + 1 ≤ B := by omega
    have h3 : (b % 2 + 1) * B ^ k ≤ B * B ^ k := Nat.mul_le_mul_right (B ^ k) h2
    rw [Nat.add_mul, Nat.one_mul, ← Nat.pow_succ'] at h3
    have hpow : B ^ k.succ = B ^ (k + 1) := rfl
    rw [hpow] at h3; omega

private theorem digitsBound_add_top (B : Nat) (hB : 2 ≤ B) :
    ∀ n y d, d < 2 → digitsBound.go B 2 n y = true →
      digitsBound.go B 2 (n + 1) (d * B ^ n + y) = true := by
  intro n
  induction n with
  | zero =>
    intro y d hd hy
    simp only [digitsBound.go, beq_iff_eq] at hy
    subst hy
    have hltB : d < B := by omega
    simp only [Nat.pow_zero, Nat.mul_one, Nat.add_zero, digitsBound.go,
      Nat.mod_eq_of_lt hltB, Nat.div_eq_of_lt hltB, beq_self_eq_true, Bool.and_true, decide_eq_true_eq]
    exact hd
  | succ k ih =>
    intro y d hd hy
    simp only [digitsBound.go, Bool.and_eq_true, decide_eq_true_eq] at hy
    have hBpos : 0 < B := by omega
    have hmul : d * B ^ (k + 1) = B * (d * B ^ k) := by
      rw [Nat.pow_succ', ← Nat.mul_assoc, Nat.mul_comm d B, Nat.mul_assoc]
    have hmod : (d * B ^ (k + 1) + y) % B = y % B := by
      rw [hmul, Nat.mul_add_mod_self_left]
    have hdiv : (d * B ^ (k + 1) + y) / B = d * B ^ k + y / B := by
      rw [hmul, Nat.mul_add_div hBpos]
    change ((d * B ^ (k + 1) + y) % B < 2 && digitsBound.go B 2 (k + 1) ((d * B ^ (k + 1) + y) / B)) = true
    rw [hmod, hdiv, Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨hy.1, ih (y / B) d hd hy.2⟩

theorem isRevNat_of_gmpOfBitsRev (B : Nat) (hB : 2 ≤ B) :
    ∀ n b, digitsBound.go B 2 n (gmpOfBitsRev B n b 0) = true ∧
      isRevNat.go B n (gmpOfBits B n b) (gmpOfBitsRev B n b 0) = true := by
  intro n
  induction n with
  | zero => intro _; simp [digitsBound.go, isRevNat.go, gmpOfBits, gmpOfBitsRev]
  | succ k ih =>
    intro b
    obtain ⟨hdb_low, hrev_low⟩ := ih (b / 2)
    have hlt_low : gmpOfBitsRev B k (b / 2) 0 < B ^ k := gmpOfBitsRev_lt B hB k (b / 2)
    have hBpos : 0 < B := by omega
    have hBk_pos : 0 < B ^ k := Nat.pow_pos hBpos
    have hy_eq : gmpOfBitsRev B (k + 1) b 0 = (b % 2) * B ^ k + gmpOfBitsRev B k (b / 2) 0 := by
      simp only [gmpOfBitsRev, Nat.zero_mul, Nat.zero_add]
      exact gmpOfBitsRev_eq B k (b / 2) (b % 2)
    have hdb : digitsBound.go B 2 (k + 1) (gmpOfBitsRev B (k + 1) b 0) = true := by
      rw [hy_eq]
      exact digitsBound_add_top B hB k (gmpOfBitsRev B k (b / 2) 0) (b % 2) (by omega) hdb_low
    have hdiv_y : gmpOfBitsRev B (k + 1) b 0 / B ^ k = b % 2 := by
      rw [hy_eq, Nat.add_comm, Nat.add_mul_div_right _ _ hBk_pos, Nat.div_eq_of_lt hlt_low, Nat.zero_add]
    have hmod_y : gmpOfBitsRev B (k + 1) b 0 % B ^ k = gmpOfBitsRev B k (b / 2) 0 := by
      rw [hy_eq, Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hlt_low]
    have hlt2 : b % 2 < B := by omega
    have hmod_x : gmpOfBits B (k + 1) b % B = b % 2 := by
      simp only [gmpOfBits]; rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hlt2]
    have hdiv_x : gmpOfBits B (k + 1) b / B = gmpOfBits B k (b / 2) := by
      simp only [gmpOfBits]; rw [Nat.add_mul_div_left _ _ hBpos, Nat.div_eq_of_lt hlt2, Nat.zero_add]
    refine ⟨hdb, ?_⟩
    simp only [isRevNat.go, hmod_x, hdiv_x, hdiv_y, hmod_y, Nat.mod_eq_of_lt hlt2,
      beq_self_eq_true, Bool.true_and]
    exact hrev_low

theorem bdot_allOnes_eq_self {n : Nat} (u : Vec n) : bdot u (allOnes n) = bdot u u := by
  unfold bdot allOnes
  exact xorFold_congr fun i => by cases u i <;> rfl

/-- Construct a `k × k` binary matrix from a list of `k` row bitmasks. -/
def matOfMasks (k : Nat) (rows : List Nat) : Mat k :=
  fun i => vecOfMask k (rows.getD i.val 0)

/-- Memoized bitmask vector-matrix multiplication `v * M` (avoids closure blowup on long words). -/
def maskVmul (k : Nat) (v : Nat) (rows : List Nat) : Nat :=
  let rec go : (t : Nat) → (t ≤ k) → Nat
    | 0, _ => 0
    | t + 1, ht => (if v.testBit t then rows.getD t 0 else 0) ^^^ go t (Nat.le_of_lt ht)
  go k (Nat.le_refl k)

theorem vecOfMask_maskVmul (k v : Nat) (rows : List Nat) :
    vecOfMask k (maskVmul k v rows) = vmul (vecOfMask k v) (matOfMasks k rows) := by
  have hgo : ∀ (t : Nat) (ht : t ≤ k),
      vecOfMask k (maskVmul.go k v rows t ht) =
      fun j => xorFold.go (fun i : Fin k => vecOfMask k v i && matOfMasks k rows i j) t ht false := by
    intro t
    induction t with
    | zero => intro _; funext j; simp [maskVmul.go, vecOfMask, xorFold.go]
    | succ t ih =>
      intro ht
      simp only [maskVmul.go]
      rw [vecOfMask_xor, ih (Nat.le_of_lt ht)]
      funext j
      simp only [xorFold.go, Bool.false_xor]
      rw [xorFold_go_acc, vecOfMask_eq_testBit]
      cases v.testBit t
      · simp [vadd, vecOfMask_zero, vzero]
      · simp [vadd, matOfMasks]
  exact hgo k (Nat.le_refl k)

def idMasks (k : Nat) : List Nat := (List.range k).map (fun i => 2 ^ i)

theorem matOfMasks_idMasks (k : Nat) : matOfMasks k (idMasks k) = mId k := by
  funext i j
  unfold matOfMasks idMasks mId
  have hget : ((List.range k).map (fun r => 2 ^ r)).getD i.val 0 = 2 ^ i.val := by
    have hgo : ∀ (n m : Nat), m < n → ((List.range n).map (fun r => 2 ^ r)).getD m 0 = 2 ^ m := by
      intro n m hm
      have hlen : ((List.range n).map (fun r => 2 ^ r)).length = n := by simp
      have h1 : ∀ (l : List Nat) (idx : Nat) (hidx : idx < l.length), l.getD idx 0 = l[idx] := by
        intro l
        induction l with
        | nil => intro _ h; exact absurd h (Nat.not_lt_zero _)
        | cons a as ih =>
          intro idx hidx
          cases idx with
          | zero => rfl
          | succ p => exact ih p (Nat.lt_of_succ_lt_succ hidx)
      rw [h1 _ m (by omega)]
      simp
    exact hgo k i.val i.isLt
  rw [hget, vecOfMask_pow2 i]
  unfold eVec
  by_cases h : i = j <;> simp [h, eq_comm]

def applyWordMask (k : Nat) (genMasks : List (List Nat)) : List Nat → Nat → Nat
  | [], v => v
  | idx :: rest, v => applyWordMask k genMasks rest (maskVmul k v (genMasks.getD idx (idMasks k)))

private theorem getD_mem_or_default {α : Type} (l : List α) (d : α) (i : Nat) :
    l.getD i d ∈ l ∨ l.getD i d = d := by
  induction l generalizing i with
  | nil => exact Or.inr rfl
  | cons a as ih =>
    cases i with
    | zero => exact Or.inl (List.Mem.head _)
    | succ k =>
      rcases ih k with hmem | hdef
      · exact Or.inl (List.Mem.tail _ hmem)
      · exact Or.inr hdef

theorem inSubgroup_orthTv_of_wordMask {k : Nat} {genMasks : List (List Nat)}
    (horth : ∀ g ∈ genMasks.map (matOfMasks k), IsOrth k g ∧ mT g = g)
    {v : Nat} (hv : InSubgroup (genMasks.map (matOfMasks k)) (orthTv k (vecOfMask k v))) (w : List Nat) :
    InSubgroup (genMasks.map (matOfMasks k)) (orthTv k (vecOfMask k (applyWordMask k genMasks w v))) := by
  induction w generalizing v with
  | nil => exact hv
  | cons idx rest ih =>
    simp only [applyWordMask]
    apply ih
    rw [vecOfMask_maskVmul]
    rcases getD_mem_or_default genMasks (idMasks k) idx with hmem | hdef
    · have hgmem : matOfMasks k (genMasks.getD idx (idMasks k)) ∈ genMasks.map (matOfMasks k) :=
        List.mem_map.mpr ⟨_, hmem, rfl⟩
      obtain ⟨hgO, hgT⟩ := horth _ hgmem
      rw [← orthTv_conj (vecOfMask k v) hgO, hgT]
      exact InSubgroup.mul (InSubgroup.mul (InSubgroup.gen hgmem) hv) (InSubgroup.gen hgmem)
    · rw [hdef, matOfMasks_idMasks, vmul_id]
      exact hv

theorem inSubgroup_sympTv_of_wordMask {genMasks : List (List Nat)}
    (hsp : ∀ g ∈ genMasks.map (matOfMasks 6), IsSp6 g ∧ InSubgroup (genMasks.map (matOfMasks 6)) (sp6Inv g))
    {v : Nat} (hv : InSubgroup (genMasks.map (matOfMasks 6)) (sympTv (vecOfMask 6 v))) (w : List Nat) :
    InSubgroup (genMasks.map (matOfMasks 6)) (sympTv (vecOfMask 6 (applyWordMask 6 genMasks w v))) := by
  induction w generalizing v with
  | nil => exact hv
  | cons idx rest ih =>
    simp only [applyWordMask]
    apply ih
    rw [vecOfMask_maskVmul]
    rcases getD_mem_or_default genMasks (idMasks 6) idx with hmem | hdef
    · have hgmem : matOfMasks 6 (genMasks.getD idx (idMasks 6)) ∈ genMasks.map (matOfMasks 6) :=
        List.mem_map.mpr ⟨_, hmem, rfl⟩
      obtain ⟨hgS, hgInv⟩ := hsp _ hgmem
      rw [← sympTv_conj (vecOfMask 6 v) hgS]
      exact InSubgroup.mul (InSubgroup.mul hgInv hv) (InSubgroup.gen hgmem)
    · rw [hdef, matOfMasks_idMasks, vmul_id]
      exact hv

end CSSPermGroups

namespace CSSPermGroups

/-! ### Section 6b: Generic Kronecker & Permutation Action Drivers -/

/-- Generic Kronecker verification of `IsSSDCode` from triple list `(bits, gmp, gmpRev)`. -/
theorem isSSDCode_of_triples {n B : Nat} (hn : 0 < n) (hnB : n < B) (hB2 : 2 ≤ B) (hBeven : B % 2 = 0)
    (Hbits : List Nat) (triples : List (Nat × Nat × Nat))
    (hmap : triples.map Prod.fst = Hbits)
    (hvalid : triples.all (fun t =>
      (gmpOfBits B n t.1 == t.2.1) && (gmpOfBitsRev B n t.1 0 == t.2.2)) = true)
    (horth : ∀ a ∈ triples, ∀ b ∈ triples, ((a.2.1 * b.2.2) / B ^ (n - 1)) % 2 = 0) :
    IsSSDCode (Hbits.map (vecOfMask n)) := by
  have hvalid_mem : ∀ t ∈ triples,
      digitsBound n B 2 t.2.1 = true ∧ vecOfGMP n B t.2.1 = vecOfMask n t.1 ∧
      isRevNat n B t.2.1 t.2.2 = true ∧ digitsBound n B 2 t.2.2 = true := by
    intro t ht
    have hv := List.all_eq_true.mp hvalid t ht
    simp only [Bool.and_eq_true, beq_iff_eq] at hv
    obtain ⟨h1, h2⟩ := hv
    rw [← h1, ← h2]
    obtain ⟨hdb, hvec⟩ := isGMPofBits_spec B n t.1 (gmpOfBits B n t.1) (isGMPofBits_of_gmpOfBits B hB2 n t.1)
    obtain ⟨hdbr, hrev⟩ := isRevNat_of_gmpOfBitsRev B hB2 n t.1
    exact ⟨hdb, hvec, hrev, hdbr⟩
  intro u hu v hv
  rw [← hmap, List.map_map] at hu hv
  rcases List.mem_map.mp hu with ⟨a, ha, rfl⟩
  rcases List.mem_map.mp hv with ⟨b, hb, rfl⟩
  obtain ⟨hdbA, hvecA, _, _⟩ := hvalid_mem a ha
  obtain ⟨hdbB, hvecB, hrevB, hdbBR⟩ := hvalid_mem b hb
  dsimp only [Function.comp]
  rw [← hvecA, ← hvecB, ← bdot_vecOfGMP_eq hn hnB hBeven hdbA hdbB hdbBR hrevB]
  rw [horth a ha b hb]
  rfl

/-- Generic verification of `InducesLogicalAction` for a permutation `(p, inv)` on `(Hbits, Lbits)`. -/
theorem inducesLogicalAction_of_cert {n k : Nat} (hn : 0 < n)
    (Hbits : List Nat) (Lbits : Fin k → Nat)
    (invList : List Nat) (M : Mat k)
    (Rcert : List (Nat × Nat × Nat)) (Scert : Fin k → Nat × Nat)
    (hinvLen : invList.length = n) (hinvLt : invList.all (· < n) = true)
    (hRmap : Rcert.map Prod.fst = Hbits)
    (hRchk : ∀ t ∈ Rcert, checkPermBits invList t.1 t.2.1 = true ∧ xorSumMask Hbits t.2.2 = t.2.1)
    (hSchk : ∀ i : Fin k,
      checkPermBits invList (Lbits i) (Scert i).1 = true ∧
      xorSumMask Hbits (Scert i).2 = (Scert i).1 ^^^ xorFinSpan Lbits (M i)) :
    InducesLogicalAction (Hbits.map (vecOfMask n)) (fun i => vecOfMask n (Lbits i))
      (permOfList n hn invList) M := by
  refine ⟨fun h hh => ?_, fun i => ?_⟩
  · rw [← hRmap, List.map_map] at hh
    rcases List.mem_map.mp hh with ⟨t, ht, rfl⟩
    obtain ⟨hp, hs⟩ := hRchk t ht
    dsimp only [Function.comp]
    rw [applyPerm_vecOfMask_of_check hn hinvLen hinvLt hp]
    exact inSpan_vecOfMask_of_xorSum hs
  · obtain ⟨hp, hs⟩ := hSchk i
    rw [applyPerm_vecOfMask_of_check hn hinvLen hinvLt hp, ← vecOfMask_xorFinSpan, ← vecOfMask_xor]
    exact inSpan_vecOfMask_of_xorSum hs

/-! ## Section 7: Full Kernel-Verified `[[66, 6]]` SSD CSS Code Attaining `O(6, 𝔽₂)` (Order 23,040) -/

def H66_bits : List Nat :=
[
  38265963432596558933, 19816683610044454805, 10380515872283301829,
  5764611852364421113, 3458764514087928828, 648518346341373993,
  432345564227589162, 37154696925878409, 20266198323238026,
  9288674231536803, 5066549580873888, 141837000067233,
  72567767516322, 35459250068619, 18141941928072,
  8864812522539, 4535485485096, 34426936491,
  17314173096, 8606779521, 4328588418,
  2151696417, 1082147874, 537925641,
  270537738, 612777, 349866,
  199875, 52275, 15375
]

def L66_bits : Fin 6 → Nat
  | ⟨0, _⟩ => 577869570385139071
  | ⟨1, _⟩ => 289920944104800874
  | ⟨2, _⟩ => 38336330596130838208
  | ⟨3, _⟩ => 10666214485566440010
  | ⟨4, _⟩ => 6054528467139039842
  | ⟨5, _⟩ => 69465211220515620456

def H66 : List (Vec 66) := H66_bits.map (vecOfMask 66)
def L66 : Fin 6 → Vec 66 := fun i => vecOfMask 66 (L66_bits i)

private def H66_triples : List (Nat × Nat × Nat) := [
  (38265963432596558933, 93035356712545368539690158300998768326734063839254606096186817371575566600472030978135906463347396319009320021049214839609732221196320769, 93041035483976106975327818226883523960472918967712643761813598572437480461254307060182199420726823814163535933980656881317779522891808769),
  (19816683610044454805, 726838727003293439926034698926349200300875615513613575330554644195984022320659716158615742156515955806933568771416472948641056509935617, 93041035483955119749530580463598082155745898754341044801074217610733732084242734247071915768844878295288662246113918904388071770367721600),
  (10380515872283301829, 5678430241244676997274853852049516531571035811758768640934888535245311077484302570576723623020589756954425593590159176074187283382273, 93041035137392561775430010971169184686912817926246699830327192436049395207213461664798132413358720934183694981418837385332823213261996032),
  (5764611852364421113, 44365422791181202611515933991391041485162130602214070601114525355922468506621627127204795129039999540672297698181019472195993206785, 93035401421865505292902063342155824060415195461771498004714528203557033529591868728778079497627997994461228358238228518232590612015611904),
  (3458764514087928828, 349291397013266715708608818119587693108691780003398767770499869042271630387423100815385679923120693219765668933967632639427887104, 5723139561382731342223702532370219338730323174757768239307763255016939885537865679368633627153679930491207099861777717031740452634624),
  (648518346341373993, 21153801088201541443447968200482938911274083955270252256263108443544096806466736569691971256123367297805308729933816964055041, 93035401075260473171516679392054167795702451061251075353644247661730961683356647081121116812260498270745147747595923415238737883408891904),
  (432345564227589162, 166555117136605604032806786594194265894266023637484916577577528496871771620086257053612125286885822121666517397434957561984, 726883089718398071830744146323562227476864474160404181539447473404601963686820713418903475752840221835332688199656063003813238083158016),
  (37154696925878409, 78804012395082457040548151711898048505461565481727458325064867932229032382381344104109314195868606305102723394043905, 93035401072552953187344018692603310767938437343821386258332870276978126034661937455022862446068261144282367820355210855518190725624758272),
  (20266198323238026, 615656640386486584421013487749818564371499348061341217726675922852710844205772060321700221073772939531921932681344, 726883087010878087658083446872705199712850756730715086228070088651766314992111087320649109560603095372512513052536201286355562117726208),
  (9288674231536803, 4809815209660794497103769025384402374600925627546841938785697505629213402244960276776186944959316663539754598529, 93762195436841139393099246710042561375115890416682853964617448164240428001988717971358009246711939164879590397817611035155746258759450624),
  (5066549580873888, 37576699242339269068665374008167636985565145755697095808512934744428152112173897150477931905862689276186066944, 2707850512157055823750368821333904947816972216729348620470927919420302583386430921690765141743171531611885830274835238317195264),
  (141837000067233, 1093625362391507904855143339287881602138491538965512860619724355349690365183433700929937477185044481, 93035356712545532502471118889761767882337690975795248676725798486518857820539423461271217238107240289325675420622837304206598259725041664),
  (72567767516322, 8543948143932301947784980145755899582484228509476839155186840295201724662755207226662687264997504, 726838727003457402785183644031162314112104388704577504620998298192498100869597093521487560366690728704371899741513129731161785112723456),
  (35459250068619, 66749594872528558645943807329582617318023165220063040809309353052678820865148103291321454690433, 93762239796848560077972146512884104260716636784708991546224519954699696216111232749795261863661508407114504374556686375987341051918548992),
  (18141941928072, 521481209956805538805235604599359105376234650236623483592951987341379274831242314024195457024, 44362715271197029955626591911706934651315843109798336420410930196133542816583315948778945806503610554235757221499942548882468110336),
  (8864812522539, 4074071952668979409542468709080970295289499830326113330646322818176160232115930928328474753, 93762239799556080062144807212334961288480650502138680641535897339452531864818797095609871251557555037562826199464712550372693830923190272),
  (4535485485096, 31828687131152681811842993444785101646498696913856413793515135965470738652049916404170752, 44365422791181202616326042768734698665033272798893647797795683031782237626636911990091391578269488349364115943123969195572899872768),
  (34426936491, 56539106072908298552795502187236947939918065422411723388485705397771960449, 93762239799556245326137004774484717185265596117332322217421983677825086368372538774279835084565292877818508686583254676772231326327635968),
  (17314173096, 441711766194596867033541298520825108435741488967734450125110029943046144, 44365422956445194813888192524631483610648466440454475354512921089912338642707691579072723150074327801579558990365661322818552332288),
  (8606779521, 3450873173395281894091522350295223878477994661946505087158455772381185, 93035356709837847254306260628161154957788731643172166682323640377228080687552657917540829003604165736820379352753947417443256411019542528),
  (4328588418, 26959946667150687685152667146046459564278601405710781280864872431744, 726838724295772154620325382430549389563145056081248791269527521313138109447393094191394792343999559286917230523305886219966753626128384),
  (2151696417, 210624583337114373418672018450636223051635567485074946927928279041, 93035356712545367238478921327612011985552745364675679068685785041638414828189979387077999637223519300022957848608666670608983338208198656),
  (1082147874, 1645504557321208965158243844363187229265052535848590301160538240, 726838727003292138792986081881406417327158773542764631042239081970502502296495695308974355622681881279665310825700856167940198500401152),
  (537925641, 12855504354071922205729493313637464786017535183588760720769025, 93035401072552787923351821130453554871153558478222617226063966740552975030064936284081660856712298811069033932328910537878958397150199808),
  (270537738, 100433627766187070627334219016307814287377573753100808749184, 726883087010712823665885884722949302927905663018283467148448892228714941993512405732539113553845410464212985264888483764861018585432064),
  (612777, 10889040934083821509641587225160883109889, 93035401075260639726633815997658218520455526626094337719535709781026442442507532648178442709510147759636692636676736630989991711925600256),
  (349866, 85075784344025144753458922533823709312, 726883089718563345909855294750304803698869717382316838535097458061613128720965018996502745218275449199940719158657373412398476818382848),
  (199875, 669806294751145060400073920527466625, 93762195434154607935935676403608409880408026143446795418292084696173422361982836429100824497086162895085639375612296311427060975271936000),
  (52275, 40881732009656717270849364689025, 93762195783424685894208906595196871994832397802555457646780836529632126008442753249540861437798862842470932776779006729495612837435801600),
  (15375, 2495375188003667162653802625, 93767918224381954242812365580560154723737660638877409206490875917032669607719939339106098074674800803118017492162496364649322530209792000)
]

private def L66_triples : Fin 6 → Nat × Nat × Nat
  | ⟨0, _⟩ => (577869570385139071, 21153791001287955168754928457085130898884873377772183599332744878650335093617916918009158109044944336646442016961244438741121, 93767918573694506338204692594159796795869760823271759264505320051446137573263827054931651136323707678019919396291732113753652599820648448)
  | ⟨1, _⟩ => (289920944104800874, 165263992197562152049395400935686705254339450287888047999318634381709709909682086505582249423433122897018734919242611687552, 726883089739551872840136865265443893595676215397890177678699016507902157297229168775410803975454194569144157332027573593059386890125312)
  | ⟨2, _⟩ => (38336330596130838208, 93035356712545532502470503233123674894369260033819111636902729257359749662593282016366295445948216979993292619251230277073742496991805440, 21319065159207926094770167067233259116596610390354505683849081350268492358220631869085948531884442437708251656845462379429889)
  | ⟨3, _⟩ => (10666214485566440010, 5678430241409940989472415708219532527803688972769593217932904419019528516733751889826822170181866066441013971329634761870997117206656, 726883087031866624675278604251966614740175189746929670855670270739941010466803031709890902917005316747396406029256343936659833514639360)
  | ⟨4, _⟩ => (6054528467139039842, 44365422956445194809078086040786442420848835605933937186489911210618019272720623809594176978254443746798137348818760398248605646976, 726838727024445939802388420453707125066871950060946389175728354232472487595399487297351862349039963053986812728200883142213967068266496)
  | ⟨5, _⟩ => (69465211220515620456, 93767918224382119506725138626580705651784564021492859801173675452204856063642024630074509731336204483676981735790659489724758572776030208, 44365443944982369617069770228317666592934910859345007368295868193762519727832257711196804685050231210168235531226941138041244237953)

private theorem H66_triples_map : H66_triples.map Prod.fst = H66_bits := by decide +kernel

private theorem H66_triples_valid :
    H66_triples.all (fun t =>
      (gmpOfBits 128 66 t.1 == t.2.1) && (gmpOfBitsRev 128 66 t.1 0 == t.2.2)) = true := by
  decide +kernel

private theorem H66_triples_orth :
    H66_triples.all (fun a => H66_triples.all (fun b => ((a.2.1 * b.2.2) / 128 ^ 65) % 2 == 0)) = true := by
  decide +kernel

theorem H66_isSSD : IsSSDCode H66 := by
  apply isSSDCode_of_triples (n := 66) (B := 128) (by decide) (by decide) (by decide) (by decide)
    H66_bits H66_triples H66_triples_map H66_triples_valid
  intro a ha b hb
  have h1 := List.all_eq_true.mp H66_triples_orth a ha
  exact beq_iff_eq.mp (List.all_eq_true.mp h1 b hb)

private theorem L66_triples_valid :
    ∀ i : Fin 6, (L66_triples i).1 = L66_bits i ∧
      gmpOfBits 128 66 (L66_triples i).1 = (L66_triples i).2.1 ∧
      gmpOfBitsRev 128 66 (L66_triples i).1 0 = (L66_triples i).2.2 := by
  decide +kernel

private theorem L66_H66_orth_chk :
    (List.finRange 6).all (fun i =>
      H66_triples.all (fun h => (((L66_triples i).2.1 * h.2.2) / 128 ^ 65) % 2 == 0)) = true := by
  decide +kernel

theorem L66_orth_H66 : ∀ i : Fin 6, ∀ h ∈ H66, bdot (L66 i) h = false := by
  intro i h hh
  have hh' : h ∈ (H66_triples.map Prod.fst).map (vecOfMask 66) := by rwa [H66_triples_map]
  rw [List.map_map] at hh'
  rcases List.mem_map.mp hh' with ⟨t, ht, rfl⟩
  obtain ⟨hL1, hLg, _⟩ := L66_triples_valid i
  obtain ⟨hdbL, hvecL⟩ := isGMPofBits_spec 128 66 (L66_triples i).1 (gmpOfBits 128 66 (L66_triples i).1)
    (isGMPofBits_of_gmpOfBits 128 (by decide) 66 _)
  have htv := List.all_eq_true.mp H66_triples_valid t ht
  simp only [Bool.and_eq_true, beq_iff_eq] at htv
  obtain ⟨hdbT, hvecT⟩ := isGMPofBits_spec 128 66 t.1 (gmpOfBits 128 66 t.1)
    (isGMPofBits_of_gmpOfBits 128 (by decide) 66 _)
  obtain ⟨hdbTR, hrevT⟩ := isRevNat_of_gmpOfBitsRev 128 (by decide) 66 t.1
  dsimp only [L66, Function.comp]
  rw [← hL1, ← hvecL, ← hvecT,
      ← bdot_vecOfGMP_eq (by decide) (by decide) (by decide) hdbL hdbT hdbTR hrevT,
      hLg, htv.2]
  have hchk := List.all_eq_true.mp (List.all_eq_true.mp L66_H66_orth_chk i (List.mem_finRange i)) t ht
  rw [beq_iff_eq.mp hchk]; rfl

private theorem L66_gram_chk :
    ∀ i j : Fin 6, ((((L66_triples i).2.1 * (L66_triples j).2.2) / 128 ^ 65) % 2 == 1) = mId 6 i j := by
  decide +kernel

theorem L66_gram : ∀ i j : Fin 6, bdot (L66 i) (L66 j) = mId 6 i j := by
  intro i j
  obtain ⟨hLi1, hLig, _⟩ := L66_triples_valid i
  obtain ⟨hLj1, _, hLjgr⟩ := L66_triples_valid j
  obtain ⟨hdbI, hvecI⟩ := isGMPofBits_spec 128 66 (L66_triples i).1 (gmpOfBits 128 66 (L66_triples i).1)
    (isGMPofBits_of_gmpOfBits 128 (by decide) 66 _)
  obtain ⟨hdbJ, hvecJ⟩ := isGMPofBits_spec 128 66 (L66_triples j).1 (gmpOfBits 128 66 (L66_triples j).1)
    (isGMPofBits_of_gmpOfBits 128 (by decide) 66 _)
  obtain ⟨hdbJR, hrevJ⟩ := isRevNat_of_gmpOfBitsRev 128 (by decide) 66 (L66_triples j).1
  dsimp only [L66]
  rw [← hLi1, ← hLj1, ← hvecI, ← hvecJ,
      ← bdot_vecOfGMP_eq (by decide) (by decide) (by decide) hdbI hdbJ hdbJR hrevJ,
      hLig, hLjgr]
  exact L66_gram_chk i j

theorem H66_no_allOnes : ¬ InSpan H66 (allOnes 66) := by
  apply not_inSpan_allOnes_of_odd_orth (L66 ⟨0, by decide⟩) (L66_orth_H66 ⟨0, by decide⟩)
  rw [bdot_allOnes_eq_self, L66_gram]; rfl

private def perm66_0 : List Nat := [
  0, 10, 20, 21, 22, 23, 24, 25, 26, 27, 1, 11, 28, 29, 30, 31,
  32, 33, 34, 35, 2, 3, 4, 5, 6, 7, 8, 9, 12, 13, 14, 15,
  16, 17, 18, 19, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47,
  48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 61, 60, 62, 63,
  64, 65
]
def mat66_0_masks : List Nat := [1, 32, 4, 8, 16, 2]
def mat66_0 : Mat 6 := matOfMasks 6 mat66_0_masks
private def R66_0 : List (Nat × Nat × Nat) := [
  (38265963432596558933, 39418884942661157635, 22020113),
  (19816683610044454805, 20969605120478150851, 22020114),
  (10380515872283301829, 11533437377398702131, 16777236),
  (5764611852364421113, 6917533357502889999, 16777240),
  (3458764514087928828, 3458764514087928828, 16),
  (648518346341373993, 648518347694016513, 20971552),
  (432345564227589162, 432345565580231682, 20971584),
  (37154696925878409, 37154701524862977, 17825920),
  (20266198323238026, 20266202922222594, 17826048),
  (9288674231536803, 9288679642106883, 5243392),
  (5066549580873888, 5066554991443968, 5243904),
  (141837000067233, 141842410637313, 5244928),
  (72567767516322, 72573178086402, 5246976),
  (35459250068619, 35463849053187, 17833984),
  (18141941928072, 18146540912640, 17842176),
  (8864812522539, 8866165165059, 21004288),
  (4535485485096, 4536838127616, 21037056),
  (34426936491, 5681712387, 55574528),
  (17314173096, 5681447424, 89128960),
  (8606779521, 4328654913, 135266304),
  (4328588418, 4328588418, 1048576),
  (2151696417, 1082165265, 272629760),
  (1082147874, 1082147874, 4194304),
  (537925641, 270542853, 553648128),
  (270537738, 270537738, 16777216),
  (612777, 40108034049, 22151168),
  (349866, 22995272706, 22282240),
  (199875, 12935236611, 1572864),
  (52275, 3233811459, 6291456),
  (15375, 808455171, 25165824)
]
private def S66_0 : Fin 6 → Nat × Nat
  | ⟨0, _⟩ => (577869571737781591, 20971520)
  | ⟨1, _⟩ => (289920944160376212, 15)
  | ⟨2, _⟩ => (39489252106453385622, 22020112)
  | ⟨3, _⟩ => (11819135991294199188, 4194320)
  | ⟨4, _⟩ => (7207449972067796372, 16777232)
  | ⟨5, _⟩ => (69465211220571193750, 15)

private theorem perm66_0_valid : checkIsPermPair 66 perm66_0 perm66_0 = true := by decide +kernel
private theorem R66_0_map : R66_0.map Prod.fst = H66_bits := by decide +kernel
private theorem R66_0_chk :
    R66_0.all (fun t => checkPermBits perm66_0 t.1 t.2.1 && (xorSumMask H66_bits t.2.2 == t.2.1)) = true := by
  decide +kernel
private theorem S66_0_chk :
    (List.finRange 6).all (fun i =>
      checkPermBits perm66_0 (L66_bits i) (S66_0 i).1 &&
      (xorSumMask H66_bits (S66_0 i).2 == ((S66_0 i).1 ^^^ xorFinSpan L66_bits (mat66_0 i)))) = true := by
  decide +kernel

theorem perm66_0_realizes :
    ∃ σ σInv, IsPerm 66 σ σInv ∧ InducesLogicalAction H66 L66 σInv mat66_0 := by
  refine ⟨permOfList 66 (by decide) perm66_0, permOfList 66 (by decide) perm66_0,
    isPerm_of_checkIsPermPair (by decide) perm66_0_valid, ?_⟩
  have hinv := perm66_0_valid
  simp only [checkIsPermPair, Bool.and_eq_true, beq_iff_eq] at hinv
  apply inducesLogicalAction_of_cert (by decide) H66_bits L66_bits perm66_0 mat66_0 R66_0 S66_0
    hinv.1.1.1.1.2 hinv.1.1.2 R66_0_map
  · intro t ht
    have h := List.all_eq_true.mp R66_0_chk t ht
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h
  · intro i
    have h := List.all_eq_true.mp S66_0_chk i (List.mem_finRange i)
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h

private def perm66_1 : List Nat := [
  2, 3, 0, 1, 4, 5, 6, 7, 8, 9, 12, 13, 10, 11, 14, 15,
  16, 17, 18, 19, 20, 28, 36, 37, 38, 39, 40, 41, 21, 29, 42, 43,
  44, 45, 46, 47, 22, 23, 24, 25, 26, 27, 30, 31, 32, 33, 34, 35,
  48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 62, 61, 63,
  64, 65
]
def mat66_1_masks : List Nat := [1, 2, 4, 8, 32, 16]
def mat66_1 : Mat 6 := matOfMasks 6 mat66_1_masks
private def R66_1 : List (Nat × Nat × Nat) := [
  (38265963432596558933, 38265963432596558933, 1),
  (19816683610044454805, 19816683610044454805, 2),
  (10380515872283301829, 10380515872283301829, 4),
  (5764611852364421113, 3458764514354272246, 16777232),
  (3458764514087928828, 5764611852630754291, 16777224),
  (648518346341373993, 648518346341377062, 536870944),
  (432345564227589162, 432345564227589162, 64),
  (37154696925878409, 37154696925881478, 536871040),
  (20266198323238026, 20266198323238026, 256),
  (9288674231536803, 9288674231546028, 536871424),
  (5066549580873888, 5066549580873888, 1024),
  (141837000067233, 34426937508, 537001984),
  (72567767516322, 17314173096, 262144),
  (35459250068619, 8606790798, 537395200),
  (18141941928072, 4328588418, 1048576),
  (8864812522539, 2151707694, 538968064),
  (4535485485096, 1082147874, 4194304),
  (34426936491, 141837000078510, 536872960),
  (17314173096, 72567767516322, 4096),
  (8606779521, 35459250069636, 536879104),
  (4328588418, 18141941928072, 16384),
  (2151696417, 8864812523556, 536903680),
  (1082147874, 4535485485096, 65536),
  (537925641, 537928710, 545259520),
  (270537738, 270537738, 16777216),
  (612777, 615846, 570425344),
  (349866, 349866, 67108864),
  (199875, 209100, 671088640),
  (52275, 61500, 805306368),
  (15375, 15375, 536870912)
]
private def S66_1 : Fin 6 → Nat × Nat
  | ⟨0, _⟩ => (577869570385139071, 0)
  | ⟨1, _⟩ => (289920944104800874, 0)
  | ⟨2, _⟩ => (38336330596130838208, 0)
  | ⟨3, _⟩ => (10666214485566440010, 0)
  | ⟨4, _⟩ => (3748685457925342824, 31)
  | ⟨5, _⟩ => (67159368211301929570, 31)

private theorem perm66_1_valid : checkIsPermPair 66 perm66_1 perm66_1 = true := by decide +kernel
private theorem R66_1_map : R66_1.map Prod.fst = H66_bits := by decide +kernel
private theorem R66_1_chk :
    R66_1.all (fun t => checkPermBits perm66_1 t.1 t.2.1 && (xorSumMask H66_bits t.2.2 == t.2.1)) = true := by
  decide +kernel
private theorem S66_1_chk :
    (List.finRange 6).all (fun i =>
      checkPermBits perm66_1 (L66_bits i) (S66_1 i).1 &&
      (xorSumMask H66_bits (S66_1 i).2 == ((S66_1 i).1 ^^^ xorFinSpan L66_bits (mat66_1 i)))) = true := by
  decide +kernel

theorem perm66_1_realizes :
    ∃ σ σInv, IsPerm 66 σ σInv ∧ InducesLogicalAction H66 L66 σInv mat66_1 := by
  refine ⟨permOfList 66 (by decide) perm66_1, permOfList 66 (by decide) perm66_1,
    isPerm_of_checkIsPermPair (by decide) perm66_1_valid, ?_⟩
  have hinv := perm66_1_valid
  simp only [checkIsPermPair, Bool.and_eq_true, beq_iff_eq] at hinv
  apply inducesLogicalAction_of_cert (by decide) H66_bits L66_bits perm66_1 mat66_1 R66_1 S66_1
    hinv.1.1.1.1.2 hinv.1.1.2 R66_1_map
  · intro t ht
    have h := List.all_eq_true.mp R66_1_chk t ht
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h
  · intro i
    have h := List.all_eq_true.mp S66_1_chk i (List.mem_finRange i)
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h

private def perm66_2 : List Nat := [
  0, 1, 4, 5, 2, 3, 6, 7, 8, 9, 10, 11, 14, 15, 12, 13,
  16, 17, 18, 19, 22, 23, 20, 21, 24, 25, 26, 27, 30, 31, 28, 29,
  32, 33, 34, 35, 36, 42, 48, 49, 50, 51, 37, 43, 52, 53, 54, 55,
  38, 39, 40, 41, 44, 45, 46, 47, 56, 57, 58, 59, 60, 61, 63, 62,
  64, 65
]
def mat66_2_masks : List Nat := [1, 2, 4, 16, 8, 32]
def mat66_2 : Mat 6 := matOfMasks 6 mat66_2_masks
private def R66_2 : List (Nat × Nat × Nat) := [
  (38265963432596558933, 38265963432596558933, 1),
  (19816683610044454805, 19816683610044454805, 2),
  (10380515872283301829, 5764616112971990993, 65544),
  (5764611852364421113, 10380520132890871789, 65540),
  (3458764514087928828, 3458764514087928828, 16),
  (648518346341373993, 648518346341373993, 32),
  (432345564227589162, 432345564227589162, 64),
  (37154696925878409, 141837000067233, 2048),
  (20266198323238026, 72567767516322, 4096),
  (9288674231536803, 35459250068619, 8192),
  (5066549580873888, 18141941928072, 16384),
  (141837000067233, 37154696925878409, 128),
  (72567767516322, 20266198323238026, 256),
  (35459250068619, 9288674231536803, 512),
  (18141941928072, 5066549580873888, 1024),
  (8864812522539, 8864812522539, 32768),
  (4535485485096, 4535485485096, 65536),
  (34426936491, 34426936491, 131072),
  (17314173096, 17314173096, 262144),
  (8606779521, 8606779521, 524288),
  (4328588418, 4328588418, 1048576),
  (2151696417, 537925641, 8388608),
  (1082147874, 270537738, 16777216),
  (537925641, 2151696417, 2097152),
  (270537738, 1082147874, 4194304),
  (612777, 612777, 33554432),
  (349866, 349866, 67108864),
  (199875, 199875, 134217728),
  (52275, 15375, 536870912),
  (15375, 52275, 268435456)
]
private def S66_2 : Fin 6 → Nat × Nat
  | ⟨0, _⟩ => (577869570385139071, 0)
  | ⟨1, _⟩ => (289920944104800874, 0)
  | ⟨2, _⟩ => (38336330596130838208, 0)
  | ⟨3, _⟩ => (6054528467139039842, 0)
  | ⟨4, _⟩ => (10666214485566440010, 0)
  | ⟨5, _⟩ => (69465211220515620456, 0)

private theorem perm66_2_valid : checkIsPermPair 66 perm66_2 perm66_2 = true := by decide +kernel
private theorem R66_2_map : R66_2.map Prod.fst = H66_bits := by decide +kernel
private theorem R66_2_chk :
    R66_2.all (fun t => checkPermBits perm66_2 t.1 t.2.1 && (xorSumMask H66_bits t.2.2 == t.2.1)) = true := by
  decide +kernel
private theorem S66_2_chk :
    (List.finRange 6).all (fun i =>
      checkPermBits perm66_2 (L66_bits i) (S66_2 i).1 &&
      (xorSumMask H66_bits (S66_2 i).2 == ((S66_2 i).1 ^^^ xorFinSpan L66_bits (mat66_2 i)))) = true := by
  decide +kernel

theorem perm66_2_realizes :
    ∃ σ σInv, IsPerm 66 σ σInv ∧ InducesLogicalAction H66 L66 σInv mat66_2 := by
  refine ⟨permOfList 66 (by decide) perm66_2, permOfList 66 (by decide) perm66_2,
    isPerm_of_checkIsPermPair (by decide) perm66_2_valid, ?_⟩
  have hinv := perm66_2_valid
  simp only [checkIsPermPair, Bool.and_eq_true, beq_iff_eq] at hinv
  apply inducesLogicalAction_of_cert (by decide) H66_bits L66_bits perm66_2 mat66_2 R66_2 S66_2
    hinv.1.1.1.1.2 hinv.1.1.2 R66_2_map
  · intro t ht
    have h := List.all_eq_true.mp R66_2_chk t ht
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h
  · intro i
    have h := List.all_eq_true.mp S66_2_chk i (List.mem_finRange i)
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h

private def perm66_3 : List Nat := [
  0, 1, 2, 3, 6, 7, 4, 5, 8, 9, 10, 11, 12, 13, 16, 17,
  14, 15, 18, 19, 20, 21, 24, 25, 22, 23, 26, 27, 28, 29, 32, 33,
  30, 31, 34, 35, 38, 39, 36, 37, 40, 41, 44, 45, 42, 43, 46, 47,
  48, 52, 56, 57, 49, 53, 58, 59, 50, 51, 54, 55, 60, 61, 62, 64,
  63, 65
]
def mat66_3_masks : List Nat := [1, 52, 50, 8, 38, 22]
def mat66_3 : Mat 6 := matOfMasks 6 mat66_3_masks
private def R66_3 : List (Nat × Nat × Nat) := [
  (38265963432596558933, 38265963432596558933, 1),
  (19816683610044454805, 10384456521957332837, 1028),
  (10380515872283301829, 19820624259718321973, 1026),
  (5764611852364421113, 5764611852364421113, 8),
  (3458764514087928828, 3458764514087928828, 16),
  (648518346341373993, 37154696925878409, 128),
  (432345564227589162, 20266198323238026, 256),
  (37154696925878409, 648518346341373993, 32),
  (20266198323238026, 432345564227589162, 64),
  (9288674231536803, 9288674231536803, 512),
  (5066549580873888, 5066549580873888, 1024),
  (141837000067233, 141837000067233, 2048),
  (72567767516322, 72567767516322, 4096),
  (35459250068619, 8864812522539, 32768),
  (18141941928072, 4535485485096, 65536),
  (8864812522539, 35459250068619, 8192),
  (4535485485096, 18141941928072, 16384),
  (34426936491, 34426936491, 131072),
  (17314173096, 17314173096, 262144),
  (8606779521, 2151696417, 2097152),
  (4328588418, 1082147874, 4194304),
  (2151696417, 8606779521, 524288),
  (1082147874, 4328588418, 1048576),
  (537925641, 537925641, 8388608),
  (270537738, 270537738, 16777216),
  (612777, 612777, 33554432),
  (349866, 349866, 67108864),
  (199875, 52275, 268435456),
  (52275, 199875, 134217728),
  (15375, 15375, 536870912)
]
private def S66_3 : Fin 6 → Nat × Nat
  | ⟨0, _⟩ => (108369309231814111, 160)
  | ⟨1, _⟩ => (94577104096592538, 1350)
  | ⟨2, _⟩ => (38140986756122629680, 1350)
  | ⟨3, _⟩ => (19694242682413056538, 1350)
  | ⟨4, _⟩ => (5859184627130831506, 1350)
  | ⟨5, _⟩ => (69269867380507412120, 1350)

private theorem perm66_3_valid : checkIsPermPair 66 perm66_3 perm66_3 = true := by decide +kernel
private theorem R66_3_map : R66_3.map Prod.fst = H66_bits := by decide +kernel
private theorem R66_3_chk :
    R66_3.all (fun t => checkPermBits perm66_3 t.1 t.2.1 && (xorSumMask H66_bits t.2.2 == t.2.1)) = true := by
  decide +kernel
private theorem S66_3_chk :
    (List.finRange 6).all (fun i =>
      checkPermBits perm66_3 (L66_bits i) (S66_3 i).1 &&
      (xorSumMask H66_bits (S66_3 i).2 == ((S66_3 i).1 ^^^ xorFinSpan L66_bits (mat66_3 i)))) = true := by
  decide +kernel

theorem perm66_3_realizes :
    ∃ σ σInv, IsPerm 66 σ σInv ∧ InducesLogicalAction H66 L66 σInv mat66_3 := by
  refine ⟨permOfList 66 (by decide) perm66_3, permOfList 66 (by decide) perm66_3,
    isPerm_of_checkIsPermPair (by decide) perm66_3_valid, ?_⟩
  have hinv := perm66_3_valid
  simp only [checkIsPermPair, Bool.and_eq_true, beq_iff_eq] at hinv
  apply inducesLogicalAction_of_cert (by decide) H66_bits L66_bits perm66_3 mat66_3 R66_3 S66_3
    hinv.1.1.1.1.2 hinv.1.1.2 R66_3_map
  · intro t ht
    have h := List.all_eq_true.mp R66_3_chk t ht
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h
  · intro i
    have h := List.all_eq_true.mp S66_3_chk i (List.mem_finRange i)
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h

private def perm66_4 : List Nat := [
  0, 1, 2, 3, 4, 5, 8, 9, 6, 7, 10, 11, 12, 13, 14, 15,
  18, 19, 16, 17, 20, 21, 22, 23, 26, 27, 24, 25, 28, 29, 30, 31,
  34, 35, 32, 33, 36, 37, 40, 41, 38, 39, 42, 43, 46, 47, 44, 45,
  50, 51, 48, 49, 54, 55, 52, 53, 56, 58, 57, 59, 60, 61, 62, 63,
  65, 64
]
def mat66_4_masks : List Nat := [1, 56, 4, 50, 42, 26]
def mat66_4 : Mat 6 := matOfMasks 6 mat66_4_masks
private def R66_4 : List (Nat × Nat × Nat) := [
  (38265963432596558933, 19960798798120506645, 67108930),
  (19816683610044454805, 38410078620672612053, 67108929),
  (10380515872283301829, 10380515872283301829, 4),
  (5764611852364421113, 5764611852364421113, 8),
  (3458764514087928828, 3458764514087928828, 16),
  (648518346341373993, 648518346341373993, 32),
  (432345564227589162, 432345564227589162, 64),
  (37154696925878409, 9288674231720457, 67109376),
  (20266198323238026, 5066549581059594, 67109888),
  (9288674231536803, 37154696926088739, 67108992),
  (5066549580873888, 20266198323446304, 67109120),
  (141837000067233, 35459250276897, 67117056),
  (72567767516322, 18141942138402, 67125248),
  (35459250068619, 141837000252939, 67110912),
  (18141941928072, 72567767699976, 67112960),
  (8864812522539, 8864812522539, 32768),
  (4535485485096, 4535485485096, 65536),
  (34426936491, 8606998059, 67633152),
  (17314173096, 4328804904, 68157440),
  (8606779521, 34427111937, 67239936),
  (4328588418, 17314350594, 67371008),
  (2151696417, 2151696417, 2097152),
  (1082147874, 1082147874, 4194304),
  (537925641, 537925641, 8388608),
  (270537738, 270537738, 16777216),
  (612777, 416361, 201326592),
  (349866, 349866, 67108864),
  (199875, 790275, 100663296),
  (52275, 52275, 268435456),
  (15375, 15375, 536870912)
]
private def S66_4 : Fin 6 → Nat × Nat
  | ⟨0, _⟩ => (577869570385139071, 0)
  | ⟨1, _⟩ => (146651005643129258, 67)
  | ⟨2, _⟩ => (19746316583959811968, 67108931)
  | ⟨3, _⟩ => (10522944547104768394, 67)
  | ⟨4, _⟩ => (5911258528677368226, 67)
  | ⟨5, _⟩ => (69321941282053948840, 67)

private theorem perm66_4_valid : checkIsPermPair 66 perm66_4 perm66_4 = true := by decide +kernel
private theorem R66_4_map : R66_4.map Prod.fst = H66_bits := by decide +kernel
private theorem R66_4_chk :
    R66_4.all (fun t => checkPermBits perm66_4 t.1 t.2.1 && (xorSumMask H66_bits t.2.2 == t.2.1)) = true := by
  decide +kernel
private theorem S66_4_chk :
    (List.finRange 6).all (fun i =>
      checkPermBits perm66_4 (L66_bits i) (S66_4 i).1 &&
      (xorSumMask H66_bits (S66_4 i).2 == ((S66_4 i).1 ^^^ xorFinSpan L66_bits (mat66_4 i)))) = true := by
  decide +kernel

theorem perm66_4_realizes :
    ∃ σ σInv, IsPerm 66 σ σInv ∧ InducesLogicalAction H66 L66 σInv mat66_4 := by
  refine ⟨permOfList 66 (by decide) perm66_4, permOfList 66 (by decide) perm66_4,
    isPerm_of_checkIsPermPair (by decide) perm66_4_valid, ?_⟩
  have hinv := perm66_4_valid
  simp only [checkIsPermPair, Bool.and_eq_true, beq_iff_eq] at hinv
  apply inducesLogicalAction_of_cert (by decide) H66_bits L66_bits perm66_4 mat66_4 R66_4 S66_4
    hinv.1.1.1.1.2 hinv.1.1.2 R66_4_map
  · intro t ht
    have h := List.all_eq_true.mp R66_4_chk t ht
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h
  · intro i
    have h := List.all_eq_true.mp S66_4_chk i (List.mem_finRange i)
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h

private def perm66_5 : List Nat := [
  0, 1, 2, 3, 4, 5, 9, 8, 7, 6, 10, 11, 12, 13, 14, 15,
  19, 18, 17, 16, 20, 21, 22, 23, 27, 26, 25, 24, 28, 29, 30, 31,
  35, 34, 33, 32, 36, 37, 41, 40, 39, 38, 42, 43, 47, 46, 45, 44,
  51, 50, 49, 48, 55, 54, 53, 52, 59, 57, 58, 56, 60, 61, 62, 63,
  65, 64
]
def mat66_5_masks : List Nat := [4, 2, 1, 8, 16, 32]
def mat66_5 : Mat 6 := matOfMasks 6 mat66_5_masks
private def R66_5 : List (Nat × Nat × Nat) := [
  (38265963432596558933, 20321086768310408725, 33554466),
  (19816683610044454805, 38770366590862513621, 33554465),
  (10380515872283301829, 10380515872283301829, 4),
  (5764611852364421113, 5764611852364421113, 8),
  (3458764514087928828, 3458764514087928828, 16),
  (648518346341373993, 648518346341373993, 32),
  (432345564227589162, 432345564227589162, 64),
  (37154696925878409, 5066549581322505, 33555456),
  (20266198323238026, 9288674231981322, 33554944),
  (9288674231536803, 20266198323711267, 33554688),
  (5066549580873888, 37154696926347552, 33554560),
  (141837000067233, 18141942401313, 33570816),
  (72567767516322, 35459250537762, 33562624),
  (35459250068619, 72567767964939, 33558528),
  (18141941928072, 141837000511752, 33556480),
  (8864812522539, 8864812522539, 32768),
  (4535485485096, 4535485485096, 65536),
  (34426936491, 4329069867, 34603008),
  (17314173096, 8607256872, 34078720),
  (8606779521, 17314613505, 33816576),
  (4328588418, 34427372802, 33685504),
  (2151696417, 2151696417, 2097152),
  (1082147874, 1082147874, 4194304),
  (537925641, 537925641, 8388608),
  (270537738, 270537738, 16777216),
  (612777, 612777, 33554432),
  (349866, 677226, 167772160),
  (199875, 790275, 100663296),
  (52275, 52275, 268435456),
  (15375, 15375, 536870912)
]
private def S66_5 : Fin 6 → Nat × Nat
  | ⟨0, _⟩ => (74875161476617919, 65)
  | ⟨1, _⟩ => (289920944104800874, 0)
  | ⟨2, _⟩ => (19889586522421745472, 33554530)
  | ⟨3, _⟩ => (10666214485566440010, 0)
  | ⟨4, _⟩ => (6054528467139039842, 0)
  | ⟨5, _⟩ => (69465211220515620456, 0)

private theorem perm66_5_valid : checkIsPermPair 66 perm66_5 perm66_5 = true := by decide +kernel
private theorem R66_5_map : R66_5.map Prod.fst = H66_bits := by decide +kernel
private theorem R66_5_chk :
    R66_5.all (fun t => checkPermBits perm66_5 t.1 t.2.1 && (xorSumMask H66_bits t.2.2 == t.2.1)) = true := by
  decide +kernel
private theorem S66_5_chk :
    (List.finRange 6).all (fun i =>
      checkPermBits perm66_5 (L66_bits i) (S66_5 i).1 &&
      (xorSumMask H66_bits (S66_5 i).2 == ((S66_5 i).1 ^^^ xorFinSpan L66_bits (mat66_5 i)))) = true := by
  decide +kernel

theorem perm66_5_realizes :
    ∃ σ σInv, IsPerm 66 σ σInv ∧ InducesLogicalAction H66 L66 σInv mat66_5 := by
  refine ⟨permOfList 66 (by decide) perm66_5, permOfList 66 (by decide) perm66_5,
    isPerm_of_checkIsPermPair (by decide) perm66_5_valid, ?_⟩
  have hinv := perm66_5_valid
  simp only [checkIsPermPair, Bool.and_eq_true, beq_iff_eq] at hinv
  apply inducesLogicalAction_of_cert (by decide) H66_bits L66_bits perm66_5 mat66_5 R66_5 S66_5
    hinv.1.1.1.1.2 hinv.1.1.2 R66_5_map
  · intro t ht
    have h := List.all_eq_true.mp R66_5_chk t ht
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h
  · intro i
    have h := List.all_eq_true.mp S66_5_chk i (List.mem_finRange i)
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h

def o6GenMasks : List (List Nat) :=
  [mat66_0_masks, mat66_1_masks, mat66_2_masks, mat66_3_masks, mat66_4_masks, mat66_5_masks]
def o6Gens : List (Mat 6) := o6GenMasks.map (matOfMasks 6)

private theorem o6Gens_orth_symm : ∀ g ∈ o6Gens, IsOrth 6 g ∧ mT g = g := by
  have h0 : IsOrth 6 mat66_0 ∧ mT mat66_0 = mat66_0 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  have h1 : IsOrth 6 mat66_1 ∧ mT mat66_1 = mat66_1 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  have h2 : IsOrth 6 mat66_2 ∧ mT mat66_2 = mat66_2 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  have h3 : IsOrth 6 mat66_3 ∧ mT mat66_3 = mat66_3 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  have h4 : IsOrth 6 mat66_4 ∧ mT mat66_4 = mat66_4 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  have h5 : IsOrth 6 mat66_5 ∧ mT mat66_5 = mat66_5 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  intro g hg
  simp only [o6Gens, o6GenMasks, List.map_cons, List.map_nil, List.mem_cons, List.not_mem_nil, or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl
  · exact h0
  · exact h1
  · exact h2
  · exact h3
  · exact h4
  · exact h5

private theorem mat66_0_eq_tv : mat66_0 = orthTv 6 (vecOfMask 6 34) := by
  funext i j; revert i j; decide +kernel

def o6Word : Nat → List Nat
  | 3 => [1, 2, 3, 4, 5]
  | 5 => [1, 0, 2, 1, 3, 2, 5, 3]
  | 6 => [1, 2, 3, 4]
  | 9 => [1, 0, 2, 1, 3, 2, 4, 5]
  | 10 => [1, 2]
  | 12 => [1, 0, 2, 1, 3, 2, 4]
  | 15 => [1, 0, 2, 3, 4, 5, 3, 2]
  | 17 => [1, 0, 2, 1, 3, 4, 5]
  | 18 => [1]
  | 20 => [1, 0, 2, 1, 3, 4]
  | 23 => [1, 0, 2, 3, 4, 5, 3]
  | 24 => [1, 0, 2, 1]
  | 27 => [1, 0, 2, 3, 5]
  | 29 => [1, 2, 3, 4, 5, 3, 2, 1]
  | 30 => [1, 0, 2, 3]
  | 33 => [1, 0, 2, 3, 4, 5]
  | 34 => []
  | 36 => [1, 0, 2, 3, 4]
  | 39 => [1, 0, 2, 1, 3, 4, 5, 3]
  | 40 => [1, 0, 2]
  | 43 => [1, 0, 2, 1, 3, 5]
  | 45 => [1, 2, 3, 4, 5, 3, 2]
  | 46 => [1, 0, 2, 1, 3]
  | 48 => [1, 0]
  | 51 => [1, 0, 2, 1, 3, 2, 5]
  | 53 => [1, 2, 3, 4, 5, 3]
  | 54 => [1, 0, 2, 1, 3, 2]
  | 57 => [1, 2, 3, 5]
  | 58 => [1, 0, 2, 1, 3, 2, 4, 3]
  | 60 => [1, 2, 3]
  | _ => []

private theorem o6_orbit_chk :
    (List.range 64).all (fun m =>
      if (m != 0) && (m != 63) && !bdot (vecOfMask 6 m) (vecOfMask 6 m) then
        applyWordMask 6 o6GenMasks (o6Word m) 34 == m
      else true) = true := by decide +kernel

private theorem o6_central_id :
    mmul (mmul (mmul (orthTv 6 (vecOfMask 6 3)) (orthTv 6 (vecOfMask 6 60)))
               (mmul (orthTv 6 (vecOfMask 6 12)) (orthTv 6 (vecOfMask 6 51))))
         (mmul (orthTv 6 (vecOfMask 6 48)) (orthTv 6 (vecOfMask 6 15))) =
    orthTv 6 (vecOfMask 6 63) := by
  funext i j; revert i j; decide +kernel

theorem o6Gens_generate_full_O6 : ∀ M : Mat 6, IsOrth 6 M → InSubgroup o6Gens M := by
  have hbase : InSubgroup o6Gens (orthTv 6 (vecOfMask 6 34)) := by
    rw [← mat66_0_eq_tv]
    exact InSubgroup.gen (List.Mem.head _)
  have hnoncentral : ∀ m : Nat, m < 64 → m ≠ 0 → m ≠ 63 →
      bdot (vecOfMask 6 m) (vecOfMask 6 m) = false →
      InSubgroup o6Gens (orthTv 6 (vecOfMask 6 m)) := by
    intro m hm h0 h63 hev
    have hall := List.all_eq_true.mp o6_orbit_chk m (List.mem_range.mpr hm)
    have hcond : ((m != 0) && (m != 63) && !bdot (vecOfMask 6 m) (vecOfMask 6 m)) = true := by
      simp [h0, h63, hev]
    rw [hcond] at hall
    simp only [↓reduceIte, beq_iff_eq] at hall
    rw [← hall]
    exact inSubgroup_orthTv_of_wordMask o6Gens_orth_symm hbase (o6Word m)
  apply orth6_generated_by_transvections o6Gens
  intro v hvnz hvev
  let m := maskOfVec 6 v
  have hm : m < 64 := maskOfVec_lt 6 v
  have hmv : vecOfMask 6 m = v := vecOfMask_maskOfVec 6 v
  have hm0 : m ≠ 0 := by
    intro h0; apply hvnz; rw [← hmv, h0]; exact vecOfMask_zero 6
  rw [← hmv] at hvev ⊢
  by_cases hm63 : m = 63
  · rw [hm63, ← o6_central_id]
    exact InSubgroup.mul
      (InSubgroup.mul
        (InSubgroup.mul (hnoncentral 3 (by decide) (by decide) (by decide) (by decide))
                        (hnoncentral 60 (by decide) (by decide) (by decide) (by decide)))
        (InSubgroup.mul (hnoncentral 12 (by decide) (by decide) (by decide) (by decide))
                        (hnoncentral 51 (by decide) (by decide) (by decide) (by decide))))
      (InSubgroup.mul (hnoncentral 48 (by decide) (by decide) (by decide) (by decide))
                      (hnoncentral 15 (by decide) (by decide) (by decide) (by decide)))
  · exact hnoncentral m hm hm0 hm63 hvev

/-- **Theorem 1 (Intermediate Tightness for `k = 6`, `1 ∉ C`)**:
    The explicit `[[66, 6, 4]]` strictly self-dual CSS code `(H66, L66)` has `1_66 ∉ C`, orthonormal
    logical basis `L66 L66^T = I_6`, and realizes EVERY matrix `M ∈ O(6, 𝔽₂)` (all 23,040)
    as a physical qubit permutation! -/
theorem o6_attained_by_ssd_66 :
    IsSSDCode H66 ∧
    ¬ InSpan H66 (allOnes 66) ∧
    (∀ i : Fin 6, ∀ h ∈ H66, bdot (L66 i) h = false) ∧
    (∀ i j : Fin 6, bdot (L66 i) (L66 j) = mId 6 i j) ∧
    (∀ M : Mat 6, IsOrth 6 M → ∃ σ σInv, IsPerm 66 σ σInv ∧ InducesLogicalAction H66 L66 σInv M) := by
  refine ⟨H66_isSSD, H66_no_allOnes, L66_orth_H66, L66_gram, fun M hM => ?_⟩
  apply subgroup_realized (gens := o6Gens) _ (o6Gens_generate_full_O6 M hM)
  intro G hG
  simp only [o6Gens, o6GenMasks, List.map_cons, List.map_nil, List.mem_cons, List.not_mem_nil, or_false] at hG
  rcases hG with rfl | rfl | rfl | rfl | rfl | rfl
  · exact perm66_0_realizes
  · exact perm66_1_realizes
  · exact perm66_2_realizes
  · exact perm66_3_realizes
  · exact perm66_4_realizes
  · exact perm66_5_realizes

/-! ## Section 8: Full Kernel-Verified `[[318, 6]]` SSD CSS Code Attaining `Sp(6, 𝔽₂)` (Order 1,451,520)
    and Immediate `[[319, 7]]` SSD CSS Code Attaining `O(7, 𝔽₂)` (Order 1,451,520) -/

def H318_bits : List Nat :=
[
  267006562198511599019788231044532680513661048706552400860814287197668294214722673504474423899200,
  133507372950785575209902453166833516153895726052306555692675575324853313330915000505489109791947,
  66757778326922563304959569424518900393604459974028576458646113281077364225200814478782219649163,
  33382981263656485551337685777282918491075831351020744017027104991973689243199865946140286386175,
  16695579685872617180635814322690335412527003669210339074615779336786475121835632872052150274043,
  8351879829475714573779915978083789861838011003001386037490295243375256643678286767900743202823,
  4180029901277036578389262449998926590397973095268414991377702768340203418990530917459709198332,
  2094104937177459541106486073187752948625163347112254896787801410748348429242320027103344459776,
  1051113547774301166906991520989944793012178662975628062798443720918043961612705513625956692923,
  529631840501727865966961809914611301406299408740591842224057537768211321989220051484284013772,
  268890986865249261161018989988947550393997696157954019861908234356425433579296047244332466039,
  138520560046758024119884292778956420726178120236997405624095813162342113996573698290882707456,
  73334414143156734477181817624273246902408625918656889298597598949268658099783112590385741823,
  40741341190853146716228297152109379417138642831725952957453282052826546135249449058324971520,
  24444804714511888029736978291265627650283185699035571774471969231695927681149669434994982912,
  4108760249349018139612711431353991155612820417989607663757970699299425670182723859443522031,
  2072221595792926231008216910698074244527273834405497992754444685790093248683230554832791065,
  1053952269006803778481666850984447522288615000873719591432080415304209024287841356367724534,
  544817605613771500240701144931364244407067316251751692657237524591682012257899146417012736,
  287577161520886953405518545945723180123110379937756368754477104785135391943333623516757889,
  159765089733813219437595045948132481070060356864547619305419673633593372881816461512769663,
  95859053840276352453633295949337131543535345327943244592573804255611507209951493633441793,
  19022613797074438453461389914462134236486214821784153341488301492902970854026276427490926,
  10568118776139600019785512877014933537317139269362308673588311353929139312969565499038105,
  6340871265672180802947579603417142696203041326193401937782635699000658145367085915078664,
  62695646402200027820198879375486545438420817660541898191787448476636323841388717452719,
  31620074661339637771106622543887544183528420837299099390735396009512525801740828660434,
  16082280714411223640285584637209378581585814567884435676938989939132383637854343757693,
  8313383769895033687674393236565502651301321586102649824594782158865193342436278009856,
  4388146173646047275242122197547933101778636497952385389165999301458328882513096571002,
  2437858972493127459877157284907498135532769325624061347191934543340025148479778064263,
  1462715371916667552194674828587639836532940951222516372843508637613023503638461579266,
  290266451379215329879001044974715560230379569810357098050759155792689628781979096533,
  161259126789330010034785791553184310438846546848588347506122217111193980525772548778,
  96755464494392546642399468039598885097392188410454518822501829251085694437053956224,
  1897079694019569887722075232889838338314048793769522180940453327593644761603375103,
  28948909197218095205259345641436994913778604785282123911694324578895983706539,
  14474898042553570767897319910078721545756536743979173951259835407426116738644,
  7237892465221308547659820428427391547956475354495232575807623832758594100431,
  3619389676555177437534676277020267999675226419824406925654560718782878676855,
  1810138282271464133859085407231575129854288208686528328034729049323424891611,
  905512585104931347696784483040395301504188087285341414570788864641686009725,
  453199736521664953057705075987211470302187280655652950763254774983105574357,
  227043312230031755732492127468015505594647028756157968704818792174509326207,
  113961635734153769658373624863065376123819510523362930740301291616533954624,
  57422529661245461696055499566984927346062176126543397592792010366631507070,
  29152976624791306133983419528749506515979142019702419891917204792803619917,
  15018200106564228358766169637179861019755732947467226527483773796639833983,
  7950811791502748327695910398547308703233289944974891447371664816848794695,
  4417117661945976529978445511435181788124548955634585414073488156881583989,
  2650270597167585910027551523421430642299274133656893298678610989484932981,
  445162692242702754752048675931100287699699970014821952020922912525628907,
  224306809145395297901531216064579957901752081444135420263102709908239829,
  113878867596739987895407307522825315706861092537403275703779911703741517,
  58664896822412339045059375031632191824166538449974592269356623179249663,
  31057858560576380660459777534885875282339044505758852564247172944774215,
  17254365866992114534720380217362390326180019244778282229322356480767989,
  10352619520195261333757406067147957313520505733567417674986615352554741,
  1738969422737649659776893948234138474954139204982255920317765806834079,
  876251129385690635479125374245353315154004881594893893474394261812693,
  444891982704990988984934962778972072197605342254774120704218378826877,
  229212409358370218023788070115672965058857164750951897425303964778632,
  121319760021021492329164520352679081358539050534904930249047813682295,
  67399866683581661869944897340044338968146614266723598522609760764034,
  40439920010141612297272796232790575293321061241271730682774541074561,
  6796153240967109581717587107217882133865579680578678262843427009328,
  3426159898157627004304177785698330172025944934615536954084626921174,
  1741163225182792963301423665547593557189918338832021622914403386837,
  898664888695784602024727865339148726726381751272898101414790133623,
  473905331340629864798795220930514003292080443904603761786717849055,
  263280744864964623709607588865785968265275651974976993048755926909,
  157968446918488383126931769065460787156375169015416763995223684821,
  29619100863901065646274740689822432864398839003787497901924992492,
  16455061266780549615683449664448829514463689270101134597800425174,
  9873036759579839332984420133646975078060107722523039539551074125,
  1851211459105713636572015259638605944739558593743101108777187143,
  1028456041894242922120696952058554115077944191253568072528297994,
  617073624648055345862710825408622763735956780105642498408906761,
  115718370495046158927665049686777366596004394439050926861061191,
  64293214527890776769800658925354437680986217689511208301320189,
  38575928714818846634291679106199533415400218334805885388805325,
  7250052507564266609985568885412172246731615770265398650814663,
  4033037868178592718388377812213687040527208403682911861082634,
  2419822718991565434589875675267651102127666699530801258694921,
  470782630154049774026441769322048711228049363695662952367119,
  266776823753982649192931271527852511715758575782771827443874,
  160066094252360359486489830648282065367832774234420304971921,
  47078263015400105731320538425964536596881940861240465721487,
  1582496966186829107180448549457773709993472121344495860004,
  797859247071230269899626179951654157147585909254369703644,
  405396154474485148139658831955836500591211082606721746399,
  209236724512889358783183568542890931755247586038727014263,
  110580071130496738907433738027971945597410834341531079125,
  61540213092026281995053990747909097575072819424670875005,
  36779895173067370383194434347587230953574888485940952277,
  7135684568748866822139826247675018758757065826495156710,
  4070691294753477462079821439916519214030848733826874582,
  2298745503584748568479480824529987364781633116929588557,
  574688020110617477743735841271465091528913326603304275,
  143673649242084705059799595662355048258581386223616003,
  27875965811484794921143013416140082727281006205732429,
  15901152145874355949169171628675763847095430915381245,
  8981658312355899089575392903902712638605036235871437,
  2247058767528973359888235525479268290487383855289555,
  563408881322241927466446375104524885216830435623683,
  109626951264763737433776869542984696921367398862875,
  62128148046745439455263197244526937961429687501480,
  37268291760615224770678670799272404957449068642971,
  10961262282533889638434674721347613053600588268165,
  425357020091363498020725903190523809088741769246,
  242635810032165310132847752682265015206576903422,
  137049368452775651626449337389530452538831459533,
  34287528452863935613308825200526734663655675091,
  8597068452886006610036592165238079348036174251,
  1672573754714090627392547170622965327765329120,
  947796132938176165856621580130355596090835371,
  568677679762887374091359263325267601076191283,
  167258141106731580599993862366381318605701165,
  8503656349354252202151216001911893393749195,
  2230040491616370220508710051949185551315763,
  655894262240108888325654555871645007883565,
  43386001782419654091580262447551162788565,
  85795153007404057699444158103292709823,
  43252038233740726225413065476886885855,
  21979175859569075761875365544035055479,
  11342745564031282115445820249586759543,
  5997163957453120465977881298511029117,
  3336101636479788857484064780806094205,
  2001660981887873314490438869342649982,
  389425632112305101547140806585147861,
  220675983736017161779101563381710805,
  132403570385886950157314388734246526,
  38942226439011345681513882581466720,
  1524548383460935473637263799334101,
  865369605263536789557490302834005,
  517201911047385522983223475202046,
  152118072027525987303500545943520,
  7725211893708965027933426147712,
  2020784192543473630365263954328,
  594211218995441622782985732486,
  23273272762553122114766058285,
  13204693749302932254737388885,
  7922816249581759353701426790,
  2321137712017874219730101880,
  145071236711513776925959800,
  9067082004867993061687326,
  566822328553059033417720,
  35556099230222228921886,
  2351959869398397327846,
  5419154940254958387,
  3074457346334086485,
  1844674408659445350,
  542551298180413560,
  35888061544396920,
  140189753673720,
  547734652920
]

def L318_bits : Fin 6 → Nat
  | ⟨0, _⟩ => 33382981263656485551337685777282918491075831351020744017027104991973689243199865946138138935295
  | ⟨1, _⟩ => 28948025760205513282259330031317365379855160771318389953399969755732193834048
  | ⟨2, _⟩ => 43422033463993573293254771983530272639232125969136449922604515704508103385057
  | ⟨3, _⟩ => 36185027886661311085571955812139084146382296097682129434607577484296002330593
  | ⟨4, _⟩ => 54277541829991966604798899222822456808772423063926052869610247274987563223999
  | ⟨5, _⟩ => 9046256971721275738451081534596581997839174097943780798621300156330854585344

def H318 : List (Vec 318) := H318_bits.map (vecOfMask 318)
def L318 : Fin 6 → Vec 318 := fun i => vecOfMask 318 (L318_bits i)

private def H318_triples : List (Nat × Nat × Nat) := [
  (267006562198511599019788231044532680513661048706552400860814287197668294214722673504474423899200, 6895688413150965560285813473263191752187995217422944232558712307754177555172011839696259148902930526544512191192230140744873912028852411749788316059703196067999577518234836937227429510351785338304934373687200044356274990734555028948656419822906735177569958027541392269033412190218557102109856955559960774395427374848792561238612234275843833304045935241543520459509172043886452722784306666460991004410927086893901166513338193579073380139676583515213638746767103617405371632660360080868477346597626132981525310069435912836658797111000566440278443030177680858434923729955360625099072713780411558841159661194287585250253804482699008943057826899182383259290490943774438727025499251424694114802619785415886749446668676562196741087359364736721292453342682549801532535102044407808354723575844862340313087562954307706812859585578207447613360829916331417870751886213120, 382787602351625867283549511494052272304870702523663908814611024550884982473121414804250769831910522448848328284136436322598552250619136657049248183627187808649285313988734033354136665863581250627010010309784440524494662294112974860288656515887519861147106180979451439782209178869840863795260507350739868994961251548047402322665469863362290466097766642431818559480917123441721572141475989592457485079519810500540341461544079235737871242030160500046512891996152053344093816463657170378108644978970238227131560149697257144630231995183174491790066882490183157682633287735056762932631530788474884807939138552429510955626750772200273798159678462614836845092624519867011479546139164753895094981735843043312060396395244748838620686946121896623288421378358430040016933475642394821052233953480954511897897488807649262510367527542602380988271750620905473),
  (133507372950785575209902453166833516153895726052306555692675575324853313330915000505489109791947, 13468141431935479609933229439967171391150186187359663508978735300658345279361603496419849980388414058066770783920425807204493637649638692175959314051442094203150557881282574809477080160593779977675980519039434502272451749971997328816069732221162979522903342443806990129255377743229910739654797678188499906019562749029373895843957965548930798223421948988253751027564988952925922756357525868555446742556698920475954518878248430598450307220701167522722820519540189578606214009281187009055183747728276998405058574691509748597920051919225244289286414305458753324220143594148733260203394068075649294406518249696988828073058407223590973033107897584116384134110560775161559537129760064837499871976033236483919131145589304527609878629798889552248662163048549446693507352082826424831996243152361840858365391005456967355651575151328513551162623106970457003530790109697, 6909156605959783716886027209596397893044786264420915768799657405366021043464737363701181763113984690007395640037530244381332942740596156929903087476342754522817322196146440411765045742272722287981412263882919045839399652698236843583023871038499134248749980570546882521389952958982617858521294624089619573847122973248763546232914008936907771043415188573920957725647503020582702913338556462978378656023834676428305988646163748879608414097644343802841674719272952266140310760813072869306065652988606244270758612984676673706601259794494065143922051527520360041338167211725027176166302003606063199627785156137043784228860539457407935155412134247380202460063522542905514737650974415692416048252587408561837767271304623663817915205869460287655906237715050029213771663033981252437544393438598702915416313687916800796690410705341281962661997741149282425205804870140416),
  (66757778326922563304959569424518900393604459974028576458646113281077364225200814478782219649163, 26304963734248983613150838749935881781348235727662397553474416960065572540021003842038849680323994616682072185445895216858054854320776047810179782591012223079411474342038945379516820376608965318053969882870811151353041017733595253104837888582755467466647547552565033855734397520286240772101411061904334305515133181382577035625800739130858700472528427386238514881004670932127125895543153507938953263374327750242797741748529089608189745228242889366840792209322881406958339760298726089061366021079829923828463805164298165930012992375353486586357224101109867886014214374014716970990078146833274221896585162387884588679223230999784816891789007511005055608734489759426960119293655640699697426079629481337746385089399702606845422226887264757057703133528202620027628309832957604336952586937380455550958185086589657010159125484366523349794366648695423175900529153, 6909156605959783334098424857970530609495274770368643463928954881702112228853712812816199289992569885756625808127007795533004658605405773681651580805936280539794361494269439089462087890544975596356772937979181178928664664414919710295203951169208189454888105033575781771949199588887970223508561051861413482368753045481035261471696724969295812868811268808634063729308797637671049578095571646846140911388133776041727700562863973243350211209362545826495705223324929001002605436093591162473904562954550173356129626767268977164262479185794525609669604764561520712676640308311816178729820591118242278606263811365985826042043823669371766533499597381453718672797195790920445278164660357651729681236802612683900113198947975121579154457348393674192375513055442443544995102352456365199036335629881972243385493910352069253661119533955602146706469108750657539803651961520128),
  (33382981263656485551337685777282918491075831351020744017027104991973689243199865946140286386175, 51376882293455046119435231933468677112224103381145382721954296592369987635114734604102604460460354398288774775691004941696648035265859239909653104391025339969113780325822844098016807361495295590828389122817285237921323134056983948527915753613609457333259615622875441872615511871266070599284834337471568163054859912448389562193093809188527249186411504608723458129760215075930594849608265353915616528864452375986054698070001637624172994913331886350097468157135138089405586871898794844537070907155238896164108919402467635929929253713549293285185380927128538241178321587203474814524817750251256982939305064663517162396410157980274331943873696530604074372226580487203006884443834440559236720215757986891353258075597032324930975540460043972170790664844420794266556890372153665902658012249903162910957750089306784695487306638264851890140546545156523785716225, 6909182911024059426352908998651182342700924643625832779703560256039366193291034410212258800247865108668058599286345014165845592134367587479027046714682478940363892338686773273577996125851009524855085679359157341926696243413279473382685095929568006910509420671330348216987620682360620362195917931812424069795094621261848968959733118457894420183652499664570256301193209752445508328501340724139128764531748803218024515060393199770467727053607784415713431127298660280991316858042747396061045628643776407398917729674887676830986180855132647829968983760196499964061279538774785787161519639326453211539663711418321373633394263204793040175446418417103287410823922913306983402314921382126552766411247000320159183990745920572270624931110904926106335020323034025993977059380606581083561432375256069252492539929513578988919980581844915757549642478132375767147135601999872),
  (16695579685872617180635814322690335412527003669210339074615779336786475121835632872052150274043, 100345473229404386952021937370214018013143177471062075953392952286034368943385151844633657189581512693292519177984528244153923350055847194454215488975580705686405830586712261437236988487283525206528829469853362368581595029034432510399242223150136743962472725338659164229354834090597272250442257004653659236248211338389029231980988008527354432930610665786158792769067114387370593815537699289229578658406264113778773117287092100857491626067855234669096459893697442274869426080929673709001518334583447133416369730029600856927757855667823380175851981299194643189059588094378151328491268531428279044025567774880798191182335186665013844405189329253658250434670504426271348166207984029339358654893532283637055687319153841015250095370061069096311086385898951199055647628485882826457745382664894776367672589133537787167591393940068777816260736922981572280833, 6909156606060325177369295847801531638248403959904809643245605075390451543024799353745832432269662643588960401950812383519997272597188352006399663305874728417330897342476049300783408097092581617801118111132910145114249728829148181689811505922139239855695022952804854017162106618241332997396189981884140805293906412218583961542484921965615282269731114375219930681819768881700819080844787907801183461527472095723319163518703254559339304899929402554020784722801538290091497860314832511072726606189792546106859465500549936627030536869301267979375769482613182160268998848558602579631389971646408274308998892806929286714137186120544736213882075501634298685386657833194326897115066354376170347188424916181484863977010717012403020279929673020312256022920842505278618036753992212859731419623346398987454941832261193254132270454848648380645305131959523689699553671380992),
  (8351879829475714573779915978083789861838011003001386037490295243375256643678286767900743202823, 195987252401180443265667846584207282262395823260668441672437363997262372525382245184379651195416833327674344155973229535507707426582183283408498413165323258648886384360935088895550389142241675247164041719420074056824424382033250501860892896735749950363083030518700224653522140827966682749656482731780733585289679544526235753925764502668313128201792507379732181624747626639971273849656024200048182265553616496320037943300173704764805192211501115122310635832522905712321296849061139595062618992627611308707309771703430295825461244508548629184645001485973111849620882161176061024077286751547056502202316892703897560539227903739662701531593010237806619986209566943699143037912389452144431925772833429727418866309226285620497766244256623683780581701387200654523931202912134631881052352965889038208022863602297932013015201084636484308286698856735048193, 6909182859546635288879359853552809628031349143030645686583196848567402290856666690266293729494081724476131913790697051100167482909852560612836507654033230873677863824532659612361898754118933122315223320285610422865140160614298552104269340921946650977094825883820148921604686104604183511905373545578043977741819756811838621358915275920860861298401086239569240932801269864544338235844865256900314301025528860633748325915769819568287891006045275010254493923960759331070267934764364890479704786816421408661830791560496761118983884348222857959800901524953300178529750923166413768346513048289124898944935571442645253535647023247562973395031881650507000573642535967406515703465943019438323985474470853493044982861727644182975330913634985414270485038785453257904388453617191541130891329572428815743310168019131496239800673178659285869384846201578375074209995662819328),
  (4180029901277036578389262449998926590397973095268414991377702768340203418990530917459709198332, 382787602346055553253257670867808178644296604806317626108233290158648754171757685455281003256489851180506589901833021369124967723076555324081990922949738567519097179318425053402322136599519437297673825377115978980211804327267801848225544460875973542956544752669315968077434699395299370645619955632006387850454765433991878213012185983431457953766179141068683473126022577939714323540085947932800747687209751403679891675780185369167492874324232296465159673601711866484245515653669102769651262447049022937544874104654395461314068351652955069787798600038997500022710895245000628044260725234325667522621354183686896683425273529314927371320102085379608886351660284634150003485282942521905527264592562640150076253743783185215621242295130676471341318753012691541831205231063871688541635580298331145676826211500399659738270736125481266746245030166659072, 26356441158386457162295948023419122095564681620167705462109207735028889617034307552996344635090605863555277754773615118760078476655301925258338277043516049049498223045272398008830768237072349300876241627114197309036055484150902930752415237982281404940481230673977101287887414760396888665958676137377421961871327445122128673772394570927574771407814963225036555129445085839030625583108791935757794628416152917835591184609061305022723073065247471456502433927097593477417331368769566465783943698815168656948825630386317926949683920489992203991820255820608947920435409988008213582407380059179213851727277982081392306137391668793003300674000054779810238411810617469414794416636781752913516401210339193184168810045413193928985189696583779297488262654998505945435314491433360038472923524006369815630390935625502684467663520467230844351850582236341108707394846720),
  (2094104937177459541106486073187752948625163347112254896787801410748348429242320027103344459776, 747632035832139752447926896442018324469404306586915080246706746336793681112202058944342724926680327979563405599825052438783982030175679100837708402969244055214815209558442851973223123333642797926831937724672791712348940091320565513235198069079092714472999709246306734123458251721291878126061515231835574956988240080417439763391391481547508616014371219305711824045671176149700266285504753122105656939434787115504596938366836287947690459971817926201486084272385463951110513887967922017960257964905560774338034652728434661790194470021702143553771740525875001167629849221020554946316412475058681629959097166127894447642964793512683635254015822697847495931824486476392172168652828653655482663311099493202204808539118423277763145149035461395863807202884677025453021835521558123549865735888643905201463272921374761524015650914938362678611034505216, 945336960426665865856094273138556204852959726070454780515694957566519023261834977848534958268061833836639443484968915345621330661394128236980716430809385521824999145472),
  (1051113547774301166906991520989944793012178662975628062798443720918043961612705513625956692923, 1460218819984647954157865247943792594741772085898577627326515955625192037350786029257938092477811346797100122689176658580572635109145673854467005770884677659414134809593820598896948932288988906433390017364034738717146949999721098953690630123559517169641051356082595799619927688041300440331011166250259880775172697855286186895152377439200757008441667374692433279901640325705000241774811011180029320173373667704740546005173069407315121448526780460384655104409486527333906149787682968254420990194602312318014733817669620096497842854348014492945571116715647093683059430770271073631573471533998514418019709443933866978860925008125936440345842332836384425121210632149171732969525147104119294078104231345122047418340049256904103802259814017360094484764617386770275495398296935558799819290319866964656337565585415433812412054032694552436806779393, 6909156606060324794581693496175706935663689043621098730913543500884639495192530554071832076010239623707612241673052696171775085303270796663381887560536165209551624869603827521699381193117235999053901869620369673741281469788758586588344697764327226619424183814364079007718302311773049642277006236888392966544580956132336843725448740351777608049173047529887460673453778304612588339945941989560160491465892851786869376044222023211829895474916351415055963323741865418148217858693535735239662493348297885897236999585418818905027335249123379007141145060029113572788961029669004685249440812948834670609302754686396757522238190472016063609836696234311233626609073739507373044437362828828745762146748396177730672008609582236262949998675466692151791785443148433283989630139161003707945281066806707955863935983337938230793728625805841889964088055204000909215243035475968),
  (529631840501727865966961809914611301406299408740591842224057537768211321989220051484284013772, 2851989882782515693472608892865774674071888679756249468242274249243231681756974253948107695407124437938540231352855190518008078099449575331678327185939826209240996817839143011264960456807410259885185058032246163143071241295698996326089634667449030027826744810246493013713547110259745837972710795186637604869568626328270367918931582217185479493408436480491705036567167259434668394364304507641080858780980785426519751565213935874806566263126933553377131050505313112173535066749540277956653066139591750216154973344185866338620934267920728656662528669289511199703859827207805617486502301482003452725519818256571617159335670259929213118411370054039785891180525833380122764154993694324294202321091028037919653507589361033523509459490326076002444032291195854016958700694838720763290177979017834100788793348871111450661600369272871099394424832, 26356340616925973893657742847092953681291429164900720873490025207762550799293051892424950981472975154429990972810231168073999719169709956705823567143142878559869195080426218857294681174070281754960060128290858754231862821616017737274809593640910416884603827385189990601113900875876022384516596801885678743342411828835084234006775144897046519061427933254638221491586902391563026866176523460708234180300416046592400146630675146568037831311716171319192733208168144706616638239549419257584706560373595663340030869344052345149994503382090512530104318812121400286055165748847884337535594500596515025713697845613201162226974727702243923419203986130174484065425392634595791431434872165424480960855517225966668435552565483287012256640864570411400450108440184842142602047648989751328900354180946794785252859959178617614218140409171693535876659840135038022293913600),
  (268890986865249261161018989988947550393997696157954019861908234356425433579296047244332466039, 5570292739809758971842019719433228627161732063238964612833465305831670684651880893439756378991191143302764402928667673053294802378296939154950532779108202283532593198242701772156457769309079529431336637796968693271016382880215699747341061209537413222102043663605680814573058166469850718335167445054409649691821022416900071441949401868934850124597012671907915634000502461315184851134888301804799564234954348444831133822197334437364802033947809604427739330199494400569690906977517188734230231911546013875596974626388967731293562643564296310800826247065756183879288234865412203776338494284020273283485414534694528887228153658806965812611342576291715944447311702177341375200833674128142956297508544167246728363875384861808753469677611644190061338979203477881894744934723345308377909105616606506485136757878245235172267403356220825010689, 6909182859647177132150230843383810656784478952201401927772703521168885128838738973314991480824797921357496425703956597516806175720960912536513652156691019587990747091422787693359838077555581278684643085579454919049480291518667610847011880906625746275059560705815411161165089632646967957148508409066541624402507310733296457142621227401499657543663444633741337793454938135012666312989337901972730189272381381501206074235027112314281567806237241971418969811040221172898220326525142545678317450879796628379627727410758291697563304059880207824002723466932056233433883275570731718828221738248769148552681924015498165206980241634900078967868487458298327059380330739829733969093898268584011141907014064863551610775560375503625228401540651316108279724098852945882003944190265921184381637128101046714238824221976005227934433129127417064198893183071364627099981709312000),
  (138520560046758024119884292778956420726178120236997405624095813162342113996573698290882707456, 10879478007598943520209420319280491527499743526053472932213774703936288026251258567358060576868395655816225282827557034420852868507104873722788150294767844254121000233210219279930157904423661057903690828003706875380390446936045837157340669599218377897052876198969067947531331226492516363410219111574650263263248979968770622262352130373803779484329496044048281455201480011664300869395119999559205280959379774106455029784211812779442255560973710085173338104038729024400969340788843446549600312401535778358866205769962118295389309615376389758310408548936005654359537896980109673525923425552795350391813245366426019880341750333794593400820921961379131888038121011882140524978435361991346139703997700000917105195356465432266288355705656766364126463678051711600375767187048096580234368980035048060884966569272359733714320809769708814336, 945336960440422329166264921213054419543326437651827112560616684959634260588819109391039965916018012262656994774054336550268810147948873152872674300540982713951644024832),
  (73334414143156734477181817624273246902408625918656889298597598949268658099783112590385741823, 21248980641599714893384578823561575089133039714364224780152137951515379268993578866263834666539946370382575359793980729095032379438919494543081798074718897338409104161437088988570580582366468303084262291722108118224677696504383164463941482480942181782290533399562562313538351240939434309735253612610814894464722118013666726647984149307042552735906926615869190207578921538735339435884783588202308208832488631766584073295931624792527665587133103573561881519158630120139371775317381304117507991169121552289489072015866151242846608438594908655158697102826510168409663557374721846611317210073288552366517631714938067465254804400159115234464332886979856588356882106290913475491240537306727783729983520577520971089495882062486488036280668010957630417034485696797519465205248696095194302460294062774024251161576535074918285347375022593, 6909182911024059426352908998651182342700924643625832779703560256039366193291034410212258800247865108668058599286345014165845592134367587479027046714682478940363892338686773273577996125851009524855085679359157341926696243413279473382685095929568006910509420671330348216987620682360620362195917931812424069795094621261848968959733118457894420183652499664570256301193209752445508328501340724139128764531748803218024515060393199770467727053607784415713431127298660280991316858042747396061045628643776407398917729674887676830986180855132647829968983760196499964061279538774785787161519639326453211539663711418321373633394263204793040175446418417103287410823922913306983402314921382126552766411247945657112581103755326178829135430593839719533205414819877070520985665011196321187124326955578527596892984706099372860594353111785523888674821904770918319863931577827328),
  (40741341190853146716228297152109379417138642831725952957453282052826546135249449058324971520, 41502073323652773626696517981633775831066108233153085945843877326370192856342560615794154426946937866420205214297336001633389690512192195140231802876963088788708290151597326174998073093723029219502739974245019276789250605831008076099451520136296836375113020542962483605820031841762435763213969497385050990478935334071681493543240453306066305158280035504094117010083321368245077731985551398520530939389002473831933141091680462191070693725540699580472614131897455502555779733060164397719752351253706588418637351504578732345905254627364349484520497809462933322715028311981974099022426897344092368952562191310479510036022953330167841142014315387770644701148066548974100134817780921059299561610846190800824520145036934041917467231978480487367780729632274568100547633788665923770861167692718051015292338363003878769487928549703680, 7029579619691898080052477360632090764937564066270962620161494350611670610876186213742620630369413816505898741119836919738931791277970049916726710842730940989440),
  (24444804714511888029736978291265627650283185699035571774471969231695927681149669434994982912, 81216744988589799044404103547952953523191033678336543097209212719784504512020956325325301726234637797682829254551997439729649282773864068004115717926651527012177813224625410851910246226629971922428066935427701802410442925828480966789443360849607190907448089944648015753822031069919813639507777574085071842360883581143155910613142926800099237239686655147343195659550034759044516876189085687085515161099995304414662501211284125594687161232151591236843926260899100394099124541989602456770996800218014762283320152289186861063340500958774385494894105843157354878226971805858409326130595656363918385903467180920009874872607812692884100424777675690653419793202075720016454134778544746241281256962231192205927936197157859823775622994926321272653193897657238755023292209020143885614647538676550611954624233077956817062111836372992, 7043282399396498815976896349860506330295984387993156298846582845960285170307637247160089890290902955952519940290953045035949068530418285418099795773744828383232),
  (4108760249349018139612711431353991155612820417989607663757970699299425670182723859443522031, 309213362681948248100974813763874108940038072069553482242295235475498461909893532428129759060840475285952198487848658771750804455997224190926645942952373695498334994973643017042656051488021028605869433130888409337885985120897687888447140726479243085778283012238337217804279485920453421040856703710396719106039808713274288648655467956806366660729709787596795662865696897380079110000254068437819739036167704767704559216936425421879402121485230667643914377885941811909986908816100661255552441493847490309131771970061560665928487800998190531887142744146261276370290073584923848893686044713835516083861040100029470140852670762380944752899462714028560417680070672034172976715627648812429976465562867666592932266450123166902518938080946052436831049661187662382415781516146254246770347877241420435021048890087518148812341761, 6909182910923713953123501754138984841422759389515514393031397692218796071093122742528732906287350492130446081452547534837367642716894210131617173142647591308078383324081200035396277066877718686720639685319788406757428425716702499993519960438194045090156952796739100505614837126680530236455146996225520374062785009996786932860362488987787013394732879087349485096420311859768151084318901990968756757206814860142465775267939257269425009081462760739564807405334067441989175081524419626846157450139531354899243942276601129919961624787557481756617007547449051765242268206191339135928663864944272525698499248336857639277765201496054631326407407409081049107548782685788834525080292026456771637256695235654926229890671288830134656383183355145618019723374996587796404737314362384502973219923215105213993951760891724768546264998482338647440260233377862381798293210398720),
  (2072221595792926231008216910698074244527273834405497992754444685790093248683230554832791065, 603932348988180205531717915271342845874236181308632338451440793317999483093034708700419185003661754579000680518509941603168273992972145710509691914196022649966129787281306475275203955272192894411737563242764925105102897785186625915498421418050874041004792540432221530198693037301102058972709821231803100413953518786469278079390747815073045042456984169815510494563769652072606847479135000731198313895028559375427414551746871853380021313045888924171308504275341115451650282406314500177367083077149389031355727749911906972311798790537129510861975301181454404517802205565662111539671404676919402009382516037196920436529061882160521309515924408780504258529820872843965185902084033849106900875365494170984970523018060179164170394397359573622128569068272044205751935346046425295529426881213842392407276947480126836178945, 6895688464628193326970266837210621186934520640060614699602908082705296367584403060368870370691389266289094351930478840368052847539656666474674355533781774453573530537193745619824770698162607522961851978906851587360728223555067598091177759444735901704098232995163171113763132143676007369676567183335189184282982619907480729351310996127122269611531077239052860389774075828680469117918128210613752018260769591099227277906148080570166696316233968928902315926263349441627660282436151736273726399946978570728619065277667273278295587304338636778213102984298547855968419771938595611836176494129010194673261207813229672201193180455748148694734888728773102578891844047643483281642684832464705193963327279964137384310706180137318703931557252508523264375359527075136241158494311162945275240013457518258323206291946277408606307724684872981413520104532788728869359886270464),
  (1053952269006803778481666850984447522288615000873719591432080415304209024287841356367724534, 1179555369117572923430618692040568346572439339404115982995881829365767415689986592157543569279260200002789904605920983584517763575733558566315527914429919622735368085363655963266793946060228111509382216786418557686421603326767024281927791896180814461600564785940452421927602566921880063246975113311074371081253377771304013174112675382329748615110221737161105962719677587747635698795002170636747717653667417562689188104058192052878133042303104131891962931573678239721239713480395457025415660806305567764802595860018781554745198953760344017834716398410273183226896473267338804844127961601764282238131448565250160593356581559210767628086451714664696432398197278758880033160693184056100069844551293405422264722062947128486961466071484733340239400642430216536366466445465734422899536788166888173919427662163275416064, 13494446496211572612049405952758657044568639248806495238157986866697139504428452005262327468933960547502562489184610537135782352175513055120867816970357825965755708652750808824804215073108755396510467971719447171589143213594817207286626517590456888571228532947692315890658482758526503281497148767960806186295111637240001197406273583527566544873204661952213292179732893612330185291973867412209022770761231809242415502172130828591603743223174768516286350248321742407542601964924673491422510231958854316766019692066994910352336811085544355278647247892027549292670645227086338650954609962701966739953693862388202203496199172804958010382648513300510876841997839403872485651402306034400314040017985375208144437197581732600615474259533263078188253164111035018100407870518181114259929212456028004690745037079541019206206122827312627507673069762299663759354695254016),
  (544817605613771500240701144931364244407067316251751692657237524591682012257899146417012736, 2303819080341219117557565909118585776221093370467110987200361614529689757672681789845050852731890668809649500639693311907514492023571351797397764578551079199784536608791661133750396883954197587119305867865888534606925932908891254816555871699873780682451710933206430388190964699383077803980623118746597803281970937874041663056173658416022014497857436751360510889249003973527763714652055551578740807948037317504750134735108702508739992168448019990185969599817953453800873373334767729822073014755427718751129177318878926501195809467330417318423589937276263347457581006798260507320247718635375009252403572929249098481880980877320820943252481317395014038322631167146111212751378837330732427750404543406856349952381914196037512043809292951494264448623170677893540564802628781384958247961754540055124113484945555456, 945336967456218669931931894890330967088726664223070449692345561593538553125181494083172986881248889969144083246292348955659485614999243811966715505791977646186081288192),
  (287577161520886953405518545945723180123110379937756368754477104785135391943333623516757889, 4499646674750945070630542612069528489183874657933744700090531192914242966704300113192567597024515626959982676035578261353265023883848734469511813251439344558682486783334070161974902053882779446176294131094471416924295875247577068887100770203783654758080073242766207984713855020321564804179032473482256500680823627633978716579027375150109980345235186546806262011483812896181460097816887114541866818038440904599289021626210865257771053539515084058428415704478144207273306072385775359128403816698555495709404817157282683210681668876977946235675721774855036102716212874760996975658091083120775124295760797583469026083382289983073816145284872788770660793172940654915166714972220105915821989918100289968126095196918325533952316443702691398191517954385672331246875987509313240908274503029948675015748621359382529, 6895688413150965561034908585486392443485796806720102587393950983232914829908840751262735044955985725966259100922603954002434776373529362666067030946733484125266693015579839973719647293913115463994422469136254838712022935581439569257566516773908829856311856710259781440636681553271951031037809333628865513778073105072096710895206683493061182058841893223091849119846116090251207222193949072149879998055122061826531699906171546509286825934681779392952447211027865548631363566609646032244582031646549652831521799712357523520029775288959634084916687764498601983649552920677703242030363468618860952982614443873262158381325194292331712741885384815192177841318601225954370656726281388568499743457624904236800627388299299573052637212978716770661436582336856361139237922870315749514713342570209271436524253985958969718673089374647042313034986150408874253880547608625152),
  (159765089733813219437595045948132481070060356864547619305419673633593372881816461512769663, 8788405871124421241998839013592358918523400304322251678131376366578995108065781333350273217050123452986040753299772723266954202494720995090193309723053818990686378746192862297246680788713556443004116956871894784207480129828047608461278459772340874478180768024442329649385973325622749757478835917461531896162288305430226690694622625956650017874815599837137971365269131545409677319583220771430889952760617943609488559384975403355382612832864261022099371089935497069632111834597795263812325118138316875042962520879208196661041908407798976754725765868673506807011093218763849936679386742456793602965823703926408509538992200887397368508113487986546994247935223374995917362993997568335825734847909935260387216878066185172788365671220011933286394635207984016033206365236548366884537882550981221761165658685953, 6909182911024059425603813886427981651403123363542037106816569614485482765189306500074088929276391516925155570894282191243000983630934390049878806393197460175085680157468153681702116835959712439252730579454249090186819205004587887059310607325268637183565230866723987084929787027897142352553773525016355499493774824971548819012068089733163549095541197456688605713862906124021032460745644868599391250589289868215590990540922637577338483422522423808010378819558785682383331237795203744457306063382787247907448363908377835156087316181230915030446650574547932728220395756519081852607027567322915483341841447093670335119138513596697981940432679560587604369848161953665961165023506101773375726846821077106724280356351132163196175355194589155481365702474638523160092126319916011256533984805365907961455475449759256193115465057550094750423774852520552034299771353038848),
  (95859053840276352453633295949337131543535345327943244592573804255611507209951493633441793, 17198314718521536161839456842483664098886129264785958575907974884338913541886153937739381488667391448937950014072550161489222648326437522963583274389188639725831080982164446313760138139209002118784898009395717527619983113694051276435702459818777049270821784712318604338182218208800432436738969092791722754746627054155421381472718682913044579189875331338900974412600755104891342049424103910507280718273633735114471363831087233477005554188050480290159501286651932515561130396276584389294861145314575385887107962431727753541384407384787612637448824813720325459300805852779555800414694468263705739249523112419916381934486696963792279882614441580649570456714634435426275606587705428722756212989420747421128813128382707525347815998101500294197161396251086152071513278289028990599005145232429011753565683713, 6895688413150965560285813473263191752187995526636306914506960341679031401807112841124565173984512134223356072530541131079590167870096165236918790625248465359988480834361220381843768004021818378392067369231346586972145897172747982934192028169609460129367666905653420308578847898808473021395664926832796943476753308781796560947541654768330310970730591015210198532515812461826731354438253216610142484112663126824098175386700984316157582303596418785249394903287990950023377946362102380640842466385560493340052433945847681845130910615057901285394354578850034747808669138421999307475871396615323224784792179548611119867069444684236654506871645958676494800342840266313348419434866108215322703893199922667624751167982060561941350978259006887170955925064933532927372592084477613599569735586653792193965476748859359601641517658236109096211894075712473543358620897378304),
  (19022613797074438453461389914462134236486214821784153341488301492902970854026276427490926, 65478476969531381438692454234347129980357976863675942294856872023570857991583288043355002583467181618674746448224834622777319086663836130616332880455388982347461244265672705766387705726224182971977530238797425868252751282606868278882780628278907534755194006204592869573530148632811477587726867490521504767292145002266102301006256323263664224851296055315686166526545802456031606193215322279579573568362934734960147305480566611897289638805604970254683707006635253378550008482908761386269356195934325359051154803662919316042129524105461640727450512395741350463071728897028947248923577022456577333304844155454049450363334697453885792439430116611136955618983651671210660311130331946263379697931547087966478340537206583868279066416871803936415044462348002522635676888037670120404993896667995355480576, 13494497772748392088598883772943525753181689473143931407508205011736880097826539216652335700855910680774641181581445949638123803897436889271065284879238249025814424060161509725578634210405756719053729616696430573797874846498193749953698591577953190540576737488829807249495190743400208110674116907864517164932662951587739423289397953780254964439843166546718691715545670223371274698226299791775435541964069179149873593325616324061528517381407639501007511946259093916891403803417420772636878115705847697596915099834416785397580183432118859649853901146697823417253710026374695508121888785808273482646284212363349396408858279087802665507417044796361440407655341227274893504574192785974248403673368036014612245435573360991176946033014543364467644402816824026934778628431343244661950214418279928776610921712545380646263102664207965518849285563954422712951002628096),
  (10568118776139600019785512877014933537317139269362308673588311353929139312969565499038105, 127888137230945130857086945758581032083331866276237842564638049542761840115798718693305391512346363165074706473794482038986222632996667971365795746090707238149132882536602305252019757338070658691934073315329726861961263501277494784051719154281376623588149181960728422105645538397932960151049249623625492103050515908404106634537476855815918492505786260267232613311623136528938400456068259786730088501482482998185896298343492416680980344312431730392315900921896524787669095928544518263468008579070906938961292845971299538213545574149789383814518775039852905714238243551942054949023326930791584683849388486101554532977414967678226147670024809930274089162245757241804295054366151876201675305070708929005323747265718388129508072068272186121609321986680561899302477241990672780742261342499990667265, 6895688464628193327719356234313470750416103431893403610616333363132991767281796364008551615031417965128410048105530258130048637176987931882835848980389416275707329005568097687338045276986399015484740387807034504597610251489901274124398854645686805808861364180961805274265550657137499325945967537258561129738715828287711387838375028826706070970442719183226627368904247121216536992201582198356240334037786183403095958772374739816179278782585165694540825674902654338422539942616107570171117494586114754632147259931212373840350368601345817251703119184349723785373445844873004431165648478724340332485704003493645354855589363914230576691465032810003643027114656739214938248200356283548223021714680101969324579166767648634811358092873991075108589236913859704214247759968305410010699476594104295638429755592919728100265475758163346639619172576531041424043944534081536),
  (6340871265672180802947579603417142696203041326193401937782635699000658145367085915078664, 250268417858341193345994023056522418732950265691544806254780062238214819963778606075514184309575556657378853186981764106666257936434645887344408767859044576257664991414603179489120680089970580048143304622507835807376790586107535267028240893753331912779811244789479117045444658107782567615740224502558365956200894951747570958822740953845175447612604727761579024338630110189993256202875352102185513084051601132418958111271737081335445230639295674320610174825257667570399439524295896743116004914273688750247735329563656060045053805494823644907851213593839890192134462321437516504019397596521198385581783693011509420591647067652416802824962939057510947804078905961766670978121964602195851459214773988753593237158674426969346945475616032851328340118625013246573622624797881807257267076348248064, 51376882293455046119435231933468677112224105684964462996123454232694983140605571453177846235771386294052742894455909005277533355828867439061721806913673223876625295004309989836495675239419728401555643855979193924558389535047295860458147651364444338154100756782352046934057100287004533069506174344517083664614374386731595984592312923004905135395963123488564395597155820750429399093689167911980058471426340464688578558972698501353274401179846028931979294846343453179344433955812252818109718804910784347571056736386137181672617958514592387757635743563977018272117323523631244567460229001883726693736268286347959546408262899481647969779742226571674339726445183336712463773825754607211365420376832068749610192685248738620033214334227606417742739269156703654689634177062443771975248339603752583944399945867297926976025234860939526468554693719703994708787200),
  (62695646402200027820198879375486545438420817660541898191787448476636323841388717452719, 13865606728797656939142855229685257900557639749377687742479999833717843879877563746117062046361952712170456194025299959676888953314412809223216175783278084677420940639163217967509423868899029049052767527895635342026660907709232406549428898045858657719513845608642840641780865233625408608773288799730879209169785123405852018940443447461454375356905926145386057237825730712613421921790701954725220265596766448272476795904106598626745355561233482383697800934280006536260468790764951259271678545951890324453567334257906863588081429101956441902400628843666343708765443721277025848052689699883784828241655292109837473755991161194064083400589171856533697257820842600072503183873936146661858935816398318764162194552142668162276249819866805849210897112439611807402113937318831456769, 6909182910923713570335899413653703120496279217486056150408146248886269882685554774527931386768241796929042595773250024576282292924828314697551407840358230431309335703293172057935090820279369520120847266966341962778926805343156994118556584190421429664705177856703120422303762321124884728562919223733026003979031707134677994994643389695267347264384919328441397544693715145776844270930042869243540661575886248674442315597258745602842554487577765158518187086827512494931793062329071032471729711509597064882732045930735267788329691854011508174330456628245053191305614628547290522676568457428260907055552759092675011204152165083654609942424656545736925756127139074167635801689156434982718227065127685422929386166498658265040151351694192758258788065639234232139937181936248632620982991698812416735470139159618821870717485542616963634211399479908802546083201885929472),
  (31620074661339637771106622543887544183528420837299099390735396009512525801740828660434, 27081263142182925209639326528319269817735170563440504252845477735190665820014021850364389039754549771344404011090995026517797683590543017108277014094094268013782302179122451605974607262772372301884506210050687331023797500136251322865864700640738657471893354024548308310315665037699301812103414741596110249228168543787253022688183483671960626132553164827679696548908391844945963765011559147226712067083897353797551066703134505543986561823102331637445546972447819334955234614361845522099317783983990744626225623392159999741721317939447506332881417133840962117044588671337834398991095162733595453477991339602817558753942234326727569127882903756997204741998616352600960736460808646880393667360759209958532751233720928701257202269786297424419097772540676816218050606621786624, 13468141532281336374574850269586146043564192131393808758966619682539485672586490293530230799048233524237826454587762822665883663244092602142125733979496005072657530778379756088993453781719898055280141225222680316869797892600592262638539344362188885988717473550184342970049028040886138843527742318219811295402301229071039715396198279050581147432291432747756410113365679544689056956138308584621479037330410996379220222283098803065673377149718234565243931690514815537087042058755108672886994981503585979542942837044199890640369757110118049529073383876200546150075004183487340307325462020509925768654137203101455719344088428404834233426129977640616804286023070252879810763203276909991049340576571724683031166962872528956478381786153147176630743482749814964510121091527591428771388133435560693013176144469925040779047751831247302921275104169664971529517929594880),
  (16082280714411223640285584637209378581585814567884435676938989939132383637854343757693, 52893092074577526176014217465874054571293220954538897732532270015583937622168390844575820421000875137666144256431718455662690145733256980983861249769937666072669318855471812681992128814152756605186769923355651831509864129851751814868410565671401826362366180174051261075649492279333045900463222106675815482911289446043249748183010374093180888157873571997704645602693406107789553492299830968765708636848637378479075081896504485373788850312316949396970602164932227998810563815875482998135573871230962764171259447417971444067507764658083343055628839484451162969041711703307280699480683206003439910712694678248285813904100256422328244167141390339875183411568983541769592876591805429641513963173283926936518359582671126733307553822304209841463401087893935880027053131825153, 6895714769592123945995343733379075418862005877634215600240007643509923018223927555617282149700499051415857418492526760594789154083939491518675199979995969824945071159114477721187949475660087485603680458632803099648528967729948962219909129263479809302845294875720908567781808735677201145840783735817515806764865179199367901715996063985746163778522243764543579889535605940051011892415786358183361927389850147323669677874048013497435524349599284296407534480406027355046480770547997414240121096175258386978828919600193477749766416056557275481237260488946331508660552367152978657225435942810407737588952738572505010040000113346786247331100567964648682356006799851834646504368107001141974979191739383417158475211230077080489641188388281860611606937498191743411784638058998190094722543228968204963164279933941021400280008132164518627780701960598162519075720047624192),
  (8313383769895033687674393236565502651301321586102649824594782158865193342436278009856, 103306820459659606749935608738515971363773019995996648327298403913855820621816331253015107259783726616964227528378353280069948178198501954211103781373788583302879817925899104713866746581748785071187796064461241412448984844937474028018402085562449737404369109115372211279987590310483971263096603418859249916437749594201830050840413347301677271816589545769917883092437723324653904533371285062203189405157108779071375159002863612323462088090801969763443256618277432769658996883055201885397426137139645734372896642604049005467652638056440266964108371539749436554006759506777416195684725194994800239289114808118117997884038383033504442247232667596620365531683342951006927802557765127049880420575429157486916364619267640119930050477158399502211476183193835347098348814336, 945336967456218669931931894890330967088726706613446154200466976914792105954088030564847659044578316564787053613622076517442959548436148610596914437289468355676242706432),
  (4388146173646047275242122197547933101778636497952385389165999301458328882513096571002, 201771135210648606819432082533513001980208675424519949858375433594214476520139392193270191934037482541371422553073546461818589318012910433212410895850787211087662571614221958376835535875217126061736264287602463254406775734903101746663132731573807476146731510607228986464501678317276973111899402849364935469800552488523315171246278614817916717447509078422647382431786209247283532724472098236089932817581004413892184746637190551504496156896888330594563089857376224198903562226977954419577402870873450397621273284995141151652540197115955327410949926666747741611992052060089972403164793776752069493704503145177220275055328420109705995105743450469290324582607423254882785860162419691833898849242936090228995360515169551535130631197148372603323854819866431609162957312, 13468192909359616334387262336940731904402457430819621002118296287746467157976502082776399383689565156548648529101758963302613475235201918069298456054951549446783435299746059542093419373287412578909342958577799176676821147491124099398467482955940544356737152272694505968533301978555210855307984845377705937400640530031754749553359080235418860293008315135490477431978968213534074327424033954797815875026992084211006115282990414617409992550231593432755180064497690261824017869189858722026890380364053591936422016294503397478960270372504006061400145984341968572735826110085228167487732549501823876499660338206356045683726226483076422669509431348754895240876855947344610783974106548908699295307787653473990947965841713072216193900035363170496624342221637353927482894069310074495382933321136023155982162506489281918675077221879576421147347096480626135265836007424),
  (2437858972493127459877157284907498135532769325624061347191934543340025148479778064263, 394085748834235446158383616189391536375211677282669432259756295232467776557167983080868776467677914463334682862394699098523451103254992991751495180284119241364762484456013026299356630984249021672509773911338689926440014071546619190963396469746618634034027233270539351017247404820901787176002581043931165449101773979173577191679359979386553681728794757902204574403693178306038446757102669993599181302464715248078946372167761638976446237170266318147419412888019100258358703852001569416162236926517999841935912500275236036912746991450587565495255605612877970810057104053992841201662878403693227490996921126699958730770262223011039209029295239544405473341419962808008157807111455772067183651486634459016023841706851617022463216921350612125136701159621671986135553, 6909182859546635289628454965754208782187355737295054158216219420890743575425586642256978167347046515612063202202764692884992531915973623830581132602149575301495246748031581791899332753034302641014739301164581539020294011107639444710606205088449675009411256204866335392593798736534950336387479655251271572397373822977391029959085317633394940560724338381720829168217982963148541645498267056835169013000788381250517944637969583483703679917183034329189581750371264085237112545756446217846532974309982745121041398013973859094884497760353231210975355396253227361181278663486578559366244869386528910181421280596295186090782338318151260198077069632574584579813360759274074963283690907636506436919909688288740995733151010035614735630050124982790643784634104485836338202157767995929108948658628259298129284039841082811168695816416570463553113983605012701668614548226048),
  (1462715371916667552194674828587639836532940951222516372843508637613023503638461579266, 771199104129252069958422991493859727099443401346618927499113007893540729858951420342754675549389801404823740888543311960822456947072210070519788349542890102462075999438914286590655897856683703635253376785712261439358366797488082619315737121499771704539961055776758998723125695359065268935043368875265952442145239293518184103335825797214308811292417766191551959727362087623523044080716019429092696730107161743728981925398749538494854066655325911835474405980730690108522848967301594000619856734447382419829249736278395344200700925416410909403414169420500074599235722358443104275302001749864202061626588765328816899507002986134436447721946790026400911948371327417320315122120280298255599507984772393350109316868143211489687079242708643264395113471230475239936, 13468141431935479609933229439967171391150186791292012497158873782416343309794558303280838464671390078872713918638105769242168407725181345435832645210657316579039689888711216007626634265949927537615128479135509148391100894635079333685520370465313956340867954103613186895151053389242655024076308595273027761101261015133574106566261486797425781888966583038728953129734093094658275266799918749082091259062950283819074436333356960314501647041749033544596247507740872910307334965108704874304538224974866213584150804560396662282157559690672197504703881593829413234033529447441825944399159017188852758442824563077949012543957794784641730026011941017963160986627899797164872966290949007299944472726993958453742897559107861055409066144878171763848351296118774740629164805286818873847123317685206759258639755226117595424474825980534555862278114650052343043588909694976),
  (290266451379215329879001044974715560230379569810357098050759155792689628781979096533, 2936156455159431254644093283983135689814441737545784698918307514631961586850592589571174554869083597009139061880511098520885775532132670572857363826927409687226930507889032476200997300664720683492004836189480479877430525386005947844491955910253127878115557649743452442207717531779168564379940049914873981146490505292433095831103916084435752711711735158506675623322177776006762488471147941176275528752254805447091543612275442311268153835100673840355503794802377286378523331777173528065204398464422574540022634680994693163936558974234029992840934528188682454500671717629413590373649008728901845733281917101918589610431630859658463224528286608471708900256458307584832917814962798087924868770500527455493476039954666666271082672027166152775785609395699713, 6895714718215045666035525617331955267970097301600390371453528891757173105930800137575775346546708431531652650187887239217804643099551215659676132233531922575359582912960816742316661479942745079388017079223429293379521378924043068459911289000478746762107751467409186649157335492743481319034902692180923008443686415578439557274064370772485080014277100093166482457513241187723238903187610570704761737183723814366075889457363851265098788459685731181797809905501915710043547089816931277061102414167318926654921393935381064474249529962394126675474524318695792100280828010344844775143130281169991344995626118046466151083059164747976772823083248777023940370180719974955585694975045483488086376951329360922836953729567533375797872762347010985414865603856775999202962031989813231544121164065800039476889060015006063185207888604814871287670596775396194850308274039816192),
  (161259126789330010034785791553184310438846546848588347506122217111193980525772548778, 5734702409826716008946000225720993278066914910242146400032873535163003423376092545458366946466358815297284137369045675573104393558010635717268112775048222219280114662523293185341445584550844636361378554704634627520144266515425227490349920719610090206782766878627328441649062062351918840479171220488126673884027669366215378084659106864934196008568689470688246288608270624157487525647166501514480354882053248811725116416518263552287655410372726773146962529382029044802958658756818314352971558782696038655748601398407736642927905504319423503197552328417101657746608058898431003149981502981963303352654766830363491362033880393892536140882200605147031283536121908561341628397507225574597238924466335881759059669575077584138979273578485525212690777113088, 13468192809013761065015417151366827178595921225767575216425103029219919117546568942377701236666429379727727423395372729229510925905394884795022088849578863397377949212796145530642522578757514551227320251016437244810462288789024160107478307480911473643092020294099317440582720857188751224494045765944719542811535205675159758173468656457072663357701532436677470131495583663583455246071938273963907357911013870180702394250528849676207872810493470413131834922719488384226512921766316417290714555545799325016092688181155075430662235968193010268210327663879045866037413404814902368977695704723840582484766614147714596562007898071279519413940045517652127382209320775234035890841292849121435611705726504323867863483406638655807036187508554596755979258205410244133535511669637649446184961044254561122485965299248216418607737674479263363529965515047549267610790002688),
  (96755464494392546642399468039598885097392188410454518822501829251085694437053956224, 11222423987644644424228187132292698894307834782102352145618376770818690119810324705015016929997021949936915214471353609672618529920293061685237292129968029089507526181423686140380752668466021761101591355446990104102176058581269466302062694549170339491604258215434572625162722087538615248954814179308280998333162566838915202785845205603432915331680325346190580990489845432948749100634451611551477615461480221128691083403746813566394714101416457817272313003579083325404132712646868019190098064055556588012849501089491450702255849544226270318007065723040178839546681621466963491957693683199380842261894503634053414423169180082885404088837820807954361758487689241168680327213431165399964934649577355884569136884795823971267404041575585795518291247104, 747632035832139752447768579200325166966393738747026831757312296305894247535509752243321778324937597781188561891089023065444107607699022498393068523486839614269307876670493069084158720115288388697635597799552619237333671378391651325241422816372937749610297531240049708063478806134443658191403329522265748072504720971047732493982301520696779074427340222356164582889613436040574569922276428001920903835689263908918618589832520564088871031964620446800580254338600803253820009993166274129474176111930300027003994358973204964846287657423942232341252115606159343512188687397610692675453722257343639814085743004527680720659058776801895254094526631854406598873511897167982567584030200843196930968752318473893355437804483660770183053920901697122906277742831596003605506590319032492469504846884081515994519954683935409911326186430353108406555440578560),
  (1897079694019569887722075232889838338314048793769522180940453327593644761603375103, 622972051600153774268100063157408053109693520711527504291770245000832546861719265390516344812753669703777914906914529102702388170292618569331754765249495601302143975268243915978825508233994340227290855844392316932714670512258675250642269917090741941043933470423286080665982348146972156330638907380749376492052704566006463013776926559839224310708082932014846066831278748226610690306779936236801019171219931062996676845117065047799207658449097282213439186815626390820544825240616031074210882344675216355845928107755871287089720702514682659562373995610745471370953178430182491195056625232449719613589117285072347080957998511051107141158718285079534077974956047938779422967273479484886853428820822142008845858963749395957662620058113, 6909182911024059426352908998651182342700924643625832779703560256039366193291034410212258800247865108668058599286345014165845592134367587479027046714682478940363892338686773273577996125851009524855085679359157341926696243413279473382685095929568006910509420671330348216987620682360620362195917931812424069795094621261848968959733118457894420183652499664570256301193209752445508328501340724139128764531748803218024515060393199770467727053607784415713431127298660280991316858042747396061045628643776407398917729674887676830986180855132647829968983760196499964061279538774785787161519639326453211539663711418321373633394263204793040175446418417103287410823922913306983402314921382126552766411247945657119610656611776466360875555573633430226027594802490227705323143322761147464373586987256714300705979441917517983798718445184987686047836240882932196217811158171648),
  (28948909197218095205259345641436994913778604785282123911694324578895983706539, 14274801829880269746276854604867257916359003970588667849440880518059976380556516677051520867277705215853353522250624276512658423013790578379049046728157445708683152617256082586811553016749455710590477340123492578917683439210628655956806778828636965826026353911430353013690733822150193090833780884859880080849596779203189182699332406245784037515768100670103421556601756125235206005922340871680468927568764001741069774852823813315882185624314288706353451887522310289152497563057401576703612998863956633842562520488062132147161676033098759778872298084090967823810997106747789010363555076782871785658333018348433304211874774337389683226961138190156087932440702847974990775177530646436140548609, 6909156605959979321352286257233780925295699899202100655401476524971197612146352223912850957232704580613244684749215227138899571169419255284924941562057671723195479662697520501455142036463952901627275588183823577784517560128394997739236142387231755881944144899771005984686322574064281720348667923682818134411064567855500018034647800921959982190891295794152790987467381932794596847900714830720451716238774972320035044617541368751944680652036439633850326113544845460035854167781348498933439332986234580283508738923599224397449000545493296285766713327166949463791245154015409028608039863522983287131957688272264806444593030657056082146367420116147505802393243920286131491888726257265135490251771975847617683738696285040275641281253105980367477487304835135947931312627645206088851070170540068991178653825078430489852889055174093759086294620783686054128706895478784),
  (14474898042553570767897319910078721545756536743979173951259835407426116738644, 27880472323984901848196981650131363118215772902954757676660930478739228048312808825488952748890316330584230325341411829893879350698693666039566277992061126536596816999524393657229409893674461125754620378864898669903506736316311194877845248788494192517047550483651440185818862202924260418757230024610311832234284465497466348212349287709403827567780746227579996601325397426730599005844164168470980417369171489716594462760097394988448487383095856896433461675804873582111127921041688715448350304699357611064731074237600005399339814433396916477969342934762246805571244780267617971617597683528794443459964459553042673276759234317377295132149382627181930661709831957067676670696507733369421824, 26305064080105000622741417401375903309738012651655117364656095445753328186394834736787420140199467917600247003474239599596142909844358609547748213091219155804777315686112113371702429724278600873392752806063549776964016756404186912141575565864033441314123010962421229008651133208104915770481648930388885786358696033350261041509524508989877154456990093346040531277057225410579249468549429289580814956572924943447854715772385863331381713088227091301134891276780267652187969464588327271653266524627198690744522460487549480756107600135332477474620587588980175307581667073060808695494074444537858867017234365791311605184507698240086038482980498600796522103566576113613415132641036435970583006882548716431624289977272433951140455464885648398572405641141334741473987422962300377114070845186449776234694640421378403700976287479460780697988166976026992681678798848),
  (7237892465221308547659820428427391547956475354495232575807623832758594100431, 54454047507783011422259729785412818917358454349849294308939096744624234820223145359984165826224729953821552049843734810354851356717328709469636487831859774591817470862213074713057720800971410399677340018936365196753526887378161389084931402423305579070266277981720976555606498870255137028202879737452008973924706649919782637201788925110148583072904729075854066172140858806370898509637684478249986715853102544775636815265495134310830810600410594541013054355635274699082521970244078131412107153960216847201957457060286661916566144905327156249197067013920434821020761004939396592463452805665155664194390961022430109939961831370807832677428963807765324757463808502398099440135279732851201, 6909182910923517965869640360446027265512993033211987677913139812792125418580844769563677158627290889914625154025050868771752303905620204146634798632890522239605533467552121418932872165140782275694982659375958806990605980649510413136179810467253328658746940911414524972325315258929776866328946257087717290987795704450058638368647424446589087589242968979824537356212723412965950989879978450155535995015918802944200158619333638575640138990849685451050365496418197209332669339304896605787018826815408206696183164809408924030626179485933024409202785757095727598446934138117409279709687776055881911491492096751075582661082308706846097016879152251353451368395993558176980476796720579568293140547945573693291772234338014078629604434541849738929491735525667710326365332477355147973025112485905583565879586206315011880013331095397049509049720239780385681213977687752704),
  (3619389676555177437534676277020267999675226419824406925654560718782878676855, 106355561538638694184101034737134739041238629917832624657863576666024246995438953482274062427676046340284914508640874644842568940031175621791484893911987947276456157794753262830470463327863577638737822312253009653600892556859723229175690456754246944746826259350164801345057164764466550273865658522556871312931935139852265338650212931163930302081253920955357689553513266014501628655375696135424839953037353232977809565670847615922951701172506588255058566413863265079983435907390276665244655945360312739235330480916739665344391982462039655053810262584726691936157707740575115266185235680106470891690057377996476448625559995996671475991659330354651465963466173582478902630088398078465, 6909182859647177132150230843372931178777038325922885664956433563956293676158283178527763369060690395297384643541226236226540434630683916055430650576766650908185288375597300009145558516651102394218047405098320124253508836749191692954723176574901069481800515365677291578553686625131393015329593076902983980217047428594435838302209720868838213287471414945563184903132798972356366442338726153656293295830564303208899105333939585645285219162906834748958846382355491648499011989744975181037896236323787463038000214442620346258734385367482430128599332403841893771035453836990183210275101623075564173592054000983204069103909884157685560997575071509402115458533077510331111484985300974211834902646092508284085185485403164269092757607777227955261883557439469926161227679090490631864077053950704225289990812871518926972739334120981274876354873235107052740833563797094400),
  (1810138282271464133859085407231575129854288208686528328034729049323424891611, 207725706130153699578322333471293380462817964841488555751793134855866969603589407075055076509928539250049873752333896791547363260578588611238169171893552366154820183211040012472097767931133641931423999637096603312343353846628434862763046848397735854274846390332387241438009677201744108674324753896414887257331670798195464707077493182330102565632289668707256721249972262742143843878864480390996921387893542279603278868954367624772293571363234589983133851101623800002638151347040840076135459319868909931927705552222638903858450435344676068677390085426827390894503418533755578505036290530835116521871839810726345872426805174996152907841407496228828703643162244315618295179114447361, 6909156606060129190115434442967988582719436295607310334736346558271045925949045993534898775019017490723983402204435202924917511817783227276918627253324560781789305964997711962060883503245431690055182055902728359444700230715821661161800504824897882552078021035059445084727276196153580622350574895424969967295639398325683867096252576302223546128186278627989169846648433842419684630155385457775338637793769712597727408482246022101384586201137310502638855556565314672087419614454451092088212920281469591789447700976511435696586657288141995922617862606326850612464974091088333259306379083798669152176731363419890359348941202145821309781254965217724875955345418783931579013782275300347206134105360256156310096678422087763888764734012713812488946730242871811921856305328430062153537695034834233032435730550516016784851752549466960066981138213992014375752218571702272),
  (905512585104931347696784483040395301504188087285341414570788864641686009725, 405714269785456444488910807888213156615207120802743052356057646553727365629711615682015277182209341750362280260937136891873194899810787416738954387342852877709411525502358592342300267440157240961035292998308956325885787171731915420235881107009709655907389319134759152811684184252852556253601614694544422186097828950929373338638580508918735410244123417857134631629282701789511724971281031298974195330823296695213110953544023315189462935323863293286538921268364445902972959172939771882259335484155158638855938479697611807250958274082873163369002719778563667748978750460793882866802923401867972021430891494355875627389850862984870803272679709593984768702126725012965629708468225, 6895714769592123945995343733368195940854565251959629382592837550609931923248907349121647261158931747578366727874186319803448543169876654246665981805730503582146390285638522376165203531754540967853213915583706408515790248543011159409514307403899444082284120461842369242164441504011272797067940056060388521893548520534134115610539313440245113472907027148836720656147288021829770574390810801008298825211105612220397476690696583542202643556945983632681201666411806760237910000779771906451154709866275627458719803426719493977570470803894821858328324556546121959100120281159800367644839500232458836110555185975166691289197082274147485570493105812607490375180265699006481724694851705386292477545102157862934359479884659102288615676349262572838297758084786951047661273519564190305406585236007671047852531429759755851880908692783069957075803174187145880668486982696960),
  (453199736521664953057705075987211470302187280655652950763254774983105574357, 792410683174719618142404248749939220279859629528574427469605129287439383696585487927266962001666148214796917044637566374190865281924479587723493776029690803964188042228983875110907165349244712180561513893722691977608833655027151258274497668740773562937901021686668352898726439102405460248096834154042084987617163671441424397942833304777375574448892943871955447483271436508875797016903023409494704759745291368507434717448213579700547984545847145039719354591494830359028844538000701312311893336511661711187386064402771530327511034059689760158118424418514234531005626940521839565311080077410230043998606279980841949788262608048519292303928101621958055111338721714383463120897, 6895714718215045666035525617331955309472012307407536187839775825784706656430445969496191026811688248294394463214415006725325760353392121639064392536409128009822996436104260061160593824789645293901446938997485399155876579045285401797063425047610236820371761966865553087528501578952564102039266062784086225241148363358515239064404555906254029421411698108506271694421792912393843632949915862236957388616232455092588009668293192021233127969930749392570862016277357487415818883577235144731501519762866788388728480026746431555846925335967645290405680400323205574711988945100529884932993330604268923013893174118462973807369578868498013216740354401877107277580069174054452730546585298348144400823177801654041058250019639389617171648000890821952365263486312782465387440344110857498383356257854030153902985346472997313862800920579574755385810111966740660224996767956992),
  (227043312230031755732492127468015505594647028756157968704818792174509326207, 1547677115575624254184710391612623805392322549639900265331610880330152747337382079438817040323031804352613638597528629075623026985294163599995937031989267039486211252168233573415724326531626328256867319925992956687404243638774163036873529098292724718342208521968484752139785392129334041326929822915648611322844639139250692198132194405521879847195815352968444413105071788336648151400075649954923171096226273572979206040738996655573528145542513410212604478938226781327588151111849650047531748272598619664192403875911495702162130305470312153238005120878058262126290951069491930041450564482285452777774929905372596809016119270702920095298782919085351948059102570465565344257, 6909182911024059425605276962819042590252997747183814455234155949452451113044327663889663500425951850427861773154956761774340337926435675727407439534418829744524662075223847645443238456024508221005337018739414526309041110240643973167678087719739130428793516045668400913805269784661370133530667101132435098892743836089455461128724035397126283949901245113571256763407400510938972076702521568525069040963525811006587311056930965556315285600579346191520041194258335434627188824848992922898656268497469823851926152515276564498664882095041387515783860610338825399121317315413530270379450635502156979432798532438539123252386316342675812834684027672851722039703027795379911939566282598138960501175090366845867122436251575497370550651196748657101255833364227581792673597000677601592550205484788464245802916343732955171286379803440630547996370456680040076328000150306816),
  (113961635734153769658373624863065376123819510523362930740301291616533954624, 3022806866358641121781605756517171653128521296426676428654063982755058485012710795344128473187474598726510365014903780719750422142230709921382170544375462873241921763853003542677954963190088818263421131805709593227354674093235103034931485585492144465921383384225148871179020507816353490908179746739506922740378381459866845149442825857085291022179200320873994473999188125406650175187988389368544498732530038860228626488595742821950931176533187897716984210227111881134011165016932376948700834161019464189102610425582590751455509869776414902113216173189995380845131205073489056653808008566920071076942235703860804221070984598332848155029797167750760585125338850749579264, 382787602346055553253338571288131859022959260569076366090942186328071208692811447032385356413841480997858714479802666902691497268981255509904627231375804509485545174396591192951028343375579095631990107747180234357851869966231971882147097996201063177551174536034316055651329109837096065716737079962638400008650980391746291480557457501223388105588061219052870722989930005358237366370300630843448346584526242679541929549458392791386403235561739647465479705087068193828480337129401212938612870143139190891753198609648151402819891747985978798334380143443858810563926609231685562961129726629010925167075738588640876343667188462940125425617222382770086313382285911520656087088732275084491359871221115740315707926330924105785192835661873098640471224663582530088928822708675675801793988554458353510493915529198582847525226042707335389812155999538118656),
  (57422529661245461696055499566984927346062176126543397592792010366631507070, 5903919660856721268072971641963384106658095365677408252019616272860796149917422816707876258522891228172415620524974624187516811804740133313407410481065270245236280286022726312867569693254199704553733972023332325569010550043180510874335233826735620721407680245691998063239945981987667921513150156225096651075521364858713340718687753631466507270181399568731705815707483948480022609887958202183681356550506893257746339575667284350687214969677804358832314262403218087320347739143411887782033965802243499393792567076152509338175991461107423757466225251015197604020338258719687350238695400296123413388781389151259542404832200824045427913799651691679351365590540043420160, 13494497873093865318000418735103929588185517350596773990001138159516208868537121196697765649198363746860375649266661357311367245753200820828330229192635040600686505726608350589903820344030300123784006887252607602154820175628727390789636782306715154737719042467105361747840344749644821466433858184683337106286160007244082412690798535095856506998891220044309425688826475139813141031818635123483149825146846199282399228414223752738279237979494123464426893317558678408775496394403233894423728889276089286591450060243668992162919783201415716285107972603992729438578567338256937709628246380909544451488572445791980695585227791064702182159292871855832950287792103854332872556978120756099289245960553656800333057248931069279006767682050140953531651791951924240409306241562879532624379503434820985308477501083185873415314323560806621772438698933525934383966931910656),
  (29152976624791306133983419528749506515979142019702419891917204792803619917, 11531093087611110819977921503992956224768801105144540296873369575253788857279510990257905146032424464724313114078518532120512331251911071077876199087413415069500717626489354105641999291222610307286592405915360113927828453816316369120079152091617723835657349829563641701279947557089924070809423858610309609616635137959995904931554391251844804980734340379425278562463790706326816736917050596918185063913224909638444930057011132798418948027472921236402614132552525479280981630606974166851428319157952102502976371253312493508242792855747458025733152303171211347707304384860905671493856358139262828178969999269916694887791650189081029379037652872059686660506965508097, 6895714769491582485512075095163040905168548647956864745496277879930613618130589464886564394464447906059945585784130480915125904702150207682624790494012196028527332732817203986538163668500487911245731976658436870210545443392697336350565084611043273028150694412608268657768335726057306474318005246131583308636293204037260657242003328864760139012250132082959450904828445937271478942866080834293105702631631146105151423669904104363530003531170786382543658288762548704047624631982285926195710609305263243271319500452131418857836950925175943137407361735310475472571086774730356403972456765646402094401324261813363939472274903436898749399059422697715712610165083291751881988933369077916890860880122333653854055265123928651635281559029087777366769438168346744969832139208275198877755271731957544184806675355399534725136689679339360290735552139938348377556394398711808),
  (15018200106564228358766169637179861019755732947467226527483773796639833983, 22521666187067544093168143720707884078710158714337734914887342274213933333918596278181799593247113732728529291612075762316433842754387010826327442925413448081226281977675531538827444068299905744177130507014345708538897487151109846847868086880206099617653323609096778201057964188465592257275261059354851929494196520885353931214301319317995315338239970049554935512698322735600963870080571645035268407195217946984204554653931572221614860790842826283816337302972348296089286611779226552426172236981304395788333656706428402362476747445619079312168059506205237604238037074591677574045253745607293593258265180305926135374797515960382616709562457595181221332895662593, 6909182911024059425605276962819042590253156064425505308918086176073221804456620363595165200313769541616826880260070118083773904681816626688145237379592437561644509401192991166531743869938906496705609880847181842531928732053058101947853065621106819713799683687009732711790527077529480745924466514708573844392144856066218228050725403788636819680505887106343852846922367821084476029176887838697802142589524914094633408052577886156904194893163703058935384569570228150645239385158535735217167604282056891079662069952800928763244345874680825615132231076705860600055627902918107389295308815750602635491224491386378527819171415399678674590561361400486211582237570002319196887868387727737505253430652956871915993378057861370103489101325132308233331828153053389223509299209929097888698234045027363185173968049472742045975690314540060424739167013625931302030614854631424),
  (7950811791502748327695910398547308703233289944974891447371664816848794695, 43987629598709569955734813926149038299824834591245536062181662925701060584249119204823047876541728675253998583686699493079059189094778963103698184125894526821093611452960469232876082407184039431969171415681914705787850598365597479900778058388875904673695472653501312232959826633987156192717524715974584178714022297948808816109227256646402869672534022812813151153812309198098022005194406709766091403757788449210607622472387257668816119622408282870094430913569771449597266232096376923587449552488597980950819493076951543961445069320039765072258286705725611189161960313678046481164839391051844140921110049184427888466833170024390959759142252187937077857616385, 6909182859546635671666962205167776143091021721920121027859873893276975371039965294292680502366206755944181457251716182002692147829885973341876485685078374204790211372679711108001673547962964782385864183852561321746997515314094243641315557327273959225159278469230965363951233806055190034508858483098321996515759240884051003179197649956745735770680486858854430190563375310025698667434478600441299084868520410803936921965913970502588762117056919634144874288391831347211183536614273255462790109689707980482967274429484445326057102423088074893131118275660100838055507807305397812869043905016132206645472757087896063553171829627794278824889921340265617538360898613592171614501355647607412542052310314979089097702522329435530284997393723302102058322109295755068778885411975479487379395904849147925589083643045740142458677943917227884044183615670334226509137746853888),
  (4417117661945976529978445511435181788124548955634585414073488156881583989, 85913666153252527585577780090962049023401232365673994163771106778731925399050563237799515186224254051969985714186460706790903689975923455762663914595424308689218182330365800546689924372333608578267248689549243859499304251851343769793903581652926519580179209304185089832126760686664286355700766578368006855083935298211904258749474792806089839722864801851558000935183349063692814327779064591615734586327332513598050794588101325463943998980277883645286632158331824586901588003021023172148732406938294653406935699994984449237771175581540362157399304831538468192203590464637161875613600612445931435671215413673542089077623147900773271516726316027754949378049, 6895714718215241652540297613943843485393645400497428579269745854498043364763672900577631679395003598157827686231822727693934081836613949252559655284390637330514417535940063453160386670628164523301189748510876174815147235684715628690610112287186732568886578717012270233152792512781350734508767212830035987473578988109033812191972188878339229235822227125334598270295973340403984659873117321509905120476912545749292183470559741255994133123382882024446047406174338612425187026827355541652406637283352093777661348909346058853605962819571263354065599104860991163145008490890171516512980386748611059982030858529939026462916429521138017634633094141384145331204928926727750299204122259540734032864360171264704973726997212980231244959809938619170073927831487550391161012957013482787281845864228992816406951163233794619617800008621863840843605554911395210495840560873472),
  (2650270597167585910027551523421430642299274133656893298678610989484932981, 168127222478470108723803243192368846054682836611763562173661819899252237234022922203326980451784479309773608771396190438817195036936232744497307170411232983098509661638246111121357318429111884516599104642179637184680937131033744390890012207052065790130372008407334126048750528947864970713264711613565221245860933812980429861036717427723885784998305165176868513537931055899910146796105348757412054448773925168077938366347780725128528944521679911553275175062228717052667621326178297407537829796460398840856381097060550785758915134348604006819289836011778846989092226424876780754842262838003832814832052497470383259463358303236661705000123359438984970241, 6895714718215241652540297613943843485393645090680133548333317615041471602858180029518113267503290726398598047251641089187297304300907008492291460489077606515187753734709015903775684721673376362096824319675879283212800870710566528041961903770010965619255964375133682619719931972374427124008318099170374226414209454140187107753935545968472196110463690016772193688917532147420254308260890667472611556332352120220315677761404639994585347683765687263190950294281641933072276116694276446686522677594027345340791198110562272853506977638493234758533362107186124792982647042714822672400302334088797293275614417887150702842191431606384023043387220197622506250488273548206058843558991152039784953129971518003066370017776268343711837774554746227773453247998554815873477462016574876963009878564307317677429107268357336684629994355833590870051298979800146535515520480837632),
  (445162692242702754752048675931100287699699970014821952020922912525628907, 640104252248073939837778817841130409224577666803447520732134231054055054760573823270623756643891633424986161933220277259573328052436550011212783221719431189275175652943596659457018962133040162171048785262321062194784869470575652571913340535618565188310457240272672068640281452561830317994047530786602064996077533323392916499236648517053977888209543128239978931457759943923065466828940641443516177433779861192190018258571328758592208995194832234735853039160280762272140734344932776062174493674224699496682828354159501685125313737124211935969397857940348813963787914530490864664305927502377483660625225707003993736395178778473881378362701333398017, 6909156605959979704139888608859648208845211701862621429526825744657818162456277781252126992306142952587612752043242749729469085099623494137259659540629836459909553227385442235177572507459512156381499920840450827946799302385174774399888806021678157919051938174080937894673907801946707843265605735847269781226304015346203459986125772915159270190443546623254614301144857346445919865121672855115837451524421598316365263474339703064978186192506005185905696815539304436328988737590888477744081239326956458644244147647763003220375669184330950077975093311937962682635480266425341557476108082903716200734264617910534920731035208929557592562581148995509456674457899401266704674147458720154214627889373613050906540069265154863520522744473777066600707959756886800774643625917724594181975247756878973604416984366817459028854676488950320432837475312451823536873350360989696),
  (224306809145395297901531216064579957901752081444135420263102709908239829, 1250203617672019483010356496220143888045152044575797008741707535606931709224449247572284592655081628637678777440256036504431150965840266878962564012383722255820230644543389120458684868831957942318859393321445556294350873973019671789282129466719760556944099779123370666944020583760713776147116477138736411726814078104173422616121531836723388858875211413020590666744745762950613873680268908374464411725468259694796170124381355998867662840337596646316518625257062651842701884792335445325433122877406677293770885031328389784123610051507778772163658041689463034412714866235219277002032090076020086478226905760071636216190504381473217603986484625409, 6895714718215045666035525617331955309472012307407536187839775859375037202905592201468241700468689899339049203854320911021275479153500846089451697217283736950353458371621738295239133187264542003671544358595812558663940055754479534669262426259428142937362810932457003940515100291195841178725785050950670370191371396833733269117142986402966867471940310950390829035104492667329359242192402825133296356845997953155799117723539082237566432827352448462415099797916667024766656195982867023449624597805612047009609580336263053024552607980526594545785219104311082003607683945537286912335842849033254226650452744356071318645499947702814020258888759133067450107325760369905231482187384633680203294697721333902579984247107148742323112075624947158473150284321796148466171742708794075800754139844011690710552254975576147148020190510972042351039351927013748405574675560660992),
  (113878867596739987895407307522825315706861092537403275703779911703741517, 2441803940765732317449345155866026059736976687375673344456513109962718889782501433512186305010238410435646276623182545393425614793775095682337235822093372840614864308460785548573129317573051630634062853166673883554823960314514792917104470095550375492607972437100819012852475592516274739500683238588221028746495569050988059962495515515247374393133174311531496094739655639312166834470940979649628104121211851380423577181204257052573081492563536008299669406646711405778314990025160928285059583018744099482254905459884525605841614246056479716815274404109360913980424978969783743685889034035424029408916443687163065141280613754371625390233092097, 6895714769491582485512075095163019614686150359072584053735392418923674810349499465547848361190994160858845114427266838655284852667822864766568421239956421919193684189893523026380242520847576086908051031966449038035382545155031196308228500061856567473992076697547454738218473206588743323025843048632463242381827842576733363160063589918884510296766473236815721247368308196254033285003404873032209018731927437114494712123454630893543387292797472544098762832004574402651433831980981238501981273210278684500192441425227386830434586460297236111851271904196147429416076153793435617016162546366280538648412620620308539078849399983602406580469764023246061508943979939024534063140371433807753348631590629653882276532533111112253845379168705006846475255001130283153076306650614903450665940487186237523831158565120370632572424856674497893000260883319542603222466930147328),
  (58664896822412339045059375031632191824166538449974592269356623179249663, 4769148321877335627260876443608360546712882906100423758757206648326330535105444959896448857755226398062036069212127504680057467512416418118042911343177407441331342289594854130104109201544495164596311762808757886176647886591067420665279102648777030666925444326425469361340909794418708296189416927573134485980011598805792121203214544554627720011904388905999071967245134685254327028477518673663472831529655265723779678591690503953985946408871255192563747623419887905877441739966454428352714541115935333874304169409180283272481636210781343294173505992681815472181257219376996594920721665111639526902262608689263379761993569091795045901926913, 6909182911024059426352908998640302864693325700105623359384279730986886492121184165394131254907065275906927373833965763758089891820774431103513840515444148540401732856186117869298470918976225805090221336194147966366264805521490002779454571184851964093205247430096297976465913219147198245896217891227995422233136590119294983881044980319030078663188142215447628303075615331159675811037125932247418898079649837530804194140291862640040281074530662374946503265573710753848814766679922765046598470373338765628184365181611222536545950409530449647765579315071198151286359390180789631677385264605369179643797283489896794531655398219052602230958273962281112752415837373249026645402223703946532789978614434077627835808586865250619894518450803630840594166529043473190265405529120629222769474307337920864151192559803339323565598318824048590415240043184025640327462952894464),
  (31057858560576380660459777534885875282339044505758852564247172944774215, 9314742885431365889618085361450977981898912995789144907387664381308982250279181468147380043388749712923839862970093206182766507793413558616697453022368491359080284846440980644882401029961453167097568854356626350440927707720435300545118110624673255565713402301420274376779392976962861918440794903833253207641830150924567325739151860912060484812863563800990351410111358857489627297573910430034797421822899306730601752178799720263478465163692362319114913251846468350390962724250858820895457331070959649832793713906644595307836377158963337935397257426869489449075681747332253040402475594129130541446943802516993838322489016533808639640065, 6909182859546635671666962205167754852608623433035840336098988432270036563258875294953964469092753010743079479640878785435659474668861525577425840605201944300926569926392743398213161482825357602100588425806338748015056665541192995886247300633476188310957587049465858532714136483656339710943174937562521318247399275076050478384746477639495058787530630543546696123065559957256320464384709660866918224977499050326597236863556838943486691397903073168246955180099141194360948063967639894437761721435937532179263065738490137210271474930074731123789246875819682056450771307859623638829555017720883729157318725140110852400075706733509173451800973576071120774852310877232928280170727146095488207278401836006122029224075507430792588981298353112403893669069317077714922135094372193754123151466402568406044339502944192737829594578013790319858076361806952275086063328821248),
  (17254365866992114534720380217362390326180019244778282229322356480767989, 18192926462802879127346380499982730471209884256655433290389969861867079810294182715366126791447527721873613298254917657059556236052005972100903282037011353594945391589446682583314451316164440574620183425867064101840849066159884403065766592507671458526528402691907334765510894703065706687361057428600664102335034249304003737228137269575627438539040307885185126307867434867959357862167866149997652854293875790363656835219151300569651901545842530498001582390931054255026002378953642585914396740704537297928474803130837070448187935115749574655201997362531253743126509319882695038156358518112302688695719392562569773944098636111653634049, 6895714718215241653287929649765103759833815036177546629735939409411708052428236702376597733988299332447926676499359234697108449914108893315588260064595506200223513747063638933932732537425402214564729217537654040577936239152777165176695761759669594858660766255153679925999492674114290569571048322563073515118097583018646012967781806942838528237617607707894516114569749628404209220119683522073121884594252605851168232314617136461012512722749963608947022110560373029796288946807314440615984279820918255928893209380187033674811410034919697195756828514730970324634302979835564845564871229781695478989154684432386214155509123882221948937813004671880231820479324651230811623565418541991204324342008535428152531445065854123352092579891394095831966455706179806175527962912687473923290737572357964245460193723829805867409610325326242470511199851254662245715293578985472),
  (10352619520195261333757406067147957313520505733567417674986615352554741, 35602324192404497481655927812817870765151616943539786293730777009432992972137236006724610593421891401022959133322293990240333972018078012083583888352138716726807732804769387476347010424335002932859042611806800581698371791448774683070664966752192863914632539922526458262277529435104846097618233588765615813596831084022879875686092662481889083934766034028013576952997482896530852193130747451345770230836684783641696650165009604131368462196866800314986704164994040379704457038965109225163473864413775651274567965649989440208604038763113380887427255538020804149278046677894533468827728733334630321768796067725224826786117735873249281, 6895714718215241653286466578955236329364280332804096286372544634066946300243591998671772752377490775516852160212899074319082838573882198277584688120301566450697076446762809529205647558924948676517968577580837022451109414055402847250801635073079785976203481222839103791829122614788274316628659983703094392419567109535843301231009940911873631241012496308581356264948856633269510772518949154321061455860157259928915794506901772140307730123411255851621397772374170790636670405131529511489910660986533930360875222523099949971904167824897281014630249597486601201476354544207887290772215572280910132279624391254074670018439067996671398157644959619237941453317398844171629339891939565677094276037081322922662410259695547972079667657083434626495898106440374892808545488731708143747980256345935763930527808682069520382797961535516775629192520555576589828316937345564672),
  (1738969422737649659776893948234138474954139204982255920317765806834079, 135547347832924043180113683054305592097681918593557947031971678030271956814450756280018713841204173377274419294970307238992619408925722134848592170116843219623570231765716494188539031609423650347728116191155272416449075289277740593118187150868516997506430615710960193766643468472481235650978135869663728866320137069568585814007213147511980685063004317806015275251532033536388141768261482625729835564933319289133209388666165535030878862980314051928442452800051406809134636388196884412233286795324388705588856090520146013474325768133708194861491161648527185356612816496476254717997222684121503655399580830584674385269077836289, 6909182911023863056312902614581287130782011477283340612617430822076045141610507624567067117734094198877779622534354575930325547497514382230809251333255346990089489445003463405242060189675355959768695615315478314376955985255879689776148265501039058418192809225074381534411379040368618375468715521987907562050460735472925001003500986242906789239747829918313299227813803463604816280471778761196112683041607566112272824340489085303225169106353544640867218966043548961798217708432304142606522861635373067356099893979263181119150842666587606542949158801631591561652582287431454352776982007926638837558109294250541059799037872177340386075436207802517070035546341047214976845183524108137257750301510012640390712637319823388836880122061947222759708141717470092366775997060330523212047778717150696580594187415499172071266560397450179097542538667513525264193948401795072),
  (876251129385690635479125374245353315154004881594893893474394261812693, 264740913736179786503529169344042156643335078629922739262453471965867641774211797315190646011167051950412548166139581960357699728100339958188211090556963442704804799819219100661767888887144543606070893076548037967244500116379157825307072605262617233852645018220033933793493080909619304899310957741151669993838282236436639666608393298137265979170193219412613027907560482472564656766174345393037462141113917110174941423010273974170937583870352071065428602069735781673620814635929577741148489150702321886620683301479188843392715775160523245683063429342737784499730083745708793713432331510143517411329845979613065355815288833, 6895714718215045666035525617331955309472012307407536187839775859375037202905592201468241700468793205765423114626835356676679764094170572785959342728820317230453654335106191432673484573032417079008661607047752513111260462029033291903440492685047965675797046854728839177009961497119062676007421665199717880658831725469774591576145211938576037481535912568703947369320560836700166172978155669257802771973280447710793176666561374329869418595613491557787559639318272071826240850430666682639931109455500093973403772074711441397084124512902682299893098579437145809158781532963790406262723105586961099214819440037999416133287629263321316369193974443952907192961730851164389529836362724866242856788130522460082474232131660995220063280889408012755837254132118487471341076961930820993114184020935781415509749871500667514259348756702421819347427055106118182275712028770304),
  (444891982704990988984934962778972072197605342254774120704218378826877, 517072097140990812884337537476629414744095202328941815755767750426061358827921372410327270555703739977891696243179685700451997481672952968597865578717864735823660026016208361841824211200438469207119244113185379203253643577868624293559456619131625708363395004103721582552382286631620732911746303886609577713319755250123460082729648178036484019313044722462754683553606618651060274941997614480679802782169970427053489422338047272805580995340019712761429259421801869660774294371074097536961134710451444980594674166245191053534727827424288656993890692479844478735774405930713790175146226348990070695134939397562666311745537, 6895714769592123945993880662558328510385030238768884008293014502218012086409165374158174577489465108588662218766998987429059858999616062081676747748787621613777608332129291942966519376864495119212684246466939097253064684315605243763879847031735953265763738578205219876549602753239957999242282401309945845558146029808475898582916114523827834006221532954454748659115829396318190786801583677529064327812347986898339732882428939065285742976289273311430030985399237390593154242236791612924676455441388830638804504414517735817108016138555361566885179571079484497099664759940715607738665422754352863775823453368288373578104879069880921300304625220804243122186544639377567076736272324653286744995266401736601616274969776602322114762155962184312616336307265209138523724970911589326037623979441762649755055912298852987354874523862333388385304363654007259015315579731968),
  (229212409358370218023788070115672965058857164750951897425303964778632, 1009906439743165051046850354431119375753437821922680117686296880277022079124739709584460515447200445285819083811338210525700114898773689226480560493626072730026054297729786837233197752414347386084308235482996865285093102293845755692032112178828938401099804914889878005447514868232425173642159158165285597524021755932629891170382758822499537801300938077891746337427663929387440865633243171355504689774167067677599496281088673481128452566716449249114299174463551346129201405389848766792587891847598590520788603265931508529600676640584666581170333723396883801681090740895613018819210897494733148140333711623315922092032, 51376882294202678155267371685916445691424428548111776460701323423638492563146051982943432867221055569935997395444667077291626648176952909248828884296851714654178304868948612572061986399097987566294612901053637996951113654120549466481489327599017472827485242099351833430807820177009336826147597560948365423189945191589846721413561382646286253050957139923340413771956007904653715815727331190841363367127207209620889403930298678691261858911138012874530716542682029289665519694261651086604900789077408101557962367615071944738710999135347951724837580658699575643209787374112330134382822268216612452903882885315360506206255285267343108290535036874251529938780973227488852227737723186864213381607080236637493721393939188189834471519720862334566712623301364462510353834986552295518894688608705849495447960365931645879595114259081143796020627648763284795949056),
  (121319760021021492329164520352679081358539050534904930249047813682295, 1972473529790738872454481145572718097660029021322793297680754219649267408497975314596583275341838249619849012770616136039131443963986063282990143118694380495942181046992544366009842857503399037549221354476599995511778480457045672302736711359744892678345005746192107100918980993609352657270552007213390238520118192967084774578868953246934028672077847705226595340464227219306913382424170012015688188330642384556445923134164188395254372302199014374490625821373075409927906939507262330961253612447747235840984689075211558766855757972533366036397119908617414377536888008839893210756583348468077811935877672825214206465, 6909182859647177132148767772563063748307503312732140290656610515564373839318541203557205387487067492919370508982809844804656595975920092853080650820257306306158729096785576451662485944359517859367706501883249175842659127196152510751783947213435516265015284665628111416694525046467008355596485616667926059597469804642973896386702990371721140425419697390915034263524400854402847595291324461185124992850795774313955237751253956285583754430370956704954420320548074613832507293775104449955277435361621292036632065302967730816949471109062639032260733672459866344080619389055344053141581485726103056120590966527202416487353849746301293761881048689834625774790060031547021403120788046882395440920038000097128724370416451466670526342536034912684437693831092800062634740223001389039552114797847801010104066109523397275327597700991652989170571678325364442089127013253120),
  (67399866683581661869944897340044338968146614266723598522609760764034, 3852502030242168988864205561890860079379590067379724842613909187138438356386597323852218959792663946055329878488134106548782787729248391341612687741351679517749688616016632529899710557696210586852050578191102551115440208900538642216635173098301222351678275515409371764790694503566228548763153945397832435203385588155072073837229560620928329059424323021190445528927955622871667599656180486830492380405473681685409518654287155053033433748589917889186504727802909313579231181644647284401431183277670322892935285654835798142878608640837778343162219512034109987003401326610028615051758458882394944749052513528840704, 13468141431935480357565265272106923838918765387684830475372474047685176547868392537969736636062549598397646776603308480829921730783207402115492218160850115569571932016875673361824459121988615128036783642517032136276214629709409407919525971918520863032923793039313569763890086732696900492879196458434260072017668616691921263141537876672168225116432050547681537012977093602355136804848643512696187546348857019816982811173791010503954344701954138014379226104509714574564344565033392509196935942885090452493538871957438396185137800112228527280844403538424492509963547623660846776283804303491016290277323838879095120420752630929539350956804784956479741587367004441716196174523111222970358346145506835038438459235235538656181989939971388498378829032007544801564548710749589209719782225335794640763628339598133136381278571957663333785015229104395832631600267395072),
  (40439920010141612297272796232790575293321061241271730682774541074561, 7539085397448864907922475932213130979884146958995208164416393267092711578806860428908384010275368991689272073335022932145340545078807251331417877668192360235944225271692828675573430312310823498221934039744203842684203002518597305343452645637165886242764707276704678469213218069244715429271965854037362313267941317272150088278478620729187535134967306893990712346226488361730738358932203329727068352309563208615827289828354386842421829258076186740968391790112490758512250113603539732629948821829943421007113582470926855935807779351426957543570453473580523784055170019887716129449140964105768638636606388961281, 6895688413150965561033445509095331504635763796623269399525106046501204386441469604966620528997561853728971661804430043716548389823633195337627847211623477342499472120840688080337290871371460378362897091036734224578180559855665650119867043272962581681034378679987059832015893477559235897077996919613595539337300678550958946632917550568764229768003993865753694056507157942444158589562217766066881151613814587038190525307550580938933954740314043245882162788281243043052516315956364377397533850327544822224721582819321512405567354263462183919667268082085507755223182781588831850690732874537698139848463318728352366907715315461963200823413467340308673290361198469989422567155721273666707267163103611023642637709936219788846384315558365823370232868599561370367209036128218993683196435520079100158987552012040406308449814775166333660060840477001044705052193927987200),
  (6796153240967109581717587107217882133865579680578678262843427009328, 28703267381856363108932844514771433957112341944754382534162466721165921578962130830462988939219575984616858932387452629609636582994890200885574924592797789581005620501784876477556491037595676901542073641680758724006103872684124891387010687508913809143089791253489639185423197558082784324081407576662162134365345308590316499009755657250495962078111373043126896379569096972302082829993275970021150408891021581278916036552351941757459593614564548614605246148627883054445190923796975055137055641621533387659625583722244725721044707531234457505771366926769387947973723315961846917927534555073938133413265408, 100541460483268638205176326168414583069752606239743841084309585957536485185121002178658569885267360100813946598338408631699696270663359820670142497358041602860302068574895827715054797272710419034645298229598611647440518590496880888176669857311584755630905277075094448729613008435515835397576426728743654106769798931585188251031753064054150080579488275176727280832158520579240299080258281742871078916790813971230027858443738889918584863944179477989860518461914338194837110742154266109373640318001814056266244635497358530178039126629212599065167329789322257019328818239495710768593039188675921528132811812474491187327081973048392199172213076218436017511336107892828073308593106913701414767738836345331143754995691128706119136759588147535146704029428493127612263733723776420843656490463629842746654861153574486003945898699525476295165711352350709383168),
  (3426159898157627004304177785698330172025944934615536954084626921174, 56061069105188212303070793980638359680489124084302092557220699780835662384922300618457320566320605875441860123314342596059135494021566331520362844372394015126602737378039625461366552769942788857219189045781131138695821309977035451330522606223735207597834371036556478954172604703305564406432096473709268628258925440299493232478104319056872352333986910599407816656989127890538284490095224639992551932777107499473501058733527099055033586938544060509479314787317171824463912362573698739722134678943003759956963323411637268708218162218602424513820897159493725104488195525816708546032309503323275146822144, 13494446496015585358188006678628863236702883532902995780266522072420195119563020628941630248379966662125349010689571857149283529977770030291950822201706643448262890316080575561605875730656147284131544314317213470842123258320492124430473464671791486612601136722069966654015187589594592619553772678731181701302777979658165252858049726458623768999428624025801432181849274507780641451480895749733983794200136424135196839920790160471805141678726336099115947326932133000715981452073738613235845380395389859425870469493866742972169251863144100622344838358830075490187092958544304978251347154131976818342265621682717683053360671085668180122368832038473749681534824825234061218845283776393247824337118287306744756417958851379887036104172424750717014672332562989105235693110818920360695416676594626737190021031562896934892069805513242131446303432584229541752432754688),
  (1741163225182792963301423665547593557189918338832021622914403386837, 109494275596073833090767182218837029255036543930841694710453645317916454099708922514358236824588230539309881070593774887293816967851744991322238008588691322501074338465996400167054623084306355948324040360311895096629422070842683808799532642380505545800111584962809272399253122297186169121720468974495654682054472727533932472275846974480147119486041738554324230218509983668450884994142407774450544644662607744700614448512140148311330522368138325007583208345501337024610204304052695859358528427884439061354608433277160494283373230250437860719818131730407849074883295783222018945588754499492466917377, 6895714718215045666035525617331934018989614018523255487062020337633548696943974714001465356221128830852811999479410484491205517566583070823318742549454509102853611793262342805654967073726433777668172432354384191401832057177661463467782302844755493457075290206325872811263230969592076538329302171508784970776245293552059674891256678871678221052944792079787327136282159045158733459268688005343729443509612599459381429614724123081011899181220018454578872733505845166466047981067750767737268321594909408097086501463972802763229792006619715064537096935053254495590398034057934244640985060206703742698057764563628256619334302859994263923115539820981700782606961665217709279351407160220940917568672453098646232561803071442227045355653209882556756743397224258168958128643600666191128291206410551420215438749834734145688602671451524655969534384670182975062762762272768),
  (898664888695784602024727865339148726726381751272898101414790133623, 213856007026687641587442378173899076844966703554095369613320834483356578571048108219638524791321076609587628711630820608474656587950486481334940386797807955481896996151612218425654106352569509855797075302604407245456455422799622436817428522098595597189671870251253948408625964840708516679531181733237997983172561445973767396155983302086638221905953809743450650999805938351577434016828112828419644494172555030513724641695487604628456208091568226044781941771611347346908842522160385452037639763530614437153579677329326074367307056495752461774680321829248484025751977349584006252677162343067812353, 6909182859647177132150230843372931178777038325922885664956433530431313717538781073860792314423850152486390875751509505787314914927650775202472327525470638407936476712349551481162990391200085655616559378717385563169697285888069004875521982377185023254436459800405571067006053620825966842996609985230515682763203955561033196987967412333643454882901488953422060727485901291641314235083936147304336105088164274423021221829534659560334476092014640985397820512954988272631440771330238507050828974711639758797102600347398773425026757592430808673920937121750041114024953530258805893213129672461829454885529552098727968946125922353232114574889740957838281381531360154247434942380858138951470532828265412499239851228425799528014243867375893998152727256742863015960271902708985125686103313854372261032971760797078251531924773031364614336509835089989148557253586498617344),
  (473905331340629864798795220930514003292080443904603761786717849055, 417687516829935631967913026623937816736035456482889727977672587926554251249804960777374551067894548144341511570608739347916444334781198217067125643913153122869915571862231500403521806875490407709814833375938192231057867744085232941401633745483260170648158395698997908993726384409409119344623295319371832723973303257761416841947935158383558406588470553030931919200607040072643595361964900067636405389820273211704440226981689100966180742044270262634018289772230297102579562255627706872585992465989989379527433624937866096860651239786181064273032172404668033198344295898059220538371203219587585, 6909182911023863439100504966207133123849124682451332216710360659208726886857309825935050728461826076323235626073218458948566602654919589852209700484963791963533723357087511989270146078641696902145090083118872294817542660898654395539335749961249529862238154554516328338943611962203167496264327747052572133973985197351663880223604044265148779747642725176417942888431083150767609630996858897244544485773635578500130203087022678348631059320421642243766339279113994994343058779217745302723464329668479335433241919177275875186345786436436331181220358766220138771935868317981957508161696840529762437926760981009881195473798176341408976784973657933572024975864947035513504774590297055414219575217013498851508582231684590745541541832200999187223736399991287267732383892188168172360763947607567105276240928217833145228035007057451265623654022035400622821625203582304256),
  (263280744864964623709607588865785968265275651974976993048755926909, 815799037244800023715410654611300858534627826549703636698449729864258423127974953089468794834110416509965924156680622386873865541526847954714329390029649311144634246220254726982018835599916641878200282018544555766841202993731174720245288084964822150059360125774837872129076063443370764644247720543170226627657988430239512098442634329626682185092015509812084137097947009485399998568523467165312399666529733981732479259985840078073094310008712720937462587822801795757957111143196383113996689033289843391332612802858823054880768853030299185724416694820168390254644440193151628036779523964929, 6895714769592123945995343733368195940854565251959629382592837517084824077467881493115108884309995515228564576811584880177491920419413611893606044256744699343110170171437994660715991001087792727176628870455691351408855419562503788079003576602158473375732492460218402133135836466115214651525071502653416040077420410466023679037819995533328539701033082501837266699002842986421623203837281821249116041862999211595928115718082340929299558793996838490305361752751554193717226354165397585830815527716327979743919835076254048676889998442664161932569858940672225425971856752464302130834932638317530104377546668312286325277294085725442409050394793007988035780394941607661640083055346849652640748742679244663316249959739777721505089394599714272972948608466068740996694882417084544450419099386176230033815699606950433427766765432464846961886962000974056218852133261279232),
  (157968446918488383126931769065460787156375169015416763995223684821, 1596463430950742574399685921210007211384020580289526657484616191116994682578920639092477414216935831961570145570305171043559555196161201692852668645475539354248520030327853029218085694554948310111274378000209259793720736590497096562897863964152451083549218649080538053164443436827576065372965081715223493530851596003765793411238671391666970233426744367265974143093189402851167838295682231841043712378897346848436294579168840396427667200780860483351180674223146911880661066571489063084013339040476744871272058254105545712368410885498039432052667523146865679911893791748955725597713367041, 6895714718215045666034068250501853444033547606159054928059640263734850421062196917736555278985202560523557922763666342774921655208511501333605560584110144531453160504885428915405079628832169284745969170888394240890864558226992118350694683706534469513392258167302757505409187834762139223344072337233932001333541934302796722002881949741550428634858510261781335486053869976972607063132182165741918358328909585110275864640209738132535872000815226529430392054786050328053329292869561662889730189062430687066520197986222892632254295232612259147836283663707692942383414336740109494752253799620322662944296005093814184135794301360583518142838519101891651752204513127955800648338608443205096306578047219572419368982778871625917073163124863236362760194626545063283616125319774727245758875277218924420028701974360830585066743639525343527544487036551758100279404164808704),
  (29619100863901065646274740689822432864398839003787497901924992492, 6078153336856276029253975526428807886783549569123566150348138170614347056244037050105168472960964442789294893839192625745755477713547932916039256598768491632255000788302230900892253380773414329940913613936114938300097695683601593938559704512280715532883803791748185284322514334612345409080126824495854368092431378952955494328237338811520241476771588533483599070278828534384752059473645150229987039194377368168308111243836399858684933558594261269151141662401217619786294663088168004051271816749826986913310342613463628686428592552416504715946965067484661857792987754156807524974592, 26356340812913227755056995217930746665793984103521049592656435129382672651334872991196527938923890632706716074537011983693022428047028540709963286468592170537244928573527448144037396228920684283254242922731946312968775460705657386710884635134810739557132989921393190313221378117215861048423799692987374020875470908533813974924954758464373671359673773814181571946024486008954036439172969588335808436845724468623133261529216648482559298217151637279749603543620987082621689845973803689411398911518833234747190646109559514464075322539744438617660200402889887370056298056721603528499920305326382034496403880260259667670557511318690710632029277369299514843790991463495366908162502144976746197325667108117135155068837285025403970462922953812776992833892003221072966285645612027264029398606768297988262856096028589913166202420401577538258995481949065460928479232),
  (16455061266780549615683449664448829514463689270101134597800425174, 11871438433369621979587982854155428628068007333054318401711984772246080386476192439583260310250657577984239687580214609140960693804433562487473917654857735341453852501340855787559350304441963292815665401724728588965714987621218140186266840834980869157081464520931253232508073848244703529330916617398024408877710723181109457777293808925354937764838051265285159534926584160755035250338763129651537932725952419162710639408691454909942924118010613458978517963154209290622550981972967782644935632161250392255976787804190178844560655905583761699700694767320500765103987352693677228544, 13494446496015585358188006678628863236544566291209838286044326578676409740517971320993761663173672608806554185354690649586088987355844296568372756955092288431937545516457272448538338153286638650595073643157073121004958142282826175479478039078544433863221605130142175036972928933479657385714008173560261906693098367853168553834764710683141638349868009467301167299887625518401253534336184595407285697321523387229533377623209702282670242185097360100351060845417460664004462217261532263152501870399474168312696018717004612444381388839755488424291066720485598189400973249479053256137987353052228009155234610276416469002691644719983017670824564082365612897054453546281395894122553087283149911673856007504544651571333638917488023989117272145377523100624200062862212225299591604845977651101643711246135304275479852046353598654185416227474364100388348843420379250688),
  (9873036759579839332984420133646975078060107722523039539551074125, 23231600512382902880194683111185545733082407682224972210334922230682405684877784132850950958865795859758548660002237542222503884454187928299984526909346197843967031199525642057807811061821464166544027817827942078316474750893158832450793532311937657144173766312859794377322239948065496128535494714682153228177111660087666310445247227038790527545715431791095012050876832365460466925479508273493863941362804618167765569593768628071879288986590368920125229820948551164009998112964329814067333634719987841092591571014719501204527642543099755495690438310991046684502258690105278465, 6895714769491582485513538165972908335638241668572008250862329830881855137301021812439131978714207900424523749415879823307939839621653203468966349071997569639410444988309546141629335033676972173380987291343905221066126366315443883998689093516284191490521246158646963451950448170812878329766776849087648443984648125626965487738407250190349755345064847063372616179481464789232413163705153314327333610334630649623750700858061298415353382281579917974832447397038238229831220814074941093617501444216258892155287804194472877714060291522222513648785701302077872385759944395378426918414223406574619159363148861589313059209317572672329865488393453519948722647369274368921933939771434879394002198869579085476511585810218634350895641450413446352502614520276739803046406406028678709978983621939358421855825855380080335966628352310698955722410140186700537560826885718409216),
  (1851211459105713636572015259638605944739558593743101108777187143, 88448772102947638330136768147768567531363071897895679870854776239161930895260261796826109508425088704193227980881733117389089956703954225304389704706681481741495488538691951666914124653226796661982672111632335696578089921686617337928138159317786340599784436091124692054653210954410294279123900739027940321004091795562042280223892155195948452006278572503213559450130759821113075685918672810526085209152035022806829778078287719742856318584588023655365450564921285760566862582271274822226966205176074379735954015345908984582165413735990518264862033879247767821255585300993, 6909182859546635671668425275977643573560714742534084973357161663603801117640873539860867270082412805407528292828728973675822515484614095198433327188549976554807533334050013286308135671799066820663905129267871982534177515998954978815925561951652891208339643611532728020544388565808217349086369370355694678071053535074981967939910761209669663775129408363401964948964763534885896879016719432472724208282088513337516504909873615852242558832920655511632015996059222304263214435698535216481366027994746196693065409408427366411665507534898234743261119050019412641788009655741597609223816568965846505297918028779784293847520757335729642567758711020174644205200142057127702871860923063835380929507064295264723037430189944370695968986091931383989798518194065393172430778786974711019971518660055349170240868327165949214501029438396599799824066580943727071933589736128512),
  (1028456041894242922120696952058554115077944191253568072528297994, 172752165721170924074074469596313845658267496988818000917735352848943478119448118825312842953641642912699655679985148784147457903071712185476361738321439033913451546053432568734810943533307908394664046249004293945790868369451201657478736626826783986881319622353106419965270971062020310967161983182485576232282697097853287312974590641322349442387477446902617589224032021023552118776559659666672572438081072003864194073371338105462396606499839906732753274527304446893464553172312329938971914372996451955865424046433322430392207817270639173995715203833694603788609913344, 13468192808817773064979348875199104859510664532011382455600801276053995289287675399938222681676964631625299410056911140039861306306098188253485031320361225563474391031877921525036529363068752025350397237825099348380677180429153553231191382187983083283394817014493236360247523088670887962721445415509059285129366037069080143115211099006972189950714580852836106212494824480645956403660497499370239922180384338597190984571513414366853871334903404422482995283300823921410421169569059681886660983685739349669892726979683281238036795718222857672498076719847926761528178507081959248578524975104632484047014570836121664168561040040092483035416167756635699817547711190117584141541153501588437682574557818210632176154142500599499526475142753847573141280261154709275854330273940526416206353342644691159478844305143939012801701602455037314533604150554841963793274109952),
  (617073624648055345862710825408622763735956780105642498408906761, 338064281275479921608271006133662678375293162010580535470057548347319248031726277101116582752705340791742697287523417173077200833130948142661177500403892568762276432366735926549635267712103600399843413116929618661425801054436638903975931665105051654124761269348609954413301369412415213986615703823472467411739769239127591845631136962737608597390958319511508204646084056694305529977257813721884909043551118017498070371460313113128139807589795824331934000400942285052718068579695844834139659457934161587203653455490402618542807525919090469891534661850698939136737281, 6895688464527847853740859592698423685656356004377026284465402269172669053786605958221208719676052053302094724806056779469113871934723818537990104236098697510255412011491281006002977010551067463803540187385194138947430897116521513868166762603987168576999140715392950175642008468444574298265946397292292502214956103914664347643839640243252802216844571131813482374782853384691109453657101971905670247933079768410674481503125413827545556831180982833150954349860654389753602499196393081199330098513519722851974412850153678244476652486010350680820685869057269262126093557169994345217665543241576830489319622342217669783996588627819835166811028248635867705741713668024670808198373833850755132217076707617216717905450822193054918526395151675146098415903226160195460232037279212747850906982568191648370645617896933907645154372237479501636479942614288342037151812157440),
  (115718370495046158927665049686777366596004394439050926861061191, 1287099033695232913744064981405515108268219945455578118825820307957504613966675984792267554369397019177995525541061419476145770431488204990096875344337911344394196159505088894227172206055229279930848515094822671749400802708938808229734064054550900230144426349034504305180245057077590616123498142253862228928064231962998725177607317037948979554683115163089828804697948541440962480899374656725186978065733751860268352164724722141918699099666127982632024586926655692225422370960215355675375336375189119277784179872390216572055353266804563336780377601325184320001, 6909182859546635671666962205178634330535005631567459952865429806677473777164642496943160218120163647636093856833512525431563018486281405633228120018736029135004530081162268777348589893895791983821743989619417544893894092681334371868652107321961915094102284962575637921561253866713760250857915085934487257658590690572548652257081515029881073639115918138381889137950078796372717784452582796913001550574776206897217438605288124055710029294069477739091735012249520898708826901488638608486108868291444474389535685542279911363070770070636782074791341014160710058040775909894623599656325538653504041004157331997324331960783131222538468157164177098134433093507986059561559631622556504675221827756986855605941628466465605000574755895078032994396267054559062052529757030849443203355497461916364550050654790482724460279045164879967398228737015644898154081370257886281728),
  (64293214527890776769800658925354437680986217689511208301320189, 2513874871091261216120248276221018429961663226730517032838217465630311388721872158401350914089825333086339187302345215164527709100661434871650281144797032467923981077254486428985655121382200134262711571792572687727242076091706142115804899172630045791087415543058595200359732348847680258722281676475763145141270331876023048102832084299981906410138814404437676452975769239549117789162697245716397555936648178459897468939556720755190919110183067196779004461343358657573971884019317867199770707714395389450926869212080919055793248123285822427295188529346510849, 6895714769592123946742975769200335651800418824748874080365723808513111255678356180386372391177642344510349660797770702206511247538584452915598072398592185376853882902299226329804213985027204750802874384286106626814022516020861682146058496134725583262214724421299123255375255822326361275764988263929237206532156069140603840248231371822657694836679203467422956045009251063309119074875524797589891321585944633902377790202786421367610780656459408555176026415403030028705636324668074741247879267815632741597361740754451675511617458196727677920262741840116868874379101825817347058234975977225178296921789463160021729871477683932052576691593316606759992256913005469266030681860469581174486985814164733998571438463665564997442191033506526390378057290135260497803420904795088199086061266088381216952710014745659189332198940512022500987462065909436613718149352308867072),
  (38575928714818846634291679106199533415400218334805885388805325, 4919482762859551026606219327858179460109226707786741070193997825128649191914094937000106883282871974186286745615086997033086393848841800393520761853715477302664966634075579449898951832977790845902448113488617023993588391043035683406306914384390801916866247406572504300188276258123290509823439038226048484492432060830650277040716436349950272938842423702765958920298743151451514545551382731410603000448458990731912527155711095234517896862230593897772657604116006869238316370895865795182063281970346345245147634504342868367047854636027230864526852353163265, 6895714769491582486259707130995180616114402530563404478714027424453060610823423443676684466323271747305121732347188481065976832346002379866278934499833392642203796511853411032832181902331498524405660196741393933873516630892689896483462508607960708742920880185330898057389425601058629919000499211573889474098191689044734200366323137890583343589797997763466967335302803994295098225240658487397072003155094209085765915978679663130609624065680707769512242430440446384227867425844180424592295010747460934548790019568696349955912882902543055390254631776839673552256416781156073055954753927676284654181845941823360879671465592982363944923456185972600728661012429025650839490459275332448703670574272483281995217196333513629230740044322607581302228416722678548951619444105065792592013976924886436293871503659069520726175520427644230171509951883418309429488337368907776),
  (7250052507564266609985568885412172246731615770265398650814663, 18729756028845919554355576325570364136923010412755017292016177216907000306146008377094202246778002653834564019197443104809768871766933015418813160867798936053299492262736070768432904607063178929804416397691304681723433910765362054178489942897664324166105862815410761394157261863782366649829727964455612000406711907796043673826063913175540574250349117593452528941482946555391923985158333071016223101439289270993196507324130236339437868063535543619499011158262786816130778605306610663383538411640958634259867738797110806631153454005270468652083446273, 6909182859546635672414594235429601865246791667453133972071592317692417748658415826790728248139035521388078880457108909750704211447857658221055171707049973080290544427954048570339384773364711475722314481878517205628580021281847369690254168934863066500708836196714864331510135784555792042430258307403057777199983520057153212375053582919801061347415195385385070012442972172840513312795424075396139488367552030982129798757134218449655285581750487569725107137815854414124932831779635616779883134710159575277369919906032915497648987116373587236260090760149280118394783619639300439114155494549465674313045184082490996149222041104777386141601421330729837596661431175339743231248126282204761647414600391628048239760881355544335857774557039854314155895323218140085602207726322803685959793756639636438253835333353310488821901995410698207791760228555951630244109334085632),
  (4033037868178592718388377812213687040527208403682911861082634, 36581694018841680606722083902150667888317852170043586593031103255499899650688155713454489079330116710247177030074404000765736650849212453102942025989598560800446907407577876712202454080428212618107590419802780887558691948198509464469548945230957118050879659528752183019907341664951187532122414131416339108288201046747028494460241309792550966828760273478551284508491401396393164080967985970418645157804821982542651431456002473218822242899025344197921039937921369906129213252304147079639957011271197166491041554832424966200177657637800364098978304, 13468192808817773064982200875961365382486445573792700736273816361541357777271960937991113531535985455125008277859894947621981070381912042478175601569088417108102849120897653089728754015001712380491526195852417346089108496882291095465989258683431811277049402177182753330035501369005946753216640468607298276452455834361655381671696687104904815446983508523424996537116554546685494909121091322343766161217502044552496643713619737417724763280751212963480978838590352829071365763067703679180285638817358237002596647089581462100663811210651268744239935419090537351921625687912048616029939347254963187179895600557593334467267140439761225988322497251203403393120595979563593881769589216941904361510807048800615959879126042991288773660228080027749289493181338881569590300908278161119678723856758687474200336046460944873207732201555759604797623475858245716998065487872),
  (2419822718991565434589875675267651102127666699530801258694921, 71587896132544134548621675186645912097148746545737511385778694882875692921104823174617981260250951631809446200628992348731202275296817814946191658310421194597468250494332882747161925410917301968427114727580679200179456252020361868096764121458306846857264181772831652963982282425554839598653120052536809520427119132779943090501077600513727704026480912028053917167971978901430855150316779539451956711865840987241193769148028246334726391961759421202043998731459433282833792213794352984020012376299428664914843459635462059390777613675846246072321, 6895688464527847853742319811529287811617795869448428196606075089012279389047780470819206361259747126996574418670952014107650561044042506536313776722778700462767066313682948940452577087245563788717731449306464818237163454835120829277828201502724903125622466604518093087432976899694675704619051872699877059615796746513158168644797633164758785227334157849068674768247605202785535754955849166685209698771730658216867721889902277452625036277532300257592850800378670988822782641037646318066889279222617049329373772241840909146232928854836180234659593312734279490923403402624261166509539827707153825048147838095507980293642336610917245465396509841321405591482732432412035457840383509946700932381118109586924591316511995410830074148346876185148036687846166708049287047002406385301872513983214245213958151583910955233332976044725479829974967658274601958472366780579840),
  (470782630154049774026441769322048711228049363695662952367119, 272553821979766550441061092652379758710580936937449123468910644645460939522883815743719636571145065036659431847618613065579677023777244420411052364294595282648781250731089424726373372538589652068686490587427500628421174389775994114483985850100538551844160910164171978222936930853551570118369042217800176014684169770045607517362191022452888320495570290486953977892235003269520577575502170437832802026942431566866651919518859146645308971813250415003064684654220012643862828339540571501245725276195781879269979346631087050808706043039973889, 6909182910923517582334405978547433532819629677451765068439331334334597471297522832264102108830422731886807137612703042443900388750126766872269120307044507206336346563463626749738402244084479011202511483571075216758189339156627524505307631291040976031666162439716177977127907346103269393559665568692572108930883217228905737045661042775811862750760458406920455633991493066486972982425938690214897104121639795750361070081725334449140180372737874337181853265733413130569861839649080028615440931048546719039892644069741807983944245257509618764279112238865451369338728184861254324908714987091345406574744604430429047210709044991394687126044521540751161961201686765089408188066387339196546283806068719922309200110496462226313951889605622471578145976969034665424360604137052640533784445342102162882016782044180708655039449894552561023433367719756251854212376389746688),
  (266776823753982649192931271527852511715758575782771827443874, 532333710279985306507828882002043676484000524471463298737346960543465434831672116703788599568424209271397255978714037023646529566964274342776881916832014600344833899054683175537583869040492060782984186128213399008882618069138453403462720426815511992364376973880082249389428844319616568649556315440633601234238457313817638194713196052842318012771752895642301872348768351360725832824514645350530306184302063682381756377109503712461420705049960960640625814627922430051707861497759882717758970366324910194479826788254305074931617761329664, 13468141432131467609966445726252069692785281706772635430972839556198417536230117081876871015435383081624509035024502024910967783450189285704517697101187359056529873407366800767273050888604813883919812917118350578928583520861604124385861537475923959694389562826650284878361295757627737603969381008526467968512943631924807448009995582429769927105962650305636896309235711916077647222078863330235505310090123290733786660071875701443750898254640642525675441349905326918332884693765140841722459294548685398569519316931496304061183168827904363035316011462163259922440630451159954183967430322564484540843796659135175369277391178625451864077919748776962744896718128253977993565938368712637198155344426372310603326599702401766850747365368241145587806858445205278428669799619838298061413044857514019064597172759881236815708532333470269042837255320101714592545313390592),
  (160066094252360359486489830648282065367832774234420304971921, 1041740995913072773611994188205185702707632299123998826040012171732429640346555516485317482990717424922187309760170353903367376344994797783015597148150887876775491407729902750421538323759492994396708908679212126024393297558972735050542841769370424764850435706185274165025648448998646963161677620914569320795555417004165203397762109300609756773035815516568004918833346627577971971148886725100639377709949215536721656716639149069123804669390407325287350794865727307876737042247834483430953068074800914733015176974333796651341939998721, 6895688413251311034262849896058232920013260123673237986128507819521438142350917459852575939537426773106456025303299061796408941189271375618788394673246944016386264339542081327627461280210445167948017693695919646278996676654473944777781021260062746403333099793663610924084741655545904411776176975583427566164199432988356615384700648946858895622360718179588350554487818814432667525399875563688695948984989912256322959799782962318701278386249995013446970236517960358204391073079908326285547804156163282488272161647690608773054094480997160837067387745998032768695074551468637747371292439020913780990507415959850446433535159278397218043436948876674690648150984576750990722887254658271473756113438731055067394351261293245496637329213981175951953863611849570376022176752231216997516173594591458503594399783290505876701547378335249036522352945290403728280203244339200),
  (47078263015400105731320538425964536596881940861240465721487, 3973941687867896988619007162610496727192101713832650719827889989231624030499605168567271123320596936288438088097484714466565581933422009502758762463043323659720304879296382592728445616219015870591192520734633875776925518771458622520048733467579022784981330120542513990514360174307307855157156165150907973897041077756156190598443177918713888961116886180175545101936934101833594231505129422856741985770249692354530863346558077801711232152799700161355480782597823427318520311506432145204124926181542612163805982761681016125129217, 6909182910923517583082038008820160023384338117823899200703339539560183694842516047544003606018060555260334551953999863233807852614096061959042792612548533770750818309332123133023654044419002831971650418390673235878792817502344638281713699404089589419161272335730977697235429733913085312527573020500403436853788209596996793190273961699603321192127344622858915561467510514222858388982622824018218724383947059537148514313278494857033656585217846462649287038745382357017990521663265349767663533321290739944103970205483499974767242933502922391190447202738284970409326825680783094826191201876764988899407451304206957856538880088902260942063867141578651583735503554102299303902032472410190085507209344103150989185283454195183886284947116035686194972248130554747776152623819704848771799781591407731235228452991200238659768578542089434194013270507790456705216231243776),
  (1582496966186829107180448549457773709993472121344495860004, 57715516349220641409808673952775644813829378503739267593093985050616650737759844917023429677364649191589245443981520145966027668279314370467171369572500553312791831544484693731869568839551887355392562095883113391189828667620771985068225539408065018030158669564207052713096252362318492995743682202673536800000002856298112439579158539577319385840439881440932707210579927999135237830204160087897518155625392789305672116967699289924812693319026838901192130982398313353137621888985564652071197978947899229409000649129984, 26304963930236237474550112901020171887384807583690879941523499297293517822640881442121438863576540984219651292947832199048915575973989252881578510718320602966521206035913073778297504473743677387799020436404480717355766653278189513460258141803166762075521420084802984181989821056225556662310980626075178924669030032116122345485121618143756133984809995162869854107419270751888341786963424225608270424566173237576584730742884890985618335032955179776411099574999482944985384865473983055376911234384407832041934483514883268127442110050659132191618721791246543340251537985443426510319625770896768199555418752964879746876161229818577462369829601912370986231814589690130820617511281709771317161063281905879457234282296570423965291920243908864563664645146152668648521605418654159006878658212389716695317114355890616604778890227528882317080131346624220654399913984),
  (797859247071230269899626179951654157147585909254369703644, 112725617869571571498839651620767329689732875586569724002708316797956675531985712738841058140380141786423403627405964518637632688686898860088578374189486066037581278195350206797704095764683935784263792578480083366279781911762882619166003090997069826258891220506498107416984622552414178808727563868735221904609737162229550296883840581364145512221632169295177892556666704110722584444287110891667657271460605074998484484531471409452564009493883585334954901520547877614382735647717900430202421635344623777202496077824, 26356440962399203300896673893625314229809569646713416670508725930555048663439876159009489380929446310346195260491654725793675683004964334497603893639157404058324995316775184689454164224127676158680913414327180690355276806258808210627796616795023620287824092872503590415838767752867463877693516754831272416498293356223474736090010107495991862797257183793454875590223130691425386661570527903939516082531520667927792729602252670394703646040675471383372640026226495430733868467383650828440246291850331782647658037525867785769230269700320225861105808185762031458419837294242918735984638696908284426463420905396850801376594483360471396924974380128094677022214024718162680473720486304381873109836097684142674882118186264003193401874964169806255482050668358569928281676069403390226259515716437579852185213364264452891768534409527734684056197600728065997273038848),
  (405396154474485148139658831955836500591211082606721746399, 220167222401513220890756501323862242218986191846724814863146334925279670873547584522278040877435342086800708220590409246615000919341398988796401687736457292494754963394496826653707254728946028588079642586681081586030605352962555267630585487350372088502506610710054869096282845141601982576509970729026282412112817708393021825542199557238393207516350164401963768674208140434105482020751275167066577432547526831612120142245351555394610344197956726790468143971970590322175575512308746739398009497588016528062939649, 6909182911023863439100504966207133123849124682451332216710360659208599249475398425665233173637613492660451784636728915126434038143955838434328948375746289641137330071526542481819849555535484898191701601064144898335089183007713586466232453512558660252676602654569148345831374332957197718908087722082786060814815001231816000595817297235001833606473082755118642225672516373539366911597224261979524999050177028211697800296324579850547773574789081874379479953201232506621513763473022551689900737982394552008225428799844555842652599995207023386500067880794977443827562983236311863629449555309894247180303863953480729221018468849123035262855282593044197934973284272471647066017448628132270958882350847080245215557748331538720041713369018235559793557233582313105657674646206763223912917935130948632689960777189152088603327534311906627458535281915192633974232788762624),
  (209236724512889358783183568542890931755247586038727014263, 430014106259200816637565543699898300606806363354232781957077365241317669828183535176499662319160192910818696557887049297152676126026737102531605181846879663680185543082036696432999410555216537400045415771955776819423946502119246892529694233177181699332852802053252898420430703033909519695619575444531311787164993282633000429246430756864129709201040303739730464327299468405984930802601049413905339567955260602771360302440756946990237841355076122899850493795289388281882633725589617794703204283827796318618113, 6909182859647177132150230843372931178777038325922885664956433530431313717538781073867891505069097859658921981443811659942457460057131960574465942642506316005285497196367702762201716900459017713269566695775997316023710704792744208177899131157078997410996706863498962575002920035050055415734451133240533634328646824569937920802903713344456127200212535235327646030045259680299874596534933377765241612216452464669217982591809467821899375963484079494826780728153829682583242705634329978064923937315297150441516444766288170043248090706226528787799769291367157740670394103752067554807755335938223644711324484850830236338864597472532030076656637876729862166534936756632359999720579489482502756777873113997492811499034759139612866660957265979285563985192038944182926312360995181279853106470076486893556211826624987041525242681645583793690198359915028223249772670091264),
  (110580071130496738907433738027971945597410834341531079125, 839871307532808680210938572686262765137035958273935684023719814636276552297067852074547153587601395973539893880502151020548114387230672440755439380023788474585219540361198326815283544426223313686130237981597834284455782037875123235936122401379786520158484463727335661433355333113121912656476074077854127194028125046498985679506055046393043840297781142434714801560905566722973823513352073163708246364786003559183323851967902685370620451749688523687119947366689043732940709490323788593826141453203496239105, 6895714718215045666035525611761662528160496646394949601338144373874292082716844766857968421918330407005576467507846199871986455336713281623376717383476391531414797984367240737523228358643762604351283571237008054090533440334874195197370145421458647283233599065611797557544581325756444985968629110169293039587322738248814676438018574092996151613731843902069876340122894088288481782216135520841884843107085893281614126266435364143564906805243500689809017238104370621741260587681575901406872882269270381822876076797497762979911350321549849291332565269399296512056570305003556192468967511633502853914397104193495332404757878068242672096909563539872003333404296970785706014889699693927038371221707494844341516072898115142047238793161877366380498763579924691128935702432915963997276311300204603907653512646383735260919470642783842512327533851712734559963121079812096),
  (61540213092026281995053990747909097575072819424670875005, 1640379892832102169408208534642495673003268289154105650042532073874356697826221587180295062593009114905923460817741245805290921085572162361605667364109025250528549279853351770821249792194808679116833035927593505452391356089292947152759061247393739690949106561359089020626047824425014015522657130923238635259958806692387866363168253510884519042267088536487201840421660996869690406141717710015167504476652019165876062868011457495343738851762677302257912841280422424615499458093126790554585668684402130945, 6895714769592123945995340881389192636346470722267015891968344072411043707039032996491712673293395717475103446733382144669204167173330623031646206020417170632886659213721614556106879848179894239573879541925755403772567213605028351787162000441443687359750441524712075141033299236808944671315229333651392251714589487292249573205040259018074128220549803566770508252140018926792089703452762403179698391719279958044895130794919286363149599528578226526955154345200141462070833716733194184432584631446531174687287366042965373176024395091366993481176430946364138084102492236069652381261066202915269711979948771271967235365387669183650933852595619371976823496154714273623541182345620261839121568625239075811008394469853638696445807913042823312711239138559054452884155623226147158328412244073365849019013611106566172244234508603236768644897522572801276403017306655948800),
  (36779895173067370383194434347587230953574888485940952277, 3210112285272915420497178205051766996402693970280424813837521293316115312277460458401848548983828942312627214458770013813137828891001535662648851860662444315261349722189685824765829976480153014089649013922175014224289661561738997438703057106187788324705564266938952397464499032927371584224513800612595718863298850954901031005785357243851755933504590838463045960269308881842670112774542243910106606585574612078255259849481630900327442096018057712623912779032605136079205636000767724919903280800464897, 6895714718215045666034065398522850139525453076466441437435146819061070050633348421098974525203779617539967833730262327069479206939897310210159478430536549166996022644414385113269349538444671127705630179576053619793443419073428322419795134989106064069488293811743106588770686812815922729728219571418041240743331118152343420237634066668504118063599015190783109555046359108416510688732256589926970618406898300286155471291968217081868600425229888013887687939620762347899507169419567030411378477912711850189730033576659876455079208049594920046541884577086294877959173676274913540648662221665128244762426400247068087702237258711842159503800399023685123032485550695093401444896642966255740668033932922849839392355963281459568518535287147264640209257494159143524936390504572378441061317227632119978176179370542335999098525117609647234754615019268675592788705208696832),
  (7135684568748866822139826247675018758757065826495156710, 12221736069955405413639979605420994267799588203600287925888722657981668451633849444933849654789824129753805736103865705426499032210477101156629835527628320017383853463330392794403044275217204638054115854790203878044469464793142936936068942201306440693752665287917640469435623636158012831692025272155287037033151175045815785065850637633353858818856087295496008644081813915419649141921124363182193028455716963948241480639367960053767387563475137915050903795204167914288371501940074662426652705280, 13494446395866099382642161429681677840021495216303423389683739882247598384628809074065677775705637531070178084433019721333200275644312881063592899082802125795308629615742557367736471230627002751247020053902204551456732847490841827655851639152389005687907827399311563559866023544362022572572506754564173015513956360978795667867831999414812593481961280452358302650489183648952999241962799159139723777537290625082079449769943833813885078414182940125566977840448834916975050437163647341626186063333798565504878472754129784198490559092227104904824159209327392411453031268002244522494800979433398976555872258861236971304367364665035099262512733570364601583404312644377113264799868411929223682376614753658729263574948878715646702211517196220382748013652101901427622512215311732110938086867890239692260939473716106513551003893409198312675119870839107522806597812224),
  (4070691294753477462079821439916519214030848733826874582, 23870669143157615887331069427050615311752560707223007809551077102098465684119495670691574395789467193412912428455712762585413526668104969606743811303548713558270175080490527867062349340820206426379232213303840436939093368517555475534294221747335032031091057896975287838272856155924456094397631885578616631696594755725340139637419832167441640909338472582285922611981836122775920177275097619388038569773826784126056761579311805717691811760067286334268870696267896012064079032355442947508142592, 13494446496015585358185154699625558728450037202526392830650746217368509855581311642524261011770400366627026680620353640746855024784315250778362158479885856633224550858184243253935080677734142427281708862139146299410304595570227373369544192714228681828577651884657870010376925118710100082607149481151642738305353194224037585414020180270723376590283112527162513355807871205212620583385496404391005850345936472641437830804907529203936935442367132081116554548148826839590578097516236201301391804405686671852983800428943547234997471787843207295243120334415373375600400711725454041690122933413154559714786322857307933469119109327251460710120238075483636749705487447633089804415302006491129478985235786676065287896531444373099551242391747336984907360189222087063931756685214745869405821639146305801174174099500794208471939221278571926382501659464473834075352727552),
  (2298745503584748568479480824529987364781633116929588557, 46713281848830453534860545260770115366943267440080305327606289895956643004078091542299712415244097863403501891953389803502147516167525070377718347051135547144657748682008287809075066526656054079853990058005159315989319760083503904878375494775234033491906721543536366649060629772103022314365340378045482309807522921461210382052305705012569706534517731897886516594888397708834372814939127632419813335194144762662170196268691852534957650964298681911037694490556918019261384472609641749282817, 6895714769491582485513535313993905031130147139483324805406936250520547237416085152746477989460507767318062675610409580493262051493041011193394909219402138838604746977568861540384288935835854376612090186693726290503223164542368131356596589728458789729098007082536110875135548827103403617902996885342635381274443463662023542238172185635851270333781304791851275245163974067657242152372016600304962046656524496668616949079145141610362097448088052601681796785983567065494810697967074764746985683198520543754394191596287342387115993365957725525707485535742193909563659675783094804086401504051830192582535753713078648402691575387381712508654101503859885843372804661259893048020849905616219431398460596422239115432444816678760408800606201674170643267581937542417077185492076633160551042810789388698898447045608067940659593355482934070047804712905848816902055344996352),
  (574688020110617477743735841271465091528913326603304275, 178197028537103475703661137621956311671994275818207915986032152016417267873799549022012132815990363545477681192383866311451018911569905678619907679818574080645595014892119329662059381717027498284718015354276643001776380101242602664485984357183316790288652521965491203666060934015718192486516131294937884184282467556933877429085283991252589676795125945474884996047852709537367766422545138361500444912737632869926821834147044952011628463944241919864357648606106284212386838773195866625, 6909156554683246895914213660111912270541052883223996602844040865403341877526809857478699951800708497197664483003122178177667858212717195542792427850994416242858087024784822490436478342597866589941542966255333892822229771971914443930375506615435806854776892352881264427897510963382799626186096998882356212899659811016840041008492418592261263855717577325864106259491461429043385557272357017679745508794470390149029666660281718527256200156078951412962336737641273216864573123441751269472604183412298784491767294459594790029820662790924513838020032296897547939870180314050556623467644588975250352740695771439883376237303428392576900468053297754791530193790558439184229032792947112152795691880937599481550241748116694151351792730947548441324299728952128996750325548849240808424736193307061494712853659574434798737519094593374267494716381995798757293143616934379520),
  (143673649242084705059799595662355048258581386223616003, 679767717502988722624439764488053557098366866336092194017770336386423870434707930214469160827591803531052490535090306014390586730399109258085918062420754172349917931876621953926443306424934362083728949322752805135351397469217694484232096048583352629977011603868720906316674922611668630529177346933559564373448396112723408164672856177377925143636549232935623686964513900664241189554337945208483151832474437573569893387792618758718464518940252951109723373803177565992567963648513, 6909156554582901039895746702703158923578829078944212611998098146831631164401417375904733589279213897741917735749327303295907091436783394787340034136515451127728069094157332992660431661441181004787373630478131352307174077228422757722446759482306096103298069480121800022796935072352408801646892861542627779800805284543745078652680652213481623429496579184032288997611452590662967925601336027997343576286506210856750643418744527213636827526606193267357327094938243896639197547028540723533273908937517481041074912767105151026030495486461519415017516260716355132130404511261353960530558466487331992610302416487610406311003045460097371402209035128153397113568164938343450957557620831805562601825720230626158095996494216657268505877012897801633333048784019807480424261151419504301156803355106090343900517338599450921752566952589151047410626786942977434967679755616256),
  (27875965811484794921143013416140082727281006205732429, 2588053280974629208172108201179164214172534480284488763446123325667789520741601421604079735946543261238332841418173295163397988566779306785683507738460520670767261119894358801270389756508194986594528268040599384557939317996290766156955593020355237123747830995424373577531924183893297896873969481547172412035172131287176052740083832196258182223384141408887408580431990851680292618219049245316158471908518138073994748361412539483349673905759253865950617996111215930139475969, 6895714769491582485512077947152902397120627086691707565087756475519806239625423795915715312557684860446243511168855358399820253699084429009136178470496466756765208558913247138895178979864221656880411405700670218640170527938234554577248311480863874606293826863401967540877123818107382684877748088606575926623641449846496779107376711535285815824813296813864168384241584709391285565245932544976682159360458418686657877126036350236650870765541049069301368746547147087929781083963875134071057114107744187914585929797778917017150090362809485220451217213236550091622462217223944365059057610225423981745979650189968603048521316441570466349039423215867849189642041550880107900580949664332441046502941010377735315759256464038013491283257850551131723587476274049683802434722706621261183065056561061094279294002757837331345390154999251899669850377504471565850761767157760),
  (15901152145874355949169171628675763847095430915381245, 5054810809315269881858195190198313897401508080011479869675468661746012527694026683234114548042417751284769076104613042425076726737684240744432243528163476635505425099341183216431106578434985035024316511877806574197340063892750532387851139716116855653946041763424388661864405565260250193751716921154872042220873899186443251642388163498365679452916788072567656951150821708343982234439268546020490000803201736781156967145067227153905649545637422480245325782851655785775105, 6895714769592123946742975769200335651800418824144944035196623944200383010811396840741013437371350883041393927881143736866736923237293303955372907700298770805864849520863316551317641544043534097332766662627453468012398094439780406555857915147198977988392542963613837642967646760770824825389515044638180316073645692233175189853413913843767512532056711722740008571134264715523448950644328709562709628579178146678091274296582754414926537647064073814292001568757681039778992668240273949236666635884029157343096977903152148493342319185548775887411422018476120127246141460584618371855242776822096428415175026206934605820390938926164228199650501430618122991631485261538629929579218825530669398939345229608570013565248872763362278920916738023435079358014256752099652699483934859840297011882409069036651862826248314939632336110991055104991668421150754511008369758699520),
  (8981658312355899089575392903902712638605036235871437, 9891922200083917743532798551140231601229906994342590041325846728888022268988811609366123810829853153627605918613109716612363574094257322992146475227385255343662174655633175508266386288129220324803620746316968820560777757994745139256923800430999156429171344848359364794916903701381885587511654312396462044794200267836285757025468958474041784358228082960258830292515528292248358066500089202288554499971866483884941006127729151315562155675885644581821987320872139227137, 6895714769491582486259707130995180616114402529959474433544927560140332365956464104031339405204972225676027345300930047141435886663288403263507041654411196506602481777461302101054606565233732002318492480728325898991579550313350244704450402801741609990746715008572829434421804137243320641587678928331710695552757792777420591998249490385659165030072345395757026142780930276442428679044964119784131738225769574816121231497059236636227784513255688164313505750836449215491357540365304359792814225256572166893134924326207173057177156347627709089759579105454747841261365892822111956466244711297043435294568053691284354574815640349711829965476800994548370191982563311812985461381636557595883779219980647058096692419853079129000751199320327462422237809759556042787254690214808499531541512621008595381398505650582048351452679451704446013621733328809859737538548572618752),
  (2247058767528973359888235525479268290487383855289555, 37734688568435355161791986691020325612459065358687803163693554899307829214316881781612390661138554279625985821486184527099987292485487057609437753571581825037803413555722053864623052508987776004697113796911175838905637046942282559060554028221623044433991753814883464314537929430618205970832993530830543403658803957050530493441051878696558141388552012833942567336925961480675240233054519376433010237350323402961047793856412928103154949002440393618768420438802945, 6909156554683246896660385477113187855525308273700146230982032175023127006067188808763561367545172955555627649370090665058954813484042607318418422219673002231508560882588088483548487308699206621346641261520791302110627761825758772183357918049752400393901079906264127429830642531404082318088309890636108635490421669070540519264391204737614342962169771513462864050578304592116061214768570505475926150963622338042718496605020335163713819534360304614513984719282280971940769241078120223042764368427455201596413012945284640703560057578404705581512005194038133760335835330704175611636672475928492948262897892476467674389729685146933765624971723861544306044144787864095220806395447268418975534283307546040651186712843620678832030224801608898374038375470664354359172686684336534790064844570897507473513197832033929884331734721362642283501083751873067812472844032409600),
  (563408881322241927466446375104524885216830435623683, 143946413301221295020294102827668945978905146118618090058213008989793389462910746217113625767356891434229127449517228174570825007178210752810221241234515658573878980950554180999038083573211470429038903470496098100531295596535750365477959503209947759084154570277093064100061810115548269613250817636425917966992512649618508074500691396703812444515520912556196633677064278421173817996787145892759672121876914152034322569321694306585910446277529494378952786433, 6909156554582901039897209773513026354048363472500367924425064682719821154680569208550040158998309582913762615997496938941603443086824602803534002280321500653139287069242515143936267491734870027744856850135203282335840121990869847393664031196246305891465173970500136370206673492403997290392595820153136142692384296332043699455530469464717426409421378710686307842218186755947130547449070563330534376738429179834369951720147511454148696000517751932317261048954340731073020129597520009771979873730882196581424443147009303352888302664268885283771766750769494013071115431515672532361886424693647495556130811522537942730134872037362847957495749901925026457239288954872658095976069340814399220695857498711003093441185364609733876014589219777843862517221146366470175228123837883571147291999288539895575500337664466197753469473071001311789572057979096766152082001494016),
  (109626951264763737433776869542984696921367398862875, 548041599558775539690258604352740693619917304872016891343922740104205733897273643878493218979528153579996322987922360189498300408848242974524576224015307391444579284537943432766255336195139992323107319590451697108640338933981043085093842112766949516112915019789491544306070040316496382056147657000434423028573128755604189545351496989612235068208376794837781443277682050389669572890156782762289882420560696217361046811829162017593483601887855349072385, 6909156606060128806580197209090434043478944975100874697788963972111901631433265511793377595985626652587100131185012194393262690560823004850493447244565830599764592535558407808653641364277746947827214525135223834391916300481486594831442607350769755655261166719491906211970513755552032149725113631849430738795961605529828591750424075153610612367156049901281056766196425711936715348406132155647936153345322330806091780415416257947658656203686637965168939978327514943883753507465869099380229233318027711617264053776918402385570852461251887540416432949959827424030854963131161497228480297313595187202357360089877612743172272197223005584308905187841421905910367558819982104242373891639480253998979082518253672127493246457681987562762773740762605570569211709088923892574667530313361312573880882505416030259741501795043551986322786117386482823449823702718641034231808),
  (62128148046745439455263197244526937961429687501480, 1070397824406802050716445927960712394539837092125569534745777795818425614392644459644695828384798172188631213174791349875956600496967715111184196956449667327988670207931943808869296910734382674848460077312797111845309055054182044183785253674615230635251708234952811202033039963823142695247535554135932961292550122598258121613053096065591789748279604976129172321605296741204858254407395228501894899321982423581549995847051695137764097126434571550720, 51377078281455082187700520136278406737436129843691870270883744922217226535667121113085579715643553208850372456469887737184957381005658418254982940193169375373914992255670677140231835137596079515935543878237622079545745148873408939585856756648009394640171649054714574879386582984912169918268048892992136068972822912492380427807867559201929427296518029066279129456126293529383878217390833565457351539887535203295174235759551639842592508333485012332435704147318492874976696192907816425676172680450131747174953514920912963608494788318560061808352981074754719795653592505627965988988116179042540605209235494853741194174918612036871080677417287391900955363096862284479515926867879737823920627767224146654479277225928581224863335111600598489488989526638406008658722559826067958176953916697470023088672869521898044764060054647132027176800911621175817734717440),
  (37268291760615224770678670799272404957449068642971, 2094696003817312754458550653431664789755765247055287446373497785593853617437807494540787309655594521921112915396818732362163093122812601549603828486293417070542797509108763593698923458309016929723994882869173710598820994623746326751635101980577325471983726008626188242694720211088387030644010514487015760399812004775284907880309384060350763094676900462291880560052643911628585745930266904826411607996443730202091648773722098319342789494411624961, 6909156606060128807327832096912435329380865317293928206401341585770524839634237170854384458308520460165853443365406570243360943080257518797730034627555730324651886969537945651552570547176116409213066829716538854606316243358294842785299827459582294295136543734016158499099179865251476523610451927027498168086440260147050218275286439851661543464758697010217387679268345489283903499131259139255064751276597451008291398306633514154010491706785845065898740839876553459101731502066988542819060812159035932058774133724201114015078748667072306235536477263105487134050791211681226468733779880792423618891622167522929435660655958455058829459901774101780995636658728617976895543883557535050246743487329304697247280641398720566385213134559606440991595129393976444763796500450250426346439863752577031455695302489298960667617189766919919817018665319420929081704466538823680),
  (10961262282533889638434674721347613053600588268165, 7990661599799914844592230601108917263764541180361175596033272470354386082513951399216322721483440592819922379769255701326037354670605739790339283044872696844869190771430259941535391117749995492700642252363365165212166131830813408379116279688874580361720816992712877956281792853981344298320269202846713281107557220235452553648334960624762654836691026501638599260157159509533628476537955875245300912807300689909469809385741529918367586320385, 6895714718114699810017061511923964223032921983588435961679492662658913512739940832496546701713813217719197373518838172188089666939988418547754104642070909377859207607718590429349108498018834629432411946390352371137977013982368627629279504514739951600462241042749660532970528366449865066301535577788580058602304348854953288169335056338171922125527958220422306233004362530996642281031023175166354770010630912562048058962095406213548237084305432638136071355274733125015867264786093049456712211332529546627533842754391419214932952595378384378281602962087722012371712260551011965565965943282403905815037392379953103814213396423064626981801160043192334888995784828757216605463810591107648073605873183859582527494794705304369007140815420158331181105019858187677736767440606180348107276571970629250232808597751604032293031998201873675318990589699381376908921929728000),
  (425357020091363498020725903190523809088741769246, 116052322823057670992058836878587024338096678781711735658249590017435194563206879461674279523535990923281659079601926207372505804190492669929754170155939964343045588418991876306797746836821919401794724257511757567469182817791370269697783500394562841014321078303097217537721448043232249503651936650061478290669584660096585725581709298857139523763507450107759575510135251907860290792250061749494885706137434561696501863949868990976, 13494497872897495277996886665970978111189705510858589275231655762608784044267338497478334702052383264346014007671164057802236645337961266783434153012340281091092526523876327091741855162641110224436748885457194456072883182811166883596947362994877879538691753454312274629314627755846948426575518804527056430694688736962454975629022410163665264348341026679226216305711086851383545492971682690786770805608248582270860726442026817498915734021848518104033151825260249344939633085515547157818136050425920188332817428478452075839461439235957803108785821512005909372658674544414742333715808429770756066789925655297964853211931255524340966181024681095486866612810416920498346102964885133833830291382840845267133202441978890672742561959561331386829063435977159933178218865200763428050468097917514832554307344538067071231749147096842987336433296560825219078559430082560),
  (242635810032165310132847752682265015206576903422, 226665555985471149387159786803829382229713888809752283667186498910056464143221758479557279565521819724275036485310682360162228575544964255597569470644166450087247126238183084149926906115465285938487698948619140734732335802048890164538504308475326582128916467662127271267999091714345295493543870711163382181563825251475193834330704973804489509987446123266020675715440113515512040525943589938652977612582206997917786266136740352, 13494497873093866065632454567243640534197407381534629274686302723748295253929309308895135050382192240435370313620386909657523738164048683828407335543946006628951835067935237296363661341694868618044116723248938660804734620586996687265777146072596897533437315673886318102297006851026712124022137627310146125019203765400590739422856160203682606583616767120928536560610426195920322865336717008483074037443349417633708730718347428782733956341608632832375318091678836290635807782733707153837251183014908398060497594078064484101931268395395255882953976580289605033668424293629148127256313333576212269010642857571991510724536250431417011789077231185272580657573905384209005572349459031052149872615275779896346076652788149305363183306339820415309491932079627291777618393276745633391048815975669345541380993350793854572067075123761525699046748180664578353503322243072),
  (137049368452775651626449337389530452538831459533, 443569132422341113598448948183339353059291646545600621444554440540844706542595043751428798755387462394169881339265241544982507883700906919976839823138007579558032268131468610360701957488799423838604363914046958208039371732631970454638409184804422932761945503546253784517555413613701946054409396604211445000329440251354573258301460865699883025733463975838856945379693550642767982930486569652118524147085812414420597015314433, 6895714769491582486259707130995180616114560537987802605271821380490232634296024645689203211851503742634629542976837475413013484386538655696932217719436082035510091580053322436774498577481237503862595859287561313318357390418892585070688630034090656917198610820641939410151169624373796902963098271923262109791043005293399341846590867717586263384385492292701762172402812281752040634523559528439430906783358476160908925002401601912056081575092043342374728306576440883302305163646167128462000860760804027589329679646479336366566074264052538723729049684023051871536540637296674985796716243307949986268546719726938192413067973863231628279968225145612860994975216195650724832694829544066803791525346577797928700956234360922311973872195927323028482047282413018547754416751553635957094777518302949651896909016505139402773519944849072165533138465802155913067125176008704),
  (34287528452863935613308825200526734663655675091, 1692081956567158178705020708242989646427528909156780879407163176283599461496166004870668556965368661046685146781070385661684573688696346840219266953072088069902391766897867023140432272825307159906706348505344063294214673256674038011493787364453535076290044429569469806517224670076848635708592093212277320331380437108397540640565617601639754243852901107378898037805959669326601270734579825901927583822077485168898081281, 6909156554683246896660385477113187855525466281728474402708925995372899137465613247997909703301436477772301988279349496189087166843623325610378476173586676608570524657753907610627094008612294248244681664991664022778666062009853233982170019772942857499687964881411241913118709253525252529763829671604499044833470042858052431846285327357631531046946109259100614823913056275357070894015386505120905202226906260495728337855476987520740737090566186627640599633362272325603624076193064244366341172486526422925526641900475541980449488462296145985552653412421598822690706517417033855037571465090816460410476296597406119791204953950443450028652158676763376386085853106909711848327706174279011255509244826826200831031711341966137610101501038925782028008765135052299321787337132450254224661711584753729000422922153077493308285255685763266540069926319116987873117694066688),
  (8597068452886006610036592165238079348036174251, 6454780412930138315984264446898664294888859953697920365716194227120557088446027346077386089726470616899351724451844405344718637073221025237702465343275171395193488970719987665789302790534169024176229912927613525882376685172379577757734627014107120913638360936639530258459584771968439548553665217989697020037667453885738700405521721373380470480823990011224990884428831490637161810390517092751419488677964774638081, 6909156605959979321352286257233780925295700207811528684533675773964469583525124868436558054522712807623477269637811730672351845823275640866069835138047705364213072567515547354256698214087478498292565456039453613461588255791396230874205425671528541766679035658094525929952705464001751876969169809804862789914567901557334382926725501581742631956118836087116767050443503052010827854045202961231124699016520005322438866111017771106492592189127590393820033456279114158821474151649843945023242923339545601937683323507921167079881904253787311928877305434904046475813773453313352437494968297962700179272791925208741315657745030314124644960338699456957659845612465740586125994643816922231750559378377020531901443145998234581597802783954111887317614031007314983514023698179759539107068260983527525534256873263280564767691069565420653123340937441828141246356636513075200),
  (1672573754714090627392547170622965327765329120, 24575035259130512275256557440579346065259917625128415812101012273621994343011112879450993762608925777136949416482485822974718571402489758422314583575880033480426646039724550909722445736450463515696385957984352384937994466944732973825179012454912441178372541596802852825077399061820772535846570278868760894674975038926264457991647875912432329091734937147314571510093614927391616900347875871219661913467125760, 196370787635567901272662422849385232917535303687427557368213043746638531682840629815961261507503194569326142636867879432184821709152243469327971414280771905366501288620519216818895607922038734378762807819390950340712412374766084914263214169045867307673379567475750399021080497479368360034311328990144637192771311215040413947347213929420291945216304060937136220100145789187102649294451907783254352688989868587968940288201486226661948817800024166648285347577263049389327624892856802264303904288235139113275767945676579839525755897679068622449401082224062876569814712481843528061372196007922720595673491585172926053795399130590673561692260646956508429759468315777737715663587476373025420106419130429094386859980809905917333671807312140706804171381629163527734692574756349674822653057942947683358892473180002784511185584352556638559437510176466272256),
  (947796132938176165856621580130355596090835371, 47998298481852061147774587035770616087511227635867123849578757262496733014906163974909254034082449409862945639335772311957720679797236680153206266601839032998797757403304157651201996789321586948793637082775412491769348749841655901934217103012387752882225930643963569844248746272850955304158489721626296512524358971243934104870770501139366642049147316105539300868503856678316768896986031715950384327426561, 6909156605959979321352286257233780925295699899202100655401476524971197362364832333720036665975420004890276139060738526627373017703427429254656932858324842053976694887427715183209961937344495730849007109598645300734085697594263707176889516612741816470781213027705040366496430309500386041033755096220282897057589308515047556438810704492300707570629664648497647219106766244461553994691342924568041718243139350648207918503958511224859105373233175252122597784772345095916907558782190877253474934566668652150560731815068183493600208795892595302449740366877363967320660787629730231144413720569222345982030741175884195847446732779401225758100825463553032843950583197080533958464646568292683731020139432148512200173727263710317797135336644965898047783800531195537325122809932235164508818711349277054566816679824018632414709237752885344829161439340158226144479705825280),
  (568677679762887374091359263325267601076191283, 93929417388049008635710630183106014049069254714756468881092153104811550999053432715208939020329575415360548982354235999290515334978058879995229136216151928619485334680839366611302447714787680849553489937207421774503441238805053148022583906958674917410137494166987334339212962401996211492164320428028621042329550140007381354614759621383860871213369114883903310051091662526879487741040845528526613381633, 6909156554683442500377552270098446528795310669756231874794834769119029632679993285176343772304334205319958817690338904110343263900794199447773947383150150892721496540739707632091979330239975099411161893405557206676460357953710926764570144568321111429005488858133942999791272251756184812817448240500289005313029246078335741239321192569923515726992649490377495443651645560429690277523642079435152499020179720153670359186470354515979313140093294862606693191120388677763160990658643763018166975173296175582670075133100949659589016994518028128213401545317021412876400916835484812622127330647011694536707171075752799617971303511184059697339591080948372880903891863915456871955884770033852667260491810204800562546065797736217973166967283471977687181304051965020380876939174279720267441656933171732881482978834866741748269481174949063115556447942582650665982509449216),
  (167258141106731580599993862366381318605701165, 358313658519645013588723932273010754151913701542768406700504915628121221685705544913693182382421267755522710580025573806109409905645790207064471203285483004942499975076732297194280084596406870612679051348209910952974944871192486097178372538174918525734304386796819681764954629535189564233529523380619356962115522517609763940876151204897371529642612816686487145315107920723710321103411463051280385, 6895714769491778089976873923980439289384404925412809583058101188096120182437476421043009795453943883944998251473555581870768951257050229685369170665634510264686222006806876571693130251333741194969328734547033024861619064430219446026156481980806033291300476989409715151265450356677864953983370398414481594292449809217167019644513364895661695685156748901473064556711306679185885635992982443074967843644927428591309504533727788798071780095570146404053069553039211089109408541613794028792984319333953331061936721683749485998520124629904633275595617596983045555417318583633469485379455520944469316376109457136500562638940811799816195348367436265253775017206233531334611405466389674611971125790066686181985302198991081616072656416868239563780026470201419452801547858840621445819671283422389758578452838286715119734409956303630469671620925971295632372842444200345600),
  (8503656349354252202151216001911893393749195, 5214130093616051782633426951574356790917254311418343907274946747227717202376597525890226538338119840415249897384998019024688944704930593351333456234878950638427550965758168958723414742929720300331729302259582951936879164935265944448219425897502146399950721100438974269272396871783994690984591801849273785175919667760864880795193739217843142958384967391680191666486166179090957485474305, 6909156605959783716886027209596397893044627946575287958480598019069571460662548506850415606722617963047218082130892541846326822642383734446105936730467085756267362146607870936379422847997711820676147123645951117166094887618781248500814287273386790702177056527807945047771090103967792091046852279754061832359406616551314439979041251933786270348071046931610827240044035492846899386913398367790202438135520577080953837597485683202390668104564777381801789237548258728501631090140320183179243726110676974725809318154444018630630094061105368679280230672186899152319273711707149354299862454666648382405693883344293163859297968204942298708113018666918610364683286321327010581791212699799244380621775899248825142606674359679618367882691818074176745382768412703694584758919217929142331282875830421215968596605121609620323062152014323167801665751703449354297344859832320),
  (2230040491616370220508710051949185551315763, 19890327811019619263855530603554887874907871984645971470687916060408111183389565530390737946083486133324310868197234175887913840125021394522549789348290509871807032164211305353514948550861877089769814184137664143326898078719125274166005877673458451425941555162629813934762376589247664854929481568187296267231145568525729851267616199948700113875245710105223647740502700292141220353, 6909156554683442500379015340908335249747243352196667878982686766014158430740235117160366375296883635692904169295372203934677518134648417769070340891115335797485332469491721424897725379059931814729341338042645772621903866752933271677681840477799937477908264574117598730485408426129622207354250632526818494241522734859650220291808323735901574234566268434808761050495708304595603612167638099880275437253857913121076759771020232244677795093737046138691068489921493751084687832833285045552160841918536307317275365930697390049191643636144301263186372397562881924761912670264038341024205956869487342885564089178588867227990313587672162122488705611097034316200635843314656061190976549759358387319356499996614987348006617705104745937459518087275064278439334796217905311683350459143456688413879652477525699079203885301433345264911984370231174276893532017121610302488576),
  (655894262240108888325654555871645007883565, 75875868554341464527083249494052329573222549106020533393565903276061266702797676978829001336958411718418109533742911931831538992813762080539891793860700620519989080292975599714026383009205111273694525635501586393992721473747033945159475881860729920695265693670125836774295377939644871843790084241483838514204848560382143940080668441282874885437861828124815022725496716918785, 6895714769491778089978334148381596196657360451494438970944593636356826707618447919932940870561357157159870151453005660012245393085062114242408657070132531863449373622132937021965844530909389461163035191018762608740181579754424749335390038078522730313759505384829096230700293868369155427384793099313301531136377710900188734082623386918798569379912630431856745001970399047690548810543918356443836045507744197993357363796430992256583376885131348302133218848971059894792890572880580785006812950036932491962340809646483285624945350791193596270858576925930020619566911107377912131664940331811839493914794834597422441151463473579909378444000171796127232703771857170554919257922014457583306122912506645507248474275160353488366778139958510471604652438718181883620449862345236423409463810918194959171826262121306787716474715763316788889476191539124746264852930599321600),
  (43386001782419654091580262447551162788565, 1104139207097550442764603434720388048127953837162191482720510001200786327123218410118465891940103265949414016254814290645791553842784722164599594767390530684869009152473062263320031499364768577710801629592127147682215250732330709323306128184207885869825921266791217219437182712643084440491617777978299386003613200798746872940354537723960326234337948136387526262785, 6895714718215045666034068244942418933169845867615970504278784493821897132211995153476919249229578939193694743168385820597151267578359774633740553747628479534818944035679851159371087722104603139918568260217926153671921773686144568644567618238039470248129519699036967345510729204852408773171871947384897105127606385203733149293865721071211235636375244134972100343345256412554640642002025648467374790012766249936791193027086065942306041507515422355961326656571639141356133522662724069851612164628267798735773935687610336432397535052479872835180688664973233019797324578794777264038626528432680195500937513844666498347626159639263503666130386922243810724079404339207499004587902854842072672179541044347065393935130753945017296587737347984660569942562141413862790799003042357669156592417191715103761269350856292505315270241849153706093219474993850291709393502208000),
  (85795153007404057699444158103292709823, 233353910418880727686556666395859506360929046782747693054676120858650610766332575131940710298372930106702594705149575659847388807391293480537510784975000057451013589802324265255344847692742597503763353201651414079343753703316725976751483008351625915404913175995223708467406079003890091338866116163870038297549442718589977890279643546162299393, 6909182911024059043565306647025315059070354721826663833291464163076934239033836102225915448713078026386338024644813725162389307866877448771775085591363707818722814197115816564754548357732219038061075098075320925197354811509036903097835703084240916959602120785105515863430620256595869069631093977927291176862703168530519106682991915743302280318754266172231973064774764874108875256528125906641610985705125830614124636829939927856077257029225734076714041286684707129526952991285550152084167470108217427306339890417898053241818775572602553731848834356906397667082795116528474861734071783877566903927035727568552963297101751350471105893247252795468665700971363382460264837888125871385407683678467290623195286473809197964535400460685031904380424515397481159418687386247872473619067923793858281806863804487325712975297477418501639044909514731670429623814871471620096),
  (43252038233740726225413065476886885855, 455769356286876446513673040211835139454582141444902271956421575166270476657666817521089427456685645190193891278083278463754258613055894662752099004163644700070775614728042134420078191592890753829391614061863433833856304754129841318321676875142965517938873845424965305567608233736378798853875210089812863842230547867627690541453406411948545, 6909182911023863439100504966207154414331522971335612917488116147425363572604117449305526552938908555765560238618055777400569768756640150313877005079998756546594292193648461562641105358219056651286292845573913194215174400116593893910354571841458839855564042616522469539851308928265185718855466959561509483889367732193793009777141824449642306791665284048114304319689670029141370027055634420061673251164629358863326859176473992052851711842682932749350481300619285500356841789312596189093040110631559651012897438385484325918486699580907046154837518151425428711683434163754489581009722550612187958757079705426203937625471184943751809571732989511483014818228048362406278591559929373668088295882623499844485499588765306553701695524629511140996470060659101226791145383889050210832310233790769070852793422308017605702560398446690953833420973009505233301600321771929600),
  (21979175859569075761875365544035055479, 890174523997830810464068814084379900808257892072576516936867379600912102930593091442266213505806479905872781050978915549051646276099199971196563794822065797706008906526050144696212731597090653996826327451935335856432473047583359252101374339834746730541915799303764079314346315072979434734805567667756914579930283222577559258163243647489, 6909182859647177132150230843372931178777038325922885664956433563890815199676604463479599556826331816126215771154317223382235585070969947392381891381582548691578062220950367229903093650385093346813911917994141522245965037611790277377933579939556406282392582053813174457383687804934992316516652182313557523620391652846556337270207980686249565202827320752303046237448127345194046753181836415562123382004980988457191681636062728389479073622485053562104247505831832582542640550640502377398772845183610759430191662162773959625734379336962053840770602724388866204231257869006238182997446981189230607412249601135235087019266862682820817201755127528709787380886600136377519741339563932391622362545026218934839270085424973300891168786402117279700950502801387028917341829424300056612016828149594723453538956499193998627392380972320627340662781288282694857789092701143040),
  (11342745564031282115445820249586759543, 1738622117208514168738791823147948554793275758456018031623809713525789913132290472427445043309740630504917126861870048500626821612154261723496705340398902388311305202088761072803300432562174484618364151295578220911905129559662814384739576016763939087626052327153913959014998519614139148273027787300851813966635056011399653106674565633, 6909182859647177132150230843372931178777038325922885664956433530431313717538781073867891505069097859658921981443811659942457460057131960574465942642506316005285497196367717037003546988454470123300678007758875896391083678399666917638449699278433511384938659691249325539514290684574235223103855047116638202729290245680131309917318747383450393949695187996372188072580925865248685594011180249441297417131907150614747427313060701820845921503794665006927584388325110017512856303970095895117188891615921953136177884866563338132386644012729879509147112701218229350288835176897088211839465709185107678920229019315863943967012471875696009780535992653750449182577337393394567923445785151103317138192544659061132430450871555948468199710252678101391671865257917183134193490981791302773788456215462280326358512909693731354837047591610136096682923538401925048219765890351104),
  (5997163957453120465977881298511029117, 3395746347923746286607207272150908931954545253969575272083672489582494695369778937336825054262455915760109857619694169676523466279334576469450154518675528344929155601916048282854359531427362598024276257543215902479183344825548365906983719319576363252481797845232019614447067657501171882237710866526387101778118864325103086576336897, 6895714769592123945995343727797881952064481314884923033718042249813032809343708734734365809846026459052980831602722465189912982949515700173671049885384601840559738709293056448491417054467104320963526544772331052250259112409321694041731572151093482350898450985412647413645892830501001639870393784962184741366510972599603022329404544090348377838953235995747765855174029497128310356152921363610905154881703479193922354353029529589991482196146783299205281185830568900685602722362848645620881382539885621073434677274269013008062717363818660534552968168393029473218819255373716637473012308965867877883556568379741173008062220759714211552573806936115235374857364375951175613717898967578493354993895352059481483291188935236989106414092286804388356377359405980351436059871399561817767561465710465095551089361531639219555467563239886468124762304396419007845874052104192),
  (3336101636479788857484064780806094205, 6632342336655617756003266036322976402297503915879574822380440637496034558579678579348734671644098458812621564173493276757993224233508018591565426364356314883036404896389603768091642823505675004660958008560095836763376055047475273340243160514718907975998366044582285259173430253816326937458176488765249004442370098016789987590145, 6895714769592123945995340881389192636346470722267015891968344072411043707039032996491712673293395717475103446733382144669204167173330623031646206020417170632886659213721628830963163775957423530873562536420813313276028589151399319121018530099540498141329343211573482779380056542767411207311579184070887226514739574219160298500902978344618085062982916414654968202349561415330495669473731874287727833845418516605572626143930171065826360025637305734121066554481849932185228174319313163914699703071862859028989901345488664379147718247410582949348796563116236152412330492619251287492114571750773649360241151993985434201437779997120071212511675033425731250324829423268596564931152098189896980143852449529419913881375841903994887520101282527549169041221338599470225481005649767214524384815529518639968934550062044076025173034446143095256453524060113595484781045350400),
  (2001660981887873314490438869342649982, 12979044493331293401856512527928005090231053458376935985356066478610943289215415557061553287506618510255297115798516282884855801300004247792149626065401932270299550675572170871201101560046582148776713110649942452686917226112856683223196098892030353868750392216189008831769122207358050602021178685284911797882198858569210921472, 13494497873093865318003270735866190111160989782950063138474904251859238333457956138840008557211778615598645308752803944620912336648695497655880365569364585867196986087814631645002261677146873536802071615593453406630312547381101277984586178039399247137024989070316088096089934954399909357653565619924441354561758498332195684342824512928453877209580122883261259014664028675564718314147359166197929258134942139453566337782307042730991351011985635501551866357928278918662055070213186633362779692082809058840287020733739683114665959181192361103600253937084370466045979306809384739645621290618006137123235373088623310965990879360149231679865555057587717378534451138702205360066283500591109741570625979232889331893458912938453260749545082385308799028636385031180632690548992072768569876009285663536908220063934881366218037959239847808977033573132180748197794152448),
  (389425632112305101547140806585147861, 49414612992024092644340627741657128887636361414791024041903818894954500474830701011724421671079737479684128474337302878895945022144024059122275612219092093925447812797858058377410042206328767952179104016114515211091459932257866613899905567259116729561692293625410696626657845499726644304677023945578309284811113597501441, 6895714718215045666035525611761641320681928061120646716885479507028459969390573361363747249075375591459877797622597180621253011391389740306023244382703880516149931050083832765139311580770247357636952925976184199775509741444254162106293175888538954083740108781004911774906353588180911019556575143670745995693824391641330358121360074248757864448656870839307700846933965424007828380194551048684205613296857367164055250437282716023547445735642191801609831161753559386261367629944641564536032850371766814434909259707234499209140705382863481687012351947238984535358078183672196579099890434534510340414034828733050107617320919572094502483953928935431911064650364543794457871278785460926511453888842591751791387958352920178005865755438145863963023742408712783769521292183695110355919345197276606904356045504044765938996349314109398794727452592921558152662643401293824),
  (220675983736017161779101563381710805, 96513283449925526502926115886476968847498656190614785545400216189909167467744348778601780345750961429525547530955471167584429908587703569161994610224428965562965672708405508939160838789064287376439051123018070460753878539616252198060855033882760340464761263382714428219726680648400108774934000790282282891013102239745, 6895714718215045666035528469332717569994829771811559001415910447500475255659053232020850222160458895735254774048583696437995950030831779255571737081788948251706097968287853491085195794412786291444777698859673453531037687850286360721858551173575140652276170997335243511212006386524763703748091436680900538901330919061683523145139878842323005810703828586503891077717178165603100967009317878563330196202766005280367341532991604045723977682624128855507304166431919172650885353977137608812017206527405664850250467819228195693516022955151287657010033787313862417642321736126592849225073291837214641089126838072822731683308179246937700797815893915674325974316575496274791665929177638143545614339447884392764764930368974870345059766565566028086071763340148481154277757070629060987208208503980890664848820788669782686091933180236240548578455424999927667831463949107200),
  (132403570385886950157314388734246526, 188869955214906998401652129354985542424104249196518193409264899289354954531674692140765837645996353643507279130124724228591124701828769936792337263650814833517718949694465668855770044043559910511806628923415769897699094867862536184420936864116459286516899109660920102023326457118497292621908617585479155691783717376, 13494497873093865318003270735866190111319616238003594271006557096498622502415290023454016452622863732667199888680834778096341527098749878238869222159327105754856513865491636173133662728096708369302029157165002669015761746147601403433343333120697300277970301586142674749287183472643550291284618675704082841266296092237077385488726827078658622913059307047991319255246509348696608195690128553470203404311169117945091594928746116274333086294884216316193308025351452947780720103914167843431053936642728793325997255411491481900196857960732231768485417701097828934283795182686984084300466091389005768267531894906939378859698590371822808882405861729434228936656103229181691725611540366691367713546028402990660196338400024835918717338259660092185385465281628588425345903713950040532849035090827925893977661721087429295536248815386344750943629658805779264494123352064),
  (38942226439011345681513882581466720, 720484450126114980170313828706164657924973926095063330797372090359721659702180464266462389322553115219521553689508102215063474975419149982362925331133802003095063096126632519396988396528157146335992763544295924200140457492884446029114718486213588688348288582060036874807104914791791066326183072002230798254080, 196370040006384069895212000130220544442339760071820830743662419442538992214375375812455540349648059597023703901362777901535963286909036927835858548338687938241798361598031387450942048076388749889987944974926517710709253109837355970297485159956923444153902207963293402739847447039029098184706670906354174198785714511384543909393196892126332040250022849061369056640126201723309179161603699111522353605351405019285767312747472771261545143661448167465147478117625284545366584036192087286565587579175988984437180725813106043284305062006108730682250741292238164351497197042861035625473379295465865836313918633144145157659264098549430933969969661405262492725009525526770687905132581628941978987422600780432675292696465753296476279356297870706865269362004209059640483516433161293654921698986754169408293792111589626655645443012497792637136624355146465280),
  (1524548383460935473637263799334101, 10463951320016201881584635771105516132703562299338888240794743388477305493739095164337777434047992321447517712355432156400887551730037978359785433776503635615566730304254085391110180664496011509507376342226725322892730638578607357921628122289556163484428798223379518902878303623982030782427358822401, 6895714718215045666034065398511970661436954331653209351337886871746586230608328055075333647271229045903138751841052295698586835953955195854282406553964051443678047065102327135984892930082800307549454518501888055764937359279630300377430924388899856208282228658716851291282747386974794246946688499601287757093705215161223126146055441873244981474000167501232771492608226596806984436276947629613809897770190078540670625082159860382438406608995905973619223368611148017754895034745333244690349444254420251677459831930954192301454923068477168921280892996935249090518902326140016767426359489748583824119392848427856276054922843324088693415724785228423018080291298672841566921058352501447383282487088733847448149185515401126070478890132767610628386947245160487352334448331595268679519468315779635912170767588085757356172653533275115282417954129302643335216188761309184),
  (865369605263536789557490302834005, 20437482732445026587557650768092259006752130777045847172987051276496831879273759171481579417541923637152758951148174350694194081881905411615321396412733657845061596445651179186753897825992916475386145514573283888605816772063874797373185729092917538545221629693461141389988625855120821459930578945, 6895714718215045665287893581499815515522328722400065204487135153010146274173487841276980316737709529037869929410360790274658692939102382763115519054214570941151586207002431208417202506179682647789705372214951692167237377274259606744237827905243067554150000381627267562219815938810391881694050157885116879572656785321624850818701334358758830277188771028226041214989330041781153835045261649183563782705312594403095109872879597312533851585873433838408754420462379022796373463228004170326992939480474029722920591770655867939852084873241015684995735460879508778835208813206935067782896003743283016571385459619752135873975856484567030020374080891989371207164830721102658606404422847847600813272260639264188414336883007193039481262923693787316097057894378853530384238148078086519167127942537872997078169498087381869564736187584786312170009256805913281854786292940800),
  (517201911047385522983223475202046, 39994768703367596709511356996731409532510487986328804107473364447882153363753832554328097433087477031885612380511865881668863573654863862985596413141951112670840983880582703320346768659056346482273237546250142304630640374787574939913876084241235613292884159371046987330403338935454279716307456, 13494497873093866067095525377089863525005208237809375304516896297104061510073942997808676621296128753803045989087995385369977078437331255356239161010748457517465170919151789531201975533067031028102178752855669713965772858072533291346570587420031414799560536358423887207242438648208154755168322102390155951478717125886248754539396280382841939545865695661735086846305576573568816243256902415744136598924028422563700938191384593279130549571612070067825277943137620141994586064155623439626152229529977028102466603228537477720395701684449269112943704922998384952700048759753867931721937337429784912104024816742433691508339673247090946840155889943380117462072857742339149988064515922492690433166882211853772172281806150957954018560159985174488927337515188027620232501813536187613670666929775339248853795057536476364014693986618239048657400949273985717032970092544),
  (152118072027525987303500545943520, 152568516810304283318758103946884471922430055583444981171178387537363842935244893577604713305087422979363334299440150854207900357233656969335857069136865919066994537264206880878590507696905350586853841815781797808626284246693925371608489627779018533745429965830538128001939787408610426880, 196370789098638711118885413815812544248120793582160031349101427101191966569035544485720561483987917499812947316305793047837338938616560844042362768585477599168012494827386205776988177364958302110779226831877258170803427644872862579102865343859671620996035861004665988283080624676156623669573236605649464493822819961255768690917392050388517300480206662447121975921926655903987139046483037789547887729429095946326205891014708380143156190793701107114562348924325945856715566633627234263791877204866424034826194797228012761341345889930477501888318634461627810762285108336941641537598991559410346196914391782438000747984593858098600749066495664769125220344295953943735315864054127946924508770765764245340408394758025364570619825593612408081816443757444144872595240254852262930707390543052267813887325353191930444014389050229363623335616021308878356480),
  (7725211893708965027933426147712, 2220155653919508778378118798410480348061652346048742627939028764792815307815617436366736477811687051297103550300626398847823959793562798489924988708578682605291516909678091091689851854860187335205382284700964224217048496039412942540721122122317093650961311822395904421886164992, 749092254652124441984900187819608752253090165561012879151482776017376369147011808475303661275693661727628970196117449777025267745897417477042144308977741121584682453132336803528414403260471162839322749007232117901902777090546103312982359569242200519783603310912986382581433040945151134803786538287597261933419120539810726458710721317291179878622581223093453218091919181742668069870379228328650537463992812547252334388016751338969366240713087557924321508405003356837674211978555225102170172257742311342314963493447987753424572633074732090322176684831116466526453358642611053936773849337958576322165783711449114236350917001767704946808927425079809956906004599923392434112282772861077749184700873623547339084872030007489066082103583398737960848985959197484785597019037218374932256511365560578735000054916585712802565141978186309583998673747968),
  (2020784192543473630365263954328, 8469221702391876876847605135918139470789042441592255514010821170922882591803820339306864464653839717677749530044369975940183775771416862114798472974230739978192330882979459563485185070213939411531683506291762953399285498410218473902964609847818062804358118319712033046528, 51477227767433542761039378271240501249415491885119807274101130695950286493933446615722619259539846694096028640357644942676961856474173520399705503211494003159362246870645777830991794966283725823260032066876008383663908797976253664658210986441984303829101424212827129980477366700792558187136167087434592699407113053292170640791322244721767280888946449075578265188857811690498696068946533754225408928334118045229407747808624102293185283945895060601937080360715628666043937137040033557210513286308471976416353506667052166036911477152506357366384207921852934438291512458368765117333037566449123046220560182135420226383775671592202717651514230104668202240419323072492009832484864100904441033934490090995224714475011102268968060693539578083358407564541922244367081867231774784967562845056348474854486626298249239649689425099215981058901035134628749159432192),
  (594211218995441622782985732486, 32307640113012325655555514425209524280739105125375384069481776993952772356933948431647274027318044149179025364888013308189727882973639333380687923660839896035293232020822894378275564418923138111278861148692890566836621610667530331044428660502878277920818927197487616, 13494446395669729342638634930841507674541653601332652409894685911059561658313447992145458777929859265582017180463861817706542671663643354072749038899445525951543752196596133661359272518711249141958730485568823214667379111408060598169368796082424224093534972322593479079835184558346699126654351139017139486220828125708897671858611192837543553681112361299170969755036669130245041169869383456148051334600643989397547218138986026160988986565340738108974673962334987517478262115447314681317924709270763522085950859796655250848022520819913908702581814231764954302675180018449893568400163922529322209443539824087030259733241348222571130498497806030553020900287090061923104198195823650445107301660853087637923577839800298350225547689201097959856394006033013927290954818812414608167420284019460967128715308674949411223819189598905189339649880875151075126683163951104),
  (23273272762553122114766058285, 469219805296267077434707726207379085109903554572069519467768692435905830704026761963892283977790590538877105264103503714537220713567278832263487758201383180120369261534461775927126149104686365658117962997148387753634779104530956419144386653105195424415745, 6895714769491778089978336994790328010336337918273291116990445437685152973925269856634805865504079813808208978923453946050150690068095880162891293716624067203842467749228315523142330186260498245206942270846237103307621868414034644616461542023443668482452764223233342606858463357825889209535576395609951240125390447898790318448012867527242149668983818916795675951645908888545659469173691501651921867414121583560817916722579249146794493295940431282549451291403133108829596651456958304690987529560354247108414622843358288552068643058950021583407869381764907846609056377070455880600573900436859506822332956770891675643508441087993580930836202526465852971323082440610696179098452426170434875944300858175570206025828135194822790495288407752233215104303250031988635916722251847956411384262565047343250547378618449085905475940925140176001734558932675100809061935874048),
  (13204693749302932254737388885, 916448421364485823993305357214559303746338094069206933519845200918598665628360912381092164533785861266029005904884770165122886117140104751992365215191882008020374629381071993443219069976499470229926267808279503394165542561465995079819706872947561201665, 6895714718215045665287893581499815515522170404554437394168075733123110118840174694020099983113490971965509908831211273237018881559254131682963364003870068208532449878582612229456947234844911883062278988280955896962234312590021736330844952848015205076365695333253076704134464344324449340562577098773841841759497295238434993198555242165355137119224329231265185629035221887889751819737808106025286713387230035809065346866745307217101320023414681721398743278095399820899773498835891317546222707849137488707847733222735336146738960666011988047844717006354949064961218876241499348401673557870447743835322651104294648986740005863255277225529970867780296364200674068590636427535720166136112584414034393749689902818512773467963327346731725798128611300885763860313112980368279387579910575656705503075205592497701307935287746015799400031908662629348494771548658797117440),
  (7922816249581759353701426790, 1793427454881768592605487986614541276094800367191833362817069133766583819898716924036316849094326219571126208888996117014278512190172895679002396976457439470958638100566431768192340763852446586721467112574139660844205577262478855033819714748839887360, 13494446395866098633552764337711592284662585277371021317241308631071183852314595426318683519949725795335812558814440035745830308569293213883004465978696313074737823676654607668894337351114107824999475265396464948654957287867510000882863442238116082205052618328457276752344052049005596771772119413509088865393870390752856808936286170024759909688340063982932312910595048075225148243237010783662557860374337847602049254380878066207601216453685714901904562451466433642984917441139015927231845830211879355546623931794800621864004564533843212924327255937150664915456905659343999881117421470858403468550522677127903551475409091020141489992377755054660537955596196209963156941311130644275733729016157044556409575547306580701311721156746088230600474072674155394717831693356009436025070444701877045487811841705158205169725138954189413710759004461858062150604381224960),
  (2321137712017874219730101880, 6841408905939021770646316448662827882723075866065959327962726616621399653051776756113353333729349515668601639326536094263315967086911141093093533132026138091039689622748323113639121463451780808925222279940390798714007434234053239821735737425920, 51477424136724456890446248355850622181091530254027153896821014181203151538936991340456653966199115321628772774141528650264183229195429091737743526898512442402802379902806959401555008107259209727729753631680467696692135173640308757655932217473269241591929985278558161629457958967426265788237626048439989654309229648394042487696271729659105346660450991737505659702991647504533424368417846902344239425484898000160551192913448958134268385095746593717290769068408030646104169729188929791904457820298619403964386712402573562406955873079950089340119023459034762426266210201474346082073536125711915792840096246109631463352747556005650387097580248876610055943045129271091784366509320450670182574592112618050415731928446723543702257838600069978863562088640398380521815109673260540768614863012940587862995819675431247027691480873819716945742699811938097032069120),
  (145071236711513776925959800, 99555602441818653760802647574205590102400686971173262753683291181941112288816503750032070260393445981346003421333603662783275920032204723555869010193435401039413158394321642202680187318011594970751112395861645804226798613466343014400, 51477424136724456890446248355850780807546586093469606961450001387241777686589826267436648074555858604408130398264558856910325572961019532430830981686858246102667635889651794270664812817658541768262848775821440497577927996025447887608209693889482990356256594671775102953260705723054203094914608208414841072519234792911962237905043367466051792990839222893863207191051923484655176183022423214825493457459076131942178549932761359456180374593915733517867994645402764475158715625477932982178490484350426662406778359316714178852655588533222208507266536140709186642035665621292185088807757163385370661335907079193773725781173367195220607734545837735016827229271080365365534005635537845386600261718710766635525576619869998342007411461944558104898844441975162402311895278813799781615627819304897501156884612612559969351012029426933170237711779905687677776691200),
  (9067082004867993061687326, 1448724687242337004293260507608728804951543736903126014245206131941141191035404066987501979947718482198555897887818237042340567192845488877095790344995540855540711973758070097905668802498695485634499012302967264299733746176, 13494497872897495277996886665970978111189396298675467186959396591046288248837065390953727022852114953171442572967178544610251660419977286277417619272158806082153051951862058090515116334480995681649909732430226495545483190547179243764846052856318987742932697516474668462513631532203448290773635738586225416545634330110230690269732995684720182509211849670486282297623870543223690052736521513509839240820038028505604634240566531054360807623145211285917290705370459100182250639106623780612965257809728566922685309131472411524793049188802371665281641630179029177026602222306771095521535469637865114126913246405112787068452945790693773365049897368191670976555729496912037197086393462190233713387350908979739871983801974198193888010195141955617722723197434665623121541881319803053135113265597692091868753373843664801493331878015471466369192344099403019258915979264),
  (566822328553059033417720, 21081718837992768447922724700892770039778461866367174891025823916038191560571700927780710783705938051238739166852069476144342925839304687877106018117748798825762071456231299855644942288851843524967698044687482880, 51477424137473549145098372714669416874140128945350377856787247232808568559581831533861151668194341392107119115354198405756633700766292198059555558803415810822591074914998870321009926794994100252329368936920410510135763297969213393828211372496248509162309692184239454851599205487416651136937814053110457218567158598981817948704915980800875776456047590633015998791260871245754520587837061609383892037780701720114874666720865365768621332599979673325253754992174929482228230972875415483076371743777595666401490954252028756491055586835418308346832630283396349982190083957086962279585195293668137518603920941761445591966974842087678790471177390589251511111565620971961777297044847602909547857687062769772068689005625810131112299419630395973427355379424612966988080384075915546853145299279845914784653524725456037259122485561823293755016875961458871270113280),
  (35556099230222228921886, 306779385398735298774076930254564474399880613477631191538291097310905200768030767735716659766438550015765151616465846678741131149351184667351494797861204438237447784314247817741432388812677508875158016, 13494497872897495277999744237047227424249114412804014604899351159122493241680695236698127425152266676717049309652590054941555252160001714436140788290903042922767112498086906318419630487687262599984673707953691598718188786915264320261821268954297889033449889290810063395133226957617286492969016719522546905898652037163142989839024219696906582664653177590431791548660877379085001985981602420467503686319810267904302775735188167616720023124573281211135554897966715296178556585540193751556372717450951833880415092959082736775924545312533837262779688569628703743906453247218688045176205817471759729603584569182565767000206959114351174001704426165060540715761634691739411355128809323781105913873228969557506364737545798450095796903267084725221693088845636744825402681835148883110335487473122996613070371516172166552680211891785633549740138825565023516391012040704),
  (2351959869398397327846, 4464227610197842679687089502269605685231951731189654533995222882648579802797468764865997976058511751147268357271972932809823710231698449859260705264769111352188258407476240501091727101395456, 13494446395866099382642161440561155766404002960106175734548958383456617570480566529302411779137405314205806904233534255428372017402240436653159333228338115617187158316365564050021631066121620161036843801722097357403053410550786944941302673291306623678167667441546086216014345163404354278977133705808746226263945474955910587556890105051703071494841263009778582402308507284945942171051513891525800476782936615827894455957361034038708199008215487806183749988586961251716839273351166338653258579592269198172888027028326026703019577835178987850973004322386885784460497412578307761253072605910523399953752115607698516474592362893045389480267754635674180129138601780031164972026732510831865641835975962532233113720610863484118876677917183859709288529854670797720297089253937982738553113335856728968148932377901178571977154231164877075629190605875737566339078815744),
  (5419154940254958387, 943490613234965010024242995901720048270546578078495637457610563386772820917988494236665573354492160265597058293915241870663130137491716758070991388740832509039596274177, 6909156554683442500379015340908335249747243662013962914427550052567819976654083161104309463717898838810756594985863673442692637252416597083197373232791162878000511916607686756491304209365003843835977647321088899947565184149083269776793600909934976856412799191685761213016537674528586774273417853884405523862847697163850841294374416672251690517645257285524421996497718041999043411163169816978864062322166318942683807919169773195888248901268204645596279476015234065609155624665078567433400736264525928461559771808709379868890477005106355217786947530399078551606118185930969631372046730874041918011867786467511271771047477741479359175778165891533628747661005794832047027988640973639734710363941710904220383310127298035702016952087976623419993461497612165293617306288684531328876576683748973994285404221314363221124690705695900465321514211878354561576831908052992),
  (3074457346334086485, 1842762119824512930297276625225538801483792877220846541132719189264790182405004341399619950655573469529714219037438273109782713175664408756471474175818828419820683265, 6895714718215045665287893581499815515522170404554437394168075733123110118840174694027199200840001821715048966378622422075061493608234254589996392548697787720545156538978952666651378390124768542964651741921435091419919202187975842355402667946988692378274134841136595368928770321790169322329702677635407072751330108105940367437395256159493808935560023458751375124653748364921071651405027912616984689179714729840167526775598951060667834054902778840980249915638581953431510723126825464480146361511604060137135367382174091904398622407994889171489146127093169422345848083838501023659506539288390927049299361876996279624892071003278641325784918032193732681254038959080085272766715002276887199680631994236754351625254769074682789990665727876368249062616014815917537658083657382279479106360140287683583970506300234843232433296782414622651674846686830272247647950602240),
  (1844674408659445350, 3606160588491007393780170931128579241111544168358329457365522684364902491269210656832395319750885319285607745762942929316884482467579237187563536002420629773222400, 13494446395866098633552764337711592284662585277371021317241308631071183852314595433431739771926432395938268066921871835722638221506496526056294612539834218231080613327653840428399609323442517153110322240138318882461371151340907059709967590842820657039831413966953065038266845988375592503241863415734106742487995003190597662573634643749175727619134483157864461764014683586634260400193220210312021057272465965373413065019504312658253753997936557148753471988333610977116685673833132912399028787616444711860773878509579970254613252482348343794460865720354640536648113390172632952590764724825805975751754608748645876884891711012804791281982372408321791429698729832182447383593759271147493051007647836028304388660757526088434039740465975552923218908626757943825265174865565505413660730388679334672161168324242093602156741593471796919275729775016235190691718758400),
  (542551298180413560, 13756463412664287459190216341543581639702346938059664224609518421758953556886101418210086101290183578422943687607492843074011295909609039415068164915818659840, 51477424136724454032896973560513410279270610877678784488388105333488309197593627558715412371965666962780886048915451272500041484495848238192360670983776776150246709993306033578426586380422861279417532652896452365332399043136959678416778535390849725713190247491549174132125700178661326271249270182365512576988631765010808103258135961906199248821214181028051306690073936967879164519428617687368485331506833380856146444846078162791889379733130503244710843507502231217741511399233886480790120955319757178504142837961139120686858726824587624442100895295319359166184961420770219668645160194870211303547271366451871964283197993814504773028009107405997064479033041907859923836411602368767805934432324254751986847076057546192245890054687701711869536185259618003508541042967775607833385298537218079366018377547036454120265822881850287187099383647065634966077440),
  (35888061544396920, 200182889426133920622094944312871144110918997217284064246418313286348614514190391834285993219163149759796129949172583167412459401703512303604858880, 51477424136724454032896973560513568906330776313159808315502050307864878259983696143538038634279562898756362251471456431439900987309561035791431318127239722114713869792317367067381135195013947481542072118921065407950353768659701010378042454716420205643074381113155278323516249690641874181192052614057251236846726097368332391521796124881396937876430530402125064152280370741024147520889389998905317561586365647236574497898474139295927259550933252309539208756332821267667613902210798409139902518962398759167426509873478967875138002484058586963486441286170395996167043262537868586661295268061291252173943733580470101824362134886592719233893344011935508566609769050388665187773680656625980527143799747002164239718690046737824006366445086991951500983727491421091159402640469859773285558306366361300981560274418293095474698100272207906480266891278055196590080),
  (140189753673720, 42390375705124982564484880266899924246720046929388275769799486370416749999489639760268522622366910441451509105095266197831680, 51477424137473549145098372714669416873535019349311807094302033190588353439976227738348207293714704105024639362972744834728191592530754093586460789907092814485332048125226191293227459909778933726526851221168001665856281473012625702330943504321500893756464864998370112178595318379911538321515329317162770063579832627004198112878410778608939568907175809277356100360764682234561935444950441935248506314411747089875844529034870418787843585577783495565002143517492418590125490722099837911637498107956526981392427645301462641170694753503408487378637280060347186935759340916874349168417281475976996148840094810731039638738754311750584812349804952380356682098600802610026563336246076526834001090833485595687197590351820873987230846619581390698747880597754841509384418134569906287286537438625608860556799642788687274464285795837884010094081855284176439507681280),
  (547734652920, 8976511217182275974991527311463943545663773520097294505370376717302214317288856812963990630009017466880, 51477424137473549145098372714669575500595184784792830955006564736518432056244595959009574988525669523711408340173930486671646750890435094853137203748234159310192169974920033931521350440599196858740105487374804935169857932367302316420985383125837537989078234306774564283447884904804576500139666175986261334732535457243342108330929800528495695709205699326914170766779113701993650910464147723331154783429256938345488924629335341300078053413173312481998376576075916392015274632721345465271683166174860218223293916603982942195006850736854900290073129872163320060810678084756697057040051492413425886093737580721566749959065894267999322095592624297013095527655604632011598541933999834603662197388108683597180470487174401988295831943940315930584971984973523014110928997627458747366483153685933262847749233247736508994430351120740341556667155025941546223534080)
]

private def L318_triples : Fin 6 → Nat × Nat × Nat
  | ⟨0, _⟩ => (33382981263656485551337685777282918491075831351020744017027104991973689243199865946138138935295, 51376882293455046119435231933468677112224103381145382721954296592369987635114734604102604460460354398288774775691004941696648035265859239909653104391025339969113780325822844098016807361495295590828389122817285237921323134056983948527915753613609457333259615622875441872615511871266070599284834337471568163054859912448389562193093809188527249186411504608723458129760215075930594849608265353915616528864452375986054698070001637624172994913331886350097468157135138089405586871898794844537070907155238896164108919402467635929929253713549293285185380927128538241178321587203474814524817750251256982939305064663517162396410157980274331943873696530604074372226580487203006884443834440559236720215757986891353258075597032324930975540460043972170790664844420794266556890372153664001807824162105637549449034997801005201938625679504001115614359544173370485768705, 6909182911024059426352908998651182342700766016565662727567471423222863170466835885721755455608169690979372751561185281965858554204594667073791064489942375915936792545547559375183167554529150612431288592881929841439461797734231883401256254204840119286143190864772325065052610679593764324074381103182920134402557012699207178428974922481271482689897784910353034990653305813216137909129022797891076450035016577631377910006702889676366214913664015796950751139944536769928190922250495917120035814313630751713083409145650675125164300215553276822550084336835120728318347028687795219792250372858287601068394800584929846575333597923773481148584588248410887856784167588657556895022815576176891561041179831208836270667887071410248715386970058266070495240037471677538190789870526541188814275356993043187625589986679229124135183473300109325612828237579598426611959308746752)
  | ⟨1, _⟩ => (28948025760205513282259330031317365379855160771318389953399969755732193834048, 14274801829880269746276854604867257916358676237211516835583719108229192035827365248505417847863236352836157171043124951167458668086868017123443644687092625385782253586766598170223028537980263294796406184552062795048238483368954086585960506801310375827140176161527796082784186810147451151092132868373708227950805469120591118040257968723826839748514318146510447981232685256245810844287542054941768448293076456515667638748683288669968132107219040666891413296667980651772511499310242178887263391682737033282864385532738028237326069665872961518175983676750499668104219801159484487608236735239269580265173795039067922097490922982606439622128924490449639932115108068435612342794811118795796512768, 382787602351625867283630728548856979878793062654982597216054893522531923444838195361686711234734079170776643908157365355795709764627967084237057273057137628407048136714845368288692095718321387906986297837787758419120905971845310917430727634234238446117515504601764519665945511335194747132970022189666354174239879547155777013462865253754549744613338948740733831394938573312377102566995675506297981945534241751426798154604252881231389086532434168540790260645303043426162051365715278850533463508007549052450623019615376393449640285493929155393688502375884104351264653082303353867097818235064900327494132968505587387580646991875686764938464349044454440987876770782799236184896767546713431510037636931748357595926515409024702217498381733512606025759102940389830979765444318097244599189492278234024896328606439887077002295617813566160747195623538688)
  | ⟨2, _⟩ => (43422033463993573293254771983530272639232125969136449922604515704508103385057, 14302682302204254648125051586517389279476564276737320579403218490076662738232306427397170982687440398151038447666673404270564013501303594633608343387348027966029712574425800458776601895349195300814582078374636465163833533763281700275440793361410329978630504735712824404239614463569665272535336538388977264341419256700594538220646680500797558671907793184911120739384948854803062388655320387624519860198421477960821101483482531717917542434569309084798716602265722301269144172263801264054354215138436705844415715180176037727944437594038918211505498962274672504855582327131424596653516654313830252106385915788283718645025046889874353873236354119537353359079267789696426416422396681214027104257, 6895688413151161931074912111985211323087820240916076843314305039783307651441970415537607761407833239794499105914126590174506148114666527645438623572211227650758931045699544345858877459959294951487918535042487193336125441755607586160260113033830283631887883799292631933753773225487637715097820740440163588922469070929166284644189866070495822303531172508954579261219537179971117658285600278511862524589220001299624275588783302249360117044628477648813968462148622369104857514688698545299807019410290458723588480467053523762070309723329679908002078242142454876834134274627178969799107700732366284190017652941761213774074322221934899358917144745304092406935205807394457121879043971373662013449590582242972149611554452747561763914266493562646148898913051577338178486649497693177153679451557928390615044710028389731547821879864186454494177502063782645584897723334656)
  | ⟨3, _⟩ => (36185027886661311085571955812139084146382296097682129434607577484296002330593, 14274856283927777529288276864597043329177265862288715671020866498694668134418813841717042014104376306550408038893381836175480489001961618296278246745843798699267707590359769675036883471310868451014177999414949739458610291808017796328321213981069375835379411434965968662626909746624584438158056113562906007814615428522177761617808754400180690679065588485101986728753051787096259740416344476833276740508150653096913008288322073704008147581445802813571439060912774355129435804999653784517047009673452926457239170435574988763379790142827388273270403567964104269753301604264342046083314808836987683381407137101446696829630929080559694788236906204812459666963968759582114657887266280730129334273, 6895688413151161931074912111985211323087820240916076847822740053289810862921106972493950800679601030851115622002039920035580474097782162422940415355395366184787823053803049809538736371774359022358530251960177465733977462478042332600116565638436307300666048565161161925742285791211262231742118473568217054905121874069951288701992348151873920943821817935798943511854806085392008550886439523418032289613147271838504815854352872149644159263801301017667615905445875432406310085665234935004470409101683352607115175284849457717577123775063363410719089405560997475157332922573596786365315853400811196014180818512028816813903249523444409979912084079427711569241418027342779108948379365568912282818084799647846306254472901483360107613416722310126816638438289564712233485165913674798087844260493972508163611913219985020019151902957464587743239783607947460762747805892608)
  | ⟨4, _⟩ => (54277541829991966604798899222822456808772423063926052869610247274987563223999, 14302736862607323969775168030348209429429565209675998318815829128574931158118850587501645611788173916524139304594345472574260724332043574582013165196519274868602214823985586241066453578444274120214188088258083246027147258714857449834723673802289221892092951011509863347038692677400146787586007882618018190856578484720897206756237178914758031023117045330341020728378309773505653873161601844557186383763745083464593581489966881691368546516953921093939925498742923090145216102954193540425974148579023592141995373532203517208293667136784838704168639867162899834226794443971196508662532957003886415314371055315636944983408367818630151243972537742159766526443188826957992837188425936333000933889, 6909182911024059043565306647025315059070354721826661533980836033744516641671244315325934509339824664249193689649433884479534449669387912132230671094036873706509193552650539368315322483428309336418932194878497061603370294797165828066515408288536220204264404521615704345788773461321859488170179493411821105974395460925418076549541733429947706275961342953111821330638416432260838484235226811084649759827835612737096549446195105732523125432971422005568158048572635556014681863996841670331492210866707323279320950527837548557380447514305675748316378008658990712784894048425718763680193871211031953010236198445441648714086244478385722934964542654992059873291663141876910366402796535920058290944392086296864532981211304231147686881602944349285432708072520397336096143114837128376069332157156064847523620777012546753808456672953773557921211396886583781653754553565184)
  | ⟨5, _⟩ => (9046256971721275738451081534596581997839174097943780798621300156330854585344, 54454255233489141575959308107746289555272162865786421474536386484888718164134269110553901726167206983055892807523986697921387526902971737038402847728960831264558258592889280371740917981875281256778968258849674890401916881449657953694065683112362102955532487528309685834485540963677437371735251466856598373393664539127377716477166986073752313149953913074345528752841758057758125559589091834458066329144990776039337314733770329097466415158603542800567155141368692243889059253061585191990516663175319328893189332857761265212758068294657925013019601803361362437377017118560816553926852576409190949199780148119606015648479664829237469730610817084614244387905453255271751782450463835684864, 5570313988790083937073526789006031120107132752993130555953421673023050261134111817670619513132827756662150965628717312948408342392341563093238638817325815530052375656550934240881825313254339306250028219474721125977759616461940767754082613932587600573908611176782374095655232248870587595830748911166511515130707734856280914430408467481082836891880225693416784983787274308183365210059861545778092049703964070354565161331847394888563156257654638856320325932182328007529747064913818391926843769359642887485593229799933010137280148855567317787060932345896462852620253967684856437792258397281953404271486561206338845770658656791307558978229390193762597416182577155137169320417108850570005680982590086059529445450816181680940769004217654879228439569476172663077531162135233323188512875771677464741097932447568699322814575936897341978574848)

private theorem H318_triples_map : H318_triples.map Prod.fst = H318_bits := by decide +kernel

private theorem H318_triples_valid :
    H318_triples.all (fun t =>
      (gmpOfBits 512 318 t.1 == t.2.1) && (gmpOfBitsRev 512 318 t.1 0 == t.2.2)) = true := by
  decide +kernel

private theorem H318_orth_chunk_0 :
    ((H318_triples.drop 0).take 12).all (fun a =>
      H318_triples.all (fun b => ((a.2.1 * b.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

private theorem H318_orth_chunk_1 :
    ((H318_triples.drop 12).take 12).all (fun a =>
      H318_triples.all (fun b => ((a.2.1 * b.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

private theorem H318_orth_chunk_2 :
    ((H318_triples.drop 24).take 12).all (fun a =>
      H318_triples.all (fun b => ((a.2.1 * b.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

private theorem H318_orth_chunk_3 :
    ((H318_triples.drop 36).take 12).all (fun a =>
      H318_triples.all (fun b => ((a.2.1 * b.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

private theorem H318_orth_chunk_4 :
    ((H318_triples.drop 48).take 12).all (fun a =>
      H318_triples.all (fun b => ((a.2.1 * b.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

private theorem H318_orth_chunk_5 :
    ((H318_triples.drop 60).take 12).all (fun a =>
      H318_triples.all (fun b => ((a.2.1 * b.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

private theorem H318_orth_chunk_6 :
    ((H318_triples.drop 72).take 12).all (fun a =>
      H318_triples.all (fun b => ((a.2.1 * b.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

private theorem H318_orth_chunk_7 :
    ((H318_triples.drop 84).take 12).all (fun a =>
      H318_triples.all (fun b => ((a.2.1 * b.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

private theorem H318_orth_chunk_8 :
    ((H318_triples.drop 96).take 12).all (fun a =>
      H318_triples.all (fun b => ((a.2.1 * b.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

private theorem H318_orth_chunk_9 :
    ((H318_triples.drop 108).take 12).all (fun a =>
      H318_triples.all (fun b => ((a.2.1 * b.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

private theorem H318_orth_chunk_10 :
    ((H318_triples.drop 120).take 12).all (fun a =>
      H318_triples.all (fun b => ((a.2.1 * b.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

private theorem H318_orth_chunk_11 :
    ((H318_triples.drop 132).take 12).all (fun a =>
      H318_triples.all (fun b => ((a.2.1 * b.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

private theorem H318_orth_chunk_12 :
    ((H318_triples.drop 144).take 12).all (fun a =>
      H318_triples.all (fun b => ((a.2.1 * b.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

private theorem mem_drop_take_chunks {α : Type} (xs : List α) (h : xs.length = 156) (a : α) (ha : a ∈ xs) :
    (a ∈ (xs.drop 0).take 12) ∨ (a ∈ (xs.drop 12).take 12) ∨ (a ∈ (xs.drop 24).take 12) ∨
    (a ∈ (xs.drop 36).take 12) ∨ (a ∈ (xs.drop 48).take 12) ∨ (a ∈ (xs.drop 60).take 12) ∨
    (a ∈ (xs.drop 72).take 12) ∨ (a ∈ (xs.drop 84).take 12) ∨ (a ∈ (xs.drop 96).take 12) ∨
    (a ∈ (xs.drop 108).take 12) ∨ (a ∈ (xs.drop 120).take 12) ∨ (a ∈ (xs.drop 132).take 12) ∨
    (a ∈ (xs.drop 144).take 12) := by
  have hstep : ∀ (n : Nat), a ∈ xs.drop n → a ∈ (xs.drop n).take 12 ∨ a ∈ xs.drop (n + 12) := by
    intro n hn
    have heq : (xs.drop n).take 12 ++ (xs.drop n).drop 12 = xs.drop n := List.take_append_drop 12 (xs.drop n)
    rw [← heq, List.mem_append, List.drop_drop] at hn
    exact hn
  have h156 : xs.drop 156 = [] := List.drop_eq_nil_of_le (by omega)
  have h0 : a ∈ xs.drop 0 := ha
  rcases hstep 0 h0 with c | r; · exact Or.inl c
  rcases hstep 12 r with c | r; · exact Or.inr (Or.inl c)
  rcases hstep 24 r with c | r; · exact Or.inr (Or.inr (Or.inl c))
  rcases hstep 36 r with c | r; · exact Or.inr (Or.inr (Or.inr (Or.inl c)))
  rcases hstep 48 r with c | r; · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl c))))
  rcases hstep 60 r with c | r; · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl c)))))
  rcases hstep 72 r with c | r; · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl c))))))
  rcases hstep 84 r with c | r; · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl c)))))))
  rcases hstep 96 r with c | r; · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl c))))))))
  rcases hstep 108 r with c | r; · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl c)))))))))
  rcases hstep 120 r with c | r; · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl c))))))))))
  rcases hstep 132 r with c | r; · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl c)))))))))))
  rcases hstep 144 r with c | r
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr c)))))))))))
  · rw [h156] at r; cases r

theorem H318_isSSD : IsSSDCode H318 := by
  apply isSSDCode_of_triples (n := 318) (B := 512) (by decide) (by decide) (by decide) (by decide)
    H318_bits H318_triples H318_triples_map H318_triples_valid
  intro a ha b hb
  have hlen : H318_triples.length = 156 := by decide +kernel
  rcases mem_drop_take_chunks H318_triples hlen a ha with
    h | h | h | h | h | h | h | h | h | h | h | h | h
  · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp H318_orth_chunk_0 a h) b hb)
  · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp H318_orth_chunk_1 a h) b hb)
  · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp H318_orth_chunk_2 a h) b hb)
  · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp H318_orth_chunk_3 a h) b hb)
  · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp H318_orth_chunk_4 a h) b hb)
  · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp H318_orth_chunk_5 a h) b hb)
  · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp H318_orth_chunk_6 a h) b hb)
  · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp H318_orth_chunk_7 a h) b hb)
  · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp H318_orth_chunk_8 a h) b hb)
  · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp H318_orth_chunk_9 a h) b hb)
  · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp H318_orth_chunk_10 a h) b hb)
  · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp H318_orth_chunk_11 a h) b hb)
  · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp H318_orth_chunk_12 a h) b hb)

private theorem H318_ones_chk : xorSumMask H318_bits 91343852333181432387730302044767688728495783935 = 2 ^ 318 - 1 := by
  decide +kernel

theorem H318_has_allOnes : InSpan H318 (allOnes 318) := by
  rw [← vecOfMask_allOnes 318]
  exact inSpan_vecOfMask_of_xorSum H318_ones_chk

private theorem L318_triples_valid :
    ∀ i : Fin 6, (L318_triples i).1 = L318_bits i ∧
      gmpOfBits 512 318 (L318_triples i).1 = (L318_triples i).2.1 ∧
      gmpOfBitsRev 512 318 (L318_triples i).1 0 = (L318_triples i).2.2 := by
  decide +kernel

private theorem L318_H318_orth_chk :
    (List.finRange 6).all (fun i =>
      H318_triples.all (fun h => (((L318_triples i).2.1 * h.2.2) / 512 ^ 317) % 2 == 0)) = true := by
  decide +kernel

theorem L318_orth_H318 : ∀ i : Fin 6, ∀ h ∈ H318, bdot (L318 i) h = false := by
  intro i h hh
  have hh' : h ∈ (H318_triples.map Prod.fst).map (vecOfMask 318) := by rwa [H318_triples_map]
  rw [List.map_map] at hh'
  rcases List.mem_map.mp hh' with ⟨t, ht, rfl⟩
  obtain ⟨hL1, hLg, _⟩ := L318_triples_valid i
  obtain ⟨hdbL, hvecL⟩ := isGMPofBits_spec 512 318 (L318_triples i).1 (gmpOfBits 512 318 (L318_triples i).1)
    (isGMPofBits_of_gmpOfBits 512 (by decide) 318 _)
  have htv := List.all_eq_true.mp H318_triples_valid t ht
  simp only [Bool.and_eq_true, beq_iff_eq] at htv
  obtain ⟨hdbT, hvecT⟩ := isGMPofBits_spec 512 318 t.1 (gmpOfBits 512 318 t.1)
    (isGMPofBits_of_gmpOfBits 512 (by decide) 318 _)
  obtain ⟨hdbTR, hrevT⟩ := isRevNat_of_gmpOfBitsRev 512 (by decide) 318 t.1
  dsimp only [L318, Function.comp]
  rw [← hL1, ← hvecL, ← hvecT,
      ← bdot_vecOfGMP_eq (by decide) (by decide) (by decide) hdbL hdbT hdbTR hrevT,
      hLg, htv.2]
  have hchk := List.all_eq_true.mp (List.all_eq_true.mp L318_H318_orth_chk i (List.mem_finRange i)) t ht
  rw [beq_iff_eq.mp hchk]; rfl

private theorem L318_gram_chk :
    ∀ i j : Fin 6, ((((L318_triples i).2.1 * (L318_triples j).2.2) / 512 ^ 317) % 2 == 1) = omega6 i j := by
  decide +kernel

theorem L318_gram : ∀ i j : Fin 6, bdot (L318 i) (L318 j) = omega6 i j := by
  intro i j
  obtain ⟨hLi1, hLig, _⟩ := L318_triples_valid i
  obtain ⟨hLj1, _, hLjgr⟩ := L318_triples_valid j
  obtain ⟨hdbI, hvecI⟩ := isGMPofBits_spec 512 318 (L318_triples i).1 (gmpOfBits 512 318 (L318_triples i).1)
    (isGMPofBits_of_gmpOfBits 512 (by decide) 318 _)
  obtain ⟨hdbJ, hvecJ⟩ := isGMPofBits_spec 512 318 (L318_triples j).1 (gmpOfBits 512 318 (L318_triples j).1)
    (isGMPofBits_of_gmpOfBits 512 (by decide) 318 _)
  obtain ⟨hdbJR, hrevJ⟩ := isRevNat_of_gmpOfBitsRev 512 (by decide) 318 (L318_triples j).1
  dsimp only [L318]
  rw [← hLi1, ← hLj1, ← hvecI, ← hvecJ,
      ← bdot_vecOfGMP_eq (by decide) (by decide) (by decide) hdbI hdbJ hdbJR hrevJ,
      hLig, hLjgr]
  exact L318_gram_chk i j

private def perm318_A : List Nat := [
  16, 33, 50, 67, 84, 101, 118, 135, 152, 169, 186, 203, 220, 237, 254, 15, 0, 49, 34, 83,
  68, 117, 102, 151, 136, 185, 170, 219, 204, 253, 238, 31, 48, 1, 18, 99, 116, 69, 86, 167,
  184, 137, 154, 235, 252, 205, 222, 47, 32, 17, 2, 115, 100, 85, 70, 183, 168, 153, 138, 251,
  236, 221, 206, 63, 80, 97, 114, 3, 20, 37, 54, 199, 216, 233, 250, 139, 156, 173, 190, 79,
  64, 113, 98, 19, 4, 53, 38, 215, 200, 249, 234, 155, 140, 189, 174, 95, 112, 65, 82, 35,
  52, 5, 22, 231, 248, 201, 218, 171, 188, 141, 158, 111, 96, 81, 66, 51, 36, 21, 6, 247,
  232, 217, 202, 187, 172, 157, 142, 127, 144, 161, 178, 195, 212, 229, 246, 7, 24, 41, 58, 75,
  92, 109, 126, 143, 128, 177, 162, 211, 196, 245, 230, 23, 8, 57, 42, 91, 76, 125, 110, 159,
  176, 129, 146, 227, 244, 197, 214, 39, 56, 9, 26, 107, 124, 77, 94, 175, 160, 145, 130, 243,
  228, 213, 198, 55, 40, 25, 10, 123, 108, 93, 78, 191, 208, 225, 242, 131, 148, 165, 182, 71,
  88, 105, 122, 11, 28, 45, 62, 207, 192, 241, 226, 147, 132, 181, 166, 87, 72, 121, 106, 27,
  12, 61, 46, 223, 240, 193, 210, 163, 180, 133, 150, 103, 120, 73, 90, 43, 60, 13, 30, 239,
  224, 209, 194, 179, 164, 149, 134, 119, 104, 89, 74, 59, 44, 29, 14, 255, 257, 256, 258, 259,
  261, 260, 262, 263, 265, 264, 266, 267, 269, 268, 270, 271, 273, 272, 274, 275, 277, 276, 278, 279,
  281, 280, 282, 283, 285, 284, 286, 287, 289, 288, 290, 291, 293, 292, 294, 295, 297, 296, 298, 299,
  301, 300, 302, 303, 305, 304, 306, 307, 309, 308, 310, 311, 313, 312, 314, 315, 317, 316
]
private def perm318_A_inv : List Nat := [
  16, 33, 50, 67, 84, 101, 118, 135, 152, 169, 186, 203, 220, 237, 254, 15, 0, 49, 34, 83,
  68, 117, 102, 151, 136, 185, 170, 219, 204, 253, 238, 31, 48, 1, 18, 99, 116, 69, 86, 167,
  184, 137, 154, 235, 252, 205, 222, 47, 32, 17, 2, 115, 100, 85, 70, 183, 168, 153, 138, 251,
  236, 221, 206, 63, 80, 97, 114, 3, 20, 37, 54, 199, 216, 233, 250, 139, 156, 173, 190, 79,
  64, 113, 98, 19, 4, 53, 38, 215, 200, 249, 234, 155, 140, 189, 174, 95, 112, 65, 82, 35,
  52, 5, 22, 231, 248, 201, 218, 171, 188, 141, 158, 111, 96, 81, 66, 51, 36, 21, 6, 247,
  232, 217, 202, 187, 172, 157, 142, 127, 144, 161, 178, 195, 212, 229, 246, 7, 24, 41, 58, 75,
  92, 109, 126, 143, 128, 177, 162, 211, 196, 245, 230, 23, 8, 57, 42, 91, 76, 125, 110, 159,
  176, 129, 146, 227, 244, 197, 214, 39, 56, 9, 26, 107, 124, 77, 94, 175, 160, 145, 130, 243,
  228, 213, 198, 55, 40, 25, 10, 123, 108, 93, 78, 191, 208, 225, 242, 131, 148, 165, 182, 71,
  88, 105, 122, 11, 28, 45, 62, 207, 192, 241, 226, 147, 132, 181, 166, 87, 72, 121, 106, 27,
  12, 61, 46, 223, 240, 193, 210, 163, 180, 133, 150, 103, 120, 73, 90, 43, 60, 13, 30, 239,
  224, 209, 194, 179, 164, 149, 134, 119, 104, 89, 74, 59, 44, 29, 14, 255, 257, 256, 258, 259,
  261, 260, 262, 263, 265, 264, 266, 267, 269, 268, 270, 271, 273, 272, 274, 275, 277, 276, 278, 279,
  281, 280, 282, 283, 285, 284, 286, 287, 289, 288, 290, 291, 293, 292, 294, 295, 297, 296, 298, 299,
  301, 300, 302, 303, 305, 304, 306, 307, 309, 308, 310, 311, 313, 312, 314, 315, 317, 316
]
def mat318_A_masks : List Nat := [35, 2, 4, 8, 50, 32]
def mat318_A : Mat 6 := matOfMasks 6 mat318_A_masks
private def R318_A : List (Nat × Nat × Nat) := [
  (267006562198511599019788231044532680513661048706552400860814287197668294214722673504474423899200, 133507372950785575209902678351581859185287229841066187188739394155090836411335397156710162235392, 198044345336456232341220510084908005195778),
  (133507372950785575209902453166833516153895726052306555692675575324853313330915000505489109791947, 267006562198511599019788449300567736692969031235353029856087499268954452466039450043058249629835, 198044345336456232341220510084908005195777),
  (66757778326922563304959569424518900393604459974028576458646113281077364225200814478782219649163, 66757778326922563304959569424518900393604459974028576458646113281077364225200814478782219649163, 4),
  (33382981263656485551337685777282918491075831351020744017027104991973689243199865946140286386175, 33382981263656485594760381811453317235744100979156337615439537912103576316665558014794536157185, 176266276459795902435349111713924810539016),
  (16695579685872617180635814322690335412527003669210339074615779336786475121835632872052150274043, 8351879829476213232412216480279381470407790952217490457936211551777280711291300108472928403456, 176266281641961458479296639846677263417376),
  (8351879829475714573779915978083789861838011003001386037490295243375256643678286767900743202823, 16695579685873070607983919068423915149313275011605997713190565453478849354706258057782677012482, 5202467775106964861097105697013776),
  (4180029901277036578389262449998926590397973095268414991377702768340203418990530917459709198332, 4180029901277036621811958484169325335066242723404008589790135688470090492456221860196872519682, 176266276459795902435349111713924810539072),
  (2094104937177459541106486073187752948625163347112254896787801410748348429242320027103344459776, 2094104937177459541106486073187752948625163347112254896787801410748348429242320027103344459776, 128),
  (1051113547774301166906991520989944793012178662975628062798443720918043961612705513625956692923, 529631840502351580055863798349603397785714338215985003752988518828639990100791980327593148416, 21778084463682208001234384360284778136064),
  (529631840501727865966961809914611301406299408740591842224057537768211321989220051484284013772, 1051113547774685119001330417905138636990640201923457586927541566934636299651524155336578597001, 198044340154290676296977825039845664227584),
  (268890986865249261161018989988947550393997696157954019861908234356425433579296047244332466039, 268890986865249304583715024159346295062267324293547531162055222726046517312826874119773028489, 176266276459795902435349111713924810540032),
  (138520560046758024119884292778956420726178120236997405624095813162342113996573698290882707456, 138520560046758024119884292778956420726178120236997405624095813162342113996573698290882707456, 2048),
  (73334414143156734477181817624273246902408625918656889298597598949268658099783112590385741823, 40741341191485820218472408356204804162003237351875891931106929404343196111168751098510016513, 176266276459795902435349111713959170285568),
  (40741341190853146716228297152109379417138642831725952957453282052826546135249449058324971520, 73334414143535664089210934873796882950849557097106715323415907695087783043449008304984948736, 34359742464),
  (24444804714511888029736978291265627650283185699035571774471969231695927681149669434994982912, 24444804714511888029736978291265627650283185699035571774471969231695927681149669434994982912, 16384),
  (4108760249349018139612711431353991155612820417989607663757970699299425670182723859443522031, 2072221596725110445413232735774900337860404842135770207161478105373463331938167144861761536, 176266279045788270413605875169955615408128),
  (2072221595792926231008216910698074244527273834405497992754444685790093248683230554832791065, 4108760249365214558757349627821146372929104079971910828566432368866365497563816959054774280, 2606304490561293231557403889139712),
  (1053952269006803778481666850984447522288615000873719591432080415304209024287841356367724534, 1053952269006847201177701021383192190558243136467318003865000545171939381718170764470419464, 176266276459795902435349111713924810670080),
  (544817605613771500240701144931364244407067316251751692657237524591682012257899146417012736, 544817605613771500240701144931364244407067316251751692657237524591682012257899146417012736, 262144),
  (287577161520886953405518545945723180123110379937756368754477104785135391943333623516757889, 159765089733856642133629216346877149339688492458146031247660263300566783703513153268711425, 10394749778361321065064268878053376),
  (159765089733813219437595045948132481070060356864547619305419673633593372881816461512769663, 287577161520886953405518545945723180123110379937756369245156645005235446813705586010587137, 176266266065046124074028046649655934058496),
  (95859053840276352453633295949337131543535345327943244592573804255611507209951493633441793, 95859053840276352453633295949337131543535345327943244592573804255611507209951493633441793, 2097152),
  (19022613797074438453461389914462134236486214821784153341488301492902970854026276427490926, 10568118776183022715818107076083077789516091216856998591642216548184827346668823661510657, 176266268671350614635321278207025471291392),
  (10568118776139600019785512877014933537317139269362308673588311353929139312969565499038105, 19022613797074438453463176740328933412547967268583668227333265968217395177289287084343304, 12980742146339577828520265326264320),
  (6340871265672180802947579603417142696203041326193401937782635699000658145367085915078664, 6340871265672180802947579603417142696203041326193401937782635699000658145367085915078664, 16777216),
  (62695646402200027820198879375486545438420817660541898191787448476636323841388717452719, 31621006845554267968092431090272821629704365129475017174072130474902639323431236501504, 21778087059855396066925149037006493319168),
  (31620074661339637771106622543887544183528420837299099390735396009512525801740828660434, 62695662598618949002460575418260373256575016412010414033542070889740279208509907959939, 198044342750453960842649454579547505688576),
  (16082280714411223640285584637209378581585814567884435676938989939132383637854343757693, 16082280757833919674455983381877648209721408079184582665308630365974175078058844946563, 176266276459795902435349111713924944756736),
  (8313383769895033687674393236565502651301321586102649824594782158865193342436278009856, 8313383769895033687674393236565502651301321586102649824594782158865193342436278009856, 268435456),
  (4388146173646047275242122197547933101778636497952385389165999301458328882513096571002, 2437859015915823494047556029502446872589368767924551467109104730063346228523765727233, 176266271267513899180992907746728344551424),
  (2437858972493127459877157284907498135532769325624061347191934543340025148479778064263, 4388146173646047275242122197670294224355430528858676797625694994962933829961284648962, 15576915334405268593196987507015680),
  (1462715371916667552194674828587639836532940951222516372843508637613023503638461579266, 1462715371916667552194674828587639836532940951222516372843508637613023503638461579266, 2147483648),
  (290266451379215329879001044974715560230379569810357098050759155792689628781979096533, 161259170211809515393515317177975321239610316512168157482719455827176970978458697729, 198044347942735964097005658546719242059776),
  (161259126789330010034785791553184310438846546848588347506122217111193980525772548778, 290266451379433584127257062092768808287066392496079973973359483575602313587184369792, 21778071482940061661656555839989391294464),
  (96755464494392546642399468039598885097392188410454518822501829251085694437053956224, 96755464494392546642399468039598885097392188410454518822501829251085694437053956224, 17179869184),
  (1897079694019569887722075232889838338314048793769522180940453327593644761603375103, 1897123116715604058120819901159466473907647206202442310827526793285713415853146113, 176266276459795902435349111713959170277376),
  (28948909197218095205259345641436994913778604785282123911694324578895983706539, 14475405590565897069345758929192625150312046200529740102491677252104717585054, 31305995940857287641466805540468251688960),
  (14474898042553570767897319910078721545756536743979173951259835407426116738644, 34150945489047743151562582055477435250834853865653065431144326816288249350689, 198044337560697360710973750650475139563520),
  (7237892465221308547659820428427391547956475354495232575807623832758594100431, 55649954322850840182027416566834958287523745665817489164240587548104150190266, 526076541889516991456510935257320244903936),
  (3619389676555177437534676277020267999675226419824406925654560718782878676855, 47282373676391174964961564993326904890454288200333513352908812646549867792385, 176266276459795902435351417707017361424384),
  (1810138282271464133859085407231575129854288208686528328034729049323424891611, 55649995569038516733334253386075821356473893250684476859459127788896974111406, 178934760391633381016151424845578519055433728),
  (905512585104931347696784483040395301504188087285341414570788864641686009725, 44568565440546002611486005614575421085622242907679215615958751987318837543425, 176266276459795907271061703768203516182528),
  (453199736521664953057705075987211470302187280655652950763254774983105574357, 43875964788261247230229031836720708640864174211385572219181111268340411367467, 176266276480731959040330299068222959255552),
  (227043312230031755732492127468015505594647028756157968704818792174509326207, 43649739346400430500400761755597900026123970177601565251668813377750582755457, 176266276459795902435349111722720903561216),
  (113961635734153769658373624863065376123819510523362930740301291616533954624, 34151015353179366195804969354915391637053611472039248338430735188939920900149, 8850000017169127277040338198359309287424),
  (57422529661245461696055499566984927346062176126543397592792010366631507070, 43875896888795736048784561892432875208091573964569321914365225127831710728235, 174905178145903203312853808525826794192896),
  (29152976624791306133983419528749506515979142019702419891917204792803619917, 44568513609370792071533031909552332402902846766692951814363906705155909419162, 523354280497442626550827007129385634365440),
  (15018200106564228358766169637179861019755732947467226527483773796639833983, 43437714234276962973027035797767064381549078881792855166678364525305919012993, 176266276459795902435349111854662298894336),
  (7950811791502748327695910398547308703233289944974891447371664816848794695, 47282432380836041924959523500853764766125326535215294128286505181362061508750, 531521057161905147188931107927678708088832),
  (4417117661945976529978445511435181788124548955634585414073488156881583989, 43437714503824595497737101414259215277183974078573308935698923959654268764289, 176266276459795902510918504795622690783232),
  (2650270597167585910027551523421430642299274133656893298678610989484932981, 43649739359880609522045794694172328999977954768590735802957940960246610231306, 176266276460429727886597400619371611553792),
  (445162692242702754752048675931100287699699970014821952020922912525628907, 5202260597704467399880825535004007817650574015316377643630232105259316775457, 204850003080682069032399057766149720637440),
  (224306809145395297901531216064579957901752081444135420263102709908239829, 43422765320447030415304317412219479698656797971105737562024004097019406822059, 198044347945261367217029921998042738720768),
  (113878867596739987895407307522825315706861092537403275703779911703741517, 52242648191529989564568287110677025203317286933880072762127310867298823768202, 2854671651680594291775902603816939543288872960),
  (58664896822412339045059375031632191824166538449974592269356623179249663, 43422754699067195445998606543660507568439955788542463548932262920046549993473, 176266276459795902435349129728323320020992),
  (31057858560576380660459777534885875282339044505758852564247172944774215, 54956525552622314264688407905651794668483047189332829243715935098914662974090, 11334805647360156189620786265802072609783808),
  (17254365866992114534720380217362390326180019244778282229322356480767989, 43422754968613803547706268011880655916449711947981153348723840936577534591489, 176266276459795907271063937401886087315456),
  (10352619520195261333757406067147957313520505733567417674986615352554741, 44101234324561824919831404732044963687184949552988295704110023907394103345291, 176606548442756954116090439956644304519168),
  (1738969422737649659776893948234138474954139204982255920317765806834079, 33697822545522376124217328765429145954166061874877235291145845932957802397739, 182391379844657132063571100878853673844736),
  (876251129385690635479125374245353315154004881594893893474394261812693, 43422697179181774609524081374333253161776715676490267682917578264985747947563, 176266276459785998914751786442344636612608),
  (444891982704990988984934962778972072197605342254774120704218378826877, 44553495638476637107390256439676735648746497349116759243431432232581461508232, 178988525011352081021709375394317007323136),
  (229212409358370218023788070115672965058857164750951897425303964778632, 229212409358370218023788070115672965058857164750951897425303964778632, 2305843009213693952),
  (121319760021021492329164520352679081358539050534904930249047813682295, 47267413978584180074645724981412445768986297101350627117294436165105513595010, 181710783967180252043853726694497083981824),
  (67399866683581661869944897340044338968146614266723598522609760764034, 67399866683581661869944897340044338968146614266723598522609760764034, 9223372036854775808),
  (40439920010141612297272796232790575293321061241271730682774541074561, 227926735762626635966996817459319545399143971291881493046884029479237287936, 633825451229843287272998305792),
  (6796153240967109581717587107217882133865579680578678262843427009328, 26701310681008968230046549952794669583141475846784824634922714162579570297018, 22836338755041419881970401769620115853273989120),
  (3426159898157627004304177785698330172025944934615536954084626921174, 30319830723296733795193238125147855583655188497823755664209636953217000572929, 1427444375914052894659702626154408848411066368),
  (1741163225182792963301423665547593557189918338832021622914403386837, 43422547644264870120451244346067765463756495219701083059153288434773325879347, 174905149590795887683770363990209472757760),
  (898664888695784602024727865339148726726381751272898101414790133623, 43422696033384041255658431099143515271536267499867807809471944642990644463753, 176266276459795902435053963808745457713152),
  (473905331340629864798795220930514003292080443904603761786717849055, 55196802734210544035229579725464377933444355338017795483827062278096692150315, 615911094511843922545440602083572760707072),
  (263280744864964623709607588865785968265275651974976993048755926909, 44341511775801760557397289420277557695494333081992634473959619778107234386049, 176436417643246468146775757504813377519616),
  (157968446918488383126931769065460787156375169015416763995223684821, 43422754699067403544475338082898335757315687193217244759884798427312480157866, 176266266075202195188216157036192706068480),
  (29619100863901065646274740689822432864398839003787497901924992492, 33033474232189537594097725153159081832475396564376045851503905992036487692442, 358657625170310553192402537022309395333120),
  (16455061266780549615683449664448829514463689270101134597800425174, 43889148241725627582954982323157015375814519906899332851824638988072226652289, 176266266075301220570914826232113458577408),
  (9873036759579839332984420133646975078060107722523039539551074125, 43422696033387537952842738661983094583941490352430360273301874160028889481240, 174905146992112148751205658762325612560384),
  (1851211459105713636572015259638605944739558593743101108777187143, 47055389189926181525611308803426679993768894558577907197321440055676774350858, 531521067525572571092005997826464542621696),
  (1028456041894242922120696952058554115077944191253568072528297994, 17668740250747265342142691385960245933153753421534832617274918902037479424, 11529918733510246400),
  (617073624648055345862710825408622763735956780105642498408906761, 617073624648055345862710825408622763735956780105642498408906761, 151115727451828646838272),
  (115718370495046158927665049686777366596004394439050926861061191, 10856022815763701570128731593012870071266270872626437020042179166066166007946, 713828696340472976790442498377584871481540608),
  (64293214527890776769800658925354437680986217689511208301320189, 43422530661018322266044163018281685621609941599997865848126375901140032227329, 198044347945271265297177940213216980238336),
  (38575928714818846634291679106199533415400218334805885388805325, 43422547645841081955721323219377637807374761460196618736475420065289120319625, 176266268673885916003274258767694518026240),
  (7250052507564266609985568885412172246731615770265398650814663, 54278056279800070827913516542844311508274619229211844818588671024444869771403, 184518113473366711792717884223898146308096),
  (4033037868178592718388377812213687040527208403682911861082634, 69287062948289473014185447704224837951394092334627034845044084377124864, 11619287038615879680),
  (2419822718991565434589875675267651102127666699530801258694921, 58664949684246242988803482125662939490064857820766094254119748227891336, 10384593717223132185768654637367296),
  (470782630154049774026441769322048711228049363695662952367119, 32567022940433276969714014467181676447942167199467799312504949311240540848264, 179669089744758192171973972459130969915392),
  (266776823753982649192931271527852511715758575782771827443874, 917483988884227757913655633197403666812071535784919127376238078886024, 81129638414911629433757516169216),
  (160066094252360359486489830648282065367832774234420304971921, 902161585880092164864496731186270606843563007451226556288497975296, 83076749736727542397776427848040448),
  (47078263015400105731320538425964536596881940861240465721487, 3625625445658834871259841551825058142056306787150360033230868168502849667072, 5444517871051928216891168094750563631104),
  (1582496966186829107180448549457773709993472121344495860004, 26701269432447855335465709606509203870770201459606714761479125565209456673454, 89575930283878671066677661565840285816061952),
  (797859247071230269899626179951654157147585909254369703644, 33033638959934888340163070296970619936573594477187372692801990870802815287809, 2984276357906796289992601797259389101408256),
  (405396154474485148139658831955836500591211082606721746399, 55196761486393392889873728007618336327064893448299119356650084229684231110699, 569632692643862209469068409238478263418880),
  (209236724512889358783183568542890931755247586038727014263, 47055389028165884458497899897330956649726309260996226264750928758067951632513, 176308811755661019742989209633369396084736),
  (110580071130496738907433738027971945597410834341531079125, 43422547646623985331295389638839455644827545407306650097499000510117644305965, 174905152195505907068643664433114022674432),
  (61540213092026281995053990747909097575072819424670875005, 43422696034170398744631728630028817288744854689282427891313654847589050417795, 176266276459785998915034828671725617545216),
  (36779895173067370383194434347587230953574888485940952277, 43422713288536269738435204421452012949278329638012920247914729177950701453482, 176266266096118425105162990293738491740160),
  (7135684568748866822139826247675018758757065826495156710, 30319555462297003252171476007268479260668832503075262655383861847297339588750, 350490848314130900000868648342983312146432),
  (4070691294753477462079821439916519214030848733826874582, 43889147972981836133569309125227149276583758887970742895108867803017396748417, 176266266075212088897814630508193296416768),
  (2298745503584748568479480824529987364781633116929588557, 44341470742766237869289850518914704736847699143113274831739842842636917112842, 523354290719777056966681734006391282073600),
  (574688020110617477743735841271465091528913326603304275, 43422696034170398744631968082457077584729567462221934329954212644698068189190, 174905146993052983011352502293121072103424),
  (143673649242084705059799595662355048258581386223616003, 143673649242084705059799595662355048258581386223616003, 633825300114114700748351602688),
  (27875965811484794921143013416140082727281006205732429, 8142145454660898830491737847809057724863376728523956637591684697692324430474, 1590479788184274040777572538457085582508032),
  (15901152145874355949169171628675763847095430915381245, 43422530392258114337601585304388781431930898540232428720810507668999054098945, 198044347942726061181153726865472252542976),
  (8981658312355899089575392903902712638605036235871437, 51564178921181967114338875876263000841694641981594056553370933591128619942027, 176287533726293971854509435988301303513088),
  (2247058767528973359888235525479268290487383855289555, 43422547646623985331368711098465411578757532898340209272367395542210418246275, 176266271268439883770544646026576021946368),
  (563408881322241927466446375104524885216830435623683, 17254365870993779195693015823485254723926517422950738202915591906459778, 10385247354246101288362250132783104),
  (109626951264763737433776869542984696921367398862875, 29853104601922925914043235648950856387771744340648312035129352638430485872770, 176946830799838740183814150512632186011648),
  (62128148046745439455263197244526937961429687501480, 1078397866937158893370420605535874030239392928086681238818284101468290, 9942205943393014094300708864),
  (37268291760615224770678670799272404957449068642971, 932909269434492862151210124647747532270136106095527029537458396048950132736, 2722258936011236547027238507051290198016),
  (10961262282533889638434674721347613053600588268165, 61779665520342328992168809028755172680516128944444375040, 166154460114584969568069204255440896),
  (425357020091363498020725903190523809088741769246, 14926838183462572495478848385320237924112102486401458001813830150651829157931, 34028236694965867863193194289498626719744),
  (242635810032165310132847752682265015206576903422, 29400780322342018708596163728238591329088234154946011012166390241878679257217, 198054971382118429876713373864163203350528),
  (137049368452775651626449337389530452538831459533, 43422488980944040999808258937193849375661471979152714728295723695804552675498, 174905136610053731521965380991862949543936),
  (34287528452863935613308825200526734663655675091, 43422530392258114337601774621462020232555914808324906466867794358393016385706, 174905136597684236444220218637519905882112),
  (8597068452886006610036592165238079348036174251, 8597068452886006610036592165238079348036174251, 10384593717069655257060992658440192),
  (1672573754714090627392547170622965327765329120, 29400782910506771782402085938352794206857780677944471915481474960495225733130, 680564744324754409920259070236609740800),
  (947796132938176165856621580130355596090835371, 508856268356245585516104118904581799143656148654260290480499542858370482176, 1361139852297277966499081316887661903872),
  (568677679762887374091359263325267601076191283, 9873177994368885533301598782688147116978057627565033955346939913, 1361129467683831243995419697472834895872),
  (167258141106731580599993862366381318605701165, 574694596867983935730930716926612460396367163345272835, 1361129792519220162337282563257269223424),
  (8503656349354252202151216001911893393749195, 731586804416471498104837273456435859599165725718742898984512513607008395, 196688525005283943790244497343647959744512),
  (2230040491616370220508710051949185551315763, 234661067370417780821326539192936965152268331268566024291179062693527688, 5575186310019784803673078400471338363912192),
  (655894262240108888325654555871645007883565, 276069853935900171730778347090437579430274133887027630543919409522606210, 5708990770834224439815228210186238324685930496),
  (43386001782419654091580262447551162788565, 14587311086260824929249709512840868804320563728557984812743782922559292538880, 2041694201852446970336782855903467536384),
  (85795153007404057699444158103292709823, 5202042922294835285154676082442196234752515289276111442043394153960511078453, 8167127298846697438959400823246639071232),
  (43252038233740726225413065476886885855, 33697969789630213978499987452085932599661759746605460431435312068461171146795, 176266277760405423709678665926781018570752),
  (21979175859569075761875365544035055479, 54956673673201621519177818818085333848135218814499088589541681462950893781009, 527437681743705836794965472519516254633984),
  (11342745564031282115445820249586759543, 47267413911182256526292629916343703672131015539787229571288278834850174664713, 176266276459798378315132552593039614279680),
  (5997163957453120465977881298511029117, 52242865597427875241533741980184116631860118099759420659693195156085709012997, 530159943239722623337278529221701037719552),
  (3336101636479788857484064780806094205, 44553495410257716438490771775532354614377417394606813944647179761481871982595, 176266276459786003751918770819548881879040),
  (2001660981887873314490438869342649982, 44101175659822789361020619643275804529339673623919824792505758259411075203072, 176266266095504411683741975448128225017856),
  (389425632112305101547140806585147861, 43422696031800836025909395737559008078380963521615167851261334447042462843006, 10208481412524097291604478706365161799680),
  (220675983736017161779101563381710805, 43422696034170398744668269628135593598412321284044055117638064747302519242795, 174905146992112148581495613284197737693184),
  (132403570385886950157314388734246526, 43422696034328369592578171796659320336056456559295581660129136990482468470801, 524715409802243181625957192821531020886016),
  (38942226439011345681513882581466720, 43422696034170398744705050082324440049255237164669353813843300963203961487365, 532882186628647911719590679749770874978304),
  (1524548383460935473637263799334101, 14927055590098260475023285351486155034961433653776819768228488327421958914091, 184433051331453719992229620305496993955840),
  (865369605263536789557490302834005, 43422547646623985331405027048686997652899680243960493841543517862229807562795, 176266276462331209075971844351142423166976),
  (517201911047385522983223475202046, 51112073123297523297794869307475520679430442022228174751832886000927958368256, 176266279055965386354689778427361415397376),
  (152118072027525987303500545943520, 51112073123666117925192802206694326372510983574647567970797379028286428938240, 184433058478497505573723985666486376071168),
  (7725211893708965027933426147712, 43422696031800836025909395737559008078380584489728091434116684685089132806187, 183752488542202713657925528496566949642240),
  (2020784192543473630365263954328, 157970847909902168540853971293397086869020533040841576826610417673, 2722269319961234451129994078915024388096),
  (594211218995441622782985732486, 36780454205973684492011537475671994311095207873726414851, 44606934925336877232200786032584969599057920),
  (23273272762553122114766058285, 8142362861401891066867124183576489435514405602285707905975612845825643839505, 355254804050034575437300929371647485411328),
  (13204693749302932254737388885, 29853103523492149137741020021083678751220148148427388342083071432355597582345, 174905146994638165231362351386006042705920),
  (7922816249581759353701426790, 43422696031800836026019737100279692533752740370696958762428177251040056836120, 176266933285348515555443319507780473192448),
  (2321137712017874219730101880, 51564410127993003452700086283711766333772019430284979776940853650150328893440, 530159927662846895757350931222309810208768),
  (145071236711513776925959800, 43422696031642865178109834931610384310089440927449111787608903904605432741905, 45672283463075993335311869862988178598884540416),
  (9067082004867993061687326, 155771282631748335580300714281271296, 1053514207987225482882607784608754382667776),
  (566822328553059033417720, 21711513657733755564253184330631907528353980649721920270144970455957802844160, 184433055864602271342610234828602766000128),
  (35556099230222228921886, 9046325990919118290565806505274633149038063571656019376684535297064499675136, 8166776806127281926415545451251855523840),
  (2351959869398397327846, 2527533566558434696525209288323324299362811282638070183002907901961, 11417987666740668219076909120137428253752164352),
  (5419154940254958387, 10856170936175334481180997731069715754571482477687302552991552104515494019077, 352532547737406439065153577851686716702720),
  (3074457346334086485, 32567022028787216016699245591758206809213038715700779708724229414764826263555, 174905146992102245665422892631639816404992),
  (1844674408659445350, 54278370039553581472637293664512980387611827124558994438207154722547968245760, 527437668757912895094808171580886777593856),
  (542551298180413560, 43422696034170398744557928265569054245884464134310296580344741615420035170310, 176267600505640985378377363723561983803392),
  (35888061544396920, 43422696034170398744521147811337389710918359968809307032432369241866622894085, 357161052884950853129294283257826782084071424),
  (140189753673720, 21711513665316317695797097443993254847807270015075421928356984601722182696960, 176266281641961460293017430928524077694976),
  (547734652920, 147121816798203887494363719310958421174959093034013458435, 22304148032594582303322304535558944261668864)
]
private def S318_A : Fin 6 → Nat × Nat
  | ⟨0, _⟩ => (33382981263656485580285928944180074167309125037379170858479072685236958787530389958095760588800, 680575118440545756886726254519484678144)
  | ⟨1, _⟩ => (28948312454862226128310728170598245589659062384133789550219499137435049181323, 204849992675815836208295092115804774203392)
  | ⟨2, _⟩ => (48623700242857129836093684987085167975179821157553205714488598007382570418337, 183071931580024605299895236993119391055872)
  | ⟨3, _⟩ => (41174659268171642150293273878645224645933449871812285450570420662282941612193, 551938014745792344603841071650900860207104)
  | ⟨4, _⟩ => (25329574735476280395332552588001251129540862061026915502603295113943971905539, 529479378526489955861514963956936151662592)
  | ⟨5, _⟩ => (69289600384558521540314100003673615496392252663232517653093430784425984, 178414128372872823643087413432788740701421568)

private theorem perm318_A_valid : checkIsPermPair 318 perm318_A perm318_A_inv = true := by
  decide +kernel
private theorem R318_A_map : R318_A.map Prod.fst = H318_bits := by decide +kernel

private theorem R318_A_chk_0 :
    ((R318_A.drop 0).take 12).all (fun t =>
      checkPermBits perm318_A_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_A_chk_1 :
    ((R318_A.drop 12).take 12).all (fun t =>
      checkPermBits perm318_A_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_A_chk_2 :
    ((R318_A.drop 24).take 12).all (fun t =>
      checkPermBits perm318_A_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_A_chk_3 :
    ((R318_A.drop 36).take 12).all (fun t =>
      checkPermBits perm318_A_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_A_chk_4 :
    ((R318_A.drop 48).take 12).all (fun t =>
      checkPermBits perm318_A_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_A_chk_5 :
    ((R318_A.drop 60).take 12).all (fun t =>
      checkPermBits perm318_A_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_A_chk_6 :
    ((R318_A.drop 72).take 12).all (fun t =>
      checkPermBits perm318_A_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_A_chk_7 :
    ((R318_A.drop 84).take 12).all (fun t =>
      checkPermBits perm318_A_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_A_chk_8 :
    ((R318_A.drop 96).take 12).all (fun t =>
      checkPermBits perm318_A_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_A_chk_9 :
    ((R318_A.drop 108).take 12).all (fun t =>
      checkPermBits perm318_A_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_A_chk_10 :
    ((R318_A.drop 120).take 12).all (fun t =>
      checkPermBits perm318_A_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_A_chk_11 :
    ((R318_A.drop 132).take 12).all (fun t =>
      checkPermBits perm318_A_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_A_chk_12 :
    ((R318_A.drop 144).take 12).all (fun t =>
      checkPermBits perm318_A_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem S318_A_chk :
    (List.finRange 6).all (fun i =>
      checkPermBits perm318_A_inv (L318_bits i) (S318_A i).1 &&
      (xorSumMask H318_bits (S318_A i).2 == ((S318_A i).1 ^^^ xorFinSpan L318_bits (mat318_A i)))) = true := by
  decide +kernel

theorem perm318_A_realizes :
    ∃ σ σInv, IsPerm 318 σ σInv ∧ InducesLogicalAction H318 L318 σInv mat318_A := by
  refine ⟨permOfList 318 (by decide) perm318_A, permOfList 318 (by decide) perm318_A_inv,
    isPerm_of_checkIsPermPair (by decide) perm318_A_valid, ?_⟩
  have hinv := perm318_A_valid
  simp only [checkIsPermPair, Bool.and_eq_true, beq_iff_eq] at hinv
  apply inducesLogicalAction_of_cert (by decide) H318_bits L318_bits perm318_A_inv mat318_A
    R318_A S318_A hinv.1.1.1.1.2 hinv.1.1.2 R318_A_map
  · intro t ht
    have hlen : R318_A.length = 156 := by decide +kernel
    rcases mem_drop_take_chunks R318_A hlen t ht with
      h | h | h | h | h | h | h | h | h | h | h | h | h
    · have hc := List.all_eq_true.mp R318_A_chk_0 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_A_chk_1 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_A_chk_2 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_A_chk_3 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_A_chk_4 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_A_chk_5 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_A_chk_6 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_A_chk_7 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_A_chk_8 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_A_chk_9 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_A_chk_10 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_A_chk_11 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_A_chk_12 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
  · intro i
    have h := List.all_eq_true.mp S318_A_chk i (List.mem_finRange i)
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h

private def perm318_B : List Nat := [
  182, 156, 41, 111, 198, 236, 89, 207, 102, 76, 249, 159, 22, 60, 137, 203, 122, 80, 229, 187,
  10, 32, 149, 27, 170, 128, 53, 107, 218, 240, 69, 67, 242, 216, 109, 51, 130, 168, 29, 147,
  34, 8, 189, 227, 82, 120, 205, 135, 62, 20, 161, 247, 78, 100, 209, 87, 238, 196, 113, 39,
  158, 180, 1, 118, 191, 233, 92, 6, 175, 153, 44, 166, 15, 57, 140, 214, 95, 73, 252, 186,
  11, 37, 144, 202, 123, 85, 224, 106, 219, 245, 64, 26, 171, 133, 48, 50, 131, 173, 24, 66,
  243, 221, 104, 226, 83, 125, 200, 146, 35, 13, 184, 254, 71, 97, 212, 142, 55, 17, 164, 46,
  151, 177, 4, 94, 231, 193, 116, 220, 105, 63, 246, 172, 25, 47, 134, 12, 185, 143, 38, 124,
  201, 223, 86, 16, 165, 139, 58, 96, 213, 251, 74, 192, 117, 91, 234, 176, 5, 43, 154, 152,
  45, 3, 178, 232, 93, 115, 194, 72, 253, 211, 98, 56, 141, 163, 18, 84, 225, 199, 126, 36,
  145, 183, 14, 132, 49, 23, 174, 244, 65, 103, 222, 169, 28, 54, 127, 217, 108, 70, 239, 121,
  204, 230, 79, 9, 188, 150, 31, 101, 208, 250, 75, 21, 160, 138, 59, 181, 0, 42, 155, 197,
  112, 90, 235, 237, 88, 114, 195, 157, 40, 2, 179, 61, 136, 162, 19, 77, 248, 210, 99, 33,
  148, 190, 7, 81, 228, 206, 119, 241, 68, 110, 215, 129, 52, 30, 167, 257, 283, 284, 282, 285,
  255, 256, 261, 258, 280, 279, 281, 278, 260, 259, 290, 293, 311, 312, 310, 313, 291, 292, 289, 286,
  316, 315, 317, 314, 288, 287, 306, 309, 295, 296, 294, 297, 307, 308, 305, 302, 300, 299, 301, 298,
  304, 303, 270, 273, 267, 268, 266, 269, 271, 272, 277, 274, 264, 263, 265, 262, 276, 275
]
private def perm318_B_inv : List Nat := [
  216, 62, 229, 161, 122, 156, 67, 242, 41, 203, 20, 80, 135, 109, 182, 72, 143, 117, 174, 234,
  49, 211, 12, 185, 98, 132, 91, 23, 192, 38, 253, 206, 21, 239, 40, 108, 179, 81, 138, 59,
  228, 2, 217, 157, 70, 160, 119, 133, 94, 184, 95, 35, 252, 26, 193, 116, 171, 73, 146, 214,
  13, 231, 48, 129, 90, 188, 99, 31, 248, 30, 197, 112, 167, 77, 150, 210, 9, 235, 52, 202,
  17, 243, 44, 104, 175, 85, 142, 55, 224, 6, 221, 153, 66, 164, 123, 76, 147, 113, 170, 238,
  53, 207, 8, 189, 102, 128, 87, 27, 196, 34, 249, 3, 220, 58, 225, 165, 126, 152, 63, 246,
  45, 199, 16, 84, 139, 105, 178, 194, 25, 251, 36, 96, 183, 93, 134, 47, 232, 14, 213, 145,
  74, 172, 115, 137, 82, 180, 107, 39, 240, 22, 205, 120, 159, 69, 158, 218, 1, 227, 60, 11,
  212, 50, 233, 173, 118, 144, 71, 254, 37, 191, 24, 92, 131, 97, 186, 68, 155, 121, 162, 230,
  61, 215, 0, 181, 110, 136, 79, 19, 204, 42, 241, 64, 151, 125, 166, 226, 57, 219, 4, 177,
  106, 140, 83, 15, 200, 46, 245, 7, 208, 54, 237, 169, 114, 148, 75, 250, 33, 195, 28, 88,
  127, 101, 190, 141, 86, 176, 103, 43, 244, 18, 201, 124, 163, 65, 154, 222, 5, 223, 56, 198,
  29, 247, 32, 100, 187, 89, 130, 51, 236, 10, 209, 149, 78, 168, 111, 260, 261, 255, 263, 269,
  268, 262, 315, 313, 312, 314, 306, 304, 305, 307, 302, 308, 309, 303, 311, 317, 316, 310, 267, 265,
  264, 266, 258, 256, 257, 259, 279, 285, 284, 278, 270, 276, 277, 271, 290, 288, 289, 291, 299, 297,
  296, 298, 295, 301, 300, 294, 286, 292, 293, 287, 274, 272, 273, 275, 283, 281, 280, 282
]
def mat318_B_masks : List Nat := [23, 17, 47, 54, 9, 50]
def mat318_B : Mat 6 := matOfMasks 6 mat318_B_masks
private def R318_B : List (Nat × Nat × Nat) := [
  (267006562198511599019788231044532680513661048706552400860814287197668294214722673504474423899200, 7366034584615649894629398979157574407486569933981545917347175923355252532617340721993134148872, 4995388893992712292283220647657244901362373056),
  (133507372950785575209902453166833516153895726052306555692675575324853313330915000505489109791947, 11537947905070960699915597304043724768265180890004072675147574583012753509293802236211923817792, 2854517950430556408276523192074649507923497376),
  (66757778326922563304959569424518900393604459974028576458646113281077364225200814478782219649163, 14666882831865930330423228997478522060584292069477801806526756520775334163050887290800374290504, 2140872474838090680111461989834576783758856416),
  (33382981263656485551337685777282918491075831351020744017027104991973689243199865946140286386175, 15840233527807240972297423419270495565170502426229204830069883965010445754857244422022363087872, 2854669695098519719456133652918538215082695136),
  (16695579685872617180635814322690335412527003669210339074615779336786475121835632872052150274043, 8409012913439443943707821435932924030307723141135859153063750772801580719835958434622616964360, 713820529615579407655674979107810801165013024),
  (8351879829475714573779915978083789861838011003001386037490295243375256643678286767900743202823, 4237099528451112684702231415147819104368140503965970145651270446164211024780682284749230702848, 2854517163486009032045357062778661234450370624),
  (4180029901277036578389262449998926590397973095268414991377702768340203418990530917459709198332, 1108164603993392075127137697841646774494760672392265389855820455845153019780830495838961732616, 3568294136953430182253071348758472404580176128),
  (2094104937177459541106486073187752948625163347112254896787801410748348429242320027103344459776, 195558487450317318628530773134992875182945946050225009907119206844181673095574403572125663232, 7717525504),
  (1051113547774301166906991520989944793012178662975628062798443720918043961612705513625956692923, 10429783383559421857009111500133576742454258784050546037793987610332906899635666772162794061824, 4281918174676289187782789062871015025965793440),
  (529631840501727865966961809914611301406299408740591842224057537768211321989220051484284013772, 6257870104442742816533323315061705119980842369594727613953456601195129166664829308592613004352, 786944567658640770961560284732311208128),
  (268890986865249261161018989988947550393997696157954019861908234356425433579296047244332466039, 3128935115843778989669865356573258792248502337304792541820840348859687905302504153023762207808, 4281917557956093292600628340988652116005355904),
  (138520560046758024119884292778956420726178120236997405624095813162342113996573698290882707456, 2216329069023470805954318977408761711363661984809163057594725751230263550090900939545474236416, 234883200),
  (73334414143156734477181817624273246902408625918656889298597598949268658099783112590385741823, 8474199076813096771542775683916018524261486611688948860936206728678952217849569364272463479808, 2854669695098519719456133652918538212324935712),
  (40741341190853146716228297152109379417138642831725952957453282052826546135249449058324971520, 4302285642286462847320975522763120707844679911012292840558820789487821266207361012893675945984, 1881147456),
  (24444804714511888029736978291265627650283185699035571774471969231695927681149669434994982912, 1173350700329338272469669513249566374036388987150164075206886101484424132899158426379234574336, 843057408),
  (4108760249349018139612711431353991155612820417989607663757970699299425670182723859443522031, 1254909748016551799343255390002355107037986368710123887305055268272502302022186917538406960128, 713798751533757501235022570263134328135375104),
  (2072221595792926231008216910698074244527273834405497992754444685790093248683230554832791065, 1271269631521754084582435660764757075731418047410404104939894057231166348244715369726467932224, 2854496065976704349650937377733689195614976256),
  (1053952269006803778481666850984447522288615000873719591432080415304209024287841356367724534, 196287568412505810804318891146036190809406203835004851274891304092469835782100481057249889344, 3568293456380912958265519528819394671113672704),
  (544817605613771500240701144931364244407067316251751692657237524591682012257899146417012736, 1112444502168611691221163153453191857789524241958230587368410282542689958850428281731036479488, 1009815808),
  (287577161520886953405518545945723180123110379937756368754477104785135391943333623516757889, 196701318518839269638164293317346863314435745681991262426616708904289219363762964438173353984, 3568294221972098981021194794421731501301438464),
  (159765089733813219437595045948132481070060356864547619305419673633593372881816461512769663, 197656164562729338436763643756738445654942663962017976639141311508714683561446589467033863168, 85114726295641466050088392442874238976),
  (95859053840276352453633295949337131543535345327943244592573804255611507209951493633441793, 1246666017516709913850769476910140782219123065633425253296593510324549676693596833219304491008, 713624611988305557206527191591585729734514944),
  (19022613797074438453461389914462134236486214821784153341488301492902970854026276427490926, 652010694716064640544566835550199633778230414386367300703260503608174051767703389255009141760, 2854495470526701797229328531874030148656302592),
  (10568118776139600019785512877014933537317139269362308673588311353929139312969565499038105, 391206416829638772203628875284419556056944950004278213925539415837429459857705925331879231552, 174905136637966822856270501553556980501504),
  (6340871265672180802947579603417142696203041326193401937782635699000658145367085915078664, 1173619250488916374506931246327394415943000660888526948525615195671004280935208684887927226432, 680564738919909387255183905065483634944),
  (62695646402200027820198879375486545438420817660541898191787448476636323841388717452719, 6257793766777260696925810651645786926081124200488292512576869467083960289595110518467425534216, 4281939952737433162718552496066808800094453952),
  (31620074661339637771106622543887544183528420837299099390735396009512525801740828660434, 10429643633292172377501364382496638900988656312000829449446782685168582095600960082118333961472, 21884453872341073876272832924899604431008),
  (16082280714411223640285584637209378581585814567884435676938989939132383637854343757693, 47976274353449634674144712432444815541354825573453987112617936548934690724792045199094107411464, 4281918238507841319250520536130565626503626984),
  (8313383769895033687674393236565502651301321586102649824594782158865193342436278009856, 281599870335749465202198671445043375581782611650549226580506112963858434880431549514130284085248, 1010827489),
  (4388146173646047275242122197547933101778636497952385389165999301458328882513096571002, 75093297247587953970000165582196161385830418149154345999092266928524189272125694710105521587464, 2854517248608523693746460626436222980037017636),
  (2437858972493127459877157284907498135532769325624061347191934543340025148479778064263, 137671042426013349849376596655677477527704642505065107465394134953124697312239686070256567058688, 196002645942649217275955546529990906478658),
  (1462715371916667552194674828587639836532940951222516372843508637613023503638461579266, 19022613797074438453463176740328933412547967268583668227333265968217395177289287084343304, 12980742146339577828520265326264320),
  (290266451379215329879001044974715560230379569810357098050759155792689628781979096533, 10429634184150674918640570072580342603342522131974365538916541421883288638671434113535411487744, 1427422874373959154012070770674906663491731616),
  (161259126789330010034785791553184310438846546848588347506122217111193980525772548778, 6257780510490404939061274932178952403630416473350475844161955837479190602335546128549084663808, 2854495406682168913706894379674734261579022528),
  (96755464494392546642399468039598885097392188410454518822501829251085694437053956224, 18773341531471214875079759051282868231999565059557600629112521783072997692589850380851767939072, 1427248543422302341940721738674064811001643152),
  (1897079694019569887722075232889838338314048793769522180940453327593644761603375103, 123845149233094398676006727227859232296466478216505653799379111979108205525249036387328, 2854669695098519719456133652918538215276675072),
  (28948909197218095205259345641436994913778604785282123911694324578895983706539, 29289376011821540926954030158851402220097133287561515172430589035915271740232, 13564711615892741751848090117347287065849495552),
  (14474898042553570767897319910078721545756536743979173951259835407426116738644, 29916483140371804814444039923273863789393741153854830936331093377295076919048, 35681542075293126569814125417191014218957062144),
  (7237892465221308547659820428427391547956475354495232575807623832758594100431, 970669374363413789049278550057281511259997101901214211360548437404318539584, 1561052387262116302329355085626726193834229760),
  (3619389676555177437534676277020267999675226419824406925654560718782878676855, 906731593152471405551473278678222871239420980225178473769039904549894096384, 27117967754025414047931638157769869129341206528),
  (1810138282271464133859085407231575129854288208686528328034729049323424891611, 397761665959361649141947686370546330314422622304914628335280504194272958536, 12984979651293560182325179838046027236335681536),
  (905512585104931347696784483040395301504188087285341414570788864641686009725, 1189420437242906774609290170105136690732835052588964602599411773558679929864, 38535873784398438474546909713632145101448806400),
  (453199736521664953057705075987211470302187280655652950763254774983105574357, 30081248839997238618531308310675686020668714979870483129322193346574488210752, 4995629208279131382479383321729798626116370432),
  (227043312230031755732492127468015505594647028756157968704818792174509326207, 29858280804178888991799166931763884270447638814730396650928378732719447806976, 27117968434102112002756000198090449448310145024),
  (113961635734153769658373624863065376123819510523362930740301291616533954624, 170067016052950278868165463785468946003167285444520331648414290599351485696, 34259607923118530976806395690143122700281839616),
  (57422529661245461696055499566984927346062176126543397592792010366631507070, 1139734662609688860696513164801716444467096429233618963618344809648585999424, 14272912765345161007341127314777564371897810944),
  (29152976624791306133983419528749506515979142019702419891917204792803619917, 30144192978989329618628357419966129935063838706560872377632316384950149550144, 26493373301433577607645787677292113120836190208),
  (15018200106564228358766169637179861019755732947467226527483773796639833983, 30080682570618100733645197290033012806298575795394587571724655363347653334016, 2854757658422716422569075641728126739254607872),
  (7950811791502748327695910398547308703233289944974891447371664816848794695, 30201180482026380464348156047890075851835958988296591314627381144409076732352, 37917277585618326541006643179523945509563662336),
  (4417117661945976529978445511435181788124548955634585414073488156881583989, 30080703275857135482619621023283004355834370731222859908718274966128715371520, 14272651917308341529806086913407773659791097856),
  (2650270597167585910027551523421430642299274133656893298678610989484932981, 1139741559300961286729036350719732496878779658787769502980333946898698273856, 25690719806032514272608451036450158322110169088),
  (445162692242702754752048675931100287699699970014821952020922912525628907, 30256048196415124380722849655674159905382721778594828696909479461192008206848, 39255148157696492057725413408928300940371427328),
  (224306809145395297901531216064579957901752081444135420263102709908239829, 906400541757208222065424955749495084250930194502783820780187670258353444416, 15699987073382636587425312780279391794751340544),
  (113878867596739987895407307522825315706861092537403275703779911703741517, 30370349187601389475757020574344070955618943089493495750394242295837929578304, 24307900091202447433424387134209750216965357568),
  (58664896822412339045059375031632191824166538449974592269356623179249663, 906504160543293167397978882896222734894472325185734384875843169405552887296, 4282005202088946718849689171854462770720276480),
  (31057858560576380660459777534885875282339044505758852564247172944774215, 30201180482055992315992416115732518493400463411312303899955013274746459067712, 36445080314755358607584364821624978192172318720),
  (17254365866992114534720380217362390326180019244778282229322356480767989, 906524865759296475185705588941771383194558400545550978033775289056838616320, 15699899641916097830422407334942357042824740864),
  (10352619520195261333757406067147957313520505733567417674986615352554741, 29861607552204678095013152280050584519886956580858289613838600337505099191616, 27117793369621714963216287535598801744245555200),
  (1738969422737649659776893948234138474954139204982255920317765806834079, 29344479652802081305609658080724959573860027556344952117464026747812954802504, 34973427049048537072817493036842486965370617856),
  (876251129385690635479125374245353315154004881594893893474394261812693, 906634973864137166815819613043169460141685517725513639639697882405238998092, 14272739221013530559312637585309942115383377920),
  (444891982704990988984934962778972072197605342254774120704218378826877, 29911306920755741646978439205044510542419828861749784465047850501290449804352, 25690545751175972143268283117158714212492509184),
  (229212409358370218023788070115672965058857164750951897425303964778632, 227757840287221894371464135802324535258043780938217534587083579168198720, 87282438843608249113786155551944857354240),
  (121319760021021492329164520352679081358539050534904930249047813682295, 30201491060611979260448709984142466511719516390592434133090659149964974822664, 37827747933419546465935852288586482903131619328),
  (67399866683581661869944897340044338968146614266723598522609760764034, 234659481321720688463647463163552704185226392898071625603547956171051016, 11417987666732882309089100327871765732948705280),
  (40439920010141612297272796232790575293321061241271730682774541074561, 28955310662996261573368532149177815369954249849474031361428829541223448444928, 22836050195591715060281340660153447249742921728),
  (6796153240967109581717587107217882133865579680578678262843427009328, 29352796164869843295057705020531079790406646682360655891786048580798735458112, 15126004338641175968445491471107837193516744704),
  (3426159898157627004304177785698330172025944934615536954084626921174, 1194389817824903866633446981573478432756432198482267508094900924183736321536, 14283627554914824623902417647085433515673649152),
  (1741163225182792963301423665547593557189918338832021622914403386837, 30080586272137322141070743872174027539761004303734180028110287934717710862848, 262336977392263997318049212603767606738944),
  (898664888695784602024727865339148726726381751272898101414790133623, 906503837234358685281125569454509017272248379388658799025506786691776583232, 2854757679358063065599653353322678629265571840),
  (473905331340629864798795220930514003292080443904603761786717849055, 30250203590566671620047711134321243374054786638481055088138878313365869953344, 12271508166370412196446250481855942125301006336),
  (263280744864964623709607588865785968265275651974976993048755926909, 1189213386534207811375278582491321352427597091874804538469396262431674668032, 14272739050861916230927664097455338631735541760),
  (157968446918488383126931769065460787156375169015416763995223684821, 30080586272347946721269165951286081976356647497394566847784974816811266675777, 2854582498238005182743361438074380510797234176),
  (29619100863901065646274740689822432864398839003787497901924992492, 30192014964168135811382136167179047711379338285927260483903431269819884802112, 12226994085806407742117174979981394593043185664),
  (16455061266780549615683449664448829514463689270101134597800425174, 1139638033000639975538119936608356355342622974509429624828969040251000558592, 14272477034781641999125012585036632217777864704),
  (9873036759579839332984420133646975078060107722523039539551074125, 30080585944510570239442179301819989515729352562212506857916943264110654587968, 2854756765178993232618998709134519614176231424),
  (1851211459105713636572015259638605944739558593743101108777187143, 30200723996209424215039744614341272298555149844959804460910304006457946867776, 15081401614608867245327737100549294514054889472),
  (1028456041894242922120696952058554115077944191253568072528297994, 2035428523863739119665566903666278026473839111956183424276934155587001778176, 11417982222225398710519592900262572509347446784),
  (617073624648055345862710825408622763735956780105642498408906761, 29174178735306096524008671731049933924406295896349018599766056245455854045248, 85402979900911789891394871300072669184),
  (115718370495046158927665049686777366596004394439050926861061191, 1250949626951409964008134842085251357141005833092676646767694694353731654464, 11468245692401058786894536003156725786992443392),
  (64293214527890776769800658925354437680986217689511208301320189, 906524771422520203764893551788281624083804392884688891494959735569299604992, 11418156553195219044312796822788946036346847232),
  (38575928714818846634291679106199533415400218334805885388805325, 906407534383119383012155991216871672482069731756322431881606030072418932288, 87197564271197158785854322367559142211584),
  (7250052507564266609985568885412172246731615770265398650814663, 348076960298437077504616178808344594785120170893902808594769759410258482496, 11468158835326911719777061269952816161035911168),
  (4033037868178592718388377812213687040527208403682911861082634, 22646355200406537434349256315924596104951198866362972749366213461671936, 11417982413634270660939045668633418924585648128),
  (2419822718991565434589875675267651102127666699530801258694921, 325230710459624161419874126787340274316652258967966709680279912484928, 174394879200529954454837692074775845797888),
  (470782630154049774026441769322048711228049363695662952367119, 1244744835771197536604916765558390066647840522676597029886728100366411436096, 11423643861545072234169691812493557617645322240),
  (266776823753982649192931271527852511715758575782771827443874, 124231645085363532665116390000370413523430180018396043334796345417470016, 11774794166659147577896888928340874760198029312),
  (160066094252360359486489830648282065367832774234420304971921, 1922174699450850693678255851237276580334400461614860053626746830848, 130668428943322855066360237277628352954368),
  (47078263015400105731320538425964536596881940861240465721487, 339248657294931923224461585033396900360443545997667073009077838742271557632, 11423557408514641736647827511382412220916826112),
  (1582496966186829107180448549457773709993472121344495860004, 29119965541476530787251888889340480285214211974205346905627597061074028893256, 2988583662741408437882302203367372505472827392),
  (797859247071230269899626179951654157147585909254369703644, 911700973319803156936003543486793102098735578999942832336316949510465094664, 2854844940514954366455352006713748542801838080),
  (405396154474485148139658831955836500591211082606721746399, 29911403547205748797055552595930595085768141086154306534384880554989734330688, 847689771418302312973295704685320361853583360),
  (209236724512889358783183568542890931755247586038727014263, 1160936931751406871535194415732065762330364806086464643030499957824007771136, 2854669716376557947683678373122048305328553984),
  (110580071130496738907433738027971945597410834341531079125, 29289479635404278479695249891480736349537079880215124281675612682640079979848, 714169414733254111194997723093018856069791744),
  (61540213092026281995053990747909097575072819424670875005, 906503837106003605188200940585602442950648910041151790955648299440146552072, 2854669695106308164821309655573864247189307392),
  (36779895173067370383194434347587230953574888485940952277, 29861938731533215486314883524917387555196830374414004747918285548576943707456, 2854496076662555249195989619922169787358117888),
  (7135684568748866822139826247675018758757065826495156710, 29343921256043513203269062544424981818127937243302133994472023994070547353920, 803088164017982410838213957525222346211721216),
  (4070691294753477462079821439916519214030848733826874582, 1139617327761593979575766161666642436246733299877782628232791111517581972480, 2854844600235162677633880791196012314661748736),
  (2298745503584748568479480824529987364781633116929588557, 30144192438921582718672233293745506788385667351627642838016639994765006406720, 2943960383680633832019217209998718698635919360),
  (574688020110617477743735841271465091528913326603304275, 30200731544994485895103877035538447701052583520891696363546840330353663608064, 2855018745063789398844236763378019889261314048),
  (143673649242084705059799595662355048258581386223616003, 28955103556791058267109627791150708530916991137478723999015923184358051086336, 713624612001369964292481841856034408360837120),
  (27875965811484794921143013416140082727281006205732429, 1081324544692578778238753214766619034373795357562203283976634350363758368064, 44689315201190224128097219048585586806882304),
  (15901152145874355949169171628675763847095430915381245, 906504066160442768467097274586094123588266751552006365233779467584735872256, 174671234018662407411879920598685228990464),
  (8981658312355899089575392903902712638605036235871437, 970014028846775152375975076068935226440491432534847113231573356212828247360, 44689379004123882378796099646415711829491712),
  (2247058767528973359888235525479268290487383855289555, 1026553134896646889974834932658554141887508886718277216607285248087733310464, 698014893563234761103852043166267822047232),
  (563408881322241927466446375104524885216830435623683, 14481092456046427173415494443859094174456149067991150341072651840281057956096, 174915783445220433896071506083785180446720),
  (109626951264763737433776869542984696921367398862875, 169638023984327259332002470248014409867739671806522263603512108349079491848, 109570966343957528893132926184206823849984),
  (62128148046745439455263197244526937961429687501480, 117329793426281104070896072577710268247005293913667881376208932734832648, 10409946729076581181454748875751424),
  (37268291760615224770678670799272404957449068642971, 63627201256277819666022065608807516650214630664872780919356230171701018624, 2875386013508352169395175940544557828014080),
  (10961262282533889638434674721347613053600588268165, 120145602090145445122739312136140298509046073304367874390191577116775022856, 21778081867890382834025451043720792113152),
  (425357020091363498020725903190523809088741769246, 348083017440005837360657221252386441325706549123451469324715584840243708224, 348895772231739135970301213268341721923584),
  (242635810032165310132847752682265015206576903422, 911804497826716435678601409528095429047550850131496696961451701784455189504, 786947159370312275524364892140526895104),
  (137049368452775651626449337389530452538831459533, 906407213944156760483367938110072105773701562203615815788183007752452379744, 680606432629017921156979056565614018560),
  (34287528452863935613308825200526734663655675091, 1245669673441482118864871058173931586494587243725922795853113863694562956608, 349470035076465190490873997094138949926912),
  (8597068452886006610036592165238079348036174251, 124236594763071813780661553153839321225351408635916054257530990533611584, 176351339367062859582002391147573923545088),
  (1672573754714090627392547170622965327765329120, 1251052926067188597210516194094141863673585015365232212847054461612885836864, 178754410732124151620960820981413544332361728),
  (947796132938176165856621580130355596090835371, 3625680714391795175539865175156459690440031405533305593242400783666237243392, 174905139239188311057292518796237001981952),
  (568677679762887374091359263325267601076191283, 124233132409762894562291778521414412314604764323423586807619497693873216, 765638007965369237397421170089233743872),
  (167258141106731580599993862366381318605701165, 339345928887600747688827511752295663759787251924719578676301826125322059776, 5709339305038259749592328342637379981284474880),
  (8503656349354252202151216001911893393749195, 1017718805235978193953234085016828602652194248121727619313390809344286659904, 2876797236572353510159282889960838614411640832),
  (2230040491616370220508710051949185551315763, 124233145570585428003611595554035085965745068838438476491068457212710976, 2854670311818806890438106667809846127665086464),
  (655894262240108888325654555871645007883565, 1017814554723780318486339062068976194916331073161192815799958200297019412736, 48526596116856886729340687406614146101498871808),
  (43386001782419654091580262447551162788565, 114845060895810593630655010575775416268055135468304859485412863033533792256, 2854495388070380866398108894016069875273826304),
  (85795153007404057699444158103292709823, 29004671955001088519529078036878649833519576541732994341327999437566630725888, 23555709769017114734522745307001333790978080768),
  (43252038233740726225413065476886885855, 961179473347201855378550858453611113833475208436342578290015619226408059968, 25690981578952296810384890628051584205795098624),
  (21979175859569075761875365544035055479, 906948997530521555160833350254869048193830989389502968076293040731194428416, 25824524404904739535340538988207075589097521152),
  (11342745564031282115445820249586759543, 30080682892478779283986657302750463401053999506823213058637995422269703193664, 25692114368317952648175482112325004424286044160),
  (5997163957453120465977881298511029117, 291640410573303403588566146994083313773822605409861609300196145005464684560, 25830034905152131203128815676483261950626627584),
  (3336101636479788857484064780806094205, 29911079162152152523898348839538142868316735893251442993874697566100980237568, 25690720581875814341511883819438897578482073600),
  (2001660981887873314490438869342649982, 29862035353349044722003325859561713597373835374123211412628256490865972775936, 26404170107955098497265601263118381199254355968),
  (389425632112305101547140806585147861, 228365850158922427242713233332312413821647246761292515124320382055922828352, 2860681081145647273165775472414835156445036544),
  (220675983736017161779101563381710805, 30080585947959747450500880949156579977471725075423145319287446760198927156288, 2855018825136714273025713103049943460167548928),
  (132403570385886950157314388734246526, 30080682569775602397148991710644617929502260545041646168899427820122092371968, 3657410133392057479772099003321219126967402496),
  (38942226439011345681513882581466720, 30081138084198567429753101543703860280380715029677645519210103618525237084160, 3662898164535518797977082620326260215908401152),
  (1524548383460935473637263799334101, 906834475995101998996502020880187958140042810216555231077627358560775047232, 3573782647109746041094482666759484077410091008),
  (865369605263536789557490302834005, 906407537884554218926881142195035639676420164823823316297108004329679234368, 175341331145420008144733459892207058157568),
  (517201911047385522983223475202046, 906504159700794830901773303507827858063597149596564420919802695791407008768, 2899358893441798161234159356987933760656769024),
  (152118072027525987303500545943520, 906959674090857807736238403596106268015116077429256314860903442507722917120, 3618470824273553311336518171188729587414597632),
  (7725211893708965027933426147712, 9289754900802604079431121591820713713767373044822448355011670002647468096, 3573978298670725237188293810997814500071047168),
  (2020784192543473630365263954328, 21202165620057890710116546232152202067215659792649379296156236076426496064, 261421928437721969668132121901882266353664),
  (594211218995441622782985732486, 455515364419015591111440246254346306100932103648613538604015399729102848, 719395800933893453916296668025488122407026688),
  (23273272762553122114766058285, 282806175249410978987909026584512469176931205667418176058732676355612249088, 3707673921998201094616539281032266339907010560),
  (13204693749302932254737388885, 961179469898012074423629570339971331181729658421090398383240331946694280256, 262102534709978331377806833280337827594240),
  (7922816249581759353701426790, 906503835759985996171759389116247333395541165283871047271313994538266167360, 2854583220842056322428389787534625168668229632),
  (2321137712017874219730101880, 1189213385691709474879073003102926475596721913633938449507696717135934914560, 3707586682147920074291509036026841706260332544),
  (145071236711513776925959800, 1139741477894559826830106977920417291266621657425467767818475811402164469760, 3662898207029276288247853135655937342256971776),
  (9067082004867993061687326, 233238478761734066620344645332798708977522058828568549177338485551164034048, 808402694014065086633847177421907549893951488),
  (566822328553059033417720, 8150590819681329994401383363084757757742397323315359261977358180791374315520, 50351581874829639326301700135018052917919744),
  (35556099230222228921886, 911707104597913637270736764030479733079396959507969607865503499690033840128, 50177357928678455105657761961708693779120128),
  (2351959869398397327846, 124231855709943731181479895682298242489274203537259278931941669816239168, 5750176509428040500169878557146800766058496),
  (5419154940254958387, 552139707743748061901687649186654403898976441641213347465469550839989250, 2988844733745752124849043384965008023332323328),
  (3074457346334086485, 1130783200382594617477491300007440051639151894190528561831022302515434620160, 523099110118209302766476740535245191774208),
  (1844674408659445350, 1140169574887667823709813455586379596486125198558726769053730115139309404160, 3701923703000867001899792124450684671417647104),
  (542551298180413560, 9386375558197128242633182205563210162108765660932691907633441763497084160, 3568141009877921020767222315901196633460703232),
  (35888061544396920, 228034562438338752549072253170392833203680212517619191261057357000815411200, 3657670746773340966452479120015966262953771008),
  (140189753673720, 906503188273939826778567327449422936502378560297113798188775295528342652160, 44776055292830065697904735596033925472845824),
  (547734652920, 911804376191019548883143240666681576483621678204661472914252917159221002240, 196087713968614423321422005995604484816896)
]
private def S318_B : Fin 6 → Nat × Nat
  | ⟨0, _⟩ => (15840233527807240972295655709066161809645701954860878655588045384996154469728443570820535549952, 2854669609986379470672556670767273745520269800)
  | ⟨1, _⟩ => (1250948658052005775699213791239904905598217370320725645932836433144162881600, 15705387684038531390295829124112406287558377480)
  | ⟨2, _⟩ => (1302290738910699890946579889777498306927882900417304355842573825265873555456, 22842148492133838933093573524935633291807031304)
  | ⟨3, _⟩ => (30248987926868716234745263006472344517871487231900079305102841885556670043392, 11557622653020323630981153953518537174788603904)
  | ⟨4, _⟩ => (348635032853129051074775343906552705202002172272339082729870966670963508480, 139903437168234012791798717198678187912986632)
  | ⟨5, _⟩ => (1244309164112501741991740481807175943245307700613074408496628516940530321408, 12137529544999856780847400788494663539700531200)

private theorem perm318_B_valid : checkIsPermPair 318 perm318_B perm318_B_inv = true := by
  decide +kernel
private theorem R318_B_map : R318_B.map Prod.fst = H318_bits := by decide +kernel

private theorem R318_B_chk_0 :
    ((R318_B.drop 0).take 12).all (fun t =>
      checkPermBits perm318_B_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_B_chk_1 :
    ((R318_B.drop 12).take 12).all (fun t =>
      checkPermBits perm318_B_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_B_chk_2 :
    ((R318_B.drop 24).take 12).all (fun t =>
      checkPermBits perm318_B_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_B_chk_3 :
    ((R318_B.drop 36).take 12).all (fun t =>
      checkPermBits perm318_B_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_B_chk_4 :
    ((R318_B.drop 48).take 12).all (fun t =>
      checkPermBits perm318_B_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_B_chk_5 :
    ((R318_B.drop 60).take 12).all (fun t =>
      checkPermBits perm318_B_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_B_chk_6 :
    ((R318_B.drop 72).take 12).all (fun t =>
      checkPermBits perm318_B_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_B_chk_7 :
    ((R318_B.drop 84).take 12).all (fun t =>
      checkPermBits perm318_B_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_B_chk_8 :
    ((R318_B.drop 96).take 12).all (fun t =>
      checkPermBits perm318_B_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_B_chk_9 :
    ((R318_B.drop 108).take 12).all (fun t =>
      checkPermBits perm318_B_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_B_chk_10 :
    ((R318_B.drop 120).take 12).all (fun t =>
      checkPermBits perm318_B_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_B_chk_11 :
    ((R318_B.drop 132).take 12).all (fun t =>
      checkPermBits perm318_B_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem R318_B_chk_12 :
    ((R318_B.drop 144).take 12).all (fun t =>
      checkPermBits perm318_B_inv t.1 t.2.1 && (xorSumMask H318_bits t.2.2 == t.2.1)) = true := by
  decide +kernel

private theorem S318_B_chk :
    (List.finRange 6).all (fun i =>
      checkPermBits perm318_B_inv (L318_bits i) (S318_B i).1 &&
      (xorSumMask H318_bits (S318_B i).2 == ((S318_B i).1 ^^^ xorFinSpan L318_bits (mat318_B i)))) = true := by
  decide +kernel

theorem perm318_B_realizes :
    ∃ σ σInv, IsPerm 318 σ σInv ∧ InducesLogicalAction H318 L318 σInv mat318_B := by
  refine ⟨permOfList 318 (by decide) perm318_B, permOfList 318 (by decide) perm318_B_inv,
    isPerm_of_checkIsPermPair (by decide) perm318_B_valid, ?_⟩
  have hinv := perm318_B_valid
  simp only [checkIsPermPair, Bool.and_eq_true, beq_iff_eq] at hinv
  apply inducesLogicalAction_of_cert (by decide) H318_bits L318_bits perm318_B_inv mat318_B
    R318_B S318_B hinv.1.1.1.1.2 hinv.1.1.2 R318_B_map
  · intro t ht
    have hlen : R318_B.length = 156 := by decide +kernel
    rcases mem_drop_take_chunks R318_B hlen t ht with
      h | h | h | h | h | h | h | h | h | h | h | h | h
    · have hc := List.all_eq_true.mp R318_B_chk_0 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_B_chk_1 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_B_chk_2 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_B_chk_3 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_B_chk_4 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_B_chk_5 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_B_chk_6 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_B_chk_7 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_B_chk_8 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_B_chk_9 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_B_chk_10 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_B_chk_11 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
    · have hc := List.all_eq_true.mp R318_B_chk_12 t h; simp only [Bool.and_eq_true, beq_iff_eq] at hc; exact hc
  · intro i
    have h := List.all_eq_true.mp S318_B_chk i (List.mem_finRange i)
    simp only [Bool.and_eq_true, beq_iff_eq] at h
    exact h

def sp6GenMasks : List (List Nat) := [mat318_A_masks, mat318_B_masks]
def sp6Gens : List (Mat 6) := sp6GenMasks.map (matOfMasks 6)

private def matPow (M : Mat 6) : Nat → Mat 6
  | 0 => mId 6
  | n + 1 => mmul (matPow M n) M

private theorem inSubgroup_matPow {gens : List (Mat 6)} {M : Mat 6} (hM : InSubgroup gens M) (n : Nat) :
    InSubgroup gens (matPow M n) := by
  induction n with
  | zero => exact InSubgroup.id
  | succ n ih => exact InSubgroup.mul ih hM

private theorem sp6Gens_isSp6_inv : ∀ g ∈ sp6Gens, IsSp6 g ∧ InSubgroup sp6Gens (sp6Inv g) := by
  have hA_sp : IsSp6 mat318_A :=
    ⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩
  have hB_sp : IsSp6 mat318_B :=
    ⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩
  have hA_inv : sp6Inv mat318_A = mat318_A := by funext i j; revert i j; decide +kernel
  have hB_inv : sp6Inv mat318_B = matPow mat318_B 11 := by funext i j; revert i j; decide +kernel
  intro g hg
  simp only [sp6Gens, sp6GenMasks, List.map_cons, List.map_nil, List.mem_cons, List.not_mem_nil, or_false] at hg
  rcases hg with rfl | rfl
  · refine ⟨hA_sp, ?_⟩
    change InSubgroup sp6Gens (sp6Inv mat318_A)
    rw [hA_inv]; exact InSubgroup.gen (List.Mem.head _)
  · refine ⟨hB_sp, ?_⟩
    change InSubgroup sp6Gens (sp6Inv mat318_B)
    rw [hB_inv]
    exact inSubgroup_matPow (InSubgroup.gen (List.Mem.tail _ (List.Mem.head _))) 11

private theorem mat318_A_eq_tv : mat318_A = sympTv (vecOfMask 6 34) := by
  funext i j; revert i j; decide +kernel

def sp6Word : Nat → List Nat
  | 1 => [1, 0]
  | 2 => [1, 0, 1, 1, 1, 0, 1, 0, 1]
  | 3 => [1, 0, 1, 1, 1, 0, 1, 1, 0]
  | 4 => [1, 1, 1, 1, 1, 1, 1, 1]
  | 5 => [1, 1, 1, 0, 1]
  | 6 => [1, 0, 1, 1, 1, 0, 1, 1, 0, 1]
  | 7 => [1, 0, 1, 1, 1, 0, 1, 1, 1, 0]
  | 8 => [1, 1, 1, 0, 1, 1, 1, 1, 1]
  | 9 => [1, 0, 1, 1, 1, 0, 1]
  | 10 => [1, 0, 1, 1, 1, 0, 1, 1, 1, 1]
  | 11 => [1, 1, 0, 1, 1, 0, 1, 1]
  | 12 => [1, 1, 1, 1, 1]
  | 13 => [1, 1, 1, 0, 1, 1, 1]
  | 14 => [1, 1, 1, 0, 1, 1, 1, 1]
  | 15 => [1, 1, 1, 0, 1, 1, 1, 0, 1, 0]
  | 16 => [1, 0, 1, 1, 1, 0]
  | 17 => [1, 0, 1, 1, 1, 0, 1, 0, 1, 1]
  | 18 => [1, 1, 0, 1, 1]
  | 19 => [1, 1, 0, 1, 1, 0, 1, 1, 0, 1]
  | 20 => [1, 1, 1]
  | 21 => [1, 0, 1, 1, 1, 1, 1]
  | 22 => [1, 1, 0]
  | 23 => [1, 0, 1]
  | 24 => [1, 1, 0, 1, 1, 1]
  | 25 => [1, 1, 1, 1, 1, 1]
  | 26 => [1, 1, 1, 0, 1, 1, 0]
  | 27 => [1, 1, 1, 0, 1, 0, 1]
  | 28 => [1, 1, 0, 1, 1, 1, 0, 1]
  | 29 => [1, 1, 0, 1, 1, 1, 1, 1, 1]
  | 30 => [1, 0, 1, 1, 1, 0, 1, 0, 1, 1, 1]
  | 31 => [1, 1, 1, 0, 1, 1, 1, 0, 1, 0, 1]
  | 32 => [1, 0, 1, 1]
  | 33 => [1, 0, 1, 1, 1, 0, 1, 1]
  | 34 => []
  | 35 => [1]
  | 36 => [1, 1, 0, 1, 1, 1, 1, 1]
  | 37 => [1, 0, 1, 1, 1, 0, 1, 1, 1]
  | 38 => [1, 1, 1, 1]
  | 39 => [1, 1, 1, 0, 1, 0]
  | 40 => [1, 1, 1, 1, 1, 1, 1]
  | 41 => [1, 1, 0, 1, 1, 0, 1, 1, 0]
  | 42 => [1, 0, 1, 1, 1, 1]
  | 43 => [1, 0, 1, 1, 1, 0, 1, 0]
  | 44 => [1, 0, 1, 1, 1, 1, 1, 1, 1]
  | 45 => [1, 1, 1, 0, 1, 1, 1, 0, 1]
  | 46 => [1, 1, 1, 0, 1, 1, 0, 1]
  | 47 => [1, 1, 1, 0, 1, 1, 1, 0]
  | 48 => [1, 1, 0, 1, 1, 0]
  | 49 => [1, 0, 1, 1, 1, 1, 1, 1]
  | 50 => [1, 0, 1, 1, 1]
  | 51 => [1, 1, 0, 1, 1, 1, 0, 1, 0, 1]
  | 52 => [1, 1]
  | 53 => [1, 1, 0, 1, 1, 1, 0, 1, 0, 1, 1, 1]
  | 54 => [1, 1, 1, 0]
  | 55 => [1, 1, 0, 1]
  | 56 => [1, 1, 1, 0, 1, 1]
  | 57 => [1, 1, 1, 0, 1, 0, 1, 1]
  | 58 => [1, 1, 0, 1, 1, 1, 0]
  | 59 => [1, 1, 0, 1, 1, 0, 1]
  | 60 => [1, 1, 1, 0, 1, 1, 1, 0, 1, 1]
  | 61 => [1, 1, 0, 1, 1, 1, 0, 1, 0, 1, 1]
  | 62 => [1, 1, 0, 1, 1, 1, 0, 1, 0]
  | 63 => [1, 1, 0, 1, 1, 1, 1]
  | _ => []

private theorem sp6_orbit_chk :
    (List.range 64).all (fun m =>
      if m != 0 then
        applyWordMask 6 sp6GenMasks (sp6Word m) 34 == m
      else true) = true := by decide +kernel

theorem sp6Gens_generate_full_Sp6 : ∀ M : Mat 6, IsSp6 M → InSubgroup sp6Gens M := by
  have hbase : InSubgroup sp6Gens (sympTv (vecOfMask 6 34)) := by
    rw [← mat318_A_eq_tv]
    exact InSubgroup.gen (List.Mem.head _)
  apply sp6_generated_by_transvections sp6Gens
  intro v hvnz
  let m := maskOfVec 6 v
  have hm : m < 64 := maskOfVec_lt 6 v
  have hmv : vecOfMask 6 m = v := vecOfMask_maskOfVec 6 v
  have hm0 : m ≠ 0 := by
    intro h0; apply hvnz; rw [← hmv, h0]; exact vecOfMask_zero 6
  have hall := List.all_eq_true.mp sp6_orbit_chk m (List.mem_range.mpr hm)
  have hcond : (m != 0) = true := by simp [hm0]
  rw [hcond] at hall
  simp only [↓reduceIte, beq_iff_eq] at hall
  rw [← hmv, ← hall]
  exact inSubgroup_sympTv_of_wordMask sp6Gens_isSp6_inv hbase (sp6Word m)

/-- **Theorem 2 (Intermediate Tightness for `k = 6`, `1 ∈ C`)**:
    The explicit `[[318, 6, d ≥ 6]]` strictly self-dual CSS code `(H318, L318)` has `1_318 ∈ C`,
    canonical symplectic logical basis `L318 L318^T = Ω_3`, and realizes EVERY matrix
    `M ∈ Sp(6, 𝔽₂)` (all 1,451,520) as a physical qubit permutation (generated by just 2
    permutations `perm318_A` and `perm318_B`)! -/
theorem sp6_attained_by_ssd_318 :
    IsSSDCode H318 ∧
    InSpan H318 (allOnes 318) ∧
    (∀ i : Fin 6, ∀ h ∈ H318, bdot (L318 i) h = false) ∧
    (∀ i j : Fin 6, bdot (L318 i) (L318 j) = omega6 i j) ∧
    (∀ M : Mat 6, IsSp6 M → ∃ σ σInv, IsPerm 318 σ σInv ∧ InducesLogicalAction H318 L318 σInv M) := by
  refine ⟨H318_isSSD, H318_has_allOnes, L318_orth_H318, L318_gram, fun M hM => ?_⟩
  apply subgroup_realized (gens := sp6Gens) _ (sp6Gens_generate_full_Sp6 M hM)
  intro G hG
  simp only [sp6Gens, sp6GenMasks, List.map_cons, List.map_nil, List.mem_cons, List.not_mem_nil, or_false] at hG
  rcases hG with rfl | rfl
  · exact perm318_A_realizes
  · exact perm318_B_realizes

/-- **Theorem 3 (Intermediate Tightness for `k = 7`, `1 ∉ C`)**:
    Appending 1 bare qubit to `[[318, 6]]` yields an explicit `[[319, 7]]` strictly self-dual CSS
    code `(H319, L319)` with `1_319 ∉ C`, orthonormal logical basis `L319 L319^T = I_7`, and full
    logical permutation group `O(7, 𝔽₂)` (all 1,451,520 matrices)! -/
theorem o7_attained_by_ssd_319 :
    let H319 : List (Vec 319) := H318.map extendZero
    let Lext : Fin 7 → Vec 319 := fun i =>
      if h : i.val < 6 then extendZero (L318 ⟨i.val, h⟩) else bareBit 318
    let L319 : Fin 7 → Vec 319 := fun i => finSpan Lext (P7 i)
    IsSSDCode H319 ∧
    ¬ InSpan H319 (allOnes 319) ∧
    (∀ i : Fin 7, ∀ h ∈ H319, bdot (L319 i) h = false) ∧
    (∀ i j : Fin 7, bdot (L319 i) (L319 j) = mId 7 i j) ∧
    (∀ M : Mat 7, IsOrth 7 M → ∃ σ σInv, IsPerm 319 σ σInv ∧ InducesLogicalAction H319 L319 σInv M) :=
  ssd_sp_to_orth_odd H318 L318 sp6_attained_by_ssd_318.1 sp6_attained_by_ssd_318.2.2.1
    sp6_attained_by_ssd_318.2.2.2.1 sp6_attained_by_ssd_318.2.2.2.2

/-! ## Section 9: Full Kernel-Verified 8-Generator Generation of `O(8, 𝔽₂)` (Order 185,794,560)
    (Realized physically by the two-way verified `[[2478, 8, d ≥ 3]]` SSD CSS code `o8_code_2478.json`
    constructed via `ssd_diagonal_glue` from `Ω_2160` and `[[318, 6]]`.) -/
def o8Gen_0_masks : List Nat := [2, 1, 4, 8, 16, 32, 64, 128]
def o8Gen_0 : Mat 8 := matOfMasks 8 o8Gen_0_masks
def o8Gen_1_masks : List Nat := [1, 4, 2, 8, 16, 32, 64, 128]
def o8Gen_1 : Mat 8 := matOfMasks 8 o8Gen_1_masks
def o8Gen_2_masks : List Nat := [1, 2, 8, 4, 16, 32, 64, 128]
def o8Gen_2 : Mat 8 := matOfMasks 8 o8Gen_2_masks
def o8Gen_3_masks : List Nat := [1, 2, 4, 16, 8, 32, 64, 128]
def o8Gen_3 : Mat 8 := matOfMasks 8 o8Gen_3_masks
def o8Gen_4_masks : List Nat := [1, 2, 4, 8, 32, 16, 64, 128]
def o8Gen_4 : Mat 8 := matOfMasks 8 o8Gen_4_masks
def o8Gen_5_masks : List Nat := [1, 2, 4, 8, 16, 64, 32, 128]
def o8Gen_5 : Mat 8 := matOfMasks 8 o8Gen_5_masks
def o8Gen_6_masks : List Nat := [1, 2, 4, 8, 16, 32, 128, 64]
def o8Gen_6 : Mat 8 := matOfMasks 8 o8Gen_6_masks
def o8Gen_7_masks : List Nat := [14, 13, 11, 7, 16, 32, 64, 128]
def o8Gen_7 : Mat 8 := matOfMasks 8 o8Gen_7_masks

def o8GenMasks : List (List Nat) :=
  [o8Gen_0_masks, o8Gen_1_masks, o8Gen_2_masks, o8Gen_3_masks,
   o8Gen_4_masks, o8Gen_5_masks, o8Gen_6_masks, o8Gen_7_masks]
def o8Gens : List (Mat 8) := o8GenMasks.map (matOfMasks 8)

private theorem o8Gens_orth_symm : ∀ g ∈ o8Gens, IsOrth 8 g ∧ mT g = g := by
  have h0 : IsOrth 8 o8Gen_0 ∧ mT o8Gen_0 = o8Gen_0 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  have h1 : IsOrth 8 o8Gen_1 ∧ mT o8Gen_1 = o8Gen_1 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  have h2 : IsOrth 8 o8Gen_2 ∧ mT o8Gen_2 = o8Gen_2 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  have h3 : IsOrth 8 o8Gen_3 ∧ mT o8Gen_3 = o8Gen_3 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  have h4 : IsOrth 8 o8Gen_4 ∧ mT o8Gen_4 = o8Gen_4 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  have h5 : IsOrth 8 o8Gen_5 ∧ mT o8Gen_5 = o8Gen_5 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  have h6 : IsOrth 8 o8Gen_6 ∧ mT o8Gen_6 = o8Gen_6 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  have h7 : IsOrth 8 o8Gen_7 ∧ mT o8Gen_7 = o8Gen_7 :=
    ⟨⟨by funext i j; revert i j; decide +kernel, by funext i j; revert i j; decide +kernel⟩,
      by funext i j; revert i j; decide +kernel⟩
  intro g hg
  simp only [o8Gens, o8GenMasks, List.map_cons, List.map_nil, List.mem_cons, List.not_mem_nil, or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact h0
  · exact h1
  · exact h2
  · exact h3
  · exact h4
  · exact h5
  · exact h6
  · exact h7

private theorem o8Gen_0_eq_tv : o8Gen_0 = orthTv 8 (vecOfMask 8 3) := by
  funext i j; revert i j; decide +kernel

def o8Word : Nat → List Nat
  | 3 => []
  | 5 => [1]
  | 6 => [1, 0]
  | 9 => [1, 2]
  | 10 => [1, 0, 2]
  | 12 => [1, 0, 2, 1]
  | 15 => [1, 0, 2, 1, 3, 2, 7, 3]
  | 17 => [1, 2, 3]
  | 18 => [1, 0, 2, 3]
  | 20 => [1, 0, 2, 1, 3]
  | 23 => [1, 0, 2, 1, 3, 2, 7]
  | 24 => [1, 0, 2, 1, 3, 2]
  | 27 => [1, 0, 2, 1, 3, 7]
  | 29 => [1, 0, 2, 3, 7]
  | 30 => [1, 2, 3, 7]
  | 33 => [1, 2, 3, 4]
  | 34 => [1, 0, 2, 3, 4]
  | 36 => [1, 0, 2, 1, 3, 4]
  | 39 => [1, 0, 2, 1, 3, 2, 4, 7]
  | 40 => [1, 0, 2, 1, 3, 2, 4]
  | 43 => [1, 0, 2, 1, 3, 4, 7]
  | 45 => [1, 0, 2, 3, 4, 7]
  | 46 => [1, 2, 3, 4, 7]
  | 48 => [1, 0, 2, 1, 3, 2, 4, 3]
  | 51 => [1, 0, 2, 1, 3, 4, 7, 3]
  | 53 => [1, 0, 2, 3, 4, 7, 3]
  | 54 => [1, 2, 3, 4, 7, 3]
  | 57 => [1, 0, 2, 3, 4, 7, 3, 2]
  | 58 => [1, 2, 3, 4, 7, 3, 2]
  | 60 => [1, 2, 3, 4, 7, 3, 2, 1]
  | 63 => [1, 2, 3, 4, 5, 7, 3, 2, 1, 4, 3, 2, 7, 3, 4, 5]
  | 65 => [1, 2, 3, 4, 5]
  | 66 => [1, 0, 2, 3, 4, 5]
  | 68 => [1, 0, 2, 1, 3, 4, 5]
  | 71 => [1, 0, 2, 1, 3, 2, 4, 5, 7]
  | 72 => [1, 0, 2, 1, 3, 2, 4, 5]
  | 75 => [1, 0, 2, 1, 3, 4, 5, 7]
  | 77 => [1, 0, 2, 3, 4, 5, 7]
  | 78 => [1, 2, 3, 4, 5, 7]
  | 80 => [1, 0, 2, 1, 3, 2, 4, 3, 5]
  | 83 => [1, 0, 2, 1, 3, 4, 5, 7, 3]
  | 85 => [1, 0, 2, 3, 4, 5, 7, 3]
  | 86 => [1, 2, 3, 4, 5, 7, 3]
  | 89 => [1, 0, 2, 3, 4, 5, 7, 3, 2]
  | 90 => [1, 2, 3, 4, 5, 7, 3, 2]
  | 92 => [1, 2, 3, 4, 5, 7, 3, 2, 1]
  | 95 => [1, 2, 3, 4, 5, 7, 3, 2, 1, 4, 3, 2, 7, 3, 4]
  | 96 => [1, 0, 2, 1, 3, 2, 4, 3, 5, 4]
  | 99 => [1, 0, 2, 1, 3, 4, 5, 7, 3, 4]
  | 101 => [1, 0, 2, 3, 4, 5, 7, 3, 4]
  | 102 => [1, 2, 3, 4, 5, 7, 3, 4]
  | 105 => [1, 0, 2, 3, 4, 5, 7, 3, 2, 4]
  | 106 => [1, 2, 3, 4, 5, 7, 3, 2, 4]
  | 108 => [1, 2, 3, 4, 5, 7, 3, 2, 1, 4]
  | 111 => [1, 2, 3, 4, 5, 7, 3, 2, 1, 4, 3, 2, 7, 3]
  | 113 => [1, 0, 2, 3, 4, 5, 7, 3, 2, 4, 3]
  | 114 => [1, 2, 3, 4, 5, 7, 3, 2, 4, 3]
  | 116 => [1, 2, 3, 4, 5, 7, 3, 2, 1, 4, 3]
  | 119 => [1, 2, 3, 4, 5, 7, 3, 2, 1, 4, 3, 2, 7]
  | 120 => [1, 2, 3, 4, 5, 7, 3, 2, 1, 4, 3, 2]
  | 123 => [1, 2, 3, 4, 5, 7, 3, 2, 1, 4, 3, 7]
  | 125 => [1, 2, 3, 4, 5, 7, 3, 2, 4, 3, 7]
  | 126 => [1, 0, 2, 3, 4, 5, 7, 3, 2, 4, 3, 7]
  | 129 => [1, 2, 3, 4, 5, 6]
  | 130 => [1, 0, 2, 3, 4, 5, 6]
  | 132 => [1, 0, 2, 1, 3, 4, 5, 6]
  | 135 => [1, 0, 2, 1, 3, 2, 4, 5, 6, 7]
  | 136 => [1, 0, 2, 1, 3, 2, 4, 5, 6]
  | 139 => [1, 0, 2, 1, 3, 4, 5, 6, 7]
  | 141 => [1, 0, 2, 3, 4, 5, 6, 7]
  | 142 => [1, 2, 3, 4, 5, 6, 7]
  | 144 => [1, 0, 2, 1, 3, 2, 4, 3, 5, 6]
  | 147 => [1, 0, 2, 1, 3, 4, 5, 6, 7, 3]
  | 149 => [1, 0, 2, 3, 4, 5, 6, 7, 3]
  | 150 => [1, 2, 3, 4, 5, 6, 7, 3]
  | 153 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 2]
  | 154 => [1, 2, 3, 4, 5, 6, 7, 3, 2]
  | 156 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1]
  | 159 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 2, 7, 3, 4]
  | 160 => [1, 0, 2, 1, 3, 2, 4, 3, 5, 4, 6]
  | 163 => [1, 0, 2, 1, 3, 4, 5, 6, 7, 3, 4]
  | 165 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 4]
  | 166 => [1, 2, 3, 4, 5, 6, 7, 3, 4]
  | 169 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 2, 4]
  | 170 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 4]
  | 172 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4]
  | 175 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 2, 7, 3]
  | 177 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3]
  | 178 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3]
  | 180 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3]
  | 183 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 2, 7]
  | 184 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 2]
  | 187 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 7]
  | 189 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 7]
  | 190 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 7]
  | 192 => [1, 0, 2, 1, 3, 2, 4, 3, 5, 4, 6, 5]
  | 195 => [1, 0, 2, 1, 3, 4, 5, 6, 7, 3, 4, 5]
  | 197 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 4, 5]
  | 198 => [1, 2, 3, 4, 5, 6, 7, 3, 4, 5]
  | 201 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 2, 4, 5]
  | 202 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 4, 5]
  | 204 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 5]
  | 207 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 2, 5, 7, 3]
  | 209 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 5]
  | 210 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 5]
  | 212 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 5]
  | 215 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 2, 5, 7]
  | 216 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 2, 5]
  | 219 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 5, 7]
  | 221 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 5, 7]
  | 222 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 5, 7]
  | 225 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 5, 4]
  | 226 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 5, 4]
  | 228 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 5, 4]
  | 231 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 2, 5, 4, 7]
  | 232 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 2, 5, 4]
  | 235 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 5, 4, 7]
  | 237 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 5, 4, 7]
  | 238 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 5, 4, 7]
  | 240 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 2, 5, 4, 3]
  | 243 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 1, 4, 3, 5, 4, 7, 3]
  | 245 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 5, 4, 7, 3]
  | 246 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 5, 4, 7, 3]
  | 249 => [1, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 5, 4, 7, 3, 2]
  | 250 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 5, 4, 7, 3, 2]
  | 252 => [1, 0, 2, 3, 4, 5, 6, 7, 3, 2, 4, 3, 5, 4, 7, 3, 2, 1]
  | _ => []

private theorem o8_orbit_chk :
    (List.range 256).all (fun m =>
      if (m != 0) && (m != 255) && !bdot (vecOfMask 8 m) (vecOfMask 8 m) then
        applyWordMask 8 o8GenMasks (o8Word m) 3 == m
      else true) = true := by decide +kernel

private theorem o8_central_id :
    mmul (mmul (mmul (orthTv 8 (vecOfMask 8 15)) (orthTv 8 (vecOfMask 8 240)))
               (mmul (orthTv 8 (vecOfMask 8 51)) (orthTv 8 (vecOfMask 8 204))))
         (mmul (orthTv 8 (vecOfMask 8 60)) (orthTv 8 (vecOfMask 8 195))) =
    orthTv 8 (vecOfMask 8 255) := by
  funext i j; revert i j; decide +kernel

/-- **Theorem 4 (Complete Generation of `O(8, 𝔽₂)` for `k = 8`, `1 ∉ C`)**:
    The 8 canonical involution generators `o8Gens` (7 adjacent transpositions + `T_{0123}`,
    physically realized by the `[[2478, 8, d ≥ 3]]` SSD CSS code via `ssd_diagonal_glue`) generate
    EVERY matrix `M ∈ O(8, 𝔽₂)` (all 185,794,560)! -/
theorem o8_gens_generate_full_O8 : ∀ M : Mat 8, IsOrth 8 M → InSubgroup o8Gens M := by
  have hbase : InSubgroup o8Gens (orthTv 8 (vecOfMask 8 3)) := by
    rw [← o8Gen_0_eq_tv]
    exact InSubgroup.gen (List.Mem.head _)
  have hnoncentral : ∀ m : Nat, m < 256 → m ≠ 0 → m ≠ 255 →
      bdot (vecOfMask 8 m) (vecOfMask 8 m) = false →
      InSubgroup o8Gens (orthTv 8 (vecOfMask 8 m)) := by
    intro m hm h0 h255 hev
    have hall := List.all_eq_true.mp o8_orbit_chk m (List.mem_range.mpr hm)
    have hcond : ((m != 0) && (m != 255) && !bdot (vecOfMask 8 m) (vecOfMask 8 m)) = true := by
      simp [h0, h255, hev]
    rw [hcond] at hall
    simp only [↓reduceIte, beq_iff_eq] at hall
    rw [← hall]
    exact inSubgroup_orthTv_of_wordMask o8Gens_orth_symm hbase (o8Word m)
  apply orth8_generated_by_transvections o8Gens
  intro v hvnz hvev
  let m := maskOfVec 8 v
  have hm : m < 256 := maskOfVec_lt 8 v
  have hmv : vecOfMask 8 m = v := vecOfMask_maskOfVec 8 v
  have hm0 : m ≠ 0 := by
    intro h0; apply hvnz; rw [← hmv, h0]; exact vecOfMask_zero 8
  rw [← hmv] at hvev ⊢
  by_cases hm255 : m = 255
  · rw [hm255, ← o8_central_id]
    exact InSubgroup.mul
      (InSubgroup.mul
        (InSubgroup.mul (hnoncentral 15 (by decide) (by decide) (by decide) (by decide))
                        (hnoncentral 240 (by decide) (by decide) (by decide) (by decide)))
        (InSubgroup.mul (hnoncentral 51 (by decide) (by decide) (by decide) (by decide))
                        (hnoncentral 204 (by decide) (by decide) (by decide) (by decide))))
      (InSubgroup.mul (hnoncentral 60 (by decide) (by decide) (by decide) (by decide))
                      (hnoncentral 195 (by decide) (by decide) (by decide) (by decide)))
  · exact hnoncentral m hm hm0 hm255 hvev

end CSSPermGroups

/-! ## Section 10: Axiom Audit (`#print axioms`) -/

#print axioms CSSPermGroups.o6_attained_by_ssd_66
#print axioms CSSPermGroups.sp6_attained_by_ssd_318
#print axioms CSSPermGroups.o7_attained_by_ssd_319
#print axioms CSSPermGroups.o8_gens_generate_full_O8
#print axioms CSSPermGroups.ssd_sp_to_orth_odd
#print axioms CSSPermGroups.ssd_diagonal_glue
