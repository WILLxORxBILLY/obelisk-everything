import ForceDictionary
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Data.ZMod.Basic

set_option autoImplicit false
namespace Contact23

open ObeliskDictionary ObeliskFundamental Submodule Module

def D (i j : Fin 8) : Bool :=
  (![22,41,73,134,97,146,148,104] i : Nat).testBit j.val

def val (x : Nat) (i : Fin 8) : Bool := x.testBit i.val

def localTrace (t : Bool) : List (Nat × Nat × Nat × Bool) :=
  (if t then [(36,164,128,true),(36,128,164,true),(67,195,0,false),(96,163,135,true)]
   else [(67,195,0,false),(96,163,135,true),(36,135,163,true),(36,163,135,true)]) ++
   [(100,163,0,false),(96,195,0,false),(99,160,132,true),(99,195,0,false),(67,128,164,true)]

def laneValid (t : Bool) : Bool :=
  ((localTrace t).foldl (fun acc r =>
    let (a,y,h,u) := r
    let x := acc.1
    let post := turnProfile D (val a) (val x)
    let out := if a == 100 then val 0 else produceProfile D (val 36) (val y)
    (y,acc.2 && (pairD D (val a) (val x) == !(a == 100)) &&
      (List.finRange 8).all (fun i => post i == val y i && out i == val h i) &&
      (pairD D (val 36) (val h) == u))) (128,true)).2

set_option maxHeartbeats 4000000 in
theorem valid : ∀ t, laneValid t = true := by decide +kernel

def laneBit (t : Bool) (j : Fin 9) := ((localTrace t)[j.val]?).getD (0,0,0,false) |>.2.2.2

theorem pattern : ∀ (t : Bool) (j : Fin 9), laneBit t j =
    ![t, true, !t, true, false, false, true, false, true] j := by decide +kernel

abbrev F := ZMod 2
abbrev V (n : ℕ) := Fin n → F
abbrev State (n : ℕ) := Submodule F (V n)
variable {n : ℕ}

def encode (x : F) : Bool := decide (x = 1)
def decode (u : Bool) : F := if u then 1 else 0
theorem restore : ∀ x, decode (encode x) = x := by decide +kernel
theorem opposite : ∀ x, decode (!encode x) = 1 + x := by decide +kernel

def receipt (x : V n) (j : Fin 9) : V n :=
  fun i => decode (laneBit (encode (x i)) j)

theorem block (x : V n) : receipt x =
    ![x, 1, 1+x, 1, 0, 0, 1, 0, 1] := by
  funext j i
  rw [receipt,pattern]
  fin_cases j <;> first | exact restore _ | exact opposite _ | rfl

def packet (x : V n) : State n := span F (Set.range (receipt x))
theorem packet_eq (x : V n) : packet x = span F {1,x} := by
  unfold packet
  rw [block]
  refine le_antisymm (span_le.mpr ?_) (span_le.mpr ?_)
  · rintro _ ⟨j,rfl⟩
    have ho : (1 : V n) ∈ span F ({1,x} : Set (V n)) := subset_span (by simp)
    have hx : x ∈ span F ({1,x} : Set (V n)) := subset_span (by simp)
    fin_cases j <;> first | exact ho | exact hx | exact add_mem ho hx | exact zero_mem _
  · intro v hv
    rcases Set.mem_insert_iff.mp hv with h|h
    · subst v; exact subset_span ⟨1,rfl⟩
    · rw [Set.mem_singleton_iff] at h
      subst v; exact subset_span ⟨0,rfl⟩

#print axioms valid
#print axioms pattern
#print axioms restore
#print axioms opposite
#print axioms block
#print axioms packet_eq
end Contact23
