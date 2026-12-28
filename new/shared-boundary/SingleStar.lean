import Recall
import Star
open Cert_Star ObeliskUnified ObeliskDictionary ObeliskBridge Preservation Routing
namespace SingleStar
abbrev V := P 4
abbrev Leaf := Fin 3
def a : V := atomProfile 0
def leaf (i : Leaf) : V := atomProfile i.succ
def put := pairD modelD a
def wanted := pairD modelD alg_xy
def side (i : Leaf) (v : V) := xor (put v) (pairD modelD (leaf i) v)
def step (i : Leaf) := turnProfile modelD (leaf i)
def tape : List Leaf → V → List Bool
  | [], v => [put v]
  | i::w, v => put v :: tape w (step i v)

theorem shape :
    (∀ i, pairD modelD a (leaf i) = true) ∧
    (∀ i j, pairD modelD (leaf i) (leaf j) = decide (i ≠ j)) ∧
    pairD modelD a alg_xy = false ∧ put alg_o = false ∧ put alg_xyz = true ∧
    wanted alg_o = false ∧ wanted alg_xyz = false ∧ wanted (leaf 0) = true := by decide

theorem new_bit (i : Leaf) (v : V) : put (step i v) = side i v := by
  unfold put side step
  rw [shift,shape.1]; simp [put]

theorem swap_back (i : Leaf) (v : V) : side i (step i v) = put v := by
  unfold side
  rw [new_bit]
  unfold side step
  rw [shift,shape.2.1,decide_eq_false (by simp : ¬ (i ≠ i))]
  cases put v <;> cases pairD modelD (leaf i) v <;> rfl

theorem untouched {i j : Leaf} (h : i ≠ j) (v : V) : side i (step j v) = side i v := by
  unfold side
  rw [new_bit]
  unfold side step
  rw [shift,shape.2.1,decide_eq_true h]
  cases put v <;> cases pairD modelD (leaf i) v <;> cases pairD modelD (leaf j) v <;> rfl

theorem ask (v : V) : wanted v = xor (side 0 v) (side 1 v) := by
  change pairD modelD (otherProfile (leaf 0) (leaf 1)) v = _
  rw [Routing.add]
  unfold side
  cases put v <;> cases pairD modelD (leaf 0) v <;> cases pairD modelD (leaf 1) v <;> rfl

theorem head (w : List Leaf) (u v : V) (eq : tape w u = tape w v) : put u = put v := by
  cases w <;> exact (List.cons.inj eq).1

theorem visited (w : List Leaf) (i : Leaf) (h : i ∈ w) : Covers (tape w) (side i) := by
  induction w with
  | nil => contradiction
  | cons j w ih =>
    intro u v eq
    have e := (List.cons.inj eq).2
    by_cases k : i = j
    · subst j
      exact (new_bit i u).symm.trans ((head w _ _ e).trans (new_bit i v))
    · have m : i ∈ w := (List.mem_cons.mp h).resolve_left k
      exact (untouched k u).symm.trans ((ih m _ _ e).trans (untouched k v))

-- A fixed difference invisible at the public bit and at all the actuators
-- used along a path stays invisible to the whole sequence.
theorem invisible (w : List Leaf) (h v : V) (hp : put h = false)
    (silent : ∀ i ∈ w, pairD modelD (leaf i) h = false) :
    tape w (otherProfile v h) = tape w v := by
  induction w generalizing v with
  | nil =>
    unfold put at hp
    simp [tape,put,addR,hp]
  | cons i w ih =>
    have k := silent i (by simp)
    have move : step i (otherProfile v h) = otherProfile (step i v) h := by
      unfold step turnProfile
      rw [addR,k,Bool.xor_false]
      split
      · funext j
        unfold otherProfile
        cases v j <;> cases h j <;> cases leaf i j <;> rfl
      · rfl
    have front : put (otherProfile v h) = put v := by unfold put at *; rw [addR,hp,Bool.xor_false]
    rw [tape,tape,move,front,ih _ (fun j e => silent j (List.mem_cons_of_mem i e))]

def twinMask (i : Leaf) : V := if i = 0 then alg_ayz else alg_axz
theorem maskFacts : ∀ i : Leaf, i = 0 ∨ i = 1 →
    put (twinMask i) = false ∧ wanted (twinMask i) = true ∧
    ∀ j, j ≠ i → pairD modelD (leaf j) (twinMask i) = false := by decide

theorem missing (w : List Leaf) (i : Leaf) (xy : i = 0 ∨ i = 1) (miss : i ∉ w) (v : V) :
    ∃ u, tape w u = tape w v ∧ wanted u ≠ wanted v := by
  obtain ⟨hp,hq,hs⟩ := maskFacts i xy
  refine ⟨otherProfile v (twinMask i),invisible _ _ _ hp
    (fun j e => hs j (fun k => miss (k ▸ e))),?_⟩
  unfold wanted at *
  rw [addR,hq]
  cases pairD modelD alg_xy v <;> decide

theorem exact (w : List Leaf) : Covers (tape w) wanted ↔ 0 ∈ w ∧ 1 ∈ w := by
  constructor
  · intro h
    constructor
    · apply Classical.byContradiction
      intro bad
      obtain ⟨u,e,k⟩ := missing w 0 (.inl rfl) bad alg_o
      exact k (h _ _ e)
    · apply Classical.byContradiction
      intro bad
      obtain ⟨u,e,k⟩ := missing w 1 (.inr rfl) bad alg_o
      exact k (h _ _ e)
  · rintro ⟨x,y⟩ u v e
    rw [ask u,ask v,visited w 0 x u v e,visited w 1 y u v e]

-- Even when different paths are possible, the actual record must separate
-- each origin from all its twins along the path it takes. A deterministic
-- choice and stopping test on the readings alone has this property.
theorem every_success (route : V → List Leaf)
    (locality : ∀ v u, tape (route v) u = tape (route v) v → route u = route v)
    (ok : Covers (fun v => (route v,tape (route v) v)) wanted) (v : V) :
    0 ∈ route v ∧ 1 ∈ route v := by
  have visit (i : Leaf) (xy : i = 0 ∨ i = 1) : i ∈ route v := by
    apply Classical.byContradiction
    intro no
    obtain ⟨u,e,k⟩ := missing _ _ xy no v
    have r := locality v u e
    exact k (ok u v (by simp only [r,e]))
  exact ⟨visit _ (.inl rfl),visit _ (.inr rfl)⟩

-- The isolated alternatives at 0000 and 0111 are fixed under EVERY
-- product of remote turns, including those by fused remote profiles.
def Remote (s : V) := pairD modelD s alg_xyz = false
theorem remote_leaves : ∀ i, Remote (leaf i) := by
  unfold Remote
  decide
theorem remote_fusion (s t : V) (hs : Remote s) (ht : Remote t) :
    Remote (otherProfile s t) := by
  unfold Remote at *
  rw [Routing.add,hs,ht]; rfl

theorem fixed (u : V) (w : List V) (h : ∀ s ∈ w, pairD modelD s u = false) :
    run modelD u w = u := by
  induction w with
  | nil => rfl
  | cons s w ih =>
    rw [run]
    have k : turnProfile modelD s u = u := by simp [turnProfile,h s (by simp)]
    rw [k,ih (fun t e => h t (List.mem_cons_of_mem s e))]

theorem final_only (route : V → List V) (h : ∀ v, ∀ s ∈ route v, Remote s) :
    ¬ Covers (fun v => put (run modelD v (route v))) wanted := by
  have e0 : run modelD alg_o (route alg_o) = alg_o :=
    fixed _ _ (fun s _ => zero_read modelD s)
  have e1 := fixed alg_xyz (route alg_xyz) (h alg_xyz)
  have yes : wanted (leaf 0) = true := by decide
  have no : wanted alg_xyz = false := by decide
  have low : put alg_o = false := by decide
  have high : put alg_xyz = true := by decide
  intro ok
  have contradictionAt := (Preservation.one_bit _ _ ⟨leaf 0,yes⟩
    ⟨alg_o,by rw [e0,low],by decide⟩).mp ok alg_xyz
  simp only [e1,high,no] at contradictionAt
  contradiction

theorem intrinsic_blind (f : Bool → V) :
    ¬ Covers (Recall.stream modelD a f) wanted := by
  have d : ¬ ∀ v, put v = wanted v :=
    fun eq => absurd (eq alg_xyz) (by decide)
  exact Recall.blind_forever modelD modelD_valid.1 modelD_valid.2 a alg_xy
    ⟨leaf 0,by decide⟩ d (by decide) f

#print axioms shape
#print axioms new_bit
#print axioms swap_back
#print axioms untouched
#print axioms ask
#print axioms head
#print axioms visited
#print axioms invisible
#print axioms maskFacts
#print axioms missing
#print axioms exact
#print axioms every_success
#print axioms remote_leaves
#print axioms remote_fusion
#print axioms fixed
#print axioms final_only
#print axioms intrinsic_blind
end SingleStar
