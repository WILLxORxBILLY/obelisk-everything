import Local
namespace Birth
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
open Wire

-- Known incident contact with unchanged parents. The immediate relation
-- between the three participants reports whether the destination was empty.
theorem birthTest (k : Law) (x : X) (a b : V) :
    ((k.add x (F a b)).1 = F a b ↔ x.1 = 0) ∧
    ((k.add (k.add x (F a b)) (F a b)).1 = 0 ↔ x.1 = 0) := by
  simp only [k.showAdd]
  exact (by decide : ∀ t u : V, (xor t u = u ↔ t = 0) ∧ (xor (xor t u) u = 0 ↔ t = 0)) _ _

def atSite {A : Type} (x : Quad A) (i : Fin 4) :=
  if i = 0 then x.1 else if i = 1 then x.2.1 else if i = 2 then x.2.2.1 else x.2.2.2
def traceWire (i : Fin 4) : Wire :=
  if i = 0 then abc else if i = 1 then bac else if i = 2 then cad else dac
def begin (h : Fin 4 → V) : Quad X := ((1,h 0),(1,h 1),(1,h 2),(1,h 3))
def repeatAt (k : Law) (h : Fin 4 → V) (i : Fin 4) (n : Nat) :=
  run k (List.replicate n (traceWire i)) (begin h)
theorem absent (k : Law) (h : Fin 4 → V) (i : Fin 4) :
    ∀ j : Fin 4, atSite (view (repeatAt k h i 3)) j = if i = j then 0 else 1 := by
  unfold repeatAt
  rw [projected]
  change ∀ j, atSite (scan (List.replicate 3 (traceWire i)) (1,1,1,1)) j = _
  exact (by decide : ∀ i j : Fin 4, atSite (scan (List.replicate 3 (traceWire i)) (1,1,1,1)) j =
    if i = j then 0 else 1) i

theorem sameEnd (k : Law) (h : Fin 4 → V) (i : Fin 4) : repeatAt k h i 4 = begin h := by
  rcases (by decide : ∀ i : Fin 4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) i with rfl|rfl|rfl|rfl <;>
    simp (config := {decide := true}) [repeatAt,run,traceWire,List.replicate_succ,hit,gate,begin,k.cancel]

-- Full endpoint, or any uniform subsequent test of it. The target is the
-- identity of the participant formed in the fourth and last write.
theorem provenance {Y : Type} (k : Law) (h : Fin 4 → V) (observer : Quad X → Y) :
    let read := fun i => observer (repeatAt k h i 4)
    ¬ Reads read id ∧ Reads (fun i => (read i,i)) id ∧
    ∀ (Z : Type) (tag : Fin 4 → Z), Reads (fun i => (read i,tag i)) id →
      ∀ i j, tag i = tag j → i = j := by
  intro read
  have e (i j : Fin 4) : read i = read j := by simp [read,sameEnd]
  refine ⟨?_,?_,?_⟩
  · intro r;exact (by decide : (0:Fin 4) ≠ 1)
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r 0 1 (e _ _))
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j q;exact congrArg Prod.snd q
  · intro Z tag r i j q
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp r _ _ (Prod.ext (e i j) q)

-- Querying just one designated participant is already ambiguous. The
-- single equality test on the last wire's destination attains the bound.
theorem binary {Y : Type} (k : Law) (h : Fin 4 → V) (observer : Quad X → Y) :
    let read := fun i => observer (repeatAt k h i 4)
    let bornHere := fun i : Fin 4 => i == 0
    ¬ Reads read bornHere ∧ Reads (fun i => (read i,bornHere i)) bornHere ∧
    ∀ (Z : Type) (tag : Fin 4 → Z), Reads (fun i => (read i,tag i)) bornHere →
      tag 0 ≠ tag 1 := by
  intro read bornHere
  have e : read 0 = read 1 := by simp [read,sameEnd]
  have b : bornHere 0 ≠ bornHere 1 := by decide
  refine ⟨fun r => b ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r _ _ e),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j q;exact congrArg Prod.snd q
  · intro Z tag r q
    exact b ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r _ _ (Prod.ext e q))
