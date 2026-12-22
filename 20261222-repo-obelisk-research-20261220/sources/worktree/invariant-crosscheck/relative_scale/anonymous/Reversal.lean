import Obelisk
import Edge
import Value
namespace AnonymousScale
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical PortGap Anonymous
noncomputable section
variable {P : Type} {H : Op P} {a : P} {x z : Act H} {p q : ℕ}

theorem square_ne (ne : p ≠ q) : p*p ≠ q*q := by
  rcases Nat.lt_or_gt_of_ne ne with l|l
  · exact (Nat.mul_lt_mul_of_lt_of_lt l l).ne
  exact (Nat.mul_lt_mul_of_lt_of_lt l l).ne'

theorem distinct_indices (r : Rail H a) (h : Axiom H) (pp : 0 < p) (pq : 0 < q)
    (ne : p ≠ q) : r.w h p pp ≠ r.w h q pq := by
  have eval (i : ℕ) (pi : 0 < i) : (r.w h i pi).val (r.u 1) = r.u (i*i) := by
    have k := r.mul 0 1 (i*i) i (by decide) (by positivity) pi (by rw [Nat.mul_one])
    simp only [Nat.zero_add] at k
    exact k
  intro e
  apply square_ne ne
  apply r.inj
  rw [← eval p pp,← eval q pq,e]

def offered {V : Type} (G : Blind.Graph V) (z x b c : V) (u : V ≃ V) (t : Bool) :=
  if t then present G z x c u else present G z x b (Equiv.refl _)

def targetRatio (p q : ℕ) (t : Bool) : ℚ := if t then (q:ℚ)/p else (p:ℚ)/q

theorem universal_reversal (h : Axiom H) (m : Room P) (zx : OrderFree z x)
    (pp : 0 < p) (pq : 0 < q) (ne : p ≠ q) :
    ∃ e, ∃ r : Rail H e, z = r.ray 0 ∧ x = r.w h (p*q) (by positivity) ∧
      let b := r.w h (p*p) (by positivity)
      let c := r.w h (q*q) (by positivity)
      let R := offered OrderFree z x b c (turn h x)
      b ≠ c ∧ turn h x b = c ∧ R true = R false ∧
      (∀ v, factor h z x v p q ↔ v = b ∨ v = c) ∧
      (∀ (A : Type) (t : Bool → A),
        (∃ d : {g // ∃ w, (R w,t w) = g} → ℚ,
          ∀ w, d ⟨(R w,t w),w,rfl⟩ = targetRatio p q w) ↔ t true ≠ t false) := by
  obtain ⟨a,r,rfl,rfl⟩ := generated h m zx (Nat.mul_pos pp pq)
  refine ⟨a,r,rfl,rfl,?_⟩
  intro b c R
  let w := r.w h (p*q) (Nat.mul_pos pp pq)
  have k : turn h w b = c := r.swap h m (p*p) (q*q) (p*q) (by positivity) (by positivity) (by positivity) (by ac_rfl)
  have equal : R true = R false := by
    change present OrderFree (r.ray 0) w c (turn h w) =
      present OrderFree (r.ray 0) w b (Equiv.refl _)
    rw [← k]
    have aut : Aut OrderFree (turn h w) := permute_iso (acts h w)
    exact rename_fixed aut ((turn_fixed h _ _).mpr (.inr ((PortChoice.reverse _ _).mp zx)))
      ((turn_fixed h _ _).mpr (.inl rfl))
  refine ⟨distinct_indices r h _ _ (square_ne ne),k,equal,?_,?_⟩
  · intro v
    constructor
    · exact fun e => (two_sides h m r pp pq e.2.1).mp e.2.2
    intro e
    have zv : OrderFree (r.ray 0) v := by
      rcases e with e|e <;> rw [e]
      · exact r.pin h m (Nat.mul_pos pp pp)
      · exact r.pin h m (Nat.mul_pos pq pq)
    exact ⟨zx,zv,(two_sides h m r pp pq zv).mpr e⟩
  intro A t
  rw [Obelisk.recovery_iff_constant_on_fibres (fun w => (R w,t w)) (targetRatio p q)]
  constructor
  · intro f e
    have d : (q:ℚ)/p = (p:ℚ)/q := f _ _ (Prod.ext equal e)
    have l := (div_eq_div_iff (by positivity : (p:ℚ) ≠ 0) (by positivity : (q:ℚ) ≠ 0)).mp d
    apply square_ne ne
    exact_mod_cast l.symm
  intro n u v eq
  have f := (Prod.mk.inj eq).2
  cases u <;> cases v
  · rfl
  · exact (n f.symm).elim
  · exact (n f).elim
  · rfl
end
end AnonymousScale
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms AnonymousScale.square_ne
#print axioms AnonymousScale.distinct_indices
#print axioms AnonymousScale.universal_reversal
