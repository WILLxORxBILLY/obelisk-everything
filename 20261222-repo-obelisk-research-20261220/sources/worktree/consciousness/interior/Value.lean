import Mutual
set_option autoImplicit false
noncomputable section
namespace Interior.Value
open Interior.Encounter Interior.Mutual
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (s : V) (alt : ∀ v, B v v = 0)

-- No incoming turn leaves the prepared local pair unchanged.
def test (x z : Slot B s) (connected : Bool) :=
  localBit B (if connected then marked B s x z else prep B (pair B s x))

def trace (a : ∀ v, B v v = 0) (x z : Slot B s) (connected : Bool) :=
  (test B s x z connected,test B s (flip B s x a) z connected)

include alt in
theorem report (x z : Slot B s) (c : Bool) :
    trace B s alt x z c = if c then (1+B x.val z.val,B x.val z.val) else (1,1) := by
  cases c
  · simp only [trace,test,Bool.false_eq_true,ite_false,prepared B s alt,localBit]
    rw [sym B alt x.val s,x.property,sym B alt _ s,(flip B s x alt).property]
  · simp only [trace,test,ite_true,(both B s alt _ _).1,toggle B s alt]
    rw [← add_assoc,show (1:F)+1=0 by decide,zero_add]

include alt in
theorem detect (x z : Slot B s) (c : Bool) :
    (trace B s alt x z c).1 + (trace B s alt x z c).2 = if c then 1 else 0 := by
  rw [report B s alt]
  cases c
  · exact (by decide : (1:F)+1=0)
  · exact (by decide +kernel : ∀ t : F, (1+t)+t=1) _

-- The reading contains the survivor's slot and the two local answers.
def read (a : ∀ v, B v v = 0) (keep : World B s → Bool) (w : World B s) :=
  (w.1,trace B s a w.1 w.2 (keep w))

include alt in
theorem criterion (keep : World B s → Bool) :
    Recovers (read B s alt keep) (bit B s) ↔
    ∀ p q : World B s, p.1 = q.1 → keep p = false → keep q = false →
      bit B s p = bit B s q := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h p q e l r
    apply h
    simp only [read,report B s alt,l,r,Bool.false_eq_true,ite_false,e]
  · intro h p q e
    have g := congrArg Prod.fst e
    change p.1 = q.1 at g
    have t := congrArg Prod.snd e
    change trace B s alt p.1 p.2 (keep p) = trace B s alt q.1 q.2 (keep q) at t
    have same : keep p = keep q := by
      have k := congrArg (fun y : F × F => y.1+y.2) t
      rw [detect B s alt,detect B s alt] at k
      cases lp : keep p <;> cases lq : keep q <;> simp [lp,lq] at k ⊢
    cases lp : keep p with
    | false => exact h p q g lp (same.symm.trans lp)
    | true =>
      rw [report B s alt,report B s alt,← same,lp] at t
      exact congrArg Prod.snd t

include alt in
theorem before (policy : Slot B s → Bool) :
    Recovers (read B s alt (fun w => policy w.1)) (bit B s) ↔ ∀ x, policy x = true := by
  rw [criterion B s alt]
  constructor
  · intro h x
    obtain ⟨p,q,l,r,u,v⟩ := split B s alt true x
    change p.1 = x at l
    change q.1 = x at r
    cases e : policy x with
    | true => rfl
    | false =>
      have k := h p q (l.trans r.symm) (by rw [l,e]) (by rw [r,e])
      rw [u,v] at k
      exact (zero_ne_one k).elim
  · intro h p q _ k
    rw [h] at k
    contradiction

include alt in
theorem selective (drop : F) :
    Recovers (read B s alt (fun w => decide (bit B s w ≠ drop))) (bit B s) := by
  rw [criterion B s alt]
  intro p q _ u v
  simp at u v
  exact u.trans v.symm

-- A loss-aware policy can choose either outcome on a working link.
def decideNext (choice : Bool) (r : F × F) : Bool :=
  if r.1 + r.2 = 1 then choice else false

include alt in
theorem free (choice : Bool) (x z : Slot B s) :
    decideNext choice (trace B s alt x z true) = choice ∧
    decideNext choice (trace B s alt x z false) = false := by
  simp only [decideNext,detect B s alt,ite_true,Bool.false_eq_true,ite_false,
    zero_ne_one,and_self]

#print axioms report
#print axioms detect
#print axioms criterion
#print axioms before
#print axioms selective
#print axioms free
end Interior.Value

namespace Interior.Value
open Interior.Encounter Interior.Mutual
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (s : V) (alt : ∀ v, B v v = 0)
include alt in
theorem extra (keep : World B s → Bool)
    (bad : ¬ Recovers (read B s alt keep) (bit B s)) {M : Type} [Fintype M] :
    (∃ save : World B s → M, Recovers
      (fun w => (read B s alt keep w,save w)) (bit B s)) ↔ 2 ≤ Fintype.card M := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at bad
  push Not at bad
  obtain ⟨p,q,e,diff⟩ := bad
  constructor
  · rintro ⟨f,h⟩
    have ne : f p ≠ f q := fun k => diff
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h p q (Prod.ext e k))
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card F ≤ Fintype.card M by simpa [F,ZMod.card] using h)
    exact ⟨fun w => f (bit B s w),(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => f.injective (congrArg Prod.snd e))⟩
#print axioms extra
end Interior.Value
