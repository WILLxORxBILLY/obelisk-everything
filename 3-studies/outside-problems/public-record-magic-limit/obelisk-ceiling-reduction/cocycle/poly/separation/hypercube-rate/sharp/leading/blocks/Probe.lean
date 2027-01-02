import Obelisk
import Law
open Filter Topology
noncomputable section
namespace Cube

theorem fullGame (n : ℕ) : game n (Fintype.card (X (Dim n))) = optimum n := by
  have h (w : Law (Dim n)) : blockValues w (Fintype.card (X (Dim n))) = values w := by
    ext v
    constructor
    · rintro ⟨u,_,hu,_,_,e⟩
      exact ⟨u,hu,e⟩
    · rintro ⟨u,hu,e⟩
      let f := fun _ : X (Dim n) => (fun _ : Dim n => false)
      refine ⟨u,f,hu,fun _ => Finset.card_le_univ _,?_,e⟩
      intro l z t
      by_cases a : (fun _ : Dim n => false) = l
      · rw [show splice f l z t = t by funext x; simp [splice,f,a],
          show splice f l t z = z by funext x; simp [splice,f,a],mul_comm]
      · rw [show splice f l z t = z by funext x; simp [splice,f,a],
          show splice f l t z = t by funext x; simp [splice,f,a]]
  have e : blockG (D := Dim n) (Fintype.card (X (Dim n))) = g :=
    funext fun w => congrArg sSup (h w)
  rw [game,e]
  rfl

def excess (N : ℕ → ℕ) (n : ℕ) :=
  root n * (game n (Fintype.card (X (Dim n))) - game n (N n))

theorem reduction (k N : ℕ → ℕ) (pos : ∀ n, 1 ≤ N n) (cap : ∀ n, N n ≤ 2^(k n))
    (small : Tendsto (fun n => ((k n : ℝ)+1)^3/root n) atTop (𝓝 0)) (c : ℝ) :
    Tendsto (fun n => root n * signedG (Dim n)) atTop (𝓝 c) ↔
    Tendsto (excess N) atTop (𝓝 (c - benchmark)) := by
  simp only [signedTransfer]
  have t := optimizedStretched k N pos cap small
  constructor
  · intro h
    unfold excess
    simpa only [fullGame,mul_sub] using! h.sub t
  · intro h
    have r := h.add t
    simpa only [excess,fullGame,mul_sub,sub_add_cancel] using! r

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Cube.separatedGram
#print axioms Cube.stretched
#print axioms Cube.optimizedStretched
#print axioms fullGame
#print axioms reduction
end Cube
