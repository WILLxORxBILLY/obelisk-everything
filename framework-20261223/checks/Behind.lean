import Mathlib.Algebra.Group.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
/-! # What a thing has behind it. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 318)
A thing is a start thing or made of two things. What it has behind it is its parts: itself, its makers, their makers, down to the start; each thing is there once.
1. `thread`         for every n there is a thing of depth n + 1 that has only three meanings behind it: x, y and x + y.
   `grows_only`     what the makers have behind them, the made thing has as well.
2. `square_is_size` signed things: if every start thing squares to 1, and every act joins two things that are other, then a thing of size s squares to the (s - 1)-th power of the opposite sign. So its square tells whether an odd or an even number of start things went in.
   `odd_or_even`    so no thing of even size has the sign of a start thing's square: counted by size, some meanings are always missing. -/
namespace Behind
inductive Thing (ι : Type*) | start (i : ι) | made (u v : Thing ι)
variable {ι : Type*}
open Thing
def depth : Thing ι → ℕ | start _ => 0 | made u v => max (depth u) (depth v) + 1
def size : Thing ι → ℕ | start _ => 1 | made u v => size u + size v
/-- c is t, or behind it -/
def Has (c : Thing ι) : Thing ι → Prop | start i => c = start i | made u v => c = made u v ∨ Has c u ∨ Has c v
theorem has_self : ∀ t : Thing ι, Has t t | start _ => rfl | made _ _ => Or.inl rfl
theorem grows_only (c u v : Thing ι) (h : Has c u ∨ Has c v) : Has c (made u v) := Or.inr h
section meaning
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V → V → ZMod 2) (g : ι → V)
def mean : Thing ι → V | start i => g i | made u v => mean u + mean v
/-- every act in the past of t joined two others -/
def Good : Thing ι → Prop | start _ => True | made u v => Good u ∧ Good v ∧ B (mean g u) (mean g v) = 1
theorem twice (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
/-- x, then always x with what was made last -/
def line (i j : ι) : ℕ → Thing ι | 0 => made (start i) (start j) | n + 1 => made (start i) (line i j n)
/-- **A thread** -/
theorem thread (i j : ι) (add : ∀ u v w, B u (v + w) = B u v + B u w) (alt : ∀ v, B v v = 0) (other : B (g i) (g j) = 1) (n : ℕ) :
    depth (line i j n) = n + 1 ∧ Good B g (line i j n) ∧ (mean g (line i j n) = g j ∨ mean g (line i j n) = g i + g j) ∧ ∀ c, Has c (line i j n) → mean g c = g i ∨ mean g c = g j ∨ mean g c = g i + g j := by
  induction n with
  | zero =>
    refine ⟨rfl, ⟨trivial, trivial, other⟩, Or.inr rfl, fun c h => ?_⟩
    rcases h with h | h | h
    · rw [h]; exact Or.inr (Or.inr rfl)
    · rw [h]; exact Or.inl rfl
    · rw [h]; exact Or.inr (Or.inl rfl)
  | succ n ih =>
    obtain ⟨d, gd, m, p⟩ := ih
    have o : B (g i) (mean g (line i j n)) = 1 := by
      rcases m with m | m
      · rw [m]; exact other
      · rw [m, add, alt, zero_add]; exact other
    have m' : mean g (line i j (n + 1)) = g j ∨ mean g (line i j (n + 1)) = g i + g j := by
      show g i + mean g (line i j n) = _ ∨ g i + mean g (line i j n) = _
      rcases m with m | m
      · rw [m]; exact Or.inr rfl
      · rw [m, ← add_assoc, twice, zero_add]; exact Or.inl rfl
    refine ⟨by show max 0 (depth (line i j n)) + 1 = _; rw [d]; simp, ⟨trivial, gd, o⟩, m', fun c h => ?_⟩
    rcases h with h | h | h
    · rw [h]; exact Or.inr m'
    · rw [h]; exact Or.inl rfl
    · exact p c h
end meaning
section signs
variable {G : Type*} [Group G] (z : G) (w : ι → G)
def word : Thing ι → G | start i => w i | made u v => word u * word v
def Joined : Thing ι → Prop | start _ => True | made u v => Joined u ∧ Joined v ∧ word w u * word w v = z * (word w v * word w u)
theorem size_pos : ∀ t : Thing ι, 1 ≤ size t | start _ => le_rfl | made u v => by show 1 ≤ size u + size v; have := size_pos u; omega
/-- **The square tells the size, by odd and even** -/
theorem square_is_size (two : z * z = 1) (mid : ∀ g, g * z = z * g) (one : ∀ i, w i * w i = 1) : ∀ t : Thing ι, Joined z w t → word w t * word w t = z ^ (size t - 1)
  | start i, _ => by show w i * w i = z ^ (1 - 1); rw [one, Nat.sub_self, pow_zero]
  | made u v, ⟨hu, hv, o⟩ => by
    have a := square_is_size two mid one u hu; have b := square_is_size two mid one v hv
    have su := size_pos u; have sv := size_pos v
    have o' : word w v * word w u = z * (word w u * word w v) := by rw [o, ← mul_assoc, two, one_mul]
    show word w u * word w v * (word w u * word w v) = z ^ (size u + size v - 1)
    have e : word w u * word w v * (word w u * word w v) = z * ((word w u * word w u) * (word w v * word w v)) := by
      calc _ = word w u * (word w v * word w u) * word w v := by simp only [mul_assoc]
        _ = word w u * z * (word w u * word w v) * word w v := by rw [o']; simp only [mul_assoc]
        _ = _ := by rw [mid]; simp only [mul_assoc]
    rw [e, a, b, ← pow_add, ← pow_succ']; congr 1; omega
/-- **Odd or even** -/
theorem odd_or_even (two : z * z = 1) (mid : ∀ g, g * z = z * g) (one : ∀ i, w i * w i = 1) (ne : z ≠ 1) (t : Thing ι) (h : Joined z w t) : word w t * word w t = 1 ↔ size t % 2 = 1 := by
  rw [square_is_size z w two mid one t h]
  have s := size_pos t
  have p : ∀ k, z ^ (2 * k) = 1 := fun k => by rw [pow_mul, pow_two, two, one_pow]
  rcases Nat.even_or_odd' (size t - 1) with ⟨k, e | e⟩
  · rw [e, p]; exact ⟨fun _ => by omega, fun _ => rfl⟩
  · rw [e, pow_succ, p, one_mul]; exact ⟨fun h => absurd h ne, fun h => by omega⟩
end signs
end Behind
#print axioms Behind.thread
#print axioms Behind.grows_only
#print axioms Behind.square_is_size
#print axioms Behind.odd_or_even
