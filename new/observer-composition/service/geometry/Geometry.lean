import Std
set_option autoImplicit false

namespace Geometry
-- Finite sums, over a supplied 256 point binary quadratic space.
-- Keeping these laws explicit lets the same proof use any coordinate convention.
structure Space (V : Type) [DecidableEq V] where
  add : V → V → V
  q : V → Bool
  b : V → V → Bool
  polar : ∀ x y, q (add x y) = (q x ^^ q y ^^ b x y)
  lin : ∀ x y z, b (add x y) z = (b x z ^^ b y z)
  comm : ∀ x y, add x y = add y x
  undo : ∀ x y, add (add x y) y = x
  sum : (V → Int) → Int
  shift : ∀ a f, sum (fun x => f (add x a)) = sum f
  plus : ∀ f g, sum (fun x => f x + g x) = sum f + sum g
  const : ∀ c, sum (fun _ => c) = 256*c
  mul : ∀ c f, sum (fun x => c*f x) = c*sum f
  swap : ∀ f : V → V → Int, sum (fun x => sum (f x)) = sum (fun y => sum (fun x => f x y))
  mono : ∀ {f g}, (∀ x, f x ≤ g x) → sum f ≤ sum g
  point : ∀ a (f : V → Int), sum (fun x => if x = a then f x else 0) = f a
  -- Character orthogonality, equivalent here to cancellation by translation.
  fourier : ∀ x y, sum (fun t => (if b t x then -1 else 1) * (if b t y then -1 else 1)) =
      if x = y then 256 else 0

variable {V : Type} [DecidableEq V] (F : Space V)

def wave (x y : V) : Int := if F.b x y then -1 else 1

def power (f : V → Int) (x : V) : Int :=
  let a := F.sum (fun y => f y * wave F x y)
  a*a

theorem energy (f : V → Int) :
    F.sum (power F f) = 256 * F.sum (fun y => f y * f y) := by
  have expand (x : V) : power F f x =
      F.sum (fun y => F.sum (fun z => (f y*f z)*(wave F x y*wave F x z))) := by
    unfold power
    rw [← F.mul]
    apply congrArg F.sum
    funext y
    rw [Int.mul_comm, ← F.mul]
    apply congrArg F.sum
    funext z
    grind
  simp only [funext expand, F.swap (fun x y =>
     F.sum (fun z => (f y*f z)*(wave F x y*wave F x z)))]
  rw [← F.mul]
  apply congrArg F.sum
  funext y
  rw [F.swap (fun x z => (f y*f z)*(wave F x y*wave F x z))]
  have eq (z : V) : F.sum (fun x => (f y*f z)*(wave F x y*wave F x z)) =
      if z = y then 256 * (f y * f z) else 0 := by
    rw [F.mul]; unfold wave
    rw [F.fourier]; split <;> split <;> grind
  simp only [eq]
  rw [F.point y (fun z => 256 * (f y * f z))]

-- A single output can contain only pairwise orthogonal positive actors.
private theorem nonneg (n : Int) : 0 ≤ n*n := by
  by_cases h : 0 ≤ n
  · exact Int.mul_nonneg h h
  have l := Int.mul_nonneg (show 0 ≤ -n by omega) (show 0 ≤ -n by omega)
  grind

theorem bound (A : V → Bool)
    (orth : ∀ x y, A x → A y → F.b x y = false)
    (pos : ∀ x, A x → F.q x = true) (a : V) (ha : A a) :
    F.sum (fun x => if A x then 1 else 0) ≤ 8 := by
  let f : V → Int := fun x => if A x then 1 else 0
  let g : V → Int := fun x => f x + f (F.add x a)
  let n := F.sum f
  have gsum : F.sum g = 2*n := by
    unfold g n
    rw [F.plus,F.shift]; omega
  have sq (x : V) : g x * g x = g x := by
    unfold g f
    have no : A x → A (F.add x a) → False := by
      intro h k
      have p := pos _ k
      rw [F.polar, pos _ h, pos _ ha, orth _ _ h ha] at p
      contradiction
    split <;> split <;> grind
  have zero (x y : V) (h : g x ≠ 0) (k : g y ≠ 0) : F.b x y = false := by
    have sym (u v : V) : F.b u v = F.b v u := by
      have eq := congrArg F.q (F.comm u v)
      rw [F.polar,F.polar] at eq
      cases hx : F.q u <;> cases hy : F.q v <;> simp [hx,hy] at eq <;> exact eq
    have left (u v : V) (w : g u ≠ 0) (z : A v) : F.b u v = false := by
      by_cases r : A u
      · exact orth _ _ r z
      have k' : A (F.add u a) := by
        apply Classical.byContradiction; intro l
        simp [g,f,r,l] at w
      have e := orth _ _ k' z
      simpa [F.lin,orth _ _ ha z] using e
    rw [sym]
    by_cases r : A y
    · rw [sym];exact left _ _ h r
    have k' : A (F.add y a) := by
      apply Classical.byContradiction; intro l
      simp [g,f,r,l] at k
    have e := left _ _ h k'
    rw [sym, F.lin, sym a x, left _ _ h ha] at e
    simpa using e
  have low (x : V) : (2*n*(2*n))*g x ≤ power F g x := by
    by_cases h : g x = 0
    · rw [h, Int.mul_zero]; unfold power; exact nonneg _
    have row (y : V) : g y * wave F x y = g y := by
      by_cases k : g y = 0
      · simp [k]
      simp [wave,zero x y h k]
    simp only [power,row,gsum]
    have := sq x
    have : g x = 1 := (Int.mul_eq_mul_left_iff h).mp (by rw [this,Int.mul_one])
    rw [this,Int.mul_one];exact Int.le_refl _
  have p := F.mono low
  rw [F.mul,gsum,energy,funext sq,gsum] at p
  change n ≤ 8
  apply Classical.byContradiction; intro h
  have nn : 9 ≤ n := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right nn (show 0 ≤ n by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right h1 (show 0 ≤ n by omega)
  grind

variable {R : Type} [DecidableEq R]
def fibre (read : V → R) (r : R) (x : V) := F.q x && decide (read x = r)

theorem fibreBound (read : V → R)
    (linearDetection : ∀ x y, read x = read y → F.q (F.add x y) = false)
    (r : R) :
    F.sum (fun x => if fibre F read r x then 1 else 0) ≤ 8 := by
  by_cases h : ∃ a, fibre F read r a
  · obtain ⟨a,ha⟩ := h
    apply bound F _ _ _ a ha
    · intro x y h k
      simp [fibre] at h k
      have p := linearDetection x y (h.2.trans k.2.symm)
      simpa [F.polar,h.1,k.1] using p
    · intro x h
      exact (Bool.and_eq_true _ _ |>.mp h).1
  · have e (x : V) : fibre F read r x = false := by
      cases H : fibre F read r x
      · rfl
      · exact False.elim (h ⟨x,H⟩)
    simp only [e, Bool.false_eq_true, ↓reduceIte, F.const]
    decide

def cells (A : List R) (f : R → Int) : Int :=
  match A with
  | [] => 0
  | r::l => f r + cells l f

theorem cells_one (A : List R) (r : R) (h : r ∈ A) (nd : A.Nodup) :
    cells A (fun s => if r = s then 1 else 0) = 1 := by
  induction A with
  | nil => contradiction
  | cons x A ih =>
    rw [cells]
    by_cases e : r = x
    · subst x
      have absent := (List.nodup_cons.mp nd).1
      have z : cells A (fun s => if r = s then 1 else 0) = 0 := by
        clear ih h nd
        induction A with
        | nil => rfl
        | cons y T k =>
          simp at absent
          rw [cells,ite_eq_right absent.1,k absent.2,Int.add_zero]
      simp [z]
    · simp [e] at h
      rw [ite_eq_right e,Int.zero_add]
      exact ih h (List.nodup_cons.mp nd).2

omit [DecidableEq R] in
theorem cells_zero (A : List R) :
    cells A (fun _ => 0) = 0 := by
  induction A with
  | nil => rfl
  | cons _ _ h => rw [cells,h,Int.add_zero]

omit [DecidableEq R] in
theorem commute (A : List R) (f : V → R → Int) :
    F.sum (fun x => cells A (f x)) = cells A (fun r => F.sum (fun x => f x r)) := by
  induction A with
  | nil => simp [cells,F.const]
  | cons x A ih => simp only [cells,F.plus,ih]

omit [DecidableEq R] in
theorem cellsCap (A : List R) (f : R → Int) (k : Int) (h : ∀ r ∈ A, f r ≤ k) :
    cells A f ≤ A.length * k := by
  induction A with
  | nil => simp [cells]
  | cons x A ih =>
    have b := h x (by simp)
    have c := ih (fun r a => h r (by simp [a]))
    rw [cells,List.length_cons,Int.natCast_succ,Int.add_mul,Int.one_mul]
    omega

-- Codes charged to one site, ignoring the single idle code.
theorem site (read : V → R) (A : List R) (nd : A.Nodup)
    (linearDetection : ∀ x y, read x = read y → F.q (F.add x y) = false)
    (population : F.sum (fun x => if F.q x then 1 else 0) = 120)
    (seen : ∀ x, F.q x → read x ∈ A) : 15 ≤ A.length := by
  let M := fun x r => if fibre F read r x then (1 : Int) else 0
  have tot (x : V) : cells A (M x) = if F.q x then 1 else 0 := by
    cases q : F.q x
    · simp [M,fibre,q,cells_zero]
    · simpa [M,fibre,q] using cells_one A (read x) (seen x q) nd
  have h := cellsCap A (fun r => F.sum (fun x => M x r)) 8
    (fun r _ => fibreBound F read linearDetection r)
  rw [← commute F A M, funext tot,population] at h
  omega

-- Excluding the idle symbol, each site must reserve at least 15 rows.
-- The blocks are disjoint in a sound bank. Flattening counts the rows once.
theorem bank (sites : List (V → R))
    (codes : (V → R) → List R)
    (population : F.sum (fun x => if F.q x then 1 else 0) = 120)
    (valid : ∀ r ∈ sites, (codes r).Nodup ∧
      (∀ x y, r x = r y → F.q (F.add x y) = false) ∧
      (∀ x, F.q x → r x ∈ codes r)) :
    sites.length*15 ≤ (sites.flatMap codes).length := by
  induction sites with
  | nil => simp
  | cons head rest ih =>
    obtain ⟨nd,d,s⟩ := valid head (by simp)
    have localPrice := site F head (codes head) nd d population s
    have tailPrice := ih (fun r e => valid r (List.mem_cons_of_mem _ e))
    rw [List.flatMap_cons,List.length_append,List.length_cons]
    omega

theorem bank63 (sites : List (V → R))
    (codes : (V → R) → List R)
    (population : F.sum (fun x => if F.q x then 1 else 0) = 120)
    (valid : ∀ r ∈ sites, (codes r).Nodup ∧
      (∀ x y, r x = r y → F.q (F.add x y) = false) ∧
      (∀ x, F.q x → r x ∈ codes r))
    (size : sites.length = 63)
    (idle : R) (separate : (idle::sites.flatMap codes).Nodup)
    (avail : List R) (contains : (idle::sites.flatMap codes) ⊆ avail) :
    946 ≤ avail.length := by
  have h := bank F sites codes population valid
  have c := separate.length_le_of_subset contains
  rw [List.length_cons] at c
  omega
#print axioms bank63

theorem widths (n : Nat) (small : 0 < n) (budget : Nat)
    (priced : n*15+1 ≤ budget) :
    16 ≤ budget ∧ (63 ≤ n → 512 < budget) := by omega

-- Equality of a linear panel at x,y allows translation by k=x+y
-- without changing any reading. Identification requires k=0.
omit [DecidableEq R] in
theorem noShift (read : V → R) (o : V) (zero : ∀ t, F.b t o = false)
    (cancel : ∀ x k, F.add x k = x → k = o)
    (population : F.sum (fun x => if F.q x then 1 else 0) = 120)
    (identifies : ∀ x y, F.q x → F.q y → read x = read y → x = y)
    (k : V) (same : ∀ t, read (F.add t k) = read t) : k = o := by
  by_cases h : k = o
  · exact h
  have orth := F.fourier k o
  simp [zero,h] at orth
  let I : V → Int := fun x => if F.q x then 1 else 0
  let c : Int := if F.q k then -1 else 1
  have relation (t : V) :
      c * wave F t k = 1 + ((-2) * I t) + (-2) * I (F.add t k) := by
    have guard : ¬(F.q (F.add t k) = true ∧ F.q t = true) :=
      fun p => h (cancel _ _ (identifies _ _ p.1 p.2 (same t)))
    rw [F.polar] at guard
    unfold I c wave
    rw [F.polar]
    cases v : F.q t <;> cases u : F.q k <;> cases w : F.b t k <;>
      simp [u,v,w] at guard ⊢
  have agg := congrArg F.sum (funext relation)
  change F.sum (fun t => c * wave F t k) = _ at agg
  change F.sum (fun t => wave F t k) = 0 at orth
  have pop : F.sum I = 120 := population
  have shift : F.sum (fun t => I (F.add t k)) = 120 :=
    (F.shift k I).trans pop
  rw [F.mul,orth,F.plus,F.plus,F.const,F.mul,F.mul,pop,shift] at agg
  omega

-- Conditional arithmetic of the full actor encoder. Lower four coordinates
-- x are altered by diag(c) y, which pushes one site bit into the charge.
abbrev Nibble := BitVec 4
def par (x : Nibble) := x[0] ^^ x[1] ^^ x[2] ^^ x[3]

theorem addPar (x y : Nibble) : par (x ^^^ y) = (par x ^^ par y) := by
  have rearrange (a b c d : Bool) : ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
    cases a <;> cases b <;> cases c <;> cases d <;> decide
  simp only [par,BitVec.getElem_xor]
  rw [rearrange x[0] y[0] x[1] y[1], rearrange _ _ x[2] y[2],rearrange _ _ x[3] y[3]]

theorem diag (x y c : Nibble) :
    ((x ^^^ (c &&& y)) &&& y) = ((x &&& y) ^^^ (c &&& y)) := by
  apply BitVec.eq_of_getElem_eq
  intro i h
  simp only [BitVec.getElem_xor,BitVec.getElem_and]
  cases y[i] <;> simp

theorem recover (x y c : Nibble) (hit : par (x &&& y) = true) :
    (!(par ((x ^^^ (c &&& y)) &&& y))) = par (c &&& y) := by
  rw [diag,addPar,hit]
  simp

theorem decode13 (tag : BitVec 6 → BitVec 5) (coef : BitVec 6 → Nibble)
    (y : Nibble)
    (distinct : ∀ i j, tag i = tag j →
        par (coef i &&& y) = par (coef j &&& y) → i = j)
    (i j : BitVec 6) (x z : Nibble) (hx : par (x &&& y) = true) (hz : par (z &&& y) = true)
    (same : tag i = tag j) (lift : x ^^^ (coef i &&& y) = z ^^^ (coef j &&& y)) :
    i = j ∧ x = z := by
  have eq := distinct i j same (by rw [← recover x y (coef i) hx, ← recover z y (coef j) hz,lift])
  subst j
  exact ⟨rfl,(BitVec.xor_left_inj _).mp lift⟩
#print axioms energy
#print axioms bound
#print axioms fibreBound
#print axioms site
#print axioms widths
#print axioms noShift
#print axioms recover
#print axioms decode13
end Geometry

namespace Adaptive
-- Site availability along the all-zero transcript of a linear test tree.
-- A stage whose first-one child is infeasible on a site can be removed
-- from the zero detector for that site.
variable {V : Type}
noncomputable def viable : List (V → Bool) → (V → Bool) → List (V → Bool)
  | [], _ => []
  | p::ps, S =>
    let T := fun x => S x && !(p x)
    if @decide _ (Classical.propDecidable (∃ x, S x ∧ p x)) then
       p :: viable ps T
    else viable ps T

theorem prune (ps : List (V → Bool)) (S : V → Bool) (x : V) (h : S x)
    (zero : ∀ p ∈ viable ps S, p x = false) : ∀ p ∈ ps, p x = false := by
  induction ps generalizing S with
  | nil => simp
  | cons p ps ih =>
    rw [viable] at zero
    let T := fun u => S u && !(p u)
    have step : p x = false ∧ ∀ q ∈ viable ps T, q x = false := by
      split at zero
      · exact ⟨zero p (by simp),fun q e => zero q (List.mem_cons_of_mem _ e)⟩
      · rename_i no
        refine ⟨?_,zero⟩
        by_cases g : p x
        · exact False.elim (no (by simp only [decide_eq_true_eq];exact ⟨x,h,g⟩))
        · simpa using g
    intro q e
    rcases List.mem_cons.mp e with rfl|mem
    · exact step.1
    · exact ih T (by simp [T,h,step.1]) step.2 q mem

theorem sensors (ps : List (V → Bool)) (S : V → Bool)
    (allZero : ∀ x, S x → (∀ p ∈ ps, p x = false) → False)
    (lower : ∀ l ⊆ ps, (∀ x, S x → (∀ p ∈ l, p x = false) → False) → 4 ≤ l.length)
    (sub : viable ps S ⊆ ps) : 4 ≤ (viable ps S).length := by
  apply lower _ sub
  exact fun x e h => allZero x e (prune ps S x e h)

def capacity (d : Nat) : Nat := match d with
  | 0 => 0
  | k+1 => min 63 (2^k) + capacity k
theorem nine (d : Nat) (h : 63*4 ≤ capacity d) : 9 ≤ d := by
  by_cases b : 9 ≤ d
  · exact b
  have : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 ∨ d = 5 ∨ d = 6 ∨ d = 7 ∨ d = 8 := by omega
  rcases this with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> revert h <;> decide
theorem sharp : capacity 9 = 252 ∧ capacity 8 = 189 := by decide
#print axioms prune
#print axioms sensors
#print axioms nine
end Adaptive
