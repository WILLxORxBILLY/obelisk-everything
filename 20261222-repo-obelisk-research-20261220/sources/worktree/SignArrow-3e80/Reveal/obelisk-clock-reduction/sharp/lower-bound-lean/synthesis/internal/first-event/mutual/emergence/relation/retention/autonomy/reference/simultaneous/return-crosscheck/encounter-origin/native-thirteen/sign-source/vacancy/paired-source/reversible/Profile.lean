import Obelisk
import PairedSource

namespace Duration
open CommonOnly FirstVisit
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 8000

def extend (u : W) : Nat → W
  | 0 => u
  | n+1 => extend u n ++ e
theorem lengths (u : W) (n : Nat) :
    (extend u n).length=u.length+4*n := by
  induction n with
  | zero => simp [extend]
  | succ n ih => simp only [extend,List.length_append,ih]; change _ + 4 = _; omega
theorem returns (u : W) (n : Nat) :
    idx (extend u (n+1))=core (idx u) := by
  have h (i : I) : core (core i)=core i := (fixed _).mpr (getCore i)
  induction n with
  | zero => exact rightCore _
  | succ n ih => rw [extend,rightCore,ih,h]

theorem central (u v : W) : C u=C v ↔ core (idx u)=core (idx v) := by
  have h : ∀ i j : I, C (rep i)=C (rep j) ↔ core i=core j := by decide +kernel
  rw [Vacancy.productRep u, Vacancy.productRep v]
  exact h _ _

variable {Y : Type} {f : W → Y}
def Predict (f : W → Y) := ∃ g : {q // ∃ w, C w=q} → Y, ∀ w, g ⟨C w,w,rfl⟩=f w
def pulse (f : W → Y) (u : W) := f u≠f (extend u 1) ∧
   ∀ n : Nat, f (extend u (n+1))=f (extend u 1)

theorem universal (hf : D f) : ¬Predict f ↔ ∃ u : W, u.length≤4 ∧ pulse f u := by
  rw [Predict, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have z : ∃ i : I, i.val<9 ∧ f (rep i)≠f (rep (core i)) := by
      by_contra a
      have g (i : I) : f (rep i)=f (rep (core i)) := by
        by_cases j : i.val<9
        · exact Classical.byContradiction fun b => a ⟨i,j,b⟩
        · rw [(fixed _).mpr (by omega)]
      apply h
      intro x y q
      exact (now (normal hf x)).trans ((g _).trans
        ((congrArg (fun i => f (rep i)) ((central x y).mp q)).trans
         ((g _).symm.trans (now (normal hf y)).symm)))
    obtain ⟨i,s,b⟩ := z
    have len : ∀ j : I, j.val<9 → (rep j).length≤4 := by decide +kernel
    have sameAt (n : Nat) : f (extend (rep i) (n+1))=f (rep (core i)) := by
      apply now
      apply same hf
      rw [returns,reps,reps]
    exact ⟨rep i,len _ s,fun k => b (k.trans (sameAt 0)),fun n => (sameAt n).trans (sameAt 0).symm⟩
  · rintro ⟨u,_,p⟩ g
    exact p.1 (g u (extend u 1) ((central _ _).mpr
      (by rw [returns]; exact ((fixed _).mpr (getCore _)).symm)))

theorem stable (hf : D f) (u : W) (l : 5 ≤ u.length) :
    f u=f (rep (core (idx u))) := by
  have t := (afterLength valid u l)
  rw [← rightCore, now t]
  exact now (normal hf _)

theorem initial {m : W → Bool} (h : Vacancy.Admissible m) :
    m []=false ∧ ∀ k : Nat, m (List.replicate (k+1) false)=true := by
  refine ⟨h.2.1,fun k => ?_⟩
  rw [List.replicate_succ]
  exact h.1.2.1 A _ h.1.2.2

theorem nativePulse (s : Native.Seed) : pulse (PairedDevice.observed s) [] := by
  rw [(PairedDevice.complete s).1]
  exact ⟨by decide +kernel,fun n => now (same (f:=Paired.record) Paired.exchange.2.1
    ((returns [] n).trans (returns [] 0).symm))⟩
end Duration
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Duration.lengths
#print axioms Duration.returns
#print axioms Duration.central
#print axioms Duration.universal
#print axioms Duration.stable
#print axioms Duration.initial
#print axioms Duration.nativePulse
