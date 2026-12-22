import Obelisk
import Selection

open Reconstruction LocalReturn Inheritance Inner
namespace Feedback

variable {V : Type} [DecidableEq V] {G H K : Graph V}
-- A port x on a -> b has a contact to a and no contact to b.
def Opens (e : Move G) (x : V) : Prop :=
  x ≠ e.dst ∧ G.edge e.src x = true ∧ G.edge e.dst x = false
def After (e : Move G) (f : Move H) : Prop :=
  H.edge = turn G.edge e ∧ G.edge f.src f.dst = false

def More (e : Move G) := ∃ x, Opens e x
def Cone (e : Move G) :=
  ∀ x, x ≠ e.dst → G.edge e.src x = true → G.edge e.dst x = true

omit [DecidableEq V] in
theorem exhausted (e : Move G) : ¬ More e ↔ Cone e := by
  constructor
  · intro h x n t
    cases z : G.edge e.dst x with
    | true => rfl
    | false => exact False.elim (h ⟨x,n,t,z⟩)
  · rintro h ⟨x,n,t,z⟩
    have q := h _ n t
    rw [z] at q
    contradiction

theorem fresh (e : Move G) (s : H.edge = turn G.edge e) (x : V) :
    Opens e x ↔ G.edge e.dst x = false ∧ H.edge e.dst x = true := by
  rw [s]
  by_cases h : e.dst = x
  · subst x; simp [Opens,turn,G.loop]
  simp [Opens,turn,h,Ne.symm h]
  cases G.edge e.src x <;> cases G.edge e.dst x <;> decide

theorem fromNew (e : Move G) (f : Move H) (h : After e f) :
    (f.src = e.dst ∧ Opens e f.dst) ∨ (f.dst = e.dst ∧ Opens e f.src) := by
  obtain ⟨s,n⟩ := h
  have l := f.ok
  by_cases a : f.src = e.dst
  · rw [a] at n l
    exact .inl ⟨a,(fresh e s _).mpr ⟨n,l⟩⟩
  by_cases b : f.dst = e.dst
  · rw [G.symm,b] at n
    rw [H.symm,b] at l
    exact .inr ⟨b,(fresh e s _).mpr ⟨n,l⟩⟩
  simp [s,turn,distinct f,a,b,n] at l

theorem follows (e : Move G) (s : H.edge = turn G.edge e) :
    (∃ f : Move H, After e f) ↔ More e := by
  constructor
  · rintro ⟨f,p⟩
    rcases fromNew e f p with ⟨_,h⟩|⟨_,h⟩ <;> exact ⟨_,h⟩
  · rintro ⟨x,h⟩
    obtain ⟨n,k⟩ := (fresh e s x).mp h
    exact ⟨⟨_,_,k⟩,s,n⟩

theorem triangle (e : Move G) (f : Move H) (h : After e f) :
    H.edge e.src f.src = true ∧ H.edge e.src f.dst = true := by
  have row : H.edge e.src = G.edge e.src := by
    funext i
    by_cases hi : e.src = i
    · subst i; simp [H.loop,G.loop]
    simp [h.1,turn,distinct e,hi,G.loop]
  rw [row]
  rcases fromNew e f h with ⟨r,x⟩|⟨r,x⟩
  · exact ⟨r.symm ▸ e.ok,x.2.1⟩
  · exact ⟨x.2.1,r.symm ▸ e.ok⟩

-- Exactly one link of the previous actor disappears on the follow-up.
theorem price (e : Move G) (f : Move H) (h : After e f) :
    ∀ x, turn H.edge f e.src x = (H.edge e.src x && (x != f.dst)) := by
  obtain ⟨a,b⟩ := triangle e f h
  exact Inner.prune f _ ((H.symm _ _).trans a) b

theorem cannotRepeat (e : Move G) (f : Move H) (h : After e f) :
    e.src ≠ f.src ∧ e.src ≠ f.dst ∧ turn H.edge f ≠ H.edge := by
  obtain ⟨a,b⟩ := triangle e f h
  refine ⟨fun p => ?_,fun p => ?_,fun eq => ?_⟩
  · rw [p,H.loop] at a; contradiction
  · rw [p,H.loop] at b; contradiction
  · have k := price e f h f.dst
    simp [eq,b] at k

-- A changing send that harms a quiet caller can never be immediately terminal.
theorem lossOpens (e : Move G) (bad : ¬ Retains e) : More e := by
  have ch : turn G.edge e ≠ G.edge := fun x => bad ((gate e).mpr (.inl x))
  have hub : Hub G e.src := Classical.byContradiction fun n => bad ((gate e).mpr (.inr n))
  obtain ⟨u,q⟩ := hub
  by_cases atDst : u = e.dst
  · subst u
    apply Classical.byContradiction; intro h
    apply ch
    apply (quiet_iff _).mp
    refine ⟨e.ok,fun w k => ?_⟩
    by_cases hw : w = e.dst
    · exact hw
    have hw' := q.2 w ((exhausted e).mp h w hw k)
    rw [hw',G.loop] at k; contradiction
  · refine ⟨u,atDst,(G.symm _ _).trans q.1,?_⟩
    cases v : G.edge e.dst u with
    | false => rfl
    | true => exact False.elim (distinct e (q.2 _ ((G.symm _ _).trans v)).symm)

-- Paired-prefix obstruction and exact extra observation on the attained domain.
structure Reading (X : Type) (R : Type) where
  history : X → Bool
  report : X → R
  next : X → Nat × Nat
  ambiguity : ∃ x y, report x = report y ∧ history x ≠ history y
  tail : ∀ x y, report x = report y → history x = true → history y = false →
    next x = (4,4) ∧ (next y = (2,4) ∨ next y = (4,2))

variable {X R : Type}
def four (p : Nat × Nat) := decide (p = (4,4))
theorem repair (m : Reading X R) {A : Type} (f : X → A) :
    Reads (fun x => (m.report x,f x)) m.history ↔
      ∀ x y, m.report x = m.report y → m.history x ≠ m.history y → f x ≠ f y := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h x y eq ne t => ne (h x y (Prod.ext eq t))
  · intro h x y p
    exact Classical.byContradiction fun n => h x y (Prod.mk.inj p).1 n (Prod.mk.inj p).2

theorem minimum (m : Reading X R) :
    (¬ Reads m.report m.history) ∧
    Reads (fun x => (m.report x,four (m.next x))) m.history := by
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
  obtain ⟨x,y,e,n⟩ := m.ambiguity
  have sep (i j : X) (h : m.report i = m.report j)
      (a : m.history i = true) (b : m.history j = false) :
      four (m.next i) ≠ four (m.next j) := by
    obtain ⟨hi,hj⟩ := m.tail i j h a b
    rcases hj with hj|hj <;> simp [hi,hj,four]
  refine ⟨fun h => n (h x y e),?_⟩
  intro i j h
  obtain ⟨p,q⟩ := Prod.mk.inj h
  cases a : m.history i <;> cases b : m.history j
  · rfl
  · exact False.elim (sep j i p.symm b a q.symm)
  · exact False.elim (sep i j p a b q)
  · rfl

def endpoint (b : Bool) : Nat × Nat := if b then (4,4) else (4,2)
def demo : Reading Bool Unit where
  history := id
  report := fun _ => ()
  next := endpoint
  ambiguity := ⟨true,false,rfl,by decide⟩
  tail := by intro x y _ a b; change x = true at a; change y = false at b
             subst x; subst y; exact ⟨rfl,.inr rfl⟩

def separates (_ : Unit) (p : Nat × Nat → Bool) :=
  p (4,4) ≠ p (2,4) ∧ p (4,4) ≠ p (4,2)
theorem panel (s t : (Nat × Nat → Bool) → Prop) :
    ObeliskSearch.SameFuture separates s t ↔
    (ObeliskSearch.Hit (separates ()) s ↔ ObeliskSearch.Hit (separates ()) t) := by
  have irr : ObeliskSearch.Irredundant separates :=
    fun _ _ h => False.elim (h (Subsingleton.elim _ _))
  rw [ObeliskSearch.memory_iff irr]
  exact ⟨fun h => h (),fun h _ => h⟩

theorem probe : separates () four := by unfold separates; decide +kernel
end Feedback

namespace Feedback
-- Each disjunct is the set of equalities needed to match one pair of cycles.
set_option synthInstance.maxSize 10000 in
set_option maxHeartbeats 4000000 in
theorem cover : ∀ (b32 b33 b34 b42 b43 b44 b52 b53 b54 : Bool),
    (b33 = b53) ∨
    (b42 = b44) ∨
    (b42 = b53 ∧ b43 = b53) ∨
    (b42 = b52 ∧ b43 = b54) ∨
    (b32 = b52 ∧ b33 = b42 ∧ b42 = b54) ∨
    (b33 = b34 ∧ b33 = b43 ∧ b34 = b43 ∧ b43 = b44) ∨
    (b32 = b33 ∧ b33 = b42 ∧ b33 = b43 ∧ b42 = b43) ∨
    (b33 = b34 ∧ b33 = b42 ∧ b43 = b44) ∨
    (b32 = b53 ∧ b33 = b42 ∧ b33 = b43 ∧ b42 = b43) ∨
    (b33 = b43 ∧ b43 = b52 ∧ b43 = b54) ∨
    (b32 = b33 ∧ b43 = b44 ∧ b43 = b52 ∧ b43 = b53) ∨
    (b33 = b44 ∧ b34 = b42 ∧ b43 = b44 ∧ b52 = b53 ∧ b52 = b54) ∨
    (b32 = b43 ∧ b33 = b43 ∧ b33 = b44 ∧ b42 = b53 ∧ b44 = b52) ∨
    (b34 = b43 ∧ b43 = b44 ∧ b43 = b53 ∧ b43 = b54 ∧ b44 = b52 ∧ b52 = b53) ∨
    (b32 = b42 ∧ b33 = b43 ∧ b33 = b44 ∧ b33 = b52 ∧ b34 = b42 ∧ b34 = b53 ∧ b43 = b44) ∨
    (b32 = b43 ∧ b32 = b53 ∧ b33 = b42 ∧ b34 = b43 ∧ b34 = b44 ∧ b34 = b53 ∧ b42 = b52 ∧ b43 = b44 ∧ b43 = b53) := by
  decide +kernel

theorem forcedMatch (f : Nat × Nat → Bool) :
    (f (3, 3) = f (5, 3)) ∨
    (f (4, 2) = f (4, 4)) ∨
    (f (4, 2) = f (5, 3) ∧ f (4, 3) = f (5, 3)) ∨
    (f (4, 2) = f (5, 2) ∧ f (4, 3) = f (5, 4)) ∨
    (f (3, 2) = f (5, 2) ∧ f (3, 3) = f (4, 2) ∧ f (4, 2) = f (5, 4)) ∨
    (f (3, 3) = f (3, 4) ∧ f (3, 3) = f (4, 3) ∧ f (3, 4) = f (4, 3) ∧ f (4, 3) = f (4, 4)) ∨
    (f (3, 2) = f (3, 3) ∧ f (3, 3) = f (4, 2) ∧ f (3, 3) = f (4, 3) ∧ f (4, 2) = f (4, 3)) ∨
    (f (3, 3) = f (3, 4) ∧ f (3, 3) = f (4, 2) ∧ f (4, 3) = f (4, 4)) ∨
    (f (3, 2) = f (5, 3) ∧ f (3, 3) = f (4, 2) ∧ f (3, 3) = f (4, 3) ∧ f (4, 2) = f (4, 3)) ∨
    (f (3, 3) = f (4, 3) ∧ f (4, 3) = f (5, 2) ∧ f (4, 3) = f (5, 4)) ∨
    (f (3, 2) = f (3, 3) ∧ f (4, 3) = f (4, 4) ∧ f (4, 3) = f (5, 2) ∧ f (4, 3) = f (5, 3)) ∨
    (f (3, 3) = f (4, 4) ∧ f (3, 4) = f (4, 2) ∧ f (4, 3) = f (4, 4) ∧ f (5, 2) = f (5, 3) ∧ f (5, 2) = f (5, 4)) ∨
    (f (3, 2) = f (4, 3) ∧ f (3, 3) = f (4, 3) ∧ f (3, 3) = f (4, 4) ∧ f (4, 2) = f (5, 3) ∧ f (4, 4) = f (5, 2)) ∨
    (f (3, 4) = f (4, 3) ∧ f (4, 3) = f (4, 4) ∧ f (4, 3) = f (5, 3) ∧ f (4, 3) = f (5, 4) ∧ f (4, 4) = f (5, 2) ∧ f (5, 2) = f (5, 3)) ∨
    (f (3, 2) = f (4, 2) ∧ f (3, 3) = f (4, 3) ∧ f (3, 3) = f (4, 4) ∧ f (3, 3) = f (5, 2) ∧ f (3, 4) = f (4, 2) ∧ f (3, 4) = f (5, 3) ∧ f (4, 3) = f (4, 4)) ∨
    (f (3, 2) = f (4, 3) ∧ f (3, 2) = f (5, 3) ∧ f (3, 3) = f (4, 2) ∧ f (3, 4) = f (4, 3) ∧ f (3, 4) = f (4, 4) ∧ f (3, 4) = f (5, 3) ∧ f (4, 2) = f (5, 2) ∧ f (4, 3) = f (4, 4) ∧ f (4, 3) = f (5, 3)) :=
  cover (f (3, 2)) (f (3, 3)) (f (3, 4)) (f (4, 2)) (f (4, 3)) (f (4, 4)) (f (5, 2)) (f (5, 3)) (f (5, 4))
end Feedback

namespace Feedback
set_option maxHeartbeats 3000000
def graphAt (b : Bool) (t : Fin 13) : Graph N :=
  ⟨table ((if b then [[38, 25, 9, 6, 2, 1], [38, 57, 41, 6, 2, 7], [6, 57, 41, 38, 34, 30], [6, 41, 57, 54, 44, 30], [6, 57, 41, 54, 10, 14], [22, 57, 41, 38, 35, 30], [22, 41, 57, 38, 37, 30], [6, 41, 57, 54, 12, 14], [6, 57, 41, 54, 42, 30], [6, 41, 57, 38, 36, 30], [22, 41, 57, 54, 13, 14], [22, 57, 41, 54, 43, 30], [54, 25, 41, 22, 43, 21]] else [[6, 57, 9, 6, 2, 2], [22, 57, 9, 22, 43, 18], [60, 56, 9, 23, 43, 19], [60, 56, 1, 35, 35, 27], [52, 48, 1, 48, 43, 27], [60, 56, 1, 19, 43, 19], [60, 56, 1, 35, 35, 27], [52, 48, 1, 48, 43, 27], [60, 56, 1, 19, 43, 19], [60, 56, 9, 39, 35, 27], [56, 60, 42, 39, 35, 31], [56, 60, 18, 35, 39, 27], [60, 56, 49, 35, 39, 31]])[t.val]!),by revert b t; decide +kernel,by revert b t; decide +kernel⟩
def sender (b : Bool) (t : Fin 12) : N := ((if b then [0, 1, 5, 3, 1, 0, 2, 3, 5, 2, 3, 4] else [1, 4, 0, 5, 4, 1, 5, 4, 0, 3, 1, 4])[t.val]!)
def receiver (b : Bool) (t : Fin 12) : N := ((if b then [5, 5, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5] else [4, 0, 3, 3, 3, 3, 3, 3, 3, 2, 2, 2])[t.val]!)
def eventAt (b : Bool) (t : Fin 12) : Move (graphAt b t.castSucc) :=
  ⟨sender b t,receiver b t,by revert b t; decide +kernel⟩
def observed (b : Bool) (t : Fin 12) : Nat × Nat :=
  let count := fun i => (Selection.neighbors (graphAt b t.castSucc) i).length
  (count (sender b t),count (receiver b t))

theorem start (b : Bool) : graphAt b 0 = Inheritance.final b := by cases b <;> rfl
theorem traces :
    ∀ b (t : Fin 12), Selection.dormant (graphAt b t.castSucc) (sender b t) (receiver b t) = true ∧
      ∀ i j, (graphAt b t.succ).edge i j =
        turn (graphAt b t.castSucc).edge (eventAt b t) i j := by decide +kernel
theorem linked (b : Bool) (t : Fin 11) :
    After (eventAt b t.castSucc) (eventAt b t.succ) := by
  refine ⟨funext fun i => funext ((traces b t.castSucc).2 i),?_⟩
  revert b t
  decide +kernel

def eight (b : Bool) (i : Fin 8) := observed b ⟨i.val+3,by omega⟩
theorem overlap : eight true = eight false := by funext i; revert i; decide +kernel
theorem ninth : ∀ b, observed b 11 = endpoint b := by decide +kernel
def exampleReading : Reading Bool (Fin 8 → Nat × Nat) where
  history := id
  report := eight
  next := fun b => observed b 11
  ambiguity := ⟨true,false,overlap,by decide⟩
  tail := by intro x y _ a b; change x = true at a; change y = false at b
             subst x; subst y; rw [ninth,ninth]; exact ⟨rfl,.inr rfl⟩
theorem ninthMinimum :
    (¬ Reads eight id) ∧ Reads (fun b => (eight b,four (observed b 11))) id :=
  minimum exampleReading
end Feedback

namespace Feedback
abbrev V8 := Fin 8
def growing (b : Bool) (t : Fin 10) : Graph V8 :=
  ⟨table ((if b then [[38, 25, 9, 6, 2, 1, 0, 0], [102, 61, 11, 6, 2, 3, 1, 0], [100, 52, 139, 4, 2, 3, 1, 4], [228, 180, 139, 132, 2, 3, 1, 15], [230, 185, 137, 134, 2, 3, 1, 15], [238, 185, 137, 55, 10, 11, 1, 7], [254, 169, 153, 55, 45, 27, 1, 7], [238, 169, 153, 39, 164, 27, 1, 23], [254, 185, 137, 39, 163, 27, 1, 23], [238, 185, 137, 55, 10, 11, 1, 7]] else [[6, 57, 9, 6, 2, 2, 0, 0], [70, 61, 11, 6, 2, 2, 1, 0], [68, 52, 139, 4, 2, 2, 1, 4], [196, 180, 139, 132, 2, 2, 1, 15], [198, 185, 137, 134, 2, 2, 1, 15], [206, 185, 137, 55, 10, 10, 1, 7], [222, 169, 153, 55, 45, 26, 1, 7], [206, 169, 153, 39, 164, 26, 1, 23], [222, 185, 137, 39, 163, 26, 1, 23], [206, 185, 137, 55, 10, 10, 1, 7]])[t.val]!),
   by revert b t; decide +kernel,by revert b t; decide +kernel⟩
def src8 (t : Fin 9) : V8 := ([0, 2, 2, 7, 1, 3, 2, 7, 1] : List V8)[t.val]!
def dst8 (b : Bool) (t : Fin 9) : V8 :=
  ((if b then [1, 1, 7, 1, 3, 4, 4, 4, 4] else [2, 1, 7, 1, 3, 4, 4, 4, 4])[t.val]!)
def move8 (b : Bool) (t : Fin 9) : Move (growing b t.castSucc) :=
  ⟨src8 t,dst8 b t,by revert b t; decide +kernel⟩
def near (g : Graph V8) (v : V8) := (List.finRange 8).filter (g.edge v)
-- 0 no birth, 1 pendant, 2 fork. Inactive rows are zeros.
def kind (g : Graph V8) (a b : V8) : Nat :=
  let l := (near g a).erase b
  let r := (near g b).erase a
  if l.length == 1 then 1 else if l.length != 2 then 0 else
    if r.length == 1 && r.all (fun i => l.contains i) then 2 else
      if 4 ≤ (l ++ r.filter (fun i => !l.contains i)).length then 1 else 0
def recruit (b : Bool) (t : Fin 9) (i j : V8) :=
  let e := move8 b t
  let k : V8 := if t.val = 0 then 6 else 7
  turn (growing b t.castSucc).edge e i j ||
    (decide (t.val < 2) && ((i == k && j == e.src) || (j == k && i == e.src)))

theorem initial8 : ∀ b (i j : N),
    (growing b 0).edge (Fin.castLE (by decide : 6 ≤ 8) i) (Fin.castLE (by decide : 6 ≤ 8) j) =
      (Inheritance.final b).edge i j := by decide +kernel
theorem growthSteps : ∀ b (t : Fin 9),
    kind (growing b t.castSucc) (src8 t) (dst8 b t) = (if t.val < 2 then 1 else 0) ∧
    (∀ i j, (growing b t.succ).edge i j = recruit b t i j) ∧
    (∀ i j, t.val + 6 ≤ i.val → (growing b t.castSucc).edge i j = false) := by decide +kernel
theorem growthFresh : ∀ b (t : Fin 8),
    (growing b t.castSucc.castSucc).edge (src8 t.succ) (dst8 b t.succ) = false := by decide +kernel
theorem repeats : ∀ b, (∀ i j, (growing b 9).edge i j = (growing b 5).edge i j) ∧
    (growing b 8).edge 3 4 = false ∧ (growing b 9).edge 3 4 = true := by decide +kernel
def phase (k : Fin 4) : Fin 9 := ⟨k.val+5,by omega⟩
def localRows (b : Bool) (k : Fin 4) :=
  let t := phase k
  let g := growing b t.castSucc
  (src8 t,dst8 b t,g.edge (src8 t),g.edge (dst8 b t))
theorem invisible (k : Fin 4) : localRows true k = localRows false k := by
  have h : ∀ k : Fin 4, ∀ i,
      (localRows true k).2.2.1 i = (localRows false k).2.2.1 i ∧
      (localRows true k).2.2.2 i = (localRows false k).2.2.2 i := by decide +kernel
  have dst : ∀ k, dst8 true (phase k) = dst8 false (phase k) := by decide +kernel
  exact Prod.ext rfl (Prod.ext (dst k) (Prod.ext (funext fun i => (h k i).1) (funext fun i => (h k i).2)))
def relayBit (b : Bool) (k : Fin 4) :=
  let t := phase k
  let g := growing b t.castSucc
  let d := dst8 b t
  ((near g (src8 t)).erase d).any (fun u => decide (6 ≤ ((near g u).erase d).length))

theorem relayExact : ∀ b k, relayBit b k = b := by decide +kernel

def forever (b : Bool) (n : Nat) := localRows b ⟨n % 4,Nat.mod_lt _ (by decide)⟩
theorem loopMinimum (k : Fin 4) :
    (¬ Reads forever id) ∧ Reads (fun b => (forever b,relayBit b k)) id := by
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have e : forever true = forever false := funext fun _ => invisible _
    exact Bool.noConfusion (h _ _ e)
  · intro x y h
    have eq := (Prod.mk.inj h).2
    rwa [relayExact,relayExact] at eq
end Feedback

namespace Feedback
def forkGraph (b : Bool) (t : Fin 4) : Graph N :=
  ⟨table ([[6,57,9,6,2,2],
           if b then [14,57,9,55,10,10] else [62,57,9,7,3,3],
           if b then [30,41,25,55,45,26] else [62,25,41,39,35,29],
           [30,57,9,39,35,26]][t.val]!),
   by revert b t; decide +kernel,by revert b t; decide +kernel⟩
def from6 (b : Bool) (t : Fin 3) : N :=
  ((if b then [1,3,0] else [1,0,3])[t.val]!)
def to6 (b : Bool) (t : Fin 3) : N :=
  ((if b then [3,4,4] else [0,5,5])[t.val]!)
def send6 (b : Bool) (t : Fin 3) : Move (forkGraph b t.castSucc) :=
  ⟨from6 b t,to6 b t,by revert b t; decide +kernel⟩
def snapshot (b : Bool) := (forkGraph b 3).edge
def ready (b : Bool) (i j : N) :=
  snapshot b i j = true ∧ (forkGraph b 2).edge i j = false
def traceBit (b : Bool) := !(forkGraph b 2).edge 1 4

theorem forkStart (b : Bool) : forkGraph b 0 = Inheritance.final false := by cases b <;> rfl
theorem forkSteps :
    (∀ b (t : Fin 3), Selection.dormant (forkGraph b t.castSucc) (from6 b t) (to6 b t) = true ∧
      ∀ i j, (forkGraph b t.succ).edge i j = turn (forkGraph b t.castSucc).edge (send6 b t) i j) ∧
    (∀ b (t : Fin 2), (forkGraph b t.castSucc.castSucc).edge (from6 b t.succ) (to6 b t.succ) = false) :=
  by decide +kernel

theorem twoMenus :
    ∀ b i j, ready b i j ↔ (i = 1 ∧ j = (if b then 4 else 5)) ∨
       (j = 1 ∧ i = (if b then 4 else 5)) := by unfold ready; decide +kernel
theorem traceCost :
    (¬ Reads snapshot ready) ∧ Reads (fun b => (snapshot b,traceBit b)) ready := by
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have n : ready true 1 4 := (twoMenus _ _ _).mpr (.inl ⟨rfl,rfl⟩)
    rw [h true false rfl,twoMenus] at n
    simp at n
  · intro x y eq
    have v : ∀ b, traceBit b = b := by decide +kernel
    have e := (Prod.mk.inj eq).2
    rw [v,v] at e
    exact congrArg ready e
end Feedback
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Feedback.exhausted
#print axioms Feedback.fresh
#print axioms Feedback.fromNew
#print axioms Feedback.follows
#print axioms Feedback.triangle
#print axioms Feedback.price
#print axioms Feedback.cannotRepeat
#print axioms Feedback.lossOpens
#print axioms Feedback.repair
#print axioms Feedback.minimum
#print axioms Feedback.panel
#print axioms Feedback.probe
#print axioms Feedback.cover
#print axioms Feedback.forcedMatch
#print axioms Feedback.start
#print axioms Feedback.traces
#print axioms Feedback.linked
#print axioms Feedback.overlap
#print axioms Feedback.ninth
#print axioms Feedback.ninthMinimum
#print axioms Feedback.initial8
#print axioms Feedback.growthSteps
#print axioms Feedback.growthFresh
#print axioms Feedback.repeats
#print axioms Feedback.invisible
#print axioms Feedback.relayExact
#print axioms Feedback.loopMinimum
#print axioms Feedback.forkStart
#print axioms Feedback.forkSteps
#print axioms Feedback.twoMenus
#print axioms Feedback.traceCost
