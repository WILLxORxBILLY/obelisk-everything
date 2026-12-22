import Revision
set_option autoImplicit false
noncomputable section
namespace Interior.Notice
open Interior.Revision Interior.Mutual
variable {H R S : Type}

-- Knowing the prediction turns an exact error detector into a truth decoder.
theorem exact_flag (read : H → R) (p a : H → F) (hp : Recovers read p) :
    Recovers read (fun h => discrepancy (p h) (a h)) ↔ Recovers read a := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres] at hp ⊢
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h u v e
    have k := h u v e
    unfold discrepancy at k
    rw [hp u v e] at k
    exact add_left_cancel k
  · intro h u v e
    rw [hp u v e,h u v e]

theorem closed (read : H → R) (p a : H → F) (hp : Recovers read p)
    (f : R → S) (check : Recovers (fun h => f (read h)) (fun h => discrepancy (p h) (a h))) :
    Recovers read a := by
  apply (exact_flag read p a hp).mp
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro u v e
  exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp check _ _ (congrArg f e)

-- When a formerly merged pair has opposite answers, a new binary distinction
-- is both necessary and sufficient, assuming the prediction survives.
theorem new_min (read : H → R) (p a : H → F) (hp : Recovers read p)
    (lost : ¬ Recovers read a) [Fintype S] :
    (∃ input : H → S, Recovers (fun h => (read h,input h))
      (fun h => discrepancy (p h) (a h))) ↔ 2 ≤ Fintype.card S := by
  have bad := mt (exact_flag read p a hp).mp lost
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at bad
  push Not at bad
  obtain ⟨u,v,e,d⟩ := bad
  constructor
  · rintro ⟨f,k⟩
    have ne : f u ≠ f v := by
      intro eq
      exact d ((Obelisk.recovery_iff_constant_on_fibres _ _).mp k u v (Prod.ext e eq))
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card F ≤ Fintype.card S by simpa [F,ZMod.card] using h)
    exact ⟨fun w => f (discrepancy (p w) (a w)),(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => f.injective (congrArg Prod.snd e))⟩

variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ x, B x x = 0)
include alt in
theorem sense (q y : V) : B (turn B y q) q = B y q ∧ turn B y (turn B y q) = q := by
  constructor
  · rw [response,alt,zero_add,sym B alt q y]
    exact (by decide +kernel : ∀ t : F, t*t=t) _
  · exact congrArg Prod.fst (Interior.undo B alt (q,y))

include alt in
theorem incoming (m q y : V) (silent : B m q = 0) (hit : B y q = 1) :
    ¬ Recovers (fun _ : V => (m,q)) (fun z => B z q) ∧
    Recovers (fun z => B (turn B z q) q) (fun z => B z q) := by
  constructor
  · intro k
    have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp k m y rfl
    rw [silent,hit] at e
    exact zero_ne_one e
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u v e
    simpa only [(sense B alt _ _).1] using e

-- With a false negative, the returned charge is itself a correcting
-- controller exactly when the model couples to the incoming charge.
include alt in
theorem returned (m q y : V) (silent : B m q = 0) (hit : B y q = 1) :
    B (turn B (turn B y q) m) q = 1 ↔ B m y = 1 := by
  rw [response,(sense B alt q y).1,hit,mul_one,silent,zero_add]
  unfold turn
  rw [map_add (B m),silent,zero_add,sym B alt q y,hit,one_smul]

include alt in
theorem blocked (m q y : V) (silent : B m q = 0) (blind : B m y = 0)
    (i j k : F) : turn B (i • m + j • q + k • y) m = m := by
  unfold turn
  simp only [map_add (B m),map_smul,alt,silent,blind,smul_zero,zero_smul,add_zero]

-- A local comparison of any two linear combinations has the same value
-- for all sources having the specified pairings.
def mix (m q y : V) (u : F × F × F) := u.1 • m + u.2.1 • q + u.2.2 • y
def profile (m q y : V) (u v : F × F × F) := B (mix m q y u) (mix m q y v)
include alt in
theorem hidden (m q y : V) (silent : B m q = 0) (blind : B m y = 0) (hit : B y q = 1)
    (u v : F × F × F) : profile B m q y u v = u.2.1*v.2.2 + u.2.2*v.2.1 := by
  have qm := (sym B alt q m).trans silent
  have ym := (sym B alt y m).trans blind
  have qy := (sym B alt q y).trans hit
  simp only [profile,mix,map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,
    alt,silent,blind,hit,qm,ym,qy,smul_eq_mul,mul_zero,mul_one,zero_add,add_zero]
  simp [mul_comm,add_comm]

#print axioms exact_flag
#print axioms closed
#print axioms new_min
#print axioms sense
#print axioms incoming
#print axioms returned
#print axioms blocked
#print axioms hidden
end Interior.Notice

namespace Interior.Notice
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (s : V)
abbrev Sources (m q : V) := {y : V // B m y = 0 ∧ B y q = 1}

theorem source_min (alt : ∀ x, B x x = 0) (m q : V) (silent : B m q = 0)
    [Fintype (Sources B m q)] {M : Type} [Fintype M] :
    (∃ save : Sources B m q → M,
      Recovers (fun y => (profile B m q y.val,save y)) id) ↔
      Fintype.card (Sources B m q) ≤ Fintype.card M := by
  constructor
  · rintro ⟨f,h⟩
    apply Fintype.card_le_of_injective f
    intro u v e
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp h u v
    refine Prod.ext ?_ e
    funext a b
    change profile B m q u.val a b = profile B m q v.val a b
    rw [hidden B alt m q u.val silent u.property.1 u.property.2,
        hidden B alt m q v.val silent v.property.1 v.property.2]
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le h
    exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => f.injective (congrArg Prod.snd e))⟩

-- Without the prediction, even a flawless mismatch bit need not identify actuality.
theorem flag_alone : ¬ Recovers (fun h : F × F => Revision.discrepancy h.1 h.2) Prod.snd := by
  intro h
  exact (by decide : (1:F) ≠ 0)
    ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h (0,1) (1,0)
      (by decide))

-- A second application of the same control restores the charge.
theorem reset (alt : ∀ v, B v v = 0) (m q y : V)
    (silent : B m q = 0) (hit : B y q = 1) :
    ¬ Recovers (fun z => (m,q,turn B z (turn B z q))) (fun z => B z q) := by
  intro k
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp k m y
    (by rw [(sense B alt q m).2,(sense B alt q y).2])
  rw [silent,hit] at e
  exact zero_ne_one e
#print axioms source_min
#print axioms flag_alone
#print axioms reset
end Interior.Notice
