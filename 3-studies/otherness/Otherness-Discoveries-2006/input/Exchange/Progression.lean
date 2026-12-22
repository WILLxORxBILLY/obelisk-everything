import Mathlib.Logic.Function.Iterate
import Mathlib.Algebra.Group.Defs
import Mathlib.Data.Nat.Init

/-!
# Reciprocal scaling along a single free progression

The port type has one distinguished element and no algebraic structure.
The integers used to count iterations are external. Translations on different
progressions need not commute. J t 0 = 0 is a placeholder for the exchanged
point at infinity. Two successive J's act correctly even at zero.
-/
namespace Forcing.Progression
open Function
variable {A : Type*} [Zero A]

def N (T : A → A → A) (n : ℕ) (x : A) := (T x)^[n] 0
def Free (T : A → A → A) (x : A) : Prop := ∀ n : ℕ, 0 < n → N T n x ≠ 0

/-- A local identity suffices for the powers law used below. -/
theorem powers_of_sandwich {T : A → A → A} (origin : ∀ a, T a 0 = a)
    (identity : ∀ x, T 0 x = x)
    (sandwich : ∀ a b x, T (T a (T b a)) x = T a (T b (T a x)))
    (a : A) (n : ℕ) : T (N T n a) = (T a)^[n] := by
  induction n using Nat.twoStepInduction with
  | zero => exact funext identity
  | one => exact congrArg T (origin a)
  | more n ih _ =>
    have e : N T (n+2) a = T a (T (N T n a) a) := by
      rw [ih]
      unfold N
      rw [iterate_succ_apply', iterate_succ_apply, origin]
    funext x
    rw [e,sandwich,ih,iterate_succ_apply',iterate_succ_apply]

/-- T a carries 0 to a. The reflection fixing 0 is r. The map J t exchanges
0 with infinity and fixes t. Each identity involves only functions on ports. -/
structure Laws (T J : A → A → A) (r : A → A) : Prop where
  origin : ∀ a, T a 0 = a
  powers : ∀ a n, T (N T n a) = (T a)^[n]
  reverse : ∀ a x, T a (r (T a x)) = r x
  rzero : r 0 = 0
  unique : ∀ a b x, T a x = T b x → a = b
  zero : ∀ t, t ≠ 0 → J t 0 = 0
  fixed : ∀ t, t ≠ 0 → J t t = t
  invol : ∀ t, t ≠ 0 → ∀ x, J t (J t x) = x
  chart : ∀ t y, t ≠ 0 → y ≠ 0 → ∀ z,
    J t (J y (T y z)) = T (J t y) (J t (J y z))
  step : ∀ t x, t ≠ 0 → x ≠ 0 → T t x ≠ 0 →
    J t (T t x) = T t (r (J t (T t (J t x))))

variable {T J : A → A → A} {r : A → A} (L : Laws T J r)
include L

theorem one (x : A) : N T 1 x = x := L.origin x

theorem nonzero {x : A} (h : Free T x) : x ≠ 0 :=
  fun e => h 1 (Nat.zero_lt_succ _) ((one L x).trans e)

theorem nest (m n : ℕ) (x : A) : N T m (N T n x) = N T (n*m) x := by
  unfold N
  rw [← show N T n x = (T x)^[n] 0 from rfl, L.powers, iterate_mul]

theorem interchange (m n : ℕ) (x : A) :
    N T m (N T n x) = N T n (N T m x) := by
  rw [nest L, nest L, Nat.mul_comm]

theorem free_multiple {x : A} (h : Free T x) {n : ℕ} (hn : 0 < n) :
    Free T (N T n x) := by
  intro m hm
  rw [nest L]
  exact h _ (Nat.mul_pos hn hm)

theorem free_of_multiple {x : A} {n : ℕ} (h : Free T (N T n x)) : Free T x := by
  intro m hm e
  apply h m hm
  rw [interchange L, e]
  exact iterate_fixed (L.origin 0) n

theorem advance (n : ℕ) (x : A) : T (N T n x) x = N T (n+1) x := by
  rw [L.powers]
  change _ = (T x)^[n] (T x 0)
  rw [L.origin]

omit L in
theorem succ (n : ℕ) (x : A) : T x (N T n x) = N T (n+1) x := by
  unfold N
  exact (iterate_succ_apply' _ _ _).symm

/-- Inside the progression of x, T_[n+1]x followed on the right by r
exchanges the nth point with x. -/
theorem reflect (n : ℕ) (x : A) : T (N T (n+1) x) (r (N T n x)) = x := by
  rw [L.powers,iterate_succ_apply',← L.powers]
  calc
    _ = T x (T (N T n x) (r (T (N T n x) 0))) := by rw [L.origin]
    _ = x := by rw [L.reverse,L.rzero,L.origin]

theorem j_nonzero {t x : A} (ht : t ≠ 0) (hx : x ≠ 0) : J t x ≠ 0 := by
  intro e
  apply hx
  rw [← L.invol t ht x, e, L.zero t ht]

/-- The companion identity follows from the single-chart conjugacy. -/
theorem companion (t x : A) (ht : t ≠ 0) (hx : x ≠ 0) (n : ℕ) :
    J t (N T n x) = J (J t x) (N T n (J t x)) := by
  have hy := j_nonzero L ht hx
  have e : J t (J (J t x) (N T n (J t x))) = N T n x := by
    induction n with
    | zero => exact (congrArg (J t) (L.zero _ hy)).trans (L.zero _ ht)
    | succ n ih =>
      rw [← succ, L.chart t _ ht hy, L.invol t ht, ih, succ (T := T)]
  rw [← e,L.invol t ht]

theorem free_image {t x : A} (ht : t ≠ 0) (hx : Free T x) : Free T (J t x) := by
  intro n hn e
  have hy := j_nonzero L ht (nonzero L hx)
  apply j_nonzero L ht (hx n hn)
  rw [companion L t x ht (nonzero L hx),e,L.zero _ hy]

/-- At the successor step the only progressions used are the ones generated
by a quotient u and by the proposed next quotient v. -/
theorem scale (t x : A) (n : ℕ) (ht : t ≠ 0) (hx : Free T x) (hn : 0 < n) :
    N T n (J t (N T n x)) = J t x := by
  induction n, hn using Nat.le_induction generalizing t x with
  | base => rw [one L,one L]
  | succ n hn ih =>
    have diag (a : A) (ha : Free T a) : N T (n+1) (J a (N T (n+1) a)) = a := by
      have ha0 := nonzero L ha
      let u := J a (N T n a)
      have eu : N T n u = a := (ih a a ha0 ha).trans (L.fixed _ ha0)
      let w := T a u
      have ew : w = N T (n+1) u := by
        calc
          _ = T (N T n u) u := by rw [eu]
          _ = _ := advance L _ _
      have hnw : N T n w = N T (n+1) a := by
        rw [ew,interchange L,eu]
      have hw : Free T w := free_of_multiple L (n := n) (by
        rw [hnw]
        exact free_multiple L ha (Nat.succ_pos _))
      let v := J a (N T (n+1) a)
      have ev : N T n v = J a w := by
        have k := ih a w ha0 hw
        rw [hnw] at k
        exact k
      have hstep := L.step a (N T n a) ha0 (ha n hn)
        (by rw [succ (T := T)]; exact ha _ (Nat.succ_pos n))
      rw [succ (T := T) n a] at hstep
      have turn : v = T a (r (N T n v)) := by rw [ev]; exact hstep
      apply L.unique _ _ (r (N T n v))
      exact (reflect L n v).trans turn
    rw [companion L t x ht (nonzero L hx)]
    exact diag _ (free_image L ht hx)

/-- A preimage of a free port is itself free. Thus even a competing
preimage outside the chosen progression must agree. -/
theorem unique_root (x : A) (n : ℕ) (hx : Free T x) (hn : 0 < n) :
    ∃! y, N T n y = x := by
  have hnz := nonzero L hx
  refine ⟨J x (N T n x), (scale L x x n hnz hx hn).trans (L.fixed _ hnz), ?_⟩
  intro y ey
  have hy := free_of_multiple L (n := n) (x := y) (ey.symm ▸ hx)
  have e := scale L x y n hnz hy hn
  rw [ey,L.fixed _ hnz] at e
  rw [e,L.invol _ hnz]

/-! Positive rational multiples on one chosen progression. -/

theorem shift (x : A) (m n : ℕ) :
    T (N T m x) (N T n x) = N T (m+n) x := by
  rw [L.powers]
  unfold N
  rw [iterate_add_apply]

theorem index_injective (e : A) (he : Free T e) :
    Injective (fun n => N T n e) := by
  have ordered : ∀ m n, m ≤ n → N T m e = N T n e → m = n := by
    intro m n hmn eq
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hmn
    have hit : T (N T k e) (N T m e) = T 0 (N T m e) := by
      rw [shift L, Nat.add_comm, ← eq]
      have id0 : T 0 = id := L.powers e 0
      rw [id0]
      rfl
    have hk := L.unique _ _ _ hit
    by_cases h : k = 0
    · rw [h,Nat.add_zero]
    · exact False.elim (he k (Nat.pos_of_ne_zero h) hk)
  intro m n eq
  rcases Nat.le_total m n with h | h
  · exact ordered m n h eq
  · exact (ordered n m h eq.symm).symm

def fraction (T J : A → A → A) (e : A) (m n : ℕ) :=
  N T m (J e (N T n e))

theorem fraction_expand (e : A) (he : Free T e) (m n k : ℕ)
    (hn : 0 < n) (hk : 0 < k) :
    fraction T J e m n = fraction T J e (m*k) (n*k) := by
  have d := scale L e (N T n e) k (nonzero L he) (free_multiple L he hn) hk
  rw [nest L] at d
  unfold fraction
  rw [← d,nest L,Nat.mul_comm k m]

/-- Equality is exactly the usual equivalence on pairs of natural numbers. -/
theorem fraction_eq_iff (e : A) (he : Free T e) (m n p q : ℕ)
    (hn : 0 < n) (hq : 0 < q) :
    fraction T J e m n = fraction T J e p q ↔ m*q = p*n := by
  rw [fraction_expand L e he m n q hn hq, fraction_expand L e he p q n hq hn,
    Nat.mul_comm q n]
  have h := free_image L (nonzero L he) (free_multiple L he (Nat.mul_pos hn hq))
  exact (index_injective L _ h).eq_iff

theorem fraction_add (e : A) (m p n : ℕ) :
    T (fraction T J e m n) (fraction T J e p n) = fraction T J e (m+p) n :=
  shift L _ _ _

/-- The crossing J e swaps the numerator and denominator. -/
theorem reciprocal (e : A) (he : Free T e) (m n : ℕ) (hm : 0 < m) (hn : 0 < n) :
    J e (fraction T J e m n) = fraction T J e n m := by
  have h := nonzero L he
  have f := free_multiple L he hn
  have a := scale L e _ m h (free_image L h f) hm
  rw [L.invol _ h] at a
  have b : N T m (fraction T J e n m) = N T n e := by
    unfold fraction
    rw [interchange L,scale L e e m h he hm,L.fixed _ h]
  exact (unique_root L _ m f hm).unique a b

end Forcing.Progression
#print axioms Forcing.Progression.powers_of_sandwich
#print axioms Forcing.Progression.companion
#print axioms Forcing.Progression.scale
#print axioms Forcing.Progression.unique_root
#print axioms Forcing.Progression.fraction_eq_iff
#print axioms Forcing.Progression.reciprocal
