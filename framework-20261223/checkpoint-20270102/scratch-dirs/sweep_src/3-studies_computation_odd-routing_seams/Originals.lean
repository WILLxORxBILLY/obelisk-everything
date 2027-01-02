import Division
namespace Moving
open Compatibility
open ObeliskV6.Bridges.QuaternionFourClass (G)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 500000

def raw (u v : G) :=
  u.val % 4 - 1 + 3 * (u.val / 4) +
  12 * (if (u.val % 4) % 3 + 1 = v.val % 4 then 0 else 1) + 24 * (v.val / 4)
def source (j : Fin 96) : G := ⟨(j.val % 3 + 1) + 4 * (j.val / 3 % 4),by omega⟩
def across (j : Fin 96) : G :=
  ⟨((j.val % 3 + 1 + j.val / 12 % 2) % 3 + 1) + 4 * (j.val / 24),by omega⟩
def num (u v : G) : Fin 96 := ⟨raw u v % 96,by omega⟩
theorem indexTable :
    (∀ j, active (source j) (across j) ∧ num (source j) (across j) = j) ∧
    (∀ u v, active u v → source (num u v) = u ∧ across (num u v) = v) := by decide +kernel

def initial (e : Arrival) := hole e.i e.u e.v
def trace (r : Bool) (e : Arrival) := allFuture (endAt r e)

theorem enough (r : Bool) :
    Reads (fun e => (trace r e,num e.u e.v)) initial := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y eq
  have obs := congrArg Prod.fst eq
  have same := congrArg total (congrFun obs [])
  have a : x.i = y.i :=
    (Obelisk.recovery_iff_constant_on_fibres _ _).mp (free r) x y
      same
  have b : num x.u x.v = num y.u y.v := congrArg Prod.snd eq
  obtain ⟨p,q⟩ := indexTable.2 x.u x.v x.live
  obtain ⟨v,w⟩ := indexTable.2 y.u y.v y.live
  rw [b] at p q
  unfold initial
  rw [a,← p,← q,v,w]

noncomputable def gathered (r i : Bool) (j : Fin 96) : Arrival :=
  ⟨i,source j,across j,(indexTable.1 j).1, Classical.choose (reduce _
    (pairTable _ _ (indexTable.1 j).1 r i).2.1)⟩

theorem common (r i : Bool) (j k : Fin 96) : trace r (gathered r i j) = trace r (gathered r i k) := by
  have h (b : Fin 96) :
      endAt r (gathered r i b) = canonical (fill r i (source b) (across b)) :=
    Classical.choose_spec (reduce _ (pairTable _ _ (indexTable.1 b).1 r i).2.1)
  unfold trace
  rw [h,h]
  have d (b : Fin 96) : total (fill r i (source b) (across b)) = (if i ^^ r then 4 else 0) :=
    (pairTable _ _ (indexTable.1 b).1 r i).2.2.2.1
  unfold canonical yes odd
  rw [d,d]

theorem need96 (r i : Bool) (Z : Type) (tag : Arrival → Z)
    (h : Reads (fun e => (trace r e,tag e)) initial) (j k : Fin 96)
    (same : tag (gathered r i j) = tag (gathered r i k)) : j = k := by
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext (common r i j k) same)
  change hole i (source j) (across j) = hole i (source k) (across k) at e
  have d : num (source j) (across j) = num (source k) (across k) := by
    cases i
    · have b := congrArg (fun s : T => num s.x s.z) e
      exact b
    · have b := congrArg (fun s : T => num s.y s.z) e
      exact b
  exact (indexTable.1 j).2.symm.trans (d.trans (indexTable.1 k).2)
