import Name
import FirstUse
import Names
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Fixation
open WhatIsCounted Bridge Participation

namespace LinksUse
open Cert_FirstUse
abbrev a : P 4 := atomProfile 0
abbrev b : P 4 := atomProfile 1
abbrev c : P 4 := atomProfile 2
abbrev d : P 4 := atomProfile 3
abbrev q := alg_q
local notation "B" => pairD modelD
local notation "F" => produceProfile modelD
local notation "Z" => (fun _ : Fin 4 => false)
local infixl:65 " +ₒ " => otherProfile

def H (m : P 4) := m = alg_cd ∨ m = alg_bc

theorem native :
    B a b = true ∧ q = a +ₒ b ∧ B q c = true ∧ B q d = true ∧
    B a c = true ∧ B b c = false ∧ B a d = true ∧ B b d = false ∧
    B b alg_ac = true ∧ B b alg_ad = true ∧ alg_yc = alg_rc ∧ alg_yd = alg_rd ∧
    B q alg_ac = false ∧ B q alg_ad = false ∧
    read_usedQ = [1,1,0,0,0,0,1,1] ∧ read_oneOfTwo = [1,1,0,0,0,0,0,0] := by
  exact ⟨by decide,by funext j;revert j;decide,by decide,by decide,by decide,by decide,
    by decide,by decide,by decide,by decide,by funext j;revert j;decide,by funext j;revert j;decide,
    by decide,by decide,by decide,by decide⟩

def vec (r s t u : Bool) : P 4 := fun j =>
  if j.val = 0 then r else if j.val = 1 then s else if j.val = 2 then t else u

theorem quiet : SelfView.Only modelD q H := by
  intro z
  constructor
  · intro h
    have all : ∀ r s t u, let k := vec r s t u
      B q k = false → B alg_cd k = false → B alg_bc k = false →
      (∀ j, k j = false) ∨ (∀ j, k j = q j) := by decide
    have e : vec (z 0) (z 1) (z 2) (z 3) = z := by
      funext j
      match j with
      | ⟨0,_⟩ | ⟨1,_⟩ | ⟨2,_⟩ | ⟨3,_⟩ => rfl
    have w := all (z 0) (z 1) (z 2) (z 3)
    rw [e] at w
    rcases w h.1 (h.2 _ (.inl rfl)) (h.2 _ (.inr rfl)) with f|f
    · have l : z = Z := funext f
      exact .inl (fun _ => by rw [l])
    · have l : z = q := funext f
      exact .inr (fun _ => by rw [l])
  · rintro (s|s)
    · exact ⟨by rw [s,zero_read],fun _ _ => by rw [s,zero_read]⟩
    · refine ⟨by rw [s];decide,?_⟩
      rintro m (rfl|rfl) <;> rw [s] <;> decide

theorem localPair : SelfView.Identity modelD q H c ∧ Local modelD q H c alg_yc ∧
    ¬ Local modelD q H c alg_ac ∧ ¬ Row modelD alg_yc c := by
  have eq : c +ₒ q = alg_yc := by funext j;revert j;decide
  have f := (SelfView.sharp modelD modelD_valid.1 modelD_valid.2 q H (a:=c)
    (by decide)).mpr quiet
  rw [eq] at f
  exact ⟨f.1,f.2,fun v => (by decide : B q c ≠ B q alg_ac) (v _ _ _ _ .first .second),
    fun r => (by decide : B a alg_yc ≠ B a c) (r a)⟩

theorem forceActor (m x : P 4) (v : Local modelD q H c x) :
    (B m x = true ∧ Local modelD q H c (F m x)) ↔ Row modelD m q := by
  have e : c +ₒ alg_yc = q := by funext j;revert j;decide
  rw [replacement modelD modelD_valid.1 modelD_valid.2 (by decide : B q c = true)
    localPair.1 localPair.2.1 localPair.2.2.2 v,e]

-- No pair of old seed names alone can return either target in a single act.
-- At least one of the four original readings distinguishes each case.
theorem oneStep : ∀ i j : Fin 4, let r := F (atomProfile i) (atomProfile j)
    (∃ m : Fin 4, B (atomProfile m) r ≠ B (atomProfile m) alg_yc) ∧
    (∃ m : Fin 4, B (atomProfile m) r ≠ B (atomProfile m) alg_yd) := by decide
end LinksUse
namespace LinksNames
open Cert_Names
def seed (j : Nat) := atomProfile (⟨j%2,Nat.mod_lt _ (by decide)⟩ : Fin 2)
abbrev u := Item.start 0
abbrev v := Item.start 1
abbrev j := Item.made u v
abbrev k := Item.made v u
def start (i : Nat) := i < 2
abbrev act := positive modelD seed
abbrev val := meaning modelD seed
theorem aliasing :
    j ≠ k ∧ val j = alg_q ∧ val k = alg_r ∧ alg_q = alg_r ∧
    Allowed start act [(u,v)] ∧ Allowed start act [(u,v),(v,u)] ∧
    ¬ Past.SameFuture start act [(u,v)] [(u,v),(v,u)] := by
  have r : ready start act [] (u,v) :=
    ⟨Nat.zero_lt_succ _,Nat.lt_succ_self _,by unfold act positive;decide⟩
  have h : Allowed start act [(u,v)] := (runs_cons _ _ _).mpr ⟨r,Past.nilRuns _⟩
  have f : ready start act [(u,v)] (v,u) :=
    ⟨Nat.lt_succ_self _,Nat.zero_lt_succ _,by unfold act positive;decide⟩
  have w : Allowed start act [(u,v),(v,u)] := (Past.next_iff h (v,u)).mpr f
  refine ⟨by decide,rfl,rfl,by funext i;revert i;decide,h,w,?_⟩
  intro e
  have m := ((Bridge.future modelD modelD_valid.1 modelD_valid.2 seed h w).mp e (v,u)).mpr
    (by simp)
  exact (by decide : (v,u) ≠ (u,v)) (List.mem_singleton.mp m)

theorem noUse (d : Nat) : let w := (v,u)::nest k u d
    Runs start act [(u,v)] w ∧ NoUse j w ∧ ∃ i, present start ([(u,v)] ++ w) i ∧ d ≤ depth i :=
  Participation.reverse modelD modelD_valid.1 modelD_valid.2 seed (u:=u) (v:=v) (S:=start) (h:=[(u,v)])
    (by decide) (Nat.zero_lt_succ _) (Nat.lt_succ_self _) d
end LinksNames
#print axioms LinksUse.native
#print axioms LinksUse.quiet
#print axioms LinksUse.localPair
#print axioms LinksUse.forceActor
#print axioms LinksUse.oneStep
#print axioms LinksNames.aliasing
#print axioms LinksNames.noUse
