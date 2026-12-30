import Protected
/- New proof. Rows are ordered by output and input blocks are grouped by
   their first use. A group may be empty. No restriction on the paid gates. -/
namespace ForkBeal
set_option autoImplicit false
set_option maxHeartbeats 1800000
variable {X Y Z I : Type} {A B C : Bank X} {m n : Nat}

def Contains (T D : Bank X) := ∀ u, T u → Free D u

theorem Contains.more {u} (h : Contains A B) (hu : Free A u) : Free B u :=
  hu.sub id h

theorem Contains.trans (ab : Contains A B) (bc : Contains B C) : Contains A C :=
  fun u hu => bc.more (ab u hu)

theorem self (A : Bank X) : Contains A A := fun _ h => .raw h

/-- A way to supply B with exactly n paid steps, in any larger circuit. -/
def Build (A : Bank X) (n : Nat) (B : Bank X) :=
  ∀ (Y I : Type) (T : Bank Y) (π : Y → X) (k : Nat) (O : I → Wire Y),
    (∀ u, A u → Free T (fun y => u (π y))) →
    (∀ D, Contains T D → (∀ u, B u → Free D (fun y => u (π y))) → Can D k O) →
    Can T (n+k) O

def WireBank (u : Wire X) : Bank X := fun w => w = u
def RawPair (A : Bank X) (B : Bank Z) : Bank (X × Z) := fun w =>
  (∃ a, A a ∧ w = fun t => a t.1) ∨ (∃ b, B b ∧ w = fun t => b t.2)

theorem Build.free (h : Contains B A) : Build A 0 B := by
  intro Y I T π k O init cont
  rw [Nat.zero_add]
  exact cont T (self T) (fun u hu => (h u hu).sub π init)

theorem Build.chain (h : Build A m B) (g : Build B n C) : Build A (m+n) C := by
  intro Y I T π k O init cont
  rw [Nat.add_assoc]
  apply h _ _ T π _ O init
  intro D td bd
  apply g _ _ D π _ O bd
  exact fun H dh ch => cont H (td.trans dh) ch

theorem Build.parallel {P Q : Bank Z} (h : Build A m B) (g : Build P n Q) :
    Build (RawPair A P) (m+n) (RawPair B Q) := by
  intro Y I T π k O init cont
  rw [Nat.add_assoc]
  apply h _ _ T (fun y => (π y).1) _ O
  · exact fun u hu => init _ (.inl ⟨u,hu,rfl⟩)
  intro D td bd
  apply g _ _ D (fun y => (π y).2) _ O
  · exact fun v hv => td.more (init _ (.inr ⟨v,hv,rfl⟩))
  intro H dh qh
  apply cont H (td.trans dh)
  rintro _ (⟨u,hu,rfl⟩|⟨v,hv,rfl⟩)
  · exact dh.more (bd _ hu)
  · exact qh _ hv

theorem Build.gate {u v} (a : Free A u) (b : Free A v) :
    Build A 1 (WireBank (change u v)) := by
  intro Y I T π k O init cont
  rw [Nat.one_add]
  apply Can.pay (a.sub π init) (b.sub π init)
  apply cont
  · exact fun _ h => .raw (.inl h)
  · rintro _ rfl
    exact .raw (.inr rfl)

theorem Build.finish {O : I → Wire X} (h : Build A n B) (t : ∀ i, Free B (O i)) :
    Can A n O := by
  apply h _ _ A id 0 O (self A)
  exact fun D _ bd => .done (fun i => (t i).sub id bd)

theorem leftWire (P : Bank Z) {u} (a : Free A u) :
    Free (RawPair A P) (fun t => u t.1) :=
  a.sub Prod.fst (fun v h => .raw (.inl ⟨v,h,rfl⟩))

theorem rightWire (P : Bank Z) {u} (a : Free A u) :
    Free (RawPair P A) (fun t => u t.2) :=
  a.sub Prod.snd (fun v h => .raw (.inr ⟨v,h,rfl⟩))

def Pool.unit : Pool Unit where
  add _ _ := ()
  size := 1
  point := ()
  pos := by decide
  sum f := f ()
  const k := (Int.one_mul k).symm
  linear _ _ := rfl
  shift _ _ := rfl

def Pool.bit : Pool Bool where
  add := Bool.xor
  size := 2
  pos := by decide
  point := false
  sum f := f false + f true
  const k := (Int.two_mul k).symm
  linear f g := by simp only; omega
  shift f v := by cases v; rfl; exact Int.add_comm _ _

def Pool.pair (P : Pool X) (Q : Pool Z) : Pool (X × Z) where
  add s t := (P.add s.1 t.1, Q.add s.2 t.2)
  size := P.size * Q.size
  point := (P.point,Q.point)
  pos := Int.mul_pos P.pos Q.pos
  sum f := P.sum (fun x => Q.sum (fun z => f (x,z)))
  const k := by simp only [P.const,Q.const,Int.mul_assoc]
  linear f g := by
    simp only [Q.linear]
    exact P.linear _ _
  shift f v := by
    have e (x : X) : Q.sum (fun z => f (P.add x v.1, Q.add z v.2)) =
        Q.sum (fun z => f (P.add x v.1,z)) := Q.shift (fun z => f (P.add x v.1,z)) _
    exact (congrArg P.sum (funext e)).trans (P.shift (fun x => Q.sum (fun z => f (x,z))) _)


theorem Pool.neg (P : Pool Z) (f : Z → Int) : P.sum (fun z => -f z) = -P.sum f := by
  have h := P.linear f (fun z => -f z)
  simp only [Int.add_right_neg,P.const,Int.mul_zero] at h
  omega

theorem Pool.scale (P : Pool Z) (f : Z → Int) (k : Int) :
    P.sum (fun z => f z * k) = P.sum f * k := by
  have step (m : Nat) : P.sum (fun z => f z * (m:Int)) = P.sum f * (m:Int) := by
    induction m with
    | zero => simp [P.const]
    | succ m ih =>
      simp only [Int.natCast_succ, Int.mul_add, Int.mul_one]
      rw [P.linear _ f,ih]
  cases k with
  | ofNat m => exact step m
  | negSucc m =>
    change P.sum (fun z => f z * -((m+1:Nat):Int)) = P.sum f * -((m+1:Nat):Int)
    simp only [Int.mul_neg,P.neg,step]

theorem bias_xor (P : Pool X) (Q : Pool Z) (f : Wire X) (g : Wire Z) :
    bias (P.pair Q) (fun t => f t.1 ^^ g t.2) = bias P f * bias Q g := by
  have s (a b : Bool) : sign (a ^^ b) = sign a * sign b := by cases a <;> cases b <;> rfl
  change P.sum (fun x => Q.sum (fun z => sign (f x ^^ g z))) = _
  have inner (x : X) :
      Q.sum (fun z => sign (f x ^^ g z)) = sign (f x) * bias Q g := by
    simp only [s,Int.mul_comm (sign (f x)),Q.scale]
    rfl
  rw [funext inner]
  exact P.scale (fun x => sign (f x)) _

theorem pairLinear {P : Pool X} {Q : Pool Z}
    (a : ∀ u, A u → Linear P u) {D : Bank Z} (b : ∀ u, D u → Linear Q u) :
    ∀ u, RawPair A D u → Linear (P.pair Q) u := by
  rintro _ (⟨u,h,rfl⟩|⟨u,h,rfl⟩) x y
  · exact a u h _ _
  · exact b u h _ _

def one (b : Bool) : Int := if b then 1 else 0
def votes (P : Pool X) (u : Wire X) := P.sum (fun x => one (u x))

theorem count_bias (P : Pool X) (u : Wire X) :
    bias P u + 2 * votes P u = P.size := by
  have e : (fun x => sign (u x) + (one (u x) + one (u x))) = (fun _ => (1:Int)) := by
    funext x
    cases u x <;> decide
  have h := congrArg P.sum e
  rw [P.linear,P.linear,P.const,Int.mul_one] at h
  unfold bias votes
  rw [Int.two_mul]
  exact h

/-- A cube with a distinguished conjunction. A cube of width d+1
    admits the conjunction in d paid steps. -/
structure Cube (d : Nat) where
  T : Type
  P : Pool T
  raw : Bank T
  lin : ∀ u, raw u → Linear P u
  size : P.size = 2^(d+1)
  all : Wire T
  weight : votes P all = 1
  gen : Build raw d (WireBank all)

def Cube.first : Cube 0 where
  T := Bool
  P := .bit
  raw := WireBank id
  lin := by rintro _ rfl _ _; rfl
  size := by decide
  all := id
  weight := rfl
  gen := Build.free (self _)

def Cube.next {d : Nat} (c : Cube d) : Cube (d+1) where
  T := c.T × Bool
  P := c.P.pair .bit
  raw := RawPair c.raw (WireBank id)
  lin := pairLinear c.lin (by rintro _ rfl _ _; rfl)
  size := by change c.P.size * 2 = _; rw [c.size,Int.pow_succ _ (d+1)]
  all t := c.all t.1 && t.2
  weight := by
    change c.P.sum (fun x => one (c.all x && false) + one (c.all x && true)) = 1
    simpa only [votes,Bool.and_false, Bool.and_true, show one false = 0 by rfl, Int.zero_add]
      using c.weight
  gen := by
    have a := c.gen.parallel (Build.free (self (WireBank (id : Wire Bool))))
    apply a.chain
    exact Build.gate (u:=fun t : c.T × Bool => c.all t.1) (v:=fun t : c.T × Bool => t.2)
      (leftWire (A:=WireBank c.all) _ (.raw rfl)) (rightWire (A:=WireBank id) (u:=id) _ (.raw rfl))

def bits : (d : Nat) → Cube d
  | 0 => Cube.first
  | d+1 => (bits d).next



def charge : List Nat → Nat
  | [] => 0
  | m :: ms => (m-1) + charge ms

theorem charge_add (xs ys : List Nat) :
    charge (xs ++ ys) = charge xs + charge ys := by
  induction xs with
  | nil => simp [charge]
  | cons x xs ih => simp only [List.cons_append,charge,ih,Nat.add_assoc]

def Exact (P : Pool X) (w : Wire X) (r : Nat) :=
  ∃ u : Int, 2^r * bias P w = P.size * (2*u+1)

theorem oddBias (P : Pool X) {d : Nat} {w : Wire X}
    (size : P.size = 2^(d+1+1)) (odd : ∃ l : Int, votes P w = 2*l+1) :
    Exact P w (d+1) := by
  obtain ⟨l,e⟩ := odd
  have b := count_bias P w
  rw [e,size,Int.pow_succ _ (d+1),Int.pow_succ _ d] at b
  refine ⟨2^d - l - 1,?_⟩
  have t : bias P w = 2 * (2*(2^d-l-1)+1) := by omega
  rw [size,Int.pow_succ _ (d+1),t,Int.mul_assoc]

theorem exact_pair {P : Pool X} {Q : Pool Z} {f : Wire X} {g : Wire Z}
    (a : Exact P f m) (b : Exact Q g n) :
    Exact (P.pair Q) (fun t => f t.1 ^^ g t.2) (m+n) := by
  obtain ⟨i,e⟩ := a
  obtain ⟨j,h⟩ := b
  refine ⟨2*i*j+i+j,?_⟩
  have o : 2*(2*i*j+i+j)+1 = (2*i+1)*(2*j+1) := by
    rw [Int.add_mul (2*i) 1, Int.mul_add (2*i) (2*j) 1,
        Int.mul_left_comm (2*i) 2 j, Int.mul_one, Int.one_mul]
    omega
  rw [bias_xor,Int.pow_add,o]
  change _ = P.size * Q.size * _
  calc
    _ = (2^m * bias P f) * (2^n * bias Q g) := by ac_rfl
    _ = _ := by rw [e,h]; ac_rfl

theorem exact_flip {P : Pool X} {f : Wire X} (e : Exact P f m) (b : Bool) :
    Exact P (fun x => b ^^ f x) m := by
  cases b with
  | false => simpa only [Bool.false_xor] using e
  | true =>
    obtain ⟨i,h⟩ := e
    refine ⟨-i-1,?_⟩
    have neg : bias P (fun x => true ^^ f x) = -bias P f := by
      have q (x : X) : sign (true ^^ f x) = -sign (f x) := by cases f x <;> rfl
      unfold bias
      simp only [q,P.neg]
    rw [neg,Int.mul_neg,h, show 2*(-i-1)+1 = -(2*i+1) by omega, Int.mul_neg]

/-- Blocks that first occur in the same requested row. -/
structure Batch where
  T : Type
  pool : Pool T
  raw : Bank T
  lin : ∀ u, raw u → Linear pool u
  shown : Bank T
  parity : Wire T
  free : Free shown parity
  sizes : List Nat
  exactMean : Exact pool parity (charge sizes)

def Batch.empty : Batch where
  T := Unit
  pool := .unit
  raw := fun _ => False
  lin := fun _ h => h.elim
  shown := fun _ => False
  parity := fun _ => false
  free := .bit _
  sizes := []
  exactMean := ⟨0,rfl⟩

def Batch.single {d : Nat} (c : Cube (d+1)) (f : Wire c.T)
    (odd : ∃ l : Int, votes c.P f = 2*l+1) : Batch where
  T := c.T
  pool := c.P
  raw := c.raw
  lin := c.lin
  shown := WireBank f
  parity := f
  free := .raw rfl
  sizes := [d+1+1]
  exactMean := oddBias _ c.size odd

def Batch.conj (d : Nat) : Batch :=
  single (bits (d+1)) (bits (d+1)).all ⟨0,(bits (d+1)).weight⟩

def Batch.pair (l r : Batch) : Batch where
  T := l.T × r.T
  pool := l.pool.pair r.pool
  raw := RawPair l.raw r.raw
  lin := pairLinear l.lin r.lin
  shown := RawPair l.shown r.shown
  parity t := l.parity t.1 ^^ r.parity t.2
  free := (leftWire _ l.free).other (rightWire _ r.free)
  sizes := l.sizes ++ r.sizes
  exactMean := by rw [charge_add]; exact exact_pair l.exactMean r.exactMean

inductive Conjunctions : Batch → Prop where
  | empty : Conjunctions .empty
  | cons (d : Nat) {b} (tail : Conjunctions b) :
      Conjunctions ((Batch.conj d).pair b)

theorem realize {b} (h : Conjunctions b) : Build b.raw (charge b.sizes) b.shown := by
  induction h with
  | empty => exact Build.free (self _)
  | @cons d b _ ih =>
    change Build (RawPair _ _) (charge ((Batch.conj d).sizes ++ b.sizes)) _
    rw [charge_add]
    exact (bits (d+1)).gen.parallel ih


/-- Each requested row is a parity of the blocks first used there,
    XOR an arbitrary free combination of earlier block values. -/
structure Panel where
  X : Type
  I : Type
  x : X
  raw : Bank X
  shown : Bank X
  out : I → Wire X
  free : ∀ i, Free shown (out i)
  sizes : List Nat

def Panel.base (x : X) (A : Bank X) : Panel where
  X := X
  I := Empty
  x := x
  raw := A
  shown := A
  out i := i.elim
  free i := i.elim
  sizes := []

def Panel.row (D : Panel) (B : Batch) (g : Wire D.X) (free : Free D.shown g) : Panel where
  X := D.X × B.T
  I := Option D.I
  x := (D.x,B.pool.point)
  raw := RawPair D.raw B.raw
  shown := RawPair D.shown B.shown
  out := pack D.out (fun t => g t.1 ^^ B.parity t.2)
  free
    | none => (leftWire _ free).other (rightWire _ B.free)
    | some i => leftWire _ (D.free i)
  sizes := D.sizes ++ B.sizes

inductive Rows (conjs : Bool) : Panel → Prop where
  | base {Y : Type} (y : Y) (T : Bank Y) : Rows conjs (.base y T)
  | row {D : Panel} (prev : Rows conjs D) (b : Batch)
      (prod : conjs = true → Conjunctions b) (g : Wire D.X) (hg : Free D.shown g) :
      Rows conjs (D.row b g hg)

def Solves (D : Panel) (n : Nat) := Can D.raw n D.out

theorem oddLower {c : Bool} {D} (h : Rows c D) :
    Lower D.raw D.out (charge D.sizes) := by
  induction h with
  | base => exact fun k _ => Nat.zero_le k
  | @row D _ b _ g hg ih =>
    intro n p
    change charge (D.sizes ++ b.sizes) ≤ n
    rw [charge_add]
    let q : Wire (D.X × b.T) := fun t => g t.1 ^^ b.parity t.2
    have lift : Can (Mix D.raw b.pool) n (pack D.out q) := by
      apply Can.sub p id id
      rintro _ (⟨u,a,rfl⟩|⟨u,a,rfl⟩)
      · exact .raw (Mix.lift (.raw a))
      · exact .raw ⟨_,u,.bit false,b.lin u a,fun _ _ => (Bool.false_xor _).symm⟩
    obtain ⟨u,mean⟩ := exact_flip b.exactMean (g D.x)
    exact protectedCost D.x ih mean lift

theorem collect {D} (h : Rows true D) :
    Build D.raw (charge D.sizes) D.shown := by
  induction h with
  | base => exact Build.free (self _)
  | @row D _ b prod g hg ih =>
    change Build _ (charge (D.sizes ++ b.sizes)) _
    rw [charge_add]
    exact ih.parallel (realize (prod rfl))

def Least (s : Nat → Prop) (r : Nat) := s r ∧ ∀ n, s n → r ≤ n

theorem optimal {D} (h : Rows true D) : Least (Solves D) (charge D.sizes) :=
  ⟨(collect h).finish D.free,oddLower h⟩

#print axioms Build.parallel
#print axioms Cube.next
#print axioms oddBias
#print axioms exact_pair
#print axioms exact_flip
#print axioms realize
#print axioms oddLower
#print axioms collect
#print axioms optimal

end ForkBeal
