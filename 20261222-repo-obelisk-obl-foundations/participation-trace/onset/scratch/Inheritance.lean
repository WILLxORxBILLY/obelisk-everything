import Obelisk
import Previous
import Succession
import Roles
open Reconstruction
namespace Inheritance
variable {V : Type} [DecidableEq V] {G H : Graph V}

-- A relational test for full binary row rank. It is invariant under renaming.
def Add {W : Type} (f : (W → Bool) → Bool) :=
  ∀ x y, f (fun i => x i ^^ y i) = (f x ^^ f y)
def Full {W : Type} (r : Rel W) :=
  ∀ w : W → Bool, ∃ f, Add f ∧ ∀ i, f (r i) = w i

theorem shuffle (a b c d : Bool) :
    ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem addChange (e : Move G) (x y : V → Bool) :
    Roles.change e (fun i => x i ^^ y i) =
    fun i => Roles.change e x i ^^ Roles.change e y i := by
  funext i
  by_cases h : i = e.dst
  · simp only [Roles.change,h,ite_true]; exact shuffle _ _ _ _
  · simp only [Roles.change,ite_eq_right h]

theorem push (e : Move G) (h : Full G.edge) : Full (turn G.edge e) := by
  intro w
  obtain ⟨f,linear,read⟩ := h (Roles.change e w)
  refine ⟨fun x => f (Roles.change e x), fun x y => ?_,fun i => ?_⟩
  · dsimp only; rw [addChange,linear]
  · dsimp only; rw [Roles.transport,Roles.twice]
    by_cases eq : i = e.dst
    · subst i
      simp only [Roles.raw,ite_true]
      unfold Roles.joined
      rw [linear,read,read]
      simp [Roles.change,distinct e]
    · simp [Roles.raw,eq,read,Roles.change]

theorem stable (e : Move G) (update : H.edge = turn G.edge e) :
    Full H.edge ↔ Full G.edge := by
  constructor
  · intro h
    have ok : H.edge e.src e.dst = true := by simp [update,turn,distinct e,G.loop,e.ok]
    have hh := push (⟨e.src,e.dst,ok⟩ : Move H) h
    have back : turn H.edge (⟨e.src,e.dst,ok⟩ : Move H) = G.edge := by
      change turn H.edge e = G.edge
      rw [update,Implicit.twostep G.edge G.loop]
    rwa [back] at hh
  · intro h
    rw [update]
    exact push e h

omit [DecidableEq V] in
theorem rename {W : Type} (r : Rel V) (s : Rel W)
    (p : W → V) (q : V → W) (inv : ∀ w, q (p w) = w)
    (eq : ∀ i j, s i j = r (p i) (p j)) (right : ∀ v, p (q v) = v) (hr : Full r) :
    Full s := by
  intro w
  obtain ⟨f,linear,read⟩ := hr (fun i => w (q i))
  refine ⟨fun x => f (fun j => x (q j)),fun x y => linear _ _,fun i => ?_⟩
  simp [eq,right,read,inv]

-- A macro step uses the turn on roles. The concrete birth/copy/removal
-- simulation and the condition for the copy are checked separately.
inductive Later : Graph V → Graph V → Prop where
  | now (g : Graph V) : Later g g
  | next {g h k : Graph V} (past : Later g h) (e : Move h)
      (eq : k.edge = turn h.edge e) : Later g k

theorem allLater (h : Later G H) : Full H.edge ↔ Full G.edge := by
  induction h with
  | now => exact Iff.rfl
  | next _ e eq ih => exact (stable e eq).trans ih

abbrev N := Fin 6
abbrev M := Fin 7
def table {n : Nat} (ns : List Nat) (x y : Fin n) : Bool :=
  (ns[x.val]!).testBit y.val
def seed (b : Bool) : Graph N :=
  ⟨table (if b then [6,13,59,22,12,4] else [2,61,50,18,14,6]),
   by revert b; decide +kernel,by revert b; decide +kernel⟩
def fire (b : Bool) : Move (seed b) :=
  ⟨if b then 1 else 2,if b then 2 else 1,by cases b <;> decide +kernel⟩
def base : Graph N := ⟨table [2,13,50,18,12,4],by decide +kernel,by decide +kernel⟩
def grown (b : Bool) : Graph M :=
  ⟨table (if b then [2,77,50,18,12,4,2] else [2,13,114,18,12,4,4]),
   by revert b; decide +kernel,by revert b; decide +kernel⟩
def copyMove (b : Bool) : Move (grown b) := ⟨1,0,by cases b <;> decide +kernel⟩
def final (b : Bool) : Graph N :=
  ⟨table (if b then [38,25,9,6,2,1] else [6,57,9,6,2,2]),
   by revert b; decide +kernel,by revert b; decide +kernel⟩
-- Same underlying event, under reflection. The two different caller choices
-- in the common starting coordinates are 0 -> 1 and 5 -> 2.
def mirror (x : N) : N := [5,2,1,4,3,0][x.val]!
theorem sameOpening :
    (∀ x, mirror (mirror x) = x) ∧
    (∀ x y, (seed true).edge x y = (seed false).edge (mirror x) (mirror y)) ∧
    mirror (fire true).src = (fire false).src ∧ mirror (fire true).dst = (fire false).dst ∧
    mirror 5 = 0 ∧ mirror 2 = 1 := by decide +kernel

def lost (b : Bool) := ¬ ∃ w, LocalReturn.Quiet (seed b).edge 0 w

theorem oldProjection (b : Bool) :
    turn (seed b).edge (fire b) = base.edge := by
  funext x y
  revert b x y
  decide +kernel

theorem cause (b : Bool) : lost b ↔ b = true := by
  have changed : turn (seed b).edge (fire b) ≠ (seed b).edge := by
    rw [oldProjection]
    intro eq
    have bad := congrFun (congrFun eq (if b then 0 else 4)) (if b then 2 else 1)
    cases b <;> contradiction
  have quiet : LocalReturn.Quiet (turn (seed b).edge (fire b)) 0 1 := by
    rw [oldProjection]; unfold LocalReturn.Quiet; decide +kernel
  exact (LocalReturn.return_iff (fire b) changed quiet).trans (by cases b <;> decide +kernel)

-- Branches of futures/rule.py, evaluated on actors' pre-turn contacts.
inductive Birth where | none | leaf | fork deriving DecidableEq
def birth {n : Nat} {g : Graph (Fin n)} (e : Move g) : Birth :=
  let xs := List.finRange n
  let l := fun i => i != e.dst && g.edge e.src i
  let r := fun i => i != e.src && g.edge e.dst i
  let d := (xs.filter l).length
  if d = 1 then .leaf
  else if d = 2 then
    if (xs.filter r).length = 1 && xs.all (fun i => !r i || l i) then .fork
    else if (xs.filter (fun i => l i || r i)).length ≥ 4 then .leaf else .none
  else .none

theorem activation :
    ∀ b, birth (fire b) = .leaf ∧
    (∀ x y : N, (grown b).edge x.castSucc y.castSucc = base.edge x y) ∧
    (∀ x : N, (grown b).edge 6 x.castSucc = decide (x = (fire b).src)) ∧
    birth (rev (copyMove b)) = .none ∧ birth (copyMove b) = .none := by
  decide +kernel

theorem caller (b : Bool) : LocalReturn.Quiet (grown b).edge 0 1 := by
  unfold LocalReturn.Quiet
  revert b
  decide +kernel

def kept (i : N) : M := if i = 0 then 0 else i.succ
theorem handoff (b : Bool) :
    Succession.Twins (turn (grown b).edge (copyMove b)) 1 0 ∧
    (∀ x y, (final b).edge x y =
      turn (grown b).edge (copyMove b) (kept x) (kept y)) := by
  constructor
  · apply Succession.copy (copyMove b)
    intro z hz
    cases he : (grown b).edge (copyMove b).dst z with
    | false => rfl
    | true => exact False.elim (hz ((caller b).2 _ he))
  · revert b; decide +kernel

-- Explicit witnesses for binary independence and dependence.
def plus (f g : (N → Bool) → Bool) := fun x => f x ^^ g x
def pick (k : N) (c : Bool) := fun x : N → Bool => x k && c
theorem combine {f g : (N → Bool) → Bool} (hf : Add f) (hg : Add g) : Add (plus f g) := by
  intro x y
  unfold plus
  rw [hf,hg,shuffle]
theorem sample (k : N) (c : Bool) : Add (pick k c) := by
  intro x y
  simp only [pick]
  cases c <;> simp

def decode (w : N → Bool) :=
  plus (plus (plus (pick 0 (w 5)) (pick 1 (w 4)))
    (plus (pick 2 (w 3 ^^ w 4)) (pick 3 (w 2 ^^ w 5))))
    (plus (pick 4 (w 1 ^^ w 2)) (pick 5 (w 0 ^^ w 3)))

theorem positive : Full (final true).edge := by
  intro w
  refine ⟨decode w, ?_, ?_⟩
  · unfold decode
    repeat' first | apply combine | apply sample
  · have key : ∀ a b c d e f : Bool, ∀ i : N,
        decode (fun j => [a,b,c,d,e,f][j.val]!) ((final true).edge i) =
          [a,b,c,d,e,f][i.val]! := by decide +kernel
    have eq : (fun j : N => [w 0,w 1,w 2,w 3,w 4,w 5][j.val]!) = w := by
      funext j
      match j with
      | ⟨0,_⟩ | ⟨1,_⟩ | ⟨2,_⟩ | ⟨3,_⟩ | ⟨4,_⟩ | ⟨5,_⟩ => rfl
    intro i
    have h := key (w 0) (w 1) (w 2) (w 3) (w 4) (w 5) i
    rw [eq] at h
    exact h.trans (congrFun eq i)

theorem negative : ¬ Full (final false).edge := by
  intro h
  obtain ⟨f,_,r⟩ := h (fun x => decide (x = 4))
  have same : (final false).edge 4 = (final false).edge 5 := by funext j; revert j; decide +kernel
  have bad : true = false := (r 4).symm.trans ((congrArg f same).trans (r 5))
  contradiction

structure Run where
  choice : Bool
  present : Graph N
  legal : Later (final choice) present

def start (b : Bool) : Run := ⟨b,final b,.now _⟩
def goal (r : Run) := lost r.choice
def reading (r : Run) := Full r.present.edge

theorem intrinsic (r : Run) : reading r ↔ goal r := by
  unfold reading goal
  rw [cause,allLater r.legal]
  cases r.choice <;> simp [positive,negative]

theorem recovery : Reads reading goal := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro i j h
  exact propext ((intrinsic i).symm.trans ((iff_of_eq h).trans (intrinsic j)))

-- With no entrant the same contact and identical six old rows reach
-- the copy and contraction. Test even the entire common graph before that.
def old (r : Run) := turn (seed r.choice).edge (fire r.choice)

theorem minimum :
    (¬ Reads old goal) ∧ (∀ {R : Type} (f : Run → R),
    Reads (fun r => (old r,f r)) goal ↔
    ∀ i j, f i = f j → reading i = reading j) ∧ Reads reading goal := by
  have const (i j : Run) : old i = old j :=
    (oldProjection i.choice).trans (oldProjection j.choice).symm
  refine ⟨?_,?_,recovery⟩
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro bad
    have z := bad _ _ (const (start true) (start false))
    change lost true = lost false at z
    exact Bool.noConfusion ((cause false).mp (z ▸ (cause true).mpr rfl))
  · intro R f
    rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    constructor
    · intro h i j a
      exact propext ((intrinsic i).trans
        ((iff_of_eq (h i j (Prod.ext (const i j) a))).trans (intrinsic j).symm))
    · intro h i j a
      exact propext ((intrinsic i).symm.trans
        ((iff_of_eq (h i j (congrArg Prod.snd a))).trans (intrinsic j)))

-- Reusable anonymous tests on the two completed outputs. SameFuture
-- quantifies over later additions of arbitrary tests, distinct from Later.
abbrev Test := Graph N → Prop
def detects (_ : Unit) (t : Test) := t (final true) ≠ t (final false)
theorem panel (s t : Test → Prop) :
    ObeliskSearch.SameFuture detects s t ↔
    (ObeliskSearch.Hit (detects ()) s ↔ ObeliskSearch.Hit (detects ()) t) := by
  have irr : ObeliskSearch.Irredundant detects :=
    fun _ _ neq => False.elim (neq (Subsingleton.elim _ _))
  rw [ObeliskSearch.memory_iff irr]
  exact ⟨fun h => h (),fun h _ => h⟩

theorem detectsRank : detects () (fun g => Full g.edge) := by
  intro h
  exact negative ((iff_of_eq h).mp positive)
end Inheritance
#print axioms Inheritance.shuffle
#print axioms Inheritance.addChange
#print axioms Inheritance.push
#print axioms Inheritance.stable
#print axioms Inheritance.rename
#print axioms Inheritance.allLater
#print axioms Inheritance.sameOpening
#print axioms Inheritance.oldProjection
#print axioms Inheritance.cause
#print axioms Inheritance.activation
#print axioms Inheritance.caller
#print axioms Inheritance.handoff
#print axioms Inheritance.combine
#print axioms Inheritance.sample
#print axioms Inheritance.positive
#print axioms Inheritance.negative
#print axioms Inheritance.intrinsic
#print axioms Inheritance.recovery
#print axioms Inheritance.minimum
#print axioms Inheritance.panel
#print axioms Inheritance.detectsRank

namespace InterruptedTransfer
open Reconstruction
-- Finite census supplies five ambiguous current readings and the
-- following event's degree-one count on the two possible histories.
abbrev Case := Fin 5 × Bool
def nextLeaves (c : Case) : Nat :=
  if c.2 then [0,2,1,1,1][c.1.val]! else [2,0,0,2,2][c.1.val]!

theorem delayed :
    (¬ Reads (fun c : Case => c.1) Prod.snd) ∧
    Reads (fun c : Case => (c.1,decide (nextLeaves c = nextLeaves (c.1,true)))) Prod.snd := by
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    exact Bool.noConfusion (h (0,true) (0,false) rfl)
  · rintro ⟨x,b⟩ ⟨y,c⟩; revert x b y c; decide +kernel

theorem threeValues {R : Type} (f : Nat → R)
    (h : Reads (fun c : Case => (c.1, f (nextLeaves c))) Prod.snd) :
    f 0 ≠ f 1 ∧ f 0 ≠ f 2 ∧ f 1 ≠ f 2 := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at h
  exact ⟨fun eq => Bool.noConfusion (h (2,false) (2,true) (Prod.ext rfl eq)),
    fun eq => Bool.noConfusion (h (0,true) (0,false) (Prod.ext rfl eq)),
    fun eq => Bool.noConfusion (h (3,true) (3,false) (Prod.ext rfl eq))⟩

theorem threeAttain :
    Reads (fun c : Case => (c.1, (Fin.ofNat 3 (nextLeaves c)))) Prod.snd := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨x,b⟩ ⟨y,c⟩; revert x b y c; decide +kernel
end InterruptedTransfer
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms InterruptedTransfer.delayed
#print axioms InterruptedTransfer.threeValues
#print axioms InterruptedTransfer.threeAttain

namespace Inheritance
open Reconstruction LocalReturn

-- A stronger fixed-population control. The two initial graphs also agree.
def openMove (b : Bool) : Move base :=
  ⟨(fire b).src,(fire b).dst, by cases b <;> decide +kernel⟩

theorem reverseOpening (b : Bool) :
    (seed b).edge = turn base.edge (openMove b) := by
  funext x y
  revert b x y
  decide +kernel

def two (b : Bool) : Snapshot N where
  log := [⟨(seed b),(fire b).src,base.edge ≠ (seed b).edge⟩,
    ⟨base,(openMove b).src,(seed b).edge ≠ base.edge⟩]
  now := base
  valid := LocalReturn.Run.next
    (LocalReturn.Run.next (LocalReturn.Run.start _) (openMove b) (reverseOpening b))
    (fire b) (oldProjection b).symm
  u := 0
  v := 1
  incoming := by unfold Quiet; decide +kernel

theorem actualGap (b : Bool) : gap (two b) ↔ b = true := by
  have diff : base.edge ≠ (seed b).edge := by
    intro eq
    have bad := congrFun (congrFun eq (if b then 0 else 4)) (if b then 2 else 1)
    cases b <;> contradiction
  rw [gap, monitor (two b).valid (two b).incoming]
  cases b <;> simp [flag,two,openMove,fire,diff,Ne.symm diff]

theorem fixedLoss :
    (¬ Reads (fun b => report (two b)) (fun b => gap (two b))) ∧
    Reads (fun b => (report (two b),Full (final b).edge)) (fun b => gap (two b)) := by
  have diff (b : Bool) : base.edge ≠ (seed b).edge := by
    intro eq
    have bad := congrFun (congrFun eq (if b then 0 else 4)) (if b then 2 else 1)
    cases b <;> contradiction
  have h : report (two true) = report (two false) := by
    simp [report,two,diff,Ne.symm (diff true),Ne.symm (diff false)]
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro e
    have bad := e true false h
    exact Bool.noConfusion ((actualGap false).mp ((iff_of_eq bad).mp ((actualGap true).mpr rfl)))
  · intro i j same
    have eq : Full (final i).edge = Full (final j).edge := congrArg Prod.snd same
    cases i <;> cases j <;> simp_all [positive,negative]
end Inheritance
#print axioms Inheritance.reverseOpening
#print axioms Inheritance.actualGap
#print axioms Inheritance.fixedLoss
