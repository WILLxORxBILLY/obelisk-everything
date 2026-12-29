import Inventory
import Connected
import ChainAccess
import OrderAccess
import Islands
import LinksFive
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
open Five Activity Availability Availability.Tree
namespace CasesAccess
section
open Cert_ChainAccess LinkFive
local notation "c" => (atomProfile (n:=8) 2)
local notation "d" => (atomProfile (n:=8) 3)
local notation "g" => (atomProfile (n:=8) 4)
local notation "r" => (atomProfile (n:=8) 5)
local notation "p" => alg_p
local notation "B" => pairD modelD
local notation "T" => turnProfile modelD
def tree : Tree 8 := join (leaf c) (join (leaf d) (leaf g))

theorem same_table :
    modelD = Cert_Chain.modelD ∧ p = Cert_Chain.alg_p ∧
    alg_z = alg_left ∧ alg_left = alg_right ∧ val tree = alg_z :=
  ⟨rfl,rfl,by funext i;revert i;decide,by funext i;revert i;decide,rfl⟩

theorem constructed :
    Good modelD actors tree ∧ B (val tree) p = true ∧ B r (val tree) = true ∧
    (leaves tree).length = 3 := by
  exact ⟨⟨.inl rfl,⟨.inr (.inl rfl),.inr (.inr (.inl rfl)),by decide⟩,by decide⟩,
    by decide,by decide,rfl⟩

theorem fixed_program (y : P 8) : run modelD y [c,d,g,d,c] = T alg_z y := by
  have law := laws modelD modelD_valid.1 modelD_valid.2
  change T c (T d (T g (T d (T c y)))) = _
  have eq : T d (T g (T d (T c y))) = T (otherProfile d g) (T c y) := TraceReading.conj law d g (by decide) (T c y)
  rw [eq]
  exact TraceReading.conj law c (otherProfile d g) (by decide) y

theorem ancestor {t : Tree 8} (k : Good modelD actors t) (hit : B (val t) p = true)
    (q : B r (val t) = true) :
    (∀ a ∈ [c,d,g], a ∈ leaves t) ∧ 3 ≤ (leaves t).length := by
  obtain ⟨w,u,m,_,f⟩ := realized modelD modelD_valid.1 k hit q
  have l : [c,d,g].Sublist w :=
    (forced_subsequence w u f).trans (filter_sub modelD)
  exact ⟨fun _ e => m.subset (l.subset e),by rw [← m.length_eq];exact l.length_le⟩
end

section
open Cert_OrderAccess
local notation "c" => (atomProfile (n:=6) 1)
local notation "d" => (atomProfile (n:=6) 2)
local notation "g" => (atomProfile (n:=6) 3)
local notation "x" => (atomProfile (n:=6) 0)
local notation "e" => (atomProfile (n:=6) 5)
local notation "B" => pairD modelD
def L : Tree 6 := join (join (leaf c) (leaf g)) (leaf d)
def R : Tree 6 := join (join (leaf d) (leaf g)) (leaf c)
def A (i : P 6) := i = c ∨ i = d ∨ i = g

theorem inputs :
    Good modelD A L ∧ Good modelD A R ∧ val L = alg_l ∧ val R = alg_h ∧
    alg_l = alg_h ∧ ¬ Row modelD c d ∧ read_firstC = [0,1] := by
  refine ⟨⟨⟨.inl rfl,.inr (.inr rfl),by decide⟩,.inr (.inl rfl),by decide⟩,
    ⟨⟨.inr (.inl rfl),.inr (.inr rfl),by decide⟩,.inl rfl,by decide⟩,
    ?_,?_,?_,fun h => (show B e c ≠ B e d by decide) (h e),by decide⟩ <;>
    funext i <;> revert i <;> decide

theorem chosen (w : List (P 6)) :
    ((Block L w ∧ Positive modelD x w) ↔ w = [d,c,g]) ∧
    ((Block R w ∧ Positive modelD x w) ↔ w = [c,d,g]) := by
  have u : Block L [d,c,g] := ⟨[c,g],[d],⟨[c],[g],rfl,rfl,.inl rfl⟩,rfl,.inr rfl⟩
  have v : Block R [c,d,g] := ⟨[d,g],[c],⟨[d],[g],rfl,rfl,.inl rfl⟩,rfl,.inr rfl⟩
  have j : Positive modelD x [d,c,g] := ⟨by decide,by decide,by decide,trivial⟩
  have k : Positive modelD x [c,d,g] := ⟨by decide,by decide,by decide,trivial⟩
  exact ⟨⟨fun h => Availability.unique modelD modelD_valid.1 inputs.1 h.1 h.2 u j,
    fun eq => eq.symm ▸ And.intro u j⟩,
    ⟨fun h => Availability.unique modelD modelD_valid.1 inputs.2.1 h.1 h.2 v k,
    fun eq => eq.symm ▸ And.intro v k⟩⟩
end
section
open Cert_Islands
theorem islands : read_mixedBit = [1,0] ∧ read_separateBit = [0,0] ∧
    read_old = [0,0] ∧ alg_q = otherProfile (atomProfile 1) (atomProfile 3) :=
  ⟨by decide,by decide,by decide,rfl⟩
end
end CasesAccess
#print axioms CasesAccess.same_table
#print axioms CasesAccess.constructed
#print axioms CasesAccess.fixed_program
#print axioms CasesAccess.ancestor
#print axioms CasesAccess.inputs
#print axioms CasesAccess.chosen
#print axioms CasesAccess.islands
