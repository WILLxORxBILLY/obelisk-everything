import Obelisk
import Reconstruction
open ObeliskSearch
namespace Trajectory
abbrev Word := List Bool
abbrev Reads {X R T : Type} (r : X → R) (t : X → T) :=
  ∃ d : {y // ∃ x, r x = y} → T, ∀ x, d ⟨r x,x,rfl⟩ = t x
-- The target is a binary property of a promised input. A probe asks whether
-- an observation word is possible. Probe support is additional access.
def sep (L : Bool → Word → Prop) (_ : Unit) (w : Word) := L true w ≠ L false w
def panel (L : Bool → Word → Prop) (S : Word → Prop) (b : Bool) :=
  fun w : {w // S w} => L b w.val

theorem panel_criterion (L : Bool → Word → Prop) (S : Word → Prop) :
    Reads (panel L S) id ↔ Hit (sep L ()) S := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    apply Classical.byContradiction
    intro no
    have e : panel L S true = panel L S false := by
      funext w
      apply Classical.byContradiction
      exact fun ne => no ⟨w.val,ne,w.property⟩
    have bad : true = false := h true false e
    contradiction
  · rintro ⟨w,ne,ok⟩ i j he
    cases i <;> cases j
    · rfl
    · exact False.elim (ne (congrFun he.symm ⟨w,ok⟩))
    · exact False.elim (ne (congrFun he ⟨w,ok⟩))
    · rfl

-- Reusable probe records, where arbitrary later probes may be added.
theorem reusable (L : Bool → Word → Prop) (S T : Word → Prop) :
    SameFuture (sep L) S T ↔ (Reads (panel L S) id ↔ Reads (panel L T) id) := by
  have irr : Irredundant (sep L) := by
    intro i j ne
    exact False.elim (ne (Subsingleton.elim _ _))
  rw [memory_iff irr,panel_criterion,panel_criterion]
  exact ⟨fun h => h (),fun h _ => h⟩

-- k is the number of compulsory initial changes. This model is supplied.
def accept : Nat → Word → Prop
  | 0,_ => True
  | _+1,[] => True
  | k+1,x::xs => x = true ∧ accept k xs
def observed (b : Bool) := accept (if b then 3 else 7)
def probe : Word := [true,true,true,false]

theorem short (k : Nat) (w : Word) (limit : w.length ≤ k) :
    accept k w ↔ ∀ x ∈ w, x = true := by
  induction w generalizing k with
  | nil => cases k <;> simp [accept]
  | cons a w ih =>
    cases k with
    | zero => simp at limit
    | succ k =>
      have n : w.length ≤ k := Nat.le_of_succ_le_succ limit
      simp [accept,ih k n]

theorem minimum :
    (∀ S : Word → Prop, (∀ w, S w → w.length ≤ 3) → ¬ Reads (panel observed S) id) ∧
    Reads (panel observed (fun w => w = probe)) id := by
  constructor
  · intro S h
    rw [panel_criterion]
    rintro ⟨w,ne,s⟩
    exact ne (propext ((short 3 w (h w s)).trans
      (short 7 w (Nat.le_trans (h w s) (by decide))).symm))
  · apply (panel_criterion _ _).mpr
    exact ⟨probe,by simp [sep,observed,probe,accept],rfl⟩

theorem common (k n : Nat) : accept k (List.replicate n true) := by
  induction n generalizing k with
  | zero => cases k <;> simp [accept]
  | succ n ih =>
    cases k <;> simp [List.replicate_succ,accept,ih]

theorem blind (L : Bool → Word → Prop) (h : L true = L false) :
    (¬ Reads L id) ∧ (∀ {R : Type} (r : Bool → R),
    Reads (fun b => (L b,r b)) id ↔ r true ≠ r false) := by
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro a
    have bad : true = false := a true false h
    contradiction
  · intro R r
    constructor
    · intro a he
      have bad : true = false := a true false (Prod.ext h he)
      contradiction
    · intro ne i j he
      have k : r i = r j := congrArg Prod.snd he
      cases i <;> cases j <;> simp_all
end Trajectory
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Trajectory.panel_criterion
#print axioms Trajectory.reusable
#print axioms Trajectory.short
#print axioms Trajectory.minimum
#print axioms Trajectory.common
#print axioms Trajectory.blind

namespace LocalReturn
open Reconstruction
variable {V : Type} [DecidableEq V] {G : Graph V}

def Quiet (r : Rel V) (x v : V) :=
  r x v = true ∧ ∀ w, r x w = true → w = v

theorem quiet_iff (e : Move G) :
    Quiet G.edge e.src e.dst ↔ turn G.edge e = G.edge := by
  constructor
  · rintro ⟨_,solo⟩
    have zero (y : V) (h : y ≠ e.dst) : G.edge e.src y = false := by
      cases hz : G.edge e.src y with
      | true => exact False.elim (h (solo y hz))
      | false => rfl
    funext x y
    by_cases xy : x = y
    · subst y
      simp [turn,G.loop]
    by_cases xb : x = e.dst
    · subst x
      simp [turn,xy,zero y (Ne.symm xy)]
    simp [turn,xy,xb,zero x xb]
  · intro h
    refine ⟨e.ok,fun w hw => ?_⟩
    apply Classical.byContradiction
    intro ne
    have z := congrFun (congrFun h e.dst) w
    cases he : G.edge e.dst w <;> simp [turn,Ne.symm ne,hw,he] at z

-- A new quiet actor must address the previous actor. Conversely, every
-- quiet actor addressing that actor has just become quiet, provided the
-- preceding turn changed the table.
theorem return_iff (e : Move G) (changed : turn G.edge e ≠ G.edge)
    {u v : V} (hq : Quiet (turn G.edge e) u v) :
    (¬ ∃ w, Quiet G.edge u w) ↔ v = e.src := by
  obtain ⟨uv,solo⟩ := hq
  have ab := distinct e
  have ua : turn G.edge e u e.src = G.edge u e.src := by
    by_cases z : u = e.src
    · subst u
      simp [turn,G.loop]
    simp [turn,z,ab,G.loop]
  by_cases ub : u = e.dst
  · subst u
    have ba := (G.symm _ _).trans e.ok
    have va := (solo _ (ua.trans ba)).symm
    refine ⟨fun _ => va,fun _ => ?_⟩
    rintro ⟨w,_,old⟩
    have aw := old _ ba
    apply changed
    apply (quiet_iff e).mp
    refine ⟨e.ok,fun y ay => ?_⟩
    apply Classical.byContradiction
    intro yb
    have by0 : G.edge e.dst y = false := by
      cases hy : G.edge e.dst y with
      | true =>
        rw [(old _ hy).trans aw.symm,G.loop] at ay
        contradiction
      | false => rfl
    have post : turn G.edge e e.dst y = true := by
      simp [turn,Ne.symm yb,ay,by0]
    have ya := (solo y post).trans va
    rw [ya,G.loop] at ay
    contradiction
  · have sw : turn G.edge e u e.dst = (G.edge u e.dst ^^ G.edge u e.src) := by
      simp [turn,ub,G.symm e.src u]
    constructor
    · intro fresh
      apply Classical.byContradiction
      intro va
      have off : G.edge u e.src = false := by
        cases hx : G.edge u e.src with
        | true => exact False.elim (va (solo _ (ua.trans hx)).symm)
        | false => rfl
      have same (w : V) : turn G.edge e u w = G.edge u w := by
        by_cases eq : u = w
        · subst w
          simp [turn,G.loop]
        simp [turn,eq,ub,G.symm e.src u,off]
      exact fresh ⟨v,(same v).symm.trans uv,fun w h => solo w ((same w).trans h)⟩
    · rintro rfl ⟨w,_,old⟩
      have prev := ua.symm.trans uv
      have aw := old _ prev
      have pos : G.edge u e.dst = true := by
        cases h : G.edge u e.dst with
        | true => rfl
        | false =>
          rw [h,prev] at sw
          exact False.elim (ab (solo _ sw).symm)
      exact ab (aw.trans (old _ pos).symm)
end LocalReturn
#print axioms LocalReturn.quiet_iff
#print axioms LocalReturn.return_iff

namespace LocalReturn
open Reconstruction
variable {V : Type} [DecidableEq V] {G H K : Graph V}

-- Even the destination of the intervening turn is unrestricted.
theorem other_actor (e : Move G) (u v : V) (away : e.src ≠ v) :
    Quiet (turn G.edge e) u v ↔ Quiet G.edge u v := by
  have ab := distinct e
  have ua : turn G.edge e u e.src = G.edge u e.src := by
    by_cases z : u = e.src
    · subst u
      simp [turn,G.loop]
    simp [turn,z,ab,G.loop]
  cases hx : G.edge u e.src with
  | true =>
    exact ⟨fun q => False.elim (away (q.2 _ (ua.trans hx))),
      fun q => False.elim (away (q.2 _ hx))⟩
  | false =>
    have ub : u ≠ e.dst := by
      intro eq
      rw [eq,G.symm,e.ok] at hx
      contradiction
    have same : turn G.edge e u = G.edge u := by
      funext w
      by_cases eq : u = w
      · subst w
        simp [turn,G.loop]
      simp [turn,eq,ub,G.symm e.src u,hx]
    simp only [Quiet,same]

inductive Away (v : V) : Graph V → Graph V → Prop where
  | refl (g : Graph V) : Away v g g
  | step {g h k : Graph V} (path : Away v g h) (e : Move h)
      (other : e.src ≠ v) (update : k.edge = turn h.edge e) : Away v g k

theorem persistence {v : V} (path : Away v H K) (u : V) :
    Quiet K.edge u v ↔ Quiet H.edge u v := by
  induction path with
  | refl => exact Iff.rfl
  | step _ e ne eq ih =>
    rw [eq,other_actor e _ _ ne,ih]

theorem delayed (e : Move G) (update : H.edge = turn G.edge e) (changed : H.edge ≠ G.edge)
    (path : Away e.src H K) (u : V) (hq : Quiet K.edge u e.src) :
    Quiet H.edge u e.src ∧ ¬ ∃ w, Quiet G.edge u w := by
  have post := (persistence path u).mp hq
  refine ⟨post,?_⟩
  rw [update] at post changed
  exact (return_iff e changed post).mpr rfl

end LocalReturn
#print axioms LocalReturn.other_actor
#print axioms LocalReturn.persistence
#print axioms LocalReturn.delayed

namespace LocalReturn
open Reconstruction
-- The first event changes the table and the second is a legal quiet event.
-- Even the entire current table, both endpoints of the first contact
-- (unordered), and the directed second contact are made available.
structure History (V : Type) [DecidableEq V] where
  before : Graph V
  first : Move before
  changed : turn before.edge first ≠ before.edge
  u : V
  v : V
  quiet : Quiet (turn before.edge first) u v

variable {V : Type} [DecidableEq V]
def visible (h : History V) :=
  (turn h.before.edge h.first, (fun x => x = h.first.src ∨ x = h.first.dst), h.u, h.v)
def born (h : History V) := ¬ ∃ w, Quiet h.before.edge h.u w
def back (h : History V) := decide (h.v = h.first.src)

theorem decode (h : History V) : born h ↔ back h = true := by
  simp only [born,back,decide_eq_true_eq]
  exact return_iff h.first h.changed h.quiet

-- The path 0--1--2--3 plus 02 on the left or 13 on the right.
abbrev P := Fin 4
def extra (i : Bool) (x y : P) : Bool :=
  (x.val+1 == y.val || y.val+1 == x.val) ||
    if i then (x == 0 && y == 2 || x == 2 && y == 0)
    else (x == 1 && y == 3 || x == 3 && y == 1)
def input (i : Bool) : Graph P :=
  ⟨extra i,(by revert i; decide +kernel),(by revert i; decide +kernel)⟩
def start (i : Bool) : Move (input i) :=
  ⟨if i then 1 else 2, if i then 2 else 1, (by cases i <;> decide +kernel)⟩
def trial (i : Bool) : History P where
  before := input i
  first := start i
  changed := by
    intro eq
    have h := congrFun (congrFun eq (if i then 0 else 3)) (if i then 2 else 1)
    cases i <;> contradiction
  u := 0
  v := 1
  quiet := by unfold Quiet; revert i; decide +kernel

theorem same : visible (trial true) = visible (trial false) := by
  apply Prod.ext
  · funext x y
    revert x y
    decide +kernel
  apply Prod.ext
  · funext x
    exact propext (or_comm (a := x = (1 : P)) (b := x = 2))
  rfl

theorem repair {R : Type} (r : History V → R) :
    Reads (fun h => (visible h,r h)) born ↔
    ∀ i j, visible i = visible j → r i = r j → back i = back j := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f i j he hr
    have e := f i j (Prod.ext he hr)
    have k := (decode i).symm.trans ((iff_of_eq e).trans (decode j))
    cases a : back i <;> cases b : back j <;> simp_all
  · intro f i j he
    have k := f i j (congrArg Prod.fst he) (congrArg Prod.snd he)
    exact propext ((decode i).trans (by rw [k]; exact (decode j).symm))

theorem minimum :
    (¬ Reads (visible (V := P)) born) ∧
    Reads (fun h : History P => (visible h,back h)) born := by
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro f
    have e := f _ _ same
    have t : born (trial true) := (decode _).mpr rfl
    have bad : false = true := (decode (trial false)).mp (e ▸ t)
    contradiction
  · exact (repair back).mpr (fun _ _ _ h => h)
end LocalReturn
#print axioms LocalReturn.decode
#print axioms LocalReturn.same
#print axioms LocalReturn.repair
#print axioms LocalReturn.minimum

namespace LocalReturn
open Reconstruction
variable {V : Type} [DecidableEq V]

-- Newest first. The audit log contains the old graph for the independent
-- target. The receiver only updates a flag on its own changing sends.
structure Entry (V : Type) where
  old : Graph V
  actor : V
  changed : Prop

inductive Run : List (Entry V) → Graph V → Prop where
  | start (g : Graph V) : Run [] g
  | next {g h : Graph V} {xs : List (Entry V)} (past : Run xs g)
      (e : Move g) (eq : h.edge = turn g.edge e) :
      Run (⟨g,e.src,h.edge ≠ g.edge⟩ :: xs) h

def flag (v : V) (xs : List (Entry V)) :=
  ∃ z ∈ xs, z.actor = v ∧ z.changed
def interrupted (u : V) (xs : List (Entry V)) :=
  ∃ z ∈ xs, ¬ ∃ w, Quiet z.old.edge u w

theorem monitor {xs : List (Entry V)} {h : Graph V} (past : Run xs h)
    {u v : V} (q : Quiet h.edge u v) :
    interrupted u xs ↔ flag v xs := by
  induction past with
  | start => simp [interrupted,flag]
  | @next g k ys prev e eq ih =>
    have split (z : Entry V) (p : Entry V → Prop) :
        (∃ w ∈ z :: ys, p w) ↔ p z ∨ ∃ w ∈ ys, p w := by
      constructor
      · rintro ⟨w,m,r⟩
        rcases List.mem_cons.mp m with h|h
        · subst w; exact Or.inl r
        · exact Or.inr ⟨w,h,r⟩
      · rintro (a|⟨w,m,r⟩)
        · exact ⟨z,List.mem_cons_self,a⟩
        · exact ⟨w,List.mem_cons_of_mem _ m,r⟩
    unfold interrupted flag
    rw [split,split]
    by_cases change : k.edge ≠ g.edge
    · by_cases sender : e.src = v
      · have fresh : ¬ ∃ w, Quiet g.edge u w := by
          rw [eq] at change q
          exact (return_iff e change q).mpr sender.symm
        exact ⟨fun _ => Or.inl ⟨sender,change⟩,fun _ => Or.inl fresh⟩
      · have same : Quiet g.edge u v := by
          rw [eq] at q
          exact (other_actor e _ _ sender).mp q
        have old : ∃ w, Quiet g.edge u w := ⟨v,same⟩
        simp only [old,not_true_eq_false,false_or,sender,false_and]
        exact ih same
    · have same := q
      rw [Classical.not_not.mp change] at same
      have old : ∃ w, Quiet g.edge u w := ⟨v,same⟩
      simp only [old,not_true_eq_false,false_or,change,and_false]
      exact ih same
end LocalReturn
#print axioms LocalReturn.monitor

namespace LocalReturn
open Reconstruction
structure Snapshot (V : Type) [DecidableEq V] where
  log : List (Entry V)
  now : Graph V
  valid : Run log now
  u : V
  v : V
  incoming : Quiet now.edge u v

variable {V : Type} [DecidableEq V]
def report (s : Snapshot V) := (s.now.edge,s.u,s.v,s.log.map Entry.changed)
def gap (s : Snapshot V) := interrupted s.u s.log
def bit (s : Snapshot V) := flag s.v s.log

theorem stream_repair {R : Type} (r : Snapshot V → R) :
    Reads (fun s => (report s,r s)) gap ↔
    ∀ i j, report i = report j → r i = r j → bit i = bit j := by
  have eq (s : Snapshot V) : gap s = bit s := propext (monitor s.valid s.incoming)
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f i j h k
    rw [← eq,← eq]
    exact f i j (Prod.ext h k)
  · intro f i j h
    rw [eq,eq]
    exact f i j (congrArg Prod.fst h) (congrArg Prod.snd h)

def path : Graph P :=
  ⟨fun x y => (x.val+1 == y.val || y.val+1 == x.val),by decide +kernel,by decide +kernel⟩
theorem ends (i : Bool) : path.edge = turn (input i).edge (start i) := by
  funext x y
  revert i x y
  decide +kernel

def shortRun (i : Bool) : Snapshot P where
  log := [⟨input i,(start i).src,path.edge ≠ (input i).edge⟩]
  now := path
  valid := Run.next (Run.start _) (start i) (ends i)
  u := 0
  v := 1
  incoming := by unfold Quiet; decide +kernel

theorem stream_minimum :
    (¬ Reads (report (V := P)) gap) ∧
    Reads (fun s : Snapshot P => (report s,bit s)) gap := by
  have c (i : Bool) : path.edge ≠ (input i).edge := by
    rw [ends i]
    exact (trial i).changed
  have collision : report (shortRun true) = report (shortRun false) := by
    simp [report,shortRun,c]
  constructor
  · rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
    intro f
    have h := f _ _ collision
    have eq (s : Snapshot P) : gap s = bit s := propext (monitor s.valid s.incoming)
    rw [eq,eq] at h
    have bad : bit (shortRun false) := h ▸ (show bit (shortRun true) from
      ⟨_,List.mem_cons_self,rfl,c true⟩)
    obtain ⟨z,m,src,_⟩ := bad
    have z0 : z = ⟨input false,(start false).src,path.edge ≠ (input false).edge⟩ :=
      List.mem_singleton.mp m
    subst z
    contradiction
  · exact (stream_repair bit).mpr (fun _ _ _ h => h)
end LocalReturn
#print axioms LocalReturn.stream_repair
#print axioms LocalReturn.ends
#print axioms LocalReturn.stream_minimum
