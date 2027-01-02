import Ring
namespace Future.Example
open Separate (Law)
open Obelisk.Readings.MixedWrites.Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
abbrev Site := Fin 6
def side (i : Site) := decide (i.val < 3)
def node0 : Site := 0
def node1 : Site := 1
def helper : Site := 2
def far : Site := 3
def plan : Plan side where
  src i := if i = node0 then some (node1,far)
           else if i = node1 then some (node0,far) else none
  legal := by
    intro d i j h
    split at h
    · rename_i e;subst d;cases h;unfold Opp;decide
    · split at h
      · rename_i e;subst d;cases h;unfold Opp;decide
      · contradiction

def seed (h : Site → V) (v : V) : Board Site := fun i =>
  (if i = node0 then 2 else if i = node1 then 3 else if i = helper then v else 1,h i)
def post (k : Law) (h : Site → V) (v : V) := snap k plan (seed h v)
theorem room : Room side := by unfold Room;decide
theorem small : Small Site := by
  exact ⟨[0,1,2,3,4,5],by decide⟩
theorem applied (k : Law) (h : Site → V) (v : V) :
    Batch k side (seed h v) (post k h v) := by
  intro d
  by_cases a : d = node0
  · subst d;exact .inr ⟨node1,far,by unfold Opp;decide,by decide,by decide,
      (by decide : F 3 1 ≠ 0),rfl⟩
  by_cases b : d = node1
  · subst d;exact .inr ⟨node0,far,by unfold Opp;decide,by decide,by decide,
      (by decide : F 2 1 ≠ 0),rfl⟩
  · exact .inl (by simp [post,snap,plan,a,b])

theorem after (k : Law) (h : Site → V) (v : V) (i : Site) :
    (post k h v i).1 = if i = helper then v else if side i then 0 else 1 := by
  by_cases a : i = node0
  · subst i
    change (k.add (2,h node0) (F 3 1)).1 = _
    rw [k.showAdd, ite_eq_right (by decide : node0 ≠ helper), ite_eq_left (by decide : side node0 = true)]; exact (by decide : xor 2 (F 3 1) = 0)
  by_cases b : i = node1
  · subst i
    change (k.add (3,h node1) (F 2 1)).1 = _
    rw [k.showAdd, ite_eq_right (by decide : node1 ≠ helper), ite_eq_left (by decide : side node1 = true)]; exact (by decide : xor 3 (F 2 1) = 0)
  simp only [post,snap,plan,a,b,ite_false,seed]
  exact (by decide : ∀ i : Site, i ≠ node0 → i ≠ node1 →
    ∀ a : V, (if i = helper then a else (1:V)) =
      (if i = helper then a else if side i then 0 else 1)) i a b v

theorem bothLive (k : Law) (h : Site → V) (v : V) (hv : v ≠ 0) :
    Live side (post k h v) := by
  refine ⟨helper,far,by unfold Opp;decide,?_,?_⟩
  · rw [after]; exact hv
  · rw [after]; exact (by decide : (1:V) ≠ 0)

theorem spare (k : Law) (h : Site → V) (v : V) :
    Walk k side (post k h v) (seed h v) ↔ v ≠ 0 ∧ v ≠ 1 := by
  have hl : Live side (seed h v) :=
    ⟨node0,far,by unfold Opp;decide,(by decide : (2:V) ≠ 0),(by decide : (1:V) ≠ 0)⟩
  rw [singleBatch small room hl (applied k h v)]
  constructor
  · intro can
    have n : ¬Mono (post k h v) 1 := by
      intro q
      have z := can.2 _ q node0
      exact (by decide : ¬ ((2:V) = 0 ∨ (2:V) = 1)) z
    have c : ¬ (v = 0 ∨ v = 1) := by
      intro e
      apply n
      intro i
      rw [after]; split
      · exact e
      · split <;> simp
    exact not_or.mp c
  · rintro ⟨nz,na⟩
    refine ⟨bothLive k h v nz,?_⟩
    intro a m
    have j := m far
    have l := m helper
    rw [after] at j l
    have va : v = a := Or.resolve_left (show v = 0 ∨ v = a from l) nz
    have eq : (1:V) = a := Or.resolve_left (show (1:V) = 0 ∨ (1:V) = a from j) (by decide)
    exact (na (va.trans eq.symm)).elim

-- Two identical occupancy readings, opposite return verdicts.
def choiceV (b : Bool) : V := if b then 2 else 1
def mask (k : Law) (h : Site → V) (b : Bool) (i : Site) :=
  (post k h (choiceV b) i).1 != 0
def test (k : Law) (h : Site → V) (b : Bool) :=
  (post k h (choiceV b) helper).1 != (post k h (choiceV b) far).1
def can (k : Law) (h : Site → V) (b : Bool) :=
  Walk k side (post k h (choiceV b)) (seed h (choiceV b))
theorem bit (k : Law) (h : Site → V) :
    ¬ Reads (mask k h) (can k h) ∧
    Reads (fun b => (mask k h b,test k h b)) (can k h) ∧
    ∀ (Z : Type) (g : Bool → Z), Reads (fun b => (mask k h b,g b)) (can k h) →
      g true ≠ g false := by
  have eq : mask k h true = mask k h false := by
    funext i
    unfold mask
    rw [after,after]
    split <;> rfl
  have diff : can k h true ≠ can k h false := by
    intro z
    have a : can k h true := (spare k h _).mpr (by decide)
    rw [z] at a
    exact (spare k h _).mp a |>.2 rfl
  have value (b : Bool) : test k h b = b := by
    unfold test
    rw [after,after]
    cases b <;> rfl
  refine ⟨fun r => diff ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r true false eq),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j e
    have same : test k h i = test k h j := congrArg Prod.snd e
    rw [value,value] at same
    exact congrArg (can k h) same
  · intro Z g r e
    exact diff ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r true false (Prod.ext eq e))

def nextSite (i : Site) : Site := if i = 0 then 1 else if i = 1 then 2 else 0
def triangle : Ring side where
  far := far
  other := by decide
  near := by decide
  next := nextSite
  moves := by decide
  stays := by decide
  reaches := by
    have h : ∀ i j : Site, side i = true → side j = true →
        ∃ n : Fin 3, iterateStep nextSite n.val i = j := by decide
    intro i j hi hj
    obtain ⟨n,e⟩ := h i j hi hj
    exact ⟨n.val,e⟩

theorem three (k : Law) (h : Site → V) :
    (∀ take : Site → Bool, (∃ i, side i = true ∧ take i = false) →
      ∃ w, ∀ s, exec k (triangle.wires take) w (snap k (triangle.wires take) s) = s) ∧
    ¬ Walk k side (snap k (triangle.wires (fun _ => true)) (Ring.colours side h))
      (Ring.colours side h) :=
  ⟨fun take miss => uniform k small (triangle.cut take miss),
   (triangle.obstruction k h).2.2⟩

-- Two physically returnable preparations with an identical complete endpoint.
def hue (b : Bool) (i : Site) : V :=
  if i = node0 then (if b then 2 else 3)
  else if i = node1 then (if b then 3 else 2)
  else if i = helper then 2 else 1
def origin (k : Law) (b : Bool) := pre k plan (hue b)
def result (k : Law) (b : Bool) := snap k plan (origin k b)
theorem coincidence (k : Law) (b : Bool) (i : Site) :
    result k b i = (if i = helper then 2 else if side i then 0 else 1,0) := by
  unfold result origin
  rw [endpoint]
  have e := (by decide : ∀ b i, (match plan.src i with
    | none => hue b i
    | some (l,r) => xor (hue b i) (F (hue b l) (hue b r)), (0:V)) =
      (if i = helper then (2:V) else if side i then 0 else 1,0)) b i
  cases h : plan.src i with
  | none => rw [h] at e;exact e
  | some z => obtain ⟨l,r⟩ := z;rw [h] at e;exact e

theorem bothReturn (k : Law) (b : Bool) :
    Walk k side (result k b) (origin k b) := by
  have l : Live side (origin k b) := by
    refine ⟨helper,far,by unfold Opp; decide,?_,?_⟩ <;>
      rw [origin,visible] <;> cases b <;> decide
  have a : Batch k side (origin k b) (result k b) := by
    intro d
    unfold result snap
    cases e : plan.src d with
    | none => exact .inl rfl
    | some z =>
      obtain ⟨i,j⟩ := z
      obtain ⟨o,u,v⟩ := plan.legal _ _ _ e
      refine .inr ⟨i,j,o,u,v,?_,rfl⟩
      simp only [cmd,origin,visible]
      exact (by decide : ∀ b i j, F (hue b i) (hue b j) ≠ 0) b i j
  apply (singleBatch small room l a).mpr
  refine ⟨⟨helper,far,by unfold Opp;decide,?_,?_⟩,?_⟩
  · rw [coincidence];decide
  · rw [coincidence];decide
  · intro v m
    have x := m helper
    have y := m far
    rw [coincidence] at x y
    exact ((by decide : ∀ v : V, (2 = (0:V) ∨ 2 = v) → (1 = (0:V) ∨ 1 = v) → False) v x y).elim

theorem lostOrder (k : Law) :
    ¬ Reads (result k) (origin k) ∧
    Reads (fun b => (result k b,b)) (origin k) ∧
    ∀ (Z : Type) (g : Bool → Z), Reads (fun b => (result k b,g b)) (origin k) →
      g true ≠ g false := by
  have eq : result k true = result k false := by funext i;rw [coincidence,coincidence]
  have diff : origin k true ≠ origin k false := by
    intro e
    have h := congrArg Prod.fst (congrFun e node0)
    rw [origin,origin,visible,visible] at h
    exact (by decide : (2:V) ≠ 3) h
  refine ⟨fun r => diff ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r true false eq),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j e
    exact congrArg (origin k) (congrArg Prod.snd e)
  · intro Z g r e
    exact diff ((Obelisk.recovery_iff_constant_on_fibres _ _).mp r true false (Prod.ext eq e))
