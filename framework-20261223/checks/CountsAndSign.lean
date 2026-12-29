import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.List
import Mathlib.Algebra.BigOperators.Ring.List
import Mathlib.Algebra.Group.TypeTags.Basic
/-! # Counts and the sign. Lean 4.15.0, Mathlib. Agent-written, Dec 29, 2026.
The one line of step 124, "a third that goes into both makers drops out", is not used here. Instead: the answers are in any commutative group A, they add up over firing but
for something that depends on the two meanings that fire, and no meaning is singled out. What can such a reading say? (CHAIN step 128; section 3: step 134.) -/
namespace CountsAndSign
/-! ## 1. Every frame: the order of the makers enters as something that is its own opposite -/
/-- a frame with its charge (steps 23, 61), as in OrderEverywhere.lean -/
structure Frame where
  V : Type
  add : V → V → V
  B : V → V → Bool
  q : V → Bool
  comm : ∀ a b, add a b = add b a
  back : ∀ a b, add (add a b) b = a
  Bsymm : ∀ x y, B x y = B y x
  Badd : ∀ x y w, B (add x y) w = xor (B x w) (B y w)
  Bself : ∀ x, B x x = false
  charge : ∀ x y, q (add x y) = xor (xor (q x) (q y)) (B x y)
variable (W : Frame) {A : Type} [AddCommGroup A]
def turn (a v : W.V) : W.V := if W.B v a then W.add v a else v
/-- what a change of names c adds to a rule: it changes the answer on a thing by c of its meaning, and no comparison of two things with one meaning -/
def names (c : W.V → A) (p r : W.V) : A := c p + c r - c (W.add p r)
/-- the rule b is the same after every turn by a charged item, up to names -/
def SinglesNone (b : W.V → W.V → A) : Prop :=
  ∀ a, W.q a = true → ∃ c : W.V → A, ∀ p r, W.q p = true → W.q r = true → W.B p r = true → b (turn W a p) (turn W a r) = b p r + names W c p r
/-- what the order of the makers does to the answer: [u, v] against [v, u] -/
def tells (b : W.V → W.V → A) (p r : W.V) : A := b p r - b r p
theorem tells_neg (b : W.V → W.V → A) (p r : W.V) : tells W b r p = - tells W b p r := by unfold tells; abel
theorem tells_turned (b : W.V → W.V → A) (h : SinglesNone W b) (a p r : W.V) (qa : W.q a = true) (qp : W.q p = true) (qr : W.q r = true)
    (o : W.B p r = true) : tells W b (turn W a p) (turn W a r) = tells W b p r := by
  obtain ⟨c, hc⟩ := h a qa
  unfold tells names at *
  rw [hc p r qp qr o, hc r p qr qp (by rw [W.Bsymm]; exact o), W.comm r p]; abel
theorem one_turn (b : W.V → W.V → A) (h : SinglesNone W b) (p r r' : W.V) (qp : W.q p = true) (qr : W.q r = true) (qr' : W.q r' = true)
    (o : W.B p r = true) (o' : W.B p r' = true) (l : W.B r r' = true) : tells W b p r' = tells W b p r := by
  have qa : W.q (W.add r r') = true := by rw [W.charge, qr, qr', l]; rfl
  have t := tells_turned W b h (W.add r r') p r qa qp qr o
  have e1 : turn W (W.add r r') p = p := by unfold turn; rw [W.Bsymm p, W.Badd, W.Bsymm r p, W.Bsymm r' p, o, o']; rfl
  have e2 : turn W (W.add r r') r = r' := by
    unfold turn; rw [W.Bsymm r, W.Badd, W.Bself, W.Bsymm r' r, l]
    show W.add r (W.add r r') = r'
    rw [W.comm r (W.add r r'), W.comm r r', W.back]
  rw [e1, e2] at t; exact t
theorem shared_member (b : W.V → W.V → A) (h : SinglesNone W b) (p r r' : W.V) (qp : W.q p = true) (qr : W.q r = true) (qr' : W.q r' = true)
    (o : W.B p r = true) (o' : W.B p r' = true) : tells W b p r' = tells W b p r := by
  cases l : W.B r r' with
  | true => exact one_turn W b h p r r' qp qr qr' o o' l
  | false =>
    have q2 : W.q (W.add r p) = true := by rw [W.charge, qr, qp, W.Bsymm r p, o]; rfl
    have o2 : W.B p (W.add r p) = true := by rw [W.Bsymm, W.Badd, W.Bself, W.Bsymm r p, o]; rfl
    have l1 : W.B r (W.add r p) = true := by rw [W.Bsymm, W.Badd, W.Bself, o]; rfl
    have l2 : W.B (W.add r p) r' = true := by rw [W.Badd, l, o']; rfl
    rw [one_turn W b h p (W.add r p) r' qp q2 qr' o2 o' l2, one_turn W b h p r (W.add r p) qp qr q2 o o2 l1]
/-- **1. Two, once more.** In every frame and for answers in any commutative group: what the order of the makers does is the same for p, r as for r, p. So it is its own opposite:
twice it is nothing. -/
theorem order_is_two (b : W.V → W.V → A) (h : SinglesNone W b) (p r : W.V) (qp : W.q p = true) (qr : W.q r = true) (o : W.B p r = true) :
    tells W b r p = tells W b p r ∧ tells W b p r + tells W b p r = 0 := by
  have o' : W.B r p = true := by rw [W.Bsymm]; exact o
  have qs : W.q (W.add p r) = true := by rw [W.charge, qp, qr, o]; rfl
  have ps : W.B p (W.add p r) = true := by rw [W.Bsymm, W.Badd, W.Bself, o']; rfl
  have rs : W.B r (W.add p r) = true := by rw [W.Bsymm, W.Badd, W.Bself, o]; rfl
  have s1 := shared_member W b h p r (W.add p r) qp qr qs o ps
  have s2 := shared_member W b h (W.add p r) p r qs qp qr (by rw [W.Bsymm]; exact ps) (by rw [W.Bsymm]; exact rs)
  have s3 := shared_member W b h r p (W.add p r) qr qp qs o' rs
  have e : tells W b r p = tells W b p r := by
    rw [← s3, ← s1, tells_neg W b (W.add p r) r, s2, tells_neg W b p (W.add p r), neg_neg]
  refine ⟨e, ?_⟩
  have k := tells_neg W b p r; rw [e] at k
  calc tells W b p r + tells W b p r = tells W b p r + - tells W b p r := by rw [← k]
    _ = 0 := by abel
/-- charged meanings joined by a run of other pairs -/
inductive Linked : W.V → W.V → Prop
  | here (p : W.V) : Linked p p
  | step (p r s : W.V) : Linked p r → W.q r = true → W.q s = true → W.B r s = true → Linked p s
/-- **2.** And it is one and the same at every firing that is linked to the first. -/
theorem one_for_all (b : W.V → W.V → A) (h : SinglesNone W b) (p r : W.V) (qp : W.q p = true) (qr : W.q r = true) (o : W.B p r = true)
    (p' : W.V) (l : Linked W p p') : ∀ r', W.q p' = true → W.q r' = true → W.B p' r' = true → tells W b p' r' = tells W b p r := by
  induction l with
  | here => intro r' _ qr' o'; exact shared_member W b h p r r' qp qr qr' o o'
  | step m s _ qm qs os ih =>
    intro r' _ qr' o'
    rw [shared_member W b h s m r' qs qm qr' (by rw [W.Bsymm]; exact os) o', (order_is_two W b h m s qm qs os).1, ih s qm qs os]
/-! ## 2. One pair: all that such a reading can say -/
inductive M where
  | x | y | z
deriving DecidableEq
open M
def third : M → M → M
  | .x, .y => z | .y, .x => z | .y, .z => x | .z, .y => x | .z, .x => y | .x, .z => y
  | p, _ => p
def nx : M → M
  | .x => y | .y => z | .z => x
def sw : M → M
  | .x => y | .y => x | .z => z
def sign (p r : M) : Bool := decide (p = nx r)
inductive Th where
  | x | y
  | made (u v : Th)
def mean : Th → M
  | .x => x
  | .y => y
  | .made u v => third (mean u) (mean v)
inductive Made : Th → Prop
  | x : Made .x
  | y : Made .y
  | fire (u v : Th) : Made u → Made v → mean u ≠ mean v → Made (.made u v)
def rd : Th → Bool
  | .x => false
  | .y => false
  | .made u v => xor (xor (rd u) (rd v)) (sign (mean u) (mean v))
/-- how often x went in, and how often y -/
def nX : Th → ℕ
  | .x => 1
  | .y => 0
  | .made u v => nX u + nX v
def nY : Th → ℕ
  | .x => 0
  | .y => 1
  | .made u v => nY u + nY v
/-- a reading that adds up, but for a rule b on the two meanings that fire; X₀ and Y₀ are its answers on x and y -/
def say (X₀ Y₀ : A) (b : M → M → A) : Th → A
  | .x => X₀
  | .y => Y₀
  | .made u v => say X₀ Y₀ b u + say X₀ Y₀ b v + b (mean u) (mean v)
/-- the rule stays the same, up to names, when the three meanings change places by g -/
def Same (g : M → M) (b : M → M → A) : Prop := ∃ c : M → A, ∀ p r, p ≠ r → b (g p) (g r) = b p r + (c p + c r - c (third p r))
def bit (e : Bool) (a : A) : A := if e then a else 0
/-- **3. The rule.** If it singles out no meaning (the round and the swap keep it, up to names), it is names and the sign, with an a that is its own opposite. -/
theorem rule_is (b : M → M → A) (h : Same nx b) (k : Same sw b) :
    ∃ (c : M → A) (a : A), a + a = 0 ∧ ∀ p r, p ≠ r → b p r = c p + c r - c (third p r) + bit (sign p r) a := by
  obtain ⟨n, hn⟩ := h
  obtain ⟨m, hm⟩ := k
  have n1 := hn x y (by decide); have n2 := hn y x (by decide); have n3 := hn y z (by decide); have n4 := hn z y (by decide)
  have m1 := hm x y (by decide); have m2 := hm y x (by decide); have m3 := hm y z (by decide); have m5 := hm x z (by decide); have m6 := hm z x (by decide)
  simp only [nx, sw, third] at n1 n2 n3 n4 m1 m2 m3 m5 m6
  have hS : b y x - b x y = m x + m y - m z := by rw [m1]; abel
  have hS' : b x y - b y x = m y + m x - m z := sub_eq_iff_eq_add'.mpr m2
  have a2 : (b y x - b x y) + (b y x - b x y) = 0 := by
    have : b y x - b x y = b x y - b y x := by rw [hS, hS']; abel
    calc (b y x - b x y) + (b y x - b x y) = (b x y - b y x) + (b y x - b x y) := by rw [← this]
      _ = 0 := by abel
  have zy : b z y = b y z + (b y x - b x y) := by rw [n2, n1]; abel
  have xz : b x z = b z x + (b y x - b x y) := by rw [n4, n3, n2, n1]; abel
  have hzx : b z x = b x y + n y + n y := by rw [n3, n1]; abel
  have hyz : b y z = b x y + (n y - m z + m x) + (n y - m z + m x) := by
    have e : b y z + (m y + m z - m x) = b z x + (m x + m y - m z) := by rw [← m3, xz, hS]
    have e2 : b y z = b z x + (m x + m y - m z) - (m y + m z - m x) := eq_sub_of_add_eq e
    rw [e2, hzx]; abel
  refine ⟨fun | .x => b x y + n y | .y => b x y + (n y - m z + m x) | .z => b x y + n y + n y - m z + m x, b y x - b x y, a2, ?_⟩
  intro p r o
  cases p <;> cases r <;> first | exact absurd rfl o | skip
  · show b x y = _ + (0 : A); simp only [third]; abel
  · show b x z = _ + (b y x - b x y); rw [xz, hzx]; simp only [third]; abel
  · show b y x = _ + (b y x - b x y); simp only [third]; abel
  · show b y z = _ + (0 : A); rw [hyz]; simp only [third]; abel
  · show b z x = _ + (0 : A); rw [hzx]; simp only [third]; abel
  · show b z y = _ + (b y x - b x y); rw [zy, hyz]; simp only [third]; abel
theorem bit_xor (e f : Bool) (a : A) (h : a + a = 0) : bit (xor e f) a = bit e a + bit f a := by
  cases e <;> cases f <;> simp [bit, h]
/-- **4. All that it can say.** Such a reading, in any commutative group: how often x went in, how often y went in, the sign, and a name for each meaning. Nothing else of how a
thing was made: not the order beyond the sign, not the depth, not the brackets. -/
theorem all_it_says (X₀ Y₀ : A) (b : M → M → A) (h : Same nx b) (k : Same sw b) :
    ∃ (X Y a : A) (c : M → A), a + a = 0 ∧ ∀ d, Made d → say X₀ Y₀ b d = nX d • X + nY d • Y + bit (rd d) a - c (mean d) := by
  obtain ⟨c, a, a2, hb⟩ := rule_is b h k
  refine ⟨X₀ + c x, Y₀ + c y, a, c, a2, fun d m => ?_⟩
  induction m with
  | x => show X₀ = (1 : ℕ) • (X₀ + c x) + (0 : ℕ) • (Y₀ + c y) + 0 - c x; rw [one_nsmul, zero_nsmul]; abel
  | y => show Y₀ = (0 : ℕ) • (X₀ + c x) + (1 : ℕ) • (Y₀ + c y) + 0 - c y; rw [one_nsmul, zero_nsmul]; abel
  | fire u v _ _ o iu iv =>
    show say X₀ Y₀ b u + say X₀ Y₀ b v + b (mean u) (mean v) = (nX u + nX v) • (X₀ + c x) + (nY u + nY v) • (Y₀ + c y) +
      bit (xor (xor (rd u) (rd v)) (sign (mean u) (mean v))) a - c (third (mean u) (mean v))
    rw [iu, iv, hb _ _ o, bit_xor _ _ a a2, bit_xor _ _ a a2, add_nsmul, add_nsmul]; abel
/-- the sign meets the one line of step 124 -/
theorem sign_drops (s t c : Th) (st : mean s ≠ mean t) (sc : mean s ≠ mean c) (tc : mean t ≠ mean c) :
    mean (.made (.made s c) (.made t c)) = mean (.made s t) ∧ rd (.made (.made s c) (.made t c)) = rd (.made s t) := by
  refine ⟨?_, ?_⟩
  · show third (third _ _) (third _ _) = third _ _
    revert st sc tc; cases mean s <;> cases mean t <;> cases mean c <;> decide
  · show xor (xor (xor (xor (rd s) (rd c)) (sign (mean s) (mean c))) (xor (xor (rd t) (rd c)) (sign (mean t) (mean c)))) (sign (third (mean s) (mean c)) (third (mean t) (mean c))) =
      xor (xor (rd s) (rd t)) (sign (mean s) (mean t))
    revert st sc tc; cases mean s <;> cases mean t <;> cases mean c <;> cases rd s <;> cases rd t <;> cases rd c <;> decide
/-- **5. What the one line rules out is counting beyond twos, and nothing else.** For a reading as in 4: a third that goes into both makers drops out, always, exactly when what x adds
and what y adds are nothing if added twice. -/
theorem line_is_by_twos (X Y a : A) (c : M → A) (W : Th → A) (hW : ∀ d, Made d → W d = nX d • X + nY d • Y + bit (rd d) a - c (mean d)) :
    (∀ s t c, Made s → Made t → Made c → mean s ≠ mean t → mean s ≠ mean c → mean t ≠ mean c → W (.made (.made s c) (.made t c)) = W (.made s t)) ↔
      X + X = 0 ∧ Y + Y = 0 := by
  have diff : ∀ s t c, Made s → Made t → Made c → mean s ≠ mean t → mean s ≠ mean c → mean t ≠ mean c →
      W (.made (.made s c) (.made t c)) = W (.made s t) + (nX c • (X + X) + nY c • (Y + Y)) := fun s t e ms mt me st sc tc => by
    have o : mean (.made s e) ≠ mean (.made t e) := by
      show third _ _ ≠ third _ _; revert st sc tc; cases mean s <;> cases mean t <;> cases mean e <;> decide
    rw [hW _ (.fire _ _ (.fire _ _ ms me sc) (.fire _ _ mt me tc) o), hW _ (.fire _ _ ms mt st), (sign_drops s t e st sc tc).1, (sign_drops s t e st sc tc).2]
    show (nX s + nX e + (nX t + nX e)) • X + (nY s + nY e + (nY t + nY e)) • Y + _ - _ = (nX s + nX t) • X + (nY s + nY t) • Y + _ - _ + _
    simp only [add_nsmul, nsmul_add]; abel
  constructor
  · intro h
    have xy : Made (.made .x .y) := .fire _ _ .x .y (by decide)
    have h1 := h .y (.made .x .y) .x .y xy .x (by decide) (by decide) (by decide)
    have h2 := h .x (.made .x .y) .y .x xy .y (by decide) (by decide) (by decide)
    rw [diff .y (.made .x .y) .x .y xy .x (by decide) (by decide) (by decide)] at h1
    rw [diff .x (.made .x .y) .y .x xy .y (by decide) (by decide) (by decide)] at h2
    have k1 := add_right_eq_self.mp h1
    have k2 := add_right_eq_self.mp h2
    constructor
    · simpa [nX, nY] using k1
    · simpa [nX, nY] using k2
  · rintro ⟨h1, h2⟩ s t e ms mt me st sc tc
    rw [diff s t e ms mt me st sc tc, h1, h2]; simp
/-! ## 3. How a thing may be weighed (CHAIN step 134) -/
section Weigh
/-- a weight in a commutative group G (for example the positive reals, or the reals without 0): the weight of [u, v] is that of u times that of v, times a factor that depends on the two
meanings that fire -/
def weigh {G : Type} [CommGroup G] (X₀ Y₀ : G) (β : M → M → G) : Th → G
  | .x => X₀
  | .y => Y₀
  | .made u v => weigh X₀ Y₀ β u * weigh X₀ Y₀ β v * β (mean u) (mean v)
/-- the factor stays the same, up to a scale for each meaning, when the three meanings change places by g -/
def SameScale {G : Type} [CommGroup G] (g : M → M) (β : M → M → G) : Prop :=
  ∃ c : M → G, ∀ p r, p ≠ r → β (g p) (g r) = β p r * (c p * c r / c (third p r))
/-- **6. Two ways to weigh.** If no meaning is singled out, the weight is the product of the weights of the start items, times an e for each thing of the other sign, with e · e = 1, up
to a scale for each meaning. In the numbers e is 1 or −1. -/
theorem two_ways_to_weigh {G : Type} [CommGroup G] (X₀ Y₀ : G) (β : M → M → G) (h : SameScale nx β) (k : SameScale sw β) :
    ∃ (X Y e : G) (c : M → G), e * e = 1 ∧ ∀ d, Made d → weigh X₀ Y₀ β d = X ^ nX d * Y ^ nY d * (if rd d then e else 1) / c (mean d) := by
  obtain ⟨X, Y, a, c, a2, H⟩ := all_it_says (A := Additive G) (Additive.ofMul X₀) (Additive.ofMul Y₀) (fun p r => Additive.ofMul (β p r)) h k
  refine ⟨X.toMul, Y.toMul, a.toMul, fun p => (c p).toMul, a2, fun d m => ?_⟩
  have e : ∀ d, Additive.toMul (say (A := Additive G) (Additive.ofMul X₀) (Additive.ofMul Y₀) (fun p r => Additive.ofMul (β p r)) d) = weigh X₀ Y₀ β d := by
    intro d; induction d with
    | x => rfl
    | y => rfl
    | made u v iu iv => show Additive.toMul (say _ _ _ u) * Additive.toMul (say _ _ _ v) * β _ _ = _; rw [iu, iv]; rfl
  have q := congrArg Additive.toMul (H d m)
  rw [e] at q; rw [q]
  show _ * _ * Additive.toMul (bit (rd d) a) / _ = _
  congr 2
end Weigh
section Totals
variable {R : Type} [CommRing R]
/-- all things at most n deep: the start items, and [u, v] for all u and v of other meaning that are there -/
def fired (L : List Th) : List Th := L.flatMap fun u => L.flatMap fun v => if mean u ≠ mean v then [Th.made u v] else []
def upTo : ℕ → List Th
  | 0 => [.x, .y]
  | n + 1 => [Th.x, Th.y] ++ fired (upTo n)
/-- the weight with e = -1 -/
def signed (X Y : R) (d : Th) : R := X ^ nX d * Y ^ nY d * (if rd d then -1 else 1)
/-- the total of f over the things of L with meaning m -/
def total (f : Th → R) (L : List Th) (m : M) : R := (L.map fun d => if mean d = m then f d else 0).sum
theorem total_append (f : Th → R) (L K : List Th) (m : M) : total f (L ++ K) m = total f L m + total f K m := by simp [total]
theorem total_flat (f : Th → R) (m : M) (g : Th → List Th) (L : List Th) : total f (L.flatMap g) m = (L.map fun u => total f (g u) m).sum := by
  induction L with
  | nil => simp [total]
  | cons u L ih => simp only [List.flatMap_cons, total_append, ih, List.map_cons, List.sum_cons]
theorem by_meaning (f : Th → R) (g : M → R) (L : List Th) : (L.map fun v => f v * g (mean v)).sum = total f L x * g x + total f L y * g y + total f L z * g z := by
  induction L with
  | nil => simp [total]
  | cons v L ih =>
    simp only [List.map_cons, List.sum_cons, ih, total]
    cases mean v <;> simp <;> ring
theorem signed_made (X Y : R) (u v : Th) : signed X Y (.made u v) = signed X Y u * signed X Y v * (if sign (mean u) (mean v) then -1 else 1) := by
  unfold signed
  show X ^ (nX u + nX v) * Y ^ (nY u + nY v) * (if xor (xor (rd u) (rd v)) (sign (mean u) (mean v)) then -1 else 1) = _
  rw [pow_add, pow_add]; cases rd u <;> cases rd v <;> cases sign (mean u) (mean v) <;> simp <;> ring
/-- **7. With e = −1 all that is made cancels.** In any commutative ring, for any weights, at every depth: the total for each meaning is that of the start. -/
theorem only_the_start (X Y : R) (n : ℕ) (m : M) : total (signed X Y) (upTo n) m = total (signed X Y) [.x, .y] m := by
  cases n with
  | zero => rfl
  | succ n =>
    show total _ ([Th.x, Th.y] ++ fired (upTo n)) m = _
    rw [total_append, add_right_eq_self]
    unfold fired; rw [total_flat]
    have inner : ∀ u : Th, total (signed X Y) ((upTo n).flatMap fun v => if mean u ≠ mean v then [Th.made u v] else []) m =
        signed X Y u * ((upTo n).map fun v => signed X Y v * (if mean u ≠ mean v ∧ third (mean u) (mean v) = m then (if sign (mean u) (mean v) then -1 else 1) else 0)).sum := by
      intro u; rw [total_flat, ← List.sum_map_mul_left]; congr 1; apply List.map_congr_left; intro v _
      by_cases o : mean u = mean v
      · simp [o, total]
      · by_cases q : third (mean u) (mean v) = m
        · simp [o, q, total, signed_made, mean, mul_assoc]
        · simp [o, q, total, mean]
    simp only [inner]
    have outer := by_meaning (signed X Y) (fun p => total (signed X Y) (upTo n) x * (if p ≠ x ∧ third p x = m then (if sign p x then -1 else 1) else 0) +
      total (signed X Y) (upTo n) y * (if p ≠ y ∧ third p y = m then (if sign p y then -1 else 1) else 0) +
      total (signed X Y) (upTo n) z * (if p ≠ z ∧ third p z = m then (if sign p z then -1 else 1) else 0)) (upTo n)
    have e : ∀ u : Th, ((upTo n).map fun v => signed X Y v * (if mean u ≠ mean v ∧ third (mean u) (mean v) = m then (if sign (mean u) (mean v) then -1 else 1) else 0)).sum = _ :=
      fun u => by_meaning (signed X Y) (fun r => if mean u ≠ r ∧ third (mean u) r = m then (if sign (mean u) r then -1 else 1) else 0) (upTo n)
    simp only [e]; rw [outer]
    cases m <;> simp [third, sign, nx] <;> ring
end Totals
end CountsAndSign
#print axioms CountsAndSign.order_is_two
#print axioms CountsAndSign.one_for_all
#print axioms CountsAndSign.rule_is
#print axioms CountsAndSign.all_it_says
#print axioms CountsAndSign.line_is_by_twos
#print axioms CountsAndSign.two_ways_to_weigh
#print axioms CountsAndSign.only_the_start
