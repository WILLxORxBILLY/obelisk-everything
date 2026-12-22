import UnifiedDots

/-!
# Computationally Deterministic Semantic Dictionary & Force Logic (`ForceDictionary.lean`)

100% computable (`zero noncomputable`, `zero classical`) Lean 4.36.0 formalization of:
1. **The Canonical Value Domains (`Values`)**:
   - `Bit` (`Bool`), exact `Numbers` (`Nat`, `Int`, `Rat`, `GaussRat`, `Fin 4`, `Fin 9`, signed return `2α² + β²`),
   - Metric-free `PortId` and active 2-End `LineVal` (`p ≠ q`, rejecting 1-end idle collapse),
   - 4-value `ChargeVal` (`neither`, `is`, `isNot`, `both`) with `fuse` and `chi`,
   - Canonical `SignedWord n` (`(x, z, p) = i^p X^x Z^z`) over `{I, X, Z, J, Y}` with confluent multiplication, `signBit`, `dual`, and `inv`.
2. **Executable Deterministic Force Logic (`ForceLogic`)**:
   - `Formula k` (`bit | read | other | change` + folded `normBranch`),
   - 4-valued deterministic Force Lattice `ForceVal` (`infeasible | forcedFalse i | forcedTrue j | free i j`) returning canonical least witnesses,
   - Computable `evalCovers` returning canonical sorted decoder or lexicographically least twin collision `(i, j)`,
   - Computable constructive `deriveFormula` (`Formula k ⊕ (Fin N × Fin N)`), proving constructive `proof_or_collision` without `Classical.choice`,
   - Computable deterministic 3-CNF `evalSwitch` (`ForcedFalse ↔ UNSAT`, `Free(0, leastMask) ↔ SAT`).
3. **The Closed 32-Word Lexical Code Dictionary (`DictWord`)**:
   - Exhaustive, duplicate-free enumeration of the 32 reserved tokens of Obelisk.
-/

set_option autoImplicit false

namespace ObeliskDictionary

/-! ## 1. Canonical Value Domains (`THE VALUES`) -/

/-- Free disagreement (`other` / XOR) on `Bool`. -/
def otherBit (a b : Bool) : Bool := xor a b

/-- Paid nonlinear crossing (`change` / AND) on `Bool`. -/
def changeBit (a b : Bool) : Bool := a && b

/-- Deterministic conditional (`branch`) derived strictly from `other` and `change`. -/
def branchBit (cond yes no : Bool) : Bool :=
  otherBit no (changeBit cond (otherBit yes no))

theorem branchBit_eq_ite (cond yes no : Bool) :
    branchBit cond yes no = (if cond then yes else no) := by
  cases cond <;> cases yes <;> cases no <;> rfl

/-- Exact Gaussian rational `(re, im) ∈ ℚ(i)` (zero floating point). -/
structure GaussRat where
  re : Rat
  im : Rat
  deriving DecidableEq, Repr

namespace GaussRat

def add (z w : GaussRat) : GaussRat := ⟨z.re + w.re, z.im + w.im⟩
def mul (z w : GaussRat) : GaussRat :=
  ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩
def conj (z : GaussRat) : GaussRat := ⟨z.re, -z.im⟩
def normSq (z : GaussRat) : Rat := z.re * z.re + z.im * z.im

end GaussRat

/-- Exact signed return norm `2α² + β²` separating `s = (0, 1) ↦ 1` from `bbs = (2, 1) ↦ 9`. -/
def signedReturnCount (alpha beta : Int) : Int :=
  2 * alpha * alpha + beta * beta

theorem s_vs_bbs_return_count :
    signedReturnCount 0 1 = 1 ∧ signedReturnCount 2 1 = 9 := by
  decide

/-- Metric-free opaque boundary port identifier (zero Euclidean coordinates). -/
abbrev PortId := Nat

/-- Active 2-end state (`LineVal`): exists **if and only if** its two boundary ends are distinct (`p ≠ q`). -/
structure LineVal where
  p : PortId
  q : PortId
  distinct : p ≠ q
  deriving DecidableEq

/-- Total deterministic constructor for a 2-end state: rejects 1-end idle collapse (`p = q`) as `none`. -/
def mkLine (p q : PortId) : Option LineVal :=
  if h : p ≠ q then some ⟨p, q, h⟩ else none

theorem mkLine_isSome_iff (p q : PortId) :
    (mkLine p q).isSome = true ↔ p ≠ q := by
  unfold mkLine
  by_cases h : p ≠ q <;> simp [h]

/-- Canonical 4-charge profile domain (`𝔽₂²`). -/
inductive ChargeVal where
  | neither -- 00 (silent neutral)
  | is      -- 10
  | isNot   -- 01
  | both    -- 11
  deriving DecidableEq, Repr

namespace ChargeVal

def toBits : ChargeVal → Bool × Bool
  | .neither => (false, false)
  | .is      => (true,  false)
  | .isNot   => (false, true)
  | .both    => (true,  true)

def ofBits : Bool × Bool → ChargeVal
  | (false, false) => .neither
  | (true,  false) => .is
  | (false, true)  => .isNot
  | (true,  true)  => .both

theorem ofBits_toBits (c : ChargeVal) : ofBits (toBits c) = c := by
  cases c <;> rfl

/-- Deterministic 4-charge fusion (`XOR` on 2-bit profiles). -/
def fuse (a b : ChargeVal) : ChargeVal :=
  let (a1, a2) := toBits a
  let (b1, b2) := toBits b
  ofBits (xor a1 b1, xor a2 b2)

/-- Alternating charge pairing `χ(u, v) = u₁v₂ ⊕ u₂v₁`. -/
def chi (a b : ChargeVal) : Bool :=
  let (a1, a2) := toBits a
  let (b1, b2) := toBits b
  xor (a1 && b2) (a2 && b1)

theorem fourth_charge_forced :
    fuse .is .isNot = .both ∧
    chi .is .isNot = true ∧
    chi .is .both = true ∧
    chi .isNot .both = true ∧
    (∀ c, chi .neither c = false) := by
  refine ⟨rfl, rfl, rfl, rfl, ?_⟩
  intro c
  cases c <;> rfl

end ChargeVal

/-- Literal 1-cell word tokens (`J = XZ`, `Y = iXZ`). -/
inductive WordToken where
  | I | X | Z | J | Y
  deriving DecidableEq, Repr

/-- Canonical normal form of an `n`-cell signed Pauli/dihedral/quaternion operator word:
    `(x, z, phase) ↦ i^phase X^x Z^z` (`2 · 4^n` canonical values; `16` at `n = 1`, `8` real when `phase ∈ {0, 2}`). -/
structure SignedWord (n : Nat) where
  x : Fin n → Bool
  z : Fin n → Bool
  phase : Fin 4

namespace SignedWord

/-- Binary dot product `⟨u, v⟩ ∈ 𝔽₂` over `Fin n`. -/
def dotBits {n : Nat} (u v : Fin n → Bool) : Bool :=
  (List.finRange n).foldl (fun acc idx => xor acc (u idx && v idx)) false

/-- Identity word `I^⊗n`. -/
def one (n : Nat) : SignedWord n :=
  ⟨fun _ => false, fun _ => false, ⟨0, by decide⟩⟩

/-- Canonical confluent word product:
    `(x, z, p) · (u, v, q) = (x ⊕ u, z ⊕ v, (p + q + 2⟨z, u⟩) mod 4)`. -/
def mul {n : Nat} (w1 w2 : SignedWord n) : SignedWord n :=
  let cross : Nat := if dotBits w1.z w2.x then 2 else 0
  ⟨fun i => xor (w1.x i) (w2.x i),
   fun i => xor (w1.z i) (w2.z i),
   ⟨(w1.phase.val + w2.phase.val + cross) % 4, Nat.mod_lt _ (by decide)⟩⟩

/-- Real sign bit `⌊phase / 2⌋ ∈ 𝔽₂` (`0 ↦ +`, `1 ↦ -`). -/
def signBit {n : Nat} (w : SignedWord n) : Bool :=
  decide (2 ≤ w.phase.val)

/-- Kramers–Wannier / swap dual `(x, z, p) ↦ (z, x, (p + 2⟨x, z⟩) mod 4)`. -/
def dual {n : Nat} (w : SignedWord n) : SignedWord n :=
  let selfDot : Nat := if dotBits w.x w.z then 2 else 0
  ⟨w.z, w.x, ⟨(w.phase.val + selfDot) % 4, Nat.mod_lt _ (by decide)⟩⟩

/-- Exact inverse `(x, z, (4 - p + 2⟨z, x⟩) mod 4)`. -/
def inv {n : Nat} (w : SignedWord n) : SignedWord n :=
  let selfDot : Nat := if dotBits w.z w.x then 2 else 0
  ⟨w.x, w.z, ⟨(4 - w.phase.val + selfDot) % 4, Nat.mod_lt _ (by decide)⟩⟩

/-- Canonical parser from `n` literal `WordToken`s into normal-form `SignedWord n`. -/
def ofTokens {n : Nat} (toks : Fin n → WordToken) : SignedWord n :=
  let yCount := (List.finRange n).foldl
    (fun acc idx => match toks idx with | .Y => acc + 1 | _ => acc) 0
  ⟨fun idx => match toks idx with | .X | .J | .Y => true | _ => false,
   fun idx => match toks idx with | .Z | .J | .Y => true | _ => false,
   ⟨yCount % 4, Nat.mod_lt _ (by decide)⟩⟩

/-- Extensional decidable equality on `SignedWord n`. -/
def eqWord {n : Nat} (w1 w2 : SignedWord n) : Bool :=
  (List.finRange n).all (fun i => w1.x i == w2.x i && w1.z i == w2.z i) &&
    decide (w1.phase = w2.phase)

theorem cell1_relations :
    let wX := ofTokens (fun (_ : Fin 1) => WordToken.X)
    let wZ := ofTokens (fun (_ : Fin 1) => WordToken.Z)
    let wJ := ofTokens (fun (_ : Fin 1) => WordToken.J)
    eqWord (mul wX wZ) wJ = true ∧
    eqWord (mul wZ wX) ⟨wJ.x, wJ.z, ⟨2, by decide⟩⟩ = true ∧
    eqWord (dual (dual wJ)) wJ = true ∧
    eqWord (mul wJ (inv wJ)) (one 1) = true := by
  decide

end SignedWord

/-! ## 1.5 Computable Endogenous Profile, Turn, Produce, Braid & Case-Domain Algebra -/

/-- Response of profile mask `u : Fin n → Bool` against boundary probe `j : Fin n` under `D`. -/
def profileAt {n : Nat} (D : Fin n → Fin n → Bool) (u : Fin n → Bool) (j : Fin n) : Bool :=
  (List.finRange n).foldl (fun acc i => xor acc (u i && D i j)) false

/-- Computable symmetric bilinear pairing `B(u, v) = uᵀ D v mod 2` over `Fin n`. -/
def pairD {n : Nat} (D : Fin n → Fin n → Bool) (u v : Fin n → Bool) : Bool :=
  (List.finRange n).foldl (fun acc j => xor acc (profileAt D u j && v j)) false

/-- Atomic port mask `e_i : Fin n → Bool`. -/
def atomProfile {n : Nat} (i : Fin n) : Fin n → Bool :=
  fun j => decide (j = i)

/-- Free recursive disagreement `other(u, v)` on profile masks (`u ⊕ v`). -/
def otherProfile {n : Nat} (u v : Fin n → Bool) : Fin n → Bool :=
  fun j => xor (u j) (v j)

/-- Endogenous local transvection `T_a(x) = x ⊕ B(a, x) a` (`turn`). -/
def turnProfile {n : Nat} (D : Fin n → Fin n → Bool) (a x : Fin n → Bool) : Fin n → Bool :=
  if pairD D a x then otherProfile x a else x

/-- Endogenous gated positive production `F(a, x) = B(a, x) (a ⊕ x)` (`produce`). -/
def produceProfile {n : Nat} (D : Fin n → Fin n → Bool) (a x : Fin n → Bool) : Fin n → Bool :=
  if pairD D a x then otherProfile a x else fun _ => false

/-- Extensional profile equality across all `n` boundary probes. -/
def eqProfile {n : Nat} (D : Fin n → Fin n → Bool) (u v : Fin n → Bool) : Bool :=
  (List.finRange n).all (fun j => profileAt D u j == profileAt D v j)

/-- Single adjacent-slot factor-passage step `R(a, x) = (T_a(x), a)` at `(idx, idx + 1)`. -/
def braidStep {n : Nat} (D : Fin n → Fin n → Bool)
    (slots : List (Fin n → Bool)) (idx : Nat) : List (Fin n → Bool) :=
  match slots.drop idx with
  | a :: x :: rest => slots.take idx ++ [turnProfile D a x, a] ++ rest
  | _ => slots

/-- Multi-step factor-passage word `braid(slots, steps)` (`3`-slot `Q_8` passage `P^2 = [0,1,1,0,1,1]`). -/
def braidWord {n : Nat} (D : Fin n → Fin n → Bool)
    (slots : List (Fin n → Bool)) (steps : List Nat) : List (Fin n → Bool) :=
  steps.foldl (braidStep D) slots

/-- Head slot projection for `compare(anchor, tuple)`. -/
def headProfile {n : Nat} (slots : List (Fin n → Bool)) : Fin n → Bool :=
  match slots with
  | h :: _ => h
  | [] => fun _ => false

/-- Computable index lookup of a generated profile in a declared `case` list via `eqProfile D`. -/
def findProfileIdx {n : Nat} (D : Fin n → Fin n → Bool)
    (cases : List (Fin n → Bool)) (target : Fin n → Bool) : Nat :=
  let rec loop : List (Fin n → Bool) → Nat → Nat
    | [], _ => 0
    | c :: cs, idx => if eqProfile D c target then idx else loop cs (idx + 1)
  loop cases 0

/-- Extensional equality on multi-slot profile tuples under `D`. -/
def eqTupleProfile {n : Nat} (D : Fin n → Fin n → Bool)
    (u v : List (Fin n → Bool)) : Bool :=
  u.length == v.length && (u.zip v).all (fun p => eqProfile D p.1 p.2)

/-- Computable index lookup of a multi-slot tuple in a declared `case` list. -/
def findTupleIdx {n : Nat} (D : Fin n → Fin n → Bool)
    (cases : List (List (Fin n → Bool))) (target : List (Fin n → Bool)) : Nat :=
  let rec loop : List (List (Fin n → Bool)) → Nat → Nat
    | [], _ => 0
    | c :: cs, idx => if eqTupleProfile D c target then idx else loop cs (idx + 1)
  loop cases 0

/-- Computable index lookup of a `SignedWord` in a declared `case` list. -/
def findWordIdx {w : Nat} (cases : List (SignedWord w)) (target : SignedWord w) : Nat :=
  let rec loop : List (SignedWord w) → Nat → Nat
    | [], _ => 0
    | c :: cs, idx => if SignedWord.eqWord c target then idx else loop cs (idx + 1)
  loop cases 0

/-- Computable endogenous `compose` transition & refusal (`NoIdleState` / `PortMismatch`) over a `LineVal` case domain. -/
def composeLineIdx (cases : List LineVal) (sIdx : Nat) (rhs : LineVal) : Nat × Bool :=
  match cases.drop sIdx with
  | lhs :: _ =>
    if lhs.q == rhs.p && (mkLine lhs.p rhs.q).isSome then
      let rec findL : List LineVal → Nat → Option Nat
        | [], _ => none
        | c :: cs, idx => if c.p == lhs.p && c.q == rhs.q then some idx else findL cs (idx + 1)
      match findL cases 0 with
      | some idx => (idx, true)
      | none => (sIdx, false)
    else
      (sIdx, false)
  | [] => (sIdx, false)

/-- Evaluates a profile `u` across boundary probes `0 .. n-1` as `List Bool`. -/
def profileToBoolList {n : Nat} (D : Fin n → Fin n → Bool) (u : Fin n → Bool) : List Bool :=
  (List.finRange n).map (profileAt D u)

/-- Evaluates a profile `u` across boundary probes `0 .. n-1` as `0/1` `List Nat`. -/
def profileToNatList {n : Nat} (D : Fin n → Fin n → Bool) (u : Fin n → Bool) : List Nat :=
  (profileToBoolList D u).map (fun b => if b then 1 else 0)

/-- Endogenous comparison reading `compare(probe, case_profiles)` as `List Bool`. -/
def compareProfileCasesBool {n : Nat} (D : Fin n → Fin n → Bool)
    (probe : Fin n → Bool) (cases : List (Fin n → Bool)) : List Bool :=
  cases.map (fun c => pairD D probe c)

/-- Endogenous comparison reading `compare(probe, case_profiles)` as `0/1` `List Nat`. -/
def compareProfileCases {n : Nat} (D : Fin n → Fin n → Bool)
    (probe : Fin n → Bool) (cases : List (Fin n → Bool)) : List Nat :=
  (compareProfileCasesBool D probe cases).map (fun b => if b then 1 else 0)

/-- Endogenous endpoint incidence reading `compare(port, case_lines)` as `0/1` `List Nat`. -/
def compareLinePortCases (pid : Nat) (cases : List LineVal) : List Nat :=
  cases.map (fun l => if l.p == pid || l.q == pid then 1 else 0)

/-- Pointwise paid crossing `change(r1, r2)` over `0/1` `List Nat` readings. -/
def changeNatLists (a b : List Nat) : List Nat :=
  (a.zip b).map (fun p => if p.1 != 0 && p.2 != 0 then 1 else 0)

/-- Pointwise free disagreement `other(r1, r2)` over `0/1` `List Nat` readings. -/
def otherNatLists (a b : List Nat) : List Nat :=
  (a.zip b).map (fun p => if (p.1 != 0) != (p.2 != 0) then 1 else 0)

/-- Canonical first-appearance packing of joint readings `[r_1, ..., r_k]` into `0 .. K-1`. -/
def packJointReadings (cols : List (List Nat)) (domain : Nat) : List Nat :=
  let tupleAt (i : Nat) : List Nat := cols.map (fun col => col.getD i 0)
  let rec assign : Nat → List (List Nat) → List Nat → List Nat
    | 0, _, acc => acc.reverse
    | rem + 1, seen, acc =>
      let i := domain - (rem + 1)
      let t := tupleAt i
      let rec findSeen : List (List Nat) → Nat → Option Nat
        | [], _ => none
        | s :: ss, k => if s == t then some k else findSeen ss (k + 1)
      match findSeen seen 0 with
      | some k => assign rem seen (k :: acc)
      | none => assign rem (seen ++ [t]) (seen.length :: acc)
  assign domain [] []

/-- Computable canonical Nerode partition refinement `compile(domain, view, steps)`:
    iterates first-appearance signature packing until fixed point (`≤ domain` rounds, zero `Classical.choice`). -/
def compileNerodeClasses (domain : Nat) (view : List Nat) (steps : List (Nat → Nat)) : List Nat :=
  let init := packJointReadings [view] domain
  (List.range domain).foldl
    (fun cls _ =>
      let succCols := steps.map (fun stepFn => (List.range domain).map (fun i => cls.getD (stepFn i) 0))
      packJointReadings (cls :: succCols) domain)
    init

/-- Computable distinct attained class count of a reading or synthesized Nerode quotient list. -/
def countDistinctNat (xs : List Nat) : Nat :=
  (xs.foldl (fun (seen : List Nat) x => if seen.any (· == x) then seen else x :: seen) []).length

/-! ## 2. Executable Deterministic Force Logic (`FORCE LOGIC`) -/

/-- Computable 4-constructor syntax of Force Logic over `k` indexed Boolean reads (`Calculus.lean`). -/
inductive Formula (k : Nat) where
  | bit : Bool → Formula k
  | read : Fin k → Formula k
  | other : Formula k → Formula k → Formula k
  | change : Formula k → Formula k → Formula k
  deriving DecidableEq, Repr

namespace Formula

/-- Total deterministic evaluation of a `Formula k` on a read valuation `ρ : Fin k → Bool`. -/
def eval {k : Nat} (f : Formula k) (ρ : Fin k → Bool) : Bool :=
  match f with
  | .bit b => b
  | .read i => ρ i
  | .other a b => xor (a.eval ρ) (b.eval ρ)
  | .change a b => a.eval ρ && b.eval ρ

/-- Syntactic paid `change` gate count (`bit`, `read`, `other` cost `0`; `change` costs `1`). -/
def treeChangeCost {k : Nat} : Formula k → Nat
  | .bit _ | .read _ => 0
  | .other a b => a.treeChangeCost + b.treeChangeCost
  | .change a b => 1 + a.treeChangeCost + b.treeChangeCost

/-- Raw conditional branch `other(no, change(read r, other(yes, no)))`. -/
def branch {k : Nat} (r : Fin k) (yes no : Formula k) : Formula k :=
  .other no (.change (.read r) (.other yes no))

theorem branch_eval {k : Nat} (r : Fin k) (yes no : Formula k) (ρ : Fin k → Bool) :
    (branch r yes no).eval ρ = (if ρ r then yes.eval ρ else no.eval ρ) := by
  simp only [branch, eval]
  cases ρ r <;> cases yes.eval ρ <;> cases no.eval ρ <;> rfl

/-- Canonical constant-folded branch normalizer: merges identical subtrees deterministically. -/
def normBranch {k : Nat} (r : Fin k) (yes no : Formula k) : Formula k :=
  if yes = no then yes
  else match yes, no with
    | .bit true, .bit false => .read r
    | .bit false, .bit true => .other (.bit true) (.read r)
    | _, _ => branch r yes no

theorem normBranch_eval {k : Nat} (r : Fin k) (yes no : Formula k) (ρ : Fin k → Bool) :
    (normBranch r yes no).eval ρ = (if ρ r then yes.eval ρ else no.eval ρ) := by
  unfold normBranch
  by_cases hEq : yes = no
  · subst hEq
    cases ρ r <;> simp
  · simp only [hEq, ↓reduceIte]
    split
    · cases hRr : ρ r <;> simp [eval, hRr]
    · cases hRr : ρ r <;> simp [eval, hRr]
    · exact branch_eval r yes no ρ

end Formula

/-- **4-Valued Deterministic Force Lattice (`ForceVal`):**
    Every local forcing query `(W = w) ⊩ q` evaluates deterministically to one of four canonical values:
    - `infeasible`: empty fibre `W⁻¹(w) = ∅`,
    - `forcedFalse i`: `W⁻¹(w) ≠ ∅`, every `x ∈ W⁻¹(w)` has `q(x) = false`, least witness index `i`,
    - `forcedTrue j`: `W⁻¹(w) ≠ ∅`, every `x ∈ W⁻¹(w)` has `q(x) = true`, least witness index `j`,
    - `free i j`: undetermined / Cohen-splittable (`i` = least `false` witness, `j` = least `true` witness). -/
inductive ForceVal where
  | infeasible
  | forcedFalse (leastFalse : Nat)
  | forcedTrue (leastTrue : Nat)
  | free (leastFalse : Nat) (leastTrue : Nat)
  deriving DecidableEq, Repr

namespace ForceVal

/-- Deterministic monotone step incorporating one fibre observation `(idx, ans)`. -/
def observe (acc : ForceVal) (idx : Nat) (ans : Bool) : ForceVal :=
  match acc, ans with
  | .infeasible, false => .forcedFalse idx
  | .infeasible, true  => .forcedTrue idx
  | .forcedFalse i, false => .forcedFalse i
  | .forcedFalse i, true  => .free i idx
  | .forcedTrue j, true   => .forcedTrue j
  | .forcedTrue j, false  => .free idx j
  | .free i j, _          => .free i j

end ForceVal

/-- Total deterministic evaluation of local forcing `(W = w) ⊩ q` over `N` ordered cases. -/
def evalForce {N : Nat} {R : Type} [DecidableEq R]
    (W : Fin N → R) (w : R) (q : Fin N → Bool) : ForceVal :=
  (List.finRange N).foldl
    (fun acc idx => if W idx = w then acc.observe idx.val (q idx) else acc)
    .infeasible

private theorem foldl_observe_nonempty {N : Nat} {R : Type} [DecidableEq R]
    (W : Fin N → R) (w : R) (q : Fin N → Bool) :
    ∀ (xs : List (Fin N)) (acc : ForceVal),
      acc ≠ .infeasible →
      (xs.foldl (fun a idx => if W idx = w then a.observe idx.val (q idx) else a) acc) ≠ .infeasible := by
  intro xs
  induction xs with
  | nil => intro acc h; exact h
  | cons x rest ih =>
    intro acc h
    simp only [List.foldl_cons]
    apply ih
    split
    · cases acc <;> cases q x <;> simp [ForceVal.observe] at h ⊢
    · exact h

/-- `evalForce W w q = .infeasible` **if and only if** the fibre `{i : W i = w}` is empty. -/
theorem evalForce_infeasible_iff {N : Nat} {R : Type} [DecidableEq R]
    (W : Fin N → R) (w : R) (q : Fin N → Bool) :
    evalForce W w q = .infeasible ↔ ∀ i : Fin N, W i ≠ w := by
  unfold evalForce
  suffices ∀ xs : List (Fin N),
      xs.foldl (fun (acc : ForceVal) idx => if W idx = w then acc.observe idx.val (q idx) else acc)
        ForceVal.infeasible = ForceVal.infeasible ↔
        ∀ i ∈ xs, W i ≠ w by
    simpa [List.mem_finRange] using this (List.finRange N)
  intro xs
  induction xs with
  | nil => simp
  | cons x rest ih =>
    simp only [List.foldl_cons, List.mem_cons]
    by_cases hWx : W x = w
    · simp only [hWx, ↓reduceIte]
      constructor
      · intro hFold
        have hNe : ForceVal.infeasible.observe x.val (q x) ≠ .infeasible := by
          cases q x <;> simp [ForceVal.observe]
        exact absurd hFold (foldl_observe_nonempty W w q rest _ hNe)
      · intro hAll
        exact absurd hWx (hAll x (Or.inl rfl))
    · simp only [hWx, ↓reduceIte, ih]
      constructor
      · intro hRest i hi
        rcases hi with rfl | hMem
        · exact hWx
        · exact hRest i hMem
      · intro hAll i hMem
        exact hAll i (Or.inr hMem)

/-- Deterministic result of global preservation `Covers(W, q)`:
    either a canonical decoder on attained values or the lexicographically least twin collision `(i, j)`. -/
inductive CoversVal (N : Nat) (R Z : Type) where
  | determined (table : List (R × Z))
  | collision (i j : Fin N) (sharedRecord : R) (ansI ansJ : Z)
  deriving DecidableEq, Repr

/-- Find the lexicographically first index `i` with `p i = true`. -/
def findFirstFin {N : Nat} (p : Fin N → Bool) : Option (Fin N) :=
  (List.finRange N).find? p

theorem findFirstFin_some {N : Nat} (p : Fin N → Bool) {i : Fin N}
    (h : findFirstFin p = some i) : p i = true :=
  List.find?_some h

theorem findFirstFin_none {N : Nat} (p : Fin N → Bool)
    (h : findFirstFin p = none) (i : Fin N) : p i = false := by
  have hMem : i ∈ List.finRange N := List.mem_finRange i
  exact Bool.eq_false_iff.mpr (List.find?_eq_none.mp h i hMem)

def pairCollides {N : Nat} {R Z : Type} [DecidableEq R] [DecidableEq Z]
    (W : Fin N → R) (q : Fin N → Z) (i j : Fin N) : Bool :=
  decide (i.val < j.val) && decide (W i = W j) && decide (q i ≠ q j)

/-- Total deterministic evaluator for `Covers(W, q)` over `Fin N`:
    returns `.collision i j` for the lexicographically least colliding pair `(i, j)` (`i < j`),
    or `.determined table` with first-appearance canonical decoder entries. -/
def evalCovers {N : Nat} {R Z : Type} [DecidableEq R] [DecidableEq Z]
    (W : Fin N → R) (q : Fin N → Z) : CoversVal N R Z :=
  match findFirstFin (fun i : Fin N => (findFirstFin (pairCollides W q i)).isSome) with
  | some i =>
    match findFirstFin (pairCollides W q i) with
    | some j => .collision i j (W i) (q i) (q j)
    | none => .determined [] -- unreachable branch
  | none =>
    let table := (List.finRange N).foldl
      (fun (acc : List (R × Z)) idx =>
        let r := W idx
        if acc.any (fun p => decide (p.1 = r)) then acc else acc ++ [(r, q idx)])
      []
    .determined table

/-- **Deterministic Soundness & Completeness of `evalCovers`:**
    - When `evalCovers W q = .collision i j r yi yj`, `(i, j)` is a genuine collision (`i.val < j.val ∧ W i = W j ∧ q i ≠ q j`).
    - When `evalCovers W q = .determined table`, `ObeliskUnified.Covers W q` holds universally on `Fin N`. -/
theorem evalCovers_sound_complete {N : Nat} {R Z : Type} [DecidableEq R] [DecidableEq Z]
    (W : Fin N → R) (q : Fin N → Z) :
    match evalCovers W q with
    | .collision i j r yi yj =>
        i.val < j.val ∧ W i = r ∧ W j = r ∧ q i = yi ∧ q j = yj ∧ yi ≠ yj
    | .determined _ =>
        ObeliskUnified.Covers W q := by
  unfold evalCovers
  cases hOuter : findFirstFin (fun i : Fin N => (findFirstFin (pairCollides W q i)).isSome) with
  | some i =>
    dsimp only
    have hi := findFirstFin_some _ hOuter
    cases hInner : findFirstFin (pairCollides W q i) with
    | none =>
      rw [hInner] at hi
      contradiction
    | some j =>
      dsimp only
      have hj := findFirstFin_some _ hInner
      simp only [pairCollides, Bool.and_eq_true, decide_eq_true_eq] at hj
      exact ⟨hj.1.1, rfl, hj.1.2.symm, rfl, rfl, hj.2⟩
  | none =>
    dsimp only
    intro x y hW
    by_cases hxy : x = y
    · subst hxy; rfl
    · rcases Nat.lt_or_gt_of_ne (fun hVal => hxy (Fin.ext hVal)) with hlt | hgt
      · have hNoI := findFirstFin_none _ hOuter x
        cases hIn : findFirstFin (pairCollides W q x) with
        | some _ =>
          rw [hIn] at hNoI
          contradiction
        | none =>
          have hNoJ := findFirstFin_none _ hIn y
          by_cases hq : q x = q y
          · exact hq
          · simp [pairCollides, hlt, hW, hq] at hNoJ
      · have hNoI := findFirstFin_none _ hOuter y
        cases hIn : findFirstFin (pairCollides W q y) with
        | some _ =>
          rw [hIn] at hNoI
          contradiction
        | none =>
          have hNoJ := findFirstFin_none _ hIn x
          by_cases hq : q x = q y
          · exact hq
          · have hq' : q y ≠ q x := fun e => hq e.symm
            have hW' : W y = W x := hW.symm
            simp [pairCollides, hgt, hW', hq'] at hNoJ

/-- Recursive deterministic formula compiler on active case filter `active : Fin N → Bool`,
    branching along read indices `idx .. k-1` in canonical order. -/
def compileFrom {N k : Nat} (reads : Fin N → Fin k → Bool) (target : Fin N → Bool)
    (step : Nat) (active : Fin N → Bool) : Formula k :=
  match step with
  | 0 =>
    match findFirstFin active with
    | some i => .bit (target i)
    | none   => .bit false
  | m + 1 =>
    if h : k - (m + 1) < k then
      let r : Fin k := ⟨k - (m + 1), h⟩
      let yes := compileFrom reads target m (fun i => active i && reads i r)
      let no  := compileFrom reads target m (fun i => active i && !(reads i r))
      Formula.normBranch r yes no
    else
      .bit false

private theorem compileFrom_correct {N k : Nat}
    (reads : Fin N → Fin k → Bool) (target : Fin N → Bool)
    (hCov : ∀ x y : Fin N, (∀ r : Fin k, reads x r = reads y r) → target x = target y) :
    ∀ (step : Nat), step ≤ k → ∀ (active : Fin N → Bool),
      (∀ x y : Fin N, active x = true → active y = true →
        (∀ (r : Fin k), r.val < k - step → reads x r = reads y r)) →
      ∀ (x : Fin N),
      active x = true →
      (compileFrom reads target step active).eval (reads x) = target x := by
  intro step
  induction step with
  | zero =>
    intro _ active hAct x hx
    unfold compileFrom
    generalize hFirst : findFirstFin active = first
    cases first with
    | none =>
      have hFalse := findFirstFin_none active hFirst x
      rw [hx] at hFalse
      contradiction
    | some i =>
      have hi := findFirstFin_some active hFirst
      simp only [Formula.eval]
      apply hCov i x
      intro r
      exact hAct i x hi hx r (by omega)
  | succ m ih =>
    intro hStep active hAct x hx
    unfold compileFrom
    have hlt : k - (m + 1) < k := by omega
    simp only [hlt, ↓reduceDIte, Formula.normBranch_eval]
    let r0 : Fin k := ⟨k - (m + 1), hlt⟩
    have hr0 : r0.val = k - (m + 1) := rfl
    cases hRx : reads x r0 with
    | false =>
      simp only [Bool.false_eq_true, ↓reduceIte]
      apply ih (by omega) (fun i => active i && !(reads i r0))
      · intro u v hu hv r hr
        simp only [Bool.and_eq_true, Bool.not_eq_true'] at hu hv
        by_cases hEq : r.val < k - (m + 1)
        · exact hAct u v hu.1 hv.1 r hEq
        · have hrEq : r = r0 := Fin.ext (by omega)
          rw [hrEq, hu.2, hv.2]
      · simp [hx, r0, hRx]
    | true =>
      simp only [↓reduceIte]
      apply ih (by omega) (fun i => active i && reads i r0)
      · intro u v hu hv r hr
        simp only [Bool.and_eq_true] at hu hv
        by_cases hEq : r.val < k - (m + 1)
        · exact hAct u v hu.1 hv.1 r hEq
        · have hrEq : r = r0 := Fin.ext (by omega)
          rw [hrEq, hu.2, hv.2]
      · simp [hx, r0, hRx]

/-- **Constructive Deterministic `deriveFormula` (`proof_or_collision` without `Classical.choice`):**
    Given `k` reads and a target question on `N` cases, deterministically returns either:
    - `.inl f`: a canonical constant-folded `Formula k` evaluating to `target` on every case, OR
    - `.inr (i, j)`: the lexicographically least twin collision pair `(i, j)` in `S⊥` refuting derivability. -/
def deriveFormula {N k : Nat} (reads : Fin N → Fin k → Bool) (target : Fin N → Bool) :
    Formula k ⊕ (Fin N × Fin N) :=
  let vec := fun i : Fin N => List.ofFn (reads i)
  match evalCovers vec target with
  | .collision i j _ _ _ => .inr (i, j)
  | .determined _ => .inl (compileFrom reads target k (fun _ => true))

/-- **Constructive Completeness & Refutation Theorem (`deriveFormula_sound_complete`):**
    Every finite Force-Logic derivation query terminates deterministically with either an exact
    verified `Formula k` or an exact verified twin collision `(i, j)` (`i < j`). -/
theorem deriveFormula_sound_complete {N k : Nat}
    (reads : Fin N → Fin k → Bool) (target : Fin N → Bool) :
    match deriveFormula reads target with
    | .inl f => ∀ x : Fin N, f.eval (reads x) = target x
    | .inr (i, j) => i.val < j.val ∧ (∀ r : Fin k, reads i r = reads j r) ∧ target i ≠ target j := by
  unfold deriveFormula
  dsimp only
  have hSpec := evalCovers_sound_complete (fun i : Fin N => List.ofFn (reads i)) target
  cases hOut : evalCovers (fun i : Fin N => List.ofFn (reads i)) target with
  | collision i j rec yi yj =>
    dsimp only
    rw [hOut] at hSpec
    rcases hSpec with ⟨hlt, hWi, hWj, hqi, hqj, hne⟩
    refine ⟨hlt, ?_, ?_⟩
    · intro r
      have hVecEq : List.ofFn (reads i) = List.ofFn (reads j) := hWi.trans hWj.symm
      have hGet := congrArg (fun l => l[r.val]?) hVecEq
      simpa [List.getElem?_ofFn, r.isLt] using hGet
    · rw [hqi, hqj]
      exact hne
  | determined table =>
    dsimp only
    rw [hOut] at hSpec
    intro x
    apply compileFrom_correct reads target
    · intro u v hAll
      apply hSpec u v
      exact congrArg List.ofFn (funext hAll)
    · exact Nat.le_refl k
    · intro u v _ _ r hr
      omega
    · rfl

/-- Computable 3-CNF Force-Switch evaluator over `nVar` Boolean variables (`ForceSwitch.lean`):
    returns `.forcedFalse 0` when `F` is `UNSAT` (switch forced to `false`), or
    `.free 0 mask` where `mask` is the least integer bitmask satisfying `F` (`SAT`). -/
def evalSwitch (nVar : Nat) (clauses : List ((Nat × Bool) × (Nat × Bool) × (Nat × Bool))) :
    ForceVal :=
  let evalLit (mask : Nat) (lit : Nat × Bool) : Bool :=
    xor (mask.testBit lit.1) lit.2
  let satMask (mask : Nat) : Bool :=
    clauses.all (fun c => evalLit mask c.1 || evalLit mask c.2.1 || evalLit mask c.2.2)
  match (List.range (2 ^ nVar)).find? satMask with
  | none      => .forcedFalse 0
  | some mask => .free 0 mask

/-! ## 3. The Closed 32-Word Lexical Code Dictionary (`THE CODE`) -/

/-- Exact closed set of 32 reserved tokens of the Obelisk language. -/
inductive DictWord where
  -- I. Sovereign Model, Port & Active 2-End State Declarations (01–05)
  | model | port | line | case_ | word
  -- II. Internal Question & Force-Logic Formula Constructors (06–11)
  | bit | read | compare | other | change | branch
  -- III. Endogenous Sovereign Multi-End Operators (12–18)
  | turn | braid | produce | witness | compose | compile | enact
  -- IV. Force-Logic Semantic Operators & Preservation Judgments (19–26)
  | covers | force | switch_ | perp | cancel | derive | reuse | reversible
  -- V. Shared Formation Cost & Standard Complexity Judgments (27–30)
  | build | encode | decide_ | perp_inf
  -- VI. Kernel Verification & Certificate Directives (31–32)
  | prove | refute
  deriving DecidableEq, Repr

namespace DictWord

def token : DictWord → String
  | .model => "model" | .port => "port" | .line => "line" | .case_ => "case" | .word => "word"
  | .bit => "bit" | .read => "read" | .compare => "compare" | .other => "other"
  | .change => "change" | .branch => "branch"
  | .turn => "turn" | .braid => "braid" | .produce => "produce" | .witness => "witness"
  | .compose => "compose" | .compile => "compile" | .enact => "enact"
  | .covers => "covers" | .force => "force" | .switch_ => "switch" | .perp => "perp"
  | .cancel => "cancel" | .derive => "derive" | .reuse => "reuse" | .reversible => "reversible"
  | .build => "build" | .encode => "encode" | .decide_ => "decide" | .perp_inf => "perp_inf"
  | .prove => "prove" | .refute => "refute"

/-- Intrinsic paid nonlinear crossing charge of a primitive step (`1` for `change` and quadratic `compose`, `0` otherwise). -/
def intrinsicChangeCost : DictWord → Nat
  | .change | .branch | .compose => 1
  | _ => 0

end DictWord

def allDictWords : List DictWord :=
  [.model, .port, .line, .case_, .word,
   .bit, .read, .compare, .other, .change, .branch,
   .turn, .braid, .produce, .witness, .compose, .compile, .enact,
   .covers, .force, .switch_, .perp, .cancel, .derive, .reuse, .reversible,
   .build, .encode, .decide_, .perp_inf,
   .prove, .refute]

theorem dict_exact_32_unique_tokens :
    allDictWords.length = 32 ∧ (allDictWords.map DictWord.token).Nodup := by
  decide

#print axioms branchBit_eq_ite
#print axioms s_vs_bbs_return_count
#print axioms mkLine_isSome_iff
#print axioms ChargeVal.fourth_charge_forced
#print axioms SignedWord.cell1_relations
#print axioms Formula.normBranch_eval
#print axioms evalForce_infeasible_iff
#print axioms evalCovers_sound_complete
#print axioms deriveFormula_sound_complete
#print axioms dict_exact_32_unique_tokens

end ObeliskDictionary
