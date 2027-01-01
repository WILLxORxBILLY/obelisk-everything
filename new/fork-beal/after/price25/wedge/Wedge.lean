import Defect

namespace ForkBeal.Triple

open Defect
set_option autoImplicit false
set_option maxHeartbeats 1600000
variable {X : Type} {A : Bank X} {T : (X → Int) → Int}

def bx (u v : Wire X) : Wire X := fun x => u x ^^ v x
def coeff (b : Bool) (u : Wire X) : Wire X := fun x => b && u x
local infixl:65 " +₂ " => bx
local infixl:70 " *₂ " => change

def bit (b : Bool) : Int := if b then 1 else 0
def total (T : (X → Int) → Int) (u : Wire X) : Int := T (fun x => bit (u x))
def partialScore (T : (X → Int) → Int) (u v : Wire X) : Int :=
  T (fun x => bit (u x) * sign (v x))

theorem splitOne (lin : Additive T) (u v w : Wire X) :
    2 * partialScore T (u *₂ v) w + partialScore T u (w +₂ v) =
    partialScore T u w := by
  unfold partialScore
  rw [Int.two_mul, ← lin, ← lin]
  apply congrArg T
  funext x
  dsimp only [change,bx]
  cases u x <;> cases v x <;> cases w x <;> decide

inductive Products (A : Bank X) : Nat → Wire X → Prop where
| one : Products A 0 (fun _ => true)
| cons {n u v} : Products A n u → Free A v → Products A (n+1) (u *₂ v)
variable {n : Nat} {u v w : Wire X}

theorem raw (h : Free A u) : Products A 1 u := by
  exact Products.one.cons h

theorem cat {m} (h : Products A n u) (g : Products A m v) :
    Products A (n+m) (u *₂ v) := by
  induction g with
  | one =>
    have e : change u (fun _ => true) = u := by funext x; simp [change]
    rw [e]; exact h
  | @cons m a b _ g ih =>
    have e : u *₂ (a *₂ b) = u *₂ a *₂ b := by funext x; simp [change,Bool.and_assoc]
    rw [e]
    exact ih.cons g

def Base (T : (X → Int) → Int) (A : Bank X) :=
  ∀ f, Free A f → (64:Int) ∣ score T f

theorem rawFactor (lin : Additive T) (base : Base T A)
    (h : Products A n u) (g : Free A v) :
    (64:Int) ∣ 2^n * partialScore T u v := by
  induction h generalizing v with
  | one =>
    simp [partialScore, bit, show (64:Int) ∣ T (fun x => sign (v x)) from base _ g]
  | @cons n a b _ f ih =>
    have d := Int.dvd_sub (ih g) (ih (g.other f))
    rw [Int.pow_succ, Int.mul_assoc, ← Int.add_sub_cancel (2 * partialScore T _ _) (partialScore T a (v +₂ b)),
        splitOne lin, Int.mul_sub]
    exact d

theorem moment (lin : Additive T) (base : Base T A)
    (h : Products A n u) : (64:Int) ∣ 2^n * total T u := by
  have a := rawFactor lin base h (.bit false)
  simpa [partialScore,score,total,sign] using a

def odd (T : (X → Int) → Int) (v : Wire X) : Bool := decide (total T v % 2 = 1)

theorem low (lin : Additive T) (base : Base T A)
    (h : Products A n u) (hn : n ≤ 5) : odd T u = false := by
  have d := moment lin base h
  have : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 := by omega
  unfold odd
  rcases this with rfl|rfl|rfl|rfl|rfl|rfl <;> simp [Int.pow_succ] at * <;> omega

theorem high (lin : Additive T) (base : Base T A)
    (a : Products A 2 u) (b : Products A 2 v) (c : Products A 2 w)
    (h : score T (u +₂ v +₂ w) % 16 = 8) : odd T (u *₂ v *₂ w) = true := by
  let U : Wire X := fun _ => true
  let Z : Wire X := fun _ => false
  have s (x y : Wire X) : 2 * total T (x *₂ y) + partialScore T x y = total T x := by
    simpa [total,partialScore,Z,bx,sign] using splitOne lin x y Z
  have e (x y : Wire X) :
      2 * partialScore T y x + score T (x +₂ y) = score T x := by
    simpa [score,partialScore,bit,change,U] using splitOne lin U y x
  have p := e (u +₂ v) w
  have q := e u v
  have r := splitOne lin w v u
  have z := s w u
  have j := s v u
  have k := s (w *₂ v) u
  have i : 2 * total T u + score T u = score T Z := by
    simpa [Z,bx,score,total,partialScore,sign] using e Z u
  have t : w *₂ v *₂ u = u *₂ v *₂ w := by
    funext x
    dsimp [change]
    cases w x <;> cases v x <;> cases u x <;> rfl
  rw [t] at k
  have b0 := base Z (.bit false)
  have b1 : (64:Int) ∣ 4 * total T u := moment lin base a
  have b2 : (64:Int) ∣ 4 * total T v := moment lin base b
  have b3 : (64:Int) ∣ 4 * total T w := moment lin base c
  have b4 : (64:Int) ∣ 16 * total T (w *₂ v) := moment lin base (cat c b)
  have b5 : (64:Int) ∣ 16 * total T (w *₂ u) := moment lin base (cat c a)
  have b6 : (64:Int) ∣ 16 * total T (v *₂ u) := moment lin base (cat b a)
  simp only [odd,decide_eq_true_eq]
  omega

theorem oddXor (lin : Additive T) (a b : Wire X) :
    odd T (a +₂ b) = (odd T a ^^ odd T b) := by
  have p : total T (a +₂ b) + 2 * total T (a *₂ b) = total T a + total T b := by
    unfold total
    rw [Int.two_mul, ← lin, ← lin, ← lin]
    apply congrArg T
    funext x
    dsimp [change,bx]
    cases a x <;> cases b x <;> decide
  by_cases ha : total T a % 2 = 1 <;> by_cases hb : total T b % 2 = 1 <;> simp [odd,ha,hb] <;> omega

def mixed (T : (X → Int) → Int) (w p q : Wire X) : Bool := odd T (p *₂ q *₂ w)
theorem mixL (lin : Additive T) (w p q r : Wire X) :
    mixed T w (p +₂ q) r = (mixed T w p r ^^ mixed T w q r) := by
  have a : (p +₂ q) *₂ r *₂ w = (p *₂ r *₂ w) +₂ (q *₂ r *₂ w) := by
    funext x; dsimp [change,bx]
    cases p x <;> cases q x <;> cases r x <;> cases w x <;> rfl
  unfold mixed; rw [a,oddXor lin]

theorem mixSymm (w p q : Wire X) : mixed T w p q = mixed T w q p := by
  have a : p *₂ q = q *₂ p := by funext x; simp [change,Bool.and_comm]
  unfold mixed; rw [a]

theorem mixR (lin : Additive T) (w p q r : Wire X) :
    mixed T w r (p +₂ q) = (mixed T w r p ^^ mixed T w r q) := by
  rw [mixSymm,mixL lin,mixSymm w p,mixSymm w q]

theorem chooseL (lin : Additive T) (w p q : Wire X) (a : Bool) :
    mixed T w (coeff a p) q = (a && mixed T w p q) := by
  cases a
  · have s := mixL lin w p p q
    have z : p +₂ p = coeff false p := by funext x; simp [bx,coeff]
    rw [z] at s; simpa using s
  · have z : coeff true p = p := by funext x; simp [coeff]
    rw [z]; rfl

theorem chooseR (lin : Additive T) (w p q : Wire X) (a : Bool) :
    mixed T w p (coeff a q) = (a && mixed T w p q) := by
  rw [mixSymm, chooseL lin,mixSymm w q]

abbrev Tri := Bool × Bool × Bool
def form (u v w p : Wire X) (a : Tri) : Wire X :=
  p +₂ coeff a.1 u +₂ coeff a.2.1 v +₂ coeff a.2.2 w

theorem edge (lin : Additive T) (base : Base T A)
    (U : Products A 2 u) (V : Products A 2 v) (W : Products A 2 w)
    (top : odd T (u *₂ v *₂ w) = true)
    {p q r : Wire X} (P : Free A p) (Q : Free A q) (R : Free A r)
    (a b c : Tri)
    (rel : (form u v w p a) *₂ (form u v w q b) = form u v w r c) :
    (a.1 && b.2.1) = (a.2.1 && b.1) := by
  let O : Wire X := fun _ => true
  have row :
      mixed T w (form u v w r c) O = false := by
    have o : Products A 0 O := .one
    unfold form
    rw [mixL lin,mixL lin,mixL lin,chooseL lin,chooseL lin,chooseL lin]
    unfold mixed
    simp only [low lin base (cat (cat (raw R) o) W) (by decide),
               low lin base (cat (cat U o) W) (by decide),
               low lin base (cat (cat V o) W) (by decide),
               low lin base (cat (cat W o) W) (by decide)]
    simp
  have rel' : mixed T w (form u v w p a) (form u v w q b) = false := by
    unfold mixed
    rw [rel]
    have a0 : form u v w r c *₂ O = form u v w r c := by funext x; simp [change,O]
    unfold mixed at row; rw [a0] at row; exact row
  have lowR {n z} (h : Products A n z) (m : n ≤ 2) :
      mixed T w z q = false := low lin base (cat (cat h (raw Q)) W) (by omega)
  have lowL {n z} (h : Products A n z) (m : n ≤ 2) :
      mixed T w p z = false := low lin base (cat (cat (raw P) h) W) (by omega)
  have lowD {z} (h : Products A 2 z) :
      mixed T w z z = false := by
    have g : z *₂ z = z := by funext x; simp [change]
    unfold mixed; rw [g]; exact low lin base (cat h W) (by decide)
  have lowW {z} (h : Products A 2 z) :
      mixed T w z w = false := by
    have g : z *₂ w *₂ w = z *₂ w := by funext x; simp [change]
    unfold mixed; rw [g]; exact low lin base (cat h W) (by decide)
  have top' : mixed T w u v = true := top
  have other : mixed T w v u = true := (mixSymm _ _ _).trans top'
  have m : (2:Nat) ≤ 2 := Nat.le_refl _
  simp only [form,mixL lin,mixR lin,chooseL lin,chooseR lin,
    lowL (raw Q) (by decide),lowL U m,lowL V m,lowL W m,
    lowR U m,lowR V m,lowR W m,lowD U,lowD V,lowD W,lowW U,lowW V,
    (mixSymm w w u).trans (lowW U),(mixSymm w w v).trans (lowW V),top',other] at rel'
  simpa [Bool.and_comm] using rel'

def rotate (a : Tri) : Tri := (a.2.1,a.2.2,a.1)
def nil3 : Tri := (false,false,false)
def plus3 (a b : Tri) : Tri := (a.1 ^^ b.1, a.2.1 ^^ b.2.1,a.2.2 ^^ b.2.2)
theorem formRotate (u v w p : Wire X) (a : Tri) :
    form v w u p (rotate a) = form u v w p a := by
  funext x
  dsimp [form,rotate,bx]
  simp only [Bool.xor_assoc]
  have perm (x y z : Bool) : (y ^^ (z ^^ x)) = (x ^^ (y ^^ z)) := by
    cases x <;> cases y <;> cases z <;> rfl
  exact congrArg (fun t => p x ^^ t) (perm _ _ _)
theorem cyc (u v w : Wire X) : v *₂ w *₂ u = u *₂ v *₂ w := by
  funext x; dsimp [change]
  cases u x <;> cases v x <;> cases w x <;> rfl
theorem dependent (a b : Tri)
    (h : (a.1 && b.2.1) = (a.2.1 && b.1))
    (i : (a.2.1 && b.2.2) = (a.2.2 && b.2.1))
    (j : (a.2.2 && b.1) = (a.1 && b.2.2)) :
    a = nil3 ∨ b = nil3 ∨ a = b := by
  rcases a with ⟨a1,a2,a3⟩
  rcases b with ⟨b1,b2,b3⟩
  decide +kernel +revert

theorem wedge (lin : Additive T) (base : Base T A)
    (U : Products A 2 u) (V : Products A 2 v) (W : Products A 2 w)
    (h : score T (u +₂ v +₂ w) % 16 = 8)
    {p q r : Wire X} (P : Free A p) (Q : Free A q) (R : Free A r)
    (a b c : Tri)
    (rel : (form u v w p a) *₂ (form u v w q b) = form u v w r c) :
    a = nil3 ∨ b = nil3 ∨ a = b := by
  have hi := high lin base U V W h
  apply dependent
  · exact edge lin base U V W hi P Q R a b c rel
  · apply edge lin base V W U _ P Q R (rotate a) (rotate b) (rotate c)
    · simp only [formRotate];exact rel
    · rw [cyc];exact hi
  · apply edge lin base W U V _ P Q R (rotate (rotate a)) (rotate (rotate b)) (rotate (rotate c))
    · simp only [formRotate];exact rel
    · rw [cyc v w u,cyc u v w];exact hi

/- Cost test at the common initial point. -/
def sliced (T : (X → Int) → Int) (l : Wire X) : (X → Int) → Int :=
  fun f => T (fun x => if l x then 0 else f x)

theorem twice (lin : Additive T) (l z : Wire X) :
    2 * score (sliced T l) z = score T z + score T (z +₂ l) := by
  unfold score sliced
  rw [Int.two_mul, ← lin, ← lin]
  apply congrArg T
  funext x; dsimp [bx]
  cases l x <;> cases z x <;> decide

theorem sliceBase (lin : Additive T) (base : Base T A) {l z : Wire X}
    (L : Free A l) (Z : Free A z) :
    (32:Int) ∣ score (sliced T l) z := by
  have h := twice lin l z
  have h1 := base z Z
  have h2 := base (z +₂ l) (Z.other L)
  omega

def Match (T : (X → Int) → Int) (A : Bank X) (l f : Wire X) : Prop :=
  ∃ z, Free A z ∧ score T (f +₂ z) % 16 = 8 ∧
    score T (f +₂ z) % 32 = score T (f +₂ z +₂ l) % 32

theorem matchMod (lin : Additive T) {f l : Wire X} (h : Match T A l f) :
    ∃ z, Free A z ∧ score (sliced T l) (f +₂ z) % 16 = 8 := by
  obtain ⟨z,hz,h1,h2⟩ := h
  refine ⟨z,hz,?_⟩
  have k := twice lin l (f +₂ z)
  omega

theorem conflicts (lin : Additive T) (base : Base T A) {f l p : Wire X}
    (L : Free A l) (h : Match T A l f) (P : Free A p)
    (U : Free A u) (V : Free A v)
    (e : ∀ x, l x = false → f x = ((p x) ^^ (u x && v x))) : False := by
  obtain ⟨z,hz,h1⟩ := matchMod lin h
  have lk : Additive (sliced T l) := by
    intro a b
    unfold sliced
    rw [← lin]
    apply congrArg T
    funext x
    cases l x <;> simp
  have b : Control (sliced T l) 32 1 A := by
    intro a ha
    rw [Int.one_mul]
    exact sliceBase lin base L ha
  have t := step lk b U V ((p +₂ z) +₂ (u *₂ v)) ((P.other hz).extend.other (.raw (.inr rfl)))
  have s : score (sliced T l) (f +₂ z) =
      score (sliced T l) ((p +₂ z) +₂ (u *₂ v)) := by
    unfold score sliced
    apply congrArg T
    funext x
    cases hc : l x with
    | true => rfl
    | false =>
      dsimp [bx,change]
      rw [e x hc]
      cases p x <;> cases u x <;> cases v x <;> cases z x <;> rfl
  rw [s] at h1
  omega

def small (c : Tri) := (c.1.toNat + c.2.1.toNat + c.2.2.toNat ≤ 1)

theorem sliceSmall (lin : Additive T) (base : Base T A)
    {l p : Wire X} (L : Free A l) (h : Match T A l (u +₂ v +₂ w))
    (U : Products A 2 u) (V : Products A 2 v) (W : Products A 2 w)
    (P : Free A p) (c : Tri) (e : ∀ x, l x = false → form u v w p c x = false) :
    small c := by
  have cm (a : Wire X) (D : Products A 2 a)
      (eq : ∀ x, l x = false → (u +₂ v +₂ w) x = (p x ^^ a x)) : False := by
    cases D with
    | cons d b =>
      cases d with
      | cons g a =>
        cases g
        exact conflicts lin base L h P a b eq
  rcases c with ⟨x,y,z⟩
  cases x <;> cases y <;> cases z <;> first | unfold small; decide | skip
  · exfalso
    apply cm _ U
    intro x hx
    have q := e x hx
    dsimp [form,bx,coeff] at q ⊢
    revert q; generalize u x = b, v x = d, w x = z, p x = f; decide +kernel +revert
  · exfalso
    apply cm _ V
    intro x hx
    have q := e x hx
    dsimp [form,bx,coeff] at q ⊢
    revert q; generalize u x = b, v x = d, w x = z, p x = f; decide +kernel +revert
  · exfalso
    apply cm _ W
    intro x hx
    have q := e x hx
    dsimp [form,bx,coeff] at q ⊢
    revert q; generalize u x = b, v x = d, w x = z, p x = f; decide +kernel +revert
  · exfalso
    apply conflicts lin base L h P (.bit false) (.bit false)
    intro x hx
    have q := e x hx
    dsimp [form,bx,coeff] at q ⊢
    revert q; generalize u x = b, v x = d, w x = z, p x = f; decide +kernel +revert

structure Axis (A : Bank X) (T : (X → Int) → Int) (a b c : Tri) where
  u : Wire X
  v : Wire X
  w : Wire X
  p : Wire X
  q : Wire X
  r : Wire X
  U : Products A 2 u
  V : Products A 2 v
  W : Products A 2 w
  P : Free A p
  Q : Free A q
  R : Free A r
  mod16 : score T (u +₂ v +₂ w) % 16 = 8
  xp : Match T A p (u +₂ v +₂ w)
  xq : Match T A q (u +₂ v +₂ w)
  xpq : Match T A (p +₂ q) (u +₂ v +₂ w)
  rel : (form u v w p a) *₂ (form u v w q b) = form u v w r c

variable {a b c d : Tri}
theorem dep (lin : Additive T) (base : Base T A) (h : Axis A T a b c) :
    a = nil3 ∨ b = nil3 ∨ a = b :=
  wedge lin base h.U h.V h.W h.mod16 h.P h.Q h.R a b c h.rel

theorem left (lin : Additive T) (base : Base T A) (h : Axis A T nil3 b c) :
    small c := by
  apply sliceSmall lin base h.P h.xp h.U h.V h.W h.R
  intro x hx
  rw [← h.rel]
  simp [change,form,bx,coeff,nil3,hx]

theorem right (lin : Additive T) (base : Base T A) (h : Axis A T a nil3 c) :
    small c := by
  apply sliceSmall lin base h.Q h.xq h.U h.V h.W h.R
  intro x hx
  rw [← h.rel]
  simp [change,form,bx,coeff,nil3,hx]

theorem diagonal (lin : Additive T) (base : Base T A) (h : Axis A T a a c) :
    small (plus3 c a) := by
  apply sliceSmall lin base (h.P.other h.Q) h.xpq h.U h.V h.W (h.R.other h.P)
  intro x hx
  have e : form h.u h.v h.w h.q a x = form h.u h.v h.w h.p a x := by
    have y : h.q x = h.p x := by
      change (h.p x ^^ h.q x) = false at hx
      symm; simpa using hx
    simp only [form,bx,y]
  have t : form h.u h.v h.w (h.r +₂ h.p) (plus3 c a) x =
      (form h.u h.v h.w h.r c x ^^ form h.u h.v h.w h.p a x) := by
    dsimp [form,plus3,bx,coeff]
    have y (u v w : Bool) : ((u ^^ v) && w) = ((u && w) ^^ (v && w)) := by decide +kernel +revert
    simp only [y]
    have z (p q r s : Bool) : ((p ^^ q) ^^ (r ^^ s)) = ((p ^^ r) ^^ (q ^^ s)) := by decide +kernel +revert
    rw [z (h.r x) (h.p x), z (h.r x ^^ _) (h.p x ^^ _), z ((h.r x ^^ _) ^^ _) ((h.p x ^^ _) ^^ _)]
  change form h.u h.v h.w (h.r +₂ h.p) (plus3 c a) x = false
  rw [t,← h.rel]
  change ((form _ _ _ _ _ _ && form _ _ _ _ _ _) ^^ _) = _
  rw [e]; simp

def all3 : Tri := (true,true,true)
theorem conflict (hc : small c) (hd : small d) (h : plus3 c d = all3) : False := by
  rcases c with ⟨a,b,c⟩
  rcases d with ⟨d,e,f⟩
  unfold small at hc hd
  revert a b c d e f; decide +kernel

theorem finish (lin : Additive T) (base : Base T A)
    (K : Axis A T a b c) (L : Axis A T a b d) (h : plus3 c d = all3) : False := by
  rcases dep lin base K with e|e|e
  · subst a; exact conflict (left lin base K) (left lin base L) h
  · subst b; exact conflict (right lin base K) (right lin base L) h
  · subst b
    apply conflict (diagonal lin base K) (diagonal lin base L)
    have z (p q r : Bool) : ((p ^^ r) ^^ (q ^^ r)) = (p ^^ q) := by
      cases p <;> cases q <;> cases r <;> rfl
    simpa only [plus3,z] using h

/-- A polar witness for the score phase (read after extracting the factor eight)
    yields the shift needed for the slice. -/
theorem matchPolar {f l z : Wire X}
    (Z : Free A z)
    (h0 : score T f % 16 = 8)
    (h1 : score T (f +₂ l) % 16 = 8)
    (h2 : score T (f +₂ z) % 16 = 8)
    (h3 : score T (f +₂ z +₂ l) % 16 = 8)
    (polar : (score T f + score T (f +₂ l) +
      score T (f +₂ z) + score T (f +₂ z +₂ l)) % 32 = 16) :
    Match T A l f := by
  by_cases e : score T f % 32 = score T (f +₂ l) % 32
  · refine ⟨_,.bit false,?_⟩
    have y : f +₂ (fun _ => false) = f := by funext x; simp [bx]
    rw [y]; exact ⟨h0,e⟩
  · exact ⟨z,Z,h2, by omega⟩

theorem matchZero {f : Wire X} (h : score T f % 16 = 8) :
    Match T A (fun _ => false) f := by
  refine ⟨_,.bit false,?_⟩
  have y : f +₂ (fun _ => false) = f := by funext x; simp [bx]
  rw [y,y]
  exact ⟨h,rfl⟩

#print axioms rawFactor
#print axioms low
#print axioms high
#print axioms wedge
#print axioms twice
#print axioms sliceBase
#print axioms conflicts
#print axioms sliceSmall
#print axioms finish
#print axioms matchPolar
#print axioms matchZero
end ForkBeal.Triple
