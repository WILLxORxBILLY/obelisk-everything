import Channels
import Crossings
open Cert_Star SingleStar ObeliskUnified ObeliskDictionary ObeliskBridge Preservation
namespace Cross

-- These are indices into the eight remote profiles of Star. No extra turns.
abbrev Key := Fin 4
abbrev Act := Bool × Key
def odd (i : Key) : V := [leaf 0,leaf 1,leaf 2,alg_xyz].getD i.val alg_o
def even (m : Key) : V := [alg_o,alg_xy,alg_xz,alg_yz].getD m.val alg_o
def arg : Act → V
| (true,i) => odd i
| (false,m) => even m
def p (i : Key) := pairD modelD (odd i)

theorem menu (v : V) : Remote v ↔ ∃ i : Act, arg i = v := by
  rw [Bank.remote_iff]
  constructor
  · intro e
    have table : ∀ b c d : Bool, ∃ f : Bool, ∃ i : Key, ∀ j : Fin 4,
        arg (f,i) j = [false,b,c,d].getD j.val false := by decide
    obtain ⟨f,i,h⟩ := table (v 1) (v 2) (v 3)
    refine ⟨(f,i),?_⟩
    funext j
    rw [h]
    rcases (by decide : ∀ j : Fin 4, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3) j with k|k|k|k <;>
      rw [k] <;> first | exact e.symm | rfl
  · rintro ⟨⟨f,i⟩,rfl⟩
    exact (by decide : ∀ b : Bool, ∀ j : Key, arg (b,j) 0 = false) f i

-- pull a future question through an even turn. Row m acts on the labels x,y,z,h.
def perm (m i : Key) : Key :=
  ([[0,1,2,3],[1,0,2,3],[2,1,0,3],[0,2,1,3]].getD m.val []).getD i.val 0

theorem table :
    (∀ i, put (odd i) = true) ∧ (∀ i, put (even i) = false) ∧
    (∀ m i j, turnProfile modelD (even m) (odd i) j = odd (perm m i) j) := by decide

theorem relabel (m i : Key) (v : V) :
    p i (turnProfile modelD (even m) v) = p (perm m i) v := by
  have e : turnProfile modelD (even m) (odd i) = odd (perm m i) := funext (table.2.2 m i)
  exact (pull_read modelD modelD_valid.1 (odd i) v [even m]).trans
    (congrArg (fun u => pairD modelD u v) e)

def record : List Act → V → List Bool
  | [], v => [put v]
  | t::w, v => put v :: record w (turnProfile modelD (arg t) v)

-- Analysis of a supplied finite word, independent of any initial state.
def keys : List Act → List Key
  | [] => []
  | (true,i)::w => i :: keys w
  | (false,m)::w => (keys w).map (perm m)

theorem same (w : List Act) (u v : V) :
    record w u = record w v ↔ put u = put v ∧ ∀ i ∈ keys w, p i u = p i v := by
  induction w generalizing u v with
  | nil => simp [record,keys]
  | cons t w ih =>
    rcases t with ⟨b,j⟩
    cases b with
    | false =>
      have keep (z : V) : put (turnProfile modelD (even j) z) = put z := by
        unfold put
        rw [shift,show pairD modelD a (even j) = false from table.2.1 j]
        simp
      simp only [record,arg,List.cons.injEq,ih,keep,relabel,keys,List.forall_mem_map,and_self_left]
    | true =>
      have front (z : V) : put (turnProfile modelD (odd j) z) = xor (put z) (p j z) := by
        unfold put p
        rw [shift,show pairD modelD a (odd j) = true from table.1 j,Bool.and_true]
      simp only [record,arg,List.cons.injEq,ih,front,keys,List.forall_mem_cons]
      by_cases e : put u = put v
      · simp only [e,Bool.xor_right_inj, true_and]
        by_cases r : p j u = p j v
        · unfold p at *
          simp only [shift,r,Bool.xor_left_inj]
        · simp only [r,false_and]
      · simp only [e,false_and]

def sufficient (w : List Act) : Prop :=
  (0 ∈ keys w ∧ 1 ∈ keys w) ∨ (2 ∈ keys w ∧ 3 ∈ keys w)

theorem target (v : V) :
    wanted v = xor (p 0 v) (p 1 v) ∧ wanted v = xor (p 2 v) (p 3 v) := by
  have e : otherProfile (odd 2) (odd 3) = alg_xy :=
    funext (by decide : ∀ i, otherProfile (odd 2) (odd 3) i = alg_xy i)
  constructor
  · exact Routing.add modelD (leaf 0) (leaf 1) v
  · unfold wanted p
    rw [← e,Routing.add]

-- Each unused pair of labels, one from {x,y} and one from {z,h},
-- admits a change to the origin which reverses the answer on the same tape.
def mask (i j : Key) : V :=
  if i = 0 then (if j = 2 then alg_xz else alg_ayz)
  else (if j = 2 then alg_yz else alg_axz)
theorem masks : ∀ i j : Key, (i = 0 ∨ i = 1) → (j = 2 ∨ j = 3) →
    put (mask i j) = false ∧ wanted (mask i j) = true ∧
    ∀ k : Key, k ≠ i → k ≠ j → p k (mask i j) = false := by decide

theorem missing (w : List Act) (fail : ¬ sufficient w) (v : V) :
    ∃ u, record w u = record w v ∧ wanted u ≠ wanted v := by
  obtain ⟨i,hi,mi⟩ : ∃ i : Key, (i = 0 ∨ i = 1) ∧ i ∉ keys w := by
    by_cases e : 0 ∈ keys w
    · exact ⟨1,.inr rfl,fun k => fail (.inl ⟨e,k⟩)⟩
    · exact ⟨0,.inl rfl,e⟩
  obtain ⟨j,hj,mj⟩ : ∃ j : Key, (j = 2 ∨ j = 3) ∧ j ∉ keys w := by
    by_cases e : 2 ∈ keys w
    · exact ⟨3,.inr rfl,fun k => fail (.inr ⟨e,k⟩)⟩
    · exact ⟨2,.inl rfl,e⟩
  obtain ⟨hu,hq,hs⟩ := masks i j hi hj
  refine ⟨otherProfile v (mask i j),(same _ _ _).mpr ⟨?_,?_⟩,?_⟩
  · unfold put at *
    rw [Routing.addR,hu,Bool.xor_false]
  · intro k hk
    have h := hs k (fun e => mi (e ▸ hk)) (fun e => mj (e ▸ hk))
    unfold p at *
    rw [Routing.addR,h,Bool.xor_false]
  · unfold wanted at *
    rw [Routing.addR,hq]
    cases pairD modelD alg_xy v <;> decide

theorem exact (w : List Act) : Covers (record w) wanted ↔ sufficient w := by
  constructor
  · intro good
    apply Classical.byContradiction
    intro fail
    obtain ⟨u,e,d⟩ := missing w fail alg_o
    exact d (good _ _ e)
  · intro rule u v eq
    have hit := ((same w u v).mp eq).2
    rcases rule with ⟨x,y⟩|⟨z,h⟩
    · rw [(target u).1,(target v).1,hit 0 x,hit 1 y]
    · rw [(target u).2,(target v).2,hit 2 z,hit 3 h]

-- A route may depend on earlier readings. Locality also applies to stopping.
theorem adaptive (route : V → List Act)
    (locality : ∀ v u, record (route v) u = record (route v) v → route u = route v) :
    Covers (fun v => (route v,record (route v) v)) wanted ↔ ∀ v, sufficient (route v) := by
  constructor
  · intro ok v
    apply Classical.byContradiction
    intro fail
    obtain ⟨u,e,d⟩ := missing _ fail v
    exact d (ok u v (by simp only [locality v u e,e]))
  · intro h u v e
    obtain ⟨hr,ht⟩ := Prod.mk.inj e
    rw [hr] at ht
    exact (Cross.exact _).mpr (h v) _ _ ht

instance (w : List Act) : Decidable (sufficient w) := by unfold sufficient; infer_instance
theorem shortest :
    ¬ sufficient [] ∧ (∀ b i, ¬ sufficient [(b,i)]) ∧
    ∀ b i c j, sufficient [(b,i),(c,j)] ↔
      b = true ∧ c = true ∧
      ((i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 0) ∨ (i = 2 ∧ j = 3) ∨ (i = 3 ∧ j = 2)) := by
  decide

-- Match the checked native examples to the same turn and original 16 profiles.
theorem samples :
    Bank.col [] = Cert_Crossings.read_initial ∧ Cert_Star.case_start.map (fun v => (wanted v).toNat) = Cert_Crossings.read_need ∧
    Bank.col [leaf 0] = Cert_Crossings.read_ux ∧ Bank.col [leaf 0,leaf 1] = Cert_Crossings.read_uxy ∧
    Bank.col [leaf 2] = Cert_Crossings.read_uz ∧ Bank.col [odd 3] = Cert_Crossings.read_uh ∧
    Bank.col [leaf 2,odd 3] = Cert_Crossings.read_uzh ∧ Bank.col [odd 3,leaf 2] = Cert_Crossings.read_uhz ∧
    Bank.col [leaf 0,leaf 0] = Cert_Crossings.read_uxx ∧ Bank.col [leaf 0,even 1] = Cert_Crossings.read_uxe ∧
    Bank.col [leaf 0,even 1,leaf 0] = Cert_Crossings.read_uxex ∧
    Cert_Crossings.read_p = [0,0] ∧ Cert_Crossings.read_px = [1,1] ∧ Cert_Crossings.read_pxy = [1,0] ∧ Cert_Crossings.read_pairNeed = [0,1] := by decide

#print axioms menu
#print axioms table
#print axioms relabel
#print axioms same
#print axioms target
#print axioms masks
#print axioms missing
#print axioms Cross.exact
#print axioms adaptive
#print axioms shortest
#print axioms samples
end Cross
