import Std
set_option autoImplicit false
namespace Resident44

/-- Fibres are just signs. No field, matrices or a selected square convention. -/
structure Cover (V G : Type) where
  add : V → V → V
  zero : V
  zeroR : ∀ v, add v zero = v
  twice : ∀ v, add v v = zero
  b : V → V → Bool
  alt : ∀ a, b a a = false
  sym : ∀ a z, b a z = b z a
  bil : ∀ x y z, b (add x y) z = (b x z ^^ b y z)
  mul : G → G → G
  one : G
  assoc : ∀ x y z, mul (mul x y) z = mul x (mul y z)
  left : ∀ x, mul one x = x
  right : ∀ x, mul x one = x
  neg : G → G
  negneg : ∀ x, neg (neg x) = x
  ne : neg one ≠ one
  negL : ∀ x y, mul (neg x) y = neg (mul x y)
  negR : ∀ x y, mul x (neg y) = neg (mul x y)
  deg : G → V
  word : V → G
  onto : ∀ v, deg (word v) = v
  fibre : ∀ x y, deg x = deg y → x = y ∨ x = neg y
  grade : ∀ x y, deg (mul x y) = add (deg x) (deg y)
  idgrade : deg one = zero
  neggrade : ∀ x, deg (neg x) = deg x
  comm : ∀ x y, mul x y = if b (deg x) (deg y) then neg (mul y x) else mul y x

namespace Cover
variable {V G : Type} (c : Cover V G)
local infixl:70 " ⋆ " => c.mul
local infixl:65 " ⊕₀ " => c.add

def signed (j : Bool) (g : G) : G := if j then c.neg g else g
noncomputable def q (v : V) : Bool := by
  classical
  exact decide (c.word v ⋆ c.word v = c.neg c.one)

theorem signFaithful (a b : Bool) (h : c.signed a c.one = c.signed b c.one) : a = b := by
  cases a <;> cases b <;> simp [signed, c.ne, Ne.symm c.ne] at *

theorem sq (x : G) : x ⋆ x = c.signed (c.q (c.deg x)) c.one := by
  classical
  have e : x ⋆ x = c.word (c.deg x) ⋆ c.word (c.deg x) := by
    rcases c.fibre x (c.word (c.deg x)) (c.onto _).symm with h | h
    · rw [← h]
    · calc
        _ = c.neg (c.word (c.deg x)) ⋆ c.neg (c.word (c.deg x)) := by congr 1 <;> exact h
        _ = _ := by rw [c.negL, c.negR, c.negneg]
  have f := c.fibre (x ⋆ x) c.one (by rw [c.grade, c.twice, c.idgrade])
  unfold q signed
  rw [← e]
  rcases f with h | h
  · rw [h]
    simp [Ne.symm c.ne]
  · simp [h]

theorem polar (u v : V) :
    c.q (u ⊕₀ v) = (c.q u ^^ c.q v ^^ c.b u v) := by
  let x := c.word u
  let y := c.word v
  have xg : c.deg x = u := c.onto u
  have yg : c.deg y = v := c.onto v
  have e := c.sq (x ⋆ y)
  rw [c.grade,xg,yg] at e
  apply c.signFaithful
  rw [← e, ← c.assoc, c.assoc x y x, c.comm y x, xg, yg, c.sym v u]
  cases h : c.b u v
  · simp only [Bool.false_eq_true, ↓reduceIte]
    rw [← c.assoc x x y, c.assoc, c.sq x, c.sq y, xg, yg]
    cases c.q u <;> cases c.q v <;> simp [signed, c.left,c.right,c.negL,c.negneg]
  · simp only [↓reduceIte]
    rw [c.negR, c.negL, ← c.assoc x x y, c.assoc, c.sq x, c.sq y, xg, yg]
    cases c.q u <;> cases c.q v <;> simp [signed, c.left,c.right,c.negL,c.negneg]

def T (a v : V) : V := if c.b v a then v ⊕₀ a else v

def Lift (a : V) (f : G → G) : Prop :=
  (∀ x, c.deg (f x) = c.T a (c.deg x)) ∧
  (∀ x y, f (x ⋆ y) = f x ⋆ f y) ∧ f c.one = c.one ∧
  (∀ x, f (c.neg x) = c.neg (f x)) ∧
  ∃ g : G → G, (∀ x, g (f x) = x) ∧ ∀ x, f (g x) = x

def F (A x : G) : G := if c.b (c.deg x) (c.deg A) then x ⋆ A else x

theorem lift_preserves {a : V} {f : G → G} (L : c.Lift a f) (v : V) :
    c.q (c.T a v) = c.q v := by
  obtain ⟨gr,mul,one,neg,_⟩ := L
  apply c.signFaithful
  have e := c.sq (f (c.word v))
  rw [gr,c.onto] at e
  rw [← e, ← mul, c.sq, c.onto]
  cases c.q v <;> simp [signed,neg,one]

theorem odd_iff (v a : V) (hit : c.b v a = true) :
    c.q (c.T a v) = c.q v ↔ c.q a = true := by
  simp only [T,hit,↓reduceIte,c.polar]
  cases c.q v <;> cases c.q a <;> decide

theorem f_gr (A x : G) : c.deg (c.F A x) = c.T (c.deg A) (c.deg x) := by
  unfold F T
  split
  · exact c.grade _ _
  · rfl

theorem f_neg (A x : G) : c.F A (c.neg x) = c.neg (c.F A x) := by
  unfold F
  rw [c.neggrade]
  split <;> simp [c.negL]

theorem f_mul (A x y : G) (odd : c.q (c.deg A) = true) :
    c.F A (x ⋆ y) = c.F A x ⋆ c.F A y := by
  have r := c.comm A y
  rw [c.sym] at r
  have e := c.sq A
  rw [odd] at e
  unfold F
  rw [c.grade, c.bil]
  cases hx : c.b (c.deg x) (c.deg A) <;>
    cases hy : c.b (c.deg y) (c.deg A) <;>
    simp [hy] at r <;> simp [c.assoc]
  · rw [r]
  · rw [← c.assoc A y A,r,c.negL,c.assoc y A A,e]
    simp [signed,c.negR,c.negneg,c.right]

theorem f_twice (A x : G) (odd : c.q (c.deg A) = true) :
    c.F A (c.F A x) = c.signed (c.b (c.deg x) (c.deg A)) x := by
  have e := c.sq A
  rw [odd] at e
  unfold F
  cases h : c.b (c.deg x) (c.deg A) <;>
    simp [signed,c.grade,c.bil,c.alt,h,c.assoc,e,c.negR,c.right]

theorem f_four (A x : G) (odd : c.q (c.deg A) = true) :
    c.F A (c.F A (c.F A (c.F A x))) = x := by
  rw [c.f_twice A x odd]
  cases h : c.b (c.deg x) (c.deg A)
  · change c.F A (c.F A x) = _
    rw [c.f_twice A x odd,h]
    rfl
  · change c.F A (c.F A (c.neg x)) = _
    rw [c.f_neg, c.f_neg, c.f_twice A x odd,h]
    exact c.negneg x

theorem normalizer (a : V) (nonrad : ∃ v, c.b v a = true) :
    (∃ f, c.Lift a f) ↔ c.q a = true := by
  constructor
  · rintro ⟨f,L⟩
    obtain ⟨v,h⟩ := nonrad
    exact (c.odd_iff _ _ h).mp (c.lift_preserves L v)
  · intro odd
    let A := c.word a
    have gr : c.deg A = a := c.onto a
    have h : c.q (c.deg A) = true := by rw [gr, odd]
    refine ⟨c.F A, fun x => ?_, fun x y => c.f_mul A x y h, ?_, c.f_neg A,
      (fun x => c.F A (c.F A (c.F A x))), fun x => c.f_four A x h, fun x => c.f_four A x h⟩
    · rw [c.f_gr,gr]
    · have hb : c.b c.zero (c.deg A) = false := by
        rw [← c.twice (c.deg A), c.bil, c.alt]
        rfl
      simp [F,c.idgrade,hb]

theorem neg_ne (x : G) : c.neg x ≠ x := by
  intro h
  have a : c.neg (x ⋆ x) = x ⋆ x := by rw [← c.negL,h]
  rw [c.sq] at a
  cases hq : c.q (c.deg x) <;> rw [hq] at a
  · exact c.ne a
  · change c.neg (c.neg c.one) = c.neg c.one at a
    rw [c.negneg] at a
    exact c.ne a.symm

theorem unique (x : G) (a b : Bool) (h : c.signed a x = c.signed b x) : a = b := by
  cases a <;> cases b <;> simp [signed,c.neg_ne,Ne.symm (c.neg_ne x)] at *

theorem smul (a b : Bool) (x y : G) :
    c.signed a x ⋆ c.signed b y = c.signed (a ^^ b) (x ⋆ y) := by
  cases a <;> cases b <;> simp [signed,c.negL,c.negR,c.negneg]

def Linear (l : V → Bool) := ∀ v w, l (v ⊕₀ w) = (l v ^^ l w)
def changeBy (A : G) (l : V → Bool) (x : G) := c.signed (l (c.deg x)) (c.F A x)

theorem classify (A : G) (odd : c.q (c.deg A) = true) (f : G → G)
    (L : c.Lift (c.deg A) f) :
    ∃ l : V → Bool, c.Linear l ∧ ∀ x, f x = c.changeBy A l x := by
  classical
  obtain ⟨gr,mf,_,nf,_⟩ := L
  let l := fun v => decide (f (c.word v) = c.neg (c.F A (c.word v)))
  have s (v) : f (c.word v) = c.signed (l v) (c.F A (c.word v)) := by
    rcases c.fibre (f (c.word v)) (c.F A (c.word v)) (by rw [gr,c.f_gr]) with e|e
    · simp [signed,l,e,Ne.symm (c.neg_ne _)]
    · simp [signed,l,e]
  have d (x : G) : f x = c.changeBy A l x := by
    unfold changeBy
    generalize e : c.deg x = v
    rcases c.fibre x (c.word v) (by rw [e,c.onto]) with h|h
    · rw [h]; exact s v
    · rw [h,nf,c.f_neg,s v]
      cases l v <;> rfl
  refine ⟨l, ?_, d⟩
  intro v w
  have h := mf (c.word v) (c.word w)
  simp only [d,changeBy,c.grade,c.onto,c.smul,c.f_mul _ _ _ odd] at h
  exact c.unique _ _ _ h

theorem grading (A : G) (l : V → Bool) (x : G) :
    c.deg (c.changeBy A l x) = c.T (c.deg A) (c.deg x) := by
  unfold changeBy signed
  split <;> simp [c.neggrade,c.f_gr]

theorem opposite (A : G) (l : V → Bool) (x : G) :
    c.changeBy A l (c.neg x) = c.neg (c.changeBy A l x) := by
  unfold changeBy
  rw [c.neggrade,c.f_neg]
  cases l (c.deg x) <;> rfl

theorem squareClass (A : G) (odd : c.q (c.deg A) = true) (l : V → Bool)
    (hl : c.Linear l) (x : G) :
    c.changeBy A l (c.changeBy A l x) =
    c.signed (c.b (c.deg x) (c.deg A) && !l (c.deg A)) x := by
  unfold changeBy
  rw [show c.deg (c.signed (l (c.deg x)) (c.F A x)) = _ from c.grading A l x]
  unfold T
  cases h : c.b (c.deg x) (c.deg A) <;>
    simp only [Bool.false_eq_true, ↓reduceIte,hl (c.deg x) (c.deg A)]
  all_goals
    cases l (c.deg x) <;> cases l (c.deg A) <;>
      simp [signed,c.f_neg,c.f_twice A x odd,h,c.negneg]

theorem converse (A : G) (odd : c.q (c.deg A) = true)
    (l : V → Bool) (hl : c.Linear l) : c.Lift (c.deg A) (c.changeBy A l) := by
  let f := c.changeBy A l
  have order (x) : f (f (f (f x))) = x := by
    have h := c.squareClass A odd l hl x
    change f (f x) = _ at h
    rw [h]
    have r (z) : f (c.neg z) = c.neg (f z) := c.opposite A l z
    cases e : c.b (c.deg x) (c.deg A) && !l (c.deg A) <;>
      simp [signed,r,h,e,c.negneg]
  refine ⟨c.grading A l,?_,?_,c.opposite A l,fun x => f (f (f x)), order,order⟩
  · intro x y
    unfold changeBy
    rw [c.grade,hl _ _,c.smul,c.f_mul _ _ _ odd]
  · have hz : l c.zero = false := by rw [← c.twice c.zero,hl c.zero c.zero]; simp
    have hb : c.b c.zero (c.deg A) = false := by
      rw [← c.twice (c.deg A), c.bil, c.alt]
      rfl
    simp [changeBy,c.idgrade,hz,signed,F,hb]

theorem involutive (A : G) (odd : c.q (c.deg A) = true) (l : V → Bool)
    (hl : c.Linear l) (x : G) (hit : c.b (c.deg x) (c.deg A) = true) :
    c.changeBy A l (c.changeBy A l x) = x ↔ l (c.deg A) = true := by
  rw [c.squareClass A odd l hl, hit]
  cases l (c.deg A) <;> simp [signed,c.neg_ne]

theorem swap (A x : G) (odd : c.q (c.deg A) = true)
    (hit : c.b (c.deg x) (c.deg A) = true) :
    ∃ f, c.Lift (c.deg A) f ∧ (∀ y, f (f y) = y) ∧
      f x = x ⋆ A ∧ f (x ⋆ A) = x := by
  let l := fun y => c.b y (c.deg x)
  have hl : c.Linear l := fun v w => c.bil v w _
  have a : l (c.deg A) = true := by unfold l; rw [c.sym]; exact hit
  have s : c.changeBy A l x = x ⋆ A := by simp [changeBy,l,c.alt,F,hit,signed]
  have inv (y) : c.changeBy A l (c.changeBy A l y) = y := by
    rw [c.squareClass A odd l hl,a]
    simp [signed]
  exact ⟨_,c.converse A odd l hl,inv,s,(congrArg (c.changeBy A l) s.symm).trans (inv x)⟩
end Cover

namespace Cover
variable {V G : Type} (c : Cover V G)
local infixl:70 " ⋆ " => c.mul

/-- Coefficients of the unnormalised parent sum squared in any signed linear readout. -/
theorem sum_square (x y : G) (hit : c.b (c.deg x) (c.deg y) = true)
    (r : G → Int) (rn : ∀ v, r (c.neg v) = -r v) :
    r (x ⋆ x) + r (x ⋆ y) + r (y ⋆ x) + r (y ⋆ y) =
    if c.q (c.deg x) = c.q (c.deg y)
    then 2 * r (c.signed (c.q (c.deg x)) c.one)
    else 0 := by
  rw [c.comm x y,hit, ite_eq_left rfl, rn, c.sq x, c.sq y]
  cases c.q (c.deg x) <;> cases c.q (c.deg y) <;> simp [signed,rn] <;> omega

/-- On the two-term module the parent sum intertwines every charged word.
    The second parent is R = P A. A crossing swaps the two summands. -/
theorem intertwine (x A z : G) (hit : c.b (c.deg x) (c.deg A) = true)
    (odd : c.q (c.deg A) = true) :
    let y := x ⋆ A
    let J := c.changeBy A (fun v => c.b v (c.deg x)) z
    if c.b (c.deg z) (c.deg A) then
      x ⋆ z = J ⋆ y ∧ y ⋆ z = J ⋆ x
    else
      x ⋆ z = J ⋆ x ∧ y ⋆ z = J ⋆ y := by
  dsimp only
  have F1 : x ⋆ z = c.signed (c.b (c.deg z) (c.deg x)) z ⋆ x := by
    rw [c.comm x z,c.sym]
    cases c.b (c.deg z) (c.deg x) <;> simp [signed,c.negL]
  have F2 : A ⋆ z = c.signed (c.b (c.deg z) (c.deg A)) (z ⋆ A) := by
    rw [c.comm A z,c.sym]; rfl
  have F3 : A ⋆ x = c.neg (x ⋆ A) := by
    rw [c.comm A x,c.sym,hit]; rfl
  have F4 : A ⋆ A = c.neg c.one := by rw [c.sq A,odd]; rfl
  have h0 (a : Bool) (w : G) : c.signed a (w ⋆ A) = c.signed a w ⋆ A := by
    cases a <;> simp [signed,c.negL]
  cases h : c.b (c.deg z) (c.deg A)
  · rw [h] at F2
    change A ⋆ z = z ⋆ A at F2
    simp only [changeBy,F,h,Bool.false_eq_true,↓reduceIte]
    exact ⟨F1,by rw [c.assoc x A z, F2, ← c.assoc x z A, F1,c.assoc]⟩
  · rw [h] at F2
    change A ⋆ z = c.neg (z ⋆ A) at F2
    simp only [changeBy,F,h,↓reduceIte,h0]
    constructor
    · rw [c.assoc _ A _,← c.assoc A x A,F3,c.negL,c.assoc x A A,F4,c.negR x c.one,
          c.right,c.negneg,F1]
    · rw [c.assoc x A z,F2,c.negR,← c.assoc x z A,F1,c.assoc,c.assoc _ A x,F3,c.negR]

theorem cross (X Y : Bool → G) (s : Bool) :
    (∀ i j, X i ⋆ Y j = c.signed s (Y j ⋆ X i)) ↔
    ∀ i j, c.b (c.deg (X i)) (c.deg (Y j)) = s := by
  constructor
  · intro h i j
    apply c.unique (Y j ⋆ X i)
    have a := h i j
    rw [c.comm] at a
    exact a
  · intro h i j
    rw [c.comm,h i j]; rfl

theorem double_sign (x y : G) (r : G → Int) (rn : ∀ v, r (c.neg v) = -r v) :
    c.neg x ⋆ c.neg y = x ⋆ y ∧
    (∀ z, c.b (c.deg (c.neg x)) (c.deg z) = c.b (c.deg x) (c.deg z)) ∧
    r (c.neg x) + r (c.neg y) = -(r x + r y) := by
  simp [c.negL,c.negR,c.negneg,c.neggrade,rn]
  omega
end Cover

namespace Cube
/-- Bit i points to the three bits indexed by i xor 1, i xor 2, i xor 4. -/
def J (x : Nat) : Nat :=
  ((x &&& 85) <<< 1) ^^^ ((x &&& 170) >>> 1) ^^^
  ((x &&& 51) <<< 2) ^^^ ((x &&& 204) >>> 2) ^^^
  ((x &&& 15) <<< 4) ^^^ ((x &&& 240) >>> 4)

def parity (x : Nat) : Bool :=
  let a := x ^^^ (x >>> 4)
  let b := a ^^^ (a >>> 2)
  (b ^^^ (b >>> 1)).testBit 0

def B (x y : Nat) := parity (J x &&& y)
def T (a x : Nat) := if B a x then x ^^^ a else x
def M (x y z w : Nat) := [B x z,B x w,B y z,B y w]
def q (k x : Nat) : Bool :=
  let next := ((x >>> 1) &&& 85) ^^^ ((x >>> 2) &&& 51) ^^^ ((x >>> 4) &&& 15)
  parity ((k ^^^ next) &&& x)
def E := [1,2,4,8,16,32,64,128]
def U := [14,13,11,7,16,32,64,128]
def versions := [7,39,103,71,3,35]
def same (k : Nat) (F : List Nat) (p : Bool) : Bool := F.all fun x => q k x == p
def allHit := [true,true,true,true]

theorem installation :
    E.map J = [22,41,73,134,97,146,148,104] ∧
    T 32 7 = 39 ∧ T 64 39 = 103 ∧ T 32 103 = 71 ∧ T 64 71 = 7 ∧
    T 32 3 = 35 ∧ B 32 64 = false ∧
    M 39 103 3 35 = [false,true,false,true] ∧
    M 71 7 3 35 = [true,false,true,false] ∧
    M 3 35 4 68 = allHit ∧ M 67 99 36 100 = allHit ∧
    B 3 35 ∧ B 4 68 ∧ B 67 99 ∧ B 36 100 ∧
    M 1 2 4 8 = [true,false,false,true] ∧ T 3 1 = 2 ∧ T 12 4 = 8 ∧ ¬B 3 12 := by
  decide

theorem uniform :
    same 0 E false ∧ same 0 U false ∧ same 255 E true ∧ same 255 U true ∧
    versions.map (q 0) = [false,true,false,true,true,false] ∧
    same 255 versions true ∧
    same 255 [3,35,4,68] true ∧ same 255 [67,99,36,100] false ∧
    same 0 [1,2,4,8] false ∧ same 255 [1,2,4,8] true := by
  decide

theorem marker :
    B 64 100 ∧ T 64 100 = 36 ∧ T 36 100 = 64 ∧
    q 255 100 = false ∧ q 255 36 = false ∧ q 255 64 = true ∧
    B 32 99 ∧ T 32 99 = 67 ∧ T 67 99 = 32 ∧
    q 255 99 = false ∧ q 255 67 = false ∧ q 255 32 = true := by
  decide

def settings := List.range 256
set_option maxRecDepth 5000 in
set_option maxHeartbeats 1000000 in
theorem census :
    settings.filter (fun k => same k U true || same k U false) = [0,255] ∧
    settings.filter (fun k => same k E true || same k E false) = [0,255] ∧
    (settings.filter fun k => same k versions false).length = 16 ∧
    settings.filter (fun k => same k E true && same k [36] true) = [] := by
  decide +kernel
end Cube

/-- A choice of normalized section in elementary binary coordinates.
    The supplied product sign is bilinear, with no metric data. -/
structure Twist (V : Type) where
  plus : V → V → V
  zero : V
  commute : ∀ v w, plus v w = plus w v
  assoc : ∀ u v w, plus (plus u v) w = plus u (plus v w)
  add0 : ∀ v, plus v zero = v
  twice : ∀ v, plus v v = zero
  f : V → V → Bool
  bil1 : ∀ u v w, f (plus u v) w = (f u w ^^ f v w)
  bil2 : ∀ u v w, f u (plus v w) = (f u v ^^ f u w)

namespace Twist
variable {V : Type} (d : Twist V)
def skew (u v : V) := d.f u v ^^ d.f v u

theorem f0 (x : V) : d.f x d.zero = false ∧ d.f d.zero x = false := by
  constructor
  · rw [←d.twice x,d.bil2]; simp
  · rw [←d.twice x,d.bil1]; simp

def model : Cover V (V × Bool) where
  add := d.plus
  zero := d.zero
  zeroR := d.add0
  twice := d.twice
  b := d.skew
  alt := by intro a; simp [skew]
  sym := by intro a z; unfold skew; exact Bool.xor_comm _ _
  bil := by
    intro u v w
    simp only [skew,d.bil1,d.bil2]
    cases d.f u w <;> cases d.f v w <;> cases d.f w u <;> cases d.f w v <;> decide
  mul := fun x y => (d.plus x.1 y.1, x.2 ^^ y.2 ^^ d.f x.1 y.1)
  one := (d.zero, false)
  assoc := by
    rintro ⟨a,x⟩ ⟨b,y⟩ ⟨c,z⟩
    dsimp
    rw [d.assoc,d.bil1,d.bil2]
    simp only [Bool.xor_assoc]
    rw [← Bool.xor_assoc (d.f a b) z, Bool.xor_comm (d.f a b) z]
    simp only [Bool.xor_assoc]
    cases d.f a b <;> cases d.f a c <;> cases d.f b c <;> rfl
  left := by rintro ⟨v,s⟩; simp [d.commute d.zero v,d.add0,(d.f0 v).2]
  right := by rintro ⟨v,s⟩; simp [d.add0,(d.f0 v).1]
  neg := fun x => (x.1,!x.2)
  negneg := by rintro ⟨v,s⟩; simp
  ne := by simp
  negL := by
    rintro ⟨u,i⟩ ⟨v,j⟩
    dsimp
    cases i <;> cases j <;> cases d.f u v <;> rfl
  negR := by
    rintro ⟨u,i⟩ ⟨v,j⟩
    dsimp
    cases i <;> cases j <;> cases d.f u v <;> rfl
  deg := Prod.fst
  word := fun v => (v,false)
  onto := fun _ => rfl
  fibre := by
    rintro ⟨u,i⟩ ⟨v,j⟩ h
    change u = v at h
    cases h
    cases i <;> cases j <;> simp
  grade := fun _ _ => rfl
  idgrade := rfl
  neggrade := fun _ => rfl
  comm := by
    rintro ⟨u,i⟩ ⟨v,j⟩
    dsimp [skew]
    rw [d.commute v u]
    have aux (v0 : V) (s t a b : Bool) : (v0, s ^^ t ^^ a) =
        (if a ^^ b then (v0, !(t ^^ s ^^ b)) else (v0,t ^^ s ^^ b)) := by
      cases s <;> cases t <;> cases a <;> cases b <;> rfl
    exact aux (d.plus u v) i j (d.f u v) (d.f v u)

theorem realizes (v : V) : d.model.q v = d.f v v := by
  apply d.model.signFaithful
  have h := d.model.sq (v,false)
  change (d.plus v v, false ^^ false ^^ d.f v v) = d.model.signed (d.model.q v) d.model.one at h
  rw [← h,d.twice]
  cases d.f v v <;> rfl
end Twist

namespace Cover
variable {V G : Type} (c : Cover V G)
local infixl:70 " ⋆ " => c.mul

theorem fork (x y : G) (p r k : Bool) :
    c.signed p x ⋆ c.signed r y = c.signed k (x ⋆ y) ↔ (p ^^ r) = k := by
  rw [c.smul]
  exact ⟨fun h => c.unique _ _ _ h,fun h => by rw [h]⟩

theorem calibrated (x y : G) (pre other child post : Bool) :
    c.signed (pre ^^ post) x ⋆ c.signed other y =
      c.signed (pre ^^ other ^^ child) (x ⋆ y) ↔ post = child := by
  rw [c.fork]
  cases pre <;> cases other <;> cases child <;> cases post <;> decide
end Cover

namespace Cover
variable {V G : Type} (c : Cover V G)
local infixl:70 " ⋆ " => c.mul
local infixl:65 " ⊕₀ " => c.add

/-- One hit must respect its own self-product and the central signs.
    No homomorphism law on unseen pairs is needed for this test. -/
def OneHit (a : V) : Prop :=
  ∃ (x : G) (f : G → G), c.b (c.deg x) a = true ∧
    c.deg (f x) = c.T a (c.deg x) ∧ f (x ⋆ x) = f x ⋆ f x ∧
    f c.one = c.one ∧ f (c.neg c.one) = c.neg c.one

theorem local_odd {a : V} (h : c.OneHit a) : c.q a = true := by
  obtain ⟨x,f,hit,gr,product,unit,neg⟩ := h
  apply (c.odd_iff _ _ hit).mp
  apply c.signFaithful
  rw [← gr,← c.sq,← product,c.sq]
  cases c.q (c.deg x)
  · exact unit
  · exact neg

theorem silent_obstruction (u v : V) (s : c.b u v = false)
    (h₁ : c.OneHit u) (h₂ : c.OneHit v) : ¬ c.OneHit (u ⊕₀ v) := by
  intro h
  have w := c.local_odd h
  rw [c.polar,s,c.local_odd h₁,c.local_odd h₂] at w
  contradiction

/-- Compensation lemma on any admitted incidence, with the extra line
    orthogonal to that input and actor. -/
def tilt (z x : V) (p : Bool) : V := if p then x ⊕₀ z else x

theorem compensate (z h x : V) (p : Bool)
    (hz : c.b h z = false) (xz : c.b x z = false)
    (odd : c.q z = true) (even : c.q h = false)
    (assoc : ∀ u v w, (u ⊕₀ v) ⊕₀ w = u ⊕₀ (v ⊕₀ w))
    (sym : ∀ u v, (u ⊕₀ v) = (v ⊕₀ u)) :
    c.q (h ⊕₀ z) = true ∧ c.q (c.tilt z x p) = (c.q x ^^ p) ∧
    c.T (h ⊕₀ z) (c.tilt z x p) = c.tilt z (c.T h x) (p ^^ c.b x h) := by
  have xt : c.b x (h ⊕₀ z) = c.b x h := by
    rw [c.sym, c.bil, c.sym h x, c.sym z x,xz]
    simp
  have zt : c.b z (h ⊕₀ z) = false := by rw [c.sym,c.bil,hz,c.alt]; rfl
  refine ⟨by rw [c.polar,even,odd,hz]; rfl,?_,?_⟩
  · cases p <;> simp [tilt,c.polar,odd,xz]
  · have eq : (x ⊕₀ z) ⊕₀ (h ⊕₀ z) = (x ⊕₀ h) := by
      rw [assoc x z _,← assoc z h z,sym z h,assoc h z z,c.twice,c.zeroR]
    cases p <;> cases e : c.b x h <;>
      simp [T,tilt,c.bil,zt,xt,e,eq,assoc]
end Cover
namespace Cube
theorem triple :
    B 4 32 = false ∧ (4 ^^^ 32 : Nat) = 36 ∧
    same 36 [4,32] true ∧ same 4 [4,36] true ∧ same 32 [32,36] true ∧
    B 4 1 ∧ B 32 7 ∧ B 36 100 := by decide
theorem compensator :
    q 255 63 ∧ same 255 [36,96,67,99,100] false ∧
    [128,36,96,67,99,100].all (fun x => !(B x 63)) ∧
    same 255 [36 ^^^ 63,96 ^^^ 63,67 ^^^ 63,99 ^^^ 63,100 ^^^ 63] true := by decide
end Cube

namespace Cover
variable {V G : Type} (c : Cover V G)
local infixl:70 " ⋆ " => c.mul
local infixl:65 " ⊕₀ " => c.add

/-- A mask on unordered pairs in the fixed order AB, AC, AD, BC, BD, CD. -/
def maskValue (m : List Bool) (a b d e : V) : Bool :=
  (List.zipWith (· && ·) m
    [c.b a b,c.b a d,c.b a e,c.b b d,c.b b e,c.b d e]).foldl (· ^^ ·) false

theorem gamma (a b d e : V) :
    (c.b a b ^^ c.b a e ^^ c.b b d ^^ c.b d e) = c.b (a ⊕₀ d) (b ⊕₀ e) := by
  rw [c.bil,c.sym a (b ⊕₀ e), c.sym d (b ⊕₀ e),c.bil,c.bil,c.sym b a,c.sym e a,c.sym e d]
  exact Bool.xor_assoc _ _ _

theorem masks (a b d e : V) :
    c.maskValue [true,false,true,true,false,true] a b d e = c.b (a ⊕₀ d) (b ⊕₀ e) ∧
    c.maskValue [false,false,false,false,false,false] a b d e = false := by
  simp [maskValue,List.zipWith]
  simpa using c.gamma a b d e

def shell (A B C D : G) := A ⋆ ((B ⋆ C ⋆ D) ⋆ (B ⋆ C ⋆ D)) ⋆ A
noncomputable def exponent (a b d e : V) :=
  c.q a ^^ c.q b ^^ c.q d ^^ c.q e ^^ c.b b d ^^ c.b b e ^^ c.b d e

theorem shell_sign (A B C D : G) :
    c.shell A B C D = c.signed
      (c.exponent (c.deg A) (c.deg B) (c.deg C) (c.deg D)) c.one := by
  unfold shell
  rw [c.sq (B ⋆ C ⋆ D),c.grade,c.grade,c.polar,c.polar,c.bil]
  generalize h : (c.q (c.deg B) ^^ c.q (c.deg C) ^^ c.b (c.deg B) (c.deg C) ^^ c.q (c.deg D) ^^
     (c.b (c.deg B) (c.deg D) ^^ c.b (c.deg C) (c.deg D))) = j
  have he : c.exponent (c.deg A) (c.deg B) (c.deg C) (c.deg D) =
      (c.q (c.deg A) ^^ j) := by
    unfold exponent
    rw [← h]
    simp only [Bool.xor_assoc]
    rw [← Bool.xor_assoc (c.q (c.deg D)) (c.b (c.deg B) (c.deg C)), Bool.xor_comm (c.q (c.deg D))]
    rw [Bool.xor_assoc (c.b (c.deg B) (c.deg C))]
  rw [he]
  cases j <;> simp [signed,c.negL,c.negR,c.right,c.sq A]
  cases c.q (c.deg A) <;> simp [c.negneg]

theorem shell_gamma (A B C D : G) :
    c.shell A B C D =
      c.signed (c.b (c.deg A ⊕₀ c.deg C) (c.deg B ⊕₀ c.deg D)) (c.shell C B A D) := by
  rw [c.shell_sign,c.shell_sign,←c.gamma]
  have flags (a b r d : V) :
      c.exponent a b r d = ((c.b a b ^^ c.b a d ^^ c.b b r ^^ c.b r d) ^^ c.exponent r b a d) := by
    unfold exponent
    rw [c.sym b a]
    generalize c.q a = p
    generalize c.q b = t
    generalize c.q r = u
    generalize c.q d = v
    generalize c.b a b = f
    generalize c.b a d = g
    generalize c.b b r = h
    generalize c.b r d = i
    generalize c.b b d = j
    decide +revert
  rw [flags]
  generalize (c.b (c.deg A) (c.deg B) ^^ c.b (c.deg A) (c.deg D) ^^
    c.b (c.deg B) (c.deg C) ^^ c.b (c.deg C) (c.deg D)) = k
  cases k <;> cases c.exponent (c.deg C) (c.deg B) (c.deg A) (c.deg D) <;>
    simp [signed,c.negneg]

theorem shell_same (A B C D : G) : c.shell A B C D = c.shell A D C B := by
  rw [c.shell_sign,c.shell_sign]
  unfold exponent
  rw [c.sym (c.deg D) (c.deg C),c.sym (c.deg D) (c.deg B),c.sym (c.deg C) (c.deg B)]
  congr 1
  generalize c.q (c.deg A) = p
  generalize c.q (c.deg B) = t
  generalize c.q (c.deg C) = u
  generalize c.q (c.deg D) = v
  generalize c.b (c.deg B) (c.deg C) = h
  generalize c.b (c.deg C) (c.deg D) = i
  generalize c.b (c.deg B) (c.deg D) = j
  decide +revert
end Cover

namespace Pairs
def inv (i j : Nat) (w : List Nat) : Bool :=
  match w with
  | [] => false
  | h::t => ((h == j) && (t.count i % 2 == 1)) ^^ inv i j t

def pairs (w : List Nat) := [inv 0 1 w,inv 0 2 w,inv 0 3 w,inv 1 2 w,inv 1 3 w,inv 2 3 w]
def change (u v : List Nat) := List.zipWith (· ^^ ·) (pairs u) (pairs v)

theorem examples :
    change [0,1,2,3,4,1,2,3,0] [2,1,0,3,4,1,0,3,2] = [true,false,true,true,false,true] ∧
    change [0,1,2,3,4,1,2,3,0] [0,3,2,1,4,3,2,1,0] = [false,false,false,false,false,false] := by
  decide
end Pairs

end Resident44

#print axioms Resident44.Cover.signFaithful
#print axioms Resident44.Cover.sq
#print axioms Resident44.Cover.polar
#print axioms Resident44.Cover.lift_preserves
#print axioms Resident44.Cover.odd_iff
#print axioms Resident44.Cover.f_gr
#print axioms Resident44.Cover.f_neg
#print axioms Resident44.Cover.f_mul
#print axioms Resident44.Cover.f_twice
#print axioms Resident44.Cover.f_four
#print axioms Resident44.Cover.normalizer
#print axioms Resident44.Cover.neg_ne
#print axioms Resident44.Cover.unique
#print axioms Resident44.Cover.smul
#print axioms Resident44.Cover.classify
#print axioms Resident44.Cover.grading
#print axioms Resident44.Cover.opposite
#print axioms Resident44.Cover.squareClass
#print axioms Resident44.Cover.converse
#print axioms Resident44.Cover.involutive
#print axioms Resident44.Cover.swap
#print axioms Resident44.Cover.sum_square
#print axioms Resident44.Cover.intertwine
#print axioms Resident44.Cover.cross
#print axioms Resident44.Cover.double_sign
#print axioms Resident44.Cube.installation
#print axioms Resident44.Cube.uniform
#print axioms Resident44.Cube.marker
#print axioms Resident44.Cube.census
#print axioms Resident44.Twist.f0
#print axioms Resident44.Twist.realizes
#print axioms Resident44.Cover.fork
#print axioms Resident44.Cover.calibrated
#print axioms Resident44.Cover.local_odd
#print axioms Resident44.Cover.silent_obstruction
#print axioms Resident44.Cover.compensate
#print axioms Resident44.Cube.triple
#print axioms Resident44.Cube.compensator
#print axioms Resident44.Cover.gamma
#print axioms Resident44.Cover.masks
#print axioms Resident44.Cover.shell_sign
#print axioms Resident44.Cover.shell_gamma
#print axioms Resident44.Cover.shell_same
#print axioms Resident44.Pairs.examples

namespace Resident44.Cover
/-- A hit by an odd neighbour moves a signed marker onto that neighbour in two hits. -/
theorem relocate {V G : Type} (c : Cover V G) (m a : G)
    (hit : c.b (c.deg m) (c.deg a) = true)
    (odd : c.mul a a = c.neg c.one) :
    c.b (c.deg (c.mul m a)) (c.deg a) = true ∧ c.mul a (c.mul m a) = m := by
  constructor
  · rw [c.grade, c.bil, hit, c.alt]
    rfl
  · rw [← c.assoc, c.comm a m, c.sym (c.deg a), hit]
    simp only [↓reduceIte, c.negL, c.assoc, odd, c.negR, c.negneg, c.right]
end Resident44.Cover
#print axioms Resident44.Cover.relocate
