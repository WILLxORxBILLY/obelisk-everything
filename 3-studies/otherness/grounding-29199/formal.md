# Formal sources by session record

These are declaration locations, not a second kernel run.

## 0 · [../fundamental-9d56c052/lean/ForceDictionary.lean](../fundamental-9d56c052/lean/ForceDictionary.lean)

    29  def otherBit (a b : Bool) : Bool := xor a b

    32  def changeBit (a b : Bool) : Bool := a && b

    35  def branchBit (cond yes no : Bool) : Bool :=

    38  theorem branchBit_eq_ite (cond yes no : Bool) :

    43  structure GaussRat where

    50  def add (z w : GaussRat) : GaussRat := ⟨z.re + w.re, z.im + w.im⟩

    51  def mul (z w : GaussRat) : GaussRat :=

    53  def conj (z : GaussRat) : GaussRat := ⟨z.re, -z.im⟩

    54  def normSq (z : GaussRat) : Rat := z.re * z.re + z.im * z.im

    59  def signedReturnCount (alpha beta : Int) : Int :=

    62  theorem s_vs_bbs_return_count :

    67  abbrev PortId := Nat

    70  structure LineVal where

    77  def mkLine (p q : PortId) : Option LineVal :=

    80  theorem mkLine_isSome_iff (p q : PortId) :

    86  inductive ChargeVal where

    95  def toBits : ChargeVal → Bool × Bool

    101  def ofBits : Bool × Bool → ChargeVal

    107  theorem ofBits_toBits (c : ChargeVal) : ofBits (toBits c) = c := by

    111  def fuse (a b : ChargeVal) : ChargeVal :=

    117  def chi (a b : ChargeVal) : Bool :=

    122  theorem fourth_charge_forced :

    135  inductive WordToken where

    141  structure SignedWord (n : Nat) where

    149  def dotBits {n : Nat} (u v : Fin n → Bool) : Bool :=

    153  def one (n : Nat) : SignedWord n :=

    158  def mul {n : Nat} (w1 w2 : SignedWord n) : SignedWord n :=

    165  def signBit {n : Nat} (w : SignedWord n) : Bool :=

    169  def dual {n : Nat} (w : SignedWord n) : SignedWord n :=

    174  def inv {n : Nat} (w : SignedWord n) : SignedWord n :=

    179  def ofTokens {n : Nat} (toks : Fin n → WordToken) : SignedWord n :=

    187  def eqWord {n : Nat} (w1 w2 : SignedWord n) : Bool :=

    191  theorem cell1_relations :

    206  def profileAt {n : Nat} (D : Fin n → Fin n → Bool) (u : Fin n → Bool) (j : Fin n) : Bool :=

    210  def pairD {n : Nat} (D : Fin n → Fin n → Bool) (u v : Fin n → Bool) : Bool :=

    214  def atomProfile {n : Nat} (i : Fin n) : Fin n → Bool :=

    218  def otherProfile {n : Nat} (u v : Fin n → Bool) : Fin n → Bool :=

    222  def turnProfile {n : Nat} (D : Fin n → Fin n → Bool) (a x : Fin n → Bool) : Fin n → Bool :=

    226  def produceProfile {n : Nat} (D : Fin n → Fin n → Bool) (a x : Fin n → Bool) : Fin n → Bool :=

    230  def eqProfile {n : Nat} (D : Fin n → Fin n → Bool) (u v : Fin n → Bool) : Bool :=

    234  def braidStep {n : Nat} (D : Fin n → Fin n → Bool)

    241  def braidWord {n : Nat} (D : Fin n → Fin n → Bool)

    246  def headProfile {n : Nat} (slots : List (Fin n → Bool)) : Fin n → Bool :=

    252  def findProfileIdx {n : Nat} (D : Fin n → Fin n → Bool)

    260  def eqTupleProfile {n : Nat} (D : Fin n → Fin n → Bool)

    265  def findTupleIdx {n : Nat} (D : Fin n → Fin n → Bool)

    273  def findWordIdx {w : Nat} (cases : List (SignedWord w)) (target : SignedWord w) : Nat :=

    280  def composeLineIdx (cases : List LineVal) (sIdx : Nat) (rhs : LineVal) : Nat × Bool :=

    295  def profileToBoolList {n : Nat} (D : Fin n → Fin n → Bool) (u : Fin n → Bool) : List Bool :=

    299  def profileToNatList {n : Nat} (D : Fin n → Fin n → Bool) (u : Fin n → Bool) : List Nat :=

    303  def compareProfileCasesBool {n : Nat} (D : Fin n → Fin n → Bool)

    308  def compareProfileCases {n : Nat} (D : Fin n → Fin n → Bool)

    313  def compareLinePortCases (pid : Nat) (cases : List LineVal) : List Nat :=

    317  def changeNatLists (a b : List Nat) : List Nat :=

    321  def otherNatLists (a b : List Nat) : List Nat :=

    325  def packJointReadings (cols : List (List Nat)) (domain : Nat) : List Nat :=

    342  def compileNerodeClasses (domain : Nat) (view : List Nat) (steps : List (Nat → Nat)) : List Nat :=

    351  def countDistinctNat (xs : List Nat) : Nat :=

    357  inductive Formula (k : Nat) where

    367  def eval {k : Nat} (f : Formula k) (ρ : Fin k → Bool) : Bool :=

    375  def treeChangeCost {k : Nat} : Formula k → Nat

    381  def branch {k : Nat} (r : Fin k) (yes no : Formula k) : Formula k :=

    384  theorem branch_eval {k : Nat} (r : Fin k) (yes no : Formula k) (ρ : Fin k → Bool) :

    390  def normBranch {k : Nat} (r : Fin k) (yes no : Formula k) : Formula k :=

    397  theorem normBranch_eval {k : Nat} (r : Fin k) (yes no : Formula k) (ρ : Fin k → Bool) :

    417  inductive ForceVal where

    427  def observe (acc : ForceVal) (idx : Nat) (ans : Bool) : ForceVal :=

    440  def evalForce {N : Nat} {R : Type} [DecidableEq R]

    446  private theorem foldl_observe_nonempty {N : Nat} {R : Type} [DecidableEq R]

    463  theorem evalForce_infeasible_iff {N : Nat} {R : Type} [DecidableEq R]

    497  inductive CoversVal (N : Nat) (R Z : Type) where

    503  def findFirstFin {N : Nat} (p : Fin N → Bool) : Option (Fin N) :=

    506  theorem findFirstFin_some {N : Nat} (p : Fin N → Bool) {i : Fin N}

    510  theorem findFirstFin_none {N : Nat} (p : Fin N → Bool)

    515  def pairCollides {N : Nat} {R Z : Type} [DecidableEq R] [DecidableEq Z]

    522  def evalCovers {N : Nat} {R Z : Type} [DecidableEq R] [DecidableEq Z]

    540  theorem evalCovers_sound_complete {N : Nat} {R Z : Type} [DecidableEq R] [DecidableEq Z]

    592  def compileFrom {N k : Nat} (reads : Fin N → Fin k → Bool) (target : Fin N → Bool)

    608  private theorem compileFrom_correct {N k : Nat}

    667  def deriveFormula {N k : Nat} (reads : Fin N → Fin k → Bool) (target : Fin N → Bool) :

    677  theorem deriveFormula_sound_complete {N k : Nat}

    713  def evalSwitch (nVar : Nat) (clauses : List ((Nat × Bool) × (Nat × Bool) × (Nat × Bool))) :

    726  inductive DictWord where

    743  def token : DictWord → String

    755  def intrinsicChangeCost : DictWord → Nat

    761  def allDictWords : List DictWord :=

    769  theorem dict_exact_32_unique_tokens :

## 0 · [../fundamental-9d56c052/lean/Fundamental.lean](../fundamental-9d56c052/lean/Fundamental.lean)

    22  inductive Term (U : Type) where

    27  def Sym {U : Type} (D : U → U → Bool) : Prop := ∀ a b, D a b = D b a

    28  def SilentDiag {U : Type} (D : U → U → Bool) : Prop := ∀ a, D a a = false

    30  theorem only_xor (b : Bool → Bool → Bool) (hs : Sym b) (hd : SilentDiag b)

    46  def evalAt {U : Type} (probe : U → Bool) : Term U → Bool

    50  def pair {U : Type} (D : U → U → Bool) (s t : Term U) : Bool :=

    53  theorem pair_atom {U : Type} (D : U → U → Bool) (a b : U) :

    56  theorem pair_left {U : Type} (D : U → U → Bool) (s t w : Term U) :

    59  theorem pair_right {U : Type} (D : U → U → Bool) (s t w : Term U) :

    67  theorem pair_sym {U : Type} {D : U → U → Bool} (hs : Sym D) : Sym (pair D) := by

    76  theorem pair_diag {U : Type} {D : U → U → Bool} (hs : Sym D) (hd : SilentDiag D) :

    86  def Same {U : Type} (D : U → U → Bool) (s t : Term U) : Prop :=

    89  theorem same_iff_all {U : Type} (D : U → U → Bool) (s t : Term U) :

    98  theorem same_pair_congr {U : Type} {D : U → U → Bool} (hs : Sym D)

    105  def turn {U : Type} (D : U → U → Bool) (a x : Term U) : Term U :=

    108  theorem turn_preserves {U : Type} {D : U → U → Bool} (hs : Sym D) (hd : SilentDiag D)

    129  theorem turn_involutive {U : Type} {D : U → U → Bool} (hs : Sym D) (hd : SilentDiag D)

    143  theorem pair_turn {U : Type} (D : U → U → Bool) (a x w : Term U) :

    151  theorem crossing_preserves {U : Type} {D : U → U → Bool} (hs : Sym D) (hd : SilentDiag D)

    166  inductive TwoItem where

    171  def twoD : TwoItem → TwoItem → Bool

    176  theorem twoD_sym : Sym twoD := by

    179  theorem twoD_diag : SilentDiag twoD := by

    182  def profile2 (t : Term TwoItem) : Bool × Bool :=

    185  theorem four_profiles_emerge :

    192  theorem neutral_has_no_item_rep :

    199  theorem both_has_no_item_rep :

    206  theorem turn_order_matters :

    217  def Reads {X Z Y : Type} (r : X → Z) (q : X → Y) : Prop :=

    220  theorem fibre_iff {X Z Y : Type} (r : X → Z) (q : X → Y) :

    224  theorem collision_refutes {X Z Y : Type} {r : X → Z} {q : X → Y}

    231  structure Machine (S A : Type) where

    235  def Machine.apply {S A : Type} (m : Machine S A) (s : S) (a : A) : S :=

    238  def Machine.run {S A : Type} (m : Machine S A) (s : S) (w : List A) : S :=

    241  def Reusable {S A Z L : Type} (m : Machine S A) (r : S → Z) (label : A → L) : Prop :=

    245  theorem reusable_along {S A Z L : Type} {m : Machine S A} {r : S → Z} {label : A → L}

    253  theorem separating_word_refutes_reuse {S A Z L : Type} {m : Machine S A}

    264  def cancels {X : Type} (S : List X) (q : X → Bool) : Bool :=

    267  private theorem foldl_xor_init (xs : List Bool) (init : Bool) :

    276  theorem two_case_cancels_iff {X : Type} (x y : X) (q : X → Bool) :

    282  theorem xor_preserves_cancels {X : Type} (S : List X) {p q : X → Bool}

    323  inductive InAffine {X : Type} (V : (X → Bool) → Prop) : (X → Bool) → Prop where

    329  theorem const_false_cancels {X : Type} (S : List X) :

    338  theorem affine_cancels_on_even {X : Type} {V : (X → Bool) → Prop}

    349  theorem cancellation_refutes_free_build {X : Type} {V : (X → Bool) → Prop}

    360  theorem four_case_charge_bridge (p₀ p₁ p₂ p₃ q₀ q₁ q₂ q₃ : Bool)

    371  def allFin : (n : Nat) → (Fin n → Bool) → Bool

    375  theorem allFin_sound {n : Nat} {p : Fin n → Bool} (h : allFin n p = true) :

    387  def checkSymDiag (n : Nat) (D : Fin n → Fin n → Bool) : Bool :=

    390  theorem checkSymDiag_sound {n : Nat} {D : Fin n → Fin n → Bool}

    403  def checkFibre (n : Nat) (r q : Fin n → Nat) : Bool :=

    406  theorem checkFibre_sound {n : Nat} {r q : Fin n → Nat}

    415  def checkReusable (S A : Nat) (m : Machine (Fin S) (Fin A))

    422  theorem checkReusable_sound {S A : Nat} {m : Machine (Fin S) (Fin A)}

    435  theorem reusable_not_of_witness {S A : Nat} {m : Machine (Fin S) (Fin A)}

    448  def checkBoolEq (n : Nat) (f g : Fin n → Bool) : Bool :=

    451  theorem checkBoolEq_sound {n : Nat} {f g : Fin n → Bool}

## 0 · [../fundamental-9d56c052/lean/StandardComplexity.lean](../fundamental-9d56c052/lean/StandardComplexity.lean)

    53  abbrev BitString := List Bool

    57  def polyBound (c k n : Nat) : Nat :=

    60  theorem polyBound_mono {c k m n : Nat} (h : m ≤ n) :

    65  theorem polyBound_zero_left (k n : Nat) : polyBound 0 k n = 0 := by

    71  inductive InSym where

    83  inductive Move where

    94  def Move.apply (pos : Nat) : Move → Nat

    99  theorem Move.apply_le_succ (pos : Nat) (m : Move) : m.apply pos ≤ pos + 1 := by

    103  def readInput (y : BitString) : Nat → InSym

    111  theorem readInput_eq_startMarker_iff (y : BitString) (pos : Nat) :

    126  structure DTM where

    139  structure Config (M : DTM) where

    148  def initConfig (M : DTM) : Config M :=

    157  def isHalted (M : DTM) (x w : BitString) (cfg : Config M) : Bool :=

    162  def step (M : DTM) (x w : BitString) (cfg : Config M) : Config M :=

    179  def runFrom (M : DTM) (x w : BitString) : Nat → Config M → Config M

    184  def runSteps (M : DTM) (x w : BitString) (steps : Nat) : Config M :=

    187  theorem runFrom_add (M : DTM) (x w : BitString) (a b : Nat) (cfg : Config M) :

    196  theorem step_of_isHalted {M : DTM} {x w : BitString} {cfg : Config M}

    205  theorem runFrom_of_isHalted {M : DTM} {x w : BitString} {cfg : Config M}

    212  theorem halted_mono {M : DTM} {x w : BitString} {t₁ t₂ : Nat} (hle : t₁ ≤ t₂)

    223  def acceptsAt (M : DTM) (x w : BitString) (steps : Nat) : Bool :=

    228  def decidesInTime (M : DTM) (t : Nat → Nat) (L : Question BitString) : Prop :=

    234  def decidesInSpace (M : DTM) (s : Nat → Nat) (L : Question BitString) : Prop :=

    241  theorem decidesInTime_mono {M : DTM} {t₁ t₂ : Nat → Nat} {L : Question BitString}

    248  private theorem foldl_max_le {α : Type} (xs : List α) (f : α → Nat) (init bound : Nat)

    260  private theorem runFrom_pos_bound (M : DTM) (x w : BitString) :

    309  theorem runSteps_maxWorkPos_le (M : DTM) (x w : BitString) (steps : Nat) :

    324  def DTIME (t : Nat → Nat) : Set (Question BitString) :=

    328  def NTIME (t : Nat → Nat) : Set (Question BitString) :=

    338  def DSPACE (s : Nat → Nat) : Set (Question BitString) :=

    342  def ClassL : Set (Question BitString) :=

    346  def ClassP : Set (Question BitString) :=

    353  def ClassNP : Set (Question BitString) :=

    365  def ClassCoNP : Set (Question BitString) :=

    369  def ClassPSPACE : Set (Question BitString) :=

    373  def ClassEXP : Set (Question BitString) :=

    378  def ClassBPP : Set (Question BitString) :=

    393  def SharpP : Set (BitString → Nat) :=

    408  def ClassPpoly : Set (Question BitString) :=

    418  theorem DTIME_subset_DSPACE (t : Nat → Nat) : DTIME t ⊆ DSPACE t := by

    425  theorem ClassP_subset_ClassPSPACE : ClassP ⊆ ClassPSPACE := by

    431  theorem ClassP_subset_ClassPpoly : ClassP ⊆ ClassPpoly := by

    438  theorem ClassP_subset_ClassNP : ClassP ⊆ ClassNP := by

    460  def complDTM (M : DTM) : DTM :=

    463  private theorem complDTM_runFrom (M : DTM) (x w : BitString) :

    488  theorem compl_mem_ClassP {L : Question BitString} (hL : L ∈ ClassP) :

    505  theorem ClassP_subset_ClassCoNP : ClassP ⊆ ClassCoNP := by

    510  def constDTM (b : Bool) : DTM :=

    517  theorem const_mem_ClassP (b : Bool) : (fun (_ : BitString) => b) ∈ ClassP := by

    525  inductive CombPhase (S₁ S₂ : Nat) where

    532  abbrev combNumStates (S₁ S₂ : Nat) : Nat :=

    535  private def encodePhase {S₁ S₂ : Nat} : CombPhase (S₁ + 1) (S₂ + 1) →

    545  private def decodePhase {S₁ S₂ : Nat}

    563  private theorem decode_encodePhase {S₁ S₂ : Nat} (p : CombPhase (S₁ + 1) (S₂ + 1)) :

    621  private def castTo1 (M₁ M₂ : DTM) (s : Fin (max M₁.workSyms M₂.workSyms + 1)) :

    625  private def castFrom1 (M₁ M₂ : DTM) (s : Fin (M₁.workSyms + 1)) :

    629  private def castTo2 (M₁ M₂ : DTM) (s : Fin (max M₁.workSyms M₂.workSyms + 1)) :

    633  private def castFrom2 (M₁ M₂ : DTM) (s : Fin (M₂.workSyms + 1)) :

    637  private theorem castTo1_castFrom1 (M₁ M₂ : DTM) (s : Fin (M₁.workSyms + 1)) :

    642  private theorem castTo2_castFrom2 (M₁ M₂ : DTM) (s : Fin (M₂.workSyms + 1)) :

    647  private def combineAccept (M₁ M₂ : DTM) (st : Fin (combNumStates M₁.numStates M₂.numStates + 1)) :

    653  private def combineTrans (op : Bool → Bool → Bool) (M₁ M₂ : DTM)

    703  abbrev combineDTM (op : Bool → Bool → Bool) (M₁ M₂ : DTM) : DTM :=

    710  private theorem combineDTM_trans (op : Bool → Bool → Bool) (M₁ M₂ : DTM) :

    713  private theorem combineDTM_isAccept (op : Bool → Bool → Bool) (M₁ M₂ : DTM) :

    716  private theorem combine_phase1 (op : Bool → Bool → Bool) (M₁ M₂ : DTM) (x w : BitString) :

    833  private theorem combine_rewind (op : Bool → Bool → Bool) (M₁ M₂ : DTM) (x w : BitString) (b₁ : Bool) :

    948  private theorem combine_phase2 (op : Bool → Bool → Bool) (M₁ M₂ : DTM) (x w : BitString) (b₁ : Bool) :

    1051  private theorem exists_first_halt (M : DTM) (x w : BitString) (T : Nat)

    1074  theorem combineDTM_decides (op : Bool → Bool → Bool) {M₁ M₂ : DTM}

    1223  theorem binary_closed_ClassP (op : Bool → Bool → Bool)

    1250  theorem other_mem_ClassP {L₁ L₂ : Question BitString} (h₁ : L₁ ∈ ClassP) (h₂ : L₂ ∈ ClassP) :

    1254  theorem change_mem_ClassP {L₁ L₂ : Question BitString} (h₁ : L₁ ∈ ClassP) (h₂ : L₂ ∈ ClassP) :

    1260  theorem derives_closed_ClassP (b : Question BitString) (h : LogicOfSigns.Derives ClassP b) :

    1278  def InFP (f : BitString → BitString) : Prop :=

    1283  def KarpReduces (L₁ L₂ : Question BitString) : Prop :=

    1286  theorem karp_refl (L : Question BitString) : KarpReduces L L :=

    1289  theorem karp_trans {L₁ L₂ L₃ : Question BitString}

    1323  theorem karp_closed_ClassP {L₁ L₂ : Question BitString}

    1331  def NPHard (L : Question BitString) : Prop :=

    1334  def NPComplete (L : Question BitString) : Prop :=

    1339  theorem np_complete_in_P_iff_P_eq_NP {L₀ : Question BitString} (hNPC : NPComplete L₀) :

    1384  theorem countable_ClassP : Countable ↥ClassP := by

    1406  theorem exists_exhausting_P_panel :

    1415  theorem ClassP_eq_double_annihilator :

    1427  theorem ClassP_eq_ClassNP_iff_annihilators_eq :

    1436  theorem ClassP_ne_ClassNP_iff_orthogonal_sequence :

    1456  theorem ClassP_eq_ClassNP_iff_panel_entropy_zero

    1465  def NonuniformZeroGate : Set (Question BitString) :=

    1468  theorem NonuniformZeroGate_subset_ClassPpoly : NonuniformZeroGate ⊆ ClassPpoly := by

    1492  theorem nonuniform_zero_gate_not_exhaustible :

    1518  theorem ClassPpoly_not_exhaustible :

    1539  def evenOnes (x : BitString) : Bool :=

    1543  def parityDTM : DTM where

    1562  private def parityState (odd : Bool) : Fin 3 :=

    1565  private theorem parityDTM_scan (x : BitString) :

    1603  theorem parityDTM_decides_evenOnes :

    1629  theorem evenOnes_in_ClassP : evenOnes ∈ ClassP :=

    1632  theorem evenOnes_replicate_two_mul (n : Nat) (b : Bool) :

    1649  def padEvenPairs (pref : List (BitString × BitString)) (n : Nat) : BitString × BitString :=

    1658  theorem evenOnes_orth_padEvenPairs (pref : List (BitString × BitString)) (N0 : Nat)

## 0 · [../fundamental-9d56c052/lean/UnifiedDots.lean](../fundamental-9d56c052/lean/UnifiedDots.lean)

    51  def tlFixPoly {α : Type} [Lean.Grind.CommRing α] (A : TL α) (w : ExteriorField.Port α) : α :=

    55  theorem el_fixPoly_eq_neg_two_form {α : Type} [Lean.Grind.CommRing α]

    63  theorem comm_el_fixPoly_eq_neg_two_cross {α : Type} [Lean.Grind.CommRing α]

    70  def tlSq {α : Type} [Lean.Grind.CommRing α] (A : TL α) : α :=

    74  theorem tlSq_el {α : Type} [Lean.Grind.CommRing α] (E : Excitation α) :

    80  theorem tl_comm_sq_identity {α : Type} [Lean.Grind.CommRing α] (X Y : TL α) :

    92  theorem commring_witness_shared_port_discriminant {α : Type} [Lean.Grind.CommRing α]

    107  theorem comm_sq_identity (X Y : Traceless) :

    115  theorem witness_comm_sq_eq_tr_sq (C N : Traceless) (hN : N.sq = 0) :

    127  theorem witness_shared_port_boundary_iff (A B C : Traceless) (hA : Exterior A)

    147  theorem trMul_nilpotent_eq_fixPoly (C : Traceless) (s k1 k2 : Rat) :

    160  theorem witness_boundary_iff_port_attached (C N : Traceless)

    194  def tlAdd (X Y : Traceless) : Traceless := ⟨X.a + Y.a, X.b + Y.b, X.c + Y.c⟩

    197  theorem borel_linear_preserves_port (X Y : Traceless) (α β u w : Rat)

    210  theorem borel_comm_preserves_port (X Y : Traceless) (u w : Rat)

    222  theorem quadratic_port_compilation {α : Type} [Lean.Grind.CommRing α]

    234  theorem exterior_cell_wire_iff {Θ : Type} (p : Pt Rat Θ) :

    247  def endExchangeAdmissible (a b c d : Rat) : Bool → Bool → Prop

    257  theorem four_mark_rewiring_failure_iff_and (a b c d : Rat)

    267  def Covers {X Y Z : Type} (r : X → Y) (q : X → Z) : Prop :=

    271  theorem covers_iff_recovery {X Y Z : Type} (r : X → Y) (q : X → Z) :

    276  def futureView {H Act Out : Type} (step : H → Act → H) (view : H → Out) (h : H) :

    288  theorem zero_record_reversible_iff {H Act Code Out : Type}

    320  theorem cell_two_distinct_ends_iff {Θ : Type} (p : Pt Rat Θ) :

    330  theorem excitation_strict_line_iff (E : Excitation Rat) :

    350  theorem state_exists_iff_active_two_ends (A : Traceless) (l₁ l₂ u w u' w' : Rat)

## 657 · [../observatory-20261219/reconstruction/derivations/convergence/Access.lean](../observatory-20261219/reconstruction/derivations/convergence/Access.lean)

    9  theorem lost_pairing (S : WordSubspace d) (A H : Mat ι) :

    16  theorem hidden_zero (S : WordSubspace d) (A H : Mat ι) (h : H ∈ wordAlgebra F S) :

    20  theorem refinement {S T : WordSubspace d} (hST : S ≤ T) (A H : Mat ι) :

    34  theorem response {S : WordSubspace d} (H X : Mat ι) (hx : X ∈ wordAlgebra F S) :

    44  theorem closed_iff {S : WordSubspace d} (H X : Mat ι) (hx : X ∈ wordAlgebra F S) :

    56  noncomputable def rho (x y z : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=

    58  noncomputable def U : Matrix (Fin 2) (Fin 2) ℂ :=

    61  theorem turn (x y z : ℝ) : U * rho x y z * Uᴴ = rho x (-z) y := by

    67  theorem budget (x y z : ℝ) :

    75  theorem local_floor (x y a b c r : ℝ) (hn : a^2+b^2+c^2=1)

    81  theorem local_attain (x y r : ℝ) (hr : r^2=x^2+y^2) (hp : 0 < r) :

## 968 · [../axiom-return-1220/Probe.lean](../axiom-return-1220/Probe.lean)

    7  abbrev Row := Bool × Bool

    8  def swap (p : Row) : Row := (p.2,p.1)

    9  def opp (p : Row) : Row := (!p.1,!p.2)

    10  def compareInput (p : Row) : Row := (p.1 != false,p.2 != true)

    11  def coord (p : Row) : ℤ × ℤ := (if p.1 then -1 else 1, if p.2 then -1 else 1)

    12  theorem raw (p : Row) :

    16  theorem canonical (n : Name) :

    22  theorem signed (p : Row) :

    26  def parityR (p : Row) : Bool := p.1 != p.2

    27  theorem lost : ¬ (∃ f : {y // ∃ p, parityR p = y} → Row,

    32  theorem repair (p : Row) : (p.1, p.1 != parityR p) = p := by obtain ⟨u,v⟩ := p; cases u <;> cases v <;> decide

    33  def small (p : ℤ × ℤ) : Prop :=

    35  def sq (p : ℤ × ℤ) (i j k : Bool) : ℤ × ℤ :=

    38  theorem two (p : ℤ × ℤ) (h : small p) (i j k : Bool) :

    44  theorem shear (a b : ℤ) :

    48  theorem jump : ¬ small ((1,0) + sq (1,0) true false false +

    50  theorem descent (a b : ℤ) (hb : 0 < b) (hab : b < a) :

    52  theorem square (x z a b : ℚ) :

    55  theorem gap (t x z : ℚ) :

    57  theorem form_test (t x z a b : ℚ) :

    75  theorem allPairs (P : ℤ → ℤ → Prop)

    116  def X (p : ℤ × ℤ) := (p.2,p.1)

    117  def Z (p : ℤ × ℤ) := (p.1,-p.2)

    118  def repeatFirst (p : ℤ × ℤ) := (p.1,p.1)

    119  def H (p : ℤ × ℤ) := X p + Z p

    120  def C (p : ℤ × ℤ) := p + repeatFirst p

    121  theorem binaryShear (a b : ℤ) :

    124  def equalMagnitude (p : ℤ × ℤ) : Prop := p.1=p.2 ∨ p.1= -p.2

    125  theorem unaryRival (p : ℤ × ℤ) (h : equalMagnitude p) :

    129  theorem binaryBoundary (a b : ℤ) :

    134  theorem unitShear (a b : ℤ) : C (H (X (a,b))) = (2*(a+b),2*b) := by

    136  def U (p : ℤ × ℤ) := C (H (X p))

    137  def V (p : ℤ × ℤ) := X (U (X p))

    138  theorem dyadic (a b : ℤ) : Z (V (Z (H (Z (U (Z (a,b))))))) = (4*a,-8*b) := by

    142  theorem products (a b c d : ℤ) :

    150  theorem stateCone (a b c : ℤ) :

    152  theorem pooled (a b c d : ℤ) :

    154  theorem exterior (a b c d u v : ℤ) :

    157  theorem sameSlot (p : Row) :

    165  theorem crossCount (a b c d : ℤ) :

    167  theorem doubleCount (a b : ℤ) :

    169  theorem withoutReplacement (a b : ℤ) :

## 1389 · [../return-rank-1220/Probe.lean](../return-rank-1220/Probe.lean)

    7  abbrev Pop := Bool → Bool → Bool → ℤ

    8  def pairs (p : Pop) :=

    12  def total (p : Pop) (g : Bool → Bool → Bool → ℚ) : ℚ :=

    18  theorem invisible : pairs par = pairs (fun _ _ _ => 0) := by

    23  theorem exactGap (p q : Pop) (h : pairs p = pairs q) (g : Bool → Bool → Bool → ℚ) :

    51  def Decodes (g : Bool → Bool → Bool → ℚ) : Prop :=

    54  theorem criterion (g : Bool → Bool → Bool → ℚ) : Decodes g ↔ total par g = 0 := by

    65  def gate (f : ℤ → ℚ) (a b c : ℤ) (i j k : Bool) : ℚ :=

    67  theorem stencil (f : ℤ → ℚ) (a b c : ℤ) :

    73  theorem forceSquare (f : ℤ → ℚ) (z : f 0 = 0) (ev : ∀ n, f (-n) = f n)

    99  theorem sufficient (w : ℚ) (a b c : ℤ) :

    105  theorem planarFork (f : ℤ → ℚ) (h0 : f 0 = 0) (h1 : f 1 = 1)

    114  theorem missingAxis (n : ℤ) : (n+1)^2+(n-1)^2=2*n^2+2 := by ring

    115  theorem noTriple (n : ℤ) :

    117  theorem threeProbe (x y z : ℤ) :

    133  def defect (f : A → ℚ) (a b c : A) : ℚ :=

    135  def B (f : A → ℚ) (a b : A) := (f (a+b)-f a-f b)/2

    136  theorem exactPolar (f : A → ℚ) (z : f 0 = 0) (a b c : A) :

    141  theorem polarIff (f : A → ℚ) (z : f 0 = 0) :

    151  theorem symmetric (f : A → ℚ) (a b : A) : B f a b = B f b a := by

    155  theorem forcedDiagonal (f : A → ℚ) (z : f 0 = 0) (even : ∀ a, f (-a) = f a)

    162  theorem binaryImpossible (f : A → ℚ) (z : f 0 = 0)

    177  abbrev W := List Bool

    178  def delta (f : W → ℤ) (a b : W) := f (a++b) - f a - f b

    179  def short (f : W → ℤ) : Prop := ∀ a b c : W,

    181  def s (x : Bool) : ℤ := if x then -1 else 1

    182  def net : W → ℤ

    187  theorem split (h : short f) (a b c : W) :

    194  theorem localForce (h : short f) (pos : ∀ w, 0 ≤ f w)

    219  theorem whole (h : short f) (pos : ∀ w, 0 ≤ f w)

    245  theorem netAppend (v w : W) : net (v++w)=net v+net w := by

    249  theorem inhabit : short (fun w => (net w)^2) := by

    253  theorem future (v w : W) :

    272  theorem zeroRoot (f : W → ℤ) (h : short f) (pos : ∀ w, 0 ≤ f w)

    279  theorem fromOneReturn (f : W → ℤ) (h : short f) (pos : ∀ w, 0 ≤ f w)

    284  theorem invisibleTriple (f : W → ℤ) (h : short f) (a b c : W) :

## 1451 · [../return-rank-1220/Probe.lean](../return-rank-1220/Probe.lean)

    7  abbrev Pop := Bool → Bool → Bool → ℤ

    8  def pairs (p : Pop) :=

    12  def total (p : Pop) (g : Bool → Bool → Bool → ℚ) : ℚ :=

    18  theorem invisible : pairs par = pairs (fun _ _ _ => 0) := by

    23  theorem exactGap (p q : Pop) (h : pairs p = pairs q) (g : Bool → Bool → Bool → ℚ) :

    51  def Decodes (g : Bool → Bool → Bool → ℚ) : Prop :=

    54  theorem criterion (g : Bool → Bool → Bool → ℚ) : Decodes g ↔ total par g = 0 := by

    65  def gate (f : ℤ → ℚ) (a b c : ℤ) (i j k : Bool) : ℚ :=

    67  theorem stencil (f : ℤ → ℚ) (a b c : ℤ) :

    73  theorem forceSquare (f : ℤ → ℚ) (z : f 0 = 0) (ev : ∀ n, f (-n) = f n)

    99  theorem sufficient (w : ℚ) (a b c : ℤ) :

    105  theorem planarFork (f : ℤ → ℚ) (h0 : f 0 = 0) (h1 : f 1 = 1)

    114  theorem missingAxis (n : ℤ) : (n+1)^2+(n-1)^2=2*n^2+2 := by ring

    115  theorem noTriple (n : ℤ) :

    117  theorem threeProbe (x y z : ℤ) :

    133  def defect (f : A → ℚ) (a b c : A) : ℚ :=

    135  def B (f : A → ℚ) (a b : A) := (f (a+b)-f a-f b)/2

    136  theorem exactPolar (f : A → ℚ) (z : f 0 = 0) (a b c : A) :

    141  theorem polarIff (f : A → ℚ) (z : f 0 = 0) :

    151  theorem symmetric (f : A → ℚ) (a b : A) : B f a b = B f b a := by

    155  theorem forcedDiagonal (f : A → ℚ) (z : f 0 = 0) (even : ∀ a, f (-a) = f a)

    162  theorem binaryImpossible (f : A → ℚ) (z : f 0 = 0)

    177  abbrev W := List Bool

    178  def delta (f : W → ℤ) (a b : W) := f (a++b) - f a - f b

    179  def short (f : W → ℤ) : Prop := ∀ a b c : W,

    181  def s (x : Bool) : ℤ := if x then -1 else 1

    182  def net : W → ℤ

    187  theorem split (h : short f) (a b c : W) :

    194  theorem localForce (h : short f) (pos : ∀ w, 0 ≤ f w)

    219  theorem whole (h : short f) (pos : ∀ w, 0 ≤ f w)

    245  theorem netAppend (v w : W) : net (v++w)=net v+net w := by

    249  theorem inhabit : short (fun w => (net w)^2) := by

    253  theorem future (v w : W) :

    272  theorem zeroRoot (f : W → ℤ) (h : short f) (pos : ∀ w, 0 ≤ f w)

    279  theorem fromOneReturn (f : W → ℤ) (h : short f) (pos : ∀ w, 0 ≤ f w)

    284  theorem invisibleTriple (f : W → ℤ) (h : short f) (a b c : W) :

## 1800 · [../condition-audit-1220/Probe.lean](../condition-audit-1220/Probe.lean)

    10  def d (f : G → ℤ) (a x : G) := f (x*a) - f x

    11  def One (f : G → ℤ) := ∀ a x y, d f a x = d f a y

    12  def Two (f : G → ℤ) := ∀ a, One (d f a)

    13  def Three (f : G → ℤ) := ∀ a, Two (d f a)

    14  def gap (f : G → ℤ) (a b x : G) := f (x*a*b) - f (x*b*a)

    15  theorem linear_swap {f : G → ℤ} (h : One f) (a b x : G) :

    22  theorem flat {f : G → ℤ} (h : Two f) (a b x y : G) :

    30  theorem late {f : G → ℤ} (h : Two f) (a b x z : G) :

    37  theorem move {f : G → ℤ} (h : Two f) (a b x : G) :

    44  theorem signed_transfer {I : Type} (f : I → G → ℤ) (h : ∀ i, Two (f i))

    59  theorem delta_swap {f : G → ℤ} (h : Three f) (a b : G) :

    67  theorem step {f : G → ℤ} (h : Three f) (a b x : G) :

    92  theorem lowerBound {f : G → ℤ} (pos : ∀ g, 0 ≤ f g) (k : G)

    107  theorem nonnegBlind {f : G → ℤ} (h : Three f) (pos : ∀ g, 0 ≤ f g) (a b x : G) :

    115  theorem nonnegSwap {f : G → ℤ} (h : Three f) (pos : ∀ g, 0 ≤ f g) (a b : G) :

    122  theorem signedC : Two (fun g : Form => g.c) := by

    127  theorem hiddenC : ¬ Three (fun g : Form => g.c^2) := by

    131  theorem fourthC (a b c : Form) : One (d (d (d (fun g : Form => g.c^2) a) b) c) := by

    151  def skew (f : G → ℤ) (x y : G) := f (x*y) - f (y*x)

    152  def tilt (f : G → ℤ) (x : G) := f x - f x⁻¹

    153  theorem threeTerm {f : G → ℤ} (h : Two f) (x y z : G) :

    158  theorem bil {f : G → ℤ} (h : Two f) (x y z : G) :

    163  theorem bil' {f : G → ℤ} (h : Two f) (x y z : G) :

    168  theorem tiltMul {f : G → ℤ} (h : Two f) (x y : G) :

    178  structure Rep (f : G → ℤ) (p q g : G) (r : Form) : Prop where

    184  theorem Rep.product (h : Two f) (a : Rep f p q g r) (b : Rep f p q j s) :

    203  theorem Rep.reverse (h : Two f) (a : Rep f p q g r) : Rep f p q g⁻¹ r⁻¹ := by

    213  theorem Rep.unique (k : skew f p q ≠ 0) (a : Rep f p q g r) (b : Rep f p q g s) :

    228  def Spans {T : Type} [Group T] (x y : T) := ∀ P : T → Prop,

    231  theorem forceQuotient (h : Two f) (k : skew f p q ≠ 0) (span : Spans p q) :

    254  theorem bridge (p q : G) (h : Spans p q) :

    269  theorem threeRead (x y : Form) :

    276  theorem rightOnly (x y : Form) :

## 3893 · [../observatory-20261219/reconstruction/derivations/convergence/Access.lean](../observatory-20261219/reconstruction/derivations/convergence/Access.lean)

    9  theorem lost_pairing (S : WordSubspace d) (A H : Mat ι) :

    16  theorem hidden_zero (S : WordSubspace d) (A H : Mat ι) (h : H ∈ wordAlgebra F S) :

    20  theorem refinement {S T : WordSubspace d} (hST : S ≤ T) (A H : Mat ι) :

    34  theorem response {S : WordSubspace d} (H X : Mat ι) (hx : X ∈ wordAlgebra F S) :

    44  theorem closed_iff {S : WordSubspace d} (H X : Mat ι) (hx : X ∈ wordAlgebra F S) :

    56  noncomputable def rho (x y z : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=

    58  noncomputable def U : Matrix (Fin 2) (Fin 2) ℂ :=

    61  theorem turn (x y z : ℝ) : U * rho x y z * Uᴴ = rho x (-z) y := by

    67  theorem budget (x y z : ℝ) :

    75  theorem local_floor (x y a b c r : ℝ) (hn : a^2+b^2+c^2=1)

    81  theorem local_attain (x y r : ℝ) (hr : r^2=x^2+y^2) (hp : 0 < r) :

## 4251 · [../contact-29199/Probe.lean](../contact-29199/Probe.lean)

    7  theorem kill (u v : I → ℚ)

    22  theorem decoder (read : X → R) (law : X → I → I → ℚ) (v : I → ℚ)

    53  theorem one_copy (p m b : ℚ) (avg : p + m = 2*b) :

    58  theorem trigger (x y : ℚ) (lo : -1 ≤ x*y) (hi : x*y ≤ 1) :

    61  theorem excess (x : ℚ) : (1+x*x)/2 > 1/2 ↔ x ≠ 0 := by

## 5147 · [../pairing-29199/Probe.lean](../pairing-29199/Probe.lean)

    5  inductive Path (s : X → X → Prop) : X → X → Prop where

    9  def EndAt (s : X → X → Prop) (a b : X) := Path s a b ∧ ∀ c, ¬s b c

    11  theorem unique (s : X → X → Prop) (h : X → Nat)

    39  theorem recover (s : X → X → Prop) (read : X → Y) (nf : X → X)

## 5363 · [../entropy-29199/Probe.lean](../entropy-29199/Probe.lean)

    9  def dot (w x y : I → ℚ) := ∑ i, w i * x i * y i

    11  theorem split (w x r : I → ℚ) (perp : dot w x r = 0) :

    22  theorem pooled (w x y : I → ℚ) :

    32  theorem recover {X Y Z : Type} (read : X → Y) (post : X → Z) (law : X → I → ℚ)

## 5604 · [../angular-29199/Probe.lean](../angular-29199/Probe.lean)

    7  def a : Port ℚ := ⟨1,0⟩

    8  def b : Port ℚ := ⟨0,1⟩

    9  def c : Port ℚ := ⟨1,1⟩

    11  theorem turn (x y : ℚ) : triangleHol a b c ⟨x,y⟩ = ⟨-y,x⟩ := by

    14  theorem twice (v : Port ℚ) : triangleHol a b c (triangleHol a b c v) = negP v :=

    18  theorem pairCriterion (now later : S → T) :

    25  theorem residual (u v x y : ℚ) :

## 5821 · [../common-29199/Probe.lean](../common-29199/Probe.lean)

    10  theorem positive_does_not_force_change :

    14  theorem occupiedMax (x y k : ℕ) : k < max x y ↔ k < x ∨ k < y := by omega

    16  theorem joinForced (f : ℕ → ℕ → ℕ) (idle : ∀ x, f x 0 = x)

    31  theorem shell (n : ℕ) : (n+1)^2 = n^2 + (2*n+1) := by ring

    33  theorem defect (i a b : ℚ) (h : 2*i+1 ≠ 0) :

    40  theorem block {X Y : Type} [AddCommGroup X] [AddCommGroup Y]

    45  theorem cross {X : Type} [AddCommGroup X] (P T : X →+ X)

    51  theorem turn (x y : ℚ) :

## 6046 · [../remainder-29199/Probe.lean](../remainder-29199/Probe.lean)

    6  theorem forced (f : L → L → L) (left : ∀ a b, a ≤ f a b)

    13  theorem safe {x z : L} (h : x < z) :

    32  theorem cancel_iff : IsModularLattice L ↔

    50  theorem decode {Z : Type} (f : L × L → Z)

    66  theorem contexts {x z w : L} (h : x ≤ w) (h' : x ≤ z) :

    77  def Elementary (x z : L) := x < z ∧ ∀ t, x ≤ t → t ≤ z → t = x ∨ t = z

    80  theorem descend {Z : Type} (g : L → Z) (y : L)

    102  theorem complete {Z : Type} (f : L × L → Z)

    119  theorem positivity_sum (A B : Type) :

    127  theorem positivity_product (A B : Type) :

    136  theorem union_read (a b t : L) :

    141  theorem no_further (L : Type) [Nonempty L] [Subsingleton L] :

## 6297 · [../joint-29199/Probe.lean](../joint-29199/Probe.lean)

    4  def ever : List Bool → Bool

    7  def net : List Bool → Bool

    11  theorem two_laws (op : Bool → Bool → Bool)

    21  theorem only_two (f : List Bool → Bool) (op : Bool → Bool → Bool)

    41  def joint (s : List Bool) := (ever s,net s)

    42  theorem complete (f : List Bool → Bool) (op : Bool → Bool → Bool)

    52  theorem replacement (a b c : Bool) :

    56  theorem triangle_or (a b c : Bool)

    62  theorem triangle_xor (a b c : Bool)

    66  theorem no_bit (d : Bool → Bool × Bool) (f : List Bool → Bool) :

## 6475 · [../identity-29199/Probe.lean](../identity-29199/Probe.lean)

    6  def Space (add : X → X → X) (s : Set X) :=

    8  theorem inOne (add : X → X → X)

    27  theorem side (add : X → X → X) (r : ∀ a b, add (add a b) b = a)

    45  theorem noOrientation {Z : Type} (f : X × X → Z)

    51  def Split (f : X → Bool) := ∃ a b, f a ≠ f b

    52  def Tiny (f : X → Bool) := ∃ a, ∀ x, f x = f a → x = a

    53  def Cross (f g : X → Bool) := ∀ a b, ∃ x, f x = a ∧ g x = b

    54  theorem recognize (f : X → Bool) (h : Split f) :

    89  theorem bool_instance : Space Bool.xor Set.univ ∧

## 6697 · [../recur-29199/Probe.lean](../recur-29199/Probe.lean)

    5  def share (f : T → Set X) (i j : T) := ∃ x, x ∈ f i ∧ x ∈ f j

    6  def star (f : T → Set X) (x : X) := {i | x ∈ f i}

    7  def completeThird (N A B : Set T) (i : T) := {j | j = i ∨ (j ∈ N ∧ j ∉ A ∧ j ∉ B)}

    9  theorem third (f : T → Set X)

    30  theorem recur (f : T → Set X)

    40  theorem collision {Y : Type} (r : X → Y) {a b : X} (e : r a = r b) (h : a ≠ b) :

    45  theorem anchor (hit : X → T → Prop) (R : Set T)

## 7129 · [../generate-29199/Probe.lean](../generate-29199/Probe.lean)

    6  inductive Walk (R : X → X → Prop) : X → X → Prop

    10  def J (P Q : X → X → Prop) := Walk (fun x y => P x y ∨ Q x y)

    12  def S (P Q : X → X → Prop) (x y : X) :=

    15  def Safe (z : X) (E P : X → X → Prop) :=

    18  theorem preserveJoin {z : X} {E P Q : X → X → Prop} (e : Equivalence E)

    31  theorem preserveSplit {z : X} {E P Q : X → X → Prop} (e : Equivalence E)

    47  theorem cannotRefine (P Q : X → X → Prop) (x y : X) (h : P x y) :

    50  theorem blind {Y : Type} (r : X → Y) (target : X → Bool)