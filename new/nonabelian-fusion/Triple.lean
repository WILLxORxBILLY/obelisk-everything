import PairChart
/- d pairs with 0, 1, infinity as the other marks. The case d=3
is the open three-pair stratum of Theorem N. -/
set_option autoImplicit false
noncomputable section
namespace Stable.Star
open Set Filter Topology PairChart
abbrev J (d : ℕ) := Fin d × Bool
abbrev Point (d : ℕ) := L (J d)
variable {d : ℕ}
def leaf (j : Fin d) (b : Bool) : Point d := some (some (j,b))
def cell (j : Fin d) : Edge (Point d) where
  S := {leaf j false,leaf j true}
  large := Finset.one_lt_card.mpr ⟨leaf j false,by simp,leaf j true,by simp,by simp [leaf]⟩
  proper := ⟨none,by simp [leaf]⟩

theorem named (j : Fin d) (a : Point d) :
    a ∈ (cell j).S ↔ ∃ b, a = leaf j b := by simp [cell,Bool.exists_bool]

structure Centers (d : ℕ) where
  c : Fin d → ℂ
  distinct : Function.Injective c
  nz : ∀ j, c j ≠ 0
  no : ∀ j, c j ≠ 1

def standard (d : ℕ) : Centers d where
  c j := (j.val : ℂ) + 2
  distinct := by
    intro j k h
    exact Fin.ext (Nat.cast_injective (add_right_cancel h))
  nz j := by exact_mod_cast (by omega : j.val + 2 ≠ 0)
  no j := by exact_mod_cast (by omega : j.val + 2 ≠ 1)

variable (p : Centers d)
def twin (p : Centers d) : V (J d) := fun i => p.c i.1
def pt (p : Centers d) := screen (J d) (twin p)

theorem same {a i : Point d} (neq : i ≠ a) (eq : pos (twin p) i = pos (twin p) a) :
    ∃ j b, a = leaf j b ∧ i = leaf j (!b) := by
  rcases a with _|(_|⟨j,b⟩) <;> rcases i with _|(_|⟨k,c⟩) <;>
    simp [pos,twin,p.nz,p.no,Ne.symm (p.nz _),Ne.symm (p.no _)] at eq neq
  have e := p.distinct eq
  subst k
  refine ⟨j,b,rfl,?_⟩
  cases b <;> cases c <;> simp_all [leaf]

theorem allowed : twin p ∈ U (J d) := by
  rw [iff_no_triple]
  intro a i k hk hi ne ei ek
  obtain ⟨j,b,rfl,rfl⟩ := same p hi ei
  obtain ⟨k,c,e,rfl⟩ := same p hk ek
  simp only [leaf, Option.some.injEq,Prod.mk.injEq] at e
  exact ne (by rw [e.1,e.2])

theorem only (e : Edge (Point d)) : e.node (pt p) ↔ ∃ j, e = cell j := by
  rw [pt,collapsed e (allowed p)]
  constructor
  · intro h
    let i := Classical.choice (inferInstance : Nonempty e.Inner)
    obtain ⟨j,b,ha,hi⟩ := same p i.property.2 (h i)
    refine ⟨j,?_⟩
    have ext : Function.Injective (Edge.S (I := Point d)) := by
      rintro ⟨_,_,_⟩ ⟨_,_,_⟩ _; congr
    apply ext
    ext k
    rw [named]
    constructor
    · intro hk
      by_cases eq : k = e.a
      · exact ⟨b,eq.trans ha⟩
      obtain ⟨l,c,f,g⟩ := same p eq (h ⟨k,hk,eq⟩)
      have z := ha.symm.trans f
      simp [leaf] at z
      exact ⟨!c,z.1.symm ▸ g⟩
    · rintro ⟨c,rfl⟩
      by_cases eq : c = b
      · rw [eq,← ha]; exact e.inside
      rw [show c = !b by cases b <;> cases c <;> simp_all,← hi]
      exact i.property.1
  · rintro ⟨j,rfl⟩ i
    obtain ⟨b,hb⟩ := (named _ _).mp (cell j).inside
    obtain ⟨c,hc⟩ := (named _ _).mp i.property.1
    rw [hc,hb]; rfl

theorem inj : Function.Injective (cell (d := d)) := by
  intro i j e
  have h : leaf i true ∈ (cell j).S := by rw [← e]; simp [cell]
  obtain ⟨b,q⟩ := (named j _).mp h
  simp [leaf] at q
  exact q.1

def group (A : Object (pt p)) :
    Arrow A A ≃ (Fin d → {z : ℂ // z^5 = 1}) := by
  classical
  apply (Arrow.stabilizer A).trans
  let idx (e : Edge (Point d)) (h : e.node (pt p)) := ((only p e).mp h).choose
  refine {
    toFun := fun m j => ⟨m.val (cell j),(m.property _).1⟩
    invFun := fun g => ⟨fun e => if h : e.node (pt p) then (g (idx e h)).val else 1,?_⟩
    left_inv := ?_
    right_inv := ?_ }
  · intro e
    by_cases h : e.node (pt p)
    · dsimp only; rw [dite_eq_left h]; exact ⟨(g _).property,fun n => False.elim (n h)⟩
    · simp [h]
  · intro m
    apply Subtype.ext
    funext e
    by_cases h : e.node (pt p)
    · exact (dite_eq_left h).trans (congrArg m.val ((only p e).mp h).choose_spec.symm)
    · exact (dite_eq_right h).trans ((m.property e).2 h).symm
  · intro g
    funext i
    apply Subtype.ext
    have h := (only p (cell i)).mpr ⟨i,rfl⟩
    exact (dite_eq_left h).trans (congrArg (fun j => (g j).val)
      (inj ((only p (cell i)).mp h).choose_spec.symm))

def anchor (j : Fin d) := ((named _ _).mp (cell j).inside).choose
theorem label (j : Fin d) : (cell j).a = leaf j (anchor j) :=
  ((named _ _).mp (cell j).inside).choose_spec
def other (j : Fin d) : (cell j).Inner :=
  ⟨leaf j (!anchor j), (named _ _).mpr ⟨_,rfl⟩, by rw [label]; simp [leaf]⟩
def outside (j : Fin d) : (cell j).Outer := ⟨none,by simp [cell,leaf]⟩

def lay (w : RootModel.Space (Fin d) (Fin d)) : V (J d) :=
  fun i => if i.2 = anchor i.1 then w.2 i.1 else (1 - w.1 i.1) * w.2 i.1
def unpack (y : V (J d)) : RootModel.Space (Fin d) (Fin d) :=
  (fun j => (y (j,!anchor j) - y (j,anchor j)) / (0 - y (j,anchor j)),
    fun j => y (j,anchor j))

theorem unlay (w : RootModel.Space (Fin d) (Fin d)) (h : ∀ j, w.2 j ≠ 0) :
    unpack (lay w) = w := by
  apply Prod.ext
  · funext j
    simp [unpack,lay]
    have := h j
    field_simp
    ring
  · funext j
    simp [unpack,lay]

theorem layback (y : V (J d)) (h : ∀ j, y (j,anchor j) ≠ 0) : lay (unpack y) = y := by
  funext ⟨j,b⟩
  by_cases he : b = anchor j
  · simp [he,lay,unpack]
  rw [show b = !anchor j by cases b <;> cases t : anchor j <;> simp_all]
  simp [lay,unpack]
  have := h j
  field_simp
  ring

theorem ordinary {a i k : Point d} (ha : pos (twin p) k ≠ pos (twin p) a) :
    ok a i k (pt p) := by
  have h : B a i k (twin p) ≠ 0 := by
    unfold B
    split
    · exact one_ne_zero
    · exact sub_ne_zero.mpr ha
  unfold ok pt screen family
  rw [scale _ _ h]
  simp only [pack]
  positivity

theorem frame (j : Fin d) :
    (cell j).Good (other j,outside j) (pt p) := by
  refine ⟨?_,?_,?_⟩
  · intro i
    have n : B (cell j).a i (other j) (twin p) ≠ 0 := by
      have eq : i.val = (other j).val := by
        obtain ⟨b,hb⟩ := (named _ _).mp i.property.1
        have ne := i.property.2
        rw [hb,label] at ne
        rw [hb]
        change leaf j b = leaf j (!anchor j)
        cases b <;> cases t : anchor j <;> simp_all
      simp [B,eq]
    change ok (cell j).a i (other j) (pt p)
    unfold ok pt screen family
    rw [scale _ _ n]
    simp only [pack]; positivity
  · intro k
    exact ordinary p (different (cell j) (allowed p) (other j) k
      (by change pos (twin p) (leaf j (!anchor j)) = _; rw [label]; rfl))
  · exact ordinary p (show pos (twin p) (outside j) ≠ pos (twin p) (cell j).a from by
      rw [label]; exact (p.nz j).symm)

def uniform (s : RootModel.Space (Fin d) (Fin d)) :=
  screen (J d) (lay (RootModel.coarse s))

theorem center : uniform (0,p.c) = pt p := by
  have t : lay (RootModel.coarse (0,p.c)) = twin p := by
    funext i
    simp [lay,RootModel.coarse,twin]
  unfold uniform; rw [t]; rfl

theorem equation (s : RootModel.Space (Fin d) (Fin d)) (h : ∀ j, s.2 j ≠ 0) (j : Fin d) :
    (cell j).eqn (other j,outside j) (uniform s) = (s.1 j)^5 := by
  unfold Edge.eqn r uniform
  rw [value]
  have n : pos (lay (RootModel.coarse s)) (outside j) -
      pos (lay (RootModel.coarse s)) (cell j).a ≠ 0 := by
    rw [label]
    simp [outside,leaf,pos,lay,RootModel.coarse,h]
  rw [scale _ _ n,Stable.unpack]
  have eq := congrFun (congrArg Prod.fst (unlay (RootModel.coarse s) h)) j
  dsimp only [other]
  rw [label]
  exact eq

theorem nine : Nonempty (Object (pt (standard 3))) :=
  surj.mpr ((recipe _).inside (allowed _))

#print axioms allowed
#print axioms only
#print axioms group
#print axioms frame
#print axioms unlay
#print axioms layback
#print axioms center
#print axioms equation
#print axioms nine
end Stable.Star
