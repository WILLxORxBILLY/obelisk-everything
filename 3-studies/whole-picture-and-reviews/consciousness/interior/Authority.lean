import Attribution
set_option autoImplicit false
noncomputable section
namespace Interior.Authority
open Interior.Consequence Interior.Renewal Interior.Protection Interior.TraceResponse Interior.Attribution
-- The first comparison's actual change under the joint turn.
def motion (v : View) := v.swap.1 + v.1
def wire (v : View) (r : Pair) := motion v • r
def future (v : View) (r t : Pair) := answer (wire v r) t
def check (p q : View) := side p q

variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (alt : ∀ v, B v v = 0)
include alt in
theorem physical (x y w : V) (h : B x y=1) :
    B (joint B x y w) x + B w x = motion (view B x y w) := by
  exact congrArg (fun p : View => p.1+B w x) (reflected B alt x y w h)

theorem delta : ∀ p q : View, p.1 ≠ p.2 →
    motion (check p q) = if p.1=q.1 then 1 else 0 := by decide +kernel

theorem enabled (v : View) (r : Pair) (h : motion v=1) : wire v r = r := by
  rw [wire,h,one_smul]
theorem disabled (v : View) (r : Pair) (h : motion v=0) : wire v r = 0 := by
  rw [wire,h,zero_smul]

theorem effect (p q : View) (hp : p.1 ≠ p.2) (k : Fin 5) (hk : k≠0) (t : Pair) :
    future (check p q) (mask k) t ≠ update t ↔ p.1=q.1 ∧ gate t=true := by
  unfold future
  by_cases h : p.1=q.1
  · rw [enabled _ _ ((delta p q hp).trans (ite_eq_left h)),← (routes k hk t).2.1]
    simp [h]
  · rw [disabled _ _ ((delta p q hp).trans (ite_eq_right h))]
    simp [answer,h]

-- Same prior memory-mediated answer and next question, varying the evidence.
theorem mediated (k : Fin 5) (hk : k≠0) (s : Pair) (used : gate s=true)
    (a z : F) (t : Pair) :
    answer (mask k) s ≠ update s ∧
    (future (check (answer (mask k) s).1 (a+1,z)) (mask k) t ≠ update t ↔
      answer (mask k) s = phase (a+1) ∧ gate t=true) := by
  refine ⟨(routes k hk s).2.1.mp used,?_⟩
  have hp : (answer (mask k) s).1.1 ≠ (answer (mask k) s).1.2 := by
    obtain ⟨b,h⟩ := (routes k hk s).1
    rw [h]
    exact (by decide +kernel : ∀ i : F, i ≠ i+1) b
  rw [effect _ _ hp k hk]
  obtain ⟨b,h⟩ := (routes k hk s).1
  rw [h]
  exact and_congr ((by decide +kernel : ∀ i j : F, (phase i).1.1=j ↔ phase i=phase j) b (a+1)) Iff.rfl

theorem stable (v : View) (n : Nat) : motion (Prod.swap^[n] v) = motion v := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply',← ih]
    exact add_comm _ _

-- Reverse both comparison polarities together.
def rev (v : View) : View := (v.1+1,v.2+1)
theorem polarity (g : View → F) (inv : ∀ v, g (rev v)=g v)
    (active : ∃ v, g v ≠ g 0) :
    ∀ v, g v = g 0 + motion v := by
  have split : ∀ v : View, v=0 ∨ v=rev 0 ∨ v=(0,1) ∨ v=rev (0,1) := by decide +kernel
  have d : g (0,1) ≠ g 0 := by
    obtain ⟨v,h⟩ := active
    rcases split v with e|e|e|e <;> rw [e] at h
    · exact (h rfl).elim
    · exact (h (inv _)).elim
    · exact h
    · rw [inv] at h
      exact h
  have k := (by decide +kernel : ∀ i j : F, i≠j → i=j+1) _ _ d
  intro v
  rcases split v with e|e|e|e <;> rw [e]
  · rw [show motion 0=0 by decide,add_zero]
  · rw [inv,show motion (rev 0)=0 by decide,add_zero]
  · rw [k,show motion (0,1)=1 by decide]
  · rw [inv,k,show motion (rev (0,1))=1 by decide]

#print axioms physical
#print axioms delta
#print axioms effect
#print axioms mediated
#print axioms stable
#print axioms polarity
end Interior.Authority

namespace Interior.Authority
open Interior.Consequence Interior.Renewal Interior.Protection Interior.TraceResponse Interior.Attribution
-- The record and prior answer are common. Only verification varies.
def residue (b : Bool) := check (answer (mask 1) 0).1 (if b then (0,1) else (1,0))
def reply (b : Bool) := future (residue b) (mask 1) 0
theorem witness : answer (mask 1) 0=phase 0 ∧ reply true=phase 0 ∧ reply false=0 ∧
    motion (residue true)=1 ∧ motion (residue false)=0 := by decide +kernel

theorem influence_min {M : Type} [Fintype M] :
    (∃ save : Bool → M, Recovers (fun b => (mask 1,save b)) reply) ↔
    2 ≤ Fintype.card M := by
  constructor
  · rintro ⟨f,h⟩
    have ne : f false ≠ f true := by
      intro e
      exact (by decide : reply false ≠ reply true)
        ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true (Prod.ext rfl e))
    exact Fintype.one_lt_card_iff.mpr ⟨_,_,ne⟩
  · intro h
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card Bool ≤ Fintype.card M by simpa using h)
    exact ⟨f,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      (fun _ _ e => congrArg reply (f.injective (congrArg Prod.snd e)))⟩

-- Repeating full verification instead of the joint turn can reopen the channel.
theorem reopen : motion (Renewal.step ((0,1),(1,0))).1=0 ∧
    motion (Renewal.step (Renewal.step ((0,1),(1,0)))).1=1 := by decide +kernel
#print axioms witness
#print axioms influence_min
#print axioms reopen
end Interior.Authority
