import Composition

/-! A concrete chronological realization. The only interaction with
each passing letter is the existing four-write comparison. We observe
the change caused by a local move on a common background. -/
open ObeliskV6.Bridges.QuaternionFourClass ObeliskV6.Cited.PointedMorita
namespace TwistStudy.Context
open Circuit Circuit.Routes
set_option maxHeartbeats 8000000

def wireOf (b : Bool) : V := if b then 1 else 0
def label (i : I) : V := ⟨i.val+1, by omega⟩
def feed (i : I) (w : Rec) : Rec :=
  let out := play echo (0,wireOf w.1,wireOf w.2,label i)
  (out.2.1 == 1,out.2.2.1 == 1)

theorem feed_law (i : I) (w : Rec) :
    feed i w = parity.act (against i) w := by
  obtain ⟨m,d⟩ := w
  exact (by decide +kernel : ∀ i m d, feed i (m,d) = parity.act (against i) (m,d)) _ _ _

def history : List I → G
  | [] => 0
  | i::is => gmul (against i) (history is)

def pass (w : Rec) : List I → Rec
  | [] => w
  | i::is => pass (feed i w) is

theorem propagate (w : Rec) (xs : List I) : pass w xs = parity.act (history xs) w := by
  induction xs generalizing w with
  | nil =>
    obtain ⟨m,d⟩ := w
    exact (by decide : ∀ m d, (m,d) = parity.act 0 (m,d)) _ _
  | cons i is ih =>
    rw [pass, ih, feed_law, history, parity.compose, commute]

def spelling (g : G) : List I :=
  ([[],[1,2],[2,0],[0,1],[0,0],[2,1],[0,2],[1,0],[2,1,0],[0],[1],[2],
    [0,1,2],[0,0,0],[1,1,1],[2,2,2]] : List (List I))[g.val]!

theorem spells : ∀ g, history (spelling g) = g := by decide +kernel

-- The same initial record passes through the same prefix and suffix in
-- both runs. Only one run gets the deposit between them.
def relative (w : Rec) (pre post : List I) (v : Rec) :=
  plusR (pass (plusR (pass w pre) v) post) (pass (pass w pre) post)

theorem relative_law (w : Rec) (pre post : List I) (v : Rec) :
    relative w pre post v = parity.act (history post) v := by
  unfold relative
  rw [propagate,additive,propagate (pass w pre)]
  have cancel : ∀ x y, plusR (plusR x y) x = y := by
    rintro ⟨a,b⟩ ⟨c,d⟩
    exact (by decide : ∀ a b c d, plusR (plusR (a,b) (c,d)) (a,b) = (c,d)) _ _ _ _
  exact cancel _ _

-- Local record extracted from the actual inner comparison on borrowed
-- wires. Only the relative flip is retained.
def localRun (i j k : I) (p q r : G) (u v d s : V) : Rec :=
  let out := execute (readBit i p) (readBit j q) (readBit k r) s (u,v,d) inner
  (out.2.1 != v,false)

theorem local_law (i j k : I) (p q r : G) (u v d s : V) :
    localRun i j k p q r u v d s = deposit (move i j k) p q r := by
  simp only [localRun, deposited, deposit]
  exact (by decide +kernel : ∀ v : V, ∀ t : Bool,
    ((xor v (if t then 1 else 0) != v),false) = (t,false)) _ _

-- The four histories can have arbitrary spellings. Only the first and
-- last are spectators. The middle moves have no outside context.
def Agrees (i j k : I) (K : Four) :=
  ∀ (xs ys zs ws : List I) (w : Rec) (u v d s : V),
    let a := history xs
    let b := history ys
    let c := history zs
    let e := history ws
    let A := fun p q r => localRun i j k p q r u v d s
    plusR (plusR (relative w [] ws (A a b c)) (A a (gmul b c) e))
      (relative w xs [] (A b c e)) =
    plusR (plusR (A (gmul a b) c e) (A a b (gmul c e))) (false,K a b c e)

theorem compare_all (i j k : I) (K : Four) :
    Agrees i j k K ↔ K = gap quiet parity (move i j k) := by
  have eq (a b c d : G) :
      (long quiet parity (move i j k) a b c d =
       plusR (short (move i j k) a b c d) (false,K a b c d)) ↔
       K a b c d = gap quiet parity (move i j k) a b c d := by
    have h := (completion quiet parity (move i j k) _).mpr
      ⟨move_closed _ _ _,rfl⟩ a b c d (false,false)
    have n (u : Rec) : plusR (false,false) u = u := by cases u; simp [plusR]
    simp only [n] at h
    rw [h]
    have inj : ∀ (v : Rec) (p q : Bool), plusR v (false,p) = plusR v (false,q) ↔ q = p := by
      rintro ⟨x,y⟩
      exact (by decide : ∀ x y p q, plusR (x,y) (false,p) = plusR (x,y) (false,q) ↔ q = p) _ _
    exact inj _ _ _
  have nil (w : Rec) : parity.act (history []) w = w := by
    obtain ⟨m,d⟩ := w
    exact (by decide : ∀ m d, parity.act 0 (m,d) = (m,d)) _ _
  have left (g : G) (w : Rec) : quiet.act g w = w := by
    cases w; simp [quiet,byChar,shear]
  simp only [long,short,left] at eq
  simp only [Agrees,local_law,relative_law,nil,eq]
  constructor
  · intro h
    funext a b c d
    simpa only [spells] using h (spelling a) (spelling b) (spelling c) (spelling d)
      (false,false) 0 0 0 0
  · intro h; intros; rw [h]

theorem chronological (i j k : I) (K : Four) :
    Agrees i j k K ↔ halves K = route i j k := by
  rw [compare_all,← from_paths]
  constructor
  · intro h; rw [h]; rfl
  · intro h
    funext a b c d
    exact (by decide +kernel : ∀ x y : Bool, (x.toNat : Rat)/2 = (y.toNat : Rat)/2 → x = y)
      _ _ (congrFun (congrFun (congrFun (congrFun h a) b) c) d)

-- Each field uses its own fixed binary port. Joint access must distinguish
-- the four visible values. The last two inputs use the same port.
def faithfulPair (i j : I) :=
  ∀ p q : G, sensor i p = sensor i q → sensor j p = sensor j q → p.val%4 = q.val%4

theorem faithful_iff : ∀ i j : I, (∀ p q : G, sensor i p = sensor i q →
    sensor j p = sensor j q → p.val%4 = q.val%4) ↔ i ≠ j := by decide +kernel

theorem two_fields (i j : I) (K : Four) (h : Agrees i j j K) :
    Matches (halves K) twist ↔ faithfulPair i j := by
  have rest := (completion quiet parity (move i j j) K).mpr
    ⟨move_closed _ _ _, (compare_all i j j K).mp h⟩
  rw [(selection _ _ _ _ _ _ rest).2, faithfulPair, faithful_iff, sides.1, sides.2.1]
  exact (by decide : ∀ i j, two i j j = true ∧ false ≠ true ↔ i ≠ j) i j

#print axioms propagate
#print axioms spells
#print axioms relative_law
#print axioms compare_all
#print axioms chronological
#print axioms two_fields
end TwistStudy.Context
