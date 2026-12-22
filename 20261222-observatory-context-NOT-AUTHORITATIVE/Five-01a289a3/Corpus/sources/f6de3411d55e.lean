import Formation
namespace LocalReturn
open Future
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
variable {I : Type} {side : I → Bool} {p : Plan side} {k : Law}
variable {s t : Board I}

def Offer (p : Plan side) (s : Board I) (d : I) :=
  ¬ On s d ∧ ∃ i j, p.src d = some (i,j) ∧ On s i ∧ On s j
def Quiet (p : Plan side) (s : Board I) := ∀ d, ¬ Offer p s d
def Covers (p : Plan side) (s : Board I) := ∀ d, Settled p d → On s d

variable [DecidableEq I]
inductive Grow (k : Law) (p : Plan side) (s : Board I) : Board I → Prop where
 | start : Grow k p s s
 | step {t : Board I} (h : Grow k p s t) (d : I) (o : Offer p t d) :
   Grow k p s (tick k p t d)

theorem fill (k : Law) {d : I} (o : Offer p s d) (l : I) :
    On (tick k p s d) l ↔ l = d ∨ On s l := by
  obtain ⟨off,i,j,e,a,b⟩ := o
  by_cases h : l = d
  · subst l
    have old : (s d).1 = 0 := Classical.byContradiction off
    have ne : cmd s i j ≠ 0 := active.mpr ⟨a,b⟩
    simp [On,tick,put,snap,e,k.showAdd,old,(by decide : ∀ v : V, xor 0 v = v),ne]
  · simp [On,tick,put,h]

theorem tickMask (k : Law) (p : Plan side) (s : Board I) (d : I) :
    tick k p s d = snap k (restrictPlan p (fun i => decide (i = d))) s := by
  funext l
  by_cases e : l = d <;> simp [tick,put,restrictPlan,snap,e]

theorem trace (h : Grow k p s t) : Trace k p s t := by
  induction h with
  | start => exact .start
  | step _ d _ ih => rw [tickMask];exact .more ih _

theorem extendsOn (h : Grow k p s t) (i : I) (a : On s i) : On t i := by
  induction h with
  | start => exact a
  | step _ d o ih => exact (fill _ o _).mpr (.inr ih)

theorem saturated (init : Start p s) (g : Grow k p s t) (q : Quiet p t) (i : I) :
    On t i ↔ Settled p i := by
  refine ⟨preserved (initial init) (trace g) i,?_⟩
  intro h
  induction h with
  | root d e => exact extendsOn g d ((init d).mpr e)
  | via d i j e _ _ a b =>
    exact Classical.byContradiction fun n => q d ⟨n,i,j,e,a,b⟩

theorem exact (small : Small I) (init : Start p s) (g : Grow k p s t) (q : Quiet p t)
    (law : Law) : Full t ↔ Reads (snap law p) id := by
  rw [← (universal small law p).2.2]
  exact forall_congr' (saturated init g q)

theorem progress (small : Small I) (k : Law) (p : Plan side) (s : Board I) :
    ∃ t, Grow k p s t ∧ Quiet p t := by
  classical
  obtain ⟨xs,all⟩ := small
  have aux (n : Nat) (ys : List I) (len : ys.length = n) (u : Board I) (g : Grow k p s u)
      (cover : ∀ d, ¬ On u d → d ∈ ys) : ∃ t, Grow k p s t ∧ Quiet p t := by
    induction n using Nat.strongRecOn generalizing ys u with
    | _ n ih =>
      by_cases h : Quiet p u
      · exact ⟨u,g,h⟩
      obtain ⟨d,no⟩ := Classical.not_forall.mp h
      have o : Offer p u d := Classical.byContradiction no
      have mem := cover d o.1
      apply ih (ys.erase d).length (by rw [List.length_erase_of_mem mem]; have := List.length_pos_of_mem mem;omega) (ys.erase d) rfl
        _ (.step g d o)
      intro i n
      have m := not_or.mp (mt (fill k o i).mpr n)
      exact (List.mem_erase_of_ne m.1).mpr (cover i m.2)
  exact aux xs.length xs rfl s .start (fun d _ => all d)

-- A local unfill can be done on any occupied target with no occupied consumer.
def Leaf (p : Plan side) (t : Board I) (d : I) :=
  On t d ∧ p.src d ≠ none ∧
  ∀ l i j, p.src l = some (i,j) → On t l → d ≠ i ∧ d ≠ j

