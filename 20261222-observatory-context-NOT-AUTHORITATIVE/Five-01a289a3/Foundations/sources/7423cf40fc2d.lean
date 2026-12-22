import Obelisk.Recovery
import ObeliskV6.Bridges.QuaternionFourClass
namespace Paired
set_option maxHeartbeats 8000000
set_option maxRecDepth 4096
abbrev Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x
abbrev P := Bool × Bool
abbrev T := Bool × Bool × Bool
abbrev World := T × T
def parity (a : T) := a.1 ^^ a.2.1 ^^ a.2.2
def graph (p : P) : T := (p.1,p.2,p.1 ^^ p.2)
def profile (a : T) : Option P := if parity a then none else some (a.1,a.2.1)
def profiles (s : World) := (profile s.1,profile s.2)
def localBits (s : World) := (parity s.1,parity s.2)
def fixed (s : World) := (localBits s, s.1.1 ^^ s.2.1, s.1.2.1 ^^ s.2.2.1, s.1.2.2 ^^ s.2.2.2)
def zero : P := (false,false)
def axis : P := (true,false)
def diag (p : P) : World := (graph p, graph p)
theorem aligned_fails : ¬ Recovers fixed profiles := by
  intro h
  have hh := (Obelisk.recovery_iff_constant_on_fibres fixed profiles).mp h
  exact (by decide : profiles (diag zero) ≠ profiles (diag axis)) (hh _ _ rfl)
theorem alone_fails : ¬ Recovers parity profile := by
  intro h
  exact (by decide : profile (graph zero) ≠ profile (graph axis))
    ((Obelisk.recovery_iff_constant_on_fibres parity profile).mp h _ _ rfl)

-- The four off-diagonal encounters AB, AC, BA, CA.
def four (s : World) : P × P :=
  ((s.1.1 ^^ s.2.2.1,s.1.1 ^^ s.2.2.2),(s.1.2.1 ^^ s.2.1,s.1.2.2 ^^ s.2.1))
def joint (s : World) := (localBits s,four s)
def decode (r : P × P × P) : World :=
  let a := r.1.1 ^^ r.2.2.1 ^^ r.2.2.2
  let b := r.1.2 ^^ r.2.1.1 ^^ r.2.1.2
  ((a,b ^^ r.2.2.1,b ^^ r.2.2.2),(b,a ^^ r.2.1.1,a ^^ r.2.1.2))
theorem exact_read : ∀ s, decode (joint s) = s := by
  intro s
  rcases s with ⟨⟨a,b,c⟩,d,e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
theorem sufficient : Recovers joint profiles := by
  apply (Obelisk.recovery_iff_constant_on_fibres joint profiles).mpr
  intro s t h
  exact congrArg profiles ((exact_read s).symm.trans ((congrArg decode h).trans (exact_read t)))

-- Symmetric alternative with all six cross-encounters.
def unmask (a b : T) : T :=
  (parity a ^^ (a.2.1 ^^ b.1) ^^ (a.2.2 ^^ b.1),
   parity a ^^ (a.2.2 ^^ b.2.1) ^^ (a.1 ^^ b.2.1),
   parity a ^^ (a.1 ^^ b.2.2) ^^ (a.2.1 ^^ b.2.2))
theorem cancel_other : ∀ a b, unmask a b = a := by
  rintro ⟨a,b,c⟩ ⟨d,e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
def leftRecord (s : World) := (localBits s,(unmask s.1 s.2).1,(unmask s.1 s.2).2.1)
theorem left_sufficient : Recovers leftRecord (fun s => profile s.1) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro s t h
  simp only [leftRecord,localBits,cancel_other,Prod.mk.injEq] at h
  simp only [profile,h.1.1,h.2.1,h.2.2]

-- True for any repair alphabet, with no assumption of linearity.
def fourP : List P := [zero,axis,(false,true),(true,true)]
def charts : List World := fourP.flatMap fun p => fourP.map fun q => (graph p,graph q)
def diagonal : List World := fourP.map diag
theorem lower {D : Type} (f : World → D) (all : List D) (covers : ∀ s, f s ∈ all)
    {Z : Type} (target : World → Z) (base : World → P) (rows : List World)
    (sep : rows.Pairwise (fun x y => base x = base y ∧ target x ≠ target y))
    (ok : Recovers (fun s => (base s, f s)) target) : rows.length ≤ all.length := by
  have law := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  have inj : (rows.map f).Nodup := by
    rw [List.Nodup,List.pairwise_map]
    exact sep.imp (fun {a b} h e => h.2 (law a b (Prod.ext h.1 e)))
  rw [← List.length_map (f := f)]
  apply inj.length_le_of_subset
  intro v hv
  obtain ⟨s,_,rfl⟩ := List.mem_map.mp hv
  exact covers s

theorem joint_min {D : Type} (f : World → D) (all : List D) (covers : ∀ s, f s ∈ all)
    (ok : Recovers (fun s => (localBits s,f s)) profiles) : 16 ≤ all.length :=
  lower f all covers profiles localBits charts (by decide +kernel) ok
theorem left_min {D : Type} (f : World → D) (all : List D) (covers : ∀ s, f s ∈ all)
    (ok : Recovers (fun s => (localBits s,f s)) (fun s => profile s.1)) : 4 ≤ all.length :=
  lower f all covers (fun s => profile s.1) localBits diagonal (by decide +kernel) ok
end Paired

namespace Ports
open ObeliskV6.Bridges.QuaternionFourClass
set_option maxHeartbeats 32000000
set_option maxRecDepth 6000
def v (x : G) : Nat := x.val%4
def p (x : G) : Bool := decide (aa x = 1)
def cycle (x : G) : G :=
  ⟨(4*(x.val/4) + (if v x = 0 then 0 else v x % 3 + 1)) % 16, by omega⟩
def matchPort (x y : G) : G :=
  if v (cycle x) = v y then cycle x else cycle (cycle x)
-- All tests below are operation equalities. The ports never request aa.
def different (x y : G) : Bool :=
  let z := matchPort x y
  !(z == y || z == gmul (gmul y y) y)
def tri (a b c : G) : Bool := !(gmul a b == c || gmul b a == c)
def letter (x : G) : Prop := 9 ≤ x.val ∧ x.val ≤ 11
theorem rotateProduct : ∀ x y, cycle (gmul x y) = gmul (cycle x) (cycle y) := by decide +kernel
theorem rotateMarks : cycle 9 = 10 ∧ cycle 10 = 11 ∧ cycle 11 = 9 := by decide +kernel
theorem cube : ∀ x, cycle (cycle (cycle x)) = x := by decide +kernel
theorem mismatch : ∀ x y, v x ≠ 0 → v y ≠ 0 → v x ≠ v y →
    different x y = (p x ^^ p y) := by decide +kernel
theorem localBit : ∀ a b c, v a = 1 → v b = 2 → v c = 3 →
    tri a b c = (p a ^^ p b ^^ p c) := by decide +kernel
theorem read_one (a b c y : G) (ha : v a = 1) (hb : v b = 2) (hc : v c = 3)
    (hy : v y = 1) :
    (tri a b c ^^ different b y ^^ different c y) = p a := by
  rw [localBit a b c ha hb hc,mismatch b y (by omega) (by omega) (by omega),
      mismatch c y (by omega) (by omega) (by omega)]
  cases p a <;> cases p b <;> cases p c <;> cases p y <;> rfl

-- Rotation is induced by two available visible rows, in either orientation.
def turn (t x : Nat) := if x = 0 ∨ t = 0 ∨ x = t then x else x ^^^ t
theorem twoTurns : ∀ x : G, turn 1 (turn 2 (v x)) = v (cycle x) ∧
    turn 2 (turn 1 (v x)) = v (cycle (cycle x)) := by decide +kernel
-- Every element is generated by the three empty-history extensions.
def word : List G → G
  | [] => 0
  | x::xs => gmul x (word xs)
theorem reroute (w : List G) : word (w.map cycle) = cycle (word w) := by
  induction w with
  | nil => rfl
  | cons a w ih => simp only [List.map_cons,word,ih,rotateProduct]
theorem all_reachable : ∀ g : G, (([0,9,10,11] : List G).any fun a =>
    ([0,9,10,11] : List G).any fun b => ([0,9,10,11] : List G).any fun c =>
       word [a,b,c] == g) = true := by decide +kernel
end Ports

namespace Ports
open ObeliskV6.Bridges.QuaternionFourClass Paired
structure Field where
  a : G
  b : G
  c : G
  ha : v a = 1
  hb : v b = 2
  hc : v c = 3
def coords (u : Field) : T := (p u.a,p u.b,p u.c)
def state (s : Field × Field) : World := (coords s.1,coords s.2)
def contact (s : Field × Field) : P × P × P :=
  let u := s.1
  let w := s.2
  ((tri u.a u.b u.c,tri w.a w.b w.c),
    (different u.a w.b,different u.a w.c),(different u.b w.a,different u.c w.a))
theorem actual (s : Field × Field) : contact s = joint (state s) := by
  rcases s with ⟨⟨a,b,c,ha,hb,hc⟩,d,e,f,hd,he,hf⟩
  change ((tri a b c,tri d e f),(different a e,different a f),different b d,different c d) = _
  rw [localBit a b c ha hb hc,localBit d e f hd he hf,
    mismatch a e (by omega) (by omega) (by omega),
    mismatch a f (by omega) (by omega) (by omega),
    mismatch b d (by omega) (by omega) (by omega),
    mismatch c d (by omega) (by omega) (by omega)]
  rfl
theorem self_description : Recovers contact state := by
  apply (Obelisk.recovery_iff_constant_on_fibres contact state).mpr
  intro s t h
  rw [actual,actual] at h
  exact (exact_read _).symm.trans ((congrArg decode h).trans (exact_read _))

def lift (t : T) : Field :=
  ⟨if t.1 then 9 else 1,if t.2.1 then 10 else 2,if t.2.2 then 11 else 3,
   by split <;> rfl, by split <;> rfl, by split <;> rfl⟩
def realize (s : World) := (lift s.1,lift s.2)
theorem sections (s : World) : state (realize s) = s := by
  rcases s with ⟨⟨a,b,c⟩,d,e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl

-- An uncalibrated route may be conjugated by an invisible common shear.
def shear (g : G) : G := ⟨(g.val + 8*(g.val%2))%16,by omega⟩
def otherCycle (g : G) := shear (cycle (shear g))
theorem automorphism : (∀ x y, shear (gmul x y) = gmul (shear x) (shear y)) ∧
    (∀ x, shear (shear x) = x ∧ v (shear x) = v x ∧ v (otherCycle x) = v (cycle x) ∧
       otherCycle (shear x) = shear (cycle x)) := by decide +kernel
def mapField (u : Field) : Field :=
  ⟨shear u.a,shear u.b,shear u.c,((automorphism.2 u.a).2.1).trans u.ha,
   ((automorphism.2 u.b).2.1).trans u.hb,((automorphism.2 u.c).2.1).trans u.hc⟩
theorem no_unmarked {Y : Type} (read : Field × Field → Y)
    (symm : ∀ u w, read (u,w) = read (mapField u,mapField w)) :
    ¬ Recovers read (fun s => profile (coords s.1)) := by
  intro h
  let u := lift (graph zero)
  have he := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (symm u u)
  exact (by decide : profile (coords (lift (graph zero))) ≠
    profile (coords (mapField (lift (graph zero))))) he
#print axioms self_description
#print axioms no_unmarked
#print axioms Paired.left_min
#print axioms Paired.joint_min
#print axioms Paired.left_sufficient
#print axioms Paired.sufficient
#print axioms Paired.aligned_fails
#print axioms Paired.alone_fails
#print axioms twoTurns
#print axioms read_one
#print axioms reroute
#print axioms all_reachable
end Ports

namespace Intrinsic
open Paired
-- Active labels A,B,C = 1,2,3. k gives shifts at A,B, then C by additivity.
def k3 (k : P) := k.1 ^^ k.2
-- N = I + R + R^2 has central coordinate t(x) + k(R x).
def norm (k : P) (t : T) : T :=
  (t.1 ^^ k.2, t.2.1 ^^ k3 k, t.2.2 ^^ k.1)
abbrev Hidden := P × World
def normal (h : Hidden) : World := (norm h.1 h.2.1,norm h.1 h.2.2)
-- XY uses R if Y follows X, otherwise R squared. No primitive returns k.
def record (h : Hidden) : P × P × P :=
  let k := h.1
  let x := h.2.1
  let y := h.2.2
  (localBits h.2, (x.1 ^^ k.1 ^^ y.2.1, x.1 ^^ k.1 ^^ k.2 ^^ y.2.2),
    (x.2.1 ^^ k.2 ^^ k3 k ^^ y.1,x.2.2 ^^ k3 k ^^ y.1))
theorem sameTriangle (k : P) (t : T) : parity (norm k t) = parity t := by
  rcases k with ⟨a,b⟩
  rcases t with ⟨c,d,e⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> rfl
theorem factor (h : Hidden) : record h = joint (normal h) := by
  rcases h with ⟨⟨i,j⟩,x,y⟩
  simp only [joint,normal,record,localBits,sameTriangle,Prod.mk.injEq,true_and]
  simp only [norm,k3,four,Prod.mk.injEq]
  refine ⟨⟨?_,?_⟩,?_,?_⟩
  · cases i <;> cases j <;> cases x.1 <;> cases y.2.1 <;> rfl
  · cases i <;> cases j <;> cases x.1 <;> cases y.2.2 <;> rfl
  · cases i <;> cases j <;> cases x.2.1 <;> cases y.1 <;> rfl
  · cases i <;> cases j <;> cases x.2.2 <;> cases y.1 <;> rfl

theorem relative : Recovers record normal := by
  apply (Obelisk.recovery_iff_constant_on_fibres record normal).mpr
  intro x y h
  rw [factor,factor] at h
  exact (exact_read _).symm.trans ((congrArg decode h).trans (exact_read _))

-- For a fixed relative world, vary the four possible transports.
def alt (k : P) : Hidden := (k,(norm k (graph zero),norm k (graph zero)))
def absTarget (h : Hidden) := profiles h.2
theorem no_absolute : ¬ Recovers record absTarget := by
  intro h
  have bad := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h (alt zero) (alt axis) rfl
  exact (by decide : absTarget (alt zero) ≠ absTarget (alt axis)) bad
theorem absolute_min {D : Type} (f : Hidden → D) (all : List D) (covers : ∀ s, f s ∈ all)
    (ok : Recovers (fun s => (record s,f s)) absTarget) : 4 ≤ all.length := by
  have law := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  let l := fourP.map alt
  have pairs : l.Pairwise (fun x y => record x = record y ∧ absTarget x ≠ absTarget y) := by
    unfold l
    decide +kernel
  have inj : (l.map f).Nodup := by
    rw [List.Nodup,List.pairwise_map]
    exact pairs.imp (fun {a b} h e => h.2 (law a b (Prod.ext h.1 e)))
  have size : (l.map f).length = 4 := by rw [List.length_map]; rfl
  rw [← size]
  apply inj.length_le_of_subset
  intro v hv
  obtain ⟨s,_,rfl⟩ := List.mem_map.mp hv
  exact covers s

theorem invol (k : P) (t : T) : norm k (norm k t) = t := by
  simp [norm]
theorem absolute_sufficient : Recovers (fun s : Hidden => (record s,s.1)) absTarget := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  obtain ⟨a,b⟩ := Prod.mk.inj h
  have hh := (Obelisk.recovery_iff_constant_on_fibres _ _).mp relative _ _ a
  have eq := congrArg (fun w : World => (norm y.1 w.1,norm y.1 w.2)) hh
  simp only [normal,b,invol] at eq
  exact congrArg profiles eq
#print axioms relative
#print axioms no_absolute
#print axioms absolute_min
#print axioms absolute_sufficient
end Intrinsic

namespace Menu
open Paired
abbrev Mask := Fin 64
def bit (m : Mask) (i : Nat) : Bool := m.val.testBit i
def size (m : Mask) := (List.range 6).countP (bit m)
def view (m : Mask) (s : World) :=
  let x := s.1
  let y := s.2
  (localBits s,
   (bit m 0 && (x.1 ^^ y.2.1)),(bit m 1 && (x.1 ^^ y.2.2)),
   (bit m 2 && (x.2.1 ^^ y.1)),(bit m 3 && (x.2.1 ^^ y.2.2)),
   (bit m 4 && (x.2.2 ^^ y.1)),(bit m 5 && (x.2.2 ^^ y.2.1)))
def empty := diag zero
def witness (m : Mask) (s : World) : Bool :=
  (view m s == view m empty) && !(profile s.1 == profile empty.1)
set_option maxHeartbeats 30000000
set_option maxRecDepth 10000
theorem short : ∀ m : Mask, size m < 4 → charts.any (witness m) = true := by decide +kernel
theorem four_needed (m : Mask)
    (ok : Recovers (view m) (fun s => profile s.1)) : 4 ≤ size m := by
  have law := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  by_cases h : size m < 4
  · obtain ⟨s,_,hs⟩ := List.any_eq_true.mp (short m h)
    simp [witness] at hs
    have bad : profile s.1 = profile empty.1 := law s empty hs.1
    exact (hs.2 bad).elim
  · exact Nat.le_of_not_gt h

theorem four_enough : size 23 = 4 ∧ Recovers (view 23) profiles := by
  refine ⟨by decide,(Obelisk.recovery_iff_constant_on_fibres _ _).mpr ?_⟩
  intro x y h
  let extract := fun r : P × Bool × Bool × Bool × Bool × Bool × Bool =>
    (r.1,(r.2.1,r.2.2.1),r.2.2.2.1,r.2.2.2.2.2.1)
  have e : joint x = joint y := congrArg extract h
  exact (Obelisk.recovery_iff_constant_on_fibres joint profiles).mp sufficient x y e
#print axioms four_needed
#print axioms four_enough
end Menu

namespace Lifted
open Paired Intrinsic Ports ObeliskV6.Bridges.QuaternionFourClass
set_option maxHeartbeats 30000000
set_option maxRecDepth 6000
def pair (i : Fin 4) : P := (decide (i.val%2 = 1), decide (i.val/2 = 1))
def shift (i : Fin 4) (x : G) : Bool :=
  match v x with | 1 => (pair i).1 | 2 => (pair i).2 | 3 => k3 (pair i) | _ => false
def rot (i : Fin 4) (x : G) := if shift i x then gmul 8 (cycle x) else cycle x
def normBit (i : Fin 4) (x : G) := p x ^^ p (rot i x) ^^ p (rot i (rot i x))
def test (i : Fin 4) (x y : G) :=
  let z := if v (rot i x) = v y then rot i x else rot i (rot i x)
  !(z == y || z == gmul (gmul y y) y)
theorem action : ∀ i x y, rot i (gmul x y) = gmul (rot i x) (rot i y) := by decide +kernel
theorem order : ∀ i x, rot i (rot i (rot i x)) = x ∧ v (rot i x) = v (cycle x) := by decide +kernel
theorem read : ∀ i x y, v x ≠ 0 → v y ≠ 0 → v x ≠ v y →
    test i x y = (normBit i x ^^ normBit i y) := by decide +kernel
theorem offset : ∀ i x, normBit i x = (p x ^^ shift i (cycle x)) := by decide +kernel
theorem bits (i : Fin 4) (x : Field) :
    (normBit i x.a,normBit i x.b,normBit i x.c) = norm (pair i) (coords x) := by
  have cases3 : ∀ j g, (v g = 1 → normBit j g = (p g ^^ (pair j).2)) ∧
      (v g = 2 → normBit j g = (p g ^^ k3 (pair j))) ∧
      (v g = 3 → normBit j g = (p g ^^ (pair j).1)) := by decide +kernel
  exact Prod.ext ((cases3 i _).1 x.ha) (Prod.ext ((cases3 i _).2.1 x.hb) ((cases3 i _).2.2 x.hc))
def aligned (i : Fin 4) (x : Field) : T := (normBit i x.a,normBit i x.b,normBit i x.c)
def observation (s : Fin 4 × Field × Field) :=
  let i := s.1
  let l := s.2.1
  let r := s.2.2
  ((tri l.a l.b l.c,tri r.a r.b r.c),(test i l.a r.b,test i l.a r.c),
    (test i l.b r.a,test i l.c r.a))
def goal (s : Fin 4 × Field × Field) := (aligned s.1 s.2.1,aligned s.1 s.2.2)
theorem unchanged (i : Fin 4) (x : Field) : tri x.a x.b x.c = parity (aligned i x) := by
  unfold aligned
  rw [bits,sameTriangle]
  exact localBit _ _ _ x.ha x.hb x.hc
theorem implemented (s : Fin 4 × Field × Field) : observation s = joint (goal s) := by
  rcases s with ⟨i,l,r⟩
  have la := l.ha
  have lb := l.hb
  have lc := l.hc
  have ra := r.ha
  have rb := r.hb
  have rc := r.hc
  change ((tri l.a l.b l.c,tri r.a r.b r.c),(test i l.a r.b,test i l.a r.c),
    (test i l.b r.a,test i l.c r.a)) = _
  rw [unchanged i l,unchanged i r,read i l.a r.b (by omega) (by omega) (by omega),
    read i l.a r.c (by omega) (by omega) (by omega),
    read i l.b r.a (by omega) (by omega) (by omega),
    read i l.c r.a (by omega) (by omega) (by omega)]
  rfl
theorem actual_relative : Recovers observation goal := by
  apply (Obelisk.recovery_iff_constant_on_fibres observation goal).mpr
  intro x y h
  rw [implemented,implemented] at h
  exact (exact_read _).symm.trans ((congrArg decode h).trans (exact_read _))
#print axioms actual_relative
#print axioms action
#print axioms order
#print axioms offset
end Lifted
