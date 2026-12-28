import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff

namespace Enforcement
def Rec {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {v // ∃ x, r x = v} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

-- A three-point model. Root is none. The other points are exchanged
-- by the reflection. Both departures follow exactly the same difference law.
abbrev Point := Option Bool
def mirror : Point → Point := Option.map Bool.not
def other (a b : Point) := a ≠ b
theorem noSelector :
    (∀ a b, other a b ↔ other (mirror a) (mirror b)) ∧
    (∀ a, ¬ other a a) ∧ other none (some true) ∧
    ¬ ∃ next : Point → Point, (∀ x, other x (next x)) ∧
          (∀ x, next (mirror x) = mirror (next x)) := by
  refine ⟨?_,fun _ h => h rfl,by unfold other; decide,?_⟩
  · intro a b
    cases a with
    | none => cases b <;> simp [mirror,other]
    | some a => cases b <;> simp [mirror,other]
  · rintro ⟨f,acts,h⟩
    have a := acts none
    have e : f none = mirror (f none) := h none
    unfold other at a
    generalize f none = v at a e
    cases v with
    | none => exact a rfl
    | some b => cases b <;> contradiction

-- Permitting updates by a symmetric relation always permits prompt undo.
theorem reversibleChoice {S : Type} (can : S → S → Prop)
    (rev : ∀ x y, can x y → can y x) (a b c : S)
    (ab : can a b) (bc : can b c) (different : a ≠ c) :
    can b a ∧ can b c ∧ ¬ ∃ u, ∀ x, can b x → x = u := by
  refine ⟨rev a b ab,bc,?_⟩
  rintro ⟨u,h⟩
  exact different ((h a (rev a b ab)).trans (h c bc).symm)

open ObeliskSearch
def test {M : Type} (i j : M) := i = j
theorem exactReset {S M : Type} (menu : S → M → Prop) (a b : S) (reset : a = b) :
    SameFuture test (menu a) (menu b) := by
  have irr : Irredundant (test (M:=M)) := fun i j h => ⟨j,rfl,fun k => h k⟩
  rw [memory_iff irr,reset]
  intro i
  rfl

-- Addresses 0..7 correspond to the BFS order in the X-row component.
abbrev S := Fin 8
abbrev Move := Fin 4
-- 0 QYP, 1 XAB, 2 PAB, 3 QAB. Each undirected edge is stored once.
def links : List (S × Move × S) := [(0,0,1),(1,1,2),(1,2,3),(2,2,4),(3,1,4),(4,3,5),(4,0,6),(5,0,7),(6,3,7)]
def step (u : S) (m : Move) (v : S) :=
  links.contains (u,m,v) || links.contains (v,m,u)
def clean (s : S) := s == 0 || s == 6 || s == 7
def lit (s : S) := 1 ≤ s.val && s.val ≤ 4
def live (s : S) := s == 6 || s == 7
def has (u : S) (m : Move) := (List.finRange 8).any (step u m)
def choice (b : Bool) : Move := if b then 1 else 2
def branch (b : Bool) : S := if b then 2 else 3
set_option maxRecDepth 4096
set_option maxHeartbeats 12000000

theorem fork :
    step 0 0 1 ∧ step 1 0 0 ∧
    (∀ b, step 1 (choice b) (branch b) ∧ step (branch b) (choice (!b)) 4) ∧
    (∀ m v, step 1 m v = true ↔
      (m = 0 ∧ v = 0) ∨ (m = 1 ∧ v = 2) ∨ (m = 2 ∧ v = 3)) := by decide

theorem signal :
    ∀ s, (lit s = has s 1) ∧ (lit s = has s 2) := by decide

theorem forced :
    ∀ s m v, (clean s && step s m v && clean v) = true ↔
      m = 3 ∧ ((s = 6 ∧ v = 7) ∨ (s = 7 ∧ v = 6)) := by decide

inductive Walk : S → List Move → S → Prop
  | nil (s) : Walk s [] s
  | cons {s m v w t} : step s m v = true → Walk v w t → Walk s (m :: w) t

-- Every route to either changed clean output must cross both arms
-- in the sense of using each actor. Repetitions and reversals allowed.
def sideX (s : S) := s == 0 || s == 1 || s == 3
def sideP (s : S) := s == 0 || s == 1 || s == 2
theorem cross {s t : S} {w : List Move} (h : Walk s w t)
    (side : S → Bool) (a : Move)
    (cut : ∀ u m v, step u m v = true → side u ≠ side v → m = a)
    (change : side s ≠ side t) : a ∈ w := by
  induction h with
  | nil => exact False.elim (change rfl)
  | @cons s m v w t first _ ih =>
    by_cases e : side s = side v
    · exact List.mem_cons_of_mem _ (ih (e ▸ change))
    · exact List.mem_cons.mpr (Or.inl (cut s m v first e).symm)
theorem bothActors {w : List Move} {s : S} (h : Walk 0 w s)
    (endpt : clean s = true) (diff : s ≠ 0) : (1 : Move) ∈ w ∧ (2 : Move) ∈ w := by
  have k := (by decide : ∀ i : S, clean i = true → i ≠ 0 →
    sideX 0 ≠ sideX i ∧ sideP 0 ≠ sideP i) s endpt diff
  exact ⟨cross h sideX 1 (by decide) k.1,cross h sideP 2 (by decide) k.2⟩

-- The same exposed table can take either order. A single tag suffices
-- to retain the order through the common join, provided it is supplied.
theorem orderCost {T : Type} (tag : Bool → T) :
    Rec (fun b => ((4 : S),tag b)) choice ↔ tag false ≠ tag true := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by decide : choice false ≠ choice true) (h false true (Prod.ext rfl e))
  · intro h a b e
    have eq := congrArg Prod.snd e
    cases a <;> cases b
    · rfl
    · exact False.elim (h eq)
    · exact False.elim (h eq.symm)
    · rfl

-- Clean observations coincide. QA records whether there is a live exit.
def qa (s : S) := [false,false,false,true,true,true,true,true][s.val]?.getD false
theorem restoredCost :
    ¬ Rec clean live ∧ Rec (fun s => (clean s,qa s)) live := by
  unfold Rec
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  decide
#print axioms noSelector
#print axioms reversibleChoice
#print axioms exactReset
#print axioms fork
#print axioms signal
#print axioms forced
#print axioms cross
#print axioms bothActors
#print axioms orderCost
#print axioms restoredCost
end Enforcement

namespace Enforcement
abbrev Table := List Nat
def boards : List Table :=  [[134, 13, 3851, 134, 1632, 2640, 3120, 265, 3716, 3380, 2900, 1892], [134, 13, 267, 134, 1632, 2640, 3120, 3849, 3716, 3504, 3024, 2016], [130, 13, 258, 130, 1632, 2640, 3120, 3849, 3716, 3504, 3024, 2016], [3974, 13, 267, 3974, 1632, 2640, 3120, 3849, 3725, 3513, 3033, 2025], [3970, 13, 258, 3970, 1632, 2640, 3120, 3849, 3725, 3513, 3033, 2025], [262, 13, 267, 262, 1632, 2640, 3120, 3840, 3725, 3504, 3024, 2016], [3846, 13, 3851, 3846, 1632, 2640, 3120, 256, 3725, 3389, 2909, 1901], [386, 13, 3842, 386, 1632, 2640, 3120, 265, 3725, 3380, 2900, 1892]]
def atState (s : S) : Table := boards[s.val]?.getD []
def row (g : Table) (i : Nat) := g[i]?.getD 0
def bit (i : Nat) : Nat := 2^i
def touch (g : Table) (a b : Nat) := row g a &&& bit b != 0
def actor (m : Move) := [8,1,7,8][m.val]?.getD 0
def recipients (m : Move) := if m == 0 then bit 2 + bit 7 else bit 0 + bit 3
def change (g : Table) (m : Move) : Table :=
  let r := recipients m
  let rest := row g (actor m) ^^^ r
  (List.range 12).map fun i =>
    row g i ^^^ (if bit i &&& r != 0 then rest else if bit i &&& rest != 0 then r else 0)
def realizes (s : S) (m : Move) (t : S) :=
  let g := atState s
  (row g (actor m) &&& recipients m == recipients m) && (change g m == atState t)
def six (g : Table) := (row g 2 &&& 3584 == 3584) && (row g 7 &&& 3584 == 0)
def neighbors (g : Table) (i : Nat) := (List.range 12).filter (touch g i)
def pulse (g : Table) (i : Nat) :=
  ((neighbors g i).filter fun j => (neighbors g j).length == 6).length == 1
set_option maxHeartbeats 20000000
set_option maxRecDepth 8000
theorem concrete :
    (∀ e ∈ links, realizes e.1 e.2.1 e.2.2 = true ∧ realizes e.2.2 e.2.1 e.1 = true) ∧
    (∀ i, row (atState i) 1 = 13 ∧ six (atState i) = clean i ∧
      touch (atState i) 0 8 = qa i ∧ pulse (atState i) 0 = lit i ∧
      pulse (atState i) 3 = lit i ∧ pulse (atState i) 1 = false) := by decide

theorem atReturn (s : S) (restored : clean s = true) (different : s ≠ 0) :
    (∃ v, step s 3 v = true ∧ clean v = true ∧ v ≠ 0) ∧
    (∀ m v, step s m v = true → clean v = true → m = 3 ∧ v ≠ 0) := by
  have cases' : s = 6 ∨ s = 7 :=
    (by decide : ∀ u : S, clean u = true → u ≠ 0 → u = 6 ∨ u = 7) s restored different
  rcases cases' with rfl | rfl <;> decide

-- A fixed-contact certificate must exclude every opposite target.
theorem contactCriterion {T I : Type} (read : T → I → Bool) (goal : T → Bool)
    (take : I → Prop) :
    Rec (fun x (j : Subtype take) => read x j.val) goal ↔
    ∀ x y, goal x ≠ goal y → ∃ j, take j ∧ read x j ≠ read y j := by
  classical
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y diff
    apply Classical.byContradiction
    intro missing
    apply diff
    apply h x y
    funext j
    exact Classical.byContradiction (fun a => missing ⟨j.val,j.property,a⟩)
  · intro h x y eq
    apply Classical.byContradiction
    intro diff
    obtain ⟨j,t,u⟩ := h x y diff
    exact u (congrFun eq ⟨j,t⟩)
#print axioms concrete
#print axioms atReturn
#print axioms contactCriterion
end Enforcement

namespace Enforcement
-- AY, AQ and YR are read from the current table. The offer is
-- intersected with the same underlying X-preserving menu every time.
def ay (i : S) := touch (atState i) 0 2
def aq (i : S) := touch (atState i) 0 8
def yr (i : S) := touch (atState i) 2 9
def allow (i : S) (m : Move) :=
  if m == 0 then aq i != yr i else if m == 1 then ay i
  else if m == 2 then !aq i else yr i
def go (u : S) (m : Move) (v : S) := step u m v && allow u m
def rank (s : S) := [4,3,2,2,1,1,0,0][s.val]?.getD 0
set_option maxHeartbeats 20000000
set_option maxRecDepth 4096
theorem progress :
    (∀ u : S, ∃ m v, go u m v = true) ∧
    (∀ u m v, go u m v = true → rank u = rank v + 1 ∨
     (live u = true ∧ live v = true ∧ m = 3)) ∧
    (∀ u, rank u = 0 ↔ live u = true) ∧
    (∀ b, go 1 (choice b) (branch b) ∧ go (branch b) (choice (!b)) 4) := by decide

inductive Run : S → Nat → S → Prop
  | nil (s) : Run s 0 s
  | cons {s m v n t} : go s m v = true → Run v n t → Run s (n+1) t

theorem countdown {u n v} (h : Run u n v) : rank v = rank u - n := by
  induction h with
  | nil => simp
  | @cons s m w k t e _ ih =>
    have one := progress.2.1 s m w e
    rcases one with lt | ⟨a,b,_⟩
    · omega
    · have x := (progress.2.2.1 s).mpr a
      have y := (progress.2.2.1 w).mpr b
      omega

theorem horizon {n v} (h : Run 0 n v) : live v = true ↔ 4 ≤ n := by
  rw [← progress.2.2.1, countdown h]
  change 4 - n = 0 ↔ 4 ≤ n
  omega

-- The unfiltered graph has no shorter path either.
theorem shortest {u v w} (h : Walk u w v) : rank u ≤ rank v + w.length := by
  induction h with
  | nil => simp
  | @cons s m t l z e _ ih =>
    have b := (by decide : ∀ i a j, step i a j = true → rank i ≤ rank j + 1) s m t e
    simp only [List.length_cons]
    omega
#print axioms progress
#print axioms countdown
#print axioms horizon
#print axioms shortest
end Enforcement

namespace Enforcement
def rawPermit (s : S) (m : Move) : Bool :=
  let x := ay s && !yr s
  let p := !aq s && !yr s
  let z := aq s && yr s
  if m == 1 then x else if m == 2 then p else if m == 3 then z else !(x || p || z)
set_option maxHeartbeats 20000000
set_option maxRecDepth 4096
theorem direct : ∀ s : S, s ≠ 5 → ∀ m : Move,
    (rawPermit s m = true ↔ ∃ t : S, go s m t = true) ∧
    (∀ t : S, go s m t = true → t ≠ 5) := by decide
#print axioms direct
end Enforcement

namespace Enforcement
-- On the actual run the pulse supplies the complement of the third test.
theorem feedback : ∀ s : S, s ≠ 5 →
    pulse (atState s) 0 = !yr s ∧
    (∀ m : Move, rawPermit s m = true ↔
      (m = 1 ∧ lit s = true ∧ ay s = true) ∨
      (m = 2 ∧ lit s = true ∧ aq s = false) ∨
      (m = 3 ∧ lit s = false ∧ aq s = true) ∨
      (m = 0 ∧ ((lit s = false ∧ aq s = false) ∨
                  (lit s = true ∧ ay s = false ∧ aq s = true)))) := by decide

-- Three distinct menus on one pulse fibre. The two additional bits
-- attain the bound for the complete seven-state permission set.
abbrev Reach := {s : S // s ≠ 5}
def reading (u : Reach) := lit u.val
def permits (u : Reach) := rawPermit u.val
theorem feedbackCost :
    (∀ tag : Reach → Bool, ¬ Rec (fun u => (reading u,tag u)) permits) ∧
    Rec (fun u => (reading u,ay u.val,aq u.val)) permits := by
  unfold Rec
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro tag ok
    let a : Reach := ⟨1,by decide⟩
    let b : Reach := ⟨2,by decide⟩
    let c : Reach := ⟨3,by decide⟩
    have ab : tag a ≠ tag b := fun e =>
      (by decide : rawPermit 1 1 ≠ rawPermit 2 1) (congrFun (ok a b (Prod.ext rfl e)) 1)
    have ac : tag a ≠ tag c := fun e =>
      (by decide : rawPermit 1 2 ≠ rawPermit 3 2) (congrFun (ok a c (Prod.ext rfl e)) 2)
    have bc : tag b ≠ tag c := fun e =>
      (by decide : rawPermit 2 1 ≠ rawPermit 3 1) (congrFun (ok b c (Prod.ext rfl e)) 1)
    revert ab ac bc
    generalize tag a = x
    generalize tag b = y
    generalize tag c = z
    cases x <;> cases y <;> cases z <;> simp
  · intro u v eq
    funext m
    have aux := (by decide : ∀ i j : S, i ≠ 5 → j ≠ 5 →
      (lit i,ay i,aq i) = (lit j,ay j,aq j) → ∀ k : Move, rawPermit i k = rawPermit j k)
    exact aux u.val v.val u.property v.property eq m
#print axioms feedback
#print axioms feedbackCost
end Enforcement

namespace Enforcement
inductive Follow {T : Type} (edge : T → T → Prop) : T → T → Prop
  | nil (x) : Follow edge x x
  | cons {x y z} : edge x y → Follow edge y z → Follow edge x z

-- The image of a closed region is itself closed under an equivariant
-- relation. Applies to arbitrary nondeterministic choices and route lengths.
theorem mirrorTrap {T : Type} (edge : T → T → Prop) (swap : T → T)
    (equiv : ∀ x y, edge x y → edge (swap x) (swap y))
    (goal : T → Prop)
    (closed : ∀ x y, goal x → edge x y → goal y)
    (separate : ∀ x, goal (swap x) → ¬ goal x)
    {x z} (start : goal (swap x)) (path : Follow edge x z) : ¬ goal z := by
  induction path with
  | nil => exact separate _ start
  | @cons u v w h _ ih =>
    apply ih
    exact closed _ _ start (equiv u v h)
#print axioms mirrorTrap
end Enforcement

namespace Enforcement
def wins (g : Table) (outer inner rivalOuter rivalInner : Nat) : Bool :=
  (neighbors g outer).length == 3 &&
    ((neighbors g rivalOuter).length != 3 ||
     (neighbors g inner).length < (neighbors g rivalInner).length)
set_option maxHeartbeats 12000000
theorem orientation : ∀ i : S, i ≠ 5 →
    (wins (atState i) 1 2 7 8 = true ↔ i ≠ 0) ∧
    (wins (atState i) 7 8 1 2 = true ↔ i = 0) := by decide
#print axioms orientation
end Enforcement
