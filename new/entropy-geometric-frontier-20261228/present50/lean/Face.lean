import Mathlib.Tactic
namespace Face50

theorem counted_gap (x : ℝ) (hx : 0 ≤ x) (h : 6/7 + x ≤ 1) :
    x^2 ≤ 3/4 * (4/147) ∧ (6/7)^2+x^2 ≤ 37/49 := by
  constructor <;> nlinarith

theorem necessary_loss (x l : ℝ) (hx : 0 ≤ x) (h : 6/7 + x ≤ 1)
    (hi : x^2 = 4/147*(1-l)) : 1/4 ≤ l := by linarith [(counted_gap x hx h).1]

theorem gap_identity (n : ℕ) (a t : Fin n → ℝ) (ha : ∑ i, a i = 1) :
    ∑ i, a i * (t i - ∑ j, a j*t j)^2 =
    (∑ i, a i*(t i)^2) - (∑ i, a i*t i)^2 := by
  let s := ∑ i, a i*t i
  have h (i : Fin n) : a i * (t i-s)^2 = a i*t i^2 - a i*t i*(2*s) + a i*s^2 := by ring
  change ∑ i, a i * (t i - s)^2 = (∑ i, a i*t i^2) - s^2
  simp_rw [h, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul, ha]
  change (∑ i, a i*t i^2) - s*(2*s) + 1*s^2 = _
  ring

theorem merged (p n b t : ℝ) (hp : 0 ≤ p) (hn : 0 ≤ n) (hb : 0 ≤ b)
    (has : 1 ≤ n+b) (ht : t^2 ≤ (2*p+b)*(2*n+b))
    (ordinary : 1 ≤ n ∨ 2 ≤ b ∨ (n=0 ∧ b=1 ∧ (p=0 ∨ 1 ≤ p))) :
    t ≤ b + (21/25)*(p+n+b-1) + n/(21/25) := by
  have ag : t ≤ (21/25)*(p+b/2)+(n+b/2)/(21/25) := by
    nlinarith [sq_nonneg ((21/25)*(p+b/2)-(n+b/2)/(21/25))]
  rcases ordinary with h|h|⟨h1,h2,h3⟩
  · linarith
  · linarith
  · rcases h3 with h|h <;> subst n <;> subst b <;> nlinarith

theorem isolated (p t : ℝ) (ht : t^2 ≤ 2*p*0) (hp : 1 ≤ p) :
    t ≤ (21/25)*(p-1) := by nlinarith

theorem twentyFour (T K : ℝ) (bound : T ≤ 8+(21/25)*K+17/(21/25))
    (nonneg : 0 ≤ T) (hk : K ≤ 24) : T^2 < 2352 := by
  have h : T ≤ 8+(21/25)*24+17/(21/25) := by linarith
  nlinarith

theorem twentyFive (u : ℝ) (h : 0 ≤ u) (sq : u^2 = 2) :
    2352 < (26+16*u)^2 := by nlinarith

theorem spread (D R X R' X' X'' : ℝ) (a : R ≤ 4*D) (b : X ≤ 10*D)
    (c : R' ≤ R/2+2*D) (d : X' ≤ X+2*D) (e : X'' ≤ (X'+R')/2+2*D) :
    R' ≤ 4*D ∧ X' ≤ 12*D ∧ X'' ≤ 10*D := by
  constructor
  · linarith
  constructor <;> linarith

end Face50
#print axioms Face50.counted_gap
#print axioms Face50.necessary_loss
#print axioms Face50.gap_identity
#print axioms Face50.merged
#print axioms Face50.isolated
#print axioms Face50.twentyFour
#print axioms Face50.twentyFive
#print axioms Face50.spread
