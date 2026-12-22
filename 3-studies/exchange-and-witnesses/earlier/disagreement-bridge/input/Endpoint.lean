import Obelisk.Readings.SetpointPairing
import Obelisk.Readings.EdgeParity
import Obelisk.Recovery
import Pairs

/-!
Two endpoint records, no chosen discrete alphabet. Work on one fixed meridian.
The new operation is to repeat a record on overlapping triples of names.
The only geometric predicate used for admission is the actual Obelisk.IsCell.
-/
set_option autoImplicit false
namespace Endpoint
open Obelisk Obelisk.SetpointPairing Lean.Grind

section Lists
variable {α : Type}

def once (a b x y z : α) := (x=b ∧ y=a ∧ z=a) ∨
    (x=a ∧ y=b ∧ z=a) ∨ (x=a ∧ y=a ∧ z=b)

theorem twice {a x y : α} (h : [x,y].Perm [a,a]) : x=a ∧ y=a := by
  have hx := h.mem_iff.mp (show x ∈ [x,y] by simp)
  have hy := h.mem_iff.mp (show y ∈ [x,y] by simp)
  exact ⟨by simpa using hx, by simpa using hy⟩

theorem positions {a b x y z : α} :
    [x,y,z].Perm [b,a,a] ↔ once a b x y z := by
  constructor
  · intro h
    have hb := h.mem_iff.mpr (show b ∈ [b,a,a] by simp)
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hb
    rcases hb with e | e | e
    · subst x
      exact Or.inl ⟨rfl,twice h.cons_inv⟩
    · subst y
      obtain ⟨f,g⟩ := twice (((List.Perm.swap x b [z]).trans h).cons_inv)
      exact Or.inr (Or.inl ⟨f,rfl,g⟩)
    · subst z
      have w : [b,x,y].Perm [x,y,b] :=
        (List.Perm.swap x b [y]).trans ((List.Perm.swap y b []).cons x)
      obtain ⟨f,g⟩ := twice (w.trans h).cons_inv
      exact Or.inr (Or.inr ⟨f,g,rfl⟩)
  · rintro (⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩)
    · exact List.Perm.refl _
    · exact List.Perm.swap _ _ _
    · exact ((List.Perm.swap _ _ []).cons _).trans (List.Perm.swap _ _ _)

def record (a b : α) (p q r : α × α) :=
  (radialRecord [p,q,r]).Perm [b,a,a] ∧ (verticalRecord [p,q,r]).Perm [a,b,b]

theorem margins (a b : α) (p q r : α × α) :
    record a b p q r ↔ once a b p.1 q.1 r.1 ∧ once b a p.2 q.2 r.2 :=
  and_congr positions positions

/-- The interior rival shares the two marginal records. -/
theorem rival (a b : α) : record a b (a,b) (a,b) (b,a) := by
  rw [margins]
  exact ⟨Or.inr (Or.inr ⟨rfl,rfl,rfl⟩),Or.inr (Or.inr ⟨rfl,rfl,rfl⟩)⟩

end Lists

section Cells
variable {α Θ : Type} [CommRing α] [LE α] [LT α] [Std.IsLinearOrder α]
  [Std.LawfulOrderLT α] [OrderedRing α]
variable {a b : α} (θ : Θ)
def ok (p : α × α) := IsCell (ofPair p.1 p.2 θ)

theorem corners (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) :
    radialSetpoint (ofPair a b θ) = ofPair a a θ ∧
    verticalSetpoint (ofPair a b θ) = ofPair b b θ ∧
    swap (ofPair a b θ) = ofPair b a θ ∧
    ok θ (a,a) ∧ ok θ (a,b) ∧ ok θ (b,b) ∧ ¬ok θ (b,a) ∧
    InStrictInterior (ofPair b a θ) := by
  obtain ⟨r,v⟩ := setpoints_ofPair a b θ
  refine ⟨r,v,?_,?_,?_,?_,?_,?_⟩
  · simp only [swap,ofPair,Pt.mk.injEq]; grind
  · rw [ok,isCell_ofPair_iff]; grind
  · rw [ok,isCell_ofPair_iff]; grind
  · rw [ok,isCell_ofPair_iff]; grind
  · rw [ok,isCell_ofPair_iff]; grind
  · simp only [InStrictInterior,ofPair]; grind

def fits (a b : α) (p q r : α × α) :=
  record a b p q r ∧ ok θ p ∧ ok θ q ∧ ok θ r

def mask [DecidableEq α] (a b : α) (p : α × α) : Bool × Bool :=
  (decide (p.1 = a),decide (p.2 = b))

def point (a b : α) (u v : Bool) : α × α := (if u then a else b,if v then b else a)

def pass (p q r : Bool × Bool) : Prop :=
  Pairs.nz p.1 p.2 ∧ Pairs.nz q.1 q.2 ∧ Pairs.nz r.1 r.2 ∧
  Pairs.add3 p.1 q.1 r.1 = false ∧ Pairs.add3 p.2 q.2 r.2 = false

variable [DecidableEq α]

theorem extract (hab : a < b) (p q r : α × α) (h : fits θ a b p q r) :
    pass (mask a b p) (mask a b q) (mask a b r) ∧
    point a b (mask a b p).1 (mask a b p).2 = p := by
  have e : a ≠ b := by grind
  rcases p with ⟨i,j⟩
  rcases q with ⟨k,l⟩
  rcases r with ⟨s,t⟩
  rcases h with ⟨h,hp,hq,hr⟩
  rw [margins] at h
  simp only [once] at h
  simp only [ok,isCell_ofPair_iff] at hp hq hr
  rcases h with ⟨(⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩),
    (⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩|⟨rfl,rfl,rfl⟩)⟩ <;>
    simp [pass,mask,point,Pairs.nz,Pairs.add3,e,Ne.symm e] <;> grind

omit [DecidableEq α] in
theorem attain (ha : 0 < a) (hab : a < b) (hb : b ≤ 1)
    (x y z u v w : Bool) (h : pass (x,u) (y,v) (z,w)) :
    fits θ a b (point a b x u) (point a b y v) (point a b z w) := by
  have h1 : a ≤ b := by grind
  have h3 : a ≤ 1 := by grind
  have h4 : 0 < b := by grind
  cases x <;> cases y <;> cases z <;> cases u <;> cases v <;> cases w <;>
    simp [pass,Pairs.nz,Pairs.add3] at h <;>
    simp [fits,margins,once,point,ok,isCell_ofPair_iff,h1,h3,h4,ha,hb]


omit [DecidableEq α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OrderedRing α] in
theorem rotate (p q r : α × α) (h : fits θ a b p q r) : fits θ a b q r p := by
  rcases h with ⟨h,hp,hq,hr⟩
  rw [margins] at h
  refine ⟨(margins _ _ _ _ _).mpr ?_,hq,hr,hp⟩
  unfold once at *
  grind

theorem read_back (hab : a < b) (u v : Bool) :
    mask a b (point a b u v) = (u,v) := by
  have e : a ≠ b := by grind
  cases u <;> cases v <;> simp [mask,point,e,Ne.symm e]

universe u
variable {X : Type u}

def Used (H : X → X → X → Prop) :=
  ∀ i, ∃ j k, H i j k ∨ H k i j ∨ H j k i

def Realizes (a b : α) (H : X → X → X → Prop) (p : X → α × α) :=
  ∀ i j k, H i j k → fits θ a b (p i) (p j) (p k)

def Binary (H : X → X → X → Prop) (f : X → Bool × Bool) :=
  Pairs.even H (fun i => (f i).1) ∧ Pairs.even H (fun i => (f i).2) ∧
  ∀ i, Pairs.nz (f i).1 (f i).2

/-- The record itself forces both choices of depth at every used name.
    Extraction is simultaneous and pointwise reversible. -/
theorem reduce (hab : a < b) {H : X → X → X → Prop} (hu : Used H)
    (p : X → α × α) (hp : Realizes θ a b H p) :
    Binary H (fun i => mask a b (p i)) ∧
    ∀ i, point a b (mask a b (p i)).1 (mask a b (p i)).2 = p i := by
  have each (i : X) : ∃ j k, fits θ a b (p i) (p j) (p k) := by
    obtain ⟨j,k,h | h | h⟩ := hu i
    · exact ⟨j,k,hp _ _ _ h⟩
    · exact ⟨j,k,rotate θ _ _ _ (hp _ _ _ h)⟩
    · exact ⟨j,k,rotate θ _ _ _ (rotate θ _ _ _ (hp _ _ _ h))⟩
  refine ⟨⟨?_,?_,?_⟩,?_⟩
  · exact fun i j k h => (extract θ hab _ _ _ (hp i j k h)).1.2.2.2.1
  · exact fun i j k h => (extract θ hab _ _ _ (hp i j k h)).1.2.2.2.2
  · intro i
    obtain ⟨j,k,h⟩ := each i
    exact (extract θ hab _ _ _ h).1.1
  · intro i
    obtain ⟨j,k,h⟩ := each i
    exact (extract θ hab _ _ _ h).2

theorem lift (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) {H : X → X → X → Prop}
    (f : X → Bool × Bool) (hf : Binary H f) :
    Realizes θ a b H (fun i => point a b (f i).1 (f i).2) ∧
    ∀ i, mask a b (point a b (f i).1 (f i).2) = f i := by
  refine ⟨?_, fun i => read_back hab _ _⟩
  intro i j k t
  exact attain θ ha hab hb _ _ _ _ _ _
    ⟨hf.2.2 i,hf.2.2 j,hf.2.2 k,hf.1 _ _ _ t,hf.2.1 _ _ _ t⟩

omit [DecidableEq α] in
theorem native_iff_cover (ha : 0 < a) (hab : a < b) (hb : b ≤ 1)
    {H : X → X → X → Prop} (hu : Used H) :
    (∃ p, Realizes θ a b H p) ↔
    (∃ s t : X → Bool, Pairs.even H s ∧ Pairs.even H t ∧
       ∀ i, s i = true ∨ t i = true) := by
  classical
  constructor
  · rintro ⟨p,hp⟩
    exact ⟨fun i => (mask a b (p i)).1, fun i => (mask a b (p i)).2,
      (reduce θ hab hu p hp).1⟩
  · rintro ⟨s,t,hs,ht,h⟩
    exact ⟨_,(lift θ ha hab hb (fun i => (s i,t i)) (H := H) ⟨hs,ht,h⟩).1⟩

omit [DecidableEq α] in
theorem native_iff_three (ha : 0 < a) (hab : a < b) (hb : b ≤ 1)
    {H : X → X → X → Prop} (hu : Used H) :
    (∃ p, Realizes θ a b H p) ↔
    (∃ f : X → Fin 3, ∀ i j k, H i j k → f i ≠ f j ∧ f j ≠ f k ∧ f k ≠ f i) :=
  (native_iff_cover θ ha hab hb hu).trans (Pairs.cover H).symm

omit [DecidableEq α] in
theorem support (hab : a < b) (p q r : α × α) (h : fits θ a b p q r) :
    p = (a,a) ∨ p = (a,b) ∨ p = (b,b) := by
  rcases p with ⟨x,y⟩
  have hp := h.2.1
  rw [ok,isCell_ofPair_iff] at hp
  have hm := (margins _ _ _ _ _).mp h.1
  simp only [once, Prod.mk.injEq] at *
  grind

omit [DecidableEq α] in
theorem different_seeds_force_agreement {c d : α} (hab : a < b) (hcd : c < d)
    (ne : (a,b) ≠ (c,d)) (p q r s t p' q' r' s' t' : α × α)
    (h : fits θ a b p q r) (g : fits θ c d p s t)
    (h' : fits θ a b p' q' r') (g' : fits θ c d p' s' t') :
    p.1 = p.2 ∧ p = p' := by
  have x := support θ hab _ _ _ h
  have y := support θ hcd _ _ _ g
  have z := support θ hab _ _ _ h'
  have w := support θ hcd _ _ _ g'
  grind

end Cells

#print axioms support
#print axioms different_seeds_force_agreement
#print axioms corners
#print axioms rival
#print axioms reduce
#print axioms lift
#print axioms native_iff_cover
#print axioms native_iff_three
end Endpoint
