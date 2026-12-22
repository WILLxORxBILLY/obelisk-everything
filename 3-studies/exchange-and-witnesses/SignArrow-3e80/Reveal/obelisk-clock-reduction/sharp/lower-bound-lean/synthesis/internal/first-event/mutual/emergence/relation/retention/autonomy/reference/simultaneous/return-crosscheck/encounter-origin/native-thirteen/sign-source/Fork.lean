import Pivot
namespace Fork
open Receiver FirstVisit BoundaryFoundation Relational Internal
open CommonOnly (bb)
open EncounterOrigin (Reads)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 20000000
set_option maxRecDepth 24000
set_option synthInstance.maxSize 4000

def mark (r : Rule) (w : W) := (atWord r w).2
def fork (r : Rule) := mark r BA=false ∧ mark r bb=true
def sameB (r : Rule) := ∀ q : Q, ∀ b, move r (q,b) true=move first (q,b) true
theorem screen : ∀ a b c d e f : D,
    let r : Rule := ⟨a,b,c,d,e,f⟩
    fork r → tests r=true → tied r B → Class r := by
  unfold fork tied Class
  decide +kernel
theorem localLaw (r : Rule) (s : Square r) (h : tied r B) :
    fork r ↔ Class r := by
  constructor
  · intro k
    exact screen r.e r.o r.s r.E r.O r.S k (tested r s) h
  · rintro (rfl|rfl) <;> unfold fork <;> decide +kernel
theorem two (r : Rule) (d : Doubles (atWord r)) :
    (fork r ↔ Active r) ∧ (fork r ↔ Break (atWord r)) ∧
    (longer r ↔ fork r ∧ mark r B=false) := by
  have sq : Square r := fun u => BoundaryFoundation.now ((d u).1)
  have j := localLaw r sq (BoundaryFoundation.now (d B).2)
  have b := j.trans (exactBreak r d).2.symm
  refine ⟨b.trans (exactBreak r d).1,b,?_⟩
  rw [anonymity _ sq,j]
  constructor
  · rintro rfl
    exact ⟨Or.inl rfl,rfl⟩
  · rintro ⟨e|e,h⟩
    · exact e
    · subst r
      exact (clash (by decide +kernel : mark second B=true) h).elim
theorem frozen (r : Rule) (d : Doubles (atWord r)) (k : sameB r) :
    (mark r BA=false ↔ Active r) ∧ (mark r BA=false ↔ longer r) := by
  have b : atWord r B=atWord first B := k 0 false
  have c : atWord r bb=atWord first bb := by
    change move r (atWord r B) true=move first (atWord first B) true
    rw [b]
    exact k _ _
  have n : mark r bb=true := by rw [mark,c];decide +kernel
  have m : mark r B=false := by rw [mark,b];rfl
  have t := two r d
  simp only [fork,n,m,and_true] at t
  exact ⟨t.1,t.2.2.symm⟩

def Family := {r : Rule // Doubles (atWord r) ∧ sameB r}
def actual : Family := ⟨first,(regime (Or.inl rfl : Class first)).1,fun _ _ => rfl⟩
def rival : Family := by
  refine ⟨Charge.early,?_,fun q m => (Pivot.connected.2.2.2.2.2 q m).symm⟩
  rw [← show State Charge.mark=atWord Charge.early from funext Charge.pair]
  exact Charge.doubled Charge.law
def record (r : Family) := fun q : Q => fun m => move r.val (q,m) true
def want (r : Family) := longer r.val
def probe (r : Family) := mark r.val BA
theorem price :
    Reads (fun r => (record r,probe r)) want ∧
    ∀ {Y : Type} (tag : Family → Y), Reads (fun r => (record r,tag r)) want →
      tag actual ≠ tag rival := by
  have h (r : Family) : probe r=false ↔ want r := (frozen _ r.property.1 r.property.2).2
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro u v eq
    apply propext
    rw [← h,← h,(Prod.mk.inj eq).2]
  · intro Y tag k
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
    intro e
    have r : record actual=record rival := by
      funext q b
      exact (rival.property.2 q b).symm
    have p := (h rival).mpr ((k actual rival (Prod.ext r e)) ▸ (h actual).mp rfl)
    exact (by decide +kernel : probe rival≠false) p
end Fork
