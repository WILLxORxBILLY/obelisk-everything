import ObeliskV6.Analysis.Information.MarkovCut
import ObeliskV6.Analysis.Information.SeamShannon
import ObeliskV6.Bridges.Games.Commutator
import ObeliskV6.Analysis.Games.CubicEntropy
import ObeliskV6.Forms.DiagonalBoundary
import ObeliskV6.Analysis.Information.FormEntropy
import Obelisk.Readings.VolumeLaws
import Obelisk.Readings.ExactSetpoints

namespace Observatory
open ObeliskV6.Forms.BinaryForm ObeliskV6.Forms.Traceless
open ObeliskV6.Forms.Diagonal ObeliskV6.Forms.DiagonalPairs ObeliskV6.Forms.DiagonalBoundary
open ObeliskV6.Analysis.Information.FormEntropy
open Obelisk.Volume

def change (x z h : ℚ) := ofForm (remainder x z h)

theorem join (r x z h : ℚ) (hr : r^2 = x^2 + z^2) :
    annulus (1-h) r = 4 * (change x z h).sq ∧
    (annulus (1-h) r : ℝ) = 2 * (tsallis (1-h) - tsallis r) := by
  constructor
  · rw [change, sq_ofForm]
    unfold annulus remainder Form.det
    dsimp
    nlinarith
  · unfold annulus tsallis
    push_cast
    ring

def holdsPair (A : ObeliskV6.Forms.Traceless.Traceless) :=
  ∃ p : Pair, ¬ SameDir p.1 p.2 ∧ SamePair (pairAct A p) p

theorem pairTest (r x z h : ℚ) (hr : r^2 = x^2 + z^2) (ha : change x z h ≠ Traceless.zero) :
    holdsPair (change x z h) ↔ tsallis (1-h) ≠ tsallis r := by
  have e : (4:ℝ) * ((change x z h).sq : ℝ) = 2 * (tsallis (1-h) - tsallis r) := by
    have a := (join r x z h hr).2
    rw [(join r x z h hr).1] at a
    push_cast at a
    exact a
  constructor
  · rintro ⟨⟨p,q⟩,hp,hpq⟩ he
    have hz : ((change x z h).sq : ℝ) = 0 := by linarith
    exact boundary_fixes_no_agent _ ha (by exact_mod_cast hz) p q hp hpq
  · intro hn
    apply exists_fixed_agent
    intro hz
    rw [hz] at e
    push_cast at e
    exact hn (by linarith)

theorem higher (r x z h : ℚ) (hr : r^2 = x^2 + z^2)
    (hs : tsallis (1-h) < tsallis r) : EscapeT (change x z h) ∧ holdsPair (change x z h) := by
  have a := (join r x z h hr).2
  rw [(join r x z h hr).1] at a
  push_cast at a
  have neg : ((change x z h).sq : ℝ) < 0 := by linarith
  have hn : (change x z h).sq < 0 := by exact_mod_cast neg
  exact ⟨interior_escape _ hn, exists_fixed_agent _ hn.ne⟩

theorem fixed (r t : ℝ) (hr : r ∈ Set.Icc (0:ℝ) 1) (ht : t ∈ Set.Icc (0:ℝ) 1)
    (g : ℝ → ℝ) (hg : StrictAntiOn g (Set.Icc 0 1)) :
    OneLaw.Setpoints.step (t,r) = (t,r) ↔ g r = g t := by
  rw [(OneLaw.Setpoints.classification t r).1, eq_comm, boundary_iff_equal g hg r t hr ht]

/-- On a full rectangle every switch is silent exactly for endpoint sums. -/
theorem blind {U V : Type} (u : U) (v : V) (f : U → V → ℝ) :
    (∀ a b c d, f a c + f b d = f a d + f b c) ↔
      ∃ g : U → ℝ, ∃ k : V → ℝ, ∀ a c, f a c = g a + k c := by
  constructor
  · intro hf
    exact ⟨fun a => f a v, fun c => f u c - f u v, fun a c => by linarith [hf a u c v]⟩
  · rintro ⟨g,k,hg⟩ a b c d
    simp only [hg]
    ring

theorem signal (a b c d : ℝ) :
    a*c + b*d - (a*d + b*c) = (a-b)*(c-d) := by ring

theorem radialPower {x r t : ℝ} (hx : x^2 = r^2 - t^2) :
    tsallis t - tsallis r = x^2/2 := by unfold tsallis; linarith

#print axioms join
#print axioms pairTest
#print axioms higher
#print axioms fixed
#print axioms blind
#print axioms signal
#print axioms radialPower

open ObeliskV6.Bridges.Games.Commutator
open ObeliskV6.Analysis.Games ObeliskV6.Analysis.Information.Shannon

def switchValue (G : Obelisk.Games.TwoPort) := (G.a + G.d) - (G.b + G.c)

theorem switchSilent (G : Obelisk.Games.TwoPort) :
    switchValue G = 0 ↔ ∃ B, ∀ s, pointRate B s = repRate G s := by
  rw [commutator_iff]
  unfold switchValue
  constructor <;> intro h <;> linarith

/-- Compare two equal-margin tables differing by k units on the two diagonals. -/
theorem hiddenDrift (G : Obelisk.Games.TwoPort) (k : ℝ)
    (sstar : ℝ) (hs0 : 0 < sstar) (hs1 : sstar < 1)
    (hrest : (G.b:ℝ) - G.d + switchValue G * sstar = 0)
    (s : ℝ → ℝ) (t : ℝ) (h0 : 0 < s t) (h1 : s t < 1)
    (hflow : HasDerivAt s (s t * (1 - s t) *
      ((G.b:ℝ) - G.d + switchValue G * s t)) t) :
    HasDerivAt (fun u => k * relEnt (twoLaw sstar) (twoLaw (s u)))
      ((k * (G.a:ℝ) - k * G.b - k * G.c + k * G.d) * (s t - sstar)^2) t := by
  have e := (kl_rate sstar _ _ hs0 hs1 hrest s t h0 h1 hflow).const_mul k
  convert e using 1
  unfold switchValue
  push_cast
  ring

#print axioms switchSilent
#print axioms hiddenDrift

open ObeliskV6.Analysis.Information.SeamShannon

theorem centered (a b c d : ℝ) (s : ℝ) :
    let k := a+d-b-c
    (k/4*s - k/4*(1-s)) - (-k/4*s + k/4*(1-s)) = k*(s-1/2) := by
  dsimp
  ring

/-- The flow is an extra assumption. It uses the doubly centered block table. -/
theorem seamRate {n : ℕ} {α : Type*} [Fintype α] [DecidableEq α]
    (P : (Fin n → α) → ℝ) (hp : ∀ w, 0 ≤ P w)
    (i j : ℕ) (hij : i < j) (hj : j < n)
    (s : ℝ → ℝ) (t : ℝ) (h0 : 0 < s t) (h1 : s t < 1)
    (hf : HasDerivAt s (s t * (1-s t) * (cell (blockEnt P) i j * (s t-1/2))) t) :
    let I := cmi (fun w : Fin n → α => w ⟨i, by omega⟩) (blockMap (i+1) j)
      (fun w => w ⟨j,hj⟩) P
    0 ≤ I ∧ HasDerivAt (fun u => relEnt (twoLaw (1/2)) (twoLaw (s u)))
      (I * (s t - 1/2)^2) t := by
  dsimp only
  rw [← cell_eq_cmi P i j hij hj]
  refine ⟨cell_nonneg hp i j hij hj, ?_⟩
  apply kl_rate _ (-(cell (blockEnt P) i j)/2) _ (by norm_num) (by norm_num)
    (by ring) _ _ h0 h1
  convert hf using 1
  ring

theorem productAdvantage (a b c d s : ℝ) :
    (a*c*s+a*d*(1-s))-(b*c*s+b*d*(1-s)) = (a-b)*(c*s+d*(1-s)) := by ring

#print axioms centered
#print axioms seamRate
#print axioms productAdvantage

open ObeliskV6.Analysis.Information.MarkovCut
theorem cutRate {n : ℕ} {α : Type*} [Fintype α] [DecidableEq α]
    (P : (Fin n → α) → ℝ) (hp : ∀ w, 0 ≤ P w)
    (m N : ℕ) (hn : n = m + N)
    (s : ℝ → ℝ) (t : ℝ) (h0 : 0 < s t) (h1 : s t < 1)
    (hf : HasDerivAt s (s t * (1-s t) *
      ((∑ j ∈ Finset.range N, ∑ i ∈ Finset.range j, cell (blockEnt P) i (m+j)) * (s t-1/2))) t) :
    HasDerivAt (fun u => relEnt (twoLaw (1/2)) (twoLaw (s u)))
      (relEnt P (markov P m N) * (s t - 1/2)^2) t := by
  rw [← relEnt_markov_eq_cells hp m N hn] at hf
  apply kl_rate _ (-(relEnt P (markov P m N))/2) _ (by norm_num) (by norm_num)
    (by ring) _ _ h0 h1
  convert hf using 1
  ring
#print axioms cutRate
end Observatory
