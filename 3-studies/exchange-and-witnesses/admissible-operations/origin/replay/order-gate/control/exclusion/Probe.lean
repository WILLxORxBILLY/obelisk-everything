import Obelisk
import Supply
namespace Exclusion
open Supply
set_option maxRecDepth 18000
set_option maxHeartbeats 15000000

-- The complementary record for four outsiders in opposite pairs of edges.
def extendible (u v w x y z : Bool) :=
  Obelisk.BinarySign.crossing u v || Obelisk.BinarySign.crossing w x ||
    Obelisk.BinarySign.crossing y z
theorem disjoint (u v w x y z : Bool) :
    extendible u v w x y z = ((u && v) || (w && x) || (y && z)) := by
  simp only [extendible, Obelisk.BinarySign.crossing_eq_and]

-- For each outsider the two incident bits are updated without any outsider pair bit.
def step (forward : Bool) (p : Bool × Bool) :=
  if forward then (p.1,p.2 != p.1) else (p.1 != p.2,p.2)
theorem passive (p q : Bool × Bool) (same : p = q) (w : List Bool) :
    w.foldl (fun t a => step a t) p = w.foldl (fun t a => step a t) q :=
  by rw [same]
theorem echo (prior hidden : Bool) :
    (prior != (prior != hidden)) = hidden ∧ ((prior != hidden) != hidden) = prior := by
  cases prior <;> cases hidden <;> decide

-- R i j means that after setting the endpoints and i,j aside the rest can pair.
variable {I : Type}
def hit (R : I → I → Prop) (A B : I → Bool) :=
  ∃ i j, R i j ∧ A i = true ∧ B j = true
def live (R : I → I → Prop) (i : I) := ∃ j, R i j
def changeRow (A B : I → Bool) := fun i => B i != A i

-- When the edge is excluded and at least one matching exists, all matchings
-- send a,b to two different outsiders. One hit which is lost exhibits an A-A edge.
theorem criterion (R : I → I → Prop) (A B : I → Bool)
    (symm : ∀ i j, R i j → R j i)
    (bridge : ∀ i j x, R i j → live R x → R i x ∨ R j x)
    (start : hit R A B) :
    ¬ hit R A (changeRow A B) ↔ ∀ x, live R x → A x = B x := by
  constructor
  · intro killed
    obtain ⟨i,j,h,ai,bj⟩ := start
    have eq : ∀ u v, R u v → A u = true → A v = B v := by
      intro u v r au
      apply Classical.byContradiction
      intro ne
      apply killed
      exact ⟨u,v,r,au,by simp [changeRow,Ne.symm ne]⟩
    have aj := (eq i j h ai).trans bj
    intro x hx
    rcases bridge i j x h hx with l|r
    · exact eq i x l ai
    · exact eq j x r aj
  · intro same
    rintro ⟨i,j,h,_,diff⟩
    have e := same j ⟨i,symm i j h⟩
    simp [changeRow,e] at diff

theorem bothDirections (R : I → I → Prop) (A B : I → Bool)
    (symm : ∀ i j, R i j → R j i)
    (bridge : ∀ i j x, R i j → live R x → R i x ∨ R j x)
    (start : hit R A B) :
    (¬ hit R A (changeRow A B)) ↔ (¬ hit R B (changeRow B A)) := by
  have rev : hit R B A := by
    obtain ⟨i,j,h,l,r⟩ := start
    exact ⟨j,i,symm i j h,r,l⟩
  rw [criterion R A B symm bridge start,criterion R B A symm bridge rev]
  exact ⟨fun h x t => (h x t).symm,fun h x t => (h x t).symm⟩

-- On four outsiders all remainder edges intersect whenever no complementary
-- pair of contacts is positive. The stronger triangle-or-star hypothesis
-- is unnecessary for the criterion above.
theorem intersectBridge (R : I → I → Prop)
    (symm : ∀ i j, R i j → R j i)
    (meet : ∀ i j x y, R i j → R x y → i=x ∨ i=y ∨ j=x ∨ j=y)
    (i j x : I) (ij : R i j) (hx : live R x) : R i x ∨ R j x := by
  obtain ⟨y,xy⟩ := hx
  rcases meet i j x y ij xy with h|h|h|h
  · exact .inr (h ▸ symm i j ij)
  · rw [h]; exact .inl (symm _ _ xy)
  · exact .inl (h ▸ ij)
  · rw [h]; exact .inr (symm _ _ xy)

-- The passive counterexample in the original eight-slot preparation.
def active : List Nat := [0,2,4,5,6,7]
def v := change (change seed (5,4)) (2,6)
def frames (t : Bool) := if t then change v (2,0) else v
def record (t : Bool) :=
  let w := frames t
  (w.getD 4 0,w.getD 5 0,w.map (positive (w.getD 4 0)),w.map (positive (w.getD 5 0)))
def outside (w : List Nat) (a b c d : Nat) :=
    extendible (contact w (a,b)) (contact w (c,d)) (contact w (a,c))
      (contact w (b,d)) (contact w (a,d)) (contact w (b,c))
def target (t : Bool) := !(outside (frames t) 0 2 6 7)
def probe (t : Bool) := contact (change (frames t) (0,4)) (4,6)

theorem collision :
    ¬ (∃ d : {y // ∃ x, record x = y} → Bool,
       ∀ x, d ⟨record x,x,rfl⟩ = target x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by decide +kernel : target true ≠ target false)
    (h _ _ (by decide +kernel : record true = record false))

theorem minimum {Y : Type} (r : Bool → Y) :
    (∃ d : {y // ∃ x, (record x,r x) = y} → Bool,
       ∀ x, d ⟨(record x,r x),x,rfl⟩ = target x) ↔ r true ≠ r false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by decide +kernel : target true ≠ target false)
      (h _ _ (Prod.ext (by decide +kernel : record true = record false) e))
  · intro h x y e
    have k := congrArg Prod.snd e
    change r x = r y at k
    cases x <;> cases y <;> simp_all
theorem actualProbe : (contact seed (5,4) && contact (change seed (5,4)) (2,6)
    && contact v (2,0) && [false,true].all (fun t =>
      let w := frames t
      contact w (4,5) && contact w (0,4) &&
      contact (change w (0,4)) (0,4) && change (change w (0,4)) (0,4) == w &&
      probe t == target t)) = true := by decide +kernel
theorem attaining :
    ∃ d : {y // ∃ x, (record x,probe x) = y} → Bool,
       ∀ x, d ⟨(record x,probe x),x,rfl⟩ = target x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have h : ∀ t, probe t = target t := by decide +kernel
  exact (h x).symm.trans ((congrArg Prod.snd e).trans (h y))

-- Any successful adaptive transcript must separate these two inputs.
theorem separates {X Y : Type} (read : X → Y) (f : X → Bool) (x y : X)
    (h : f x ≠ f y) (same : read x = read y) :
    ¬ (∃ d : {z // ∃ t, read t = z} → Bool, ∀ t, d ⟨read t,t,rfl⟩ = f t) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun e => h (e x y same)
theorem adequate {X Y : Type} (read : X → Y) (f : X → Bool) (out : Y → Bool)
    (h : ∀ t, out (read t) = f t) :
    ∃ d : {z // ∃ t, read t = z} → Bool, ∀ t, d ⟨read t,t,rfl⟩ = f t := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun x y e => (h x).symm.trans ((congrArg out e).trans (h y))

def covers (w S : List Nat) :=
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
      if contact w (a,b) && contact w (c,d) && contact w (e,f)
      then [[(a,b),(c,d),(e,f)]] else []
def edges (w S : List Nat) := S.flatMap fun i =>
  (S.filter fun j => i < j && contact w (i,j)).map fun j => (i,j)
def excluded (w S : List Nat) :=
  let ms := covers w S
  (edges w S).filter fun p => !(ms.any fun m => m.contains p)
def resolving (w S : List Nat) :=
  ((edges w S).flatMap fun p => [p,(p.2,p.1)]).filter fun p =>
    (covers (change w p) S).isEmpty

theorem decisive : ((covers v active).length == 6 && excluded v active == [(4,5)] &&
    (covers (frames true) active).length == 8 && (excluded (frames true) active).isEmpty &&
    (covers (change v (4,5)) active).isEmpty &&
    (covers (change (frames true) (4,5)) active).length == 2) = true := by decide +kernel

def locked := [0,1,2,5,6,7]
def tied := [0,1,2,4,5,6]
def flip (i : Nat) := ([1,0,4,3,2,6,5,7] : List Nat).getD i 0
theorem symmetricTie :
    ((covers seed tied).length == 4 && excluded seed tied == [(0,6),(1,5)] &&
     resolving seed tied == [(0,6),(6,0),(1,5),(5,1)] &&
     tied.all (fun i => flip (flip i) == i && tied.contains (flip i) &&
       tied.all fun j => contact seed (i,j) == contact seed (flip i,flip j)) &&
     flip 0 == 1 && flip 6 == 5) = true := by decide +kernel

theorem noCandidate :
    ((covers seed locked).length == 6 && (excluded seed locked).isEmpty) = true := by
  decide +kernel
theorem competing :
    ((covers seed active).length == 2 &&
      excluded seed active == [(0,5),(2,6),(5,6),(5,7)] &&
      resolving seed active == [(2,6),(6,2)] &&
      (covers (change seed (5,0)) active).length == 4) = true := by decide +kernel
theorem bothAtOnce :
    ([(0,6),(6,0)].all fun e => [(1,5),(5,1)].all fun f =>
      let u := change seed e
      contact seed e && contact seed f && contact u f &&
        change u f == change (change seed f) e && (covers (change u f) tied).isEmpty)
    = true := by decide +kernel

-- All eight participants remain active. Removing an edge's endpoints leaves
-- the six slots passed to covers. All vertex lists are sorted.
def base8 := change (change seed (1,3)) (2,6)
def input8 (t : Bool) := if t then change base8 (2,0) else base8
def view8 (t : Bool) :=
  let w := input8 t
  (w.getD 3 0,w.getD 5 0,w.map (positive (w.getD 3 0)),w.map (positive (w.getD 5 0)))
def blocked8 (t : Bool) := (covers (input8 t) [0,1,2,4,6,7]).isEmpty
def bit8 (t : Bool) := contact (change (input8 t) (0,3)) (3,6)
def count8 (w : List Nat) :=
  ([1,2,3,4,5,6,7] : List Nat).foldl (fun n i =>
    if contact w (0,i) then n + (covers w ([1,2,3,4,5,6,7].erase i)).length else n) 0

theorem fullBlind :
    ¬ (∃ d : {y // ∃ x, view8 x = y} → Bool, ∀ x, d ⟨view8 x,x,rfl⟩ = blocked8 x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by decide +kernel : blocked8 true ≠ blocked8 false)
    (h _ _ (by decide +kernel : view8 true = view8 false))

theorem fullMinimum {Y : Type} (r : Bool → Y) :
    (∃ d : {y // ∃ x, (view8 x,r x) = y} → Bool,
       ∀ x, d ⟨(view8 x,r x),x,rfl⟩ = blocked8 x) ↔ r true ≠ r false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by decide +kernel : blocked8 true ≠ blocked8 false)
      (h _ _ (Prod.ext (by decide +kernel : view8 true = view8 false) e))
  · intro h x y e
    have k := congrArg Prod.snd e
    change r x = r y at k
    cases x <;> cases y <;> simp_all

theorem fullProbe : (contact seed (1,3) && contact (change seed (1,3)) (2,6) &&
    contact base8 (2,0) && [false,true].all (fun t =>
      let w := input8 t
      contact w (3,5) && contact w (0,3) && contact (change w (0,3)) (0,3) &&
      change (change w (0,3)) (0,3) == w && bit8 t == blocked8 t) &&
    count8 base8 == 14 && count8 (input8 true) == 20 &&
    count8 (change base8 (3,5)) == 0 &&
    count8 (change (input8 true) (3,5)) == 2) = true := by decide +kernel

theorem fullAttains :
    ∃ d : {y // ∃ x, (view8 x,bit8 x) = y} → Bool,
       ∀ x, d ⟨(view8 x,bit8 x),x,rfl⟩ = blocked8 x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have h : ∀ t, bit8 t = blocked8 t := by decide +kernel
  exact (h x).symm.trans ((congrArg Prod.snd e).trans (h y))

def runOK : List Nat → List Edge → Bool
  | _, [] => true
  | w, e::es => contact w e && runOK (change w e) es
def rotWord : List Edge := [(4,5),(5,0),(0,2),(0,7),(2,6)]
def rotate (i : Nat) := ([2,1,4,3,0,5,6,7] : List Nat).getD i 0
def aut (w : List Nat) (f : Nat → Nat) :=
  (List.range 8).all fun i => (List.range 8).all fun j =>
    contact w (i,j) == contact w (f i,f j)
theorem triangle :
    (let w := rotWord.foldl change seed
     runOK seed rotWord && aut w rotate && (List.range 8).all
       (fun i => rotate (rotate (rotate i)) == i) &&
     rotate 0 == 2 && rotate 2 == 4 && rotate 4 == 0 &&
     (covers w active).length == 6 && excluded w active == [(0,2),(0,4),(2,4)] &&
     resolving w active == [(0,2),(2,0),(0,4),(4,0),(2,4),(4,2)]) = true := by
  decide +kernel

def fullWord : List Edge := [(0,1),(3,1),(1,7)]
def swap8 (i : Nat) := ([7,1,4,3,2,6,5,0] : List Nat).getD i 0
theorem fullTie : (let w := fullWord.foldl change seed
    runOK seed fullWord && aut w swap8 &&
    (List.range 8).all (fun i => swap8 (swap8 i) == i) && count8 w == 4 &&
    swap8 0 == 7 && swap8 6 == 5 &&
    ((edges w (List.range 8)).filter fun e =>
      count8 (change w e) == 0) == [(0,6),(5,7)]) = true := by decide +kernel

-- A fixed sequence of guarded attempts. A silent attempt makes no write.
def tryEdge (w : List Nat) (e : Edge) := if contact w e then change w e else w
def gate : List Edge := [(6,0),(0,5),(6,0),(0,3),(3,5),(0,3)]
theorem controlled :
    (gate.foldl tryEdge base8 = change base8 (3,5) ∧
     gate.foldl tryEdge (input8 true) = input8 true ∧
     blocked8 false = true ∧ blocked8 true = false) := by decide +kernel
-- General contact logic, with the four supplied positive links ab, xa, xb, yb.
-- x becomes x + h y temporarily, h = xy. The effect on b is recorded
-- in the original four coordinates, here restricted to its changes by a,x,y.
theorem switch (h : Bool) :
    let first := (true != (h && true))
    let second := (true != true) != (first && true)
    (second = !h) ∧ (first != second) = false ∧ (first && h) = false := by
  cases h <;> decide

-- No anonymous deterministic choice of one member of a 3-cycle.
theorem noFixedEdge {E : Type} (turn : E → E) (x y z : E)
    (xy : turn x = y) (yz : turn y = z) (zx : turn z = x)
    (p : x ≠ y) (q : y ≠ z) (r : z ≠ x) :
    ¬ ∃ e, (e=x ∨ e=y ∨ e=z) ∧ turn e = e := by
  rintro ⟨e, h, eq⟩
  rcases h with h|h|h
  · subst e; exact p (eq.symm.trans xy)
  · subst e; exact q (eq.symm.trans yz)
  · subst e; exact r (eq.symm.trans zx)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms disjoint
#print axioms passive
#print axioms echo
#print axioms criterion
#print axioms bothDirections
#print axioms intersectBridge
#print axioms collision
#print axioms minimum
#print axioms actualProbe
#print axioms attaining
#print axioms separates
#print axioms adequate
#print axioms decisive
#print axioms symmetricTie
#print axioms noCandidate
#print axioms competing
#print axioms bothAtOnce
#print axioms fullBlind
#print axioms fullMinimum
#print axioms fullProbe
#print axioms fullAttains
#print axioms triangle
#print axioms fullTie
#print axioms controlled
#print axioms switch
#print axioms noFixedEdge
end Exclusion
