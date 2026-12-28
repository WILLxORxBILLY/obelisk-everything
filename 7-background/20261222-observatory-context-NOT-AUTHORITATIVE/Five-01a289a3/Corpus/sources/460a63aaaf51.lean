import Obelisk.Recovery
import ObeliskV6.Bridges.ReturnRecovery
import ObeliskV6.Bridges.CosetTransport

/-!
# Two operational selectors for a shared transport law

**Stated choice.** Use active unequal visible labels on two records.
Test the lift of the resulting cycle or recover idle versus double
exchange at a known preparation. The test and the rank-one two-coset
boundary share the parameter t by the definition of Admits. The separate four-slot machine compares
triangles with repeats and requires an explicit identification of products.
-/
namespace ObeliskV6.Bridges.ExchangeSelectors
open Obelisk.Readings.ClosureMemory
open Obelisk.Readings.PortRecovery (V xor F)
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.GluingRecovery
open ObeliskV6.Bridges.CosetTransport

abbrev a : G := 9
abbrev b : G := 10
abbrev c : G := 11

namespace Two

set_option maxHeartbeats 5000000
def chi (y a : V) := y != 0 && a != 0 && y != a
def lo (y : V) := y.val % 2 == 1
def hi (y : V) := y.val / 2 == 1
def pairing (y a : V) := (lo y && hi a) ^^ (hi y && lo a)

theorem alternating :
    (∀ y a, chi y a = pairing y a) ∧
    (∀ y, pairing y y = false) ∧
    (∀ y z a, pairing (xor y z) a = (pairing y a ^^ pairing z a)) ∧
    (∀ y a b, pairing y (xor a b) = (pairing y a ^^ pairing y b)) ∧
    (∀ y, (∀ a, pairing y a = false) ↔ y = 0) ∧
    (∀ a, (∀ y, pairing y a = false) ↔ a = 0) := by decide +kernel

def s (a y : V) := xor y (if chi y a then a else 0)
def turn (y : V) := s 1 (s 2 y)
def back (y : V) := s 2 (s 1 y)
theorem generated :
    (∀ a y, s a (s a y) = y) ∧
    (∀ a, a ≠ 0 → ∃ y, s a y ≠ y) ∧
    (∀ a y z, s a (xor y z) = xor (s a y) (s a z)) ∧
    (∀ y, turn (turn y) = back y ∧ back (back y) = turn y ∧
      turn (turn (turn y)) = y ∧ back (back (back y)) = y ∧
      (turn y = y ↔ y = 0) ∧ (back y = y ↔ y = 0)) ∧
    back 1 = 3 ∧ back 3 = 2 ∧ back 2 = 1 ∧
    turn 1 = 2 ∧ turn 2 = 3 ∧ turn 3 = 1 := by decide +kernel

-- Coordinates r^i m^e mod the centre are (i mod 2,e).
def vis (x : E) : V := ⟨x.val%2 + 2*(x.val/4),by omega⟩
theorem quotient :
    (∀ t x y, vis (prod t x y) = xor (vis x) (vis y)) ∧
    (∀ t x, (∀ y, prod t x y = prod t y x) ↔ vis x = 0) ∧
    (∀ t x y, vis x = vis y ↔ x = y ∨ x = prod t 2 y) ∧
    (∀ v, ∃ x, vis x = v) := by decide +kernel

def Lifts (op : Law) (p : V → V) :=
  ∃ f : E → E, (∀ x y, f (op x y) = op (f x) (f y)) ∧
    (∀ x y, f x = f y → x = y) ∧ (∀ y, ∃ x, f x = y) ∧
    ∀ x, vis (f x) = p (vis x)

theorem obstruction :
    (∀ x, vis x = 1 → D x x = 2) ∧
    (∀ x, vis x = 2 ∨ vis x = 3 → D x x = 0) ∧
    (∀ x, vis x ≠ 0 → H x x = 2) := by decide +kernel

theorem impossible (p : V → V) (h : p 1 = 2 ∨ p 1 = 3) : ¬ Lifts D p := by
  rintro ⟨f,hom,inj,_,proj⟩
  have z : f 0 = 0 := (by decide : ∀ a, a = D a a → a = 0) _ (hom 0 0)
  have e : f 2 = f 0 := by
    change f (D 1 1) = f 0
    rw [hom,z]
    apply obstruction.2.1
    rw [proj]; exact h
  exact (by decide : (2:E) ≠ 0) (inj 2 0 e)

theorem lift_iff (t : Bool) :
    (Lifts (prod t) turn ↔ t = true) ∧ (Lifts (prod t) back ↔ t = true) := by
  cases t
  · exact ⟨iff_of_false (impossible turn (by decide)) (by decide),
      iff_of_false (impossible back (by decide)) (by decide)⟩
  · exact ⟨iff_of_true ⟨cycleMap,by decide +kernel⟩ rfl,
      iff_of_true ⟨fun a => cycleMap (cycleMap a),by decide +kernel⟩ rfl⟩

end Two

namespace Return

set_option maxHeartbeats 6000000
def Reads {X Y Z : Type} (r : X → Y) (k : X → Z) :=
  ∃ d : {v // ∃ x, r x = v} → Z, ∀ x, d ⟨r x,x,rfl⟩ = k x
theorem fibres {X Y Z : Type} (r : X → Y) (k : X → Z) :
    Reads r k ↔ ∀ x y, r x = r y → k x = k y :=
  Obelisk.recovery_iff_constant_on_fibres r k

-- A tag sufficient alongside r must separate every collision across targets.
theorem repair {X Y Z U : Type} (r : X → Y) (k : X → Z) (tag : X → U) :
    Reads (fun x => (r x,tag x)) k ↔ ∀ x y, r x = r y → k x ≠ k y → tag x ≠ tag y := by
  rw [fibres]; simp only [Prod.mk.injEq]; grind

def odd (i : V) : E := ⟨4+i.val,by omega⟩
abbrev Trial := Bool × V
def after (t : Bool) (start : E) (w : Trial) :=
  if w.1 then prod t (odd w.2) (prod t (odd w.2) start) else start
def Round (t : Bool) := ∀ start, Reads (after t start) Prod.fst

theorem squares : ∀ i, D (odd i) (odd i) = 0 ∧ H (odd i) (odd i) = 2 := by decide
theorem collision : ∀ p i, after false p (true,i) = after false p (false,i) ∧
    after true p (true,i) = H 2 p ∧ H 2 p ≠ p := by decide +kernel

theorem round_iff (t : Bool) : Round t ↔ t = true := by
  constructor
  · intro h
    cases t
    · have bad := (fibres _ _).mp (h 0) (true,0) (false,0) (collision 0 0).1
      contradiction
    · rfl
  · rintro rfl p
    rw [fibres]
    rintro ⟨b,i⟩ ⟨c,j⟩
    exact (by decide +kernel : ∀ p b i c j, after true p (b,i) = after true p (c,j) → b = c) p b i c j

theorem least_bit (p : E) :
    Reads (fun w => (after false p w,w.1)) Prod.fst ∧
    ∀ (U : Type) (tag : Trial → U), Reads (fun w => (after false p w,tag w)) Prod.fst →
      ∀ i j, tag (false,i) ≠ tag (true,j) := by
  refine ⟨(repair _ _ _).mpr (fun _ _ _ ne => ne),?_⟩
  intro U tag h i j
  exact (repair _ _ _).mp h _ _ (collision p j).1.symm (by change false ≠ true; decide)

-- Slots 0,1 are ABC,BAC. Slots 2,3,4 are AA,BB,CC.
def tri (i : Fin 5) := decide (i.val < 2)
def panel {X : Type} (u v a b c : X) (i : Fin 5) :=
  match i with
  | 0 => u | 1 => v | 2 => a | 3 => b | 4 => c
def Apart {X : Type} (u v a b c : X) :=
  (a ≠ u ∧ a ≠ v) ∧ (b ≠ u ∧ b ≠ v) ∧ (c ≠ u ∧ c ≠ v)

theorem panel_iff {X : Type} (u v a b c : X) :
    Reads (panel u v a b c) tri ↔ Apart u v a b c := by
  rw [fibres]
  constructor
  · intro h
    exact ⟨⟨fun e => (by decide : tri 2 ≠ tri 0) (h 2 0 e),
      fun e => (by decide : tri 2 ≠ tri 1) (h 2 1 e)⟩,
      ⟨fun e => (by decide : tri 3 ≠ tri 0) (h 3 0 e),
      fun e => (by decide : tri 3 ≠ tri 1) (h 3 1 e)⟩,
      ⟨fun e => (by decide : tri 4 ≠ tri 0) (h 4 0 e),
      fun e => (by decide : tri 4 ≠ tri 1) (h 4 1 e)⟩⟩
  · intro h i j
    have cases5 : ∀ n : Fin 5, n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by decide
    have hi := cases5 i
    have hj := cases5 j
    unfold Apart at h
    rcases hi with rfl|rfl|rfl|rfl|rfl <;> rcases hj with rfl|rfl|rfl|rfl|rfl <;>
      simp [tri,panel] <;> grind

open ReturnRecovery.Rival in
theorem rival :
    let r := panel (mul (mul A ReturnRecovery.Rival.B) C) (mul (mul ReturnRecovery.Rival.B A) C) (mul A A) (mul ReturnRecovery.Rival.B ReturnRecovery.Rival.B) (mul C C)
    ¬ Reads r tri ∧ Reads (fun i => (r i,tri i)) tri ∧
    ∀ (U : Type) (tag : Fin 5 → U), Reads (fun i => (r i,tag i)) tri → tag 0 ≠ tag 3 := by
  intro r
  have bad : r 0 = r 3 := ReturnRecovery.Rival.collision.1
  exact ⟨fun h => (by decide : tri 0 ≠ tri 3) ((fibres _ _).mp h 0 3 bad),
    (repair _ _ _).mpr (fun _ _ _ ne => ne),
    fun _ _ h => (repair _ _ _).mp h 0 3 bad (by decide)⟩

end Return

namespace Return

abbrev X := V × V
abbrev Move := X → X
def Covers (f : Move) (v : V) := (∀ x, (f x).1 = xor x.1 v) ∧
  (∀ x y, f x = f y → x = y) ∧ ∀ y, ∃ x, f x = y
structure Machine where
  P : Move
  Q : Move
  R : Move
  p : Covers P 1
  q : Covers Q 2
  r : Covers R 3
  repeats : ∀ x, P (P x) ≠ x ∧ Q (Q x) ≠ x ∧ R (R x) ≠ x
  persists : ∀ x, P (Q (R x)) ≠ x ∧ Q (P (R x)) ≠ x ∧
    R (Q (P x)) ≠ x ∧ R (P (Q x)) ≠ x
  order : ∀ x, P (Q x) ≠ Q (P x)
  pr : ∀ x, P (R x) ≠ R (P x)
  qr : ∀ x, Q (R x) ≠ R (Q x)

namespace Machine
variable (m : Machine)
def S (x : X) := m.P (m.P x)
def T (x : X) := m.P (m.Q (m.R x))
def U (x : X) := m.Q (m.P (m.R x))
def Test := ∀ x, Reads (panel (m.T x) (m.U x) (m.S x) (m.Q (m.Q x)) (m.R (m.R x))) tri
def Common := ∀ x, m.Q (m.Q x) = m.S x ∧ m.R (m.R x) = m.S x

theorem home (x : X) :
    (m.S x).1 = x.1 ∧ (m.Q (m.Q x)).1 = x.1 ∧ (m.R (m.R x)).1 = x.1 ∧
    (m.T x).1 = x.1 ∧ (m.U x).1 = x.1 := by
  simp only [S,T,U,m.p.1,m.q.1,m.r.1]
  generalize x.1 = v
  revert v; decide

theorem fourth (x y : X) (h : (m.S x ≠ m.T x ∧ m.S x ≠ m.U x))
    (hy : y.1 = x.1) (p : y ≠ x) (q : y ≠ m.T x) (r : y ≠ m.U x) : y = m.S x := by
  obtain ⟨hs,_,_,ht,hu⟩ := m.home x
  have ne {a b : X} (ha : a.1 = x.1) (hb : b.1 = x.1) (d : a ≠ b) : a.2 ≠ b.2 :=
    fun e => d (Prod.ext (ha.trans hb.symm) e)
  have k := m.persists x
  exact Prod.ext (hy.trans hs.symm) (ReturnRecovery.shared x.2 (m.T x).2 (m.U x).2 y.2
    (m.S x).2 (ne rfl ht (Ne.symm k.1)) (ne rfl hu (Ne.symm k.2.1))
    (ne ht hu (m.order (m.R x))) ⟨ne hy rfl p,ne hy ht q,ne hy hu r⟩
    ⟨ne hs rfl (m.repeats x).1,ne hs ht h.1,ne hs hu h.2⟩)

theorem separate (h : m.Test) (x : X) : m.S x ≠ m.T x ∧ m.S x ≠ m.U x :=
  ((panel_iff _ _ _ _ _).mp (h x)).1

theorem common (h : m.Test) : m.Common := by
  intro x
  obtain ⟨s,q,r⟩ := (panel_iff _ _ _ _ _).mp (h x)
  exact ⟨m.fourth x _ s (m.home x).2.1 (m.repeats x).2.1 q.1 q.2,
    m.fourth x _ s (m.home x).2.2.1 (m.repeats x).2.2 r.1 r.2⟩

theorem exhaust (h : m.Test) (x y : X) (he : y.1 = x.1) :
    y = x ∨ y = m.S x ∨ y = m.T x ∨ y = m.U x := by
  have := m.fourth x y (m.separate h x) he
  grind

theorem sp (x : X) : m.P (m.S x) = m.S (m.P x) := rfl
theorem sq (h : m.Test) (x : X) : m.Q (m.S x) = m.S (m.Q x) := by
  rw [← (m.common h x).1,(m.common h (m.Q x)).1]
theorem sr (h : m.Test) (x : X) : m.R (m.S x) = m.S (m.R x) := by
  rw [← (m.common h x).2,(m.common h (m.R x)).2]
theorem injS (x y : X) (e : m.S x = m.S y) : x = y :=
  m.p.2.1 _ _ (m.p.2.1 _ _ e)

-- S cubed cannot be either triangle, since the reversed triangle
-- composed with the forward one is S cubed and has no fixed point.
theorem cube (h : m.Test) (x : X) :
    m.S (m.S (m.S x)) ≠ m.T x ∧ m.S (m.S (m.S x)) ≠ m.U x := by
  have a : m.R (m.Q (m.P (m.T x))) = m.S (m.S (m.S x)) := by
    change m.R (m.Q (m.S (m.Q (m.R x)))) = _
    rw [m.sq h,(m.common h _).1,m.sr h,m.sr h,(m.common h _).2]
  have b : m.R (m.P (m.Q (m.U x))) = m.S (m.S (m.S x)) := by
    unfold U
    rw [(m.common h _).1,m.sp]
    change m.R (m.S (m.S (m.R x))) = _
    rw [m.sr h,m.sr h,(m.common h _).2]
  exact ⟨fun e => (m.persists (m.T x)).2.2.1 (a.trans e),
    fun e => (m.persists (m.U x)).2.2.2 (b.trans e)⟩

theorem involution (h : m.Test) (x : X) : m.S (m.S x) = x := by
  have same (y : X) (e : y.1 = x.1) := m.exhaust h x (m.S y) ((m.home y).1.trans e)
  obtain ⟨hs,_,_,ht,hu⟩ := m.home x
  have a := same _ hs
  have b := same _ ((m.home (m.S x)).1.trans hs)
  have c := same _ ht
  have d := same _ hu
  have e := m.cube h x
  have f := m.separate h x
  have fix (y : X) : m.S y ≠ y := (m.repeats y).1
  have hinj := m.injS
  have ne : m.T x ≠ m.U x := m.order (m.R x)
  have p : m.T x ≠ x := (m.persists x).1
  have q : m.U x ≠ x := (m.persists x).2.1
  grind only

theorem other (h : m.Test) (x : X) : m.S (m.T x) = m.U x := by
  have he := m.exhaust h x (m.S (m.T x)) (((m.home _).1).trans (m.home x).2.2.2.1)
  have a := m.involution h x
  have b := m.separate h x
  have c : m.S (m.T x) ≠ m.T x := (m.repeats _).1
  have d : m.T x ≠ x := (m.persists _).1
  have hinj := m.injS
  grind only

end Machine
end Return

namespace Return.Machine

variable (m : Machine)

theorem qp (h : m.Test) (x : X) : m.Q (m.P x) = m.S (m.P (m.Q x)) := by
  obtain ⟨y,rfl⟩ := m.r.2.2 x
  exact (m.other h y).symm

theorem rq (h : m.Test) (x : X) : m.R (m.Q x) = m.S (m.Q (m.R x)) := by
  have eq : m.P (m.R (m.Q x)) = m.U x := by
    have he : (m.P (m.R (m.Q x))).1 = x.1 := by
      simp only [m.p.1,m.q.1,m.r.1]
      generalize x.1 = v; revert v; decide
    rcases m.exhaust h x _ he with e|e|e|e
    · have k := (m.persists (m.Q x)).2.1
      apply False.elim; apply k; rw [e]
    · have k := (m.separate h (m.Q x)).2
      apply False.elim; apply k
      unfold U; rw [e,m.sq h]
    · exact False.elim (m.qr x (m.p.2.1 _ _ e).symm)
    · exact e
  apply m.p.2.1
  rw [m.sp,eq]; exact (m.other h x).symm

theorem rp (h : m.Test) (x : X) : m.R (m.P x) = m.S (m.P (m.R x)) := by
  have eq : m.Q (m.R (m.P x)) = m.T x := by
    have he : (m.Q (m.R (m.P x))).1 = x.1 := by
      simp only [m.p.1,m.q.1,m.r.1]
      generalize x.1 = v; revert v; decide
    rcases m.exhaust h x _ he with e|e|e|e
    · have k := (m.persists (m.P x)).1
      apply False.elim; apply k; rw [e]
    · have k := (m.separate h (m.P x)).1
      apply False.elim; apply k
      unfold T; rw [e,m.sp]
    · exact e
    · exact False.elim (m.pr x (m.q.2.1 _ _ e).symm)
  apply m.q.2.1
  rw [m.sq h,eq]
  change m.T x = m.S (m.U x)
  rw [← m.other h,m.involution h]

end Return.Machine

namespace Return.Machine

variable (m : Machine)
set_option maxHeartbeats 8000000

def orbit (x : X) : G → X
  | 0 => x
  | 1 => m.Q (m.R x)
  | 2 => m.S (m.P (m.R x))
  | 3 => m.P (m.Q x)
  | 4 => m.S x
  | 5 => m.S (m.Q (m.R x))
  | 6 => m.P (m.R x)
  | 7 => m.S (m.P (m.Q x))
  | 8 => m.S (m.P (m.Q (m.R x)))
  | 9 => m.P x
  | 10 => m.Q x
  | 11 => m.R x
  | 12 => m.P (m.Q (m.R x))
  | 13 => m.S (m.P x)
  | 14 => m.S (m.Q x)
  | _ => m.S (m.R x)

def Acts (f : G → X) := ∀ g, m.P (f g) = f (gmul a g) ∧
  m.Q (f g) = f (gmul b g) ∧ m.R (f g) = f (gmul c g)

theorem action (h : m.Test) (x : X) : m.Acts (m.orbit x) := by
  have pp (y) : m.P (m.P y) = m.S y := rfl
  have qq (y) := (m.common h y).1
  have rr (y) := (m.common h y).2
  intro g
  have cases16 : ∀ i : G, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨
    i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 ∨ i = 14 ∨ i = 15 := by decide
  rcases cases16 g with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp only [orbit,pp,qq,rr,m.sp,m.sq h,m.sr h,m.qp h,m.rp h,m.rq h,m.involution h] <;>
    exact ⟨rfl,rfl,rfl⟩

theorem onto (h : m.Test) (x : X) : ∀ y, ∃ g, m.orbit x g = y := by
  let hit (y : X) := ∃ g, m.orbit x g = y
  have base (y : X) (e : y.1 = x.1) : hit y := by
    rcases m.exhaust h x y e with rfl | rfl | rfl | rfl
    · exact ⟨0,rfl⟩
    · exact ⟨4,rfl⟩
    · exact ⟨12,rfl⟩
    · exact ⟨8,m.other h x⟩
  have step (f : Move) (v : V) (l : G) (p : Covers f v)
      (q : ∀ g, f (m.orbit x g) = m.orbit x (gmul l g))
      (y : X) (e : y.1 = xor x.1 v) : hit y := by
    obtain ⟨z,rfl⟩ := p.2.2 y
    rw [p.1] at e
    obtain ⟨g,hg⟩ := base z ((by decide : ∀ a b c : V, xor a c = xor b c → a = b) _ _ _ e)
    exact ⟨gmul l g,(q g).symm.trans (congrArg f hg)⟩
  intro y
  have full : ∀ u v : V, v = u ∨ v = xor u 1 ∨ v = xor u 2 ∨ v = xor u 3 := by decide
  rcases full x.1 y.1 with e|e|e|e
  · exact base y e
  · exact step _ _ a m.p (fun g => (m.action h x g).1) y e
  · exact step _ _ b m.q (fun g => (m.action h x g).2.1) y e
  · exact step _ _ c m.r (fun g => (m.action h x g).2.2) y e

def pack (y : X) : G := ⟨4*y.1.val+y.2.val,by omega⟩
theorem faithful16 (f : G → X) (sur : ∀ y, ∃ g, f g = y) (i j : G) (e : f i = f j) : i = j := by
  apply Classical.byContradiction; intro ne
  let rest := (List.finRange 16).erase i
  have cover : List.finRange 16 ⊆ rest.map (fun g => pack (f g)) := by
    intro k _
    obtain ⟨g,hg⟩ := sur (⟨k.val/4,by omega⟩,⟨k.val%4,by omega⟩)
    have eq : pack (f g) = k := by rw [hg]; apply Fin.ext; simp only [pack]; omega
    apply List.mem_map.mpr
    by_cases d : g = i
    · subst g; rw [e] at eq
      exact ⟨j,(List.mem_erase_of_ne (Ne.symm ne)).mpr (List.mem_finRange _),eq⟩
    · exact ⟨g,(List.mem_erase_of_ne d).mpr (List.mem_finRange _),eq⟩
  have bad := (by decide : (List.finRange 16).Nodup).length_le_of_subset cover
  simp [rest,List.length_erase_of_mem (List.mem_finRange i)] at bad

def Regular := ∃ f : G → X, (∀ y, ∃ g, f g = y) ∧ (∀ i j, f i = f j → i = j) ∧ m.Acts f

theorem regular_iff : m.Test ↔ m.Regular := by
  constructor
  · intro h
    exact ⟨_,m.onto h (0,0),faithful16 _ (m.onto h (0,0)),m.action h (0,0)⟩
  · rintro ⟨f,sur,injF,p⟩ x
    obtain ⟨g,rfl⟩ := sur x
    apply (panel_iff _ _ _ _ _).mpr
    have law : ∀ g, Apart (gmul a (gmul b (gmul c g))) (gmul b (gmul a (gmul c g)))
        (gmul a (gmul a g)) (gmul b (gmul b g)) (gmul c (gmul c g)) := by
      unfold Apart; decide +kernel
    have ne (i j : G) : f i ≠ f j ↔ i ≠ j := ⟨fun h e => h (congrArg f e),fun h e => h (injF _ _ e)⟩
    have pa (u) := (p u).1
    have pb (u) := (p u).2.1
    have pc (u) := (p u).2.2
    simp only [Apart,S,T,U,pa,pb,pc,ne]
    exact law g

end Return.Machine

namespace Return
set_option maxHeartbeats 10000000

-- Use the existing G labels for both candidate direct products.
def index (g : G) : E := ([0,1,4,5,2,3,6,7] : List E)[g.val%8]!
def combine (t : Bool) (g h : G) : G :=
  ⟨(toQ (prod t (index g) (index h))).val + 8*((aa g + aa h)%2),by omega⟩

theorem product :
    (∀ g h, combine true g h = gmul g h) ∧
    (∀ t g h, index (combine t g h) = prod t (index g) (index h) ∧
      aa (combine t g h) = (aa g + aa h)%2) ∧
    (∀ g h, index g = index h → aa g = aa h → g = h) ∧
    (∀ u : E, ∀ k : Fin 2, ∃ g, index g = u ∧ aa g = k.val) := by decide +kernel

def output (t : Bool) (g : G) := panel
  (combine t a (combine t b (combine t c g))) (combine t b (combine t a (combine t c g)))
  (combine t a (combine t a g)) (combine t b (combine t b g)) (combine t c (combine t c g))

-- With an independent parity coordinate, triangle vs repeat alone
-- works even in D × C2. There BB and CC fail repeat persistence.
theorem parity_control (t : Bool) (g : G) :
    Reads (output t g) tri ∧
    (output t g 2 = output t g 3 ↔ t = true) ∧
    (output t g 3 ≠ g ↔ t = true) ∧ (output t g 4 ≠ g ↔ t = true) := by
  have p : ∀ t g, Apart (output t g 0) (output t g 1) (output t g 2)
      (output t g 3) (output t g 4) := by unfold Apart; decide +kernel
  refine ⟨(panel_iff _ _ _ _ _).mpr (p t g),?_⟩
  revert t g; decide +kernel

namespace Machine
def Uses (m : Machine) (t : Bool) :=
  ∃ f : G → X, (∀ y, ∃ g, f g = y) ∧ (∀ i j, f i = f j → i = j) ∧
    ∀ g, m.P (f g) = f (combine t a g) ∧ m.Q (f g) = f (combine t b g) ∧
      m.R (f g) = f (combine t c g)

theorem uses_iff (m : Machine) (t : Bool) : m.Uses t ↔ m.Test ∧ t = true := by
  cases t
  · have no : ¬ m.Uses false := by
      rintro ⟨f,_,_,p⟩
      apply (m.repeats (f 0)).2.1
      rw [(p 0).2.1,(p _).2.1]
      rfl
    simp [no]
  · simp only [Uses,product.1,regular_iff,Regular,Acts,and_true]

theorem forced (m : Machine) (h : m.Test) (t : Bool) : m.Uses t ↔ Round t := by
  rw [uses_iff,round_iff,and_iff_right h]

theorem history_iff (m : Machine) : m.Test ↔ ∃ t, m.Uses t := by
  simp only [uses_iff]
  exact ⟨fun h => ⟨true,h,rfl⟩,fun ⟨_,h,_⟩ => h⟩
end Machine

-- Non-vacuity on all sixteen preparations, with the same projection.
def state (g : G) : X := (⟨g.val%4,by omega⟩,⟨g.val/4,by omega⟩)
def name (x : X) : G := ⟨x.1.val+4*x.2.val,by omega⟩
def step (g : G) (x : X) := state (gmul g (name x))
local instance allX (p : X → Prop) [DecidablePred p] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ i j, p (i,j)) ⟨fun h x => h x.1 x.2, fun h i j => h (i,j)⟩
local instance exX (p : X → Prop) [DecidablePred p] : Decidable (∃ x, p x) :=
  decidable_of_iff (∃ i j, p (i,j)) ⟨fun ⟨i,j,h⟩ => ⟨(i,j),h⟩,fun ⟨x,h⟩ => ⟨x.1,x.2,h⟩⟩

def example16 : Machine where
  P := step a
  Q := step b
  R := step c
  p := by unfold Covers; decide +kernel
  q := by unfold Covers; decide +kernel
  r := by unfold Covers; decide +kernel
  repeats := by decide +kernel
  persists := by decide +kernel
  order := by decide +kernel
  pr := by decide +kernel
  qr := by decide +kernel

theorem realized : example16.Test := by
  apply example16.regular_iff.mpr
  exact ⟨state,by unfold Machine.Acts; decide +kernel⟩

end Return

namespace Two

theorem any_pair : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b →
    (∀ y, s a (s b y) = turn y) ∨ (∀ y, s a (s b y) = back y) := by decide +kernel
theorem lifted_order :
    (∀ x, vis (cycleMap x) = turn (vis x) ∧ vis (cycleMap (cycleMap x)) = back (vis x) ∧
      cycleMap (cycleMap (cycleMap x)) = x) ∧ cycleMap 1 ≠ 1 ∧ cycleMap (cycleMap 1) ≠ 1 :=
  by decide +kernel

theorem pair_iff (t : Bool) (a b : V) (ha : a ≠ 0) (hb : b ≠ 0) (ne : a ≠ b) :
    Lifts (prod t) (fun y => s a (s b y)) ↔ t = true := by
  rcases any_pair a b ha hb ne with p|p
  · rw [show (fun y => s a (s b y)) = turn from funext p]; exact (lift_iff t).1
  · rw [show (fun y => s a (s b y)) = back from funext p]; exact (lift_iff t).2

end Two

namespace Return
-- A single output bit suffices on each fixed preparation. With the
-- preparation forgotten the endpoints alone no longer suffice.
def sign (g : E) := (g.val/2)%2 == 1
theorem sign_decoder (p : E) : Reads (fun w => sign (after true p w)) Prod.fst := by
  rw [fibres]
  rintro ⟨b,i⟩ ⟨c,j⟩
  exact (by decide +kernel : ∀ p b i c j,
    sign (after true p (b,i)) = sign (after true p (c,j)) → b = c) p b i c j

theorem forgotten :
    ¬ Reads (fun w : E × Trial => after true w.1 w.2) (fun w => w.2.1) := by
  intro h
  have bad := (fibres _ _).mp h (0,false,0) (2,true,0) rfl
  contradiction

end Return

namespace Two
open Return

-- Attach the tested operation to the actual transport table. No choice
-- of product parameter, coordinates on the classes or bulk verdict is given.
def Admits (A : Dec) (test : Bool → Prop) := ∃ t, Table A (prod t) ∧ test t
theorem admits_iff (A : Dec) (test : Bool → Prop) (ht : ∀ t, test t ↔ t = true) :
    Admits A test ↔ Table A H := by
  simp only [Admits,ht]
  exact ⟨fun ⟨_,p,rfl⟩ => p,fun h => ⟨true,h,rfl⟩⟩

theorem selectors (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (A : Dec) (ha : Decorates f d i l A)
    (p q : V) (hp : p ≠ 0) (hq : q ≠ 0) (ne : p ≠ q) (m : Machine) :
    (Admits A (fun t => Lifts (prod t) (fun y => s p (s q y))) ↔ Table A H) ∧
    (Admits A Round ↔ Table A H) ∧
    (Table A H ↔ Matches f twist) ∧ (Matches f twist ↔ Changes f d i) ∧
    (Admits A m.Uses ↔ m.Test ∧ Matches f twist) := by
  obtain ⟨_,ht,hc⟩ := (end_iff f hf d hd odd i l).2 A ha
  refine ⟨admits_iff _ _ (fun t => pair_iff t p q hp hq ne),
    admits_iff _ _ round_iff,ht,ht.symm.trans hc,?_⟩
  constructor
  · rintro ⟨t,table,used⟩
    obtain ⟨test,rfl⟩ := (m.uses_iff t).mp used
    exact ⟨test,ht.mp table⟩
  · rintro ⟨test,tw⟩
    exact ⟨true,ht.mpr tw,(m.uses_iff true).mpr ⟨test,rfl⟩⟩

theorem fixed_table (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (A : Dec) (ha : Decorates f d i l A)
    (t : Bool) (tab : Table A (prod t)) :
    (Lifts (prod t) turn ↔ Matches f twist) ∧
    (Round t ↔ Changes f d i) ∧ (Round t ↔ Matches f twist) := by
  obtain ⟨_,ht,hc⟩ := (end_iff f hf d hd odd i l).2 A ha
  have exactT : t = true ↔ Table A H := by
    cases t
    · exact iff_of_false (by decide) (incompatible A tab)
    · exact iff_of_true rfl tab
  exact ⟨(lift_iff t).1.trans (exactT.trans ht),
    (round_iff t).trans (exactT.trans hc),(round_iff t).trans (exactT.trans ht)⟩

-- A separate return device may pass its test alongside an untwisted wall.
theorem independent :
    example16.Test ∧ ∃ A, Decorates zero tt 0 0 A ∧ Table A D ∧ ¬ Table A H := by
  obtain ⟨⟨A,h⟩,p⟩ := end_iff zero controls.1 tt (by unfold Central; decide) (by decide) 0 0
  have hd := (p A h).1.mpr ((to_zero zero).mpr (flat _))
  exact ⟨realized,A,h,hd,incompatible A hd⟩

end Two

theorem selector_witness : Return.Round true ∧ ¬ Return.Round false :=
  ⟨(Return.round_iff true).mpr rfl, fun h => Bool.noConfusion ((Return.round_iff false).mp h)⟩

end ObeliskV6.Bridges.ExchangeSelectors
