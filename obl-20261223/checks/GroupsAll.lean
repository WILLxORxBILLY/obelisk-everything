/- Agent-written, 2026-12-26. The group law of step 28, for any number of sides. A case of a group is a list of answers, one
for each member; its hands are a list of +1 and -1. The group with number Z gives the case x the amount Re(Z E^k), where
k = the sum of the hands of the members that say yes. A member's own quarter turn J: swap its two answers, and turn the sign
where it says yes. Two members meet: both quarter turns at once (with the shared i, Y Y = - J J); reply + keeps f - J J f,
reply - keeps f + J J f, each twice the part kept. -/
import Init
set_option autoImplicit false
set_option linter.unusedVariables false
namespace GroupsAll
structure C where (re im : Int)
  deriving DecidableEq
def mul (z w : C) : C := ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩
def conj (w : C) : C := ⟨w.re, -w.im⟩
/-- E to the power k: one of 1, E, -1, -E -/
def epow (k : Int) : C := if k % 4 = 0 then ⟨1, 0⟩ else if k % 4 = 1 then ⟨0, 1⟩ else if k % 4 = 2 then ⟨-1, 0⟩ else ⟨0, -1⟩
theorem cext {z w : C} (h1 : z.re = w.re) (h2 : z.im = w.im) : z = w := by cases z; cases w; simp_all
theorem epow_add (a b : Int) : epow (a + b) = mul (epow a) (epow b) := by
  have h : (a + b) % 4 = ((a % 4) + (b % 4)) % 4 := Int.add_emod a b 4
  have ha : a % 4 = 0 ∨ a % 4 = 1 ∨ a % 4 = 2 ∨ a % 4 = 3 := by omega
  have hb : b % 4 = 0 ∨ b % 4 = 1 ∨ b % 4 = 2 ∨ b % 4 = 3 := by omega
  simp only [epow, mul, h]
  rcases ha with ha | ha | ha | ha <;> rcases hb with hb | hb | hb | hb <;> simp [ha, hb]
theorem mul_assoc' (a b c : C) : mul (mul a b) c = mul a (mul b c) := by
  apply cext <;> simp only [mul] <;> grind
theorem mul_comm' (a b : C) : mul a b = mul b a := by apply cext <;> simp only [mul] <;> grind
/-- The amount of the group with number Z at a case: Re(Z E^k) -/
def amt (Z : C) (k : Int) : Int := (mul Z (epow k)).re
def bit (b : Bool) : Int := if b then 1 else 0
def sg (b : Bool) : Int := if b then -1 else 1
/-- k: the sum of the hands of the members that say yes -/
def phase : List Int → List Bool → Int
  | h :: hs, x :: xs => h * bit x + phase hs xs
  | _, _ => 0
def group (Z : C) (hs : List Int) (x : List Bool) : Int := amt Z (phase hs x)
/-- Swap the answer of member j -/
def flipAt : Nat → List Bool → List Bool
  | _, [] => []
  | 0, x :: xs => (!x) :: xs
  | n + 1, x :: xs => x :: flipAt n xs
def getB : Nat → List Bool → Bool
  | _, [] => false
  | 0, x :: _ => x
  | n + 1, _ :: xs => getB n xs
def getI : Nat → List Int → Int
  | _, [] => 0
  | 0, h :: _ => h
  | n + 1, _ :: hs => getI n hs
/-- A member's own quarter turn on any function of the cases -/
def J (j : Nat) (f : List Bool → Int) (x : List Bool) : Int := sg (getB j x) * f (flipAt j x)

theorem phase_flip (hs : List Int) (x : List Bool) (j : Nat) (hj : j < x.length) (hl : x.length ≤ hs.length) :
    phase hs (flipAt j x) = phase hs x + getI j hs * sg (getB j x) := by
  induction x generalizing hs j with
  | nil => simp at hj
  | cons b xs ih =>
    cases hs with
    | nil => simp at hl
    | cons h hs' =>
      cases j with
      | zero => cases b <;> simp [flipAt, phase, getI, getB, bit, sg] <;> omega
      | succ n =>
        simp only [flipAt, phase, getI, getB]
        rw [ih hs' n (by simp at hj; omega) (by simp at hl; omega)]; omega
/-- **The turn of any one member is the turn of the whole group** (one_turn), for a group of any size: it multiplies the
group's number by E to that member's hand -/
theorem one_turn (Z : C) (hs : List Int) (x : List Bool) (j : Nat) (hj : j < x.length) (hl : x.length ≤ hs.length)
    (hand : getI j hs = 1 ∨ getI j hs = -1) :
    J j (group Z hs) x = group (mul (epow (getI j hs)) Z) hs x := by
  simp only [J, group, amt]
  rw [phase_flip hs x j hj hl]
  rcases hand with h | h <;> rw [h] <;> cases getB j x <;>
    simp only [sg, epow_add, ← mul_assoc', mul_comm' (epow _) Z] <;> simp [epow, mul] <;> grind

theorem phase_append (hs ks : List Int) (x y : List Bool) (h : x.length = hs.length) :
    phase (hs ++ ks) (x ++ y) = phase hs x + phase ks y := by
  induction hs generalizing x with
  | nil => cases x with
    | nil => simp [phase]
    | cons b xs => simp at h
  | cons a hs ih => cases x with
    | nil => simp at h
    | cons b xs => simp only [List.cons_append, phase]; rw [ih xs (by simp at h; omega)]; omega
def neg (hs : List Int) : List Int := hs.map (fun h => -h)
theorem phase_neg (hs : List Int) (y : List Bool) : phase (neg hs) y = - phase hs y := by
  induction hs generalizing y with
  | nil => cases y <;> simp [phase, neg]
  | cons a hs ih => cases y with
    | nil => simp [phase, neg]
    | cons b ys => simp only [neg, List.map_cons, phase] at ih ⊢; rw [ih]; grind
theorem conj_epow (l : Int) : conj (epow l) = epow (-l) := by
  have h : (-l) % 4 = (4 - l % 4) % 4 := by omega
  have hl : l % 4 = 0 ∨ l % 4 = 1 ∨ l % 4 = 2 ∨ l % 4 = 3 := by omega
  simp only [epow, conj, h]; rcases hl with hl | hl | hl | hl <;> simp [hl]
theorem conj_mul (a b : C) : conj (mul a b) = mul (conj a) (conj b) := by apply cext <;> simp only [conj, mul] <;> grind
/-- The product rule behind the law: with e = E or e = -E, Re a Re b - Re(e a) Re(e b) = Re(a b), and
Re a Re b + Re(e a) Re(e b) = Re(a b turned over) -/
theorem re_turn (a : C) : (mul (epow 1) a).re = - a.im ∧ (mul (epow (-1)) a).re = a.im := by
  simp [epow, mul]
theorem amt_turned (e Z : C) (k : Int) : amt (mul e Z) k = (mul e (mul Z (epow k))).re := by simp only [amt, mul_assoc']
theorem amt_join (Z W : C) (k l : Int) : (mul (mul Z (epow k)) (mul W (epow l))).re = amt (mul Z W) (k + l) := by
  simp only [amt, epow_add]; congr 1; apply cext <;> simp only [mul] <;> grind
theorem amt_join_over (Z W : C) (k l : Int) : (mul (mul Z (epow k)) (conj (mul W (epow l)))).re = amt (mul Z (conj W)) (k + -l) := by
  simp only [amt, epow_add, conj_mul, conj_epow]; congr 1; apply cext <;> simp only [mul] <;> grind

/-- Two groups, on wires of their own, and anything r on the other wires. Member j of the first and member k of the second
meet: J on both. Reply + keeps f - J J f -/
def keepPlus (A B : List Bool → Int) (r : Int) (j k : Nat) (x y : List Bool) : Int :=
  A x * B y * r - J j A x * J k B y * r
def keepMinus (A B : List Bool → Int) (r : Int) (j k : Nat) (x y : List Bool) : Int :=
  A x * B y * r + J j A x * J k B y * r
/-- **Two groups meet: they become one group** (groups_join, groups_join_over), for groups of any size. With the same hand at
the two members, reply + gives the number Z W on all the wires of both; reply - gives Z times W turned over, with the
hands of the second turned over. With opposite hands, the two replies change places -/
theorem groups_join (Z W : C) (hs ks : List Int) (x y : List Bool) (j k : Nat) (r : Int)
    (hx : x.length = hs.length) (hy : y.length = ks.length) (hj : j < x.length) (hk : k < y.length)
    (handj : getI j hs = 1 ∨ getI j hs = -1) (handk : getI k ks = 1 ∨ getI k ks = -1) :
    (getI j hs = getI k ks →
      keepPlus (group Z hs) (group W ks) r j k x y = group (mul Z W) (hs ++ ks) (x ++ y) * r ∧
      keepMinus (group Z hs) (group W ks) r j k x y = group (mul Z (conj W)) (hs ++ neg ks) (x ++ y) * r) ∧
    (getI j hs = - getI k ks →
      keepPlus (group Z hs) (group W ks) r j k x y = group (mul Z (conj W)) (hs ++ neg ks) (x ++ y) * r ∧
      keepMinus (group Z hs) (group W ks) r j k x y = group (mul Z W) (hs ++ ks) (x ++ y) * r) := by
  have tj := one_turn Z hs x j hj (by omega) handj
  have tk := one_turn W ks y k hk (by omega) handk
  have pa := phase_append hs ks x y hx
  have pn : phase (hs ++ neg ks) (x ++ y) = phase hs x + - phase ks y := by rw [phase_append hs (neg ks) x y hx, phase_neg]
  have hA : group Z hs x = (mul Z (epow (phase hs x))).re := rfl
  have hB : group W ks y = (mul W (epow (phase ks y))).re := rfl
  have hJA : J j (group Z hs) x = (mul (epow (getI j hs)) (mul Z (epow (phase hs x)))).re := by
    rw [tj]; show (mul (mul _ Z) (epow _)).re = _; rw [mul_assoc']
  have hJB : J k (group W ks) y = (mul (epow (getI k ks)) (mul W (epow (phase ks y)))).re := by
    rw [tk]; show (mul (mul _ W) (epow _)).re = _; rw [mul_assoc']
  have hJoin : group (mul Z W) (hs ++ ks) (x ++ y) = (mul (mul Z (epow (phase hs x))) (mul W (epow (phase ks y)))).re := by
    show amt _ _ = _; rw [pa]; exact (amt_join Z W _ _).symm
  have hOver : group (mul Z (conj W)) (hs ++ neg ks) (x ++ y) =
      (mul (mul Z (epow (phase hs x))) (conj (mul W (epow (phase ks y))))).re := by
    show amt _ _ = _; rw [pn]; exact (amt_join_over Z W _ _).symm
  simp only [keepPlus, keepMinus]
  rw [hA, hB, hJA, hJB, hJoin, hOver]
  generalize mul Z (epow (phase hs x)) = a
  generalize mul W (epow (phase ks y)) = b
  have r1 := re_turn a; have r2 := re_turn b
  have m1 : (mul a b).re = a.re * b.re - a.im * b.im := rfl
  have m2 : (mul a (conj b)).re = a.re * b.re + a.im * b.im := by simp only [mul, conj]; grind
  rw [m1, m2]
  constructor
  · intro e
    rcases handj with h1 | h1 <;> rw [← e, h1] <;> simp only [r1.1, r1.2, r2.1, r2.2] <;> constructor <;> grind
  · intro e
    rcases handj with h1 | h1 <;> rw [h1] at e
    · have h2 : getI k ks = -1 := by omega
      rw [h1, h2]; simp only [r1.1, r2.2]; constructor <;> grind
    · have h2 : getI k ks = 1 := by omega
      rw [h1, h2]; simp only [r1.2, r2.1]; constructor <;> grind

theorem flipAt_length (j : Nat) (x : List Bool) : (flipAt j x).length = x.length := by
  induction x generalizing j with
  | nil => cases j <;> rfl
  | cons b xs ih => cases j with
    | zero => rfl
    | succ n => simp [flipAt, ih]
theorem getB_flip_other (a b : Nat) (x : List Bool) (h : a ≠ b) : getB b (flipAt a x) = getB b x := by
  induction x generalizing a b with
  | nil => cases a <;> rfl
  | cons c xs ih => cases a <;> cases b <;> simp_all [flipAt, getB]
theorem getB_flip_same (a : Nat) (x : List Bool) (h : a < x.length) : getB a (flipAt a x) = !getB a x := by
  induction x generalizing a with
  | nil => simp at h
  | cons c xs ih => cases a with
    | zero => rfl
    | succ n => simp only [flipAt, getB]; exact ih n (by simp at h; omega)
theorem flip_flip_comm (a b : Nat) (x : List Bool) : flipAt a (flipAt b x) = flipAt b (flipAt a x) := by
  induction x generalizing a b with
  | nil => cases a <;> cases b <;> rfl
  | cons c xs ih => cases a <;> cases b <;> simp [flipAt, ih]
theorem flip_flip_self (a : Nat) (x : List Bool) : flipAt a (flipAt a x) = x := by
  induction x generalizing a with
  | nil => cases a <;> rfl
  | cons c xs ih => cases a <;> simp [flipAt, ih]

/-- **Two of the same group meet: the reply is forced** (forced_inside), in a group of any size. Same hands: J J gives minus
the group, so reply + keeps twice the group and reply - keeps nothing. Opposite hands: the other way round -/
theorem forced_inside (Z : C) (hs : List Int) (x : List Bool) (j k : Nat) (hjk : j ≠ k) (hj : j < x.length)
    (hk : k < x.length) (hl : x.length ≤ hs.length)
    (handj : getI j hs = 1 ∨ getI j hs = -1) (handk : getI k hs = 1 ∨ getI k hs = -1) :
    (getI j hs = getI k hs → J j (J k (group Z hs)) x = - group Z hs x) ∧
    (getI j hs = - getI k hs → J j (J k (group Z hs)) x = group Z hs x) := by
  have step : J j (J k (group Z hs)) x = J j (group (mul (epow (getI k hs)) Z) hs) x := by
    simp only [J]; congr 1
    have := one_turn Z hs (flipAt j x) k (by rw [flipAt_length]; exact hk) (by rw [flipAt_length]; exact hl) handk
    simp only [J] at this; exact this
  rw [step, one_turn _ hs x j hj hl handj]
  have e2 : ∀ a b : Int, (a = 1 ∨ a = -1) → (b = 1 ∨ b = -1) → a = b → mul (epow a) (mul (epow b) Z) = ⟨-Z.re, -Z.im⟩ := by
    intro a b ha hb e; subst e; rcases ha with h | h <;> subst h <;> apply cext <;> simp [epow, mul]
  have e0 : ∀ a b : Int, (a = 1 ∨ a = -1) → (b = 1 ∨ b = -1) → a = -b → mul (epow a) (mul (epow b) Z) = Z := by
    intro a b ha hb e; rcases hb with h | h <;> subst h <;> (have : a = _ := e) <;> subst this <;> apply cext <;> simp [epow, mul]
  constructor
  · intro e; rw [e2 _ _ handj handk e]; simp only [group, amt, mul]; grind
  · intro e; rw [e0 _ _ handj handk e]

/-- **A member asks itself along w, and leaves; the rest stay one group** (member_leaves), for a group of any size. With
hand +, the rest have Z times w turned over; with hand -, Z times w. The last member is taken to leave; the order of members
is a name only -/
def leave (A : List Bool → Int) (w : C) (x : List Bool) : Int := A (x ++ [false]) * w.re + A (x ++ [true]) * (- w.im)
theorem member_leaves (Z w : C) (hs : List Int) (h : Int) (x : List Bool) (hx : x.length = hs.length) :
    (h = 1 → leave (group Z (hs ++ [h])) w x = group (mul Z (conj w)) hs x) ∧
    (h = -1 → leave (group Z (hs ++ [h])) w x = group (mul Z w) hs x) := by
  have p0 : phase (hs ++ [h]) (x ++ [false]) = phase hs x := by rw [phase_append hs [h] x [false] hx]; simp [phase, bit]
  have p1 : phase (hs ++ [h]) (x ++ [true]) = phase hs x + h := by rw [phase_append hs [h] x [true] hx]; simp [phase, bit]
  simp only [leave, group, amt, p0, p1, epow_add]
  have c1 : ∀ V : C, mul V (epow (phase hs x)) = mul (epow (phase hs x)) V := fun V => mul_comm' _ _
  rw [c1 (mul Z (conj w)), c1 (mul Z w)]
  generalize epow (phase hs x) = e
  constructor
  · intro h1; subst h1; simp [epow, mul, conj]; grind
  · intro h1; subst h1; simp [epow, mul]; grind

/-- **The order in which groups join does not change the number** (joining_order), for any number of sides: all the quarter
turns commute, so every two meeting questions do -/
theorem J_comm (a b : Nat) (f : List Bool → Int) : J a (J b f) = J b (J a f) := by
  funext x; by_cases h : a = b
  · subst h; rfl
  · simp only [J, getB_flip_other a b x h, getB_flip_other b a x (Ne.symm h), flip_flip_comm a b x]; grind
def meet (j k : Nat) (f : List Bool → Int) : List Bool → Int := fun x => f x - J j (J k f) x
theorem J_sub (a : Nat) (f g : List Bool → Int) : J a (fun x => f x - g x) = fun x => J a f x - J a g x := by
  funext x; simp only [J]; grind
theorem joining_order (j k l m : Nat) (f : List Bool → Int) : meet j k (meet l m f) = meet l m (meet j k f) := by
  have four : J j (J k (J l (J m f))) = J l (J m (J j (J k f))) := by
    rw [J_comm k l, J_comm j l, J_comm k m, J_comm j m]
  funext x
  show f x - J l (J m f) x - J j (J k (fun y => f y - J l (J m f) y)) x = f x - J j (J k f) x - J l (J m (fun y => f y - J j (J k f) y)) x
  rw [J_sub k f (J l (J m f)), J_sub j (J k f) (J k (J l (J m f))), J_sub m f (J j (J k f)), J_sub l (J m f) (J m (J j (J k f)))]
  show f x - J l (J m f) x - (J j (J k f) x - J j (J k (J l (J m f))) x) = f x - J j (J k f) x - (J l (J m f) x - J l (J m (J j (J k f))) x)
  rw [four]; grind

/-! Weights: sums over every case -/
def allL : Nat → List (List Bool)
  | 0 => [[]]
  | n + 1 => (allL n).map (false :: ·) ++ (allL n).map (true :: ·)
def lsum : List (List Bool) → (List Bool → Int) → Int
  | [], _ => 0
  | x :: l, g => g x + lsum l g
theorem lsum_append (l m : List (List Bool)) (g : List Bool → Int) : lsum (l ++ m) g = lsum l g + lsum m g := by
  induction l with
  | nil => simp [lsum]
  | cons x l ih => simp only [List.cons_append, lsum, ih]; omega
theorem lsum_map (l : List (List Bool)) (p : List Bool → List Bool) (g : List Bool → Int) :
    lsum (l.map p) g = lsum l (fun x => g (p x)) := by
  induction l with
  | nil => rfl
  | cons x l ih => simp only [List.map_cons, lsum, ih]
theorem lsum_congr (l : List (List Bool)) (g h : List Bool → Int) (e : ∀ x, x ∈ l → g x = h x) : lsum l g = lsum l h := by
  induction l with
  | nil => rfl
  | cons x l ih => simp only [lsum]; rw [e x (List.mem_cons_self ..), ih (fun y m => e y (List.mem_cons_of_mem _ m))]
theorem lsum_lin (l : List (List Bool)) (g h : List Bool → Int) (a b : Int) :
    lsum l (fun x => a * g x + b * h x) = a * lsum l g + b * lsum l h := by
  induction l with
  | nil => simp [lsum]
  | cons x l ih => simp only [lsum, ih]; grind
theorem mem_allL (n : Nat) (x : List Bool) (m : x ∈ allL n) : x.length = n := by
  induction n generalizing x with
  | zero => simp [allL] at m; subst m; rfl
  | succ n ih =>
    simp only [allL, List.mem_append, List.mem_map] at m
    rcases m with ⟨y, my, rfl⟩ | ⟨y, my, rfl⟩ <;> simp [ih y my]
/-- Swapping one member's answer runs through every case once -/
theorem sum_flip (n j : Nat) (hj : j < n) (g : List Bool → Int) :
    lsum (allL n) (fun x => g (flipAt j x)) = lsum (allL n) g := by
  induction n generalizing j g with
  | zero => omega
  | succ n ih =>
    simp only [allL, lsum_append, lsum_map]
    cases j with
    | zero => simp only [flipAt, Bool.not_false, Bool.not_true]; omega
    | succ j' =>
      simp only [flipAt]
      rw [ih j' (by omega) (fun xs => g (false :: xs)), ih j' (by omega) (fun xs => g (true :: xs))]
/-- A side's amounts and its own quarter turn of them are at a right angle: their pairs sum to 0 -/
theorem inner_turn (n j : Nat) (hj : j < n) (A : List Bool → Int) : lsum (allL n) (fun x => A x * J j A x) = 0 := by
  have e := sum_flip n j hj (fun x => A x * J j A x)
  have e2 : lsum (allL n) (fun x => A (flipAt j x) * J j A (flipAt j x)) = lsum (allL n) (fun x => (-1) * (A x * J j A x) + 0 * A x) := by
    apply lsum_congr; intro x m
    have l := mem_allL n x m
    simp only [J, getB_flip_same j x (by omega), flip_flip_self]
    cases getB j x <;> simp [sg] <;> grind
  rw [e2, lsum_lin] at e; omega
theorem lsum_pair (n m : Nat) (a b : List Bool → Int) :
    lsum (allL n) (fun x => lsum (allL m) (fun y => a x * b y)) = lsum (allL n) a * lsum (allL m) b := by
  have inner : ∀ x, lsum (allL m) (fun y => a x * b y) = a x * lsum (allL m) b := by
    intro x; have := lsum_lin (allL m) b (fun _ => 0) (a x) 0; simp at this; rw [← this]
  simp only [inner]
  have := lsum_lin (allL n) a (fun _ => 0) (lsum (allL m) b) 0; simp at this
  rw [Int.mul_comm]; rw [← this]; apply lsum_congr; intro x _; rw [Int.mul_comm]
/-- **Every meeting is one whole bit** (always_balanced): when two sides that are not linked meet, whatever their amounts,
the two replies weigh the same. In particular when two groups meet -/
theorem meeting_balanced (n m j k : Nat) (hj : j < n) (hk : k < m) (A B : List Bool → Int) :
    lsum (allL n) (fun x => lsum (allL m) (fun y => keepPlus A B 1 j k x y * keepPlus A B 1 j k x y)) =
    lsum (allL n) (fun x => lsum (allL m) (fun y => keepMinus A B 1 j k x y * keepMinus A B 1 j k x y)) := by
  have pt : ∀ x y, keepPlus A B 1 j k x y * keepPlus A B 1 j k x y =
      1 * (keepMinus A B 1 j k x y * keepMinus A B 1 j k x y) + (-4) * ((A x * J j A x) * (B y * J k B y)) := by
    intro x y; simp only [keepPlus, keepMinus]; grind
  have lhs : lsum (allL n) (fun x => lsum (allL m) (fun y => keepPlus A B 1 j k x y * keepPlus A B 1 j k x y)) =
      lsum (allL n) (fun x => 1 * lsum (allL m) (fun y => keepMinus A B 1 j k x y * keepMinus A B 1 j k x y)
        + (-4) * lsum (allL m) (fun y => (A x * J j A x) * (B y * J k B y))) := by
    apply lsum_congr; intro x _; simp only [pt]; exact lsum_lin _ _ _ 1 (-4)
  rw [lhs, lsum_lin, lsum_pair, inner_turn m k hk B]; simp
/-- The quarter turn keeps the weight -/
theorem J_keeps_weight (n j : Nat) (hj : j < n) (f : List Bool → Int) :
    lsum (allL n) (fun x => J j f x * J j f x) = lsum (allL n) (fun x => f x * f x) := by
  rw [← sum_flip n j hj (fun x => f x * f x)]
  apply lsum_congr; intro x _; simp only [J]; cases getB j x <;> simp [sg, Int.neg_mul_neg]
/-- **A member that leaves a group of two or more: the two replies weigh the same** (always_balanced). The two replies are
along w and along E w. Both leave a group on the rest (member_leaves); the second is the quarter turn of the first by any
member that stays, up to sign -/
theorem leave_balanced (Z w : C) (hs : List Int) (n m : Nat) (hn : hs.length = n) (hm : m < n)
    (handm : getI m hs = 1 ∨ getI m hs = -1) :
    lsum (allL n) (fun x => group (mul Z (conj (mul (epow 1) w))) hs x * group (mul Z (conj (mul (epow 1) w))) hs x) =
    lsum (allL n) (fun x => group (mul Z (conj w)) hs x * group (mul Z (conj w)) hs x) := by
  have key : ∀ x, x ∈ allL n → group (mul Z (conj (mul (epow 1) w))) hs x * group (mul Z (conj (mul (epow 1) w))) hs x =
      J m (group (mul Z (conj w)) hs) x * J m (group (mul Z (conj w)) hs) x := by
    intro x mx
    have lx := mem_allL n x mx
    rw [one_turn (mul Z (conj w)) hs x m (by omega) (by omega) handm]
    simp only [group, amt]
    rcases handm with h | h <;> rw [h] <;> simp [epow, mul, conj] <;> grind
  rw [lsum_congr _ _ _ key, J_keeps_weight n m hm]

/-! The shared i. `word` gives every site one i at once: Y = i J, so Y Y = - J J. What counting says about it. -/
/-- A table on one wire, rows (a b) and (c d) -/
structure T2 where (a b c d : Int)
def tm (m n : T2) : T2 := ⟨m.a * n.a + m.b * n.c, m.a * n.b + m.b * n.d, m.c * n.a + m.d * n.c, m.c * n.b + m.d * n.d⟩
def tX : T2 := ⟨0, 1, 1, 0⟩
def tZ : T2 := ⟨1, 0, 0, -1⟩
def tneg (m : T2) : T2 := ⟨-m.a, -m.b, -m.c, -m.d⟩
def tone : T2 := ⟨1, 0, 0, 1⟩
theorem sq_nonneg' (b : Int) : 0 ≤ b * b := by
  rcases Int.le_total 0 b with h | h
  · exact Int.mul_nonneg h h
  · have := Int.mul_nonneg (Int.neg_nonneg_of_nonpos h) (Int.neg_nonneg_of_nonpos h); rwa [Int.neg_mul_neg] at this
/-- **One wire has no local Y** (no_local_y): no table on one wire whose square is a positive multiple t of the plain table
(a question, up to scale, so fractions too) is other to both X and Z. What is other to both is a multiple of J, and J J = -1 -/
theorem no_local_y (m : T2) (t : Int) (ht : 0 < t) (hx : tm m tX = tneg (tm tX m)) (hz : tm m tZ = tneg (tm tZ m))
    (q : tm m m = ⟨t, 0, 0, t⟩) : False := by
  obtain ⟨a, b, c, d⟩ := m
  simp only [tm, tX, tZ, tneg, T2.mk.injEq] at hx hz q
  have ha : a = 0 := by omega
  have hd : d = 0 := by omega
  have hc : c = -b := by omega
  subst ha hd hc
  have : 0 ≤ b * b := sq_nonneg' b
  have e : 0 * 0 + b * -b = t := q.1
  have : b * -b = -(b * b) := by rw [Int.mul_neg]
  omega
/-- **One wire has no local i** (no_local_i): no table on one wire that keeps X and Z (commutes with both) squares to a
negative multiple of the plain table. What keeps both is a multiple of the plain table -/
theorem no_local_i (m : T2) (t : Int) (ht : 0 < t) (hx : tm m tX = tm tX m) (hz : tm m tZ = tm tZ m)
    (q : tm m m = ⟨-t, 0, 0, -t⟩) : False := by
  obtain ⟨a, b, c, d⟩ := m
  simp only [tm, tX, tZ, T2.mk.injEq] at hx hz q
  have hb : b = 0 := by omega
  have hc : c = 0 := by omega
  subst hb hc
  have : 0 ≤ a * a := sq_nonneg' a
  omega
theorem J_sq (j : Nat) (f : List Bool → Int) (x : List Bool) (h : j < x.length) : J j (J j f) x = - f x := by
  simp only [J, getB_flip_same j x h, flip_flip_self]; cases getB j x <;> simp [sg]
theorem J_congr_len (a : Nat) (g h : List Bool → Int) (x : List Bool) (e : ∀ y, y.length = x.length → g y = h y) :
    J a g x = J a h x := by simp only [J]; rw [e _ (flipAt_length a x)]
/-- **A meeting's kept reply is the part where the two quarter turns agree**: there J j J k = -1, so J j = J k -/
theorem kept_same_hand (j k : Nat) (f : List Bool → Int) (x : List Bool) (hj : j < x.length) (hk : k < x.length) :
    J j (J k (meet j k f)) x = - meet j k f x := by
  have e1 : J k (meet j k f) = fun y => J k f y - J k (J j (J k f)) y := J_sub k f _
  have e2 : J k (J j (J k f)) = J j (J k (J k f)) := J_comm k j (J k f)
  rw [e1, J_sub j, e2]
  simp only [meet]
  rw [J_sq j _ x hj, J_sq k f x hk]; omega
/-- **The word relation, from counting** (y_relation): each site's Y is the quarter turn of its own i-wire times that of its
main wire, up to sign (the check scripts read Y as -J'J; in Y Y the signs cancel). On the part where the two i-wires a and b met and kept (the same hand), Y Y = - J J on the main wires c and d -/
theorem y_relation (a b c d : Nat) (F : List Bool → Int) (x : List Bool) (ha : a < x.length) (hb : b < x.length) :
    J a (J c (J b (J d (meet a b F)))) x = - J c (J d (meet a b F)) x := by
  rw [J_comm a c, J_comm b d, J_comm a d]
  have k : ∀ y, y.length = x.length → J a (J b (meet a b F)) y = (fun z => - meet a b F z) y :=
    fun y hy => kept_same_hand a b F y (hy ▸ ha) (hy ▸ hb)
  rw [J_congr_len c _ (J d (fun z => - meet a b F z)) x
    (fun y hy => J_congr_len d _ _ y (fun z hz => k z (hz.trans hy)))]
  simp only [J]; grind
/-- **On a group, every member's quarter turn is one and the same, up to the hands** (one_i): J j = h_j h_k J k. All the
members' i are one i; a member of the other hand reads it as -i -/
theorem one_i (Z : C) (hs : List Int) (x : List Bool) (j k : Nat) (hj : j < x.length) (hk : k < x.length)
    (hl : x.length ≤ hs.length) (handj : getI j hs = 1 ∨ getI j hs = -1) (handk : getI k hs = 1 ∨ getI k hs = -1) :
    J j (group Z hs) x = getI j hs * getI k hs * J k (group Z hs) x := by
  rw [one_turn Z hs x j hj hl handj, one_turn Z hs x k hk hl handk]
  rcases handj with h1 | h1 <;> rcases handk with h2 | h2 <;> rw [h1, h2] <;> simp [group, amt, epow, mul] <;> grind
/-- **Unmet, two sides are an even mix of the same i and the opposite i** (unmet_is_mix): the plain product is the sum of the
two replies of a meeting, which weigh the same (meeting_balanced). With groups, the kept reply has one i for both, the other
the opposite i (groups_join) -/
theorem unmet_is_mix (A B : List Bool → Int) (r : Int) (j k : Nat) (x y : List Bool) :
    2 * (A x * B y * r) = keepPlus A B r j k x y + keepMinus A B r j k x y := by simp only [keepPlus, keepMinus]; grind

/-! One launch. An expression is one launch, and its present state gives what follows. Does one launch give one i-group? -/
/-- X and Z on wire c, on any function of the cases -/
def Xw (c : Nat) (f : List Bool → Int) (x : List Bool) : Int := f (flipAt c x)
def Zw (c : Nat) (f : List Bool → Int) (x : List Bool) : Int := sg (getB c x) * f x
/-- The kept reply of the meeting of i-wires a and b: the part where their quarter turns agree, one i for both -/
def inPart (n a b : Nat) (F : List Bool → Int) : Prop := ∀ x, x.length = n → J a (J b F) x = - F x
theorem J_X_comm (a c : Nat) (h : a ≠ c) (f : List Bool → Int) : J a (Xw c f) = Xw c (J a f) := by
  funext x; simp only [J, Xw, getB_flip_other c a x (Ne.symm h), flip_flip_comm a c x]
theorem J_Z_comm (a c : Nat) (h : a ≠ c) (f : List Bool → Int) : J a (Zw c f) = Zw c (J a f) := by
  funext x; simp only [J, Zw, getB_flip_other a c x h]; grind
theorem J_neg (a : Nat) (g : List Bool → Int) : J a (fun x => - g x) = fun x => - J a g x := by funext x; simp only [J]; grind
theorem J_add (a : Nat) (f g : List Bool → Int) : J a (fun x => f x + g x) = fun x => J a f x + J a g x := by
  funext x; simp only [J]; grind
/-- **Once one i-group, always one** (i_group_kept): every step of `word`, applied or asked, keeps the kept reply of the
i-wires' meeting. J on any wire (so every Y, which is J on an i-wire times J on a main wire), X and Z on every other wire,
and asking a question and keeping a reply (a sum or a difference) -/
theorem i_group_kept (n a b : Nat) (F G : List Bool → Int) (hF : inPart n a b F) (hG : inPart n a b G) :
    (∀ c, inPart n a b (J c F)) ∧
    (∀ c, a ≠ c → b ≠ c → inPart n a b (Xw c F) ∧ inPart n a b (Zw c F)) ∧
    inPart n a b (fun x => F x + G x) ∧ inPart n a b (fun x => F x - G x) := by
  refine ⟨fun c => ?_, fun c ha hb => ⟨?_, ?_⟩, ?_, ?_⟩
  · intro x hx
    rw [J_comm b c, J_comm a c, J_congr_len c _ (fun z => - F z) x (fun y hy => hF y (hy.trans hx)), J_neg]
  · intro x hx
    rw [J_X_comm b c hb, J_X_comm a c ha]
    simp only [Xw]; exact hF _ (by rw [flipAt_length]; exact hx)
  · intro x hx
    rw [J_Z_comm b c hb, J_Z_comm a c ha]
    simp only [Zw]; rw [hF x hx]; grind
  · intro x hx; rw [J_add, J_add]; simp only []; rw [hF x hx, hG x hx]; grind
  · intro x hx; rw [J_sub, J_sub]; simp only []; rw [hF x hx, hG x hx]; grind
theorem X_keeps_weight (n c : Nat) (hc : c < n) (f : List Bool → Int) :
    lsum (allL n) (fun x => Xw c f x * Xw c f x) = lsum (allL n) (fun x => f x * f x) :=
  sum_flip n c hc (fun x => f x * f x)
theorem Z_keeps_weight (n c : Nat) (f : List Bool → Int) :
    lsum (allL n) (fun x => Zw c f x * Zw c f x) = lsum (allL n) (fun x => f x * f x) := by
  apply lsum_congr; intro x _; simp only [Zw]; cases getB c x <;> simp [sg, Int.neg_mul_neg]
/-- **A step that is applied keeps the weight of each hand** (hand_weight_kept): for J on any wire and X, Z on every other wire,
the weight of the same-hand part (F - J a J b F) and of the opposite-hand part (F + J a J b F) do not change -/
theorem hand_weight_kept (n a b c : Nat) (hc : c < n) (F : List Bool → Int) (s : Int) :
    lsum (allL n) (fun x => (J c F x + s * J a (J b (J c F)) x) * (J c F x + s * J a (J b (J c F)) x)) =
      lsum (allL n) (fun x => (F x + s * J a (J b F) x) * (F x + s * J a (J b F) x)) ∧
    (a ≠ c → b ≠ c →
    lsum (allL n) (fun x => (Xw c F x + s * J a (J b (Xw c F)) x) * (Xw c F x + s * J a (J b (Xw c F)) x)) =
      lsum (allL n) (fun x => (F x + s * J a (J b F) x) * (F x + s * J a (J b F) x)) ∧
    lsum (allL n) (fun x => (Zw c F x + s * J a (J b (Zw c F)) x) * (Zw c F x + s * J a (J b (Zw c F)) x)) =
      lsum (allL n) (fun x => (F x + s * J a (J b F) x) * (F x + s * J a (J b F) x))) := by
  let P : List Bool → Int := fun x => F x + s * J a (J b F) x
  refine ⟨?_, fun ha hb => ⟨?_, ?_⟩⟩
  · have e : ∀ x, J c F x + s * J a (J b (J c F)) x = J c P x := by
      intro x; rw [J_comm b c, J_comm a c]; simp only [P, J]; grind
    simp only [e]; exact J_keeps_weight n c hc P
  · have e : ∀ x, Xw c F x + s * J a (J b (Xw c F)) x = Xw c P x := by
      intro x; rw [J_X_comm b c hb, J_X_comm a c ha]; rfl
    simp only [e]; exact X_keeps_weight n c hc P
  · have e : ∀ x, Zw c F x + s * J a (J b (Zw c F)) x = Zw c P x := by
      intro x; rw [J_Z_comm b c hb, J_Z_comm a c ha]; simp only [P, Zw]; grind
    simp only [e]; exact Z_keeps_weight n c P
/-- The plain launch of one wire: its first answer -/
def plain1 (x : List Bool) : Int := if x = [false] then 1 else 0
/-- **The plain launch has no hand** (plain_no_hand): two i-wires, each at its first answer, are both replies of their meeting
at once, with the same weight, and neither is empty -/
theorem plain_no_hand :
    lsum (allL 1) (fun x => lsum (allL 1) (fun y => keepPlus plain1 plain1 1 0 0 x y * keepPlus plain1 plain1 1 0 0 x y)) =
      lsum (allL 1) (fun x => lsum (allL 1) (fun y => keepMinus plain1 plain1 1 0 0 x y * keepMinus plain1 plain1 1 0 0 x y)) ∧
    keepPlus plain1 plain1 1 0 0 [false] [false] = 1 ∧ keepMinus plain1 plain1 1 0 0 [false] [false] = 1 := by
  refine ⟨meeting_balanced 1 1 0 0 (by omega) (by omega) plain1 plain1, ?_, ?_⟩ <;> decide
/-! Two launches meet. Each has its own i-group. Hands are written as signs: J p J q G = s G, with s = -1 for the same hand
(the kept reply) and s = 1 for the opposite hand. All statements are for any amounts G on the cases of n wires. -/
theorem J_smul (a : Nat) (s : Int) (g : List Bool → Int) : J a (fun z => s * g z) = fun z => s * J a g z := by
  funext x; simp only [J]; grind
/-- **Asking Y Y is a meeting of the i-wires** (yy_is_meeting): where the main wires c, d are linked with J c J d = t
(t = 1 or -1), keeping the reply -t of Y Y (Y = J on the i-wire times J on the main wire) is exactly the kept reply of the
meeting of the i-wires a and b -/
theorem yy_is_meeting (n a b c d : Nat) (F : List Bool → Int) (t : Int) (ht : t * t = 1)
    (linked : ∀ x, x.length = n → J c (J d F) x = t * F x) :
    ∀ x, x.length = n → F x + (-t) * J a (J c (J b (J d F))) x = meet a b F x := by
  intro x hx
  rw [J_comm c b, J_congr_len a _ (J b (fun z => t * F z)) x
    (fun y hy => J_congr_len b _ _ y (fun z hz => linked z (hz.trans (hy.trans hx)))), J_smul, J_smul]
  simp only [meet]; grind
/-- **Asking XX and ZZ, keeping +1, links with J J = +1** (xx_zz_link): the run of launch_checks.py. So there the kept reply
of the i-wires' meeting is Y Y = -1 -/
theorem xx_zz_link (n c d : Nat) (F : List Bool → Int) (hcd : c ≠ d)
    (hX : ∀ x, x.length = n → Xw c (Xw d F) x = F x) (hZ : ∀ x, x.length = n → Zw c (Zw d F) x = F x) :
    ∀ x, x.length = n → J c (J d F) x = F x := by
  intro x hx
  have h1 := hX x hx; have h2 := hZ x hx
  simp only [Xw, Zw] at h1 h2; simp only [J]
  rw [getB_flip_other c d x hcd, flip_flip_comm d c x] at *
  rw [h1]; grind
/-- **The word relation for either hand** (y_relation_hand): where J a J b = s on the i-wires, Y Y = s J J on the main
wires. s = -1 (the kept reply) is one i; s = 1 is the other reply, the same i read as -i on one site -/
theorem y_relation_hand (n a b c d : Nat) (F : List Bool → Int) (s : Int)
    (hs : ∀ x, x.length = n → J a (J b F) x = s * F x) :
    ∀ x, x.length = n → J a (J c (J b (J d F))) x = s * J c (J d F) x := by
  intro x hx
  rw [J_comm a c, J_comm b d, J_comm a d,
    J_congr_len c _ (J d (fun z => s * F z)) x (fun y hy => J_congr_len d _ _ y (fun z hz => hs z (hz.trans (hy.trans hx)))),
    J_smul, J_smul]
/-- **Within a hand, two turns are one turn** (turn_swap): where J p J q = s, J q = - s J p. This is one_i for any amounts -/
theorem turn_swap (n p q : Nat) (s : Int) (G : List Bool → Int) (hp : p < n)
    (h : ∀ y, y.length = n → J p (J q G) y = s * G y) : ∀ y, y.length = n → J q G y = - s * J p G y := by
  intro y hy
  have e1 := J_sq p (J q G) y (hy ▸ hp)
  have e2 : J p (J p (J q G)) y = J p (fun z => s * G z) y := J_congr_len p _ _ y (fun z hz => h z (hz.trans hy))
  rw [J_smul] at e2; grind
/-- **A meeting keeps every hand already there** (hand_kept_by_meet), whatever is met and whichever reply is kept -/
theorem hand_kept_by_meet (n p q a b : Nat) (s r : Int) (F : List Bool → Int)
    (h : ∀ y, y.length = n → J p (J q F) y = s * F y) :
    ∀ y, y.length = n → J p (J q (fun z => F z + r * J a (J b F) z)) y = s * (F y + r * J a (J b F) y) := by
  intro y hy
  have c : J p (J q (J a (J b F))) = J a (J b (J p (J q F))) := by
    rw [J_comm q a, J_comm p a, J_comm q b, J_comm p b]
  have e : J a (J b (J p (J q F))) y = J a (J b (fun z => s * F z)) y :=
    J_congr_len a _ _ y (fun z hz => J_congr_len b _ _ z (fun w hw => h w (hw.trans (hz.trans hy))))
  rw [J_add, J_add, J_smul, J_smul]; simp only []; rw [h y hy, c, e, J_smul, J_smul]; grind
/-- **Two launches meet: their i-groups become one** (launches_join). Launch A has i-wires a, a' of hand sA; launch B has b, b'
of hand sB. One meeting of a with b, with reply s, gives every member of A and every member of B the hand sA sB s. With one
i in each launch (sA = sB = -1) and the kept reply (s = -1): the same hand, one i for both launches -/
theorem launches_join (n a a' b b' : Nat) (sA sB s : Int) (G : List Bool → Int) (ha : a < n) (hb : b < n)
    (hA : ∀ y, y.length = n → J a (J a' G) y = sA * G y) (hB : ∀ y, y.length = n → J b (J b' G) y = sB * G y)
    (hM : ∀ y, y.length = n → J a (J b G) y = s * G y) :
    ∀ x, x.length = n → J a' (J b' G) x = sA * sB * s * G x := by
  intro x hx
  have tA := turn_swap n a a' sA G ha hA
  have tB := turn_swap n b b' sB G hb hB
  have e1 : J a' (J b' G) x = J a' (fun z => - sB * J b G z) x := J_congr_len a' _ _ x (fun z hz => tB z (hz.trans hx))
  rw [e1, J_smul]; dsimp only; rw [J_comm a' b]
  have e2 : J b (J a' G) x = J b (fun z => - sA * J a G z) x := J_congr_len b _ _ x (fun z hz => tA z (hz.trans hx))
  rw [e2, J_smul]; dsimp only; rw [← J_comm a b, hM x hx]; grind
/-- **Hands compose around meetings** (hands_compose): after A meets B with s and B meets C with t, the hand of A and C is
already - s t. So the meeting that closes a cycle is forced: one of its replies is empty -/
theorem hands_compose (n a b c : Nat) (s t : Int) (G : List Bool → Int) (hb : b < n)
    (hab : ∀ y, y.length = n → J a (J b G) y = s * G y) (hbc : ∀ y, y.length = n → J b (J c G) y = t * G y) :
    ∀ x, x.length = n → J a (J c G) x = - s * t * G x := by
  intro x hx
  have tc := turn_swap n b c t G hb hbc
  have e : J a (J c G) x = J a (fun z => - t * J b G z) x := J_congr_len a _ _ x (fun z hz => tc z (hz.trans hx))
  rw [e, J_smul]; dsimp only; rw [hab x hx]; grind

/-! The record's meeting of two independently continuing expressions (Dec 20): "Two meet. Two change. Two remain two."
"Sharing an answer does not merge those histories." What each launch holds alone, after its i-wire meets another's. -/
/-- **Two remain two** (alone_after_meeting): launch A (amounts A, its i-wire j) and launch B (amounts B, its i-wire k), not
linked, meet at their i-wires. Whichever reply is kept, what A holds alone (its table, summed over B's cases) is its own
table plus that table turned by its own i, times B's weight. Every question of A keeps its own i, so no count of A changes
(two_launches_checks.py, record_meeting_checks.py) -/
theorem alone_after_meeting (n m j k : Nat) (hk : k < m) (A B : List Bool → Int) (x x' : List Bool) (r : Int) (hr : r * r = 1) :
    lsum (allL m) (fun y => (A x * B y - r * (J j A x * J k B y)) * (A x' * B y - r * (J j A x' * J k B y))) =
      lsum (allL m) (fun y => B y * B y) * (A x * A x' + J j A x * J j A x') := by
  have e : ∀ y, (A x * B y - r * (J j A x * J k B y)) * (A x' * B y - r * (J j A x' * J k B y)) =
      (A x * A x') * (B y * B y) + (- r * (A x * J j A x' + J j A x * A x')) * (B y * J k B y)
        + (r * r * (J j A x * J j A x')) * (J k B y * J k B y) := by intro y; grind
  simp only [e]
  have l3 : ∀ (a b c : Int) (f g h : List Bool → Int), lsum (allL m) (fun y => a * f y + b * g y + c * h y)
      = a * lsum (allL m) f + b * lsum (allL m) g + c * lsum (allL m) h := by
    intro a b c f g h
    rw [lsum_congr (allL m) (fun y => a * f y + b * g y + c * h y) (fun y => 1 * (a * f y + b * g y) + c * h y)
      (fun y _ => by grind), lsum_lin, lsum_lin]; grind
  have h3 := l3 (A x * A x') (-r * (A x * J j A x' + J j A x * A x')) (r * r * (J j A x * J j A x'))
    (fun y => B y * B y) (fun y => B y * J k B y) (fun y => J k B y * J k B y)
  rw [h3, inner_turn m k hk B, J_keeps_weight m k hk B, hr]; grind
/-- The same for B alone (alone_after_meeting_B): its table, summed over A's cases, is its own table plus that table turned
by its own i, times A's weight -/
theorem alone_after_meeting_B (n m j k : Nat) (hj : j < n) (A B : List Bool → Int) (y y' : List Bool) (r : Int) (hr : r * r = 1) :
    lsum (allL n) (fun x => (A x * B y - r * (J j A x * J k B y)) * (A x * B y' - r * (J j A x * J k B y'))) =
      lsum (allL n) (fun x => A x * A x) * (B y * B y' + J k B y * J k B y') := by
  have e : ∀ x, (A x * B y - r * (J j A x * J k B y)) * (A x * B y' - r * (J j A x * J k B y')) =
      (B y * B y') * (A x * A x) + (- r * (B y * J k B y' + J k B y * B y')) * (A x * J j A x)
        + (r * r * (J k B y * J k B y')) * (J j A x * J j A x) := by intro x; grind
  simp only [e]
  have l3 : ∀ (a b c : Int) (f g h : List Bool → Int), lsum (allL n) (fun x => a * f x + b * g x + c * h x)
      = a * lsum (allL n) f + b * lsum (allL n) g + c * lsum (allL n) h := by
    intro a b c f g h
    rw [lsum_congr (allL n) (fun x => a * f x + b * g x + c * h x) (fun x => 1 * (a * f x + b * g x) + c * h x)
      (fun x _ => by grind), lsum_lin, lsum_lin]; grind
  have h3 := l3 (B y * B y') (-r * (B y * J k B y' + J k B y * B y')) (r * r * (J k B y * J k B y'))
    (fun x => A x * A x) (fun x => A x * J j A x) (fun x => J j A x * J j A x)
  rw [h3, inner_turn n j hj A, J_keeps_weight n j hj A, hr]; grind
end GroupsAll
#print axioms GroupsAll.epow_add
#print axioms GroupsAll.one_turn
#print axioms GroupsAll.groups_join
#print axioms GroupsAll.forced_inside
#print axioms GroupsAll.member_leaves
#print axioms GroupsAll.joining_order
#print axioms GroupsAll.sum_flip
#print axioms GroupsAll.inner_turn
#print axioms GroupsAll.meeting_balanced
#print axioms GroupsAll.J_keeps_weight
#print axioms GroupsAll.leave_balanced
#print axioms GroupsAll.no_local_y
#print axioms GroupsAll.no_local_i
#print axioms GroupsAll.kept_same_hand
#print axioms GroupsAll.y_relation
#print axioms GroupsAll.one_i
#print axioms GroupsAll.unmet_is_mix
#print axioms GroupsAll.i_group_kept
#print axioms GroupsAll.hand_weight_kept
#print axioms GroupsAll.plain_no_hand
#print axioms GroupsAll.yy_is_meeting
#print axioms GroupsAll.turn_swap
#print axioms GroupsAll.hand_kept_by_meet
#print axioms GroupsAll.launches_join
#print axioms GroupsAll.hands_compose
#print axioms GroupsAll.alone_after_meeting
#print axioms GroupsAll.xx_zz_link
#print axioms GroupsAll.y_relation_hand
#print axioms GroupsAll.alone_after_meeting_B
