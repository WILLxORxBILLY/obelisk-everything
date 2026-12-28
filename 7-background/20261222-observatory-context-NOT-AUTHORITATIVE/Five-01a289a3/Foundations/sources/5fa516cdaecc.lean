import Obelisk
import Feedback
open Reconstruction Feedback

namespace Onset

variable {V : Type} [DecidableEq V] {G H : Graph V}

def Shared (e : Move G) := ∃ x, G.edge e.src x = true ∧ G.edge e.dst x = true
def Disables (e : Move G) := ∃ f : Move G, Loss G.edge e f
def Possible (f : Move H) := ∃ (g : Graph V) (e : Move g), After e f

def fire (e : Move G) : Graph V where
  edge := turn G.edge e
  loop := by intro x; simp [turn]
  symm := by
    intro i j
    by_cases ij : i = j
    · subst i; rfl
    simp only [turn,ite_eq_right ij,ite_eq_right (Ne.symm ij)]
    rw [G.symm i j]
    by_cases a : i = e.dst
    · subst i; simp [Ne.symm ij]
    by_cases b : j = e.dst <;> simp [a,b]

theorem disables (e : Move G) : Disables e ↔ Shared e := by
  constructor
  · rintro ⟨f,_,ok,off⟩
    have h := f.ok
    have touch := loss_sound _ G.loop e f ⟨e.ok,ok,off⟩
    unfold Fires turn at off
    rcases touch with ⟨u,_⟩|⟨u,_⟩
    · refine ⟨f.src,?_,by rw [u,G.symm]; exact h⟩
      by_cases a : G.edge e.src f.src = true
      · exact a
      simp [distinct f,u,a,h] at off
    · refine ⟨f.dst,?_,by rw [u]; exact h⟩
      by_cases a : G.edge e.src f.dst = true
      · exact a
      simp [distinct f,u,a,h] at off
  · rintro ⟨x,ax,bx⟩
    have n : e.dst ≠ x := by intro h; rw [h,G.loop] at bx; contradiction
    refine ⟨⟨_,_,bx⟩,e.ok,bx,?_⟩
    simp [Fires,turn,n,bx,ax]

theorem possible (f : Move H) : Possible f ↔ Shared f := by
  constructor
  · rintro ⟨g,e,h⟩
    obtain ⟨x,y⟩ := triangle e f h
    exact ⟨e.src,(H.symm _ _).trans x,(H.symm _ _).trans y⟩
  · rintro ⟨x,u,v⟩
    let e : Move H := ⟨x,f.src,(H.symm _ _).trans u⟩
    obtain ⟨q,_,_,eq⟩ := Selection.back (H := fire e) e rfl
    refine ⟨fire e,q,eq,?_⟩
    have b := (H.symm _ _).trans v
    simp [fire,turn,distinct f,e,b,f.ok]

theorem capacity (f : Move H) : Possible f ↔ Disables f := by
  rw [possible,disables]

theorem least (P : (g : Graph V) → Move g → Prop) :
    (∀ (g h : Graph V) (e : Move g) (f : Move h), After e f → P h f) ↔
    ∀ (h : Graph V) (f : Move h), Disables f → P h f := by
  constructor
  · intro all h f d
    obtain ⟨g,e,p⟩ := (capacity f).mpr d
    exact all g h e f p
  · exact fun all g h e f p => all h f ((capacity f).mp ⟨g,e,p⟩)

theorem arises (e : Move G) (f : Move H) (p : After e f) :
    Disables f ∧ Disables (rev f) := by
  exact ⟨(capacity f).mp ⟨_,e,p⟩,
    (capacity (rev f)).mp ⟨_,e,p.1,(G.symm _ _).trans p.2⟩⟩

-- The fresh set of a known send is recoverable from its endpoints and current rows.
theorem star (e : Move G) (h : H.edge = turn G.edge e) (x : V) (n : e.dst ≠ x) :
    (G.edge e.dst x = false ∧ H.edge e.dst x = true) ↔
      H.edge e.src x = true ∧ H.edge e.dst x = true := by
  have row : H.edge e.src x = G.edge e.src x := by
    by_cases p : e.src = x
    · subst x; simp [G.loop,H.loop]
    simp [h,turn,p,distinct e,G.loop]
  rw [row,h]
  simp only [turn,ite_eq_right n,ite_true]
  cases G.edge e.dst x <;> cases G.edge e.src x <;> decide

end Onset
namespace Onset
open Inheritance LocalReturn

variable {V : Type} [DecidableEq V] {G H : Graph V}

-- The very contact whose use was just made possible can cut off its maker.
theorem reply (e : Move G) (s : H.edge = turn G.edge e) (x : V) (o : Opens e x) :
    ∃ f : Move H, f.src = x ∧ f.dst = e.dst ∧ After e f ∧
      H.edge e.src e.dst = true ∧ turn H.edge f e.src e.dst = false := by
  obtain ⟨n,ax,bx⟩ := o
  obtain ⟨f,u,v,old,_,_,_,_⟩ := Endogenous.useContact e x n
    ((G.symm _ _).trans bx) ((G.symm _ _).trans ax) H s
  have a : After e f := ⟨s,by rw [u,v,G.symm,bx]⟩
  exact ⟨f,u,v,a,(H.symm _ _).trans old,by simp [price e f a,v]⟩

-- No activity test on the old contact has been assumed.
theorem dual (e : Move G) :
    turn G.edge e ≠ G.edge ↔ Disables e ∨ More e := by
  rw [disables]
  constructor
  · intro h
    by_cases t : More e
    · exact .inr t
    by_cases w : Shared e
    · exact .inl w
    apply False.elim
    apply h
    apply (quiet_iff e).mp
    refine ⟨e.ok,fun x ax => ?_⟩
    by_cases n : x = e.dst
    · exact n
    exact False.elim (w ⟨x,ax,(exhausted e).mp t x n ax⟩)
  · intro z s
    have q := (quiet_iff e).mpr s
    rcases z with ⟨x,ax,bx⟩|⟨x,n,ax,_⟩
    · rw [q.2 x ax,G.loop] at bx; contradiction
    · exact n (q.2 x ax)

theorem mixed (e : Move G) (s : H.edge = turn G.edge e) (d : Disables e) (m : More e) :
    ∃ f : Move H, f.src = e.src ∧ f.dst = e.dst ∧ Disables f ∧ More f ∧
      G.edge = turn H.edge f := by
  obtain ⟨f,u,v,r⟩ := Selection.back e s
  have row : H.edge e.src = G.edge e.src := by
    funext i
    by_cases t : e.src = i
    · subst i; simp [H.loop,G.loop]
    simp [s,turn,distinct e,t,G.loop]
  obtain ⟨x,h⟩ := m
  obtain ⟨y,ay,by'⟩ := (disables e).mp d
  have n : e.dst ≠ y := by intro t; rw [t,G.loop] at by'; contradiction
  refine ⟨f,u,v,(disables f).mpr ⟨x,?_,?_⟩,⟨y,?_,?_,?_⟩,r⟩
  · rw [u,row]; exact h.2.1
  · rw [v]; exact ((fresh e s x).mp h).2
  · rw [v]; exact Ne.symm n
  · rwa [u,row]
  · simp [v,s,turn,n,ay,by']

def Opening (A : (g : Graph V) → Move g → Prop) :=
  ∀ (g h : Graph V) (e : Move g) (f : Move h), After e f → A h f
def FreeStart (A : (g : Graph V) → Move g → Prop) :=
  ∀ (g : Graph V) (e : Move g), ¬ Disables e → More e → A g e

theorem unionLaw (A : (g : Graph V) → Move g → Prop) :
    Opening A ∧ FreeStart A ↔
      ∀ (g : Graph V) (e : Move g), turn g.edge e ≠ g.edge → A g e := by
  constructor
  · rintro ⟨cover,init⟩ g e change
    by_cases d : Disables e
    · exact (least A).mp cover g e d
    exact init g e d (((dual e).mp change).resolve_left d)
  · intro all
    exact ⟨fun _ _ _ f p => all _ f ((dual f).mpr (.inl (arises _ _ p).1)),
      fun _ e _ m => all _ e ((dual e).mpr (.inr m))⟩

-- A contact in a triangle with an outside neighbor can renew activity.
-- A shared and a private neighbor give a two-cycle by mixed.
def common (a b : V) (r : Rel V) := ∃ x, r a x = true ∧ r b x = true

-- In a triangle, no one needs to know which edge arrived last.
def tiny : Graph (Fin 3) :=
  ⟨table [6,5,3],by decide +kernel,by decide +kernel⟩
def one : Move tiny := ⟨0,1,rfl⟩
theorem last : Disables one ∧ ¬ ∃ f : Move (fire one), Disables f := by
  refine ⟨(disables one).mpr ⟨2,rfl,rfl⟩,?_⟩
  rintro ⟨f,h⟩
  obtain ⟨x,a,b⟩ := (disables f).mp h
  have impossible : ∀ i j k, (fire one).edge i j = true →
      (fire one).edge i k = true → (fire one).edge j k = true → False := by decide +kernel
  exact impossible _ _ _ f.ok a b

end Onset

namespace Onset
open Inheritance

-- A complete triangle cannot elect a single directed encounter by itself.
def cycle3 (x : Fin 3) : Fin 3 := ⟨(x.val + 1) % 3,Nat.mod_lt _ (by decide)⟩
theorem noElection (choose : Fin 3 → Fin 3 → Prop)
    (inv : ∀ x y, choose x y → choose (cycle3 x) (cycle3 y))
    (existsMove : ∃ x y, choose x y) :
    ¬ ∀ x y u v, choose x y → choose u v → x = u ∧ y = v := by
  rintro h
  obtain ⟨x,y,p⟩ := existsMove
  have ne : ∀ t, t ≠ cycle3 t := by decide +kernel
  exact ne x (h _ _ _ _ p (inv x y p)).1

-- One move from either original graph gives the same two active endpoint rows.
def first (b : Bool) : Move (Inheritance.final b) := ⟨0,1,by cases b <;> rfl⟩
def echo (b k : Bool) : Graph N :=
  ⟨table (if b then (if k then [34,61,50,2,6,7] else [38,61,11,6,2,3])
          else (if k then [2,61,50,2,6,6] else [6,61,11,6,2,2])),
    by revert b k; decide +kernel,by revert b k; decide +kernel⟩
def contact (b k : Bool) : Move (echo b k) := ⟨1,2,by cases b <;> cases k <;> rfl⟩
def swap (i : N) : N := [5,1,2,4,3,0][i.val]!
theorem onset (b : Bool) : After (first b) (contact b false) := by
  exact ⟨by funext i j; revert b i j; decide +kernel,by cases b <;> rfl⟩

theorem repeatable (b k : Bool) :
    (echo b (!k)).edge = turn (echo b k).edge (contact b k) := by
  funext i j; revert b k i j; decide +kernel
theorem symmetry :
    (∀ i, swap (swap i) = i) ∧ swap 1 = 1 ∧ swap 2 = 2 ∧
    ∀ b i j, (echo b true).edge (swap i) (swap j) = (echo b false).edge i j := by decide +kernel

def Anonymous (A : Rel N → N → N → Prop) :=
  ∀ (g h : Graph N) (p : N → N), (∀ i, p (p i) = i) →
    (∀ i j, h.edge (p i) (p j) = g.edge i j) →
    ∀ a b, A g.edge a b → A h.edge (p a) (p b)

theorem forcedEcho (A : Rel N → N → N → Prop) (anon : Anonymous A)
    (accept : ∀ b, A (echo b false).edge 1 2) (b k : Bool) :
    A (echo b k).edge 1 2 := by
  cases k with
  | false => exact accept b
  | true =>
    have z := anon (echo b false) (echo b true) swap symmetry.1
      (symmetry.2.2.2 b) 1 2 (accept b)
    rwa [symmetry.2.1,symmetry.2.2.1] at z

-- A second collision that survives a whole round of neighbor degree reports.
def network (b k : Bool) : Graph N :=
  ⟨table (if b then (if k then [30,25,41,23,43,20] else [30,5,43,21,41,20])
         else (if k then [30,25,25,39,39,24] else [30,5,27,37,37,24])),
   by revert b k; decide +kernel,by revert b k; decide +kernel⟩
def focus (b k : Bool) : Move (network b k) := ⟨0,1,by cases b <;> cases k <;> rfl⟩
def d (b k : Bool) (i : N) := (Selection.neighbors (network b k) i).length
def details (b k : Bool) (i : N) :=
  ((network b k).edge 0 i,(network b k).edge 1 i,d b k i)
def signal (b k : Bool) :=
  (Selection.neighbors (network b k) 0).any fun i =>
    ((Selection.neighbors (network b k) i).filter (fun j => d b k j == 3)).length == 1

theorem linked (b k : Bool) :
    (network b (!k)).edge = turn (network b k).edge (focus b k) := by
  funext i j; revert b k i j; decide +kernel
theorem intrinsic :
    ∀ b k, Selection.dormant (network b k) 0 1 = true ∧
      ∃ x, (network b k).edge 0 x = true ∧ (network b k).edge 1 x = true := by decide +kernel
theorem armed (b k : Bool) : Disables (focus b k) :=
  (disables _).mpr (intrinsic b k).2
theorem hidden : ∀ k i, details true k i = details false k i := by decide +kernel
theorem response : ∀ b k, signal b k = b := by decide +kernel

def stream (b : Bool) (n : Nat) := details b (n % 2 == 1)
theorem constant : stream true = stream false := by funext n i; exact hidden _ _
theorem repair {Y : Type} (f : Bool → Y) :
    Reads (fun b => (stream b,f b)) id ↔ f true ≠ f false := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h eq
    exact Bool.noConfusion (h true false (Prod.ext constant eq))
  · intro ne x y eq
    have t := (Prod.mk.inj eq).2
    cases x <;> cases y <;> simp_all

theorem minimum (k : Bool) :
    (¬ Reads stream id) ∧ Reads (fun b => (stream b,signal b k)) id := by
  simp only [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro f; exact Bool.noConfusion (f _ _ constant)
  · intro x y h
    have eq := (Prod.mk.inj h).2
    rwa [response,response] at eq

def separating (_ : Unit) (q : Bool → Bool) := q true ≠ q false
theorem panel (s t : (Bool → Bool) → Prop) :
    ObeliskSearch.SameFuture separating s t ↔
    (ObeliskSearch.Hit (separating ()) s ↔ ObeliskSearch.Hit (separating ()) t) := by
  have h : ObeliskSearch.Irredundant separating :=
    fun _ _ ne => False.elim (ne (Subsingleton.elim _ _))
  rw [ObeliskSearch.memory_iff h]
  exact ⟨fun f => f (),fun f _ => f⟩
theorem separates (k : Bool) : separating () (fun b => signal b k) := by
  unfold separating
  simp [response]
end Onset
namespace Onset
open Inheritance
abbrev Four := Fin 4
abbrev Six := Fin 6
-- The six states are indexed by the missing unordered pair, lexicographic order.
def missing (i : Six) : Four × Four :=
  [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)][i.val]!
def diamond (i : Six) : Graph Four :=
  ⟨fun x y => decide (x ≠ y ∧ (x,y) ≠ missing i ∧ (y,x) ≠ missing i),
   by revert i; decide +kernel,by revert i; decide +kernel⟩
def square : Graph Four := ⟨table [10,5,10,5],by decide +kernel,by decide +kernel⟩

def can {m : Nat} (g : Graph (Fin m)) (a b : Fin m) :=
  g.edge a b = true ∧ ∃ x, x ≠ b ∧ g.edge a x = true ∧ g.edge b x = false
def send {m : Nat} (g : Graph (Fin m)) (a b x y : Fin m) :=
  if x = y then false else if x = b then g.edge x y ^^ g.edge a y
  else if y = b then g.edge x y ^^ g.edge a x else g.edge x y
def rows {m : Nat} (g h : Graph (Fin m)) (a b : Fin m) :=
  ∀ x y, send g a b x y = h.edge x y
theorem bridge {n : Nat} (g h : Graph (Fin n)) (e : Move g) :
    (can g e.src e.dst ↔ More e) ∧ (rows g h e.src e.dst ↔ turn g.edge e = h.edge) := by
  constructor
  · exact ⟨fun t => t.2,fun t => ⟨e.ok,t⟩⟩
  · exact ⟨fun t => funext fun x => funext (t x),fun t x y => congrFun (congrFun t x) y⟩

set_option maxHeartbeats 4000000
theorem firstStep : ∀ a b, square.edge a b = true →
    can square a b ∧ ∃ i, rows square (diamond i) a b := by
  unfold can rows
  decide +kernel

def arrows (g : Graph Four) :=
  (List.finRange 4).flatMap fun x => (List.finRange 4).filterMap fun y =>
    if g.edge x y && (List.finRange 4).any (fun z => z != y && g.edge x z && !g.edge y z)
    then some (x,y) else none
theorem fourChoices :
    ∀ i, (arrows (diamond i)).length = 4 ∧
      ∀ x y, (x,y) ∈ arrows (diamond i) ↔ can (diamond i) x y := by
  unfold can
  decide +kernel

set_option synthInstance.maxSize 5000 in
theorem exchange :
    ∀ i a b, can (diamond i) a b →
      ∃ j, rows (diamond i) (diamond j) a b ∧
      ∃ u v, (diamond i).edge u v = false ∧ can (diamond j) u v ∧
        ∀ x y, (diamond i).edge x y = false → can (diamond j) x y → x = u ∧ y = v := by
  unfold can rows
  decide +kernel

def meets (i j : Six) :=
  let p := missing i
  let q := missing j
  i ≠ j ∧ (p.1 = q.1 ∨ p.1 = q.2 ∨ p.2 = q.1 ∨ p.2 = q.2)
theorem octahedron : ∀ i j, meets i j ↔
    ∃ a b, can (diamond i) a b ∧ rows (diamond i) (diamond j) a b := by
  unfold meets can rows
  decide +kernel

theorem short : ∀ p q r : Bool,
    let g : Graph (Fin 3) := ⟨fun x y =>
      if x = y then false else if x = 0 ∨ y = 0 then (if x = 1 ∨ y = 1 then p else q) else r,
      by revert p q r; decide +kernel,by intro x; simp⟩
    ∀ a b, can g a b → ∀ x y z, z ≠ y → send g a b x y = true →
       send g a b x z = true → send g a b y z = true := by
  unfold can
  decide +kernel

-- Fix the current graph missing 0--1. Four predecessor graphs lead to it.
def prior (k : Four) : Six := [1,2,3,4][k.val]!
def recent (k : Four) : Four × Four := [(2,0),(3,0),(2,1),(3,1)][k.val]!
theorem exactFour : ∀ k,
    (∃ a b, can (diamond (prior k)) a b ∧ rows (diamond (prior k)) (diamond 0) a b) ∧
    (∀ x y, ((diamond (prior k)).edge x y = false ∧ can (diamond 0) x y) ↔
              (x,y) = recent k) := by
  unfold can rows
  decide +kernel

theorem clockCost {Y : Type} (tag : Four → Y) :
    Reads (fun k => ((diamond 0).edge,tag k)) recent ↔
    ∀ i j, tag i = tag j → i = j := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  have inj : ∀ i j, recent i = recent j → i = j := by decide +kernel
  exact ⟨fun h i j p => inj _ _ (h i j (Prod.ext rfl p)),
         fun h i j p => congrArg recent (h i j (Prod.mk.inj p).2)⟩

theorem twoBits :
    (¬ ∃ f : Four → Bool, Reads (fun k => ((diamond 0).edge,f k)) recent) ∧
    Reads (fun k : Four => ((diamond 0).edge,(decide (k.val ≥ 2),decide (k.val % 2 = 1)))) recent := by
  constructor
  · rintro ⟨f,h⟩
    have inj := (clockCost f).mp h
    have a : f 0 ≠ f 1 := fun q => (by decide : (0 : Four) ≠ 1) (inj _ _ q)
    have b : f 0 ≠ f 2 := fun q => (by decide : (0 : Four) ≠ 2) (inj _ _ q)
    have c : f 1 ≠ f 2 := fun q => (by decide : (1 : Four) ≠ 2) (inj _ _ q)
    cases p : f 0 <;> cases q : f 1 <;> cases r : f 2 <;> simp_all
  · apply (clockCost _).mpr
    decide +kernel
end Onset
namespace Onset
open After Inheritance
variable {V : Type} [DecidableEq V] {G H K : Graph V}
-- No new contacts are needed for an existing relation to gain opening power.
def Power (g : Graph V) (a b : V) :=
  g.edge a b = true ∧ ∃ x, x ≠ b ∧ g.edge a x = true ∧ g.edge b x = false
def Gain (g h : Graph V) := ∃ a b, ¬ Power g a b ∧ Power h a b
def NewCut (g h : Graph V) :=
  ∃ f : Move h, g.edge f.src f.dst = false ∧ Disables f

theorem regained (e : Move G) (s : H.edge = turn G.edge e)
    (d : Disables e) (n : ¬ More e) : Gain G H := by
  obtain ⟨y,ay,by'⟩ := (disables e).mp d
  have nb : e.dst ≠ y := by intro t; rw [t,G.loop] at by'; contradiction
  have na : e.src ≠ y := by intro t; rw [t,G.loop] at ay; contradiction
  exact ⟨e.src,e.dst,fun p => n p.2,by simp [s,turn,distinct e,G.loop,e.ok],
    y,Ne.symm nb,by simp [s,turn,na,distinct e,ay,Ne.symm nb],
    by simp [s,turn,nb,ay,by']⟩

theorem newAbility (e : Move G) (s : H.edge = turn G.edge e)
    (c : H.edge ≠ G.edge) : Gain G H ∨ NewCut G H := by
  by_cases m : More e
  · obtain ⟨f,h⟩ := (follows e s).mpr m
    exact .inr ⟨f,h.2,(arises e f h).1⟩
  · exact .inl (regained e s (((dual e).mp (s ▸ c : turn G.edge e ≠ G.edge)).resolve_right m) m)

theorem colors : ∀ a b x y : Col,
    pair a b = true → pair a x = true → pair b x = false →
    pair a y = true → pair b y = true → pair x y = true := by
  rintro ⟨a,b⟩ ⟨c,d⟩ ⟨f,g⟩ ⟨i,j⟩
  revert a b c d f g i j
  decide +kernel

theorem triColors : ∀ a b c x y : Col,
    pair a b = true → pair a c = true → pair b c = true → pair x y = true →
    (pair x a = true ∧ pair y a = true) ∨ (pair x b = true ∧ pair y b = true) ∨
    (pair x c = true ∧ pair y c = true) := by
  rintro ⟨a,b⟩ ⟨c,d⟩ ⟨f,g⟩ ⟨i,j⟩ ⟨k,l⟩
  revert a b c d f g i j k l
  decide +kernel

omit [DecidableEq V] in
theorem crosses (lo : Low G.edge) (e f : Move G) (q : Shared e) : Shared f := by
  obtain ⟨p,hp⟩ := lo
  obtain ⟨c,ac,bc⟩ := q
  have ab := e.ok
  have xy := f.ok
  simp only [hp] at ac bc ab xy
  unfold Shared
  simp only [hp]
  rcases triColors _ _ _ _ _ ab ac bc xy with h|h|h
  · exact ⟨e.src,h⟩
  · exact ⟨e.dst,h⟩
  · exact ⟨c,h⟩

-- Every new b--x has the opening x -> b, with the lost common neighbor as witness.
theorem transfer (lo : Low G.edge) (e : Move G) (s : H.edge = turn G.edge e)
    (d : Disables e) (x : V) (o : Opens e x) : Power H x e.dst := by
  obtain ⟨y,ay,by'⟩ := (disables e).mp d
  have nb : e.dst ≠ y := by intro t; rw [t,G.loop] at by'; contradiction
  have xy : G.edge x y = true := by
    obtain ⟨p,hp⟩ := lo
    have ab := e.ok
    have ax := o.2.1
    have bx := o.2.2
    simp only [hp] at ab ax bx ay by' ⊢
    exact colors _ _ _ _ ab ax bx ay by'
  have ne : x ≠ y := by intro t; rw [t,G.loop] at xy; contradiction
  exact ⟨(H.symm _ _).trans ((fresh e s _).mp o).2,
    y,Ne.symm nb,by simp [s,turn,ne,o.1,Ne.symm nb,xy],
    by simp [s,turn,nb,ay,by']⟩

theorem sharedGain (lo : Low G.edge) (e : Move G) (s : H.edge = turn G.edge e)
    (d : Disables e) : Gain G H := by
  by_cases m : More e
  · obtain ⟨x,o⟩ := m
    refine ⟨x,e.dst,?_,transfer lo e s d _ o⟩
    intro p
    have t := (G.symm _ _).trans p.1
    rw [o.2.2] at t; contradiction
  · exact regained e s d m

theorem twoTurns (lo : Low G.edge) (e : Move G) (s : H.edge = turn G.edge e)
    (c : H.edge ≠ G.edge) (f : Move H) (t : K.edge = turn H.edge f) :
    Gain G H ∨ Gain H K := by
  rcases newAbility e s c with g|⟨p,_,d⟩
  · exact .inl g
  · have l : Low H.edge := by rw [s]; exact After.forward _ e lo
    exact .inr (sharedGain l f t ((disables f).mpr
      (crosses l p f ((disables p).mp d))))

theorem squareLow : Low square.edge := by
  refine ⟨fun i => if i.val % 2 = 0 then (true,false) else (false,true),?_⟩
  decide +kernel

def paw (k : Bool) : Graph Four :=
  ⟨table (if k then [14,9,1,3] else [14,5,3,1]),
    by revert k; decide +kernel,by revert k; decide +kernel⟩
def play (k : Bool) : Move (paw k) := ⟨0,1,by cases k <;> rfl⟩
theorem counter : ∀ k,
    (∀ i j, (paw (!k)).edge i j = turn (paw k).edge (play k) i j) ∧
    ((paw k).edge 1 2 ≠ (paw (!k)).edge 1 2) ∧
    ∀ a b, Power (paw k) a b ↔ Power (paw (!k)) a b := by
  unfold Power
  decide +kernel
end Onset

namespace Onset
variable {V : Type} [DecidableEq V] {G H : Graph V}

theorem fourth (e : Move G) (s : H.edge = turn G.edge e) (x : V) (o : Opens e x) :
    (Power H x e.dst ∨ Power H e.dst x) ↔
    ∃ y, y ≠ e.src ∧ y ≠ e.dst ∧ y ≠ x ∧ H.edge x y ≠ H.edge e.dst y := by
  have bx := ((fresh e s _).mp o).2
  have ax := ((star e s x (Ne.symm o.1)).mp ⟨o.2.2,bx⟩).1
  have ab : H.edge e.src e.dst = true := by
    simp [s,turn,distinct e,G.loop,e.ok]
  have base : H.edge x e.src = H.edge e.dst e.src := by rw [H.symm x,H.symm e.dst,ax,ab]
  constructor
  · rintro (⟨_,y,yb,xy,by'⟩|⟨_,y,yx,by',xy⟩)
    · have d : H.edge x y ≠ H.edge e.dst y := by simp [xy,by']
      exact ⟨y,fun p => d (p.symm ▸ base),yb,by intro p; simp [p,H.loop] at xy,d⟩
    · have d : H.edge x y ≠ H.edge e.dst y := by simp [xy,by']
      exact ⟨y,fun p => d (p.symm ▸ base),by intro p; simp [p,H.loop] at by',yx,d⟩
  · rintro ⟨y,_,yb,yx,d⟩
    cases i : H.edge x y <;> cases j : H.edge e.dst y
    · exact (d (i.trans j.symm)).elim
    · exact .inr ⟨bx,y,yx,j,i⟩
    · exact .inl ⟨(H.symm _ _).trans bx,y,yb,i,j⟩
    · exact (d (i.trans j.symm)).elim

theorem parity (e : Move G) (s : H.edge = turn G.edge e) (x : V) (o : Opens e x) :
    (Power H x e.dst ∨ Power H e.dst x) ↔
    ∃ y, y ≠ e.src ∧ y ≠ e.dst ∧ y ≠ x ∧
      (G.edge e.src y ^^ G.edge e.dst y ^^ G.edge x y) = true := by
  rw [fourth e s x o]
  apply exists_congr
  intro y
  apply and_congr_right
  intro _
  apply and_congr_right
  intro yb
  apply and_congr_right
  intro yx
  simp only [s,turn,ite_eq_right (Ne.symm yx),ite_eq_right (Ne.symm yb),ite_eq_right o.1,
    ite_eq_right yb,ite_true]
  cases G.edge e.src y <;> cases G.edge e.dst y <;> cases G.edge x y <;> decide
end Onset
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Onset.disables
#print axioms Onset.possible
#print axioms Onset.capacity
#print axioms Onset.least
#print axioms Onset.arises
#print axioms Onset.star
#print axioms Onset.reply
#print axioms Onset.dual
#print axioms Onset.mixed
#print axioms Onset.unionLaw
#print axioms Onset.last
#print axioms Onset.noElection
#print axioms Onset.onset
#print axioms Onset.repeatable
#print axioms Onset.symmetry
#print axioms Onset.forcedEcho
#print axioms Onset.linked
#print axioms Onset.intrinsic
#print axioms Onset.armed
#print axioms Onset.hidden
#print axioms Onset.response
#print axioms Onset.constant
#print axioms Onset.repair
#print axioms Onset.minimum
#print axioms Onset.panel
#print axioms Onset.separates
#print axioms Onset.bridge
#print axioms Onset.firstStep
#print axioms Onset.fourChoices
#print axioms Onset.exchange
#print axioms Onset.octahedron
#print axioms Onset.short
#print axioms Onset.exactFour
#print axioms Onset.clockCost
#print axioms Onset.twoBits
#print axioms Onset.regained
#print axioms Onset.newAbility
#print axioms Onset.colors
#print axioms Onset.triColors
#print axioms Onset.crosses
#print axioms Onset.transfer
#print axioms Onset.sharedGain
#print axioms Onset.twoTurns
#print axioms Onset.squareLow
#print axioms Onset.counter
#print axioms Onset.fourth
#print axioms Onset.parity
