import Renewal
set_option autoImplicit false
noncomputable section
namespace Interior.Protection
open Interior.Consequence Interior.Renewal

-- Compare ordinary counts before returning to binary charge dynamics.
def count (a b : F) : Nat := (if a=1 then 1 else 0)+(if b=1 then 1 else 0)
def pool (s : Pair) : View :=
  let m := count s.1.1 s.2.1
  let n := count s.1.2 s.2.2
  (if n < m then 1 else 0, if m < n then 1 else 0)
def update (s : Pair) : Pair := Renewal.step (pool s,pool s)
def phase (a : F) : Pair := ((a,a+1),(a,a+1))
def disturb (s : Pair) (e : Fin 5) : Pair :=
  match e with
  | 0 => s
  | 1 => ((s.1.1+1,s.1.2),s.2)
  | 2 => ((s.1.1,s.1.2+1),s.2)
  | 3 => (s.1,(s.2.1+1,s.2.2))
  | 4 => (s.1,(s.2.1,s.2.2+1))
def hit (a : F) := disturb (phase a)

theorem symmetry : ∀ s : Pair, update s.swap = (update s).swap ∧
    pool (s.1.swap,s.2.swap)=(pool s).swap := by decide +kernel

theorem repair : ∀ a : F, ∀ e : Fin 5,
    pool (hit a e)=(a,a+1) ∧ update (hit a e)=Renewal.step (phase a) ∧
    Renewal.step (phase a)=phase (a+1) := by decide +kernel

theorem on_orbit : ∀ s : Pair, live s → update s=Renewal.step s := by
  unfold live sees
  decide +kernel

theorem exposed : ∀ a : F, ∀ e : Fin 5, e ≠ 0 → ¬ both (hit a e) := by
  unfold both sees
  decide +kernel

theorem contrast (a : F) (e : Fin 5) (h : e ≠ 0) :
    (∀ n : Nat, ¬ pulse (Renewal.step^[n] (hit a e))) ∧
    (pulse (update (hit a e)) ∨ pulse (update (update (hit a e)))) := by
  refine ⟨broken _ (exposed a e h),?_⟩
  rw [(repair a e).2.1,(repair a e).2.2]
  exact (by unfold pulse; decide +kernel :
    ∀ b : F, pulse (phase b) ∨ pulse (update (phase b))) (a+1)

-- Each round can have its own error, including none.
def run (a : F) (fault : Nat → Fin 5) : Nat → Pair
  | 0 => phase a
  | n+1 => update (disturb (run a fault n) (fault n))

theorem repeated (a : F) (fault : Nat → Fin 5) (n : Nat) :
    run a fault n = Renewal.step^[n] (phase a) ∧ ∃ b : F, run a fault n = phase b := by
  induction n with
  | zero => exact ⟨rfl,a,rfl⟩
  | succ n ih =>
    obtain ⟨eq,b,h⟩ := ih
    rw [run,Function.iterate_succ_apply',← eq,h]
    exact ⟨(repair b (fault n)).2.1,b+1,(repair b (fault n)).2.1.trans (repair b (fault n)).2.2⟩

-- For a fixed phase, the five distinct inputs have identical corrected outputs.
theorem history {M : Type} [Fintype M] (a : F) :
    (∃ save : Fin 5 → M, Recovers (fun e => (update (hit a e),save e)) (hit a)) ↔
    5 ≤ Fintype.card M := by
  constructor
  · rintro ⟨f,h⟩
    have inj : Function.Injective f := by
      intro i j eq
      have d := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h i j
        (Prod.ext ((repair a i).2.1.trans (repair a j).2.1.symm) eq)
      exact (by decide +kernel : ∀ b : F, ∀ u v : Fin 5, hit b u=hit b v → u=v) a i j d
    simpa using Fintype.card_le_of_injective f inj
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card (Fin 5) ≤ Fintype.card M by simpa using h)
    exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => congrArg (hit a) (f.injective (congrArg Prod.snd e)))⟩

-- Losing both positive comparisons leaves the same all-zero table.
theorem double_loss {M : Type} [Fintype M] :
    (∃ save : F → M, Recovers (fun a => ((((0,0),(0,0)) : Pair),save a))
      (fun a => Renewal.step (phase a))) ↔ 2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨f,h⟩
    have ne : f 0 ≠ f 1 := by
      intro e
      have d := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h 0 1 (Prod.ext rfl e)
      exact (by decide : Renewal.step (phase 0) ≠ Renewal.step (phase 1)) d
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card F ≤ Fintype.card M by simpa [F] using h)
    exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => congrArg (fun a => Renewal.step (phase a)) (f.injective (congrArg Prod.snd e)))⟩
#print axioms symmetry
#print axioms repair
#print axioms on_orbit
#print axioms contrast
#print axioms repeated
#print axioms history
#print axioms double_loss
end Interior.Protection

namespace Interior.Protection
open Interior.Consequence Interior.Renewal
-- The output first answer must alternate. No affine observable can do this
-- while ignoring each independent single-coordinate change.
theorem no_affine (g : Pair → F)
    (aff : ∀ x y, g (x+y) = g x + g y + g 0)
    (ok : ∀ a e, g (hit a e)=a+1) : False := by
  have same (u : Pair) (e : Fin 5) (h : phase 0 + u = hit 0 e) : g u = g 0 := by
    have d := aff (phase 0) u
    rw [h,ok,show phase 0 = hit 0 0 from rfl,ok] at d
    exact (by decide +kernel : ∀ i j : F, 0+1=0+1+i+j → i=j) _ _ d
  let u : Pair := ((1,0),(0,0))
  let v : Pair := ((0,1),(0,0))
  let w : Pair := ((0,0),(1,0))
  let z : Pair := ((0,0),(0,1))
  have d : g (phase 1) = g (phase 0) := by
    rw [show phase 1 = phase 0 + u + v + w + z by rfl,
      aff,aff,aff,aff,same u 1 (by rfl),same v 2 (by rfl),
      same w 3 (by rfl),same z 4 (by rfl)]
    simp only [twice,add_assoc,add_zero]
  rw [show phase 1 = hit 1 0 from rfl,show phase 0 = hit 0 0 from rfl,ok,ok] at d
  exact (by decide : (1:F)+1 ≠ 0+1) d
#print axioms no_affine
end Interior.Protection
