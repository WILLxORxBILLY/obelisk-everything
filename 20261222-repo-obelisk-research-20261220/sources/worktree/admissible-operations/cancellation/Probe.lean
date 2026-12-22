import Obelisk
import Supply

namespace Cancellation
open Supply
set_option maxRecDepth 16000
set_option maxHeartbeats 12000000

-- Pair all matching candidates which send a,b to i,j in opposite ways.
-- u = ai, v = aj, s = bi, t = bj, r = availability of a fixed remainder.
def first (u t r : Bool) := Obelisk.BinarySign.crossing u t && r

theorem toggle (u v s t r : Bool) :
    let c := u && v && r
    first u (t != v) r = (first u t r != c) ∧
    first v (s != u) r = (first v s r != c) := by
  simp only [first, Obelisk.BinarySign.crossing_eq_and]
  cases u <;> cases v <;> cases s <;> cases t <;> cases r <;> decide

theorem sameParity (u v s t r : Bool) :
    (first u (t != v) r != first v (s != u) r) =
    (first u t r != first v s r) := by
  rw [(toggle u v s t r).1,(toggle u v s t r).2]
  generalize first u t r = p
  generalize first v s r = q
  generalize (u && v && r) = w
  cases p <;> cases q <;> cases w <;> decide

theorem reversible (s t u v : Bool) :
    ((s != u) != u) = s ∧ ((t != v) != v) = t := by
  cases s <;> cases t <;> cases u <;> cases v <;> decide

-- Exact obstruction for any *fixed* word of attempts. Pull witnesses back.
theorem pullback {X : Type} (run undo : X → X) (obs target : X → Bool)
    (right : ∀ x, run (undo x) = x) (inv : ∀ x, target (run x) = target x)
    (x y : X) (same : obs x = obs y) (diff : target x ≠ target y) :
    ¬ (∃ d : {z // ∃ t, obs (run t) = z} → Bool,
       ∀ t, d ⟨obs (run t),t,rfl⟩ = target t) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have bad := h (undo x) (undo y) (by rw [right,right,same])
  apply diff
  calc
    target x = target (undo x) := by simpa only [right] using inv (undo x)
    _ = target (undo y) := bad
    _ = target y := by simpa only [right] using (inv (undo y)).symm

-- The local control problem, given a-b, a-x positive. Does a act on x?
def pairRead (_ : Bool) := (true,true)
def command (bx : Bool) := !bx
theorem pairBlocked :
    ¬ (∃ d : {z // ∃ t, pairRead t = z} → Bool,
      ∀ t, d ⟨pairRead t,t,rfl⟩ = command t) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by decide : command true ≠ command false) (h _ _ rfl)

theorem minimum {Y : Type} (r : Bool → Y) :
    (∃ d : {z // ∃ t, (pairRead t,r t) = z} → Bool,
      ∀ t, d ⟨(pairRead t,r t),t,rfl⟩ = command t) ↔ r true ≠ r false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by decide : command true ≠ command false) (h _ _ (Prod.ext rfl e))
  · intro h x y e
    have q := congrArg Prod.snd e
    change r x = r y at q
    cases x <;> cases y <;> simp_all

theorem attaining :
    ∃ d : {z // ∃ t, (pairRead t,t) = z} → Bool,
      ∀ t, d ⟨(pairRead t,t),t,rfl⟩ = command t := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ h => congrArg command (congrArg Prod.snd h)

-- Exact projection by simultaneous independent native exchanges on outsiders.
abbrev Links := Bool × Bool
def left (p : Links) := p.1 && !p.2
def right (p : Links) := p.2 && !p.1
def finish (p : Links) := (p.1 != right p, p.2 != left p)
def delta (p q : Links) := (p.1 && q.2) != (p.2 && q.1)

theorem align (p : Links) :
    (left p = true → p.1 = true) ∧ (right p = true → p.2 = true) ∧
    (left p && right p) = false ∧ finish p = (p.1 || p.2,p.1 || p.2) ∧
    left (finish p) = false ∧ right (finish p) = false := by
  rcases p with ⟨i,j⟩
  cases i <;> cases j <;> decide

-- The new links must agree after at most one legal write.
theorem onlyMove (u v l r : Bool) (hl : l = true → u = true)
    (hr : r = true → v = true) (one : (l && r) = false)
    (goal : (u != r) = (v != l)) :
    l = left (u,v) ∧ r = right (u,v) := by
  revert hl hr one goal
  cases u <;> cases v <;> cases l <;> cases r <;> decide

def addLeft (p q : Links) (e : Bool) :=
  (e != (left p && q.1)) != (right p && q.2)
def written (p q : Links) (e : Bool) := addLeft q (finish p) (addLeft p q e)
theorem actual (p q : Links) (e : Bool) :
    written p q e = (e != delta p q) ∧ written p q e = written q p e := by
  rcases p with ⟨i,j⟩
  rcases q with ⟨k,l⟩
  cases i <;> cases j <;> cases k <;> cases l <;> cases e <;> decide

-- The three ways to pair four outsiders. All three cross terms cancel.
def sum3 (a b c : Bool) := (a != b) != c
def four (a b c d e f : Bool) := sum3 (a && f) (b && e) (c && d)
theorem relation (p q r s : Links) :
    four (delta p q) (delta p r) (delta p s) (delta q r) (delta q s) (delta r s)
    = false := by
  rcases p with ⟨i,j⟩
  rcases q with ⟨k,l⟩
  rcases r with ⟨m,n⟩
  rcases s with ⟨u,v⟩
  revert i j k l m n u v
  decide +kernel

-- A block contains the one term that uses the pivot and the four
-- terms pairing the pivot endpoints to either of two opposite edges.
def five (x y u v : Bool) :=
  ((x && y) != (x && v)) != (u && y)
theorem expand (x y u v : Bool) :
    ((x != u) && (y != v)) = (five x y u v != (u && v)) := by
  cases x <;> cases y <;> cases u <;> cases v <;> decide
theorem collect (x y z u v w : Bool) :
    sum3 (x != u) (y != v) (z != w) = (sum3 x y z != sum3 u v w) := by
  cases x <;> cases y <;> cases z <;> cases u <;> cases v <;> cases w <;> decide

def sixTerms (p q r s : Links) (a b c d e f : Bool) :=
  sum3 (five a f (delta p q) (delta r s))
    (five b e (delta p r) (delta q s))
    (five c d (delta p s) (delta q r))

theorem reduceSix (p q r s : Links) (a b c d e f : Bool) :
    four (written p q a) (written p r b) (written p s c)
      (written q r d) (written q s e) (written r s f) =
    sixTerms p q r s a b c d e f := by
  have h := relation p q r s
  unfold four at h ⊢
  rw [(actual p q a).1,(actual p r b).1,(actual p s c).1,
    (actual q r d).1,(actual q s e).1,(actual r s f).1,
    expand,expand,expand,collect,h]
  simp [sixTerms]

-- A four-slot graph with positive pivot and two outsiders.
theorem reduceFour (p q : Links) (e : Bool) :
    written p q e = sum3 e (p.1 && q.2) (p.2 && q.1) := by
  rw [(actual p q e).1]
  unfold delta sum3
  generalize (p.1 && q.2) = x
  generalize (p.2 && q.1) = y
  cases x <;> cases y <;> cases e <;> rfl

-- Three disjoint contacts are executable in a frame.
def covers (v S : List Nat) :=
  let a := S.getD 0 0
  let tail := S.drop 1
  tail.flatMap fun b =>
    let rest := tail.erase b
    let c := rest.getD 0 0
    let last := rest.drop 1
    last.flatMap fun d =>
      let pair := last.erase d
      let e := pair.getD 0 0
      let f := pair.getD 1 0
      if contact v (a,b) && contact v (c,d) && contact v (e,f)
      then [[(a,b),(c,d),(e,f)]] else []
def even := [0,2,4,5,6,7]
def odd := [1,3,4,5,6,7]
theorem eraseTwo :
    (covers seed even = [[(0,2),(4,5),(6,7)],[(0,6),(2,7),(4,5)]] ∧
     contact seed (2,6) = true ∧ covers (change seed (2,6)) even = []) := by
  decide +kernel
theorem eraseTwoOfThree :
    ((covers seed odd).length = 3 ∧ contact seed (1,5) = true ∧
     covers (change seed (1,5)) odd = [[(1,4),(3,5),(6,7)]]) := by
  decide +kernel
def A : List Edge := [(0,2),(4,5),(7,6)]
def B : List Edge := [(0,6),(7,2),(4,5)]
def loops : List Nat → List (List Edge) → Bool
  | v, [] => v == seed
  | v, w::ws => w.all (contact v) && loops (w.foldl change v) ws
theorem alternate : loops seed [A,B,A,B] = true := by decide +kernel

-- Every untouched matching which includes the acted contact survives.
-- This statement needs no assumption about the other contacts in the graph.
theorem preservesCover {I : Type} (g h : I → I → Bool) (a b : I)
    (same : h a b = g a b)
    (away : ∀ i j, i ≠ b → j ≠ b → h i j = g i j)
    (cover : List (I × I))
    (disjoint : ∀ p ∈ cover, p = (a,b) ∨ (p.1 ≠ b ∧ p.2 ≠ b))
    (ok : ∀ p ∈ cover, g p.1 p.2 = true) :
    ∀ p ∈ cover, h p.1 p.2 = true := by
  intro p hp
  rcases disjoint p hp with rfl|⟨l,r⟩
  · exact same.trans (ok _ hp)
  · exact (away _ _ l r).trans (ok _ hp)

-- A pair crossing a four-cycle while the remaining edge is fixed.
def inSome (v : List Nat) (S : List Nat) (e : Edge) :=
  (covers v S).any fun m => m.contains e || m.contains (e.2,e.1)
theorem outsideOnce : (contact seed (2,6) &&
    !inSome seed even (2,6) && !(covers seed even).isEmpty &&
    (covers (change seed (2,6)) even).isEmpty) = true := by decide +kernel

-- Single observable edge. A graph with one disjoint cover and a graph
-- with a second cover obtained by crossing the first two pairs.
def offDiag (b : Bool) (i j : Nat) :=
  ((i == 0 && j == 1) || (i == 2 && j == 3) || (i == 4 && j == 5) ||
    (b && ((i == 0 && j == 2) || (i == 1 && j == 3))))
def sample (b : Bool) (i j : Nat) := offDiag b i j || offDiag b j i
def oneLink (b : Bool) := sample b 0 1
def separation (b : Bool) := sample b 0 2
def answer (b : Bool) :=
  four (sample b 0 1) (sample b 0 2) (sample b 0 3)
    (sample b 1 2) (sample b 1 3) (sample b 2 3)
theorem oneLinkCollision :
    ¬ (∃ d : {z // ∃ t, oneLink t = z} → Bool,
      ∀ t, d ⟨oneLink t,t,rfl⟩ = answer t) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by decide : answer true ≠ answer false) (h _ _ rfl)
theorem oneLinkRepair {Y : Type} (r : Bool → Y) :
    (∃ d : {z // ∃ t, (oneLink t,r t) = z} → Bool,
      ∀ t, d ⟨(oneLink t,r t),t,rfl⟩ = answer t) ↔ r true ≠ r false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by decide : answer true ≠ answer false) (h _ _ (Prod.ext rfl e))
  · intro h x y e
    have q := congrArg Prod.snd e
    change r x = r y at q
    cases x <;> cases y <;> simp_all
theorem oneLinkAttaining :
    ∃ d : {z // ∃ t, (oneLink t,separation t) = z} → Bool,
      ∀ t, d ⟨(oneLink t,separation t),t,rfl⟩ = answer t := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  cases x <;> cases y <;> first | rfl | contradiction | exact False.elim ((by decide) e)

-- Make a a leaf at b. An outsider x has type (ax,bx).
-- If ax=1, open bx if needed via a→x, then use b→x.
def fromA (p : Links) : Links := (p.1,p.2 != p.1)
def fromB (p : Links) : Links := (p.1 != p.2,p.2)
def prepared (p : Links) := if left p then fromA p else p
def trimmed (p : Links) := if p.1 then fromB (prepared p) else p
theorem leaf (p : Links) :
    (left p = true → p.1 = true) ∧ (p.1 = true → (prepared p).2 = true) ∧
    trimmed p = (false,p.1 || p.2) ∧ trimmed (trimmed p) = trimmed p := by
  rcases p with ⟨x,y⟩
  cases x <;> cases y <;> decide

-- The action on an outsider pair agrees with the elimination formula.
def trimOne (p q : Links) (e : Bool) :=
  (e != (left p && q.1)) != (p.1 && q.2)
def trimTwo (p q : Links) (e : Bool) :=
  trimOne q (trimmed p) (trimOne p q e)
theorem leafComparison (p q : Links) (e : Bool) :
    trimTwo p q e = written p q e ∧ trimTwo p q e = trimTwo q p e := by
  rcases p with ⟨x,y⟩
  rcases q with ⟨u,v⟩
  cases x <;> cases y <;> cases u <;> cases v <;> cases e <;> decide

-- At the first stage any active neighbors of a can serve as helper and target.
-- A fixed pivot is unnecessary. Only x loses its edge to a.
theorem isolates {I : Type} [DecidableEq I] (neighbors : I → Bool)
    (x : I) (h : neighbors x = true) (bx : Bool) :
    let updated := fun i => if i = x then (trimmed (neighbors x,bx)).1 else neighbors i
    updated x = false ∧ ∀ i, i ≠ x → updated i = neighbors i := by
  simp [h, (leaf (true,bx)).2.2.1]
  intro i ne
  simp [ne]

-- A frozen leaf sees neither input to any subsequent exchange in the remainder.
theorem leafPersists (u v : Bool) (hu : u = false) (hv : v = false) :
    (u != v) = false := by rw [hu,hv]; rfl

theorem forcedMate {I : Type} (adj : I → I → Bool) (a b : I)
    (only : ∀ i, adj a i = true → i = b)
    (mate : I → I) (available : ∀ i, adj i (mate i) = true) :
    mate a = b := only _ (available a)

-- Any pair-only static schedule of attempted writes on x permutes its four types.
def attempt (a : Bool) (p : Links) := if a then fromA p else fromB p
theorem twice (a : Bool) (p : Links) : attempt a (attempt a p) = p := by
  rcases p with ⟨x,y⟩
  cases a <;> cases x <;> cases y <;> rfl
def script (w : List Bool) (p : Links) := w.foldl (fun t a => attempt a t) p
theorem injectiveScript (w : List Bool) : Function.Injective (script w) := by
  induction w with
  | nil => exact fun _ _ h => h
  | cons a w ih =>
    intro p q eq
    have h := ih (show script w (attempt a p) = script w (attempt a q) from eq)
    simpa only [twice] using congrArg (attempt a) h

theorem noBlindTrim (w : List Bool) :
    ¬ (∀ t : Bool, script w (true,t) = (false,true)) := by
  intro h
  have e := injectiveScript w ((h false).trans (h true).symm)
  exact (by decide : (true,false) ≠ (true,true)) e

-- Exact cost for arbitrary nonadaptive final edge samples, including after
-- a reversible fixed script. Each bit has a pair differing in that bit alone.
theorem allEdgesRequired {I X : Type} (read : X → I → Bool) (target : X → Bool)
    (full : ∀ x y, read x = read y → target x = target y)
    (essential : ∀ i, ∃ x y, target x ≠ target y ∧ ∀ j, j ≠ i → read x j = read y j)
    (S : I → Prop) :
    let r := fun x (j : {i // S i}) => read x j.val
    (∃ d : {z // ∃ t, r t = z} → Bool,
      ∀ t, d ⟨r t,t,rfl⟩ = target t) ↔ ∀ i, S i := by
  dsimp only
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h i
    apply Classical.byContradiction
    intro miss
    obtain ⟨x,y,ne,e⟩ := essential i
    exact ne (h x y (funext fun j => e _ (fun k => miss (k ▸ j.property))))
  · intro h x y e
    exact full x y (funext fun i => congrFun e ⟨i,h i⟩)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms toggle
#print axioms sameParity
#print axioms reversible
#print axioms pullback
#print axioms pairBlocked
#print axioms minimum
#print axioms attaining
#print axioms align
#print axioms onlyMove
#print axioms actual
#print axioms relation
#print axioms expand
#print axioms collect
#print axioms reduceSix
#print axioms reduceFour
#print axioms eraseTwo
#print axioms eraseTwoOfThree
#print axioms alternate
#print axioms preservesCover
#print axioms outsideOnce
#print axioms oneLinkCollision
#print axioms oneLinkRepair
#print axioms oneLinkAttaining
#print axioms leaf
#print axioms leafComparison
#print axioms isolates
#print axioms leafPersists
#print axioms forcedMate
#print axioms twice
#print axioms injectiveScript
#print axioms noBlindTrim
#print axioms allEdgesRequired
end Cancellation
