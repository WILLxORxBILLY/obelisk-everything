import Obelisk

/-!
Strict handoffs plus distinct-destination mixed writes. The first receiver
sets the local field names. The second may be on either side. No gate sees
a schedule index, hidden label, comparison answer or previous input state.
-/
namespace Encounter
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
open ObeliskV6.Bridges.LiveRelay.Autonomous (put four vis)
open ObeliskV6.Bridges.LiveRelay.LegalParity (hand)
set_option maxHeartbeats 9000000
set_option maxRecDepth 5000
set_option synthInstance.maxSize 4096

structure Law where
  add : X → V → X
  id0 : ∀ u, add u 0 = u
  seen : ∀ u t, (add u t).1 = xor u.1 t
  fourth : ∀ u t, add (add (add (add u t) t) t) t = u

def control : Law := ⟨put,fun _ => rfl,vis,four⟩
-- Also instantiate the laws with a completely label-covariant disposable
-- history. Its old hidden value is never consulted by a gate.
def plain : Law where
  add u t := (xor u.1 t,u.2)
  id0 := by intro u; rcases u with ⟨a,b⟩; revert a b; decide
  seen := by intros; rfl
  fourth := by intro u; rcases u with ⟨a,b⟩; revert a b; decide

variable (k : Law)

def remove (x : X) (t : V) := k.add (k.add (k.add x t) t) t
theorem cancel (x : X) (t : V) : remove k (k.add x t) t = x ∧ k.add (remove k x t) t = x :=
  ⟨k.fourth x t,k.fourth x t⟩

def good (a b : V) := a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b
theorem facts : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b →
    let c := F a b
    c ≠ 0 ∧ c ≠ a ∧ c ≠ b ∧ F c b = a ∧ F a c = b ∧ F b c = a ∧
    F c c = c ∧ F b b = b ∧ xor c b = a ∧ xor a a = 0 := by decide +kernel
theorem zero (a : V) : xor 0 a = a := (by decide : ∀ t : V, xor 0 t = t) a

-- a,t,w,d,p belong to the first receiving field. b,u,e to the other.
-- Inputs a,b are the current visible values of the two live registers.
structure Bank where
  t : X
  u : X
  w : X
  e : X
  d : X
  p : X
  deriving DecidableEq, Repr

def blank (t u w e d p : V) : Bank := ⟨(0,t),(0,u),(0,w),(0,e),(0,d),(0,p)⟩
def enter (a b : V) (other : Bool) (s : Bank) : Bank :=
  if other then {s with u := k.add s.u (F a b)}
  else {s with t := k.add s.t (F a b)}

-- No later gate receives 'other'. First crossed answer then second.
def meet (a b : V) (s : Bank) : Bank :=
  let w := k.add s.w (F s.t.1 b)
  let e := k.add s.e (F a s.u.1)
  let p := k.add s.p (F s.t.1 b)
  let t := k.add s.t (F a e.1)
  let p := k.add p (F t.1 s.u.1)
  let d := k.add s.d (F w.1 b)
  let p := k.add p (F d.1 b)
  let d := k.add d (F a s.u.1)
  let p := k.add p (F d.1 e.1)
  ⟨t,s.u,w,e,d,p⟩

def scatter (a b : V) (s : Bank) : Bank :=
  let p := remove k s.p (F s.d.1 s.e.1)
  let d := remove k s.d (F a s.u.1)
  let p := remove k p (F d.1 b)
  let d := remove k d (F s.w.1 b)
  let p := remove k p (F s.t.1 s.u.1)
  let t := remove k s.t (F a s.e.1)
  let p := remove k p (F t.1 b)
  let e := remove k s.e (F a s.u.1)
  let w := remove k s.w (F t.1 b)
  ⟨t,s.u,w,e,d,p⟩

-- The first five operations retire the derived participants. To release
-- t,u, the answer register itself now supplies the required command.
def release (a b : V) (s : Bank) : Bank :=
  let d := remove k s.d (F a s.u.1)
  let d := remove k d (F s.w.1 b)
  let t := remove k s.t (F a s.e.1)
  let w := remove k s.w (F t.1 b)
  let e := remove k s.e (F a s.u.1)
  let t := k.add t (F s.p.1 b)
  let u := remove k s.u (F s.p.1 b)
  let t := remove k t (F a b)
  ⟨t,u,w,e,d,s.p⟩

def reopen (a b : V) (s : Bank) : Bank :=
  let t := k.add s.t (F a b)
  let u := k.add s.u (F s.p.1 b)
  let t := remove k t (F s.p.1 b)
  let e := k.add s.e (F a u.1)
  let w := k.add s.w (F t.1 b)
  let t := k.add t (F a e.1)
  let d := k.add s.d (F w.1 b)
  let d := k.add d (F a u.1)
  ⟨t,u,w,e,d,s.p⟩

def finish (a b : V) (s : Bank) := release k a b (meet k a b s)
def unfinish (a b : V) (s : Bank) := scatter k a b (reopen k a b s)
theorem reversible (a b : V) (s : Bank) :
    unfinish k a b (finish k a b s) = s ∧ finish k a b (unfinish k a b s) = s := by
  cases s
  simp only [unfinish,finish,release,meet,scatter,reopen,(cancel k _ _).1,(cancel k _ _).2,and_self]

def leave (a b : V) (other : Bool) (s : Bank) : Bank :=
  if other then {s with u := remove k s.u (F a b)}
  else {s with t := remove k s.t (F a b)}
theorem delivery (a b : V) (other : Bool) (s : Bank) :
    leave k a b other (enter k a b other s) = s ∧ enter k a b other (leave k a b other s) = s := by
  cases s; cases other <;> simp [enter,leave,(cancel k _ _).1,(cancel k _ _).2]

def mark (a b : V) (other : Bool) (p : X) :=
  if other then k.add (k.add p (F a b)) b else k.add (k.add p a) a
theorem result (a b : V) (h : good a b) (other : Bool) (p : V) :
    (mark k a b other (0,p)).1 = if other then a else 0 := by
  obtain ⟨_,_,_,_,_,_,_,_,z,y⟩ := facts a b h.1 h.2.1 h.2.2
  cases other <;> simp only [mark,Bool.false_eq_true,ite_false,ite_true,k.seen,zero,z,y]

theorem silent (v : V) : F v 0 = 0 ∧ F 0 v = 0 :=
  (by decide : ∀ x : V, F x 0 = 0 ∧ F 0 x = 0) v

theorem clean (a b : V) (h : good a b) (other : Bool) (t u w e d p : V) :
    finish k a b (enter k a b other (blank t u w e d p)) =
    {blank t u w e d p with p := mark k a b other (0,p)} := by
  obtain ⟨_,_,_,cb,ac,_,cc,bb,ca,aa⟩ := facts a b h.1 h.2.1 h.2.2
  have rid (x : X) : remove k x 0 = x := by simp only [remove,k.id0]
  cases other <;>
    simp only [finish,release,meet,enter,blank,mark,Bool.false_eq_true,ite_false,ite_true,
      (cancel k _ _).1,k.id0,rid,k.seen,zero,
      (silent _).1,(silent _).2,cb,ac,cc,bb,ca,aa]

-- Actual handoff from a full register into a vacant one. The held register
-- is only read. The first transfer leaves no saved input pair.
def hop (b : V) (s : X × X) : X × X :=
  let new := k.add s.2 (F s.1.1 b)
  (remove k s.1 (F new.1 b),new)

def back (b : V) (s : X × X) : X × X :=
  let old := k.add s.1 (F s.2.1 b)
  (old,remove k s.2 (F old.1 b))

theorem hopInv (b : V) (s : X × X) :
    back k b (hop k b s) = s ∧ hop k b (back k b s) = s := by
  cases s
  simp only [hop,back,(cancel k _ _).1,(cancel k _ _).2,and_self]

theorem vacate (x : X) (b h : V) (ok : good x.1 b) :
    (hop k b (x,(0,h))).1.1 = 0 ∧
    (hop k b (x,(0,h))).2.1 = F x.1 b ∧ good (F x.1 b) b := by
  obtain ⟨nc,_,nb,cb,_⟩ := facts x.1 b ok.1 ok.2.1 ok.2.2
  have z : ∀ t : V, xor (xor (xor t t) t) t = 0 := by decide
  simp only [hop,k.seen,zero,remove,cb,z,good,nc,nb,ok.2.1,ne_eq,not_false_eq_true,and_self]
  
-- The same two inputs recover the opening register using another
-- positive transfer. No tape of previous operations is consulted.
theorem positiveReturn (b : V) (s : X × X) :
    (hop k b (hop k b s).swap).swap = s := by
  cases s
  simp only [hop,Prod.swap,(cancel k _ _).1,(cancel k _ _).2]

structure All where
  x : X
  y : X
  next : X
  bank : Bank
  deriving DecidableEq, Repr

def start (x y : X) (h t u w e d p : V) : All :=
  ⟨x,y,(0,h),blank t u w e d p⟩

def openPair (s : All) : All :=
  let z := hop k s.y.1 (s.x,s.next)
  {s with x := z.1, next := z.2}

def closePair (s : All) : All :=
  let z := hop k s.y.1 (s.next,s.x)
  {s with x := z.2, next := z.1}

def run (other : Bool) (s : All) : All :=
  let z := openPair k s
  closePair k {z with bank := finish k z.next.1 z.y.1 (enter k z.next.1 z.y.1 other z.bank)}

def undo (other : Bool) (s : All) : All :=
  let z := openPair k s
  closePair k {z with bank := leave k z.next.1 z.y.1 other (unfinish k z.next.1 z.y.1 z.bank)}

theorem roundTrip (s : All) (other : Bool) :
    undo k other (run k other s) = s ∧ run k other (undo k other s) = s := by
  cases s
  simp only [undo,run,openPair,closePair,hop,(cancel k _ _).1,(cancel k _ _).2,
    (reversible k _ _ _).1,(reversible k _ _ _).2,(delivery k _ _ _ _).1,
    (delivery k _ _ _ _).2,and_self]

theorem restored (x y : X) (ok : good x.1 y.1) (other : Bool)
    (h t u w e d p : V) :
    run k other (start x y h t u w e d p) =
      ⟨x,y,(0,h),{blank t u w e d p with
        p := mark k (F x.1 y.1) y.1 other (0,p)}⟩ := by
  obtain ⟨_,hb,ok'⟩ := vacate k x y.1 h ok
  have r := positiveReturn k y.1 (x,(0,h))
  simp only [run,start,openPair,closePair]
  rw [hb,clean k _ _ ok']
  simp only [Prod.swap] at r
  exact congrArg (fun z : X × X => All.mk z.1 y z.2 {blank t u w e d p with
    p := mark k (F x.1 y.1) y.1 other (0,p)}) r

-- The causal paths below use the supplied guarded handoff itself.
-- L denotes the field that received the first result. No rule names
-- a particular physical field. The two histories share the first two moves.
abbrev Pair := V × V
def advance (p : Pair) (l : Bool) := hand p.1 p.2 l
def follow (p : Pair) (s : List Bool) := s.foldl advance p
def pathX (other : Bool) : List Bool :=
  if other then [true,false,false,true] else [true,true]
def pathY (other : Bool) : List Bool :=
  if other then [true,false,true] else [true,true,true,true]
def mix (p : Pair) := F p.1 p.2
def cross (p q : Pair) : V × V := (F p.1 q.2,F q.1 p.2)
def question (x y : V) (other : Bool) : Bool :=
  let z := cross (follow (x,y) (pathX other)) (follow (x,y) (pathY other))
  z.1 == z.2

theorem paths : ∀ x y : V, x ≠ 0 → y ≠ 0 → x ≠ y → ∀ o : Bool,
    let a := F x y
    let p := follow (x,y) (pathX o)
    let q := follow (x,y) (pathY o)
    p = (x,y) ∧ q = (if o then (y,x) else (x,y)) ∧
    mix p = a ∧ mix q = a ∧
    cross p q = (if o then (x,y) else (a,a)) ∧ question x y o = !o := by decide +kernel

-- Operational audit. These are the two actual pulse pairs entering p.
-- Idle signals contribute no command. The two rows never fire together.
def pulses (a b : V) (s : Bank) : (V × V) × (V × V) :=
  let w := k.add s.w (F s.t.1 b)
  let e := k.add s.e (F a s.u.1)
  let t := k.add s.t (F a e.1)
  let d := k.add s.d (F w.1 b)
  let f := k.add d (F a s.u.1)
  ((F s.t.1 b,F t.1 s.u.1),(F d.1 b,F f.1 e.1))

theorem actualCross (x y : V) (ok : good x y) (o : Bool) (t u w e d p : V) :
    let a := F x y
    let z := cross (follow (x,y) (pathX o)) (follow (x,y) (pathY o))
    pulses k a y (enter k a y o (blank t u w e d p)) =
      if o then ((0,z.1),(0,z.2)) else ((z.1,0),(z.2,0)) := by
  obtain ⟨nc,_,nb,cy,_⟩ := facts x y ok.1 ok.2.1 ok.2.2
  obtain ⟨_,_,_,cb,ac,_,cc,bb,_⟩ := facts (F x y) y nc ok.2.1 nb
  rw [cy] at ac cc
  have eq := (paths x y ok.1 ok.2.1 ok.2.2 o).2.2.2.2.1
  dsimp only
  rw [eq]
  cases o <;> simp only [pulses,blank,enter,Bool.false_eq_true,ite_false,ite_true,
    k.seen,k.id0,zero,(silent _).1,(silent _).2,ac,cc,bb,cy]

theorem observe (x y : X) (ok : good x.1 y.1) (o : Bool)
    (h t u w e d p : V) :
    ((run k o (start x y h t u w e d p)).bank.p.1 == 0) = question x.1 y.1 o := by
  rw [restored k x y ok]
  have ok' := (vacate k x y.1 h ok).2.2
  have q := (paths x.1 y.1 ok.1 ok.2.1 ok.2.2 o).2.2.2.2.2
  change ((mark k (F x.1 y.1) y.1 o (0,p)).1 == 0) = _
  rw [result k _ _ ok',q]
  cases o <;> simp [ok'.1]

-- The actual history wire sees these same contacts in their causal order.
-- Zero is a quiet command. None of the sources reads the history wire.
def taps (x y : V) (s : Bank) : List V :=
  let a := F x y
  let w := k.add s.w (F s.t.1 y)
  let d := k.add s.d (F w.1 y)
  let f := k.add d (F a s.u.1)
  [a,F a y,F s.t.1 y,F a s.u.1,F w.1 y,F d.1 y,F f.1 s.u.1]

def events (x y : V) (o : Bool) (t u w e d p : V) :=
  (taps k x y (enter k (F x y) y o (blank t u w e d p))).filter (· != 0)

def story (p : Pair) : List Bool → List V
  | [] => [mix p]
  | r::rs => mix p :: story (advance p r) rs

theorem traceLaw : ∀ x y : V, x ≠ 0 → y ≠ 0 → x ≠ y → ∀ o : Bool,
    let a := F x y
    story (x,y) (pathY o) = if o then [a,x,y,a] else [a,x,a,x,a] := by decide +kernel

theorem recorded (x y : V) (ok : good x y) (o : Bool) (t u w e d p : V) :
    events k x y o t u w e d p = story (x,y) (pathY o) := by
  obtain ⟨nc,_,nb,cy,_,_,_,_,_,_⟩ := facts x y ok.1 ok.2.1 ok.2.2
  obtain ⟨_,_,_,_,ac,bc,_,_,_⟩ := facts (F x y) y nc ok.2.1 nb
  rw [cy] at ac bc
  rw [traceLaw x y ok.1 ok.2.1 ok.2.2 o]
  cases o <;> simp [events,taps,blank,enter,k.seen,k.id0,zero,
    (silent _).1,(silent _).2,ac,bc,cy,ok.1,ok.2.1,nc]

-- Mirrored physical executions give the same comparison.
theorem mirror : ∀ x y : V, x ≠ 0 → y ≠ 0 → x ≠ y → ∀ o : Bool,
    let p := follow (y,x) ((pathX o).map Bool.not)
    let q := follow (y,x) ((pathY o).map Bool.not)
    p = (follow (x,y) (pathX o)).swap ∧ q = (follow (x,y) (pathY o)).swap ∧
    cross p q = (cross (follow (x,y) (pathX o)) (follow (x,y) (pathY o))).swap :=
  by decide +kernel

-- The target is fixed before choosing any representation of stored history.
namespace Selection
open ObeliskV6.Bridges.ExchangeSelectors
open Joint Return
open ObeliskV6.Bridges.LiveRelay
open React.Formation (key)

abbrev Frame := {v : Key × Key × Key // Privilege.perm v.1 v.2.1 v.2.2}
abbrev Trial := Frame × Bool
def words (i j k : Key) (o : Bool) : Path :=
  if o then [k,i,j,k] else [k,j,k,j,k]
def word (s : Trial) := words s.1.val.1 s.1.val.2.1 s.1.val.2.2 s.2
def ask (s : Trial) := question (key s.1.val.2.1) (key s.1.val.1) s.2
def record (m : Machine) (z : X) (s : Trial) := Joint.actual m z (word s)
def both (m : Machine) (z : X) (s : Trial) := (s.1,record m z s)

theorem labels : ∀ i j k : Key, i ≠ j → i ≠ k → j ≠ k →
    key j ≠ 0 ∧ key i ≠ 0 ∧ key j ≠ key i ∧ F (key j) (key i) = key k ∧
    ∀ o, (words i j k o).reverse.map key = story (key j,key i) (pathY o) ∧
      LegalParity.legal k (words i j k o) ∧ During.parity (words i j k o) = !o :=
  by decide +kernel

theorem linked (s : Trial) :
    ask s = (!s.2) ∧ During.parity (word s) = (!s.2) ∧
    LegalParity.legal s.1.val.2.2 (word s) ∧
    ∀ t u w e d p, events k (key s.1.val.2.1) (key s.1.val.1) s.2 t u w e d p =
      (word s).reverse.map key := by
  rcases s with ⟨⟨⟨i,j,l⟩,ij,il,jl⟩,o⟩
  obtain ⟨a,b,c,_,q⟩ := labels i j l ij il jl
  exact ⟨(paths _ _ a b c o).2.2.2.2.2,(q o).2.2,(q o).2.1,fun t u w e d p =>
    (recorded k _ _ ⟨a,b,c⟩ o t u w e d p).trans (q o).1.symm⟩

variable {m : Machine} {z : X}

theorem forces (r : Privilege.Reuse m z) (h : Reads (both m z) ask) : m.Regular := by
  have fib := (Obelisk.recovery_iff_constant_on_fibres (both m z) ask).mp h
  have neq (i j l : Key) (ij : i ≠ j) (il : i ≠ l) (jl : j ≠ l)
      (e : Joint.actual m z [i] = Joint.actual m z [j,l]) : False := by
    let f : Frame := ⟨(i,j,l),ij,il,jl⟩
    have same : record m z (f,true) = record m z (f,false) :=
      congrArg (Privilege.step m l) (Privilege.shift r e [j,l])
    have eq := fib (f,true) (f,false) (Prod.ext rfl same)
    rw [(linked control (f,true)).1,(linked control (f,false)).1] at eq
    exact Bool.false_ne_true eq
  have test (i j l : Key) (ij : i ≠ j) (il : i ≠ l) (jl : j ≠ l) :
      Privilege.Pass m z i j l :=
    (Privilege.decode _ _ _ _).mpr ⟨neq i j l ij il jl,neq i l j il ij (Ne.symm jl)⟩
  exact (Privilege.classification r).2.1.mp ⟨test _ _ _ (by decide) (by decide) (by decide),
    test _ _ _ (by decide) (by decide) (by decide),
    test _ _ _ (by decide) (by decide) (by decide)⟩

theorem exactTest (r : Privilege.Reuse m z) :
    (Reads (record m z) ask ↔ m.Regular) ∧ (Reads (both m z) ask ↔ m.Regular) := by
  have sufficient (reg : m.Regular) : Reads (record m z) ask := by
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u v e
    have eq := (Obelisk.recovery_iff_constant_on_fibres (Joint.actual m z) During.parity).mp
      ((During.parityIff r).mpr reg) (word u) (word v) e
    rw [(linked control u).2.1,(linked control v).2.1] at eq
    exact (linked control u).1.trans (eq.trans (linked control v).1.symm)
  have more (h : Reads (record m z) ask) : Reads (both m z) ask :=
    (Obelisk.recovery_iff_constant_on_fibres _ _).mpr fun u v e =>
      (Obelisk.recovery_iff_constant_on_fibres _ _).mp h u v (congrArg Prod.snd e)
  exact ⟨⟨fun h => forces r (more h),sufficient⟩,⟨forces r,fun q => more (sufficient q)⟩⟩

theorem minimum (r : Privilege.Reuse m z) (bad : ¬m.Regular) :
    Reads (fun s => (record m z s,s.2)) ask ∧
    ∃ f : Frame, record m z (f,true) = record m z (f,false) ∧
    ∀ (T : Type) (extra : Trial → T), Reads (fun s => (both m z s,extra s)) ask →
      extra (f,true) ≠ extra (f,false) := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u v e
    rw [(linked control u).1,(linked control v).1,show u.2 = v.2 from (Prod.mk.inj e).2]
  · have col : ∃ f : Frame, record m z (f,true) = record m z (f,false) := by
      apply Classical.byContradiction
      intro h
      apply bad
      apply forces r
      apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      rintro ⟨f,o⟩ ⟨g,b⟩ e
      have same : f = g := congrArg Prod.fst e
      subst g
      have eq : record m z (f,o) = record m z (f,b) := congrArg Prod.snd e
      cases o <;> cases b
      · rfl
      · exact (h ⟨f,eq.symm⟩).elim
      · exact (h ⟨f,eq⟩).elim
      · rfl
    obtain ⟨f,eq⟩ := col
    refine ⟨f,eq,?_⟩
    intro T extra h same
    have a := (Obelisk.recovery_iff_constant_on_fibres
      (fun s => (both m z s,extra s)) ask).mp h (f,true) (f,false)
      (Prod.ext (Prod.ext rfl eq) same)
    rw [(linked control (f,true)).1,(linked control (f,false)).1] at a
    exact Bool.false_ne_true a
end Selection

-- Even the original active pair (in its visible coordinates) need not be
-- simultaneously reproduced in two places to evaluate the same predicate.
-- This reduced implementation computes the observable directly. It does
-- not claim to materialize two distinct terminal pairs.
def reduced (a b : V) (s : Bank) : Bank :=
  let d := k.add s.d (F a s.u.1)
  let p := k.add s.p (F d.1 s.u.1)
  let d := remove k d (F a s.u.1)
  let t := k.add s.t (F p.1 b)
  let u := remove k s.u (F p.1 b)
  let t := remove k t (F a b)
  {s with t := t, u := u, d := d, p := p}

def unreduce (a b : V) (s : Bank) : Bank :=
  let t := k.add s.t (F a b)
  let u := k.add s.u (F s.p.1 b)
  let t := remove k t (F s.p.1 b)
  let d := k.add s.d (F a u.1)
  let p := remove k s.p (F d.1 u.1)
  let d := remove k d (F a u.1)
  {s with t := t, u := u, d := d, p := p}

theorem reducedInv (a b : V) (s : Bank) :
    unreduce k a b (reduced k a b s) = s ∧ reduced k a b (unreduce k a b s) = s := by
  cases s
  simp only [unreduce,reduced,(cancel k _ _).1,(cancel k _ _).2,and_self]

-- This pass leaves no secondary trace on the output. The sole surviving
-- command is exactly the seed result when the two crossed replies differ.
theorem small (a b : V) (ok : good a b) (o : Bool) (t u w e d p : V) :
    reduced k a b (enter k a b o (blank t u w e d p)) =
      {blank t u w e d p with p := if o then k.add (0,p) a else (0,p)} := by
  obtain ⟨_,_,_,_,ac,bc,_⟩ := facts a b ok.1 ok.2.1 ok.2.2
  have rid (x : X) : remove k x 0 = x := by simp only [remove,k.id0]
  cases o <;>
    simp only [reduced,enter,blank,Bool.false_eq_true,ite_false,ite_true,
      (cancel k _ _).1,k.id0,rid,k.seen,zero,(silent _).1,(silent _).2,ac,bc]

def compact (o : Bool) (s : All) : All :=
  let z := openPair k s
  closePair k {z with bank := reduced k z.next.1 z.y.1 (enter k z.next.1 z.y.1 o z.bank)}

theorem compactResult (x y : X) (ok : good x.1 y.1) (o : Bool)
    (h t u w e d p : V) :
    compact k o (start x y h t u w e d p) =
      ⟨x,y,(0,h),{blank t u w e d p with
        p := if question x.1 y.1 o then (0,p) else k.add (0,p) (F x.1 y.1)}⟩ := by
  obtain ⟨_,hb,ok'⟩ := vacate k x y.1 h ok
  have r := positiveReturn k y.1 (x,(0,h))
  simp only [compact,start,openPair,closePair]
  rw [hb,small k _ _ ok',(paths x.1 y.1 ok.1 ok.2.1 ok.2.2 o).2.2.2.2.2]
  simp only [Prod.swap] at r
  cases o <;> rw [(Prod.mk.inj r).1,(Prod.mk.inj r).2] <;> rfl

-- Forgetting the choice after entry is reversible on the two attained
-- input classes exactly if some output still distinguishes the replies.
def loanRecord (s : All) := (s.x,s.y,s.next,s.bank.t,s.bank.u,s.bank.w,s.bank.e,s.bank.d)
def readSignal (s : All) := s.bank.p.1 == 0

theorem erasure (x y : X) (ok : good x.1 y.1) (h t u w e d p : V) :
    let s := start x y h t u w e d p
    let r := fun o => loanRecord (run k o s)
    let q := question x.1 y.1
    ¬ Reads r q ∧ Reads (fun o => (r o,readSignal (run k o s))) q ∧
    ∀ (Z : Type) (tag : Bool → Z), Reads (fun o => (r o,tag o)) q → tag true ≠ tag false := by
  intro s r q
  have eq : r true = r false := by unfold r s; rw [restored k x y ok,restored k x y ok]; rfl
  have ne : q true ≠ q false := by
    unfold q
    rw [(paths x.1 y.1 ok.1 ok.2.1 ok.2.2 true).2.2.2.2.2,
      (paths x.1 y.1 ok.1 ok.2.1 ok.2.2 false).2.2.2.2.2]
    decide
  refine ⟨fun a => ne ((Obelisk.recovery_iff_constant_on_fibres r q).mp a true false eq),
    (Obelisk.recovery_iff_constant_on_fibres _ _).mpr ?_,?_⟩
  · intro i j z
    have same : readSignal (run k i s) = readSignal (run k j s) := congrArg Prod.snd z
    unfold readSignal s at same
    rw [observe k x y ok,observe k x y ok] at same
    exact same
  · intro Z tag a e'
    exact ne ((Obelisk.recovery_iff_constant_on_fibres (fun o => (r o,tag o)) q).mp a
      true false (Prod.ext eq e'))

-- The two admission routes arise from a single side-blind rule if all
-- present active pairs have some enabled handoff, the rule sees just that
-- pair, and its predicates are built from the indicated expressions.
namespace Access
open Obelisk.Readings.MixedWrites.Persistent (route)
inductive Term where
  | l | r | empty
  | mixed (u v : Term)
  | sum (u v : Term)
def val (x y : V) : Term → V
  | .l => x
  | .r => y
  | .empty => 0
  | .mixed u v => F (val x y u) (val x y v)
  | .sum u v => xor (val x y u) (val x y v)
inductive Test where
  | eq (u v : Term)
  | neg (p : Test)
  | both (p q : Test)
def test (x y : V) : Test → Bool
  | .eq u v => val x y u == val x y v
  | .neg p => !test x y p
  | .both p q => test x y p && test x y q

theorem cov : ∀ t a b : V, route t (F a b) = F (route t a) (route t b) ∧
    route t (xor a b) = xor (route t a) (route t b) ∧
    (route t a == route t b) = (a == b) ∧ route t 0 = 0 := by decide +kernel

theorem natural (u : Term) (x y t : V) : val (route t x) (route t y) u = route t (val x y u) := by
  induction u with
  | l | r => rfl
  | empty => exact (cov t x y).2.2.2.symm
  | mixed a b i j => rw [val,i,j,val,(cov t _ _).1]
  | sum a b i j => rw [val,i,j,val,(cov t _ _).2.1]

theorem blind (p : Test) (x y t : V) :
    test (route t x) (route t y) p = test x y p := by
  induction p with
  | eq a b => rw [test,natural,natural,(cov t _ _).2.2.1]; rfl
  | neg a i => rw [test,i]; rfl
  | both a b i j => rw [test,i,j]; rfl

theorem exchange (p : Test) (x y : V) (ok : good x y) : test x y p = test y x p := by
  have z := blind p x y (F x y)
  have swap := (by decide +kernel : ∀ i j : V, i ≠ 0 → j ≠ 0 → i ≠ j →
    route (F i j) i = j ∧ route (F i j) j = i) x y ok.1 ok.2.1 ok.2.2
  rw [swap.1,swap.2] at z
  exact z.symm

-- Each field asks the same test, with itself first.
theorem bothOrNeither (p : Test) (x y : V) (ok : good x y) :
    ((test x y p || test y x p) = true ↔ test x y p = true ∧ test y x p = true) ∧
    (test x y p != test y x p) = false := by
  rw [exchange p x y ok]
  cases test y x p <;> decide

-- The relation to the first recipient is a genuine additional input if
-- a single run must be selected deterministically.
theorem noSelector (pick : V → V → Bool)
    (neutral : ∀ x y t, pick (route t x) (route t y) = pick x y)
    (side : ∀ x y, good x y → pick y x = !pick x y) : False := by
  have h := neutral 1 2 3
  change pick 2 1 = pick 1 2 at h
  rw [side 1 2 (by unfold good; decide)] at h
  exact (by decide : ∀ b : Bool, (!b) ≠ b) _ h

end Access

-- Two reflected instances of the fixed gate network. A lane is indexed
-- by its *receiving* field. Its u,e registers reside in the other field.
-- In each lane x is the old site and next is the incoming site.
namespace Twin
structure Lane where
  x : X
  next : X
  bank : Bank
  deriving DecidableEq, Repr
abbrev Device := Lane × Lane

def ready (s : Lane) := s.next.1 = 0 ∧ s.bank.t.1 = 0 ∧ s.bank.u.1 = 0 ∧
  s.bank.w.1 = 0 ∧ s.bank.e.1 = 0 ∧ s.bank.d.1 = 0 ∧ s.bank.p.1 = 0

def launch (l r : Lane) : Lane :=
  let z := hop k r.x.1 (l.x,l.next)
  {l with x := z.1, next := z.2}
def dock (l r : Lane) : Lane :=
  let z := hop k r.x.1 (l.next,l.x)
  {l with x := z.2, next := z.1}
def transfer (left : Bool) (s : Device) : Device :=
  if left then (launch k s.1 s.2,s.2) else (s.1,launch k s.2 s.1)
def retrieve (left : Bool) (s : Device) : Device :=
  if left then (dock k s.1 s.2,s.2) else (s.1,dock k s.2 s.1)

-- Each lane sees only its own arriving site and the opposite old site.
-- Two physical inputs, each the destination of an actual handoff.
def lane (l r : Lane) (f : V → V → Bank → Bank) : Lane :=
  {l with bank := f l.next.1 r.x.1 l.bank}
def arrival (left : Bool) (s : Device) : Device :=
  (lane s.1 s.2 (fun a b => enter k a b (!left)),
   lane s.2 s.1 (fun a b => enter k a b left))
def withdraw (left : Bool) (s : Device) : Device :=
  (lane s.1 s.2 (fun a b => leave k a b (!left)),
   lane s.2 s.1 (fun a b => leave k a b left))
def compute (s : Device) : Device :=
  (lane s.1 s.2 (finish k),lane s.2 s.1 (finish k))
def uncompute (s : Device) : Device :=
  (lane s.1 s.2 (unfinish k),lane s.2 s.1 (unfinish k))

theorem transfers (i : Bool) (s : Device) :
    retrieve k i (transfer k i s) = s ∧ transfer k i (retrieve k i s) = s := by
  rcases s with ⟨⟨x,y,z⟩,⟨u,v,w⟩⟩
  cases i <;> simp only [retrieve,transfer,dock,launch,hop,Bool.false_eq_true,ite_false,ite_true,
    (cancel k _ _).1,(cancel k _ _).2,and_self]

-- Simply returning both sides in sequence would reactivate the second
-- old site. Instead restore both roots, recording which lane participated.
def commit (l r : Lane) : Lane :=
  let z := F l.next.1 r.x.1
  {l with x := k.add l.x z, bank := {l.bank with p := k.add l.bank.p z}}
def uncommit (l r : Lane) : Lane :=
  let z := F l.next.1 r.x.1
  {l with x := remove k l.x z, bank := {l.bank with p := remove k l.bank.p z}}

-- The output now names one of the active labels in the participating
-- lane and is vacant in the other lane. F(p,F(p,q)) gates the command q
-- exactly by occupancy of p. The two right-side loans u and e are reused.
def gate (l r : Lane) : V :=
  let u := k.add l.bank.u (F l.x.1 r.x.1)
  let e := k.add l.bank.e (F l.bank.p.1 u.1)
  F l.bank.p.1 e.1

def discharge (l r : Lane) : Lane :=
  {l with next := remove k l.next (gate k l r)}
def refill (l r : Lane) : Lane :=
  {l with next := k.add l.next (gate k l r)}

-- Expanded physical implementation, including return of the gate loans.
def expand (l r : Lane) : Lane :=
  let a := F l.x.1 r.x.1
  let u := k.add l.bank.u a
  let b := F l.bank.p.1 u.1
  let e := k.add l.bank.e b
  let n := remove k l.next (F l.bank.p.1 e.1)
  let clearedE := remove k e (F l.bank.p.1 u.1)
  let clearedU := remove k u (F l.x.1 r.x.1)
  {l with next := n, bank := {l.bank with u := clearedU,e := clearedE}}
theorem expanded (l r : Lane) : expand k l r = discharge k l r := by
  simp only [expand,discharge,gate,(cancel k _ _).1]

def commitBoth (s : Device) : Device :=
  let l := commit k s.1 s.2
  (l,commit k s.2 l)
def uncommitBoth (s : Device) : Device :=
  let r := uncommit k s.2 s.1
  (uncommit k s.1 r,r)
def clearBoth (s : Device) : Device := (discharge k s.1 s.2,discharge k s.2 s.1)
def fillBoth (s : Device) : Device := (refill k s.1 s.2,refill k s.2 s.1)

def finishBoth (s : Device) := clearBoth k (commitBoth k (compute k s))
def inverse (s : Device) := uncompute k (uncommitBoth k (fillBoth k s))
def arrivals (i j : Bool) (s : Device) := arrival k j (transfer k i s)
def net (i j : Bool) (s : Device) := finishBoth k (arrivals k i j s)

theorem fixedInverse (s : Device) :
    inverse k (finishBoth k s) = s ∧ finishBoth k (inverse k s) = s := by
  have c (z : Device) :
      uncompute k (compute k z) = z ∧ compute k (uncompute k z) = z := by
    simp only [compute,uncompute,lane,(reversible k _ _ _).1,(reversible k _ _ _).2,and_self]
  have u (z : Device) :
      uncommitBoth k (commitBoth k z) = z ∧ commitBoth k (uncommitBoth k z) = z := by
    simp only [commitBoth,uncommitBoth,commit,uncommit,(cancel k _ _).1,(cancel k _ _).2,and_self]
  have g (z : Device) : fillBoth k (clearBoth k z) = z ∧ clearBoth k (fillBoth k z) = z := by
    simp only [clearBoth,fillBoth,discharge,refill,gate,(cancel k _ _).1,(cancel k _ _).2,and_self]
  simp only [inverse,finishBoth,(g _).1,(g _).2,(u _).1,(u _).2,(c _).1,(c _).2,and_self]

theorem bothInv (i j : Bool) (s : Device) :
    let inv := fun v => retrieve k i (withdraw k j (inverse k v))
    inv (net k i j s) = s ∧ net k i j (inv s) = s := by
  have r (z : Device) :
      withdraw k j (arrival k j z) = z ∧ arrival k j (withdraw k j z) = z := by
    simp only [withdraw,arrival,lane,(delivery k _ _ _ _).1,(delivery k _ _ _ _).2,and_self]
  simp only [net,arrivals,(transfers k _ _).1,(transfers k _ _).2,
    (r _).1,(r _).2,(fixedInverse k _).1,(fixedInverse k _).2,and_self]

def prep (l : Lane) : Lane :=
  ⟨l.x,(0,l.next.2),blank l.bank.t.2 l.bank.u.2 l.bank.w.2 l.bank.e.2 l.bank.d.2 l.bank.p.2⟩
def base (l r : Lane) : Device := (prep l,prep r)
def work (l r : Lane) (o : Bool) : Lane :=
  let a := F l.x.1 r.x.1
  let z := prep l
  ⟨remove k l.x l.x.1,k.add z.next a,{z.bank with p := mark k a r.x.1 o z.bank.p}⟩
def tagged (l r : Lane) (o : Bool) : Lane :=
  let a := F l.x.1 r.x.1
  let z := prep l
  {z with bank := {z.bank with p := k.add (mark k a r.x.1 o z.bank.p) l.x.1}}

theorem awake (l r : Lane) (ok : good l.x.1 r.x.1) (o : Bool) :
    let s := launch k (prep l) (prep r)
    lane (lane s (prep r) (fun a b => enter k a b o)) (prep r) (finish k) = work k l r o := by
  obtain ⟨_,_,ok'⟩ := vacate k l.x r.x.1 l.next.2 ok
  obtain ⟨_,_,_,ab,_⟩ := facts l.x.1 r.x.1 ok.1 ok.2.1 ok.2.2
  simp only [lane,launch,prep,hop,work,k.seen,zero,ab,clean k _ _ ok']
  rfl

theorem idle (l r : Lane) (o : Bool) :
    lane (lane (prep l) r (fun a b => enter k a b o)) r (finish k) = prep l := by
  have rid (x : X) : remove k x 0 = x := by simp only [remove,k.id0]
  cases o <;> simp only [lane,prep,blank,finish,enter,meet,release,Bool.false_eq_true,
    ite_false,ite_true,(silent _).1,(silent _).2,k.id0,rid]

theorem firstHalf (l r : Lane) (ok : good l.x.1 r.x.1) (j : Bool) :
    compute k (arrivals k true j (base l r)) = (work k l r (!j),prep r) ∧
    compute k (arrivals k false j (base r l)) = (prep r,work k l r j) := by
  let a := launch k (prep l) (prep r)
  exact ⟨Prod.ext (awake k l r ok (!j)) (idle k r a j),
         Prod.ext (idle k r a (!j)) (awake k l r ok j)⟩

theorem still (l r : Lane) : commit k (prep l) r = prep l := by
  simp only [commit,prep,(silent _).2,k.id0]

theorem returnOld (l r : Lane) (ok : good l.x.1 r.x.1) (o : Bool) :
    let z := tagged k l r o
    commit k (work k l r o) (prep r) = {z with next := k.add (prep l).next (F l.x.1 r.x.1)} := by
  obtain ⟨_,_,_,ab,_⟩ := facts l.x.1 r.x.1 ok.1 ok.2.1 ok.2.2
  simp only [commit,work,tagged,prep,k.seen,zero,ab,(cancel k _ _).2]

theorem tag (l r : Lane) (ok : good l.x.1 r.x.1) (o : Bool) :
    (tagged k l r o).bank.p.1 = if o then r.x.1 else l.x.1 := by
  obtain ⟨_,_,ok'⟩ := vacate k l.x r.x.1 l.next.2 ok
  have h := result k _ _ ok' o l.bank.p.2
  have alt : xor (F l.x.1 r.x.1) l.x.1 = r.x.1 :=
    (by decide +kernel : ∀ x y : V, x ≠ 0 → y ≠ 0 → x ≠ y → xor (F x y) x = y)
      _ _ ok.1 ok.2.1 ok.2.2
  change (k.add (mark k (F l.x.1 r.x.1) r.x.1 o (0,l.bank.p.2)) l.x.1).1 = _
  rw [k.seen,h]
  cases o
  · exact zero _
  · exact alt

theorem gateLaw (l r : Lane) (hu : l.bank.u.1 = 0) (he : l.bank.e.1 = 0) :
    gate k l r = if l.bank.p.1 = 0 then 0 else F l.x.1 r.x.1 := by
  have rule : ∀ p a : V, F p (F p a) = if p = 0 then 0 else a := by decide +kernel
  simp only [gate,k.seen,hu,he,zero,rule]

theorem waitLane (l r : Lane) : discharge k (prep l) r = prep l := by
  have h : remove k (prep l).next 0 = (prep l).next := by simp only [remove,k.id0]
  unfold discharge
  rw [gateLaw k _ _ rfl rfl,ite_eq_left (show (prep l).bank.p.1 = 0 from rfl),h]

theorem activeLane (l r : Lane) (ok : good l.x.1 r.x.1) (o : Bool) :
    let z := tagged k l r o
    discharge k {z with next := k.add (prep l).next (F l.x.1 r.x.1)} (prep r) = z := by
  have live : (tagged k l r o).bank.p.1 ≠ 0 := by
    rw [tag k l r ok]
    cases o
    · exact ok.1
    · exact ok.2.1
  dsimp only [discharge]
  rw [gateLaw k _ _ rfl rfl,ite_eq_right live]
  exact congrArg (fun v => {(tagged k l r o) with next := v})
    (cancel k (prep l).next (F l.x.1 r.x.1)).1

theorem twinReturn (l r : Lane) (ok : good l.x.1 r.x.1) (j : Bool) :
    net k true j (base l r) = (tagged k l r (!j),prep r) ∧
    net k false j (base r l) = (prep r,tagged k l r j) := by
  unfold net finishBoth
  rw [(firstHalf k l r ok j).1,(firstHalf k l r ok j).2]
  simp only [commitBoth,still,returnOld k l r ok,clearBoth,waitLane,activeLane k l r ok,and_self]
def signal (s : Device) := (s.1.bank.p.1,s.2.bank.p.1)
def read (s : Device) :=
  (s.1.bank.p.1 == s.1.x.1) || (s.2.bank.p.1 == s.2.x.1)
abbrev Choice := Bool × Bool
def code (x y : V) (b : Choice) : V × V :=
  let v := if b.2 then x else y
  if b.1 then (v,0) else (0,v)
def stop (l r : Lane) (b : Choice) :=
  net k b.1 b.2 (base l r)
def cut (l r : Lane) (b : Choice) :=
  arrivals k b.1 b.2 (base l r)
-- Unlike prep, this erases just the two output registers.
def exceptOutput (s : Device) : Device :=
  ({s.1 with bank := {s.1.bank with p := (0,0)}},
   {s.2 with bank := {s.2.bank with p := (0,0)}})
theorem total (l r : Lane) (ok : good l.x.1 r.x.1) (b : Choice) :
    signal (stop k l r b) = code l.x.1 r.x.1 b ∧
    read (stop k l r b) = (b.1 == b.2) ∧
    exceptOutput (stop k l r b) = exceptOutput (base l r) := by
  have rev : good r.x.1 l.x.1 := ⟨ok.2.1,ok.1,Ne.symm ok.2.2⟩
  rcases b with ⟨i,j⟩
  cases i <;> cases j <;>
    simp only [stop,signal,read,code,(twinReturn k l r ok _).1,(twinReturn k r l rev _).2,
      tag k l r ok,tag k r l rev] <;>
    simp [exceptOutput,base,prep,blank,tagged,ok.2.2,Ne.symm ok.1,Ne.symm ok.2.1,
      Ne.symm ok.2.2]

theorem reflected (l r : Lane) (ok : good l.x.1 r.x.1) (i j : Bool) :
    net k (!i) (!j) (base r l) = (net k i j (base l r)).swap := by
  have rev : good r.x.1 l.x.1 := ⟨ok.2.1,ok.1,Ne.symm ok.2.2⟩
  cases i <;> cases j <;> simp only [Bool.not_true,Bool.not_false,(twinReturn k l r ok _).1,
    (twinReturn k l r ok _).2,(twinReturn k r l rev _).1,(twinReturn k r l rev _).2,Prod.swap] <;> rfl

theorem separate : ∀ x y : V, x ≠ 0 → y ≠ 0 → x ≠ y →
    ∀ i j k m : Bool, code x y (i,j) = code x y (k,m) → (i,j) = (k,m) := by decide +kernel

-- One answer bit suffices after forgetting names. Reversible physical
-- completion with identical returned resources must transmit all four
-- ordered alternatives for a fixed preparation.
theorem fourMinimum (l r : Lane) (ok : good l.x.1 r.x.1) :
    Reads (fun b => signal (stop k l r b)) id ∧
    ¬ Reads (fun b => exceptOutput (stop k l r b)) (fun b => b.1 == b.2) ∧
    ∀ (Z : Type) (tag : Choice → Z),
      (∀ i j, tag i = tag j → cut k l r i = cut k l r j) →
      ∀ i j, tag i = tag j → i = j := by
  have inc (i j : Choice) (e : signal (stop k l r i) = signal (stop k l r j)) : i = j := by
    rw [(total k l r ok i).1,(total k l r ok j).1] at e
    exact separate _ _ ok.1 ok.2.1 ok.2.2 i.1 i.2 j.1 j.2 e
  refine ⟨(Obelisk.recovery_iff_constant_on_fibres _ _).mpr inc,?_,?_⟩
  · intro h
    have same := (Obelisk.recovery_iff_constant_on_fibres
      (fun b => exceptOutput (stop k l r b)) (fun b => b.1 == b.2)).mp h
      (true,false) (true,true)
      ((total k l r ok _).2.2.trans (total k l r ok _).2.2.symm)
    exact Bool.false_ne_true same
  · intro Z tag rev
    have readCut := (Obelisk.recovery_iff_constant_on_fibres tag (cut k l r)).mpr rev
    intro i j e
    exact inc i j (congrArg (fun d => signal (finishBoth k d))
      ((Obelisk.recovery_iff_constant_on_fibres tag (cut k l r)).mp readCut i j e))

theorem binaryMinimum (l r : Lane) (ok : good l.x.1 r.x.1) :
    let ans := fun b : Choice => b.1 == b.2
    let after := fun b => exceptOutput (stop k l r b)
    Reads (fun b => (after b,read (stop k l r b))) ans ∧
    ∀ (Z : Type) (tag : Choice → Z), Reads (fun b => (after b,tag b)) ans →
      ∀ i j, ans i ≠ ans j → tag i ≠ tag j := by
  intro ans after
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h
    exact (total k l r ok i).2.1.symm.trans
      ((congrArg Prod.snd h).trans (total k l r ok j).2.1)
  · intro Z tag h i j ne e
    exact ne ((Obelisk.recovery_iff_constant_on_fibres
      (fun b => (after b,tag b)) ans).mp h i j
        (Prod.ext ((total k l r ok i).2.2.trans (total k l r ok j).2.2.symm) e))

end Twin
end Encounter

namespace Encounter
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint
open Twin Selection
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 4096

def pulse (v : X) (t : V) :=
  if t = 0 then v else if t = 1 then example16.P v
  else if t = 2 then example16.Q v else example16.R v

def regular : Law where
  add := pulse
  id0 := by intro u; rfl
  seen := by intro u; rcases u with ⟨a,b⟩; revert a b; decide +kernel
  fourth := by intro u; rcases u with ⟨a,b⟩; revert a b; decide +kernel

-- All inputs and loans are restored in the same physical positions. The
-- answer is read from the correlation of a live input with its output.
theorem physical (k : Law) (l r : Lane) (ok : good l.x.1 r.x.1) (i j : Bool) :
    let s := net k i j (base l r)
    exceptOutput s = exceptOutput (base l r) ∧
    read s = question (if i then l.x.1 else r.x.1) (if i then r.x.1 else l.x.1) (i != j) := by
  have rev : good r.x.1 l.x.1 := ⟨ok.2.1,ok.1,Ne.symm ok.2.2⟩
  refine ⟨(total k l r ok (i,j)).2.2,?_⟩
  change read (stop k l r (i,j)) = _
  rw [(total k l r ok (i,j)).2.1]
  cases i <;> cases j <;> simp only [Bool.false_eq_true,ite_false,ite_true,
     (paths _ _ ok.1 ok.2.1 ok.2.2 _).2.2.2.2.2,(paths _ _ rev.1 rev.2.1 rev.2.2 _).2.2.2.2.2] <;> rfl

-- The queried histories start from AC, and A is the first receiver.
def ac : Frame := ⟨(2,0,1),by unfold Privilege.perm; decide⟩
theorem witness :
    word (ac,false) = [1,0,1,0,1] ∧ word (ac,true) = [1,2,0,1] ∧
    record Control.machine (0,0) (ac,false) = (2,2) ∧
    record Control.machine (0,0) (ac,true) = (2,2) ∧
    record example16 (0,0) (ac,false) = (2,3) ∧
    record example16 (0,0) (ac,true) = (2,1) ∧
    ask (ac,false) = true ∧ ask (ac,true) = false := by decide +kernel

theorem controls (z : X) :
    Reads (record example16 z) ask ∧ ¬ Reads (both Control.machine z) ask := by
  obtain ⟨_,_,_,reg,pr⟩ := Privilege.readings_witness.1
  obtain ⟨_,_,_,bad,pc⟩ := Privilege.readings_witness.2
  exact ⟨(exactTest (pr z).1).1.mpr reg,fun h => bad ((exactTest (pc z).1).2.mp h)⟩

-- Whether a signal is held on the first or second physical port is not
-- an independent input. Even the first handoff alone is recoverable from
-- which old register was vacated. Without any residual role it would be lost.
theorem firstRecipient (k : Law) (l r : Lane) (ok : good l.x.1 r.x.1) :
    let role := fun i => (transfer k i (base l r)).1.x.1 == 0
    (∀ i, role i = i) ∧ Reads role id := by
  intro role
  have h (i : Bool) : role i = i := by
    cases i with
    | false => change (l.x.1 == 0) = false; simp [ok.1]
    | true =>
      change ((hop k r.x.1 (l.x,(0,l.next.2))).1.1 == 0) = true
      rw [(vacate k l.x r.x.1 l.next.2 ok).1]; rfl
  exact ⟨h,(Obelisk.recovery_iff_constant_on_fibres role id).mpr fun i j e =>
    (h i).symm.trans (e.trans (h j))⟩

-- Compare by crossing each output with the opposite live root. Exactly
-- one mixed term is active. No field-local identity probe is required.
def externalRead (s : Device) : Bool :=
  (xor (F s.1.bank.p.1 s.2.x.1) (F s.1.x.1 s.2.bank.p.1)) == F s.1.x.1 s.2.x.1

theorem mixedRead (k : Law) (l r : Lane) (ok : good l.x.1 r.x.1) (i j : Bool) :
    externalRead (stop k l r (i,j)) = read (stop k l r (i,j)) := by
  let s := stop k l r (i,j)
  obtain ⟨out,ans,res⟩ := total k l r ok (i,j)
  have oldL : s.1.x.1 = l.x.1 := congrArg (fun d : Device => d.1.x.1) res
  have oldR : s.2.x.1 = r.x.1 := congrArg (fun d : Device => d.2.x.1) res
  have left : s.1.bank.p.1 = (code l.x.1 r.x.1 (i,j)).1 := (Prod.mk.inj out).1
  have right : s.2.bank.p.1 = (code l.x.1 r.x.1 (i,j)).2 := (Prod.mk.inj out).2
  rw [ans]
  change externalRead s = _
  unfold externalRead
  rw [oldL,oldR,left,right]
  exact (by decide +kernel : ∀ x y : V, x ≠ 0 → y ≠ 0 → x ≠ y → ∀ h g : Bool,
    ((xor (F (code x y (h,g)).1 y) (F x (code x y (h,g)).2)) == F x y) = (h == g))
    _ _ ok.1 ok.2.1 ok.2.2 i j

end Encounter

namespace Encounter.Selection
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint
open Encounter.Twin
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 4096

def flip (f : Frame) : Frame :=
  ⟨(f.val.2.1,f.val.1,f.val.2.2),Ne.symm f.property.1,f.property.2.2,f.property.2.1⟩
def presented (f : Frame) (q : Choice) : Trial :=
  (if q.1 then f else flip f,q.1 != q.2)
def stored (m : Machine) (z : X) (f : Frame) (q : Choice) :=
  record m z (presented f q)

theorem equalLoops (m : Machine) (reg : m.Regular) (z : X) (f : Frame) :
    stored m z f (true,true) = stored m z f (false,false) := by
  apply (same m (m.regular_iff.mpr reg) z _ _).mpr
  exact (by decide +kernel : ∀ i j k : Key, i ≠ j → i ≠ k → j ≠ k →
    home [k,j,k,j,k] = home [k,i,k,i,k]) _ _ _ f.property.1 f.property.2.1 f.property.2.2

-- Even given the preparation, no reusable sixteen-state candidate can be
-- the sole remaining record of the four distinct configurations at the cut.
theorem noFull {m : Machine} {z : X} (r : Privilege.Reuse m z) :
    ¬ (∀ f : Frame, Reads (stored m z f) id) := by
  intro h
  have reg : m.Regular := by
    apply forces r
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    rintro ⟨f,o⟩ ⟨g,s⟩ e
    have fg : f = g := congrArg Prod.fst e
    subst g
    have eq : record m z (f,o) = record m z (f,s) := congrArg Prod.snd e
    have back := (Obelisk.recovery_iff_constant_on_fibres (stored m z f) id).mp (h f)
    cases o <;> cases s
    · rfl
    · exact (Bool.false_ne_true (congrArg Prod.snd (back (true,false) (true,true) eq.symm))).elim
    · exact (Bool.false_ne_true (congrArg Prod.snd (back (true,false) (true,true) eq))).elim
    · rfl
  have d := (Obelisk.recovery_iff_constant_on_fibres (stored m z ac) id).mp (h ac)
    (true,true) (false,false) (equalLoops m reg z ac)
  exact (Ne.symm Bool.false_ne_true) (congrArg Prod.fst d)

theorem oneMore {m : Machine} {z : X} (r : Privilege.Reuse m z) (reg : m.Regular) (f : Frame) :
    Reads (fun q => (stored m z f q,q.1)) id ∧
    ∀ (Z : Type) (tag : Choice → Z), Reads (fun q => (stored m z f q,tag q)) id →
      tag (true,true) ≠ tag (false,false) := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h
    have h1 : i.1 = j.1 := (Prod.mk.inj h).2
    have h2 := (Obelisk.recovery_iff_constant_on_fibres (record m z) ask).mp
      ((exactTest r).1.mpr reg) (presented f i) (presented f j) (Prod.mk.inj h).1
    rw [(linked control _).1,(linked control _).1] at h2
    exact (by decide : ∀ a b c d : Bool, a = c → (!(a != b)) = (!(c != d)) →
      (a,b) = (c,d)) _ _ _ _ h1 h2
  · intro Z tag h e
    have q := (Obelisk.recovery_iff_constant_on_fibres
      (fun v => (stored m z f v,tag v)) id).mp h (true,true) (false,false)
      (Prod.ext (equalLoops m reg z f) e)
    exact (Ne.symm Bool.false_ne_true) (congrArg Prod.fst q)
end Encounter.Selection

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Encounter.cancel
#print axioms Encounter.facts
#print axioms Encounter.zero
#print axioms Encounter.reversible
#print axioms Encounter.delivery
#print axioms Encounter.result
#print axioms Encounter.silent
#print axioms Encounter.clean
#print axioms Encounter.hopInv
#print axioms Encounter.vacate
#print axioms Encounter.positiveReturn
#print axioms Encounter.roundTrip
#print axioms Encounter.restored
#print axioms Encounter.paths
#print axioms Encounter.actualCross
#print axioms Encounter.observe
#print axioms Encounter.traceLaw
#print axioms Encounter.recorded
#print axioms Encounter.mirror
#print axioms Encounter.Selection.labels
#print axioms Encounter.Selection.linked
#print axioms Encounter.Selection.forces
#print axioms Encounter.Selection.exactTest
#print axioms Encounter.Selection.minimum
#print axioms Encounter.reducedInv
#print axioms Encounter.small
#print axioms Encounter.compactResult
#print axioms Encounter.erasure
#print axioms Encounter.Access.cov
#print axioms Encounter.Access.natural
#print axioms Encounter.Access.blind
#print axioms Encounter.Access.exchange
#print axioms Encounter.Access.bothOrNeither
#print axioms Encounter.Access.noSelector
#print axioms Encounter.Twin.transfers
#print axioms Encounter.Twin.expanded
#print axioms Encounter.Twin.fixedInverse
#print axioms Encounter.Twin.bothInv
#print axioms Encounter.Twin.awake
#print axioms Encounter.Twin.idle
#print axioms Encounter.Twin.firstHalf
#print axioms Encounter.Twin.still
#print axioms Encounter.Twin.returnOld
#print axioms Encounter.Twin.tag
#print axioms Encounter.Twin.gateLaw
#print axioms Encounter.Twin.waitLane
#print axioms Encounter.Twin.activeLane
#print axioms Encounter.Twin.twinReturn
#print axioms Encounter.Twin.total
#print axioms Encounter.Twin.reflected
#print axioms Encounter.Twin.separate
#print axioms Encounter.Twin.fourMinimum
#print axioms Encounter.Twin.binaryMinimum
#print axioms Encounter.physical
#print axioms Encounter.witness
#print axioms Encounter.controls
#print axioms Encounter.firstRecipient
#print axioms Encounter.mixedRead
#print axioms Encounter.Selection.equalLoops
#print axioms Encounter.Selection.noFull
#print axioms Encounter.Selection.oneMore
