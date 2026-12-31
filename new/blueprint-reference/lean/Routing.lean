import Init

/- Six binary coordinates. Adjacent pairs have positions (0,1), (2,3),
   (4,5). The hidden route is two actual actor-first transvections.
   Choices in the existence proof are not made by the receiver. -/
namespace Route
set_option autoImplicit false
set_option maxHeartbeats 2000000

abbrev W := Fin 6 → Bool
def zero : W := fun _ => false
def add (x y : W) : W := fun i => x i ^^ y i
def h (x y a b : Bool) := (x && b) ^^ (y && a)
def B (x y : W) :=
  h (x 0) (x 1) (y 0) (y 1) ^^
  h (x 2) (x 3) (y 2) (y 3) ^^
  h (x 4) (x 5) (y 4) (y 5)

def T (a x : W) : W := if B a x then add x a else x
def send (a b x : W) := T b (T a x)

theorem cancel (x y : W) : add (add x y) y = x := by
  funext i
  simp [add]

theorem comm (x y : W) : add x y = add y x := by
  funext i
  exact Bool.xor_comm _ _

theorem sym (x y : W) : B x y = B y x := by
  have p : ∀ i j u v, h i j u v = h u v i j := by decide
  unfold B
  rw [p (x 0),p (x 2),p (x 4)]

theorem alt (x : W) : B x x = false := by
  have p : ∀ i j, h i j i j = false := by decide
  simp [B,p]

theorem linear (x y z : W) : B x (add y z) = (B x y ^^ B x z) := by
  have p : ∀ i j a b c d, h i j (a ^^ c) (b ^^ d) = (h i j a b ^^ h i j c d) := by decide
  simp only [B,add,p]
  generalize h (x 0) (x 1) (y 0) (y 1) = a
  generalize h (x 2) (x 3) (y 2) (y 3) = b
  generalize h (x 4) (x 5) (y 4) (y 5) = c
  generalize h (x 0) (x 1) (z 0) (z 1) = d
  generalize h (x 2) (x 3) (z 2) (z 3) = e
  generalize h (x 4) (x 5) (z 4) (z 5) = f
  revert a b c d e f
  decide

theorem off (x : W) : B x zero = false := by simp [zero,B,h]
theorem still (x : W) : T zero x = x := by simp [T,sym zero x,off]
theorem idle (a : W) : T a zero = zero := by simp [T,off]
theorem undo (a x : W) : T a (T a x) = x := by
  cases e : B a x <;> simp [T,e,linear,alt,cancel]
theorem back (a b x : W) : send b a (send a b x) = x := by
  simp [send,undo]
theorem fixedOff (a b x : W) : send a b x = zero ↔ x = zero := by
  constructor
  · intro h
    rw [←back a b x,h]
    simp [send,idle]
  · rintro rfl; simp [send,idle]

def mate (i : Fin 6) : Fin 6 := match i with
  | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 2 | 4 => 5 | 5 => 4
def axis (i : Fin 6) : W := fun j => decide (j = mate i)

theorem probes (x : W) (i : Fin 6) : B x (axis i) = x i := by
  have e : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 :=
    (by decide : ∀ i : Fin 6, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5) i
  rcases e with e|e|e|e|e|e <;> rw [e] <;> simp [B,h,axis,mate]

theorem nondeg {x : W} (p : x ≠ zero) : ∃ u, B x u = true := by
  by_cases q : ∃ i, x i = true
  · obtain ⟨i,h⟩ := q
    exact ⟨axis i,(probes x i).trans h⟩
  exfalso
  apply p
  funext i
  cases v : x i with
  | true => exact absurd ⟨i,v⟩ q
  | false => rfl

theorem common {x y : W} (p : x ≠ zero) (q : y ≠ zero) :
    ∃ u, B x u = true ∧ B y u = true := by
  obtain ⟨v,hv⟩ := nondeg p
  obtain ⟨w,hw⟩ := nondeg q
  cases hy : B y v with
  | true => exact ⟨v,hv,hy⟩
  | false =>
    cases hx : B x w with
    | true => exact ⟨w,hx,hw⟩
    | false => exact ⟨add v w,by simp [linear,hv,hx],by simp [linear,hy,hw]⟩

theorem jump {x y : W} (p : B x y = true) : T (add x y) x = y := by
  simp [T,sym _ x,linear,alt,p]
  rw [comm x (add x y),comm x y,cancel]

theorem diameterUpper {x j : W} (p : x ≠ zero) (q : j ≠ zero) :
    ∃ a b, send a b x = j ∧ send b a j = x := by
  obtain ⟨y,hx,hj⟩ := common p q
  have w : send (add x y) (add y j) x = j := by
    rw [send,jump hx,jump ((sym y j).trans hj)]
  exact ⟨_,_,w,by simpa only [w] using back (add x y) (add y j) x⟩

theorem oneTurn (x j : W) : (∃ a, T a x = j) ↔ x = j ∨ B x j = true := by
  constructor
  · rintro ⟨a,rfl⟩
    cases h : B a x <;> simp [T,h,linear,alt,sym x a]
  · rintro (rfl|h)
    · exact ⟨zero,still _⟩
    · exact ⟨_,jump h⟩

theorem diameterLower : (¬∃ a, T a (axis 0) = axis 2) ∧
    axis 0 ≠ zero ∧ axis 2 ≠ zero := by
  have v : axis 0 ≠ axis 2 := by
    intro e
    have h := congrFun e 1
    contradiction
  rw [oneTurn]
  refine ⟨by simp [v]; decide,?_,?_⟩
  · intro e; have h := congrFun e 1; contradiction
  · intro e; have h := congrFun e 3; contradiction

#print axioms probes
#print axioms fixedOff
#print axioms back
#print axioms diameterUpper
#print axioms oneTurn
#print axioms diameterLower
end Route

namespace Dock
open Route
set_option autoImplicit false
set_option maxHeartbeats 1200000
abbrev Profile := W × Bool × Bool
def E (s : Bool) : Profile := (zero,s,false)
def F (s : Bool) : Profile := (zero,false,s)
def ef : Profile := (zero,true,true)
def tag (x : W) (b : Bool) : Profile := (x,b,false)
def plus (x y : Profile) : Profile :=
  (add x.1 y.1,x.2.1 ^^ y.2.1,x.2.2 ^^ y.2.2)
def hit (x y : Profile) : Bool :=
  B x.1 y.1 ^^ (x.2.1 && y.2.2) ^^ (x.2.2 && y.2.1)
def turn (x y : Profile) : Profile := if hit x y then plus y x else y
def diff (x y : Profile) := plus (turn x y) y
def sense (x y : Profile) := plus (turn x y) (turn (plus x (E true)) y)
def clean (x : Profile) := plus x (turn ef (diff (F true) x))

theorem double (x : W) : add x x = zero := by funext i; simp [add,zero]
theorem emptyL (x : W) : add zero x = x := by funext i; simp [add,zero]
theorem emptyR (x : W) : add x zero = x := by rw [comm,emptyL]
theorem offL (x : W) : B zero x = false := by rw [sym,off]

theorem readPrivate (x : W) (b : Bool) :
    diff (F true) (tag x b) = F b ∧ clean (tag x b) = tag x false := by
  cases b <;> simp [clean,diff,turn,plus,tag,F,ef,hit,offL,emptyR,double]

theorem testPair (x y : W) (b c : Bool) :
    sense (tag x b) (tag y c) = E (B x y) := by
  cases h : B x y <;> simp [sense,turn,hit,plus,E,tag,emptyR,h,double]
theorem bitRead (j : W) (u v : Bool) (i : Fin 6) :
    sense (tag (axis i) u) (tag j v) = E (j i) := by
  rw [testPair,sym,probes]

theorem quotient (j k : W) (u v : Bool) (bits : Fin 6 → Bool) :
    (∀ i, sense (tag (axis i) (bits i)) (tag j u) =
          sense (tag (axis i) (bits i)) (tag k v)) ↔ j = k := by
  simp only [bitRead,E,Prod.mk.injEq,true_and,and_true]
  exact ⟨fun h => funext h, fun h i => congrFun h i⟩

def pulse (y : W) (s : Bool) : Profile :=
  plus (plus (turn (y,false,true) (E s)) (E s)) (turn ef (E s))
def active (x y : W) (b s : Bool) := turn (pulse y s) (tag x b)
def site (x y : W) (b s : Bool) := turn (pulse y s) (active x y b s)
def echo (x y : W) (b s : Bool) :=
  diff (site x y b s) (pulse y s)
def ack (x y : W) (b s : Bool) :=
  sense (active x y b s) (site x y b s)

theorem pulseBit (y : W) (s : Bool) : pulse y s = tag (if s then y else zero) false := by
  cases s <;> simp [pulse,turn,tag,ef,E,plus,hit,off,emptyL,emptyR]

theorem act {x y : W} (neighbor : B x y = true) (b s : Bool) :
    active x y b s = tag (if s then add x y else x) b := by
  have h := (sym y x).trans neighbor
  cases s <;> simp [active,pulseBit,turn,tag,plus,hit,h,offL]

theorem lane {x y : W} (neighbor : B x y = true) (b s : Bool) :
    site x y b s = tag x b ∧ echo x y b s = (if s then tag x b else E false) ∧
    ack x y b s = E s ∧ (active x y b s ≠ tag x b ↔ s = true) := by
  have h := (sym y x).trans neighbor
  have k : B (add x y) x = true := by rw [sym,linear,alt,neighbor];rfl
  have n : add x y ≠ x := by intro e;rw [e,alt] at k;contradiction
  have d : site x y b s = tag x b := by
    cases s <;> simp [site,act neighbor,pulseBit,turn,tag,plus,hit,offL,linear,alt,h,cancel]
  have m : ack x y b s = E s := by
    rw [ack,d,act neighbor,testPair]
    cases s <;> simp [alt,k]
  have r : echo x y b s = (if s then tag x b else E false) := by
    rw [echo,d,pulseBit,diff]
    cases s <;> simp [turn,tag,plus,E,hit,neighbor,off,double,comm y x,cancel]
  refine ⟨d,r,m,?_⟩
  cases s <;> simp [act neighbor,tag,n]

def receipt (x : W) (b c : Bool) : Profile := (x,b,c)
theorem twoIngress {x y : W} (neighbor : B x y = true) (b c : Bool) :
    let first := echo x y b (!c)
    let second := echo x y b c
    let lane2 := ack x y b c
    plus (plus first second) (turn ef lane2) = receipt x b c := by
  have q := (lane neighbor b c).2
  have p := (lane neighbor b (!c)).2.1
  simp only [p,q.1,q.2.1]
  cases c <;> simp [plus,turn,E,ef,hit,tag,receipt,off,emptyL,emptyR]

theorem decode (x : W) (b c : Bool) :
    let z := receipt x b c
    diff (E true) z = E c ∧ diff (F true) z = F b ∧
    plus z (turn ef (diff (E true) z)) = tag x b ∧
    clean (plus z (turn ef (diff (E true) z))) = tag x false := by
  cases b <;> cases c <;>
    simp [clean,diff,turn,hit,receipt,plus,tag,E,F,ef,offL,emptyR,double]

theorem product (a b : Bool) : diff (E a) (turn ef (E b)) = E (a && b) := by
  cases a <;> cases b <;> simp [diff,turn,E,ef,hit,plus,off,double]

#print axioms readPrivate
#print axioms testPair
#print axioms bitRead
#print axioms quotient
#print axioms pulseBit
#print axioms act
#print axioms lane
#print axioms twoIngress
#print axioms decode
#print axioms product
end Dock

namespace Dock
open Route
set_option autoImplicit false
set_option maxHeartbeats 2000000

/-- Seven real installation names supply the private plane's first axis.
    The pairings with the reference on sites 1 to 7 have odd parity.
    The label relation below is the punctured three-plane relation. -/
theorem seven (u v w : W) (a b c d e f g : Bool)
    (odd : (a ^^ b ^^ c ^^ d ^^ e ^^ f ^^ g) = true) :
    plus (plus (plus (plus (plus (plus (tag u a) (tag v b)) (tag (add u v) c))
      (tag w d)) (tag (add u w) e)) (tag (add v w) f)) (tag (add (add u v) w) g) =
      E true := by
  have first : add (add (add (add (add (add u v) (add u v)) w) (add u w))
      (add v w)) (add (add u v) w) = zero := by
    funext i
    simp only [add,zero]
    generalize u i = x;generalize v i = y; generalize w i = z
    revert x y z
    decide
  simp only [tag,E,plus,first,odd]; rfl

def mask (s w : Profile) := plus (plus (turn (plus w (F true)) s) s) (turn ef s)
theorem maskBit (x : W) (b s : Bool) :
    mask (E s) (tag x b) = (if s then tag x b else E false) := by
  cases s <;> cases b <;> simp [mask,plus,F,tag,E,turn,hit,ef,off,emptyL,emptyR]

/-- Producer A also gates the returned tag by the acknowledgement.
    Off contributes zero on both lanes even if the lane input is high. -/
def contribution (x y : W) (b s : Bool) :=
  mask (ack x y b s) (echo x y b s)

theorem masked {x y : W} (neighbor : B x y = true) (b s : Bool) :
    contribution x y b s = (if s then tag x b else E false) := by
  have a := (lane neighbor b s).2
  rw [contribution,a.1,a.2.1]
  cases s
  · exact maskBit zero false false
  · exact maskBit x b true

theorem dualMasked {x y : W} (neighbor : B x y = true) (b c s : Bool) :
    let left := contribution x y b (s ^^ (s && c))
    let right := contribution x y b (s && c)
    let permit := ack x y b (s && c)
    plus (plus left right) (turn ef permit) =
      (if s then receipt x b c else E false) := by
  simp only [masked neighbor,(lane neighbor b (s && c)).2.2.1]
  cases c <;> cases s <;> simp [plus,tag,E,turn,hit,ef,receipt,off,emptyL,emptyR]

theorem feedback (x y : W) (b : Bool) :
    let j := tag x false
    let n := tag (add x y) false
    plus j (mask (E b) (plus j n)) = if b then n else j := by
  have z : plus (tag x false) (tag (add x y) false) = tag y false := by
    change (add x (add x y), false, false) = (y,false,false)
    rw [comm x (add x y),comm x y,cancel]
  simp only [z,maskBit]
  cases b <;> simp [tag,E,plus,emptyR]

def combine {α : Type} (xs : List α) (f : α → Profile) :=
  (xs.map f).foldr plus (E false)
theorem noneActive {α : Type} (xs : List α) (f : α → Profile)
    (z : ∀ i ∈ xs, f i = E false) : combine xs f = E false := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change plus (f x) (combine xs f) = _
    rw [ih (fun i h => z _ (List.mem_cons_of_mem _ h)),z x (List.mem_cons_self ..)]
    simp [E,plus,emptyL]

theorem oneActive {α : Type} {xs : List α} {a : α} (f : α → Profile)
    (unique : xs.Nodup) (here : a ∈ xs)
    (quiet : ∀ i ∈ xs, i ≠ a → f i = E false) : combine xs f = f a := by
  induction xs with
  | nil => contradiction
  | cons x xs ih =>
    change plus (f x) (combine xs f) = _
    obtain ⟨fresh,distinct⟩ := List.nodup_cons.mp unique
    cases List.mem_cons.mp here with
    | inl e =>
      subst x
      have h : ∀ i ∈ xs, f i = E false := fun i hi =>
        quiet _ (List.mem_cons_of_mem _ hi) (by intro r;subst i;contradiction)
      rw [noneActive xs f h];simp [E,plus,emptyR]
    | inr mem =>
      have h : x ≠ a := by intro r;subst x;contradiction
      rw [quiet _ (List.mem_cons_self ..) h,
        ih distinct mem (fun i hi => quiet _ (List.mem_cons_of_mem _ hi))]
      simp [E,plus,emptyL]
#print axioms seven
#print axioms maskBit
#print axioms masked
#print axioms dualMasked
#print axioms feedback
#print axioms noneActive
#print axioms oneActive
end Dock

namespace Fibres
open Route
open Dock (double emptyL emptyR)
set_option autoImplicit false
set_option maxHeartbeats 2000000

/-- Characterization as unit counting on W. No assumption of
    a probability distribution on issued actors. -/
structure Count where
  sum : (W → Nat) → Nat
  unit : ∀ x : W, ∀ d : DecidablePred (fun y => y=x),
    sum (fun y => @ite Nat (y=x) (d y) 1 0) = 1
  constant : sum (fun _ => 1) = 64
  shift : ∀ f x, sum (fun y => f (add y x)) = sum f
  total : ∀ f g, sum (fun x => f x + g x) = sum f + sum g
  mult : ∀ f k, sum (fun x => f x * k) = sum f * k

noncomputable local instance : DecidableEq W := Classical.typeDecidableEq _
noncomputable def eq (x y : W) := if x=y then 1 else 0
def inc (x y : W) := (B x y).toNat
variable (C : Count)

theorem half {x : W} (p : x ≠ zero) : C.sum (inc x) = 32 := by
  obtain ⟨v,h⟩ := nondeg p
  have e : (fun y => inc x y + inc x (add y v)) = (fun _ => 1) := by
    funext y
    cases s : B x y <;> simp [inc,linear,h,s]
  have a := congrArg C.sum e
  rw [C.total (inc x) (fun y => inc x (add y v)),C.shift,C.constant] at a
  omega

theorem jointly {x z : W} (p : x ≠ zero) (q : z ≠ zero) (r : x ≠ z) :
    C.sum (fun y => inc x y * inc z y) = 16 := by
  have t : add x z ≠ zero := by
    intro h
    apply r
    rw [←cancel x z,h,emptyL]
  have u : (fun y => inc x y + inc z y) =
      (fun y => inc (add x z) y + inc x y * inc z y * 2) := by
    funext y
    unfold inc
    rw [sym (add x z),linear,sym y x,sym y z]
    cases B x y <;> cases B z y <;> rfl
  have a := congrArg C.sum u
  rw [C.total (inc x) (inc z), C.total (inc (add x z)) (fun y => inc x y * inc z y * 2),
    C.mult (fun y => inc x y * inc z y),half C p,half C q,half C t] at a
  omega

theorem weighted (x : W) (f : W → Nat) :
    C.sum (fun a => eq a x * f a) = f x := by
  have e : (fun a => eq a x * f a) = (fun a => eq a x * f x) := by
    funext a; unfold eq; split <;> simp_all
  have h : C.sum (fun a => eq a x) = 1 := C.unit x inferInstance
  rw [e,C.mult (fun a => eq a x),h,Nat.one_mul]

/-- The route distribution, proved for arbitrary observation f,
    including a second-stage count. -/
theorem first {x : W} (p : x ≠ zero) (f : W → Nat) :
    C.sum (fun a => f (T a x)) =
      32 * f x + C.sum (fun y => inc x y * f y) := by
  let s := fun a => (!B x a).toNat
  have complement : (fun y => inc x y + s y) = (fun _ => 1) := by
    funext y;cases h : B x y <;> simp [s,inc,h]
  have h := congrArg C.sum complement
  rw [C.total (inc x) s,half C p,C.constant] at h
  have hs : C.sum s = 32 := by omega
  let g := fun y => inc x y * f y
  have e : (fun a => f (T a x)) = (fun a => s a * f x + g (add a x)) := by
    funext a
    cases v : B x a <;> simp [T,s,g,inc,linear,alt,v,sym a x,comm x a]
  rw [e,C.total (fun a => s a * f x) (fun a => g (add a x)),C.shift,C.mult s,hs]

theorem one {x : W} (p : x ≠ zero) (z : W) :
    C.sum (fun b => eq (T b x) z) = 32 * eq x z + inc x z := by
  rw [first C p (fun u => eq u z)]
  simp only [Nat.mul_comm (inc x _),weighted C z (inc x)]

theorem two {x z : W} (p : x ≠ zero) (q : z ≠ zero) :
    C.sum (fun a => C.sum (fun b => eq (send a b x) z)) =
    if x=z then 1056 else if B x z then 80 else 16 := by
  have alive (a : W) : T a x ≠ zero := by
    intro h; apply p; rw [← undo a x,h,idle]
  simp only [send,one C (alive _)]
  rw [C.total (fun a => 32 * eq (T a x) z) (fun a => inc (T a x) z)]
  have h : C.sum (fun a => 32 * eq (T a x) z) = (32 * eq x z + inc x z)*32 := by
    simp only [Nat.mul_comm 32 (eq _ z),C.mult (fun a => eq (T a x) z),one C p]
  have e : (fun a => inc (T a x) z) = (fun a => inc z (T a x)) := by
    funext a;unfold inc;rw [sym]
  rw [h,e,first C p (inc z)]
  by_cases r : x=z
  · subst z
    have id : (fun y => inc x y * inc x y) = inc x := by
      funext y; unfold inc;cases B x y <;> rfl
    rw [id,half C p]
    simp [eq,inc,alt]
  · rw [jointly C p q r]
    cases a : B x z <;> simp [inc,eq,r,sym z x,a]
#print axioms half
#print axioms jointly
#print axioms weighted
#print axioms first
#print axioms one
#print axioms two
end Fibres

namespace Fibres
open Route
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 6000
noncomputable local instance : DecidableEq W := Classical.typeDecidableEq _
def row (a : Nat) : W := fun i => a.testBit i.val
def pack (a b c d e f : Bool) :=
  a.toNat + b.toNat*2 + c.toNat*4 + d.toNat*8 + e.toNat*16 + f.toNat*32
def label (x : W) := pack (x 0) (x 1) (x 2) (x 3) (x 4) (x 5)
def words := (List.range 64).map row
theorem allWords (x : W) : x ∈ words := by
  have bound : ∀ a b c d e f, pack a b c d e f < 64 := by decide
  refine List.mem_map.mpr ⟨label x,List.mem_range.mpr (bound ..),?_⟩
  funext i
  have e : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 :=
    (by decide : ∀ i : Fin 6, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5) i
  rcases e with e|e|e|e|e|e <;> rw [e] <;> unfold label <;>
    generalize x 0 = a <;> generalize x 1 = b <;> generalize x 2 = c <;>
    generalize x 3 = d <;> generalize x 4 = g <;> generalize x 5 = f <;>
    revert a b c d g f <;> decide

theorem nodup : words.Nodup := by
  have ok : ∀ i : Fin 64, label (row i.val) = i.val := by decide
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp_of_mem _ List.nodup_range
  intro i j p q n e
  apply n
  exact (ok ⟨i,List.mem_range.mp p⟩).symm.trans ((congrArg label e).trans
    (ok ⟨j,List.mem_range.mp q⟩))

def sigma (xs : List W) (f : W → Nat) := xs.foldr (fun x s => f x + s) 0
theorem perm {xs ys : List W} (p : xs.Perm ys) (f : W → Nat) :
    sigma xs f = sigma ys f := by
  induction p with
  | nil => rfl
  | cons x _ ih => exact congrArg (fun i => f x+i) ih
  | swap a b xs => exact Nat.add_left_comm (f b) (f a) (sigma xs f)
  | trans _ _ i j => exact i.trans j
theorem translate (f : W → Nat) (x : W) :
    sigma words (fun y => f (add y x)) = sigma words f := by
  let t := fun y => add y x
  have u : (words.map t).Nodup :=
    nodup.map t (fun _ _ h e => h (by simpa only [t,cancel] using congrArg t e))
  have p : (words.map t).Perm words := by
    apply List.perm_iff_count.mpr
    intro a
    have v : a ∈ words.map t := List.mem_map.mpr ⟨t a,allWords _,cancel a x⟩
    rw [u.count,nodup.count,ite_eq_left v,ite_eq_left (allWords a)]
  rw [←perm p f]
  have e : ∀ xs : List W, sigma xs (fun y => f (add y x)) = sigma (xs.map t) f := by
    intro xs
    induction xs with
    | nil => rfl
    | cons a xs ih => exact congrArg (fun n => f (t a) + n) ih
  exact e words
theorem single (x : W) (d : DecidablePred (fun y => y=x)) :
    sigma words (fun y => @ite Nat (y=x) (d y) 1 0) = 1 := by
  suffices h : ∀ xs : List W, sigma xs (fun y => @ite Nat (y=x) (d y) 1 0) =
      xs.count x by
    rw [h,nodup.count,ite_eq_left (allWords x)]
  intro xs
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    change (@ite Nat (a=x) (d a) 1 0) + sigma xs _ = _
    rw [ih,List.count_cons]
    by_cases e : a=x <;> simp [e,Nat.add_comm]
theorem total (xs : List W) (f g : W → Nat) :
    sigma xs (fun x => f x + g x) = sigma xs f + sigma xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    change (f a + g a) + sigma xs _ = f a + sigma xs f + (g a + sigma xs g)
    rw [ih];omega
theorem mult (xs : List W) (f : W → Nat) (k : Nat) :
    sigma xs (fun x => f x * k) = sigma xs f * k := by
  induction xs with
  | nil => exact (Nat.zero_mul _).symm
  | cons a xs ih =>
    change f a * k + sigma xs _ = (f a + sigma xs f)*k
    rw [ih,Nat.add_mul]
def cube : Count := ⟨sigma words,single,rfl,translate,total words,mult words⟩
theorem routes {x z : W} (p : x ≠ zero) (q : z ≠ zero) :
    sigma words (fun a => sigma words (fun b => eq (send a b x) z)) =
    if x=z then 1056 else if B x z then 80 else 16 := two cube p q
#print axioms allWords
#print axioms nodup
#print axioms translate
#print axioms single
#print axioms cube
#print axioms routes
end Fibres

namespace Bridge
open Route Fibres
set_option autoImplicit false
set_option maxHeartbeats 1000000

theorem both (x y a : W) : B (T a x) (T a y) = B x y := by
  cases p : B a x <;> cases q : B a y <;>
    simp [T,p,q,sym (add x a),linear,sym y x,sym x a,sym y a]
  rw [sym (add y a) x,sym (add y a) a,linear,linear,sym x a,p,q,alt]
  cases B x y <;> rfl

theorem keep (x y a b : W) : B (send a b x) (send a b y) = B x y := by
  rw [send,send,both,both]

def Q (x : W) := (x 0 && x 1) ^^ (x 2 && x 3) ^^ (x 4 && x 5)
def cherry (x y : W) := Q x = false ∧ Q y = false ∧ B x y = true ∧ Q (add x y) = true
def four (x y z w : W) := cherry x y ∧ cherry z w ∧
  B (add x y) (add z w) = true ∧ Q (add (add x y) (add z w)) = true
theorem typed : four (row 1) (row 2) (row 1) (row 15) := by unfold four cherry; decide

/-- The first three actors are x,y,x. If x hits y, the initial and
    third leaf demands conflict on every start, including after a
    common hidden route. This needs neither a charge nor a receiver
    assumption on the new installation. -/
theorem noPath {x y : W} (p : B x y = true) (s : W) :
    ¬(B s x = true ∧ B (add (add s x) y) x = true) := by
  rintro ⟨f,h⟩
  rw [sym _ x,linear,linear,alt,p,sym x s,f] at h
  contradiction

theorem noRoutedPath (a b s : W) :
    let x := send a b (row 1)
    let y := send a b (row 2)
    ¬(B s x = true ∧ B (add (add s x) y) x = true) := by
  apply noPath
  rw [keep]
  decide
#print axioms both
#print axioms keep
#print axioms typed
#print axioms noPath
#print axioms noRoutedPath
end Bridge
