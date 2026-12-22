import Invariant
import TunedDevice
import Population

/-! The same criterion for all finite legal mixtures. The source may use any
allowed direction pair independently at each name of each assignment. -/
namespace Anon.Population
open Anon Fan Obelisk Forcing
noncomputable section
set_option autoImplicit false

structure Source (a b : ℝ) (S : Admissible) where
  pop : Law a b
  right : Fin pop.m → Fin pop.n → Dir
  ok : ∀ t i, S (pop.draw t i).2 (right t i)

variable {a b : ℝ} {S : Admissible}

def target (p : Source a b S) := fraction p.pop

def read (w : Device) (p : Source a b S) :=
  ∑ t, p.pop.weight t * ((∑ i, separatedRead w (p.pop.draw t i).2 (p.right t i)
    (point a b (p.pop.draw t i).1).1 (point a b (p.pop.draw t i).1).2) / (p.pop.n : ℝ))

def leftMix (x : Mix (Word × Hidden S)) : Mix Draw :=
  ((x.1.1,x.1.2.val.1),(x.2.1.1,x.2.1.2.val.1),x.2.2)

def couple (x : Mix (Word × Hidden S)) : Source a b S where
  pop := embed a b (leftMix x)
  right := fun t _ => ![x.1.2.val.2,x.2.1.2.val.2] t
  ok := by
    change ∀ t : Fin 2, ∀ i : Fin 4, S _ _
    intro t i
    have h (s : Word × Hidden S) :
        S (assignment (s.1,s.2.val.1) i).2 s.2.val.2 := by
      rcases s with ⟨w,z⟩
      cases w <;> exact z.property
    fin_cases t
    · exact h x.1
    · exact h x.2.1

theorem couple_target (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) (x : Mix (Word × Hidden S)) :
    target (couple (a:=a) (b:=b) x) =
      avg (fun z : Word × Hidden S => Fan.fraction z.1) x := by
  rw [target,native ha hab hb]
  change expect inside (embed a b (leftMix x)) = _
  rw [embedded]
  have h (w : Word) (u : Dir) : mean inside (w,u) = Fan.fraction w := by
    cases w <;> rfl
  simp only [avg,leftMix,h]

theorem couple_read (w : Device) (x : Mix (Word × Hidden S)) :
    read w (couple (a:=a) (b:=b) x) = avg (observe a b w S) x := by
  let f := fun (s : Word × Hidden S) (i : Fin 4) =>
    let r := assignment (s.1,s.2.val.1) i
    separatedRead w r.2 s.2.val.2 (point a b r.1).1 (point a b r.1).2
  have e (s : Word × Hidden S) : (∑ i, f s i) / (4:ℝ) = observe a b w S s := by
    rw [Fin.sum_univ_four]
    rcases s with ⟨c,z⟩
    cases c <;> rfl
  unfold read
  dsimp only [couple,embed,leftMix]
  erw [Fin.sum_univ_two]
  norm_num only [Nat.cast_ofNat]
  unfold avg
  rw [← e x.1, ← e x.2.1]
  rfl

theorem criterion (ha : 0 < a) (hab : a < b) (hb : b ≤ 1)
    (hs : closed S) (hne : ∃ u v, S u v) :
    (∃ w : Device, Recovers (read w) (target (a:=a) (b:=b) (S:=S))) ↔
      ∃ t : ℝ, t ≠ 0 ∧ ∀ u v, S u v → dot u v = t := by
  constructor
  · rintro ⟨w,hw⟩
    apply necessary (w:=w) (a:=a) (b:=b) hs hne
    rw [worksOn,Recovers,recovery_iff_constant_on_fibres]
    intro x y e
    rw [← couple_target ha hab hb, ← couple_target ha hab hb]
    exact (recovery_iff_constant_on_fibres _ _).mp hw _ _ (by simpa only [couple_read])
  · rintro ⟨t,ht,he⟩
    obtain ⟨w,g,hg,hw⟩ := exists_device ha hab ht
    refine ⟨w,?_⟩
    have rate (p : Source a b S) : read w p = 1/2 + g * target p := by
      rw [target,native ha hab hb,← linear p.pop (f:=fun r => 1/2 + g * inside r) (1/2) g (fun _ => rfl)]
      unfold read expect
      apply Finset.sum_congr rfl
      intro j _
      congr 2
      apply Finset.sum_congr rfl
      intro i _
      exact hw _ _ (he _ _ (p.ok j i)) _
    rw [Recovers,recovery_iff_constant_on_fibres]
    intro p q e
    rw [rate,rate] at e
    exact mul_left_cancel₀ hg (add_left_cancel e)
end
end Anon.Population
#print axioms Anon.Population.criterion
