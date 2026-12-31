import Init

/-!
Report 08. Weighted binary routing on a finite scan.
Depth zero is the terminal row of predecessor counts.
The depth k+1 transition consumes a bit, leaving k bits to read.
A state may include the unfinished bits of a symbol.
The symbol order is most significant bit first. Integer wires below
are in little-endian order.
-/
namespace Scan08
set_option autoImplicit false

structure Scan (S : Type) where
  weight : S → Nat
  step : Nat → S → Bool → S

namespace Scan
variable {S : Type} (M : Scan S)

/-- Extensional specification. This recursion serves in proofs only. -/
def total : Nat → S → Nat
  | 0, q => M.weight q
  | k+1, q => total k (M.step k q false) + total k (M.step k q true)

/-- A full predecessor bit word and ordinal at its leaf. -/
def legal : Nat → S → List Bool → Nat → Prop
  | 0, q, [], j => j < M.weight q
  | k+1, q, b::bs, j => legal k (M.step k q b) bs j
  | _, _, _, _ => False

theorem length {k q bs j} (h : M.legal k q bs j) : bs.length = k := by
  induction k generalizing q bs with
  | zero => cases bs <;> simp_all [legal]
  | succ k ih =>
    cases bs with
    | nil => simp [legal] at h
    | cons b bs =>
      simp only [legal] at h
      simp [ih h]

/-- State merging certificate. The large machine may track arbitrary prefixes.
The relation depends on depth, so unreachable states need no proof. -/
structure Merge {Q : Type} (N : Scan Q) where
  rel : Nat → S → Q → Prop
  terminal : ∀ x y, rel 0 x y → M.weight x = N.weight y
  step : ∀ k x y, rel (k+1) x y → ∀ b,
    rel k (M.step k x b) (N.step k y b)

variable {Q : Type} {N : Scan Q} (C : M.Merge N)

include C in
theorem merge_total {k x y} (h : C.rel k x y) : M.total k x = N.total k y := by
  induction k generalizing x y with
  | zero => exact C.terminal x y h
  | succ k ih =>
    simp only [total]
    rw [ih (C.step k x y h false), ih (C.step k x y h true)]

include C in
theorem merge_legal {k x y} (h : C.rel k x y) (bs : List Bool) (j : Nat) :
    M.legal k x bs j ↔ N.legal k y bs j := by
  induction k generalizing x y bs with
  | zero =>
    cases bs with
    | nil => simp [legal, C.terminal x y h]
    | cons => simp [legal]
  | succ k ih =>
    cases bs with
    | nil => simp [legal]
    | cons b bs =>
      simp only [legal]
      exact ih (C.step k x y h b) bs

end Scan

/-- One tabulated row per remaining length. -/
inductive Bank (w : Nat) where
  | last (row : Fin w → Nat)
  | more (row : Fin w → Nat) (tail : Bank w)

namespace Bank
variable {w : Nat}

def get : Bank w → Fin w → Nat
  | .last f => f
  | .more f _ => f

def cells : Bank w → Nat
  | .last _ => w
  | .more _ tail => w + tail.cells

/-- Evaluate all w entries once. Every later use reads the same array. -/
def cache (f : Fin w → Nat) : Fin w → Nat :=
  let a := (List.ofFn f).toArray
  fun q => a[q.val]?.getD 0

theorem cache_get (f : Fin w → Nat) (q : Fin w) : cache f q = f q := by
  unfold cache
  have h : q.val < (List.ofFn f).length := by rw [List.length_ofFn]; exact q.isLt
  rw [Array.getElem?_eq_getElem (show q.val < (List.ofFn f).toArray.size from h)]
  change ((List.ofFn f)[q.val]'h) = f q
  rw [List.getElem_ofFn]

end Bank

namespace Scan
variable {w : Nat} (M : Scan (Fin w))

/-- One addition per state per bit of depth. No table of paths. -/
def build : Nat → Bank w
  | 0 => .last (Bank.cache M.weight)
  | k+1 =>
    let B := build k
    .more (Bank.cache fun q => B.get (M.step k q false) + B.get (M.step k q true)) B

theorem cell_count (k : Nat) : (M.build k).cells = w * (k+1) := by
  induction k with
  | zero => simp [build, Bank.cells]
  | succ k ih =>
    simp only [build, Bank.cells, ih, Nat.mul_succ]
    omega

theorem tabulated (k : Nat) (q : Fin w) :
    (M.build k).get q = M.total k q := by
  induction k generalizing q with
  | zero => simp [build, Bank.get, Bank.cache_get, total]
  | succ k ih =>
    simp only [build, total]
    change Bank.cache _ q = _
    rw [Bank.cache_get, ih, ih]

/-- Read a bit word, advancing the state and summing skipped zero children.
Check the predecessor ordinal against its final weight. -/
def rank : Nat → Bank w → Fin w → List Bool → Nat → Option Nat
  | 0, .last f, q, [], j => if j < f q then some j else none
  | k+1, .more _ B, q, b::bs, j =>
      let l := B.get (M.step k q false)
      (rank k B (M.step k q b) bs j).map (fun r => if b then l + r else r)
  | _, _, _, _, _ => none

/-- No earlier actor or word is an input. Even padding reaching a zero
weight leaf is refused. -/
def select : Nat → Bank w → Fin w → Nat → Option (List Bool × Nat)
  | 0, .last f, q, i => if i < f q then some ([], i) else none
  | k+1, .more _ B, q, i =>
    let l := B.get (M.step k q false)
    if i < l then
      (select k B (M.step k q false) i).map fun p => (false :: p.1, p.2)
    else
      (select k B (M.step k q true) (i-l)).map fun p => (true :: p.1, p.2)
  | _, _, _, _ => none


/-- Public forms. Use one shared build for multiple queries. -/
def push (k : Nat) (q : Fin w) (bs : List Bool) (j : Nat) : Option Nat :=
  M.rank k (M.build k) q bs j

def pop (k : Nat) (q : Fin w) (i : Nat) : Option (List Bool × Nat) :=
  M.select k (M.build k) q i

theorem push_step {k : Nat} {q : Fin w} {b bs j} :
    M.push (k+1) q (b::bs) j =
    (M.push k (M.step k q b) bs j).map
      (fun r => if b then M.total k (M.step k q false) + r else r) := by
  simp only [push, build, rank, M.tabulated]

theorem pop_step {k : Nat} {q : Fin w} {i : Nat} :
    M.pop (k+1) q i =
    if i < M.total k (M.step k q false) then
      (M.pop k (M.step k q false) i).map (fun p => (false :: p.1,p.2))
    else
      (M.pop k (M.step k q true) (i-M.total k (M.step k q false))).map
        (fun p => (true :: p.1,p.2)) := by
  simp only [pop, build, select, M.tabulated]

theorem push_pop {k q bs j} (h : M.legal k q bs j) :
    ∃ i, M.push k q bs j = some i ∧ i < M.total k q ∧ M.pop k q i = some (bs,j) := by
  induction k generalizing q bs with
  | zero =>
    cases bs with
    | nil =>
      simp only [legal] at h
      exact ⟨j, by simp [push,build,rank,Bank.cache_get,h], h,
        by simp [pop,build,select,Bank.cache_get,h]⟩
    | cons => simp [legal] at h
  | succ k ih =>
    cases bs with
    | nil => simp [legal] at h
    | cons b bs =>
      simp only [legal] at h
      obtain ⟨z,hz,lt,ok⟩ := ih h
      cases b with
      | false =>
        refine ⟨z, ?_, ?_, ?_⟩
        · rw [push_step,hz]; rfl
        · rw [total]; omega
        · rw [pop_step, ite_eq_left lt, ok]; rfl
      | true =>
        refine ⟨M.total k (M.step k q false) + z, ?_, ?_, ?_⟩
        · rw [push_step,hz]; rfl
        · rw [total]; omega
        · rw [pop_step, ite_eq_right (by omega), Nat.add_sub_cancel_left, ok]; rfl

theorem pop_push {k q i} (hi : i < M.total k q) :
    ∃ bs j, M.pop k q i = some (bs,j) ∧ M.legal k q bs j ∧ M.push k q bs j = some i := by
  induction k generalizing q i with
  | zero =>
    rw [total] at hi
    exact ⟨[],i, by simp [pop,build,select,Bank.cache_get,hi], hi,
      by simp [push,build,rank,Bank.cache_get,hi]⟩
  | succ k ih =>
    rw [total] at hi
    by_cases lt : i < M.total k (M.step k q false)
    · obtain ⟨bs,j,hp,ok,hr⟩ := ih lt
      exact ⟨false::bs,j,by rw [pop_step, ite_eq_left lt, hp]; rfl,ok,
        by rw [push_step,hr]; rfl⟩
    · obtain ⟨bs,j,hp,ok,hr⟩ :=
        ih (q := M.step k q true) (i := i - M.total k (M.step k q false)) (by omega)
      refine ⟨true::bs,j, by rw [pop_step, ite_eq_right lt, hp]; rfl,ok,?_⟩
      rw [push_step,hr]
      simp [Nat.add_sub_of_le (Nat.le_of_not_lt lt)]

theorem padding {k q i} (hi : M.total k q ≤ i) : M.pop k q i = none := by
  induction k generalizing q i with
  | zero =>
    rw [total] at hi
    simp [pop,build,select,Bank.cache_get,Nat.not_lt_of_ge hi]
  | succ k ih =>
    rw [total] at hi
    rw [pop_step, ite_eq_right (by omega), ih (by omega)]
    rfl

theorem reject {k q bs j} (h : ¬ M.legal k q bs j) : M.push k q bs j = none := by
  induction k generalizing q bs with
  | zero =>
    cases bs with
    | nil =>
      simp only [legal] at h
      simp [push,build,rank,Bank.cache_get,h]
    | cons => rfl
  | succ k ih =>
    cases bs with
    | nil => rfl
    | cons b bs =>
      simp only [legal] at h
      rw [push_step,ih h]; rfl

def leaf : Nat → Fin w → List Bool → Nat
  | 0,q,[] => M.weight q
  | k+1,q,b::bs => leaf k (M.step k q b) bs
  | _,_,_ => 0

theorem check_leaf {k q bs j} : M.legal k q bs j ↔ j < M.leaf k q bs := by
  induction k generalizing q bs with
  | zero => cases bs <;> simp [legal,leaf]
  | succ k ih => cases bs <;> simp [legal,leaf,ih]

theorem inverse {k q bs j i} :
    M.push k q bs j = some i ↔ M.pop k q i = some (bs,j) := by
  constructor
  · intro h
    by_cases ok : j < M.leaf k q bs
    · obtain ⟨z,hz,_,hc⟩ := M.push_pop (M.check_leaf.mpr ok)
      rw [h] at hz
      rw [Option.some.inj hz]
      exact hc
    rw [M.reject (fun hv => ok (M.check_leaf.mp hv))] at h
    contradiction
  · intro h
    by_cases ok : i < M.total k q
    · obtain ⟨ds,t,hp,_,hr⟩ := M.pop_push ok
      rw [h] at hp
      cases Option.some.inj hp
      exact hr
    rw [M.padding (Nat.le_of_not_lt ok)] at h
    contradiction


/-- Identifying two automaton contexts by a terminal- and transition-preserving
relation leaves the ordinal order unchanged. -/
theorem merge_push {v : Nat} {N : Scan (Fin v)} (C : M.Merge N)
    {k x y} (h : C.rel k x y) (bs : List Bool) (j : Nat) :
    M.push k x bs j = N.push k y bs j := by
  induction k generalizing x y bs with
  | zero =>
    cases bs with
    | nil => simp [push,build,rank,Bank.cache_get,C.terminal x y h]
    | cons => rfl
  | succ k ih =>
    cases bs with
    | nil => rfl
    | cons b bs =>
      rw [push_step,push_step,ih (C.step k x y h b) bs,
        M.merge_total C (C.step k x y h false)]

theorem merge_pop {v : Nat} {N : Scan (Fin v)} (C : M.Merge N)
    {k x y} (h : C.rel k x y) (i : Nat) :
    M.pop k x i = N.pop k y i := by
  by_cases hi : i < M.total k x
  · obtain ⟨bs,j,hp,_,hr⟩ := M.pop_push hi
    rw [M.merge_push C h] at hr
    rw [hp, N.inverse.mp hr]
  have u := Nat.le_of_not_lt hi
  rw [M.padding u]
  rw [M.merge_total C h] at u
  rw [N.padding u]

/-- Local arithmetic bounds carry inductively down the active branch. -/
theorem fit {l r i cap : Nat} (room : l + r < cap) (ok : i < l + r) :
    l < cap ∧ r < cap ∧ i < cap ∧
    (i < l → i < l ∧ i < cap) ∧
    (¬ i < l → i-l < r ∧ l+(i-l) = i ∧ i-l < cap) := by
  exact ⟨by omega,by omega,by omega,fun h => ⟨h,by omega⟩,fun _ => ⟨by omega,by omega,by omega⟩⟩

end Scan

namespace Arithmetic

abbrev Pair := Bool × Bool

def sumBit (x y c : Bool) : Bool := (x ^^ y) ^^ c
def carry (x y c : Bool) : Bool := x ^^ ((x ^^ y) && (x ^^ c))

theorem full (x y c : Bool) :
    (sumBit x y c).toNat + 2 * (carry x y c).toNat =
    x.toNat + y.toNat + c.toNat := by
  cases x <;> cases y <;> cases c <;> decide

/-- Inputs are simultaneous pairs of little-endian wires. -/
def num (f : Pair → Bool) : List Pair → Nat
  | [] => 0
  | p::ps => (f p).toNat + 2 * num f ps

def value : List Bool → Nat
  | [] => 0
  | b::bs => b.toNat + 2 * value bs

def ripple (neg : Bool) : List Pair → Bool → List Bool × Bool
  | [], c => ([],c)
  | (x,y)::ps, c =>
    let b := y ^^ neg
    let u := ripple neg ps (carry x b c)
    (sumBit x b c :: u.1, u.2)

theorem size (neg : Bool) (ps : List Pair) (c : Bool) :
    (ripple neg ps c).1.length = ps.length := by
  induction ps generalizing c with
  | nil => rfl
  | cons p ps ih =>
    cases p
    simp [ripple, ih]

theorem bounded (bs : List Bool) : value bs < 2^bs.length := by
  induction bs with
  | nil => decide
  | cons b bs ih =>
    simp only [value, List.length_cons, Nat.pow_succ]
    cases b <;> simp <;> omega

theorem num_bounded (f : Pair → Bool) (ps : List Pair) :
    num f ps < 2^ps.length := by
  induction ps with
  | nil => exact Nat.zero_lt_one
  | cons p ps ih =>
    simp only [num,List.length_cons,Nat.pow_succ]
    cases f p <;> simp <;> omega

theorem ripple_exact (neg : Bool) (ps : List Pair) (c : Bool) :
    value (ripple neg ps c).1 + 2^ps.length * (ripple neg ps c).2.toNat =
    num Prod.fst ps + num (fun p => p.2 ^^ neg) ps + c.toNat := by
  induction ps generalizing c with
  | nil => simp [ripple,value,num]
  | cons p ps ih =>
    obtain ⟨x,y⟩ := p
    have h := ih (carry x (y ^^ neg) c)
    have h' := full x (y ^^ neg) c
    simp only [ripple, value, num, List.length_cons, Nat.pow_succ]
    rw [Nat.mul_comm (2^ps.length) 2, Nat.mul_assoc]
    omega

theorem add_exact (ps : List Pair) :
    value (ripple false ps false).1 + 2^ps.length * (ripple false ps false).2.toNat =
    num Prod.fst ps + num Prod.snd ps := by
  simpa using ripple_exact false ps false

theorem sum_ok (ps : List Pair)
    (h : num Prod.fst ps + num Prod.snd ps < 2^ps.length) :
    (ripple false ps false).2 = false ∧
    value (ripple false ps false).1 = num Prod.fst ps + num Prod.snd ps := by
  have he := add_exact ps
  cases e : (ripple false ps false).2 with
  | false => simp [e] at he; exact ⟨rfl, he⟩
  | true => simp [e] at he; omega

theorem invert (ps : List Pair) :
    num (fun p => p.2 ^^ true) ps + num Prod.snd ps + 1 = 2^ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [num,List.length_cons,Nat.pow_succ]
    simp at ih
    cases p.2 <;> simp <;> omega

theorem sub_exact (ps : List Pair) :
    value (ripple true ps true).1 + 2^ps.length * (ripple true ps true).2.toNat +
    num Prod.snd ps = num Prod.fst ps + 2^ps.length := by
  have h := ripple_exact true ps true
  have h' := invert ps
  rw [show true.toNat = 1 from rfl] at h
  omega

/-- Complement second operand and set initial carry to one.
The outgoing carry tests greater-than-or-equal. -/
theorem compare (ps : List Pair) :
    (ripple true ps true).2 = true ↔ num Prod.snd ps ≤ num Prod.fst ps := by
  have h := sub_exact ps
  have u := bounded (ripple true ps true).1
  rw [size] at u
  cases e : (ripple true ps true).2 <;> simp [e] at h ⊢ <;> omega

theorem sub_ok (ps : List Pair) (h : num Prod.snd ps ≤ num Prod.fst ps) :
    value (ripple true ps true).1 = num Prod.fst ps - num Prod.snd ps := by
  have he := sub_exact ps
  simp [(compare ps).mpr h] at he
  omega

end Arithmetic


/-!
Interleaved data and decision bits. At a data position a fixed reading of
the incoming geometry chooses exactly one successor. At a decision position
both successors contribute to the sum. The geometry is the very same value
for every term of an addition.
-/
structure Mixed (E : Type) (w : Nat) where
  weight : Fin w → E → Nat
  step : Nat → Fin w → Bool → Fin w
  data : Nat → Option (E → Bool)

namespace Mixed
variable {E : Type} {w : Nat} (P : Mixed E w)

def plus (f g : E → Nat) : E → Nat := fun e => f e + g e
def mux (b : E → Bool) (f g : E → Nat) : E → Nat := fun e => if b e then g e else f e

theorem combine (b : E → Bool) (u v x y : E → Nat) :
    plus (mux b u v) (mux b x y) = mux b (plus u x) (plus v y) := by
  funext e
  cases h : b e <;> simp [plus, mux, h]

theorem reduce (b : E → Bool) (u : E → Nat) : mux b u u = u := by
  funext e
  simp [mux]

/-- In this interpretation the suffixes are functions of geometry alone.
All additions are made before binding a particular input. -/
def symbolic : Nat → Fin w → E → Nat
  | 0,q => P.weight q
  | k+1,q =>
    let f := symbolic k (P.step k q false)
    let g := symbolic k (P.step k q true)
    match P.data k with
    | none => plus f g
    | some b => mux b f g

/-- Ordinary binary specialization at one actual geometry. An impossible
choice at a data position runs into a zero-weight sink. -/
def onInput (e : E) : Scan (Fin (w+1)) where
  weight q := if h : q.val < w then P.weight ⟨q.val,h⟩ e else 0
  step k q b :=
    if h : q.val < w then
      let dest := (P.step k ⟨q.val,h⟩ b).castSucc
      match P.data k with
      | none => dest
      | some f => if b = f e then dest else Fin.last w
    else Fin.last w

theorem sink (e : E) (k : Nat) : (P.onInput e).total k (Fin.last w) = 0 := by
  induction k with
  | zero => simp [Scan.total,onInput]
  | succ k ih =>
    have t : ∀ b, (P.onInput e).step k (Fin.last w) b = Fin.last w := by
      intro b
      simp [onInput]
    rw [Scan.total,t,t,ih]

theorem forced {k : Nat} {f : E → Bool} (h : P.data k = some f)
    (q : Fin w) (e : E) (b : Bool) :
    (P.onInput e).step k q.castSucc b =
      if b = f e then (P.step k q b).castSucc else Fin.last w := by
  simp [onInput,h]

theorem free {k : Nat} (h : P.data k = none)
    (q : Fin w) (e : E) (b : Bool) :
    (P.onInput e).step k q.castSucc b = (P.step k q b).castSucc := by
  simp [onInput,h]

/-- Geometry-dependent suffix sums agree with the concrete binary scan,
including when the two successor states coincide. -/
theorem symbolic_ok (e : E) (k : Nat) (q : Fin w) :
    (P.onInput e).total k q.castSucc = P.symbolic k q e := by
  induction k generalizing q with
  | zero => simp [onInput, Scan.total, symbolic]
  | succ k ih =>
    rw [Scan.total,symbolic]
    cases d : P.data k with
    | none => rw [P.free d,P.free d,ih,ih]; rfl
    | some f =>
      rw [P.forced d,P.forced d]
      cases z : f e <;> simp [P.sink, ih, mux, z]

theorem symbolic_bank (e : E) (k : Nat) (q : Fin w) :
    ((P.onInput e).build k).get q.castSucc = P.symbolic k q e := by
  rw [Scan.tabulated,P.symbolic_ok]

/-- At a forced position the router simply follows the data bit without
adding an offset. -/
theorem data_push {k : Nat} {f : E → Bool} (h : P.data k = some f)
    (q : Fin w) (e : E) (bs : List Bool) (j : Nat) :
    (P.onInput e).push (k+1) q.castSucc (f e :: bs) j =
    (P.onInput e).push k (P.step k q (f e)).castSucc bs j := by
  rw [Scan.push_step,P.forced h,P.forced h]
  cases z : f e <;> simp [P.sink]

/-- The inverse also follows the data bit, never recovering it by an
out-of-band lookup. -/
theorem data_pop {k : Nat} {f : E → Bool} (h : P.data k = some f)
    (q : Fin w) (e : E) {i : Nat} (hi : i < P.symbolic (k+1) q e) :
    (P.onInput e).pop (k+1) q.castSucc i =
    ((P.onInput e).pop k (P.step k q (f e)).castSucc i).map
      (fun p => (f e :: p.1,p.2)) := by
  rw [Scan.pop_step,P.forced h,P.forced h]
  rw [symbolic,h] at hi
  cases z : f e <;> simp [z, mux] at hi <;>
    simp [P.sink, P.symbolic_ok, hi]

end Mixed


/-- A message has k data tests still to consume. A terminal contains a vector
of weights indexed by the lower time. Zero denotes the zero function at any
depth, as in the compiler. A shared node may be used any number of times. -/
inductive Msg (T : Type) : Nat → Type where
  | zero (k : Nat) : Msg T k
  | term (v : T → Nat) : Msg T 0
  | split {k : Nat} (l r : Msg T k) : Msg T (k+1)

namespace Msg
variable {T : Type}

def read : {k : Nat} → Msg T k → (Nat → Bool) → T → Nat
  | _, .zero _, _, _ => 0
  | _, .term v, _, t => v t
  | k+1, .split l r, e, t =>
      if e k then read r e t else read l e t

def add : {k : Nat} → Msg T k → Msg T k → Msg T k
  | _, .zero _, y => y
  | _, x, .zero _ => x
  | 0, .term x, .term y => .term fun t => x t + y t
  | _+1, .split x y, .split a b => .split (add x a) (add y b)

theorem add_ok {k : Nat} (x y : Msg T k) (e : Nat → Bool) (t : T) :
    (x.add y).read e t = x.read e t + y.read e t := by
  induction x generalizing e with
  | zero => simp [add, read]
  | term f => cases y <;> simp [add, read]
  | @split k l r il ir =>
    cases y with
    | zero => simp [add, read]
    | split a b =>
      cases h : e k <;> simp [add, read, h, il, ir]

theorem unordered_key {k : Nat} (x y : Msg T k) (e : Nat → Bool) (t : T) :
    (x.add y).read e t = (y.add x).read e t := by
  rw [add_ok,add_ok,Nat.add_comm]

theorem zero_node {k : Nat} (e : Nat → Bool) (t : T) :
    (split (zero k) (zero k)).read e t = (zero (k+1)).read e t := by
  simp [read]

theorem doubled {k : Nat} (x : Msg T k) (e : Nat → Bool) (t : T) :
    (x.add x).read e t = 2 * x.read e t := by
  rw [add_ok]; omega
end Msg


/-- Compile an automaton by retaining only data tests in each suffix message.
Data inputs use countdown indices. The first test is e (remaining-1). -/
structure Program (T : Type) (w : Nat) where
  weight : Fin w → T → Nat
  step : Nat → Fin w → Bool → Fin w
  data : Nat → Bool

namespace Program
variable {T : Type} {w : Nat} (P : Program T w)

def remaining : Nat → Nat
  | 0 => 0
  | k+1 => remaining k + (P.data k).toNat

def combine {k : Nat} (d : Bool) (x y : Msg T k) : Msg T (k + d.toNat) :=
  match d with
  | false => x.add y
  | true => .split x y

theorem combine_ok {k : Nat} (d : Bool) (x y : Msg T k) (e : Nat → Bool) (t : T) :
    (combine d x y).read e t =
      if d then (if e k then y.read e t else x.read e t) else x.read e t + y.read e t := by
  cases d with
  | false => exact Msg.add_ok x y e t
  | true => rfl

def compile : (k : Nat) → Fin w → Msg T (P.remaining k)
  | 0,q => .term (P.weight q)
  | k+1,q =>
    combine (P.data k) (compile k (P.step k q false)) (compile k (P.step k q true))

def reference : Mixed ((Nat → Bool) × T) w where
  step := P.step
  weight q z := P.weight q z.2
  data k := if P.data k then some (fun z => z.1 (P.remaining k)) else none

theorem message_ok (k : Nat) (q : Fin w) (e : Nat → Bool) (t : T) :
    (P.compile k q).read e t = P.reference.symbolic k q (e,t) := by
  induction k generalizing q with
  | zero => rfl
  | succ k ih =>
    refine (combine_ok (P.data k) (P.compile k (P.step k q false))
      (P.compile k (P.step k q true)) e t).trans ?_
    rw [ih,ih,Mixed.symbolic]
    cases h : P.data k <;> simp [reference,h,Mixed.plus,Mixed.mux]

theorem compile_ok (k : Nat) (q : Fin w) (e : Nat → Bool) (t : T) :
    (P.compile k q).read e t =
    ((P.reference.onInput (e,t)).build k).get q.castSucc := by
  rw [message_ok, Mixed.symbolic_bank]

end Program


namespace Program
variable {T : Type} {w : Nat} (P : Program T w)

theorem rank_decision {k : Nat} (d : P.data k = false)
    (q : Fin w) (e : Nat → Bool) (t : T) (b : Bool) (bs : List Bool) (j : Nat) :
    let M := P.reference.onInput (e,t)
    let left := (P.compile k (P.step k q false)).read e t
    M.push (k+1) q.castSucc (b::bs) j =
      (M.push k (P.step k q b).castSucc bs j).map
        (fun r => if b then left + r else r) := by
  dsimp only
  have free : P.reference.data k = none := by simp [reference,d]
  rw [Scan.push_step,P.reference.free free,P.reference.free free,compile_ok,Scan.tabulated]
  rfl

theorem select_decision {k : Nat} (d : P.data k = false)
    (q : Fin w) (e : Nat → Bool) (t : T) (i : Nat) :
    let M := P.reference.onInput (e,t)
    let left := (P.compile k (P.step k q false)).read e t
    M.pop (k+1) q.castSucc i =
      if i < left then
        (M.pop k (P.step k q false).castSucc i).map (fun p => (false::p.1,p.2))
      else
        (M.pop k (P.step k q true).castSucc (i-left)).map (fun p => (true::p.1,p.2)) := by
  dsimp only
  have free : P.reference.data k = none := by simp [reference,d]
  rw [Scan.pop_step,P.reference.free free,P.reference.free free,compile_ok,Scan.tabulated]
  rfl

/-- Reading the same data value for both addends is essential. -/
theorem incompatible :
    ∃ f g : Bool → Nat, (∀ e, Mixed.plus f g e = 1) ∧ f false + g true = 2 := by
  refine ⟨fun b => (!b).toNat, Bool.toNat, ?_, rfl⟩
  intro e
  cases e <;> rfl

end Program

/- Names below match the Boolean gate equations of the source emitter. -/
namespace Arithmetic

theorem switch (c y n : Bool) :
    (n ^^ (c && (y ^^ n))) = (if c then y else n) := by
  cases c <;> cases y <;> cases n <;> decide

theorem disjunction (a b : Bool) : ((a ^^ b) ^^ (a && b)) = (a || b) := by
  cases a <;> cases b <;> decide

theorem data_choice (x : Bool) : (true ^^ x) = !x := by
  cases x <;> decide

end Arithmetic


/- Top-down delivery order of the adder. Only the incoming j, before
   additions, is tested against the chosen leaf's predecessor count. -/
namespace Scan
variable {w : Nat} (M : Scan (Fin w))

def accumulate : Nat → Fin w → List Bool → Nat → Nat
  | k+1,q,b::bs,x =>
    accumulate k (M.step k q b) bs (if b then x + M.total k (M.step k q false) else x)
  | _,_,_,x => x

theorem accum_shift (k : Nat) (q : Fin w) (bs : List Bool) (x z : Nat) :
    M.accumulate k q bs (x+z) = M.accumulate k q bs x + z := by
  induction k generalizing q bs x with
  | zero => rfl
  | succ k ih =>
    cases bs with
    | nil => rfl
    | cons b bs =>
      rw [accumulate,accumulate]
      cases b with
      | false => exact ih _ _ _
      | true =>
        simp only [ite_true]
        rw [show x+z+M.total k (M.step k q false) = x+M.total k (M.step k q false)+z by omega]
        exact ih _ _ _

theorem top_down (k : Nat) (q : Fin w) (bs : List Bool) (j : Nat) :
    M.push k q bs j =
    if j < M.leaf k q bs then some (M.accumulate k q bs j) else none := by
  induction k generalizing q bs with
  | zero =>
    cases bs with
    | nil => by_cases h : j < M.weight q <;> simp [push,build,rank,Bank.cache_get,leaf,accumulate,h]
    | cons => rfl
  | succ k ih =>
    cases bs with
    | nil => simp [push,build,rank,leaf]
    | cons b bs =>
      rw [push_step,ih,leaf,accumulate]
      by_cases hl : j < M.leaf k (M.step k q b) bs
      · rw [ite_eq_left hl,ite_eq_left hl]
        cases b with
        | false => rfl
        | true =>
          simp only [Option.map_some,ite_true]
          rw [accum_shift,Nat.add_comm]
      · rw [ite_eq_right hl,ite_eq_right hl]; rfl

/-- For each prefix require only the sum actually chosen by the selector
to stay in range. An unused speculative addition may wrap. -/
def safe (cap : Nat) : Nat → Fin w → List Bool → Nat → Prop
  | k+1,q,b::bs,x => x < cap ∧
      safe cap k (M.step k q b) bs (if b then x + M.total k (M.step k q false) else x)
  | _,_,_,x => x < cap

theorem no_wrap {cap : Nat} (k : Nat) (q : Fin w) (bs : List Bool) (x : Nat)
    (h : M.accumulate k q bs x < cap) : M.safe cap k q bs x := by
  induction k generalizing q bs x with
  | zero => exact h
  | succ k ih =>
    cases bs with
    | nil => exact h
    | cons b bs =>
      rw [accumulate] at h
      have hh := ih _ _ _ h
      refine ⟨?_,hh⟩
      cases k <;> cases bs <;> simp only [safe] at hh <;> split at hh <;> omega

theorem forward_safe {k q bs j cap} (h : j < M.leaf k q bs)
    (hcap : M.total k q ≤ cap) :
    M.safe cap k q bs j ∧ M.pop k q (M.accumulate k q bs j) = some (bs,j) := by
  have hp := M.top_down k q bs j
  rw [ite_eq_left h] at hp
  obtain ⟨i,eq,lt,_⟩ := M.push_pop (M.check_leaf.mpr h)
  rw [hp] at eq
  rw [← Option.some.inj eq] at lt
  exact ⟨M.no_wrap k q bs j (Nat.lt_of_lt_of_le lt hcap), M.inverse.mp hp⟩

end Scan


namespace RankSix

/-- An independent literal profile calculation. Zero represents failure. -/
def dual (x : Nat) : Nat := ((x &&& 21) <<< 1) ||| ((x &&& 42) >>> 1)
def parity (x : Nat) : Nat :=
  (x ^^^ (x >>> 1) ^^^ (x >>> 2) ^^^ (x >>> 3) ^^^ (x >>> 4) ^^^ (x >>> 5)) &&& 1
def act (x a : Nat) : Nat := if parity (dual x &&& a) = 1 then x ^^^ a else 0
def firstWord := [2,33,26,32,4,20,4,4,4,8]
def lastWord := [38,38,38,38,38,47,44,52,43,63]
def single (w : List Nat) : Bool :=
  (List.range 64).all fun x => w.foldl act x == if x = 1 then 4 else 0

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1000000 in
theorem collision :
    firstWord ≠ lastWord ∧ firstWord.length = 10 ∧ lastWord.length = 10 ∧
    single firstWord = true ∧ single lastWord = true := by decide

/-- Concrete arithmetic audit of the last native Pop at 1 → 4.
Each item is a left weight at one node reached during this one invocation.
These are observed output taps, never inputs to the native implementation. -/
def totals := [8448696778752,4207081881600,4073503334400,68947587072,
  0,32315480064,12118305024,20197175040,12118305024,4039435008,2019717504,0]
def path := [true,true,true,true,true,true,true,false,true,true,true,true]
def largest := 16862860541952
def oldWidth := 2019717504

def audit : List Nat → Nat → Nat → Option (List Bool × Nat × Nat)
  | [], cap, i => if i < cap then some ([],cap,i) else none
  | l::ls, cap, i =>
    if l > cap ∨ cap ≤ i then none else
    if i < l then
      (audit ls l i).map fun p => (false::p.1,p.2)
    else
      (audit ls (cap-l) (i-l)).map fun p => (true::p.1,p.2)

def restore : List Nat → List Bool → Nat → Option Nat
  | [],[],j => some j
  | l::ls,b::bs,j => restore ls bs (if b then j+l else j)
  | _,_,_ => none

theorem forty_four :
    2^43 < largest ∧ largest < 2^44 ∧
    audit totals largest (largest-1) = some (path, oldWidth, oldWidth-1) ∧
    restore totals path (oldWidth-1) = some (largest-1) ∧
    audit totals largest largest = none ∧ audit totals largest (2^44-1) = none := by
  decide

def label : List Bool → Nat × Nat
  | [a1,a0,n1,n0,a3,a2,n3,n2,a5,a4,n5,n4] =>
    (Arithmetic.value [a0,a1,a2,a3,a4,a5],Arithmetic.value [n0,n1,n2,n3,n4,n5])
  | _ => (0,0)

theorem symbol :
    label path = (63,59) ∧ 5 ^^^ 63 = 58 ∧
    parity (59 &&& 5) = 1 ∧ parity (59 &&& 63) = 1 := by decide

end RankSix

namespace Wave
variable {A B : Type}

/-- Channels with possibly repeated destinations. The zero sink may be
dropped after routing, with all its output readings defined as false. -/
def active : List (Bool × A) → List A
  | [] => []
  | (z,q)::qs => if z then q :: active qs else active qs

def column (f : A → Bool) : List (Bool × A) → Bool
  | [] => false
  | (z,q)::qs => (z && f q) ^^ column f qs

def split (step : A → Bool → B) (b : Bool) : List (Bool × A) → List (Bool × B)
  | [] => []
  | (z,q)::qs =>
    let h := z && b
    (z ^^ h,step q false) :: (h,step q true) :: split step b qs

theorem scatter (step : A → Bool → B) (b : Bool) (qs : List (Bool × A)) :
    active (split step b qs) = (active qs).map (fun q => step q b) := by
  induction qs with
  | nil => rfl
  | cons p qs ih =>
    obtain ⟨z,q⟩ := p
    cases z <;> cases b <;> simp [split,active,ih]

theorem unique_path (step : A → Bool → B) (b : Bool) (qs : List (Bool × A))
    (q : A) (h : active qs = [q]) :
    active (split step b qs) = [step q b] := by
  rw [scatter,h]
  rfl

theorem silent (f : A → Bool) {qs : List (Bool × A)} (h : active qs = []) :
    column f qs = false := by
  induction qs with
  | nil => rfl
  | cons p qs ih =>
    obtain ⟨z,q⟩ := p
    cases z <;> simp [active] at h
    simp [column,ih h]

/-- XOR routing is exact under the one-active-channel invariant. Taking f
to be a destination test proves gathering. Taking one output bit proves
the data column readout. -/
theorem readout (f : A → Bool) {qs : List (Bool × A)} {q : A} (h : active qs = [q]) :
    column f qs = f q := by
  induction qs with
  | nil => simp [active] at h
  | cons p qs ih =>
    obtain ⟨z,a⟩ := p
    cases z with
    | false => simp [column,ih h]
    | true =>
      simp [active] at h
      simp [column,h.1,silent f h.2]

theorem same_dest (z b : Bool) : ((z ^^ (z && b)) ^^ (z && b)) = z := by
  cases z <;> cases b <;> decide

end Wave
end Scan08

#print axioms Scan08.Scan.length
#print axioms Scan08.Scan.merge_total
#print axioms Scan08.Scan.merge_legal
#print axioms Scan08.Bank.cache_get
#print axioms Scan08.Scan.cell_count
#print axioms Scan08.Scan.tabulated
#print axioms Scan08.Scan.push_step
#print axioms Scan08.Scan.pop_step
#print axioms Scan08.Scan.push_pop
#print axioms Scan08.Scan.pop_push
#print axioms Scan08.Scan.padding
#print axioms Scan08.Scan.reject
#print axioms Scan08.Scan.inverse
#print axioms Scan08.Scan.merge_push
#print axioms Scan08.Scan.merge_pop
#print axioms Scan08.Scan.fit
#print axioms Scan08.Arithmetic.full
#print axioms Scan08.Arithmetic.size
#print axioms Scan08.Arithmetic.bounded
#print axioms Scan08.Arithmetic.num_bounded
#print axioms Scan08.Arithmetic.ripple_exact
#print axioms Scan08.Arithmetic.add_exact
#print axioms Scan08.Arithmetic.sum_ok
#print axioms Scan08.Arithmetic.invert
#print axioms Scan08.Arithmetic.sub_exact
#print axioms Scan08.Arithmetic.compare
#print axioms Scan08.Arithmetic.sub_ok
#print axioms Scan08.Mixed.combine
#print axioms Scan08.Mixed.reduce
#print axioms Scan08.Mixed.sink
#print axioms Scan08.Mixed.forced
#print axioms Scan08.Mixed.free
#print axioms Scan08.Mixed.symbolic_ok
#print axioms Scan08.Mixed.symbolic_bank
#print axioms Scan08.Mixed.data_push
#print axioms Scan08.Mixed.data_pop
#print axioms Scan08.Msg.add_ok
#print axioms Scan08.Msg.unordered_key
#print axioms Scan08.Msg.zero_node
#print axioms Scan08.Msg.doubled
#print axioms Scan08.Program.combine_ok
#print axioms Scan08.Program.message_ok
#print axioms Scan08.Program.compile_ok
#print axioms Scan08.Program.rank_decision
#print axioms Scan08.Program.select_decision
#print axioms Scan08.Program.incompatible
#print axioms Scan08.Arithmetic.switch
#print axioms Scan08.Arithmetic.disjunction
#print axioms Scan08.Arithmetic.data_choice
#print axioms Scan08.Scan.check_leaf
#print axioms Scan08.Scan.accum_shift
#print axioms Scan08.Scan.top_down
#print axioms Scan08.Scan.no_wrap
#print axioms Scan08.Scan.forward_safe
#print axioms Scan08.RankSix.collision
#print axioms Scan08.RankSix.forty_four
#print axioms Scan08.RankSix.symbol
#print axioms Scan08.Wave.scatter
#print axioms Scan08.Wave.unique_path
#print axioms Scan08.Wave.silent
#print axioms Scan08.Wave.readout
#print axioms Scan08.Wave.same_dest
