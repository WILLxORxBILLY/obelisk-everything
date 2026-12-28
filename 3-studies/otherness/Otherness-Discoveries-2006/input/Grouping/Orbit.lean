import Quarter
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Abel
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-! Classify alternating, reversal-odd comparisons of the eight records.
The target is an arbitrary additive abelian group. Integer normalization
is a separate consequence. The finite presentation below is checked
against the marks and actions in Quarter. -/
namespace Obelisk.Grouping.Orbit
open Obelisk.Paired (Mark rev)

inductive Basis where
  | a | b | s | t
  deriving DecidableEq

open Obelisk.Grouping.Orbit.Basis

abbrev Atom := Basis × Bool

def rep (p : Basis) : Atom := (p,false)
def C (p : Atom) : Atom := (p.1,!p.2)
def X : Atom → Atom
  | (a,k) => (b,k)
  | (b,k) => (a,k)
  | (s,k) => (s,k)
  | (t,k) => (t,!k)
def Z : Atom → Atom
  | (a,k) => (a,k)
  | (b,k) => (b,!k)
  | (s,k) => (t,k)
  | (t,k) => (s,k)

def marks : Atom → Mark × Mark
  | (a,false) => (.here,.pair)
  | (b,false) => (.pair,.here)
  | (s,false) => (.here,.here)
  | (t,false) => (.here,.there)
  | (a,true) => (.there,.pair)
  | (b,true) => (.pair,.there)
  | (s,true) => (.there,.there)
  | (t,true) => (.there,.here)

theorem frame (u : Atom) :
    marks (X u) = Obelisk.Paired.X (marks u) ∧
    marks (Z u) = Obelisk.Paired.Z rev (marks u) ∧
    marks (C u) = Obelisk.Paired.C rev (marks u) ∧
    C u = X (Z (X (Z u))) ∧ C (C u) = u ∧
    marks u ≠ (.pair,.pair) := by
  obtain ⟨j,k⟩ := u
  cases j <;> cases k <;> decide

theorem faithful : Function.Injective marks := by
  rintro ⟨i,k⟩ ⟨j,l⟩
  cases i <;> cases k <;> cases j <;> cases l <;> decide

theorem covers (u : Mark × Mark) (h : u ≠ (.pair,.pair)) : ∃ p, marks p = u := by
  obtain ⟨i,j⟩ := u
  cases i <;> cases j <;> first
    | exact ⟨(a,false),rfl⟩
    | exact ⟨(b,false),rfl⟩
    | exact ⟨(s,false),rfl⟩
    | exact ⟨(t,false),rfl⟩
    | exact ⟨(a,true),rfl⟩
    | exact ⟨(b,true),rfl⟩
    | exact ⟨(s,true),rfl⟩
    | exact ⟨(t,true),rfl⟩
    | exact (h rfl).elim

variable {G : Type} [AddCommGroup G]

structure Law (K : Atom → Atom → G) : Prop where
  diagonal : ∀ p, K p p = 0
  skew : ∀ p q, K p q = -K q p
  odd : ∀ p q, K (C p) q = -K p q
  swap : ∀ p q, K (X p) (X q) = K p q
  second : ∀ p q, K (Z p) (Z q) = K p q

def table (m r u : G) : Basis → Basis → G
  | a,b => r
  | b,a => -r
  | s,t => u
  | t,s => -u
  | a,s | a,t | b,s => -m
  | b,t => m
  | s,a | s,b | t,a => m
  | t,b => -m
  | _,_ => 0

def sign (k : Bool) (x : G) := if k then -x else x

def form (m r u : G) (p q : Atom) := sign p.2 (sign q.2 (table m r u p.1 q.1))

variable {K : Atom → Atom → G}

theorem odd_right (h : Law K) (p q : Atom) : K p (C q) = -K p q := by
  rw [h.skew,h.odd,h.skew q p,neg_neg]

theorem classify (h : Law K) :
    let m := K (rep s) (rep a)
    let r := K (rep a) (rep b)
    let u := K (rep s) (rep t)
    r = -r ∧ u = -u ∧ K = form m r u := by
  let m := K (rep s) (rep a)
  let r := K (rep a) (rep b)
  let u := K (rep s) (rep t)
  have rr : r = -r := (h.swap (rep a) (rep b)).symm.trans (h.skew (rep b) (rep a))
  have uu : u = -u := (h.second (rep s) (rep t)).symm.trans (h.skew (rep t) (rep s))
  have sb : K (rep s) (rep b) = m := h.swap (rep s) (rep a)
  have ta : K (rep t) (rep a) = m := h.second (rep s) (rep a)
  have tb : K (rep t) (rep b) = -m := by
    have eq : K (rep t) (C (rep b)) = K (rep s) (rep b) := h.second (rep s) (rep b)
    rw [odd_right h,sb] at eq
    exact neg_eq_iff_eq_neg.mp eq
  have reduced (p q : Basis) : K (rep p) (rep q) = table m r u p q := by
    cases p <;> cases q <;> first
      | exact h.diagonal _
      | rfl
      | exact sb
      | exact ta
      | exact tb
      | exact h.skew _ _
      | rw [h.skew]; simp only [table,sb,ta,tb,neg_neg]
  refine ⟨rr,uu,?_⟩
  change K = form m r u
  funext p q
  obtain ⟨i,k⟩ := p
  obtain ⟨j,l⟩ := q
  have peel (x : Basis) (z : Atom) (b : Bool) :
      K (x,b) z = sign b (K (rep x) z) := by
    cases b
    · rfl
    · exact h.odd (rep x) z
  have peel' (x : Basis) (z : Atom) (b : Bool) :
      K z (x,b) = sign b (K z (rep x)) := by
    cases b
    · rfl
    · exact odd_right h z (rep x)
  exact (peel i _ k).trans (congrArg (sign k)
    ((peel' j _ l).trans (congrArg (sign l) (reduced i j))))

set_option maxHeartbeats 900000 in
theorem admissible (m r u : G) (hr : r = -r) (hu : u = -u) : Law (form m r u) := by
  constructor
  · rintro ⟨p,k⟩
    cases p <;> cases k <;> simp [form,table,sign]
  · rintro ⟨p,k⟩ ⟨q,l⟩
    cases p <;> cases q <;> cases k <;> cases l <;> simp [form,table,sign]
  · rintro ⟨p,k⟩ q
    cases k <;> simp [form,sign,C]
  · rintro ⟨p,k⟩ ⟨q,l⟩
    cases p <;> cases q <;> cases k <;> cases l <;> simp [form,table,sign,X,← hr,← hu]
  · rintro ⟨p,k⟩ ⟨q,l⟩
    cases p <;> cases q <;> cases k <;> cases l <;> simp [form,table,sign,Z,← hr,← hu]

def H (v : Fin 4 → ℤ) : Fin 4 → ℤ := ![-v 2-v 3, v 3-v 2, v 0+v 1, v 0-v 1]

def index : Basis → Fin 4
  | a => 0
  | b => 1
  | s => 2
  | t => 3

theorem action (v : Fin 4 → ℤ) (j : Basis) :
    H v (index j) =
      table 1 0 0 j a * v 0 + table 1 0 0 j b * v 1 +
      table 1 0 0 j s * v 2 + table 1 0 0 j t * v 3 := by
  cases j <;> simp [H,index,table] <;> omega

theorem square (v : Fin 4 → ℤ) : H (H v) = -(v+v) := by
  funext j
  fin_cases j <;> simp [H] <;> omega

theorem integer {L : Atom → Atom → ℤ} (h : Law L) :
    L = form (L (rep s) (rep a)) 0 0 := by
  obtain ⟨r,u,eq⟩ := classify h
  have r0 : L (rep a) (rep b) = 0 := by omega
  have u0 : L (rep s) (rep t) = 0 := by omega
  rw [r0,u0] at eq
  exact eq

def Primitive (L : Atom → Atom → ℤ) : Prop :=
  ∀ d : ℤ, (∀ p q, d ∣ L p q) → d = 1 ∨ d = -1

theorem scalar_dvd (m : ℤ) (p q : Atom) : m ∣ form m 0 0 p q := by
  have raw (x y : Basis) : m ∣ table m 0 0 x y := by
    cases x <;> cases y <;> simp [table]
  have signed (k : Bool) (x : ℤ) (h : m ∣ x) : m ∣ sign k x := by
    cases k <;> simp [sign,h]
  exact signed _ _ (signed _ _ (raw _ _))

theorem primitive_iff {L : Atom → Atom → ℤ} (h : Law L) :
    Primitive L ↔ L = form (1:ℤ) 0 0 ∨ L = form (-1:ℤ) 0 0 := by
  constructor
  · intro prim
    have eq := integer h
    have divides : ∀ p q, L (rep s) (rep a) ∣ L p q := by
      intro p q
      exact (show form (L (rep s) (rep a)) 0 0 p q = L p q from
        congrFun (congrFun eq.symm _) _ ) ▸ scalar_dvd _ p q
    rcases prim _ divides with one|neg
    · exact .inl (eq.trans (by rw [one]))
    · exact .inr (eq.trans (by rw [neg]))
  · rintro (rfl|rfl) d all
    · have one : d ∣ 1 := all (rep s) (rep a)
      exact Int.isUnit_iff.mp (isUnit_of_dvd_one one)
    · have neg : d ∣ -1 := all (rep s) (rep a)
      exact Int.isUnit_iff.mp (isUnit_of_dvd_one (by simpa using neg))

def contrast (K : Atom → Atom → G) (p q : Atom) :=
  K p q - K (C p) q - K p (C q) + K (C p) (C q)

theorem contrast_law (diag : ∀ p, K p p = 0) (skew : ∀ p q, K p q = -K q p)
    (swap : ∀ p q, contrast K (X p) (X q) = contrast K p q)
    (second : ∀ p q, contrast K (Z p) (Z q) = contrast K p q) :
    Law (contrast K) := by
  refine ⟨?_,?_,?_,swap,second⟩
  · intro p
    unfold contrast
    rw [diag,diag,skew (C p) p]
    abel
  · intro p q
    unfold contrast
    rw [skew p q,skew (C p) q,skew p (C q),skew (C p) (C q)]
    abel
  · intro p q
    unfold contrast
    rw [(frame p).2.2.2.2.1]
    abel

/-- Invariance imposed on the *unprojected* comparison forces doubling.
This conclusion applies even without separate oddness under reversal. -/
theorem twice (both : ∀ p q, K (C p) (C q) = K p q) (p q : Atom) :
    contrast K p q = (K p q - K (C p) q) + (K p q - K (C p) q) := by
  have e := both (C p) q
  rw [(frame p).2.2.2.2.1] at e
  unfold contrast
  rw [both,e]
  abel

theorem enlarged {L : Atom → Atom → ℤ}
    (swap : ∀ p q, L (X p) (X q) = L p q)
    (second : ∀ p q, L (Z p) (Z q) = L p q) :
    ¬Primitive (contrast L) := by
  have both (p q : Atom) : L (C p) (C q) = L p q := by
    rw [(frame p).2.2.2.1,(frame q).2.2.2.1,swap,second,swap,second]
  intro prim
  have dvd (p q : Atom) : (2 : ℤ) ∣ contrast L p q :=
    ⟨L p q - L (C p) q,(twice both p q).trans (two_mul _).symm⟩
  have bad := prim 2 dvd
  omega

theorem fourfold (h : Law K) (p q : Atom) :
    contrast K p q = (K p q + K p q) + (K p q + K p q) := by
  have both (x y : Atom) : K (C x) (C y) = K x y := by
    rw [h.odd,odd_right h,neg_neg]
  rw [twice both,h.odd,sub_neg_eq_add]

/-- Imposing invariance only after contrast does allow primitive scale.
The lift uses a chosen set of representatives and need not be invariant. -/
def liftRep (K : Atom → Atom → G) (p q : Atom) :=
  if p.2 = false ∧ q.2 = false then K p q else 0

theorem lift_skew (h : Law K) :
    (∀ p, liftRep K p p = 0) ∧ (∀ p q, liftRep K p q = -liftRep K q p) ∧
    contrast (liftRep K) = K := by
  refine ⟨fun p => by simp [liftRep,h.diagonal],?_,?_⟩
  · intro p q
    unfold liftRep
    by_cases x : p.2 = false
    · by_cases y : q.2 = false
      · simp only [x,y,and_self,ite_true,h.skew p q]
      · simp [x,y]
    · simp [x]
  · funext p q
    obtain ⟨i,k⟩ := p
    obtain ⟨j,l⟩ := q
    cases k <;> cases l
    · simp [contrast,liftRep,C]
    · change contrast (liftRep K) (rep i) (C (rep j)) = K (rep i) (C (rep j))
      rw [odd_right h]
      simp [contrast,liftRep,C,rep]
    · change contrast (liftRep K) (C (rep i)) (rep j) = K (C (rep i)) (rep j)
      rw [h.odd]
      simp [contrast,liftRep,C,rep]
    · change contrast (liftRep K) (C (rep i)) (C (rep j)) = K (C (rep i)) (C (rep j))
      rw [h.odd,odd_right h]
      simp [contrast,liftRep,C,rep]

end Obelisk.Grouping.Orbit
#print axioms Obelisk.Grouping.Orbit.frame
#print axioms Obelisk.Grouping.Orbit.faithful
#print axioms Obelisk.Grouping.Orbit.covers
#print axioms Obelisk.Grouping.Orbit.classify
#print axioms Obelisk.Grouping.Orbit.admissible
#print axioms Obelisk.Grouping.Orbit.action
#print axioms Obelisk.Grouping.Orbit.square
#print axioms Obelisk.Grouping.Orbit.integer
#print axioms Obelisk.Grouping.Orbit.primitive_iff
#print axioms Obelisk.Grouping.Orbit.contrast_law
#print axioms Obelisk.Grouping.Orbit.twice
#print axioms Obelisk.Grouping.Orbit.enlarged
#print axioms Obelisk.Grouping.Orbit.fourfold
#print axioms Obelisk.Grouping.Orbit.lift_skew
