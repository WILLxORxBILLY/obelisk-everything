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
