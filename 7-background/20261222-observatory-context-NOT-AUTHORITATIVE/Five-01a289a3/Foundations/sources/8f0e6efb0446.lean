import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff

namespace Initiation
def Rec {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {v // ∃ x, r x = v} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

-- A bare two-point difference has a reversing symmetry.
theorem bare :
    (∃ a b : Bool, a ≠ b) ∧
    (∀ a b : Bool, a ≠ b ↔ (!a) ≠ (!b)) ∧
    ¬ ∃ select : Bool → Bool, (∀ a, select (!a) = select a) ∧
      (∀ a, select (!a) ≠ select a) := by
  refine ⟨⟨false,true,by decide⟩,by decide,?_⟩
  rintro ⟨_,h,k⟩
  exact k true (h true)

-- The same difference is compatible with silence and with an actual exchange.
theorem silence :
    ∃ quiet active : Bool → Bool → Prop,
    (∀ x y, quiet x y → x ≠ y) ∧ (∀ x y, active x y → x ≠ y) ∧
    (∀ x y, quiet x y ↔ quiet (!x) (!y)) ∧
    (∀ x y, active x y ↔ active (!x) (!y)) ∧
    (¬ ∃ x y, quiet x y) ∧ (∀ x, ∃ y, active x y) := by
  exact ⟨fun _ _ => False,fun x y => x ≠ y,by decide⟩

-- code is any descriptor of a directed presentation. Compare both
-- presentations. Strict comparison gives a section and so does its converse.
def face {E : Type} (rev : E → E) (code : E → Nat) (e : E) :=
  (code e,code (rev e))
theorem orientable {E : Type} (rev : E → E) (inv : ∀ e, rev (rev e) = e)
    (code : E → Nat) :
    (∃ f : Nat × Nat → Bool, ∀ e, f (face rev code e) ≠ f (face rev code (rev e))) ↔
    ∀ e, code e ≠ code (rev e) := by
  constructor
  · rintro ⟨f,h⟩ e eq
    apply h e
    simp [face,inv,eq.symm]
  · intro h
    refine ⟨fun p => decide (p.1 < p.2),fun e => ?_⟩
    have n := h e
    simp only [face,inv]
    rcases Nat.lt_or_gt_of_ne n with a | a
    · simp [a,Nat.not_lt_of_ge (Nat.le_of_lt a)]
    · simp [a,Nat.not_lt_of_ge (Nat.le_of_lt a)]

-- The physical order is an independent target, even for unequal ends.
theorem directionCost {R T : Type} (record : Bool → R)
    (same : record false = record true) (tag : Bool → T) :
    Rec (fun b => (record b,tag b)) id ↔ tag false ≠ tag true := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact Bool.false_ne_true (h false true (Prod.ext same e))
  · intro n a b eq
    have k := congrArg Prod.snd eq
    cases a <;> cases b
    · rfl
    · exact False.elim (n k)
    · exact False.elim (n k.symm)
    · rfl

-- Full future tests on the two disjoint offered moves.
open ObeliskSearch
def test (m n : Bool) := m = n
def permitted (b : Bool) := fun m => b = m
theorem future (b c : Bool) :
    SameFuture test (permitted b) (permitted c) ↔ b = c := by
  have irr : Irredundant test := fun _ j h => ⟨j,rfl,fun k => h k⟩
  rw [memory_iff irr]
  constructor
  · intro h
    obtain ⟨j,u,v⟩ := (h b).mp ⟨b,rfl,rfl⟩
    unfold test at *
    unfold permitted at *
    grind
  · rintro rfl i
    rfl
#print axioms bare
#print axioms silence
#print axioms orientable
#print axioms directionCost
#print axioms future
end Initiation

namespace Initiation
-- A=0 X=1 Y=2 B=3 D=4 E=5 F=6 P=7 Q=8 R=9 S=10 T=11
abbrev Site := Fin 12
def seed : List (List Nat) :=
  [[1,2,7],[0,2,3],[0,1,3,8,9,10,11],[1,2,7],[5,6,9,10],[4,6,9,11],
   [4,5,10,11],[0,3,8],[2,7,9,10,11],[2,4,5,8,10,11],[2,4,6,8,9,11],[2,5,6,8,9,10]]
def adj (i : Nat) := seed[i]?.getD []
def touches (a i : Nat) := (adj a).contains i
def sides (a b c i : Nat) :=
  if i == b || i == c then (adj a).filter (fun j => j != b && j != c)
  else if touches a i then [b,c] else []
def after (a b c i : Nat) :=
  (sides a b c i).foldl (fun xs j => if xs.contains j then xs.erase j else j::xs) (adj i)
def insertN {α : Type} [LE α] [DecidableLE α] (x : α) : List α → List α
  | [] => [x]
  | a :: l => if x ≤ a then x::a::l else a::insertN x l
def sorted {α : Type} [LE α] [DecidableLE α] (l : List α) := l.foldr insertN []
def before (i : Nat) := sorted ((adj i).map fun k => (adj k).length)
def afterTwo (a b c i : Nat) :=
  sorted ((after a b c i).map fun k => (after a b c k).length)
def third (i : Nat) := sorted ((adj i).map before)
def legal (a b c : Nat) := b < c && touches a b && touches a c
def active (a b c : Nat) :=
  afterTwo a b c 0 != afterTwo a b c 1
def faithful (a b c : Nat) :=
  afterTwo a b c 4 == afterTwo a b c 5 && afterTwo a b c 5 == afterTwo a b c 6
set_option maxRecDepth 12000
set_option maxHeartbeats 18000000

theorem depth :
    before 0 = [3,3,7] ∧ before 1 = before 0 ∧ before 3 = before 0 ∧
    third 0 ≠ third 1 ∧ third 0 = third 3 ∧
    third 4 = third 5 ∧ third 5 = third 6 ∧
    afterTwo 8 2 7 0 = [3,4,6] ∧ afterTwo 8 2 7 1 = [3,3,4] ∧
    afterTwo 8 2 7 3 = [3,4,6] := by decide

-- An actor leaving A and X alone has only one way to influence
-- the asymmetric part of their two neighbourhoods.
theorem onlyActor : ∀ i : Site,
    (touches i 0 = false ∧ touches i 1 = false ∧
      (touches i 7 = true ∨ touches i 3 = true)) ↔ i = 8 := by decide

-- Enumerate unordered pairs in Q's actual neighbourhood.
def pairs (xs : List Nat) :=
  xs.flatMap fun i => (xs.filter (fun j => i < j)).map (fun j => (i,j))
def options := pairs (adj 8)
theorem recipients :
    options.length = 10 ∧
    (options.all fun t => active 8 t.1 t.2) = true ∧
    (options.filter fun t => faithful 8 t.1 t.2) = [(2,7)] := by decide

-- Replay all 106 raw exchanges. Check a necessary subset of the
-- fidelity constraints. D, E and F cannot be changed by the ten Q moves.
def triples := (List.range 12).flatMap fun a => (pairs (adj a)).map fun p => (a,p)
def qualifying := triples.filter fun t =>
  !touches t.1 0 && !touches t.1 1 && active t.1 t.2.1 t.2.2 &&
  faithful t.1 t.2.1 t.2.2
theorem rawUnique : triples.length = 106 ∧ qualifying = [(8,2,7)] := by decide

-- The Y,P swap takes the first side to the second off X.
def swap (i : Nat) := if i == 2 then 7 else if i == 7 then 2 else i
theorem witness :
    (∀ i : Site, (i.val ≠ 2 ∧ i.val ≠ 7 ∧ touches i 2 ≠ touches i 7) ↔
        (i.val = 1 ∨ i.val = 9 ∨ i.val = 10 ∨ i.val = 11)) ∧
    (∀ i j : Site, i ≠ 1 → j ≠ 1 →
        touches i j = (after 8 2 7 (swap i)).contains (swap j)) ∧
    touches 1 2 = true ∧ touches 1 7 = false := by decide
#print axioms depth
#print axioms onlyActor
#print axioms recipients
#print axioms rawUnique
#print axioms witness
end Initiation

namespace Initiation
-- false,false,false means no spurious separation. Each other
-- possible row singles out exactly one of D,E,F.
abbrev Case := Fin 4
def breaks (u : Case) (j : Fin 3) : Bool := u.val != 0 && u.val != j.val + 1
def real (t : Nat × Nat) :=
  let a := afterTwo 8 t.1 t.2 4
  let b := afterTwo 8 t.1 t.2 5
  let c := afterTwo 8 t.1 t.2 6
  (a != b, a != c, b != c)
def pat (u : Case) := (breaks u 0, breaks u 1, breaks u 2)
theorem patterns :
    options.map real = ([0,1,2,3,1,2,3,3,2,1] : List Case).map pat := by decide

def wanted (u : Case) := u == 0
theorem peerCost :
    (∀ j : Fin 3, ¬ Rec (fun u => breaks u j) wanted) ∧
    (∀ i j : Fin 3, i ≠ j → Rec (fun u => (breaks u i,breaks u j)) wanted) := by
  unfold Rec
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  decide

-- The visible corner is the recipient that carries all three spokes.
-- Link it to the unique outside vertex incident to exactly one recipient.
def corner (lit : Bool) := if lit then 7 else 2
def cornerRead (lit : Bool) := touches 1 (corner lit)
theorem exteriorCost :
    ¬ Rec (fun _ : Bool => ()) id ∧ Rec cornerRead id ∧
      (∀ b, cornerRead b = !b) := by
  unfold Rec
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  decide

-- Even an isolated oriented comparison need not produce a closed
-- continuation policy. Identical readings impose identical future tests.
theorem openingCost {T : Type} (tag : Bool → T) :
    Rec (fun b => ((5 : Nat),tag b)) permitted ↔ tag false ≠ tag true := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have eq := h false true (Prod.ext rfl e)
    have y := congrFun eq false
    have n : permitted true false := y.mp rfl
    exact Bool.false_ne_true n.symm
  · intro ne a b e
    have k := congrArg Prod.snd e
    cases a <;> cases b
    · rfl
    · exact False.elim (ne k)
    · exact False.elim (ne k.symm)
    · rfl
#print axioms patterns
#print axioms peerCost
#print axioms exteriorCost
#print axioms openingCost
end Initiation

namespace Initiation
-- Shared links survive intersection. No premise about a preferred size.
theorem mandatory {I : Type} (admitted : (I → Prop) → Prop) (core extra : I → Prop)
    (shape : ∀ u, admitted u ↔ u = core ∨ u = fun i => core i ∨ extra i) :
    admitted core ∧ ∀ i, (∀ u, admitted u → u i) ↔ core i := by
  have h := (shape core).mpr (Or.inl rfl)
  refine ⟨h,fun i => ⟨fun all => all core h,?_⟩⟩
  intro hi u hu
  rcases (shape u).mp hu with rfl | rfl
  · exact hi
  · exact Or.inl hi

-- The two possible endpoints give different pairing answers. YP
-- is the Boolean tag, absent for the short endpoint and present for the long one.
theorem endpointCost {T : Type} (tag : Bool → T) :
    Rec (fun b => ((true,(27 : Nat)), tag b)) (fun b => !b) ↔
      tag false ≠ tag true := by
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact Bool.false_ne_true (h false true (Prod.ext rfl e)).symm
  · intro ne a b e
    have k := congrArg Prod.snd e
    cases a <;> cases b
    · rfl
    · exact False.elim (ne k)
    · exact False.elim (ne k.symm)
    · rfl
#print axioms mandatory
#print axioms endpointCost
end Initiation
