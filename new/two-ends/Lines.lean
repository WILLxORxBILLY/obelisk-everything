import Paths
import Junction
import Incidence
open Preservation ObeliskUnified ObeliskDictionary
namespace Lines
-- Graph of successful right composition on ordered, distinct IDs.
-- On coordinate inputs assume distinct IDs have nonparallel directions.
def Makes (x a y : LineVal) : Prop := x.q = a.p ∧ y.p = x.p ∧ y.q = a.q

theorem ext (x y : LineVal) (a : x.p = y.p) (b : x.q = y.q) : x = y := by
  cases x; cases y; grind

theorem move (x y : LineVal) : (∃ a, Makes x a y) ↔ x.p = y.p ∧ x.q ≠ y.q := by
  constructor
  · rintro ⟨a,h⟩
    have := a.distinct
    unfold Makes at h
    grind
  · rintro ⟨e,h⟩
    exact ⟨⟨x.q,y.q,h⟩,rfl,e.symm,rfl⟩

theorem unique_rhs {x y a b : LineVal} (h : Makes x a y) (k : Makes x b y) : a = b :=
  ext _ _ (h.1.symm.trans k.1) (h.2.2.symm.trans k.2.2)

theorem fixed_rhs {x y a z : LineVal} (h : Makes x a z) (k : Makes y a z) : x = y :=
  ext _ _ (h.2.1.symm.trans k.2.1) (h.1.trans k.1.symm)

def flip (x : LineVal) : LineVal := ⟨x.q,x.p,Ne.symm x.distinct⟩
theorem reverse_iff {x a y b : LineVal} (h : Makes x a y) :
    Makes y b x ↔ b = flip a := by
  have k : Makes y (flip a) x := ⟨h.2.2,h.2.1.symm,h.1⟩
  exact ⟨fun e => unique_rhs e k,fun e => e.symm ▸ k⟩

structure Chain where
  p : Nat
  q : Nat
  r : Nat
  pq : p ≠ q
  qr : q ≠ r
  pr : p ≠ r

def left (c : Chain) : LineVal := ⟨c.p,c.q,c.pq⟩
def right (c : Chain) : LineVal := ⟨c.q,c.r,c.qr⟩
def out (c : Chain) : LineVal := ⟨c.p,c.r,c.pr⟩
theorem comp (c : Chain) : Makes (left c) (right c) (out c) := ⟨rfl,rfl,rfl⟩

theorem fibre (c d : Chain) : out c = out d ↔ c.p = d.p ∧ c.r = d.r :=
  ⟨fun h => ⟨congrArg LineVal.p h,congrArg LineVal.q h⟩,fun h => ext _ _ h.1 h.2⟩

theorem exact_side {X Z : Type} (c : X → Chain) (s : X → Z) :
    Covers (fun i => (out (c i), s i)) (fun i => c i) ↔
    ∀ i j, out (c i) = out (c j) → s i = s j → (c i).q = (c j).q := by
  constructor
  · exact fun h i j e f => congrArg Chain.q (h i j (Prod.ext e f))
  · intro ok i j e
    have g : out (c i) = out (c j) := congrArg Prod.fst e
    have h := ok i j g (congrArg Prod.snd e)
    obtain ⟨a,b⟩ := (fibre _ _).mp g
    change c i = c j
    revert h a b
    cases c i; cases c j; grind

def touch (x : LineVal) (i : Nat) := x.p == i || x.q == i
theorem incidence (x : LineVal) (i : Nat) :
    compareLinePortCases i [x] = [if touch x i then 1 else 0] := rfl

theorem unoriented (x y : LineVal) :
    touch x = touch y ↔ x = y ∨ x = flip y := by
  constructor
  · intro h
    have a := congrFun h x.p
    have b := congrFun h x.q
    have c := x.distinct
    simp [touch] at a b
    by_cases e : x.p = y.p
    · left; apply ext <;> grind
    · right; apply ext <;> simp only [flip] <;> grind
  · rintro (rfl|rfl)
    · rfl
    · funext i; simp [touch, flip, Bool.or_comm]

theorem cancel_shared (c : Chain) (i : Nat) :
    otherBit (touch (left c) i) (touch (right c) i) = touch (out c) i ∧
    changeBit (touch (left c) i) (touch (right c) i) = (c.q == i) := by
  have := c.pq
  have := c.qr
  have := c.pr
  unfold otherBit changeBit touch left right out
  by_cases a : c.p = i <;> by_cases b : c.q = i <;> by_cases d : c.r = i <;> simp [a,b,d] <;> grind

-- The common port and one leg's two incidences recover its other end.
theorem joint : Covers (fun c => (touch (left c),touch (right c))) (@id Chain) := by
  intro c d e
  have l : touch (left c) = touch (left d) := congrArg Prod.fst e
  have r : touch (right c) = touch (right d) := congrArg Prod.snd e
  have a := (unoriented _ _).mp l
  have b := (unoriented _ _).mp r
  cases c; cases d
  simp only [left,right,flip,LineVal.mk.injEq,id,Chain.mk.injEq] at a b ⊢
  grind

theorem with_leg (l : Bool) : Covers
    (fun c => (touch (out c),touch (if l then left c else right c))) (@id Chain) := by
  intro c d e
  apply joint
  have h : touch (out c) = touch (out d) := congrArg Prod.fst e
  have k := congrArg Prod.snd e
  have xorEq (i : Nat) := ((cancel_shared c i).1.trans (congrFun h i)).trans (cancel_shared d i).1.symm
  cases l
  · have r : touch (right c) = touch (right d) := k
    refine Prod.ext ?_ r
    funext i
    exact (by decide : ∀ a b x y : Bool, otherBit a b = otherBit x y → b = y → a = x)
      _ _ _ _ (xorEq i) (congrFun r i)
  · have a : touch (left c) = touch (left d) := k
    refine Prod.ext a ?_
    funext i
    exact (by decide : ∀ a b x y : Bool, otherBit a b = otherBit x y → a = x → b = y)
      _ _ _ _ (xorEq i) (congrFun a i)

-- Endpoints of any finite path of successful right compositions keep p.
-- For the complete menu on a bank, any new q in that same bank is possible.
def edge {X : Type} (bank : X → LineVal) (i j : X) := ∃ a, Makes (bank i) a (bank j)
theorem survives {X Z R : Type} (bank : X → LineVal) (r : X → R) (q : X → Z)
    (same : Covers bank q) :
    Pool (edge bank) r q ↔ Covers r q ∧ Covers (fun i => (bank i).p) q := by
  rw [pool_iff]
  constructor
  · rintro ⟨h,k⟩
    refine ⟨h,?_⟩
    intro i j e
    by_cases a : (bank i).q = (bank j).q
    · exact same i j (ext _ _ e a)
    · exact k i j ((move _ _).mpr ⟨e,a⟩)
  · exact fun h => ⟨h.1,fun i j e => h.2 i j ((move _ _).mp e).1⟩

-- Check the actual evaluated case tables, independently of the compiler's
-- per-judgment certificates. The oriented line in both histories is identical.
def rows (l r o : List LineVal) :=
  ((l.zip r).zip o).all (fun ((x,a),y) => x.q == a.p && y.p == x.p && y.q == a.q)
open Cert_Incidence in
theorem checked_paths :
    case_lhs.length = 24 ∧ case_rhs.length = 24 ∧ case_composite.length = 24 ∧
    (case_lhs.zip case_rhs).Nodup ∧ rows case_lhs case_rhs case_composite = true ∧
    (case_lhs ++ case_rhs).all (fun x => x.p < 4 && x.q < 4) = true := by decide

open Cert_Junction in
theorem checked_junction :
    rows case_leftLegs case_rightLegs case_outside = true ∧
    case_outside = [⟨0,2,by decide⟩,⟨0,2,by decide⟩] ∧
    case_restore = case_leftLegs ∧ case_exchange = case_leftLegs.reverse ∧
    Obelisk.ExteriorField.bracket cp_0 cr_0 ≠ 0 ∧
    Obelisk.ExteriorField.bracket cp_1 cr_1 ≠ 0 := by decide

#print axioms checked_paths
#print axioms checked_junction
#print axioms ext
#print axioms move
#print axioms unique_rhs
#print axioms fixed_rhs
#print axioms reverse_iff
#print axioms comp
#print axioms fibre
#print axioms exact_side
#print axioms incidence
#print axioms unoriented
#print axioms cancel_shared
#print axioms joint
#print axioms with_leg
#print axioms survives
end Lines
