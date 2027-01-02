import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic
/-! # What the law sees of a bound body. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027 (Maldacena session; CHAIN step 280).
A body that repeats itself moved on by the period p (a vector of the net: space and beats). Over one round it has links l, each from
the point s l to the point e l, with a pull q l. Every point x is a point r x of the round plus c x whole periods. The body is balanced
when no move of its points that repeats with the period is noticed (step 374's `balanced_iff`, one place at a time, and `law_asks_it`).
1. `round_news`   the news of one round, the sum of pull times link times link, is F times p, where F is the sum of pull times link
                  over the links that cross into the next round: the two sums of step 374 on one slice (how many things, and the sum of
                  their ways).
2. `bound_news`   so the news per beat times N (= F in time) is F times F times p in time: the news of a bound body is its two sums
                  and nothing else (von Laue's theorem, on the net).
3. `pull_of_sums` for two such bodies, Einstein's weak-field form 2 T.T' - T T' (products with one sign turned) is
                  (2 (F.F')^2 - (F.F)(F'.F')) / (N N'). -/
namespace BoundBody
open Finset
theorem round_news {n : ℕ} (s e : Fin n → Fin 4 → ℤ) (q : Fin n → ℤ) (p : Fin 4 → ℤ)
    (r : (Fin 4 → ℤ) → (Fin 4 → ℤ)) (c : (Fin 4 → ℤ) → ℤ)
    (hr : ∀ x, x = r x + c x • p) (hper : ∀ x, r (x + p) = r x) (hs : ∀ l, r (s l) = s l)
    (bal : ∀ φ : (Fin 4 → ℤ) → ℤ, (∀ x, φ (x + p) = φ x) → ∀ i, ∑ l, q l * (e l - s l) i * (φ (e l) - φ (s l)) = 0) :
    ∀ i j, ∑ l, q l * (e l - s l) i * (e l - s l) j = (∑ l, q l * c (e l) * (e l - s l) i) * p j := by
  intro i j
  have h := bal (fun x => r x j) (fun x => by simp only [hper]) i
  have he : ∀ l, r (e l) j = e l j - c (e l) * p j := by
    intro l; have := congrFun (hr (e l)) j; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at this; linarith
  have hs' : ∀ l, r (s l) j = s l j := fun l => by rw [hs]
  simp only [he, hs'] at h
  rw [Finset.sum_mul]
  have : ∀ l, q l * (e l - s l) i * (e l - s l) j = q l * (e l - s l) i * (e l j - c (e l) * p j - s l j) + q l * c (e l) * (e l - s l) i * p j := by
    intro l; simp only [Pi.sub_apply]; ring
  rw [Finset.sum_congr rfl (fun l _ => this l), Finset.sum_add_distrib, h, zero_add]
theorem bound_news (T : Fin 4 → Fin 4 → ℚ) (F p : Fin 4 → ℚ) (round : ∀ i j, T i j = F i * p j) (sym : ∀ i j, T i j = T j i) (t : Fin 4) :
    ∀ i j, T i j * F t = F i * F j * p t := by
  intro i j
  have h1 : F t * p j = F j * p t := by rw [← round, ← round, sym]
  rw [round]; linear_combination F i * h1
/-- the product with one sign turned: space plus, beats minus -/
def dot (a b : Fin 4 → ℚ) : ℚ := a 0 * b 0 + a 1 * b 1 + a 2 * b 2 - a 3 * b 3
theorem pull_of_sums (F G : Fin 4 → ℚ) (N M : ℚ) (hN : N ≠ 0) (hM : M ≠ 0) :
    let T := fun i j => F i * F j / N; let U := fun i j => G i * G j / M
    let S := fun i : Fin 4 => if i = 3 then (-1 : ℚ) else 1
    2 * (∑ i, ∑ j, S i * T i j * S j * U j i) - (∑ i, S i * T i i) * (∑ j, S j * U j j) = (2 * dot F G ^ 2 - dot F F * dot G G) / (N * M) := by
  intro T U S
  simp only [T, U, S, dot, Fin.sum_univ_four]
  simp
  field_simp
  ring
end BoundBody
#print axioms BoundBody.round_news
#print axioms BoundBody.bound_news
#print axioms BoundBody.pull_of_sums
