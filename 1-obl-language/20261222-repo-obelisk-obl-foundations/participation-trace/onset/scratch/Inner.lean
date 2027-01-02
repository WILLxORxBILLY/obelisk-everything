import Obelisk
import Inheritance
open Reconstruction LocalReturn Inheritance
namespace Inner

variable {V : Type} [DecidableEq V] {G H : Graph V}

def Hub (g : Graph V) (a : V) := ∃ u, Quiet g.edge u a
def Retains (e : Move G) :=
  ∀ u v, Quiet G.edge u v → Quiet (turn G.edge e) u v

theorem gate (e : Move G) :
    Retains e ↔ turn G.edge e = G.edge ∨ ¬ Hub G e.src := by
  constructor
  · intro h
    by_cases same : turn G.edge e = G.edge
    · exact Or.inl same
    right
    rintro ⟨u,q⟩
    exact ((LocalReturn.return_iff e same (h u _ q)).mpr rfl) ⟨_,q⟩
  · rintro (same|safe) u v q
    · rwa [same]
    have away : e.src ≠ v := by
      rintro rfl
      exact safe ⟨u,q⟩
    exact (LocalReturn.other_actor e u v away).mpr q

theorem monotone (e : Move G) (update : H.edge = turn G.edge e) (safe : Retains e) :
    (∀ a, Hub G a → Hub H a) ∧ (Full H.edge ↔ Full G.edge) := by
  refine ⟨?_,Inheritance.stable e update⟩
  rintro a ⟨x,h⟩
  refine ⟨x,?_⟩
  rw [update]
  exact safe _ _ h

-- The preparation, if needed, opens b-x but leaves the row of a untouched.
theorem prepare (e : Move G) (b : V) (ne : b ≠ e.dst) (link : G.edge e.src b = true)
    (absent : G.edge b e.dst = false) :
    turn G.edge e b e.dst = true ∧ turn G.edge e e.src = G.edge e.src := by
  constructor
  · simp [turn,ne,absent,link]
  · funext y
    by_cases h : e.src = y
    · subst y; simp [turn,G.loop]
    simp [turn,h,distinct e,G.loop]

-- b addresses x. The only contact lost by a is x.
theorem prune (e : Move G) (a : V) (ab : G.edge e.src a = true)
    (ax : G.edge a e.dst = true) :
    ∀ y, turn G.edge e a y = (G.edge a y && (y != e.dst)) := by
  have ne : a ≠ e.dst := by
    intro h
    rw [h,G.loop] at ax
    contradiction
  intro y
  by_cases ay : a = y
  · subst y; simp [turn,G.loop]
  by_cases yx : y = e.dst
  · subst y; simp [turn,ne,ax,ab]
  simp [turn,ay,ne,yx]

omit [DecidableEq V] in
theorem exclusive (r : Rel V) (f : Full r) {u v : V} (same : r u = r v) : u = v := by
  classical
  obtain ⟨d,_,z⟩ := f (fun i => decide (i = v))
  have check : decide (u = v) = true := (z u).symm.trans ((congrArg d same).trans
    ((z v).trans (decide_eq_true rfl)))
  exact of_decide_eq_true check

omit [DecidableEq V] in
theorem noSiblings (f : Full G.edge) {p q a : V}
    (p1 : Quiet G.edge p a) (q1 : Quiet G.edge q a) : p = q := by
  apply exclusive G.edge f
  funext i
  cases hp : G.edge p i <;> cases hq : G.edge q i
  · rfl
  · rw [q1.2 _ hq,p1.1] at hp
    contradiction
  · rw [p1.2 _ hp,q1.1] at hq
    contradiction
  · rfl

-- A return between two different quiet callers is possible exactly at a common hub.
theorem opens (e f : Move G) (qe : Quiet G.edge e.src e.dst)
    (qf : Quiet G.edge f.src f.dst) (diff : e.src ≠ f.src)
    (absent : G.edge e.src f.src = false) :
    (turn G.edge (rev e) e.src f.src = true ↔ e.dst = f.dst) ∧
    (turn G.edge (rev e) e.src f.src = true → ¬ Full G.edge) := by
  have z := Endogenous.response e f qf.2 diff absent
  refine ⟨z,fun yes full => ?_⟩
  rw [← z.mp yes] at qf
  exact diff (noSiblings full qe qf)

-- Three terminal representatives supplied by the closure enumeration.
abbrev K := Fin 3
def graph (k : K) : Graph N :=
  ⟨table ([[8,16,32,33,34,28],[16,16,32,32,35,28],[16,32,32,32,33,30]][k.val]!),
   by revert k; decide +kernel,by revert k; decide +kernel⟩
def inv (w : N → Bool) :=
  plus (plus (plus (pick 0 (w 3 ^^ w 2)) (pick 1 (w 4 ^^ w 2)))
    (plus (pick 2 (w 5 ^^ w 0 ^^ w 1)) (pick 3 (w 0))))
    (plus (pick 4 (w 1)) (pick 5 (w 2)))
theorem first : Full (graph 0).edge := by
  intro w
  refine ⟨inv w, ?_, ?_⟩
  · unfold inv
    repeat' first | apply combine | apply sample
  · have key : ∀ a b c d e f : Bool, ∀ i : N,
        inv (fun j => [a,b,c,d,e,f][j.val]!) ((graph 0).edge i) =
          [a,b,c,d,e,f][i.val]! := by decide +kernel
    have eq : (fun j : N => [w 0,w 1,w 2,w 3,w 4,w 5][j.val]!) = w := by
      funext j
      match j with
      | ⟨0,_⟩ | ⟨1,_⟩ | ⟨2,_⟩ | ⟨3,_⟩ | ⟨4,_⟩ | ⟨5,_⟩ => rfl
    intro i
    have h := key (w 0) (w 1) (w 2) (w 3) (w 4) (w 5) i
    rw [eq] at h
    exact h.trans (congrFun eq i)

theorem terminal (k : K) : Full (graph k).edge ↔ k = 0 := by
  constructor
  · intro h
    have row : ∀ j : K, j ≠ 0 → ∀ i, (graph j).edge 1 i =
        (graph j).edge (if j = 1 then 0 else 2) i := by decide +kernel
    apply Classical.byContradiction
    intro n
    have e : (1 : N) = (if k = 1 then 0 else 2) := exclusive _ h (funext (row k n))
    split at e <;> contradiction
  · rintro rfl; exact first

def nbr (k : K) (v : N) := (List.finRange 6).filter ((graph k).edge v)
def degree (k : K) (v : N) := (nbr k v).length
def send (k : K) (v : N) := degree k v == 2 || degree k v == 3
def vote (k : K) (v : N) :=
  ((nbr k v).filter (send k)).length + 1 == degree k v
def answer (k : K) (v : N) :=
  if degree k v = 1 then vote k ((nbr k v).headD v) else vote k v

theorem listen : ∀ k v, answer k v = decide (k = 0) := by decide +kernel
theorem localAnswer (k : K) (v : N) : answer k v = true ↔ Full (graph k).edge := by
  rw [listen,terminal,decide_eq_true_eq]

-- A one-round view is the degree and all neighboring degrees (even with the
-- current ordering retained). The two degree-one witnesses hear the same thing.
abbrev Place := K × N
def report (p : Place) := (nbr p.1 p.2).map (degree p.1)
def bit (p : Place) := answer p.1 p.2
def truth (p : Place) := Full (graph p.1).edge

theorem repair {R : Type} (f : Place → R) :
    Reads (fun p => (report p,f p)) truth ↔
    ∀ i j, report i = report j → f i = f j → bit i = bit j := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  have law (p : Place) : truth p ↔ bit p = true := (localAnswer p.1 p.2).symm
  constructor
  · intro h i j x y
    have k := (law i).symm.trans ((iff_of_eq (h i j (Prod.ext x y))).trans (law j))
    cases a : bit i <;> cases b : bit j <;> simp_all
  · intro h i j e
    have k := h i j (congrArg Prod.fst e) (congrArg Prod.snd e)
    exact propext ((law i).trans (by rw [k]; exact (law j).symm))

theorem minimum :
    (¬ Reads report truth) ∧ Reads (fun p => (report p,bit p)) truth := by
  refine ⟨?_,(repair bit).mpr (fun _ _ _ h => h)⟩
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have z : report (0,0) = report (2,0) := by decide +kernel
  have bad : Full (graph 2).edge := (iff_of_eq (h _ _ z)).mp first
  exact (by decide : (2 : K) ≠ 0) ((terminal 2).mp bad)
end Inner

namespace Inner
-- A reader located at any vertex of a terminal presentation of an actual run.
-- eq is a certificate for the endpoint; producer and client need not know a name.
structure EndState where
  run : Inheritance.Run
  k : K
  toRole : N → N
  toPlace : N → N
  left : ∀ x, toPlace (toRole x) = x
  right : ∀ x, toRole (toPlace x) = x
  eq : ∀ x y, (graph k).edge x y = run.present.edge (toRole x) (toRole y)
  here : N

theorem recovers (s : EndState) :
    answer s.k s.here = true ↔ Inheritance.goal s.run := by
  rw [localAnswer,← Inheritance.intrinsic]
  exact ⟨Inheritance.rename _ _ s.toPlace s.toRole s.right
    (by intro x y; rw [s.eq,s.right,s.right]) s.left,
    Inheritance.rename _ _ s.toRole s.toPlace s.left s.eq s.right⟩

-- Directly evaluate which terminal allows the return across two quiet sends.
def openTest (k : K) (p q a b : N) :=
  nbr k p = [a] ∧ nbr k q = [b] ∧ p ≠ q ∧
  (graph k).edge p q = false ∧ ((graph k).edge p q ^^ (graph k).edge a q) = true

theorem realizes {k : K} {p q a b : N} (h : openTest k p q a b) :
    ∃ e : Move (graph k), e.src = a ∧ e.dst = p ∧ turn (graph k).edge e p q = true := by
  obtain ⟨hp,_,diff,_,hit⟩ := h
  have mem : a ∈ nbr k p := by rw [hp]; exact List.mem_singleton_self _
  have adj : (graph k).edge a p = true :=
    ((graph k).symm a p).trans (List.mem_filter.mp mem).2
  refine ⟨⟨a,p,adj⟩,rfl,rfl,?_⟩
  simp only [turn,ite_eq_right diff,ite_true]
  exact hit

theorem future : ∀ k : K,
    (∃ p q a b, openTest k p q a b) ↔ k ≠ 0 := by
  intro k
  constructor
  · rintro ⟨p,q,a,b,h⟩ z
    subst k
    have no : ∀ i j r s, ¬ openTest 0 i j r s := by
      unfold openTest
      decide +kernel
    exact no p q a b h
  · intro z
    have one : ∀ j : K, j ≠ 0 → ∃ p q a b, openTest j p q a b := by
      intro j h
      match j with
      | ⟨0,_⟩ => exact False.elim (h rfl)
      | ⟨1,_⟩ => exact ⟨0,1,4,4,by change openTest 1 0 1 4 4; unfold openTest; decide +kernel⟩
      | ⟨2,_⟩ => exact ⟨1,2,5,5,by change openTest 2 1 2 5 5; unfold openTest; decide +kernel⟩
    exact one k z

def live (_ : Unit) (t : K → Prop) := t 0 ≠ t 1 ∧ t 0 ≠ t 2
-- SameFuture here concerns arbitrary later additions of tests. It does not
-- assume a participant can perform arbitrary graph experiments.
theorem futurePanel (s t : (K → Prop) → Prop) :
    ObeliskSearch.SameFuture live s t ↔
    (ObeliskSearch.Hit (live ()) s ↔ ObeliskSearch.Hit (live ()) t) := by
  have irr : ObeliskSearch.Irredundant live :=
    fun _ _ neq => False.elim (neq (Subsingleton.elim _ _))
  rw [ObeliskSearch.memory_iff irr]
  exact ⟨fun h => h (), fun h _ => h⟩

-- The terminal split is witnessed by an actual opportunity.
def opp (k : K) := ∃ p q a b, openTest k p q a b
theorem liveOpp : live () opp := by
  have ne (k : K) (h : k ≠ 0) : opp 0 ≠ opp k := by
    intro e
    exact ((future 0).mp ((iff_of_eq e).mpr ((future k).mpr h))) rfl
  exact ⟨ne 1 (by decide),ne 2 (by decide)⟩

-- A restricted promise supplied by the five intermediate collision classes.
abbrev Blind := Fin 10
def actor (x : Blind) := [4,4,4,4,4,3,4,3,4,3][x.val]!
def partner (x : Blind) := [1,4,4,1,1,3,1,3,1,1][x.val]!
def calls (x : Blind) := [2,0,0,2,2,0,1,0,1,1][x.val]!
def born (x : Blind) := decide (x.val < 5)
def pairRecord (x : Blind) := (actor x,partner x)
def evenCalls (x : Blind) := calls x % 2 == 0
theorem pending :
    (¬ Reads pairRecord born) ∧
    (∀ x, born x = (actor x == 4 && evenCalls x)) ∧
    Reads (fun x => (pairRecord x,evenCalls x)) born := by
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨fun h => ?_,?_,?_⟩
  · have bad : true = false := h 0 6 rfl
    contradiction
  · decide +kernel
  · decide +kernel
end Inner
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Inner.gate
#print axioms Inner.monotone
#print axioms Inner.prepare
#print axioms Inner.prune
#print axioms Inner.exclusive
#print axioms Inner.noSiblings
#print axioms Inner.opens
#print axioms Inner.first
#print axioms Inner.terminal
#print axioms Inner.listen
#print axioms Inner.localAnswer
#print axioms Inner.repair
#print axioms Inner.minimum
#print axioms Inner.recovers
#print axioms Inner.realizes
#print axioms Inner.future
#print axioms Inner.futurePanel
#print axioms Inner.liveOpp
#print axioms Inner.pending

namespace Inner
-- Identical contact rows at both proposed endpoints, different quiet return.
def unseen (link : Bool) : Graph N :=
  ⟨table (if link then [6,49,57,52,46,30] else [2,49,56,52,46,30]),
   by revert link; decide +kernel,by revert link; decide +kernel⟩
def proposed (link : Bool) : Move (unseen link) :=
  ⟨1,4,by cases link <;> decide +kernel⟩
def pairView (link : Bool) := ((unseen link).edge 1,(unseen link).edge 4)

theorem signalLaw (b : Bool) : Retains (proposed b) ↔ b = true := by
  rw [gate]
  have changes : turn (unseen b).edge (proposed b) ≠ (unseen b).edge := by
    intro h
    have bad := congrFun (congrFun h 4) 0
    cases b <;> contradiction
  have caller : Hub (unseen b) (proposed b).src ↔ b = false := by
    unfold Hub Quiet
    cases b <;> decide +kernel
  rw [caller]
  simp only [changes,false_or]
  cases b <;> decide

theorem pairCost :
    (¬ Reads pairView (fun b => Retains (proposed b))) ∧
    Reads (fun b => (pairView b,Hub (unseen b) 1)) (fun b => Retains (proposed b)) := by
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
  have same : pairView false = pairView true := by
    apply Prod.ext <;> funext x <;> revert x <;> decide +kernel
  constructor
  · intro f
    have h : Retains (proposed false) := (iff_of_eq (f false true same)).mpr ((signalLaw true).mpr rfl)
    exact Bool.noConfusion ((signalLaw false).mp h)
  · intro b c p
    have diff : Hub (unseen b) 1 = Hub (unseen c) 1 := congrArg Prod.snd p
    have eq : b = c := by
      cases b <;> cases c
      · rfl
      · have h : ¬ Hub (unseen true) 1 := by unfold Hub Quiet; decide +kernel
        exact False.elim (h ((iff_of_eq diff).mp (by unfold Hub Quiet; decide +kernel)))
      · have h : ¬ Hub (unseen true) 1 := by unfold Hub Quiet; decide +kernel
        exact False.elim (h ((iff_of_eq diff).mpr (by unfold Hub Quiet; decide +kernel)))
      · rfl
    rw [eq]
end Inner
#print axioms Inner.signalLaw
#print axioms Inner.pairCost
