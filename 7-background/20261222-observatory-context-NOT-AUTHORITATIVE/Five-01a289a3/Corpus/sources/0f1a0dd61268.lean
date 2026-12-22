import Cap
import Frontier
open Finset
namespace QB.Table
open QB.Space
variable {I : Type} [Fintype I] (T : Table I)

theorem firstBreak (m k : ℕ) (hq : 16 ≤ (2:ℤ)^m) (big : 2*(k:ℤ) = 2^m+2)
    (rank : T.Rank (2*m)) (c : T.profiles.card = limit m + 1)
    (out : T.space.Beyond T.H ((2:ℤ)^m) k) :
    threshold ((2:ℤ)^m) k < 8*triples (T.space.Full T.H) := by
  by_contra! few
  have even : ∃ w : ℤ, ((2:ℤ)^m)^2 = 2*w := by
    cases m with
    | zero => norm_num at hq
    | succ n => exact ⟨2*((2:ℤ)^n)^2,by rw [pow_succ]; ring⟩
  have mass := T.onePastMass m rank c
  obtain ⟨g,b,d⟩ := T.space.nextClose T.H _ k hq big (T.size rank) even T.h0 T.hu mass few
  obtain ⟨i,j,_⟩ := T.space.counts T.H g T.hu b.2.1 T.h0
  rw [b.2.2.2] at i
  have z : bits g T.space.z = 1 := by simp [bits,b.1]
  have u := out g b
  have r : dist T.H g = 2*(k:ℤ)-1 := by omega
  obtain ⟨l,s,a,t⟩ := T.space.editLaw T.H _ k (T.size rank) T.h0 T.hu mass g b r
  have cap := T.space.capacity T.H g m _ rfl (T.size rank) b (t.mp (le_antisymm few a)) (by omega)
  omega

theorem rankEightBreak (rank : T.Rank 8) (c : T.profiles.card = 136)
    (out : ∀ g, T.space.Base g 16 → 15 < dist T.H g) :
    253 ≤ triples (T.space.Full T.H) := by
  have t := T.firstBreak 4 9 (by decide) (by decide) rank c out
  norm_num [threshold] at t
  omega
end QB.Table
