import Value
set_option autoImplicit false
noncomputable section
namespace Interior.Continuation
open Interior.Encounter Interior.Mutual Interior.Value

inductive Rank where
  | close | tie | keep
  deriving DecidableEq

open Rank
def optimal (r : Rank) (a : Bool) : Prop :=
  if a then r ≠ close else r ≠ keep

-- A hypothetical objective: prefer 1 on the second scheduled comparison.
def judge (e : F) := if e = 1 then tie else close

theorem essential : Function.Injective judge := by
  intro x y
  exact (by decide +kernel : ∀ i j, judge i = judge j → i = j) x y

theorem indifferent : judge 1 = tie ∧ judge 0 = close ∧
    ∀ e, optimal (judge e) false := by
  unfold judge optimal
  decide +kernel

variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (s : V) (alt : ∀ v, B v v = 0)
include alt in
theorem forecast (w : World B s) (a : Bool) :
    let r := trace B s alt w.1 w.2 a
    (r.2 = if a then bit B s w else 1) ∧
    (r.1 + r.2 = if a then 1 else 0) := by
  refine ⟨?_,detect B s alt _ _ _⟩
  rw [report B s alt]
  cases a <;> rfl

def replay (a : ∀ v, B v v = 0) (r : F → Rank) (p : F → Bool) :=
  Recovers (read B s a (fun w => p (bit B s w))) (fun w => r (bit B s w))

include alt in
theorem replay_iff (x : Slot B s) (r : F → Rank) (p : F → Bool) :
    replay B s alt r p ↔ r 0 = r 1 ∨ p 0 = true ∨ p 1 = true := by
  rw [replay,Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    by_cases hp : p 0 = true
    · exact Or.inr (Or.inl hp)
    by_cases hq : p 1 = true
    · exact Or.inr (Or.inr hq)
    obtain ⟨u,v,l,k,h0,h1⟩ := split B s alt true x
    change u.1 = x at l
    change v.1 = x at k
    left
    rw [← h0,← h1]
    exact h u v (by simp only [Value.read,report B s alt,h0,h1,hp,hq,Bool.false_eq_true,ite_false,l,k])
  · intro good u v e
    have t := congrArg Prod.snd e
    change trace B s alt u.1 u.2 (p (bit B s u)) =
      trace B s alt v.1 v.2 (p (bit B s v)) at t
    rw [report B s alt,report B s alt] at t
    change (if p (bit B s u) then (1+bit B s u,bit B s u) else (1,1)) =
      (if p (bit B s v) then (1+bit B s v,bit B s v) else (1,1)) at t
    have binary : ∀ e : F, e = 0 ∨ e = 1 := by decide +kernel
    rcases binary (bit B s u) with a|a <;> rcases binary (bit B s v) with b|b <;>
      rw [a,b] at t ⊢
    · rcases good with h|h|h
      · exact h
      · cases e1 : p 1 <;> simp [h,e1] at t
      · cases e0 : p 0 <;> simp [h,e0,show (1:F)+1=0 by decide] at t
    · rcases good with h|h|h
      · exact h.symm
      · cases e1 : p 1 <;> simp [h,e1] at t
      · cases e0 : p 0 <;> simp [h,e0,show (1:F)+1=0 by decide] at t

include alt in
theorem permitted_loss (x : Slot B s) (r : F → Rank) :
    (∃ p : F → Bool, (∀ e, optimal (r e) (p e)) ∧ ¬ replay B s alt r p) ↔
      r 0 ≠ r 1 ∧ r 0 ≠ keep ∧ r 1 ≠ keep := by
  constructor
  · rintro ⟨p,h,bad⟩
    rw [replay_iff B s alt x] at bad
    push Not at bad
    have l := h 0
    have k := h 1
    simp only [optimal,bad.2.1,bad.2.2] at l k
    exact ⟨bad.1,l,k⟩
  · rintro ⟨ne,l,k⟩
    refine ⟨fun _ => false,?_,?_⟩
    · intro e
      rcases (by decide +kernel : ∀ i : F, i=0 ∨ i=1) e with h|h
      · rw [h]; exact l
      · rw [h]; exact k
    · rw [replay_iff B s alt x]
      simp [ne]

include alt in
theorem counterexample (x : Slot B s) :
    (∀ e, optimal (judge e) false) ∧ ¬ replay B s alt judge (fun _ => false) := by
  refine ⟨indifferent.2.2,?_⟩
  rw [replay_iff B s alt x,indifferent.1,indifferent.2.1]
  simp

include alt in
theorem minimum (x : Slot B s) {M : Type} [Fintype M] :
    (∃ save : World B s → M, Recovers
      (fun w => (read B s alt (fun _ => false) w,save w))
      (fun w => judge (bit B s w))) ↔ 2 ≤ Fintype.card M := by
  have bad : ¬ Recovers (read B s alt (fun _ => false)) (bit B s) := by
    intro h
    apply (counterexample B s alt x).2
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u v e
    exact congrArg judge ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h u v e)
  rw [← extra B s alt _ bad (M := M)]
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres,essential.eq_iff]

#print axioms essential
#print axioms forecast
#print axioms replay_iff
#print axioms permitted_loss
#print axioms counterexample
#print axioms minimum
end Interior.Continuation
