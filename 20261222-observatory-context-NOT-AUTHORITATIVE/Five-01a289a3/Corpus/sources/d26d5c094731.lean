import Obelisk.Recovery
import Std

namespace Locate
set_option maxHeartbeats 8000000
set_option linter.unusedVariables true
abbrev Mark := Fin 8
abbrev Phase := Fin 7
def Recover {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

-- A finite decision procedure for the right side of Obelisk's equivalence.
def marks : List Mark := [0,1,2,3,4,5,6,7]
theorem present (i : Mark) : i ∈ marks := by revert i; decide
def ok {Y Z : Type} [DecidableEq Y] [DecidableEq Z]
    (r : Mark → Y) (t : Mark → Z) : Bool :=
  marks.all fun i => marks.all fun j => decide (r i = r j → t i = t j)
theorem exactTest {Y Z : Type} [DecidableEq Y] [DecidableEq Z]
    (r : Mark → Y) (t : Mark → Z) :
    Recover r t ↔ ok r t = true := by
  unfold Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  simp only [ok,List.all_eq_true,decide_eq_true_eq]
  exact ⟨fun h i _ j _ => h i j, fun h i j => h i (present i) j (present j)⟩

-- Vertex order A0 B0 C0 A1 B1 T U V. Bit zero denotes A0.
def D (i j : Mark) : Bool :=
  (#[22,205,219,54,237,152,150,118] : Array Nat)[i.val]!.testBit j.val

def edge (p : Phase) : Mark × Mark :=
  (#[(0,1),(1,2),(0,2),(3,4),(2,4),(3,2),(5,3)] : Array (Mark × Mark))[p.val]!
def degree (i : Mark) := (marks.filter (D i)).length
def shape (p : Phase) :=
  let (a,b) := edge p
  (degree a,degree b,(marks.filter fun i => D a i && D b i).length)
theorem detectable :
    (∀ p : Phase, D (edge p).1 (edge p).2 = true ∧ (p = 4 ∨ degree (edge p).1 < degree (edge p).2)) ∧
    (∀ p q : Phase, shape p = shape q → (p = q ∨ (p = 3 ∧ q = 5) ∨ (p = 5 ∧ q = 3))) := by decide

def base (p : Phase) (i : Mark) :=
  let (a,b) := edge p
  (i == a, i == b, D a i, D b i)
def pick (a i : Mark) := i == a
def target (p : Phase) (i : Mark) :=
  let (a,b) := edge (p+1)
  i == a || i == b
def one (p : Phase) : Mark := (#[0,0,0,6,6,2,2] : Array Mark)[p.val]!
def two (p : Phase) : Mark × Mark :=
  (#[(0,3),(0,3),(1,3),(0,2),(0,3),(0,2),(0,2)] : Array (Mark × Mark))[p.val]!
def twoRead (p : Phase) (i : Mark) := (base p i, pick (two p).1 i, pick (two p).2 i, p == 4 && D 0 i)
def twoOut (p : Phase) (i : Mark) :=
  (target p i, pick (two (p+1)).1 i, pick (two (p+1)).2 i)
theorem twoEnough (p : Phase) : Recover (twoRead p) (twoOut p) := by
  rw [exactTest]; revert p; decide
def withRef (p : Phase) (h i : Mark) := (base p i,pick h i)
theorem oneInsufficient (h : Mark) : ¬ Recover (withRef 2 h) (target 2) := by
  rw [exactTest]; revert h; decide
def queries (p : Phase) : List Mark := if p == 2 then [5,6] else if p == 6 then [7] else if p == 3 then [1] else if p == 4 then [6,5] else []
def see (p : Phase) (h : Mark) (qs : List Mark) (i : Mark) :=
  (withRef p h i,qs.map fun q => D q i)
def oneOut (p : Phase) (i : Mark) := (target p i,pick (one (p+1)) i)
theorem probesLocated :
    Recover (withRef 2 (one 2)) (pick 5) ∧
    Recover (see 2 (one 2) [5]) (pick 6) ∧
    Recover (withRef 3 (one 3)) (pick 1) ∧
    Recover (see 4 (one 4) [6]) (pick 5) ∧
    Recover (withRef 6 (one 6)) (pick 7) := by
  simp only [exactTest]; decide
theorem oneEnough (p : Phase) : Recover (see p (one p) (queries p)) (oneOut p) := by
  rw [exactTest]; revert p; decide

-- A probe has to be locatable before its row may be added.
def atMostOne {Y : Type} [DecidableEq Y] (p : Phase) (h : Mark) (t : Mark → Y) : Bool :=
  ok (withRef p h) t || marks.any fun q =>
    ok (withRef p h) (pick q) && ok (see p h [q]) t

theorem singleSpec {Y : Type} [DecidableEq Y] (p : Phase) (h : Mark) (t : Mark → Y) :
    atMostOne p h t = true ↔ Recover (withRef p h) t ∨
    ∃ q, Recover (withRef p h) (pick q) ∧ Recover (see p h [q]) t := by
  simp only [exactTest, atMostOne, Bool.or_eq_true, List.any_eq_true, Bool.and_eq_true]
  exact or_congr_right (⟨fun ⟨q,_,e⟩ => ⟨q,e⟩,fun ⟨q,e⟩ => ⟨q,present q,e⟩⟩)

theorem mustBring (h : Mark) (s : atMostOne 2 h (target 2) = true) :
    h = 3 ∨ h = 7 := by revert s h; decide

def sendOut (j i : Mark) := (target 1 i,pick j i)
theorem cannotSend (h : Mark) :
    atMostOne 1 h (sendOut 3) = false ∧ atMostOne 1 h (sendOut 7) = false := by
  revert h; decide

theorem incompatible (h j : Mark)
    (send : atMostOne 1 h (sendOut j) = true)
    (need : atMostOne 2 j (target 2) = true) : False := by
  obtain ⟨l,r⟩ := cannotSend h
  rcases mustBring j need with e | e
  · subst j; rw [l] at send; contradiction
  · subst j; rw [r] at send; contradiction

theorem lastNeedsScan (h : Mark) : ¬ Recover (withRef 6 h) (target 6) := by
  rw [exactTest]; revert h; decide

-- Three configurations can derive the working register locally.
def needed (p : Phase) : Bool := p == 1 || p == 3 || p == 4 || p == 6
theorem rebuild (p : Phase) (h : needed p = false) :
    Recover (base p) (pick (one p)) := by rw [exactTest]; revert h p; decide

-- Tied endpoints at phase 4 can be ordered after the tagged row is read.
def common (a b : Mark) := (marks.filter fun i => D a i && D b i).length
theorem orientation :
    (∀ i j : Mark, D i j = D j i ∧ D i i = false) ∧
    common 6 2 > common 6 4 ∧ common 0 2 > common 0 4 ∧
    one 4 = 6 ∧ (two 4).1 = 0 ∧ needed 3 ≠ needed 5 ∧
    (two 3).2 ≠ (edge 3).2 ∧ (two 5).2 = (edge 5).2 := by decide

-- The blank barrier at B0 C0 even gives the endpoint ordering away.
def bare (p : Phase) (qs : List Mark) (i : Mark) := (base p i, qs.map fun q => D q i)
inductive Located (p : Phase) : List Mark → Prop where
  | start : Located p []
  | add {qs : List Mark} {q : Mark} :
      Located p qs → Recover (bare p qs) (pick q) → Located p (q::qs)
def barrier (p : Phase) := bare p [5]
theorem blockCheck (p : Phase) (h : p = 1) (q : Mark) :
    Recover (barrier p) (pick q) → Recover (barrier p) (D q) := by
  simp only [exactTest]; revert q h p; decide
theorem closed (p : Phase) (h : p = 1) {qs : List Mark} (s : Located p qs) :
    ∀ i j, barrier p i = barrier p j → bare p qs i = bare p qs j := by
  induction s with
  | start =>
    intro i j he
    exact Prod.ext (show base p i = base p j from congrArg Prod.fst he) rfl
  | @add qs q _ r ih =>
    have hq : Recover (barrier p) (pick q) :=
      (Obelisk.recovery_iff_constant_on_fibres (barrier p) (pick q)).mpr
        (fun i j he => (Obelisk.recovery_iff_constant_on_fibres (bare p qs) (pick q)).mp r i j (ih i j he))
    intro i j he
    have row := (Obelisk.recovery_iff_constant_on_fibres (barrier p) (D q)).mp (blockCheck p h q hq) i j he
    have old := ih i j he
    have left : base p i = base p j := congrArg Prod.fst old
    have right : (qs.map fun z => D z i) = (qs.map fun z => D z j) := congrArg Prod.snd old
    simp only [bare,List.map_cons,left,right,row]

theorem barrierFails (p : Phase) (h : p = 1) :
    ¬ Recover (barrier p) (target p) := by rw [exactTest]; revert h p; decide
theorem blankImpossible (p : Phase) (h : p = 1) {qs : List Mark}
    (s : Located p qs) : ¬ Recover (bare p qs) (target p) := by
  intro r
  exact barrierFails p h ((Obelisk.recovery_iff_constant_on_fibres (barrier p) (target p)).mpr
    (fun i j he => (Obelisk.recovery_iff_constant_on_fibres (bare p qs) (target p)).mp r i j (closed p h s i j he)))

-- At the fifth edge the two endpoint rows are unordered. Their
-- stabilizer swaps 2 with 4 and 1 with 5 and permutes the common neighbours.
def fifth (i : Mark) :=
  (i == 2 || i == 4, D 2 i && D 4 i)
theorem fifthBlocked : (¬ Recover fifth (target 4)) ∧
    (∀ q : Mark, ¬ Recover fifth (pick q)) := by
  simp only [exactTest]; decide
-- At the fifth edge the third policy has two tags; at least one fresh
-- scan is used. This alternative supplies three ordered references instead.
def three (p : Phase) : List Mark :=
  (#[[0,1,3],[0,3,5],[3,4,5],[0,4,5],[0,3,5],[0,4,5],[0,2,5]] : Array (List Mark))[p.val]!
def bits (p : Phase) (i : Mark) := (three p).map fun j => pick j i
theorem threeEnough (p : Phase) :
    Recover (fun i => (base p i,bits p i)) (fun i => (target p i,bits (p+1) i)) := by
  rw [exactTest]; revert p; decide

#print axioms exactTest
#print axioms orientation
#print axioms rebuild
#print axioms detectable
#print axioms twoEnough
#print axioms oneInsufficient
#print axioms probesLocated
#print axioms oneEnough
#print axioms singleSpec
#print axioms incompatible
#print axioms lastNeedsScan
#print axioms blankImpossible
#print axioms fifthBlocked
#print axioms threeEnough
end Locate
