import Init
/-!
The hypotheses here are ordinary words of supplied operations. A mask records
one *constant* cross sign for each inverted pair. A mixed 2×2 comparison
matrix does not give such a sign and is outside this compiler.
-/
namespace Blueprint21
set_option autoImplicit false

local instance : Std.Commutative Bool.xor := ⟨Bool.xor_comm⟩
local instance : Std.Associative Bool.xor := ⟨Bool.xor_assoc⟩

variable {I : Type}
abbrev Bits (I : Type) := I → Bool
abbrev Packet (I : Type) := Bits I × Bool
abbrev Mask (I : Type) := List (I × I)
def add (x y : Bits I) : Bits I := fun i => x i ^^ y i
def off : Bits I := fun _ => false
@[simp] theorem leftOff (a : Bits I) : add off a = a := by funext i; simp [off,add]
@[simp] theorem rightOff (a : Bits I) : add a off = a := by funext i; simp [off,add]
@[simp] theorem twiceOff (a : Bits I) : add a a = off := by funext i; simp [off,add]
def empty : Packet I := (off, false)

-- Enter (i,j) once when i > j and the four cross comparisons are all one.
-- Bilinearity holds for arbitrary finite lists, including cancellations.
def cross : Mask I → Bits I → Bits I → Bool
  | [], _, _ => false
  | (i,j)::es, x, y => (x i && y j) ^^ cross es x y

theorem left (es : Mask I) (x y z : Bits I) :
    cross es (add x y) z = (cross es x z ^^ cross es y z) := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    cases e
    simp only [cross, add, Bool.and_xor_distrib_right] at *
    rw [ih]
    ac_rfl

theorem right (es : Mask I) (x y z : Bits I) :
    cross es x (add y z) = (cross es x y ^^ cross es x z) := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    cases e
    simp only [cross, add, Bool.and_xor_distrib_left] at *
    rw [ih]
    ac_rfl

@[simp] theorem zeros (es : Mask I) (x : Bits I) :
    cross es off x = false ∧ cross es x off = false := by
  induction es with
  | nil => exact ⟨rfl,rfl⟩
  | cons e es ih =>
    cases e
    simp only [cross, ih.1, ih.2]
    simp [off]

def mul (es : Mask I) (a b : Packet I) : Packet I :=
  (add a.1 b.1, a.2 ^^ b.2 ^^ cross es a.1 b.1)
def inv (es : Mask I) (a : Packet I) : Packet I :=
  (a.1, a.2 ^^ cross es a.1 a.1)

theorem associative (es : Mask I) (a b c : Packet I) :
    mul es (mul es a b) c = mul es a (mul es b c) := by
  apply Prod.ext
  · funext i
    simp [mul,add]
  · simp only [mul,left,right]
    ac_rfl

@[simp] theorem emptyLeft (es : Mask I) (a : Packet I) : mul es empty a = a := by
  simp [mul,empty]

@[simp] theorem emptyRight (es : Mask I) (a : Packet I) : mul es a empty = a := by
  simp [mul,empty]

theorem undo (es : Mask I) (a : Packet I) :
    mul es a (inv es a) = empty ∧ mul es (inv es a) a = empty := by
  have cancel (p q : Bool) : (p ^^ (p ^^ q) ^^ q) = false ∧
      (p ^^ q ^^ p ^^ q) = false := by cases p <;> cases q <;> decide
  simp only [mul,inv,twiceOff,empty,(cancel _ _).1,(cancel _ _).2,
    and_self]

variable [DecidableEq I]
def unitAt (i : I) : Bits I := fun j => decide (i = j)
def leaf (σ : Bits I) (i : I) : Packet I := (unitAt i, σ i)

def run (es : Mask I) (σ : Bits I) : List I → Packet I
  | [] => empty
  | i::w => mul es (leaf σ i) (run es σ w)

theorem compile (es : Mask I) (σ : Bits I) (w v : List I) :
    run es σ (w ++ v) = mul es (run es σ w) (run es σ v) := by
  induction w with
  | nil => simp [run]
  | cons i w ih => simp [run,ih,associative]

-- The independent definition counts literal inversions of the presented word.
-- It has no packet state.
def hits (f : Bits I) : List I → Bool
  | [] => false
  | i::w => f i ^^ hits f w

def oddAt (w : List I) : Bits I := fun i => hits (unitAt i) w
def inversions (es : Mask I) : List I → Bool
  | [] => false
  | i::w => hits (fun j => cross es (unitAt i) (unitAt j)) w ^^ inversions es w

theorem oddCons (i : I) (w : List I) : oddAt (i::w) = add (unitAt i) (oddAt w) := by
  funext j
  simp [oddAt,add,unitAt,hits,eq_comm]

theorem expand (es : Mask I) (x : Bits I) (w : List I) :
    cross es x (oddAt w) = hits (fun j => cross es x (unitAt j)) w := by
  induction w with
  | nil => exact (zeros es x).2
  | cons i w ih => rw [oddCons,right,ih,hits]

theorem normal (es : Mask I) (σ : Bits I) (w : List I) :
    run es σ w = (oddAt w, hits σ w ^^ inversions es w) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    simp only [run,mul,leaf,ih,hits,inversions,oddCons,expand]
    refine Prod.ext rfl ?_
    simp only
    ac_rfl

theorem noDiagonal (es : Mask I) (h : ∀ e ∈ es, e.1 ≠ e.2) (i : I) :
    cross es (unitAt i) (unitAt i) = false := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    rcases e with ⟨j,k⟩
    rw [List.forall_mem_cons] at h
    rw [cross,ih h.2]
    by_cases hij : i = j
    · have hik : i ≠ k := hij ▸ h.1
      simp [unitAt,hik]
    · simp [unitAt,hij]

theorem reverseUndo (es : Mask I) (h : ∀ e ∈ es, e.1 ≠ e.2) (σ : Bits I) (w : List I) :
    run es σ (w ++ w.reverse) = empty := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [List.reverse_cons,List.cons_append,← List.append_assoc,run,compile,ih,emptyLeft]
    simp [run,mul,leaf,empty,noDiagonal es h]


-- Unknown sign gauges are attached to roles for their actual lifetime.
-- A role can be e.g. the pair (contact, epoch), or a separate root.
omit [DecidableEq I] in
theorem hitsLinear (w : List I) (σ τ : Bits I) :
    hits (add σ τ) w = (hits σ w ^^ hits τ w) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    simp only [hits, ih]
    unfold add
    ac_rfl

omit [DecidableEq I] in
theorem hitsZero (w : List I) (σ : Bits I) (h : ∀ i ∈ w, σ i = false) :
    hits σ w = false := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [List.forall_mem_cons] at h
    rw [hits,h.1,ih h.2]
    rfl

theorem support (w : List I) (hz : oddAt w = off)
    (s : List I) (σ : Bits I) (h : ∀ i ∈ w, σ i = true → i ∈ s) :
    hits σ w = false := by
  induction s generalizing σ with
  | nil =>
    apply hitsZero
    intro i hi
    have hi' := h i hi
    cases hm : σ i with
    | false => rfl
    | true => exact absurd (hi' hm) (List.not_mem_nil)
  | cons a s ih =>
    by_cases yes : σ a = true
    · have hshift : ∀ i ∈ w, add σ (unitAt a) i = true → i ∈ s := by
        intro i hi
        by_cases hia : i = a
        · subst i; simp [unitAt,add,yes]
        · simp only [unitAt,add,decide_eq_false (Ne.symm hia),Bool.xor_false]
          intro v
          exact (List.mem_cons.mp (h i hi v)).resolve_left hia
      have hh := ih _ hshift
      have u : hits (unitAt a) w = false := congrFun hz a
      simpa only [hitsLinear,u,Bool.xor_false] using hh
    · apply ih
      intro i hi v
      exact (List.mem_cons.mp (h i hi v)).resolve_left (by rintro rfl; contradiction)

theorem basisTest (w : List I) :
    (∀ σ : Bits I, hits σ w = false) ↔ oddAt w = off := by
  constructor
  · intro h; exact funext fun i => h (unitAt i)
  · intro h σ; exact support w h w σ fun _ m _ => m

omit [DecidableEq I] in
theorem appended (σ : Bits I) (w v : List I) :
    hits σ (w++v) = (hits σ w ^^ hits σ v) := by
  induction w with
  | nil => simp [hits]
  | cons i w ih => simp [hits,ih]

theorem diffZero (w v : List I) : oddAt (w++v) = off ↔ oddAt w = oddAt v := by
  have xor (a b : Bool) : (a ^^ b) = false ↔ a = b := by cases a <;> cases b <;> decide
  simp only [funext_iff,oddAt,appended,off,xor]

-- Known sign k contains all determined terms, including the crossing
-- correction and commanded polarities. Apply this only after checking
-- equality of ordinary actions. The derivation of k for a fixed resident:
def answer (k : Bool) (σ : Bits I) (w v : List I) : Bool :=
  k ^^ hits σ (w++v)

theorem answerOfPackets (es : Mask I) (σ : Bits I) (w v : List I) :
    ((run es σ w).2 ^^ (run es σ v).2) =
    answer (inversions es w ^^ inversions es v) σ w v := by
  simp only [answer,appended,normal]
  ac_rfl

-- Admissible differences need not contain every signing. This also
-- covers a subspace constrained by calibration comparisons.
omit [DecidableEq I] in
theorem signedLease (A : Bits I → Prop) (k : Bool) (σ : Bits I) (w v : List I) :
    (∀ τ, A τ → answer k (add σ τ) w v = answer k σ w v) ↔
    (∀ τ, A τ → hits τ (w++v) = false) := by
  have eq (x y : Bool) : (x ^^ y) = x ↔ y = false := by cases x <;> cases y <;> decide
  simp only [answer, hitsLinear, Bool.xor_right_inj, eq]

theorem independent (k : Bool) (σ : Bits I) (w v : List I) :
    (∀ τ, answer k (add σ τ) w v = answer k σ w v) ↔ oddAt w = oddAt v := by
  simpa only [true_implies,basisTest,diffZero] using
    signedLease (fun _ => True) k σ w v

theorem balanced (k : Bool) (σ : Bits I) (a b : I) :
    ∀ τ, answer k (add σ τ) [a,b] [b,a] = answer k σ [a,b] [b,a] := by
  rw [independent]
  funext i
  simp [oddAt,hits,Bool.xor_comm]

def uv : List (Bool × Bool) := [(false,false),(true,false)]
def vuNew : List (Bool × Bool) := [(true,false),(false,true)]

-- Only the U orientation may change after replacement. The same ordinary
-- U,V labels and same inversion sign now permit two different answers.
theorem replacement (k : Bool) (σ : Bits (Bool × Bool)) :
    answer k (add σ (unitAt (false,true))) uv vuNew = !(answer k σ uv vuNew) := by
  change answer k (add σ (unitAt (false,true))) uv vuNew = Bool.not _
  have e : hits (unitAt (false,true)) (uv ++ vuNew) = true := by decide
  have flip (a b : Bool) : (a ^^ (b ^^ true)) = (!(a ^^ b)) := by
    cases a <;> cases b <;> decide
  unfold answer
  rw [hitsLinear,e,flip]


-- Two independent involutory letters with a certified constant cross mask.
-- Bind their names despite changes of *simultaneous* sign.
def pairMask (m : Bool) : Mask Bool := if m then [(true,false)] else []
def pairName (a b c : Bool) : List Bool :=
  (if c then [true,false,true,false] else []) ++
  (if a then [false] else []) ++ (if b then [true] else [])
def public2 (s : Packet Bool) := (s.1 false,s.1 true)
def rooted3 (s : Packet Bool) := (s.1 false,s.1 true,s.2)
def phase (σ : Bits Bool) (a b : Bool) := (a && σ false) ^^ (b && σ true)

theorem allWitness (a b c m : Bool) (σ : Bits Bool) :
    rooted3 (run (pairMask m) σ (pairName a b c)) =
    (a,b,(m && c) ^^ phase σ a b) := by
  let asFn (x y : Bool) : Bits Bool := fun i => if i then y else x
  have h : σ = asFn (σ false) (σ true) := by funext i; cases i <;> rfl
  rw [h]
  generalize σ false = p
  generalize σ true = q
  cases a <;> cases b <;> cases c <;> cases m <;> cases p <;> cases q <;> rfl

theorem sharedSurj (σ : Bits Bool) (a b z : Bool) :
    ∃ w, rooted3 (run (pairMask true) σ w) = (a,b,z) := by
  refine ⟨pairName a b (z ^^ phase σ a b),?_⟩
  rw [allWitness]
  cases z <;> cases phase σ a b <;> rfl

theorem jointSurj (m : Bool) (σ : Bits Bool) (a b : Bool) :
    ∃ w, public2 (run (pairMask m) σ w) = (a,b) := by
  exact ⟨pairName a b false,congrArg (fun v => (v.1,v.2.1)) (allWitness a b false m σ)⟩

theorem silentRule (σ : Bits Bool) (w : List Bool) :
    (run [] σ w).2 = phase σ ((run [] σ w).1 false) ((run [] σ w).1 true) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    change (σ i ^^ (run [] σ w).2 ^^ false) = phase σ
      (unitAt i false ^^ (run [] σ w).1 false)
      (unitAt i true ^^ (run [] σ w).1 true)
    rw [ih]
    unfold phase
    cases i <;> cases (run [] σ w).1 false <;> cases (run [] σ w).1 true <;> simp [unitAt,Bool.xor_left_comm,Bool.xor_comm]

-- Same ordinary effects, a literal difference precisely at mask one.
theorem exchange (m : Bool) (σ : Bits Bool) :
    public2 (run (pairMask m) σ [false,true]) = public2 (run (pairMask m) σ [true,false]) ∧
    ((run (pairMask m) σ [false,true]).2 ^^ (run (pairMask m) σ [true,false]).2) = m := by
  refine ⟨rfl, ?_⟩
  simp only [normal]
  have zero : hits σ [false,true] = hits σ [true,false] := by simp [hits,Bool.xor_comm]
  rw [zero]
  cases m <;> cases hits σ [true,false] <;> rfl

theorem noLocalFactor (σ : Bits Bool) :
    ¬∃ f : Bool × Bool → Bool, ∀ w : List Bool,
      f (public2 (run (pairMask true) σ w)) = (run (pairMask true) σ w).2 := by
  rintro ⟨f,h⟩
  have e := exchange true σ
  have bad := e.2
  rw [← h, ← h, e.1, Bool.xor_self] at bad
  contradiction


-- Fixed-width cost. An exact deterministic transcript padded to k bits
-- cannot realize 2^d different target patterns unless d ≤ k.
def cube : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (cube n).map (false :: ·) ++ (cube n).map (true :: ·)

theorem cubeSize (n : Nat) : (cube n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [cube,ih,Nat.pow_succ,Nat.mul_two]

theorem cubeMem (n : Nat) (x : List Bool) : x ∈ cube n ↔ x.length = n := by
  induction n generalizing x with
  | zero => rw [cube,List.mem_singleton,List.length_eq_zero_iff]
  | succ n ih =>
    rw [cube, List.mem_append]
    constructor
    · intro h
      rcases h with h|h <;> rcases List.mem_map.mp h with ⟨t,ht,rfl⟩ <;>
        exact congrArg Nat.succ ((ih t).mp ht)
    · intro h
      cases x with
      | nil => exact False.elim (Nat.noConfusion h)
      | cons a x =>
        have hx := (ih x).mpr (Nat.succ.inj h)
        cases a with
        | false => exact Or.inl (List.mem_map_of_mem hx)
        | true => exact Or.inr (List.mem_map_of_mem hx)

theorem cubeUnique (n : Nat) : (cube n).Nodup := by
  induction n with
  | zero => simp [cube]
  | succ n ih =>
    rw [cube,List.nodup_append]
    refine ⟨List.Pairwise.map _ ?_ ih, List.Pairwise.map _ ?_ ih, ?_⟩
    · simp
    · simp
    · intro a ha b hb
      rcases List.mem_map.mp ha with ⟨_,_,rfl⟩
      rcases List.mem_map.mp hb with ⟨_,_,rfl⟩
      simp

-- Remove one witnessed occurrence at a time without choosing an inverse decoder.
omit [DecidableEq I] in
theorem countDistinct (x y : List I) (h : x.Nodup) (sub : x ⊆ y) :
    x.length ≤ y.length := by
  induction x generalizing y with
  | nil => exact Nat.zero_le _
  | cons a x ih =>
    rw [List.nodup_cons] at h
    rcases List.mem_iff_append.mp (sub List.mem_cons_self) with ⟨s,t,rfl⟩
    have small : x ⊆ s ++ t := by
      intro i hi
      rcases List.mem_append.mp (sub (List.mem_cons_of_mem a hi)) with left|rest
      · exact List.mem_append_left _ left
      rcases List.mem_cons.mp rest with eq | right
      · subst i; exact False.elim (h.1 hi)
      · exact List.mem_append_right _ right
    have le := ih _ h.2 small
    rw [List.length_append] at le
    rw [List.length_cons,List.length_append,List.length_cons,Nat.add_succ]
    exact Nat.succ_le_succ le

theorem fixedCost (d k : Nat) (out : List Bool → List Bool)
    (onto : ∀ y : List Bool, y.length = d → ∃ x : List Bool, x.length = k ∧ out x = y) :
    d ≤ k := by
  have sub : cube d ⊆ (cube k).map out := by
    intro y hy
    rcases onto y ((cubeMem d y).mp hy) with ⟨x,hx,h⟩
    exact List.mem_map.mpr ⟨x,(cubeMem k x).mpr hx,h⟩
  have le := countDistinct _ _ (cubeUnique d) sub
  rw [List.length_map,cubeSize,cubeSize] at le
  apply Nat.le_of_not_lt
  intro lt
  have bigger : 2^k < 2^(k+1) := by
    rw [Nat.pow_succ,Nat.mul_two]
    exact Nat.lt_add_of_pos_right (Nat.pow_pos (by decide))
  exact Nat.not_le_of_lt (Nat.lt_of_lt_of_le bigger
    (Nat.pow_le_pow_right (by decide) (Nat.succ_le_of_lt lt))) le

variable {Q : Type} {d k : Nat}

-- In the demands, both the main and reference words contribute. Determined
-- signs can be xor-ed back after decoding a row. Here rows are homogeneous.
def measurements (b : Fin d → List I) (σ : Bits I) : Bits (Fin d) :=
  fun i => hits σ (b i)

omit [DecidableEq I] in
theorem rankLower (A : Bits I → Prop) (b : Fin d → List I)
    (indep : ∀ v : Bits (Fin d), ∃ σ, A σ ∧ measurements b σ = v)
    (save : Bits I → List Bool) (readout : List Bool → Bits (Fin d))
    (width : ∀ σ, A σ → (save σ).length = k)
    (ok : ∀ σ, A σ → readout (save σ) = measurements b σ) : d ≤ k := by
  apply fixedCost d k (fun x => List.ofFn (readout x))
  intro y hy
  let v : Bits (Fin d) := fun i => y[i.val]'(by rw [hy]; exact i.isLt)
  rcases indep v with ⟨σ,hσ,hv⟩
  refine ⟨save σ,width σ hσ,?_⟩
  rw [ok σ hσ,hv]
  apply List.ext_getElem
  · simp [hy]
  · intro i hi hj; simp [v]

-- A row's dependency on the calibration set is an explicit XOR list.
def linear (b : Fin d → List I) : List (Fin d) → List I
  | [] => []
  | i::is => b i ++ linear b is

omit [DecidableEq I] in
theorem linearEval (b : Fin d → List I) (σ : Bits I) (is : List (Fin d)) :
    hits (measurements b σ) is = hits σ (linear b is) := by
  induction is with
  | nil => rfl
  | cons i is ih => rw [hits,ih,linear,appended]; rfl

omit [DecidableEq I] in
theorem rankUpper (A : Bits I → Prop) (b : Fin d → List I) (row : Q → List I)
    (useRows : Q → List (Fin d))
    (spans : ∀ σ, A σ → ∀ q, hits σ (linear b (useRows q)) = hits σ (row q))
    (σ : Bits I) (ok : A σ) (q : Q) :
    (List.ofFn (measurements b σ)).length = d ∧
    hits (measurements b σ) (useRows q) = hits σ (row q) := by
  rw [List.length_ofFn,linearEval,spans σ ok q]
  exact ⟨rfl,rfl⟩

-- Sort keys are contact tokens. Distinct tokens can use the same site at
-- different orientations. The inversion list has one entry per actual swap.
def swaps (gt : I → I → Bool) : List I → List (I × I)
  | [] => []
  | i::w => (w.filter (gt i)).map (i,·) ++ swaps gt w

omit [DecidableEq I] in
theorem pairFold (i : I) (gt : I → Bool) (f : Bits (I × I)) (w : List I) :
    hits f ((w.filter gt).map (i,·)) = hits (fun j => gt j && f (i,j)) w := by
  induction w with
  | nil => rfl
  | cons j w ih =>
    cases h : gt j <;> simp [h,hits,ih]

def swapBit (same C : Bits (I × I)) (t : Bits I) (e : I × I) :=
  if same e then t e.1 ^^ t e.2 else C e

def degrees (same : Bits (I × I)) : List (I × I) → List I
  | [] => []
  | e::p => if same e then e.1::e.2::degrees same p else degrees same p

omit [DecidableEq I] in
theorem reduceSwaps (same C : Bits (I × I)) (t : Bits I) (p : List (I × I)) :
    hits (swapBit same C t) p =
      (hits (swapBit same C off) p ^^ hits t (degrees same p)) := by
  induction p with
  | nil => rfl
  | cons e p ih =>
    rw [hits,ih,hits,degrees]
    cases h : same e <;> simp [swapBit,h,off,hits]
    ac_rfl

theorem swapCorrespondence (gt : I → I → Bool) (es : Mask I)
    (f : Bits (I × I)) (consistent : ∀ i j,
      cross es (unitAt i) (unitAt j) = (gt i j && f (i,j))) (w : List I) :
    inversions es w = hits f (swaps gt w) := by
  induction w with
  | nil => rfl
  | cons i w ih => simp [inversions,swaps,appended,pairFold,ih,consistent]

-- Both lists are evaluated in one sorting convention. The second sign h is
-- the common sign per token. When oddAt agrees it need never be queried.
theorem reduced (gt : I → I → Bool) (es : Mask I)
    (same C : Bits (I × I)) (t h : Bits I) (w v : List I)
    (consistent : ∀ i j, cross es (unitAt i) (unitAt j) =
      (gt i j && swapBit same C t (i,j))) (sameOdd : oddAt w = oddAt v) :
    ((run es h w).2 ^^ (run es h v).2) =
    (hits (swapBit same C off) (swaps gt w ++ swaps gt v) ^^
      hits t (degrees same (swaps gt w ++ swaps gt v))) := by
  have c := (basisTest (w ++ v)).mpr ((diffZero w v).mpr sameOdd) h
  rw [answerOfPackets,answer,c,Bool.xor_false,← reduceSwaps,
    appended,swapCorrespondence gt es _ consistent,swapCorrespondence gt es _ consistent]

-- Local coefficient check after clearing the common denominator. For
-- U_t=(X+(-1)^t Y)/√2 the product with U_s is
-- ((1+(-1)^(s+t)) + ((-1)^s-(-1)^t) XY)/2.
def sgn (t : Bool) : Int := if t then -1 else 1
theorem sameSite (s t : Bool) :
    1 + sgn (s ^^ t) = sgn (s ^^ t) * (1 + sgn (t ^^ s)) ∧
    sgn s - sgn t = sgn (s ^^ t) * (sgn t - sgn s) := by
  cases s <;> cases t <;> decide

-- Tight packet projections for legal full queries of a fixed pair.
def two (s : Packet Bool) : List Bool := [s.1 false, s.1 true]
def three (s : Packet Bool) : List Bool := [s.1 false, s.1 true, s.2]

theorem publicCost (m : Bool) (σ : Bits Bool)
    (save : List Bool → List Bool) (serve : List Bool → List Bool)
    (width : ∀ w, (save w).length = k)
    (ok : ∀ w, serve (save w) = two (run (pairMask m) σ w)) : 2 ≤ k := by
  apply fixedCost 2 k serve
  intro y hy
  rcases y with _ | ⟨a, _ | ⟨b, _ | ⟨c,t⟩⟩⟩ <;> simp at hy
  rcases jointSurj m σ a b with ⟨w,hw⟩
  refine ⟨save w,width w,?_⟩
  rw [ok]
  exact congrArg (fun t => [t.1,t.2]) hw

theorem phaseCost (σ : Bits Bool)
    (save : List Bool → List Bool) (serve : List Bool → List Bool)
    (width : ∀ w, (save w).length = k)
    (ok : ∀ w, serve (save w) = three (run (pairMask true) σ w)) : 3 ≤ k := by
  apply fixedCost 3 k serve
  intro y hy
  rcases y with _ | ⟨a, _ | ⟨b, _ | ⟨c, _ | ⟨e,t⟩⟩⟩⟩ <;> simp at hy
  rcases sharedSurj σ a b c with ⟨w,hw⟩
  refine ⟨save w,width w,?_⟩
  rw [ok]
  exact congrArg (fun t => [t.1,t.2.1,t.2.2]) hw

theorem paidRepair (m : Bool) (σ : Bits Bool) (a b z : Bool) :
    let w := pairName a b z
    public2 (run (pairMask m) σ w) = (a,b) ∧
    ((run (pairMask m) σ w).2 ^^ phase σ a b) = (m && z) := by
  have hw := allWitness a b z m σ
  refine ⟨congrArg (fun u => (u.1,u.2.1)) hw, ?_⟩
  have hz : (run (pairMask m) σ (pairName a b z)).2 = ((m && z) ^^ phase σ a b) :=
    congrArg (fun u => u.2.2) hw
  rw [hz]
  cases (m && z) <;> cases phase σ a b <;> rfl

#print axioms leftOff
#print axioms rightOff
#print axioms twiceOff
#print axioms left
#print axioms right
#print axioms zeros
#print axioms associative
#print axioms emptyLeft
#print axioms emptyRight
#print axioms undo
#print axioms compile
#print axioms oddCons
#print axioms expand
#print axioms normal
#print axioms noDiagonal
#print axioms reverseUndo
#print axioms hitsLinear
#print axioms hitsZero
#print axioms support
#print axioms basisTest
#print axioms appended
#print axioms diffZero
#print axioms answerOfPackets
#print axioms signedLease
#print axioms independent
#print axioms balanced
#print axioms replacement
#print axioms allWitness
#print axioms sharedSurj
#print axioms jointSurj
#print axioms silentRule
#print axioms exchange
#print axioms noLocalFactor
#print axioms cubeSize
#print axioms cubeMem
#print axioms cubeUnique
#print axioms countDistinct
#print axioms fixedCost
#print axioms rankLower
#print axioms linearEval
#print axioms rankUpper
#print axioms pairFold
#print axioms reduceSwaps
#print axioms swapCorrespondence
#print axioms reduced
#print axioms sameSite
#print axioms publicCost
#print axioms phaseCost
#print axioms paidRepair
end Blueprint21
