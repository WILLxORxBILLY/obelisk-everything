import Init
set_option autoImplicit false
/-!
Section 8's necessity in every carrier (`fewer_than_three_never`, `disconnected_never`).

A carrier is any type with an addition in which every element is its own inverse, and an
alternating symmetric comparison that is additive (F2, F7, F8).  The turn is
`T a x = if B a x then x + a else x` (F18).  A word acts right to left.  A reading of the
orbit of x by l obeys the quarter-turn law if `B l (w^(n+2) x) = not B l (w^n x)` for every n
(`QuarterTurn.lean`: any reading that meets the two force conditions obeys it).

Method: an orbit stays in x + span(actors), so every iterate is `x + αa + βb + γc` and the
reading is a Boolean function of the actors' comparisons, the start's comparisons with them
and the reading's comparisons.  The theorems check that function for every value of those
bits, which proves them in every carrier, with no appeal to Witt's theorem.

* `fewer_than_three_never`: every word of one to three turns whose actors are among
  0, a, b, a + b (for any a, b) never obeys the law.  This covers every word of one or two
  turns and every three-turn word whose actors are linearly dependent.
* `disconnected_never`: three turns by a, b, c with at most one positive comparison among
  them never obey the law.
So a word of at most three turns that obeys the law has three independent, connected actors.
(`Orders.lean`, `law_made`: on GF(2)^6 each such type does obey it.)
-/
namespace Necessity

structure Fr (V : Type) where
  add : V → V → V
  zero : V
  B : V → V → Bool
  comm : ∀ x y, add x y = add y x
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  self : ∀ x, add x x = zero
  zero_r : ∀ x, add x zero = x
  Bself : ∀ x, B x x = false
  Bsym : ∀ x y, B x y = B y x
  Badd : ∀ x y z, B (add x y) z = (B x z ^^ B y z)

variable {V : Type} (F : Fr V)

theorem zero_l (x : V) : F.add F.zero x = x := by rw [F.comm]; exact F.zero_r x

theorem B_zero_l (z : V) : F.B F.zero z = false := by
  rw [← F.self z, F.Badd]; cases F.B z z <;> rfl

theorem B_add_r (z x y : V) : F.B z (F.add x y) = (F.B z x ^^ F.B z y) := by
  rw [F.Bsym, F.Badd, F.Bsym x z, F.Bsym y z]

def sc (t : Bool) (v : V) : V := if t then v else F.zero

theorem B_sc_r (y v : V) (t : Bool) : F.B y (sc F t v) = (t && F.B y v) := by
  cases t
  · show F.B y F.zero = _; rw [F.Bsym, B_zero_l]; rfl
  · rfl

theorem B_sc_l (y v : V) (t : Bool) : F.B (sc F t v) y = (t && F.B v y) := by
  rw [F.Bsym, B_sc_r, F.Bsym]

def comb (a b c x : V) (α β γ : Bool) : V :=
  F.add x (F.add (sc F α a) (F.add (sc F β b) (sc F γ c)))

theorem B_comb (a b c x y : V) (α β γ : Bool) :
    F.B y (comb F a b c x α β γ) =
      (F.B y x ^^ ((α && F.B y a) ^^ ((β && F.B y b) ^^ (γ && F.B y c)))) := by
  unfold comb; rw [B_add_r, B_add_r, B_add_r, B_sc_r, B_sc_r, B_sc_r]

theorem sc_add (t : Bool) (v : V) : F.add (sc F t v) v = sc F (!t) v := by
  cases t
  · show F.add F.zero v = v; exact zero_l F v
  · show F.add v v = F.zero; exact F.self v

theorem add_sc_self (u : V) (p : Bool) (v : V) : F.add u (sc F p v) = (if p then F.add u v else u) := by
  cases p
  · show F.add u F.zero = u; exact F.zero_r u
  · rfl

theorem comb_add_a (a b c x : V) (α β γ : Bool) :
    F.add (comb F a b c x α β γ) a = comb F a b c x (!α) β γ := by
  unfold comb
  rw [F.assoc x _ a, F.assoc (sc F α a) _ a, F.comm (F.add (sc F β b) (sc F γ c)) a,
    ← F.assoc (sc F α a) a, sc_add]

theorem comb_add_b (a b c x : V) (α β γ : Bool) :
    F.add (comb F a b c x α β γ) b = comb F a b c x α (!β) γ := by
  unfold comb
  rw [F.assoc x _ b, F.assoc (sc F α a) _ b, F.assoc (sc F β b) _ b, F.comm (sc F γ c) b,
    ← F.assoc (sc F β b) b, sc_add]

theorem comb_add_c (a b c x : V) (α β γ : Bool) :
    F.add (comb F a b c x α β γ) c = comb F a b c x α β (!γ) := by
  unfold comb
  rw [F.assoc x _ c, F.assoc (sc F α a) _ c, F.assoc (sc F β b) _ c, sc_add]

/-- a letter is the actor p a + q b + r c -/
def lv (a b c : V) (p q r : Bool) : V := F.add (sc F p a) (F.add (sc F q b) (sc F r c))

theorem comb_add_lv (a b c x : V) (α β γ p q r : Bool) :
    F.add (comb F a b c x α β γ) (lv F a b c p q r) = comb F a b c x (α ^^ p) (β ^^ q) (γ ^^ r) := by
  unfold lv
  rw [← F.assoc, ← F.assoc]
  cases p <;> cases q <;> cases r <;>
    simp only [sc, Bool.xor_false, Bool.xor_true, F.zero_r, ite_true, ite_false,
      comb_add_a, comb_add_b, comb_add_c, Bool.false_eq_true]

theorem B_lv (a b c y : V) (p q r : Bool) :
    F.B (lv F a b c p q r) y = ((p && F.B a y) ^^ ((q && F.B b y) ^^ (r && F.B c y))) := by
  unfold lv; rw [F.Badd, F.Badd, B_sc_l, B_sc_l, B_sc_l]

def T (a x : V) : V := if F.B a x then F.add x a else x

/-- the Boolean data -/
structure P where
  gab : Bool
  gac : Bool
  gbc : Bool
  ax : Bool
  bx : Bool
  cx : Bool
  la : Bool
  lb : Bool
  lc : Bool
  lx : Bool

abbrev St := Bool × Bool × Bool

def stepL (d : P) (l : Bool × Bool × Bool) (s : St) : St :=
  let (α, β, γ) := s
  let (p, q, r) := l
  let ba := d.ax ^^ ((β && d.gab) ^^ (γ && d.gac))
  let bb := d.bx ^^ ((α && d.gab) ^^ (γ && d.gbc))
  let bc := d.cx ^^ ((α && d.gac) ^^ (β && d.gbc))
  let co := (p && ba) ^^ ((q && bb) ^^ (r && bc))
  (α ^^ (co && p), β ^^ (co && q), γ ^^ (co && r))

def data (a b c x l : V) : P :=
  ⟨F.B a b, F.B a c, F.B b c, F.B a x, F.B b x, F.B c x, F.B l a, F.B l b, F.B l c, F.B l x⟩

def coF (d : P) (l : Bool × Bool × Bool) (s : St) : Bool :=
  let (α, β, γ) := s
  let (p, q, r) := l
  (p && (d.ax ^^ ((β && d.gab) ^^ (γ && d.gac)))) ^^
    ((q && (d.bx ^^ ((α && d.gab) ^^ (γ && d.gbc)))) ^^
     (r && (d.cx ^^ ((α && d.gac) ^^ (β && d.gbc)))))

theorem stepL_eq (d : P) (p q r α β γ : Bool) :
    stepL d (p, q, r) (α, β, γ) =
      (α ^^ (coF d (p, q, r) (α, β, γ) && p), β ^^ (coF d (p, q, r) (α, β, γ) && q),
       γ ^^ (coF d (p, q, r) (α, β, γ) && r)) := rfl

theorem turn_comb (a b c x l : V) (p q r α β γ : Bool) :
    T F (lv F a b c p q r) (comb F a b c x α β γ) =
      comb F a b c x (stepL (data F a b c x l) (p, q, r) (α, β, γ)).1
        (stepL (data F a b c x l) (p, q, r) (α, β, γ)).2.1
        (stepL (data F a b c x l) (p, q, r) (α, β, γ)).2.2 := by
  have hco : F.B (lv F a b c p q r) (comb F a b c x α β γ) = coF (data F a b c x l) (p, q, r) (α, β, γ) := by
    rw [B_lv, B_comb, B_comb, B_comb, F.Bself a, F.Bself b, F.Bself c, F.Bsym b a, F.Bsym c a, F.Bsym c b]
    simp only [coF, data, Bool.and_false, Bool.false_xor, Bool.xor_false]
  rw [stepL_eq]
  unfold T
  rw [hco]
  cases coF (data F a b c x l) (p, q, r) (α, β, γ)
  · simp only [Bool.false_and, Bool.xor_false]; rfl
  · simp only [Bool.true_and, ite_true]; exact comb_add_lv F a b c x α β γ p q r

def act (a b c : V) (w : List (Bool × Bool × Bool)) (y : V) : V :=
  w.foldr (fun l acc => T F (lv F a b c l.1 l.2.1 l.2.2) acc) y

def stepW (d : P) (w : List (Bool × Bool × Bool)) (s : St) : St :=
  w.foldr (fun l acc => stepL d l acc) s

theorem act_comb (a b c x l : V) (w : List (Bool × Bool × Bool)) (s : St) :
    act F a b c w (comb F a b c x s.1 s.2.1 s.2.2) =
      let s' := stepW (data F a b c x l) w s
      comb F a b c x s'.1 s'.2.1 s'.2.2 := by
  induction w with
  | nil => rfl
  | cons hd tl ih =>
    show T F _ (act F a b c tl _) = _
    rw [ih]
    obtain ⟨p, q, r⟩ := hd
    exact turn_comb F a b c x l p q r _ _ _

def powA (a b c : V) (w : List (Bool × Bool × Bool)) : Nat → V → V
  | 0, y => y
  | n + 1, y => act F a b c w (powA a b c w n y)

def stN (d : P) (w : List (Bool × Bool × Bool)) : Nat → St
  | 0 => (false, false, false)
  | n + 1 => stepW d w (stN d w n)

theorem comb_zero (a b c x : V) : comb F a b c x false false false = x := by
  show F.add x (F.add F.zero (F.add F.zero F.zero)) = x
  rw [F.zero_r, F.zero_r, F.zero_r]

theorem pow_comb (a b c x l : V) (w : List (Bool × Bool × Bool)) (n : Nat) :
    powA F a b c w n x =
      comb F a b c x (stN (data F a b c x l) w n).1 (stN (data F a b c x l) w n).2.1
        (stN (data F a b c x l) w n).2.2 := by
  induction n with
  | zero => exact (comb_zero F a b c x).symm
  | succ k ih =>
    show act F a b c w (powA F a b c w k x) = _
    rw [ih, act_comb F a b c x l]; rfl

def rd (d : P) (s : St) : Bool := d.lx ^^ ((s.1 && d.la) ^^ ((s.2.1 && d.lb) ^^ (s.2.2 && d.lc)))

theorem reading (a b c x l : V) (w : List (Bool × Bool × Bool)) (n : Nat) :
    F.B l (powA F a b c w n x) = rd (data F a b c x l) (stN (data F a b c x l) w n) := by
  rw [pow_comb F a b c x l w n, B_comb]; rfl

/-- the law on steps 0..4 (a reading obeying the law for every n obeys it here) -/
def law8 (d : P) (w : List (Bool × Bool × Bool)) : Bool :=
  (List.range 5).all fun n => rd d (stN d w (n + 2)) == !(rd d (stN d w n))

def bools : List Bool := [false, true]

theorem allb {p : Bool → Bool} (h : bools.all p = true) (b : Bool) : p b = true := by
  cases b
  · exact (List.all_eq_true.mp h) false (by simp [bools])
  · exact (List.all_eq_true.mp h) true (by simp [bools])

/-- all ten bits -/
def all10 (f : P → Bool) : Bool :=
  bools.all fun gab => bools.all fun gac => bools.all fun gbc => bools.all fun ax =>
  bools.all fun bx => bools.all fun cx => bools.all fun la => bools.all fun lb =>
  bools.all fun lc => bools.all fun lx => f ⟨gab, gac, gbc, ax, bx, cx, la, lb, lc, lx⟩

theorem of_all10 (f : P → Bool) (h : all10 f = true) (d : P) : f d = true := by
  obtain ⟨gab, gac, gbc, ax, bx, cx, la, lb, lc, lx⟩ := d
  exact allb (allb (allb (allb (allb (allb (allb (allb (allb (allb h gab) gac) gbc) ax) bx) cx) la) lb) lc) lx

/-- six bits, the third generator's bits false -/
def all6 (f : P → Bool) : Bool :=
  bools.all fun gab => bools.all fun ax => bools.all fun bx => bools.all fun la =>
  bools.all fun lb => bools.all fun lx => f ⟨gab, false, false, ax, bx, false, la, lb, false, lx⟩

theorem of_all6 (f : P → Bool) (h : all6 f = true) (gab ax bx la lb lx : Bool) :
    f ⟨gab, false, false, ax, bx, false, la, lb, false, lx⟩ = true :=
  allb (allb (allb (allb (allb (allb h gab) ax) bx) la) lb) lx

/-- letters 0, a, b, a + b -/
def letters2 : List (Bool × Bool × Bool) :=
  [(false,false,false), (true,false,false), (false,true,false), (true,true,false)]

def words2 : List (List (Bool × Bool × Bool)) :=
  (letters2.map fun l => [l]) ++
  (letters2.flatMap fun l1 => letters2.map fun l2 => [l1, l2]) ++
  (letters2.flatMap fun l1 => letters2.flatMap fun l2 => letters2.map fun l3 => [l1, l2, l3])

theorem check2 : words2.all (fun w => all6 fun d => !(law8 d w)) = true := by decide +kernel

def wordABC : List (Bool × Bool × Bool) := [(true,false,false), (false,true,false), (false,false,true)]

def atMostOne (d : P) : Bool := !((d.gab && d.gac) || (d.gab && d.gbc) || (d.gac && d.gbc))

theorem check3 : all10 (fun d => !(atMostOne d) || !(law8 d wordABC)) = true := by decide +kernel

theorem law_gives_law8 (a b c x l : V) (w : List (Bool × Bool × Bool))
    (h : ∀ n, F.B l (powA F a b c w (n + 2) x) = !(F.B l (powA F a b c w n x))) :
    law8 (data F a b c x l) w = true := by
  unfold law8
  apply List.all_eq_true.mpr
  intro n _
  rw [← reading F a b c x l w (n + 2), ← reading F a b c x l w n, h n]
  exact beq_self_eq_true _

/-- The actors 0, a, b, a + b: the third generator is not used, so take it to be 0. -/
theorem fewer_than_three_never (a b x l : V) (w : List (Bool × Bool × Bool)) (hw : w ∈ words2) :
    ¬ (∀ n, F.B l (powA F a b F.zero w (n + 2) x) = !(F.B l (powA F a b F.zero w n x))) := by
  intro h
  have h8 := law_gives_law8 F a b F.zero x l w h
  have all := List.all_eq_true.mp check2 w hw
  have hd : data F a b F.zero x l =
      ⟨F.B a b, false, false, F.B a x, F.B b x, false, F.B l a, F.B l b, false, F.B l x⟩ := by
    simp only [data, B_zero_l, F.Bsym a F.zero, F.Bsym b F.zero, F.Bsym l F.zero]
  have := of_all6 _ all (F.B a b) (F.B a x) (F.B b x) (F.B l a) (F.B l b) (F.B l x)
  rw [← hd, h8] at this
  exact Bool.noConfusion this

theorem disconnected_never (a b c x l : V)
    (hg : atMostOne (data F a b c x l) = true) :
    ¬ (∀ n, F.B l (powA F a b c wordABC (n + 2) x) = !(F.B l (powA F a b c wordABC n x))) := by
  intro h
  have h8 := law_gives_law8 F a b c x l wordABC h
  have := of_all10 _ check3 (data F a b c x l)
  rw [hg, h8] at this
  exact Bool.noConfusion this

/-- Control: in the same Boolean model the check is not vacuous; some connected data passes it. -/
def any10 (f : P → Bool) : Bool :=
  bools.any fun gab => bools.any fun gac => bools.any fun gbc => bools.any fun ax =>
  bools.any fun bx => bools.any fun cx => bools.any fun la => bools.any fun lb =>
  bools.any fun lc => bools.any fun lx => f ⟨gab, gac, gbc, ax, bx, cx, la, lb, lc, lx⟩

theorem control_connected_passes : any10 (fun d => !(atMostOne d) && law8 d wordABC) = true := by
  decide +kernel

/-! ## Section 14s: the fourth participant -/

def stN0 (d : P) (w : List (Bool × Bool × Bool)) (s0 : St) : Nat → St
  | 0 => s0
  | n + 1 => stepW d w (stN0 d w s0 n)

theorem pow_comb0 (a b c base l : V) (w : List (Bool × Bool × Bool)) (s0 : St) (n : Nat) :
    powA F a b c w n (comb F a b c base s0.1 s0.2.1 s0.2.2) =
      comb F a b c base (stN0 (data F a b c base l) w s0 n).1 (stN0 (data F a b c base l) w s0 n).2.1
        (stN0 (data F a b c base l) w s0 n).2.2 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    show act F a b c w (powA F a b c w k _) = _
    rw [ih, act_comb F a b c base l]; rfl

theorem reading0 (a b c base l : V) (w : List (Bool × Bool × Bool)) (s0 : St) (n : Nat) :
    F.B l (powA F a b c w n (comb F a b c base s0.1 s0.2.1 s0.2.2)) =
      rd (data F a b c base l) (stN0 (data F a b c base l) w s0 n) := by
  rw [pow_comb0 F a b c base l w s0 n, B_comb]; rfl

theorem lv_comb (a b c : V) (p q r : Bool) : lv F a b c p q r = comb F a b c F.zero p q r := by
  unfold lv comb; rw [zero_l]

theorem data_zero (a b c l : V) :
    data F a b c F.zero l = ⟨F.B a b, F.B a c, F.B b c, false, false, false, F.B l a, F.B l b, F.B l c, false⟩ := by
  simp only [data, F.Bsym a F.zero, F.Bsym b F.zero, F.Bsym c F.zero, F.Bsym l F.zero, B_zero_l]

def law5from (d : P) (w : List (Bool × Bool × Bool)) (s0 : St) : Bool :=
  (List.range 5).all fun n => rd d (stN0 d w s0 (n + 2)) == !(rd d (stN0 d w s0 n))

/-- the reading lv p' q' r' compared with each actor, from the actors' comparisons -/
def spanP (gab gac gbc p' q' r' : Bool) : P :=
  ⟨gab, gac, gbc, false, false, false,
   (q' && gab) ^^ (r' && gac), (p' && gab) ^^ (r' && gbc), (p' && gac) ^^ (q' && gbc), false⟩

def all9 (f : Bool → Bool → Bool → Bool → Bool → Bool → Bool → Bool → Bool → Bool) : Bool :=
  bools.all fun g1 => bools.all fun g2 => bools.all fun g3 => bools.all fun p => bools.all fun q =>
  bools.all fun r => bools.all fun p' => bools.all fun q' => bools.all fun r' => f g1 g2 g3 p q r p' q' r'

theorem check_span :
    all9 (fun g1 g2 g3 p q r p' q' r' => !(law5from (spanP g1 g2 g3 p' q' r') wordABC (p, q, r))) = true := by
  decide +kernel

/-- Three actors cannot carry the quarter turn alone: if the start and the reading are both
combinations of the actors, the reading never obeys the law, in every carrier. -/
theorem span_never (a b c : V) (p q r p' q' r' : Bool) :
    ¬ (∀ n, F.B (lv F a b c p' q' r') (powA F a b c wordABC (n + 2) (lv F a b c p q r)) =
        !(F.B (lv F a b c p' q' r') (powA F a b c wordABC n (lv F a b c p q r)))) := by
  intro h
  rw [lv_comb F a b c p q r] at h
  have hd : data F a b c F.zero (lv F a b c p' q' r') = spanP (F.B a b) (F.B a c) (F.B b c) p' q' r' := by
    rw [data_zero, B_lv, B_lv, B_lv, F.Bself a, F.Bself b, F.Bself c, F.Bsym b a, F.Bsym c a, F.Bsym c b]
    simp only [spanP, Bool.and_false, Bool.false_xor, Bool.xor_false]
  have l5 : law5from (data F a b c F.zero (lv F a b c p' q' r')) wordABC (p, q, r) = true := by
    unfold law5from
    apply List.all_eq_true.mpr
    intro n _
    have e1 := reading0 F a b c F.zero (lv F a b c p' q' r') wordABC (p, q, r) (n + 2)
    have e2 := reading0 F a b c F.zero (lv F a b c p' q' r') wordABC (p, q, r) n
    rw [← e1, ← e2, h n]
    exact beq_self_eq_true _
  rw [hd] at l5
  have h' : (!law5from (spanP (F.B a b) (F.B a c) (F.B b c) p' q' r') wordABC (p, q, r)) = true :=
    allb (allb (allb (allb (allb (allb (allb (allb (allb check_span (F.B a b)) (F.B a c)) (F.B b c)) p) q) r) p') q') r'
  rw [l5] at h'
  exact Bool.noConfusion h'

/-- periodic states give the law at every step from the law at steps 0..3 -/
theorem law_all (d : P) (w : List (Bool × Bool × Bool)) (s0 : St)
    (per : stN0 d w s0 4 = s0)
    (first : ∀ r, r < 4 → rd d (stN0 d w s0 (r + 2)) = !(rd d (stN0 d w s0 r))) :
    ∀ n, rd d (stN0 d w s0 (n + 2)) = !(rd d (stN0 d w s0 n)) := by
  have shift : ∀ n, stN0 d w s0 (n + 4) = stN0 d w s0 n := by
    intro n
    induction n with
    | zero => exact per
    | succ k ih =>
      rw [show k + 1 + 4 = (k + 4) + 1 by omega]
      show stepW d w (stN0 d w s0 (k + 4)) = stepW d w (stN0 d w s0 k)
      rw [ih]
  have block : ∀ k r, r < 4 → rd d (stN0 d w s0 (r + 4 * k + 2)) = !(rd d (stN0 d w s0 (r + 4 * k))) := by
    intro k
    induction k with
    | zero => intro r hr; simpa using first r hr
    | succ j ih =>
      intro r hr
      rw [show r + 4 * (j + 1) + 2 = (r + 4 * j + 2) + 4 by omega,
        show r + 4 * (j + 1) = (r + 4 * j) + 4 by omega, shift, shift]
      exact ih r hr
  intro n
  have := block (n / 4) (n % 4) (Nat.mod_lt n (by decide))
  rwa [show n % 4 + 4 * (n / 4) = n by omega] at this

/-- the four connected patterns, each with an actor as start and a working reading pattern -/
def goodCases : List (P × St) :=
  [ (⟨true, true, true, false, false, false, false, false, true, false⟩, (true, false, false)),     -- triangle, start a
    (⟨false, true, true, false, false, false, false, true, false, false⟩, (true, false, false)),    -- c central, start a
    (⟨true, false, true, false, false, false, false, false, true, false⟩, (true, false, false)),    -- b central, start a
    (⟨true, true, false, false, false, false, false, false, true, false⟩, (false, true, false)) ]   -- a central, start b

def good (d : P) (s0 : St) : Bool :=
  stN0 d wordABC s0 4 == s0 &&
  (List.range 4).all fun r => rd d (stN0 d wordABC s0 (r + 2)) == !(rd d (stN0 d wordABC s0 r))

theorem check_good : goodCases.all (fun c => good c.1 c.2) = true := by decide +kernel

/-- In every carrier: three actors with a connected comparison pattern, an actor as start, and a
reading whose comparisons with the actors are as listed (a pattern no combination of the actors
gives) make a reading that obeys the quarter-turn law at every step. Shown for the triangle;
the three chains are the other rows of `goodCases`. -/
theorem quarter_turn_realized_triangle (a b c l : V)
    (hab : F.B a b = true) (hac : F.B a c = true) (hbc : F.B b c = true)
    (hla : F.B l a = false) (hlb : F.B l b = false) (hlc : F.B l c = true) :
    ∀ n, F.B l (powA F a b c wordABC (n + 2) a) = !(F.B l (powA F a b c wordABC n a)) := by
  have ha : a = comb F a b c F.zero true false false := by
    rw [← lv_comb]; unfold lv; show a = F.add a (F.add F.zero F.zero); rw [F.zero_r, F.zero_r]
  have hd : data F a b c F.zero l = ⟨true, true, true, false, false, false, false, false, true, false⟩ := by
    rw [data_zero, hab, hac, hbc, hla, hlb, hlc]
  have g := List.all_eq_true.mp check_good _ (List.Mem.head _)
  simp only [good, Bool.and_eq_true, beq_iff_eq] at g
  obtain ⟨per, first⟩ := g
  intro n
  have k1 := reading0 F a b c F.zero l wordABC (true, false, false) (n + 2)
  have k2 := reading0 F a b c F.zero l wordABC (true, false, false) n
  dsimp only at k1 k2
  rw [← ha] at k1 k2
  rw [k1, k2, hd]
  apply law_all _ _ _ per
  intro r hr
  have := List.all_eq_true.mp first r (List.mem_range.mpr hr)
  simpa using this

/-! ## Section 14t: existence in every nondegenerate carrier -/

/-- every row of `goodCases`, for every carrier whose data match it -/
theorem realized_of_good (d0 : P) (s0 : St) (hg : good d0 s0 = true) (a b c l : V)
    (hd : data F a b c F.zero l = d0) :
    ∀ n, F.B l (powA F a b c wordABC (n + 2) (comb F a b c F.zero s0.1 s0.2.1 s0.2.2)) =
      !(F.B l (powA F a b c wordABC n (comb F a b c F.zero s0.1 s0.2.1 s0.2.2))) := by
  simp only [good, Bool.and_eq_true, beq_iff_eq] at hg
  obtain ⟨per, first⟩ := hg
  intro n
  rw [reading0 F a b c F.zero l wordABC s0 (n + 2), reading0 F a b c F.zero l wordABC s0 n, hd]
  apply law_all _ _ _ per
  intro r hr
  have := List.all_eq_true.mp first r (List.mem_range.mpr hr)
  simpa using this

/-- reachable reading patterns are closed under XOR; a finite fact about such sets of 3-bit
patterns: either every pattern is reached, or a nonzero combination is orthogonal to all of them -/
def dot (l1 l2 l3 p1 p2 p3 : Bool) : Bool := (l1 && p1) ^^ ((l2 && p2) ^^ (l3 && p3))

def tab (v : Fin 8 → Bool) (x y z : Bool) : Bool :=
  v ⟨(if x then 4 else 0) + (if y then 2 else 0) + (if z then 1 else 0), by
    cases x <;> cases y <;> cases z <;> decide⟩

def closedB (v : Fin 8 → Bool) : Bool :=
  tab v false false false &&
  (bools.all fun x => bools.all fun y => bools.all fun z => bools.all fun x' => bools.all fun y' =>
    bools.all fun z' => !(tab v x y z && tab v x' y' z') || tab v (x ^^ x') (y ^^ y') (z ^^ z'))

def fullB (v : Fin 8 → Bool) : Bool :=
  bools.all fun x => bools.all fun y => bools.all fun z => tab v x y z

def annB (v : Fin 8 → Bool) : Bool :=
  bools.any fun l1 => bools.any fun l2 => bools.any fun l3 =>
    (l1 || l2 || l3) && (bools.all fun x => bools.all fun y => bools.all fun z =>
      !(tab v x y z) || !(dot l1 l2 l3 x y z))

def mkV (b0 b1 b2 b3 b4 b5 b6 b7 : Bool) : Fin 8 → Bool := fun i =>
  match i with
  | ⟨0, _⟩ => b0 | ⟨1, _⟩ => b1 | ⟨2, _⟩ => b2 | ⟨3, _⟩ => b3
  | ⟨4, _⟩ => b4 | ⟨5, _⟩ => b5 | ⟨6, _⟩ => b6 | _ => b7

theorem finite_dual : (bools.all fun b0 => bools.all fun b1 => bools.all fun b2 => bools.all fun b3 =>
    bools.all fun b4 => bools.all fun b5 => bools.all fun b6 => bools.all fun b7 =>
      let v := mkV b0 b1 b2 b3 b4 b5 b6 b7
      !(closedB v) || fullB v || annB v) = true := by decide +kernel

theorem v_eq (v : Fin 8 → Bool) :
    v = mkV (v 0) (v 1) (v 2) (v 3) (v 4) (v 5) (v 6) (v 7) := by
  funext i
  obtain ⟨k, hk⟩ := i
  match k, hk with
  | 0, _ => rfl | 1, _ => rfl | 2, _ => rfl | 3, _ => rfl
  | 4, _ => rfl | 5, _ => rfl | 6, _ => rfl | 7, _ => rfl

theorem dual_for (v : Fin 8 → Bool) (h : closedB v = true) : fullB v = true ∨ annB v = true := by
  have := allb (allb (allb (allb (allb (allb (allb (allb finite_dual (v 0)) (v 1)) (v 2)) (v 3)) (v 4)) (v 5)) (v 6)) (v 7)
  rw [← v_eq v] at this
  simp only [h, Bool.not_true, Bool.false_or, Bool.or_eq_true] at this
  exact this

theorem B_lv_r (a b c y : V) (l1 l2 l3 : Bool) :
    F.B y (lv F a b c l1 l2 l3) = dot l1 l2 l3 (F.B y a) (F.B y b) (F.B y c) := by
  unfold lv dot; rw [B_add_r, B_add_r, B_sc_r, B_sc_r, B_sc_r]

/-- In a nondegenerate carrier, three independent vectors admit a reading with any pattern of
comparisons. -/
theorem any_pattern (a b c : V)
    (nondeg : ∀ x, (∀ y, F.B x y = false) → x = F.zero)
    (indep : ∀ p q r, lv F a b c p q r = F.zero → p = false ∧ q = false ∧ r = false)
    (pa pb pc : Bool) : ∃ l, F.B l a = pa ∧ F.B l b = pb ∧ F.B l c = pc := by
  classical
  let att : Bool → Bool → Bool → Prop := fun x y z => ∃ l, F.B l a = x ∧ F.B l b = y ∧ F.B l c = z
  let v : Fin 8 → Bool := fun i =>
    decide (att (decide (i.val / 4 % 2 = 1)) (decide (i.val / 2 % 2 = 1)) (decide (i.val % 2 = 1)))
  have tv : ∀ x y z, tab v x y z = decide (att x y z) := by
    intro x y z; cases x <;> cases y <;> cases z <;> rfl
  have att0 : att false false false := ⟨F.zero, B_zero_l F a, B_zero_l F b, B_zero_l F c⟩
  have attx : ∀ x y z x' y' z', att x y z → att x' y' z' → att (x ^^ x') (y ^^ y') (z ^^ z') := by
    rintro x y z x' y' z' ⟨l, h1, h2, h3⟩ ⟨l', h1', h2', h3'⟩
    exact ⟨F.add l l', by rw [F.Badd, h1, h1'], by rw [F.Badd, h2, h2'], by rw [F.Badd, h3, h3']⟩
  have hc : closedB v = true := by
    unfold closedB
    simp only [Bool.and_eq_true]
    refine ⟨by rw [tv]; exact decide_eq_true att0, ?_⟩
    apply List.all_eq_true.mpr; intro x _; apply List.all_eq_true.mpr; intro y _
    apply List.all_eq_true.mpr; intro z _; apply List.all_eq_true.mpr; intro x' _
    apply List.all_eq_true.mpr; intro y' _; apply List.all_eq_true.mpr; intro z' _
    by_cases h1 : att x y z
    · by_cases h2 : att x' y' z'
      · have := attx x y z x' y' z' h1 h2; simp [tv, this]
      · simp [tv, h2]
    · simp [tv, h1]
  rcases dual_for v hc with hf | ha
  · have := allb (allb (allb hf pa) pb) pc
    rw [tv] at this
    exact of_decide_eq_true this
  · exfalso
    unfold annB at ha
    obtain ⟨l1, _, h1⟩ := List.any_eq_true.mp ha
    obtain ⟨l2, _, h2⟩ := List.any_eq_true.mp h1
    obtain ⟨l3, _, h3⟩ := List.any_eq_true.mp h2
    simp only [Bool.and_eq_true] at h3
    obtain ⟨nz, orth⟩ := h3
    have silent : ∀ y, F.B (lv F a b c l1 l2 l3) y = false := by
      intro y
      rw [F.Bsym, B_lv_r]
      have := allb (allb (allb orth (F.B y a)) (F.B y b)) (F.B y c)
      rw [tv] at this
      have hy : att (F.B y a) (F.B y b) (F.B y c) := ⟨y, rfl, rfl, rfl⟩
      simp only [decide_eq_true hy, Bool.not_true, Bool.false_or, Bool.not_eq_true'] at this
      exact this
    have z := indep l1 l2 l3 (nondeg _ silent)
    rw [z.1, z.2.1, z.2.2] at nz
    exact Bool.noConfusion nz

/-- Existence of the quarter turn in every nondegenerate carrier: three independent actors whose
comparisons are connected (at least two positive) have an actor as start and a reading that obey
the quarter-turn law at every step. -/
theorem quarter_turn_exists (a b c : V)
    (nondeg : ∀ x, (∀ y, F.B x y = false) → x = F.zero)
    (indep : ∀ p q r, lv F a b c p q r = F.zero → p = false ∧ q = false ∧ r = false)
    (conn : atMostOne ⟨F.B a b, F.B a c, F.B b c, false, false, false, false, false, false, false⟩ = false) :
    ∃ x l, ∀ n, F.B l (powA F a b c wordABC (n + 2) x) = !(F.B l (powA F a b c wordABC n x)) := by
  have g := List.all_eq_true.mp check_good
  have row : ∀ (d0 : P) (s0 : St), (d0, s0) ∈ goodCases →
      d0.gab = F.B a b → d0.gac = F.B a c → d0.gbc = F.B b c →
      ∃ x l, ∀ n, F.B l (powA F a b c wordABC (n + 2) x) = !(F.B l (powA F a b c wordABC n x)) := by
    intro d0 s0 hm e1 e2 e3
    obtain ⟨l, hla, hlb, hlc⟩ := any_pattern F a b c nondeg indep d0.la d0.lb d0.lc
    have hgood := g (d0, s0) hm
    refine ⟨comb F a b c F.zero s0.1 s0.2.1 s0.2.2, l, realized_of_good F d0 s0 hgood a b c l ?_⟩
    rw [data_zero, hla, hlb, hlc, ← e1, ← e2, ← e3]
    revert hm
    simp only [goodCases, List.mem_cons, List.mem_nil_iff, or_false]
    rintro (h | h | h | h) <;> (obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; rfl)
  simp only [atMostOne] at conn
  cases hab : F.B a b <;> cases hac : F.B a c <;> cases hbc : F.B b c <;>
    simp only [hab, hac, hbc] at conn <;> (try exact absurd conn (by decide))
  · exact row ⟨false, true, true, false, false, false, false, true, false, false⟩ (true, false, false)
      (by simp [goodCases]) hab.symm hac.symm hbc.symm
  · exact row ⟨true, false, true, false, false, false, false, false, true, false⟩ (true, false, false)
      (by simp [goodCases]) hab.symm hac.symm hbc.symm
  · exact row ⟨true, true, false, false, false, false, false, false, true, false⟩ (false, true, false)
      (by simp [goodCases]) hab.symm hac.symm hbc.symm
  · exact row ⟨true, true, true, false, false, false, false, false, true, false⟩ (true, false, false)
      (by simp [goodCases]) hab.symm hac.symm hbc.symm

end Necessity
#print axioms Necessity.control_connected_passes
#print axioms Necessity.fewer_than_three_never
#print axioms Necessity.disconnected_never
#print axioms Necessity.span_never
#print axioms Necessity.quarter_turn_realized_triangle
#print axioms Necessity.any_pattern
#print axioms Necessity.quarter_turn_exists
