import Obelisk.Recovery
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Find

namespace Return
variable {V : Type}
structure Net (V : Type) where
  gate : V → Prop
  l : V → V
  r : V → V
variable (N : Net V)

def bit (s : V → Bool) (i : V) := s (N.l i) != s (N.r i)
def diff (x y : V → Bool) (i : V) := x i != y i
def incl (t s : V → Bool) := ∀ i, t i = true → s i = true
def live (s : V → Bool) := ∃ i, s i = true
def Valid (s : V → Bool) := ∀ i, s i = true → N.gate i ∧ bit N s i = true
def Minimal (s : V → Bool) := live s ∧ Valid N s ∧
  ∀ t, live t → incl t s → Valid N t → t = s

theorem linear (x y : V → Bool) (i : V) :
    bit N (diff x y) i = (bit N x i != bit N y i) := by
  simp only [bit,diff]
  cases x (N.l i) <;> cases x (N.r i) <;> cases y (N.l i) <;> cases y (N.r i) <;> rfl

def parent (s : V → Bool) (i : V) := if s (N.l i) then N.l i else N.r i

theorem parent_live {s} (h : Valid N s) {i} (hi : s i = true) :
    s (parent N s i) = true := by
  have k := (h i hi).2
  unfold bit at k
  unfold parent
  cases a : s (N.l i) <;> cases b : s (N.r i) <;> simp_all

theorem subset_bit {s t} (h : Valid N s) (sub : incl t s) {i} (hi : s i = true) :
    bit N t i = t (parent N s i) := by
  have k := (h i hi).2
  have l := sub (N.l i)
  have r := sub (N.r i)
  unfold bit at *
  unfold parent
  cases a : s (N.l i) <;> cases b : s (N.r i) <;>
    cases c : t (N.l i) <;> cases d : t (N.r i) <;> simp_all

inductive Follows (f : V → V) (a : V) : V → Prop
| first : Follows f a (f a)
| next {b} : Follows f a b → Follows f a (f b)

theorem loop {s} (h : Minimal N s) {a b} (ha : s a = true) (hb : s b = true) :
    Follows (parent N s) a b := by
  classical
  let f := parent N s
  let t := fun i => decide (Follows f a i)
  have sub : incl t s := by
    intro i hi
    have walk : Follows f a i := of_decide_eq_true hi
    clear hi
    induction walk with
    | first => exact parent_live N h.2.1 ha
    | next _ ih => exact parent_live N h.2.1 ih
  have ht : Valid N t := by
    intro i hi
    have hs := sub i hi
    refine ⟨(h.2.1 i hs).1, ?_⟩
    rw [subset_bit N h.2.1 sub hs]
    exact decide_eq_true (Follows.next (of_decide_eq_true hi : Follows f a i))
  have eq := h.2.2 t ⟨f a,decide_eq_true Follows.first⟩ sub ht
  exact of_decide_eq_true ((congrFun eq b).trans hb)

def OpenAt (s : V → Bool) (p : V) (t : V → Bool) :=
  incl t s ∧ ∀ i, s i = true → i ≠ p → bit N t i = t i

theorem cut_unique {s p t u} (h : Minimal N s)
    (hp : s p = true) (ht : OpenAt N s p t) (hu : OpenAt N s p u)
    (same : t p = u p) : t = u := by
  classical
  have sub : incl (diff t u) s := by
    intro i e
    unfold diff at e
    cases a : t i <;> cases b : u i <;>
      first | exact ht.1 i a | exact hu.1 i b | simp_all
  have val : Valid N (diff t u) := by
    intro i hi
    have si := sub i hi
    have ne : i ≠ p := by
      intro eq
      subst i
      simp [diff,same] at hi
    refine ⟨(h.2.1 i si).1,?_⟩
    rw [linear,ht.2 i si ne,hu.2 i si ne]
    exact hi
  funext i
  apply Classical.byContradiction
  intro ne
  have d : diff t u i = true := by simp [diff,ne]
  have eq := h.2.2 _ ⟨i,d⟩ sub val
  have bad := (congrFun eq p).trans hp
  simp [diff,same] at bad
end Return

namespace Return
variable {V : Type} (N : Net V)
def drive (s : V → Bool) (b : Bool) (i : V) := if b then s i else false
theorem opened {s} (h : Valid N s) (p : V) (b : Bool) : OpenAt N s p (drive s b) := by
  constructor
  · intro i hi
    cases b <;> simp_all [drive]
  · intro i si _
    cases b
    · simp [drive,bit]
    · exact (h i si).2.trans si.symm

theorem returns {s p} (h : Minimal N s) (hp : s p = true) (b : Bool) :
    ∃ t, OpenAt N s p t ∧ t p = b ∧ bit N t p = b ∧
      ∀ u, OpenAt N s p u → u p = b → u = t := by
  have e : drive s b p = b := by cases b <;> simp [drive,hp]
  refine ⟨drive s b,opened N h.2.1 p b,e,?_,?_⟩
  · cases b
    · simp [drive,bit]
    · exact (h.2.1 p hp).2
  · intro u hu ub
    exact cut_unique N h hp hu (opened N h.2.1 p b) (ub.trans e.symm)

def Recovers {X Y Z : Type} (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

theorem price {s p} (h : Minimal N s) (hp : s p = true) {Z : Type}
    (extra : (V → Bool) → Z) :
    Recovers (fun t : {t // OpenAt N s p t} => extra t.val) (fun t => t.val) ↔
      extra (drive s false) ≠ extra (drive s true) := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro eq k
    have bad := eq ⟨_,opened N h.2.1 p false⟩ ⟨_,opened N h.2.1 p true⟩ k
    have same : drive s false p = drive s true p := congrFun bad p
    simp [drive,hp] at same
  · rintro ne ⟨t,ht⟩ ⟨u,hu⟩ e
    change extra t = extra u at e
    have canon (v : V → Bool) (hv : OpenAt N s p v) : v = drive s (v p) :=
      cut_unique N h hp hv (opened N h.2.1 p (v p)) (by cases k : v p <;> simp [drive,hp])
    apply cut_unique N h hp ht hu
    rw [canon t ht,canon u hu] at e
    cases a : t p <;> cases b : u p <;> first | rfl | (rw [a,b] at e; exact False.elim (ne e)) | (rw [a,b] at e; exact False.elim (ne e.symm))
end Return

namespace Return
-- Two different implementations with the very same set of possible triples.
def observed (loop : Bool) (x : Bool × Bool × Bool) : Prop :=
  x.2.2 = (x.1 != x.2.1) ∧
    (loop = true → x.1 = (x.2.1 != x.2.2) ∧ x.2.1 = (x.1 != x.2.2))
theorem same : observed false = observed true := by
  funext x
  apply propext
  obtain ⟨a,b,c⟩ := x
  cases a <;> cases b <;> cases c <;> unfold observed <;> decide

theorem blind : ¬ Recovers observed id := by
  intro h
  have bad := (Obelisk.recovery_iff_constant_on_fibres observed id).mp h false true same
  contradiction

-- Send a forced one at C, with B held zero. A is either held as a source
-- at zero or computed from the two other sites.
def test (loop : Bool) := if loop then (false != true) else false
theorem experiment : Recovers (fun L => (observed L,test L)) id := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  have e : test x = test y := congrArg Prod.snd h
  cases x <;> cases y <;> first | rfl | contradiction
end Return

namespace Return
variable {V : Type} (N : Net V)

theorem observedChange {x y : V → Bool} (ne : x ≠ y)
    (law : ∀ i, x i ≠ y i → N.gate i ∧ x i = bit N x i ∧ y i = bit N y i) :
    live (diff x y) ∧ Valid N (diff x y) := by
  classical
  constructor
  · apply Classical.byContradiction
    intro none
    apply ne
    funext i
    apply Classical.byContradiction
    intro e
    exact none ⟨i,by simp [diff,e]⟩
  · intro i hi
    have e : x i ≠ y i := by
      intro eq
      simp [diff,eq] at hi
    obtain ⟨g,u,v⟩ := law i e
    refine ⟨g,?_⟩
    rw [linear,← u,← v]
    exact hi

theorem extract [Fintype V] {s} (l : live s) (valid : Valid N s) :
    ∃ t, incl t s ∧ Minimal N t := by
  classical
  let supp := fun w : V → Bool => Finset.univ.filter (fun i => w i = true)
  let P := fun n => ∃ t, incl t s ∧ live t ∧ Valid N t ∧ (supp t).card = n
  have ex : ∃ n, P n := ⟨_,s,fun _ e => e,l,valid,rfl⟩
  obtain ⟨t,sub,lt,vt,c⟩ := Nat.find_spec ex
  refine ⟨t,sub,lt,vt,?_⟩
  intro u lu ut vu
  have min : Nat.find ex ≤ (supp u).card :=
    Nat.find_min' ex ⟨u,fun i h => sub i (ut i h),lu,vu,rfl⟩
  have eq : supp u = supp t := by
    apply Finset.eq_of_subset_of_card_le
    · intro i e
      simp [supp] at e ⊢
      exact ut i e
    · exact c.le.trans min
  funext i
  have iff : i ∈ supp u ↔ i ∈ supp t := by rw [eq]
  simp only [supp,Finset.mem_filter,Finset.mem_univ,true_and] at iff
  cases a : u i <;> cases b : t i <;> simp_all
end Return
