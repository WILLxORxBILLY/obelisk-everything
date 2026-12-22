import Obelisk.Recovery
import Detour
namespace Isolation
open Cross (Rec)
open Reconstruction Detour
variable {V : Type} [DecidableEq V] {G : Graph V}
def rows (r : Rel V) (S : V → Prop) (i : Subtype S) := fun j : Subtype S => r i.val j.val
def retains (e : Move G) (S : V → Prop) :=
  Rec (rows (turn G.edge e) S) (rows G.edge S)
def sumAt (e : Move G) (S : V → Prop) (z : V) :=
  ∀ j, S j → G.edge z j = xor (G.edge e.dst j) (G.edge e.src j)

theorem fixed (e : Move G) {i : V} (h : i ≠ e.dst) (j : V) :
    turn G.edge e i j = if j = e.dst then xor (G.edge i j) (G.edge i e.src)
      else G.edge i j := by
  have l := G.loop i
  have s := G.symm i e.src
  unfold turn
  grind

theorem changed (e : Move G) (j : V) :
    turn G.edge e e.dst j = if j = e.dst then false
      else xor (G.edge e.dst j) (G.edge e.src j) := by
  simp [turn,eq_comm]

theorem unchangedPair (e : Move G) (S : V → Prop) (x : S e.src)
    (i k : Subtype S) (a : i.val ≠ e.dst) (b : k.val ≠ e.dst)
    (eq : rows (turn G.edge e) S i = rows (turn G.edge e) S k) :
    rows G.edge S i = rows G.edge S k := by
  have h (j : V) (hj : S j) : turn G.edge e i.val j = turn G.edge e k.val j :=
    congrFun eq ⟨j,hj⟩
  have u := h _ x
  simp only [fixed e a,fixed e b,ite_eq_right (distinct e)] at u
  funext j
  have v := h _ j.property
  rw [fixed e a,fixed e b,u] at v
  change G.edge i.val j.val = G.edge k.val j.val
  split at v
  · exact (show ∀ i j k : Bool, xor i k = xor j k → i = j by decide) _ _ _ v
  · exact v

theorem merge (e : Move G) (S : V → Prop) (x : S e.src) (y : S e.dst)
    (z : Subtype S) (d : z.val ≠ e.dst) :
    rows (turn G.edge e) S z = rows (turn G.edge e) S ⟨e.dst,y⟩ ↔ sumAt e S z.val := by
  have t := distinct e
  have a := (G.symm e.dst e.src).trans e.ok
  constructor
  · intro eq j hj
    have k (i : V) (hi : S i) : turn G.edge e z.val i = turn G.edge e e.dst i :=
      congrFun eq ⟨i,hi⟩
    have b := k _ x
    simp [fixed e d,changed,t,a,G.loop] at b
    have p := k j hj
    rw [fixed e d,changed] at p
    by_cases l : j = e.dst
    · subst j
      simp [b,G.loop,e.ok] at p ⊢
      exact p
    · simpa [l] using p
  · intro eq
    funext j
    change turn G.edge e z.val j.val = turn G.edge e e.dst j.val
    rw [fixed e d,changed,eq _ j.property,eq _ x]
    by_cases l : j.val = e.dst
    · simp [l,G.loop,e.ok,a]
    · simp [l]

omit [DecidableEq V] in
theorem sumLinks (e : Move G) (S : V → Prop) (x : S e.src) (y : S e.dst)
    (z : V) (h : sumAt e S z) :
    z ≠ e.src ∧ z ≠ e.dst ∧ G.edge e.src z = true ∧ G.edge e.dst z = true := by
  have a := h _ x
  have b := h _ y
  simp [G.loop,e.ok,(G.symm e.dst e.src).trans e.ok] at a b
  rw [G.symm e.src z,G.symm e.dst z]
  exact ⟨fun t => by rw [t,G.loop] at a; contradiction,
    fun t => by rw [t,G.loop] at b; contradiction,a,b⟩

theorem exact (e : Move G) (S : V → Prop) (x : S e.src) (y : S e.dst) :
    retains e S ↔ ¬∃ z, S z ∧ sumAt e S z := by
  unfold retains
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ok ⟨z,hz,h⟩
    have d := sumLinks e S x y z h
    have u := ok ⟨z,hz⟩ ⟨e.dst,y⟩ ((merge e S x y ⟨z,hz⟩ d.2.1).mpr h)
    have v : G.edge z e.dst = G.edge e.dst e.dst := congrFun u ⟨e.dst,y⟩
    rw [G.symm z e.dst,d.2.2.2,G.loop] at v
    contradiction
  · intro no i k h
    by_cases a : i.val = e.dst
    · have u : i = ⟨e.dst,y⟩ := Subtype.ext a
      subst i
      by_cases b : k.val = e.dst
      · rw [show k = ⟨e.dst,y⟩ from Subtype.ext b]
      · exact False.elim (no ⟨_,k.property,(merge e S x y k b).mp h.symm⟩)
    · by_cases b : k.val = e.dst
      · rw [show k = ⟨e.dst,y⟩ from Subtype.ext b] at h
        exact False.elim (no ⟨_,i.property,(merge e S x y i a).mp h⟩)
      · exact unchangedPair e S x i k a b h

theorem bit (e : Move G) (S : V → Prop) (x : S e.src) :
    Rec (fun i : Subtype S => (rows (turn G.edge e) S i,decide (i.val = e.dst)))
      (rows G.edge S) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i k eq
  obtain ⟨h,u⟩ := Prod.mk.inj eq
  by_cases a : i.val = e.dst
  · have b : k.val = e.dst := by simpa [a] using u
    rw [show i = k from Subtype.ext (a.trans b.symm)]
  · have b : k.val ≠ e.dst := by simpa [a] using u
    exact unchangedPair e S x i k a b h

theorem minimum {Z : Type} (e : Move G) (S : V → Prop) (x : S e.src) (y : S e.dst)
    (z : Subtype S) (h : sumAt e S z.val) (t : Subtype S → Z)
    (ok : Rec (fun i => (rows (turn G.edge e) S i,t i)) (rows G.edge S)) :
    t z ≠ t ⟨e.dst,y⟩ := by
  intro eq
  have d := sumLinks e S x y z.val h
  have u := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok z ⟨e.dst,y⟩
    (Prod.ext ((merge e S x y z d.2.1).mpr h) eq)
  have v : G.edge z.val e.dst = G.edge e.dst e.dst := congrFun u ⟨e.dst,y⟩
  rw [G.symm z.val e.dst,d.2.2.2,G.loop] at v
  contradiction

def triple (e : Move G) (z i : V) := i = e.src ∨ i = e.dst ∨ i = z
omit [DecidableEq V] in
theorem triSum (e : Move G) (z : V) (a : G.edge e.src z = true)
    (b : G.edge e.dst z = true) : sumAt e (triple e z) z := by
  intro j hj
  rcases hj with h|h|h <;> subst j <;>
    simp [G.loop,a,b,G.symm z e.src,G.symm z e.dst,e.ok,G.symm e.dst e.src]

theorem restriction (e : Move G) :
    (∀ S, S e.src → S e.dst → retains e S) ↔ independent G.edge e := by
  rw [isolation]
  constructor
  · rintro all ⟨z,_,_,a,b⟩
    have x : triple e z e.src := .inl rfl
    have y : triple e z e.dst := .inr (.inl rfl)
    exact (exact e _ x y).mp (all _ x y) ⟨z,.inr (.inr rfl),triSum e z a b⟩
  · intro no S x y
    apply (exact e S x y).mpr
    rintro ⟨z,_,h⟩
    exact no ⟨z,sumLinks e S x y z h⟩

theorem reverseFailure (e : Move G) (h : gains G.edge e) :
    ∃ z, ¬Rec (rows G.edge (triple e z)) (rows (turn G.edge e) (triple e z)) := by
  obtain ⟨z,i,j,p,q⟩ := h
  let S := triple e z
  let a : Subtype S := ⟨z,.inr (.inr rfl)⟩
  let b : Subtype S := ⟨e.dst,.inr (.inl rfl)⟩
  have same : rows G.edge S a = rows G.edge S b := by
    funext u
    change G.edge z u.val = G.edge e.dst u.val
    rcases u.property with t|t|t <;> rw [t] <;>
      simp [G.loop,p,q,G.symm z e.src,G.symm z e.dst,e.ok,G.symm e.dst e.src]
  refine ⟨z,?_⟩
  intro ok
  have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok a b same
  have d : turn G.edge e z z = turn G.edge e e.dst z := congrFun eq a
  simp [turn,j.symm,p,q] at d

theorem bothDirections (e : Move G) (all : ∀ S, S e.src → S e.dst → retains e S)
    (back : ∀ S, S e.src → S e.dst →
      Rec (rows G.edge S) (rows (turn G.edge e) S)) : turn G.edge e = G.edge := by
  have no := (isolation _ e).mp ((restriction e).mp all)
  have quiet : ∀ k, k ≠ e.dst → G.edge e.src k = false := by
    intro k j
    cases p : G.edge e.src k
    · rfl
    have i : k ≠ e.src := fun eq => by rw [eq,G.loop] at p; contradiction
    cases q : G.edge e.dst k
    · obtain ⟨z,bad⟩ := reverseFailure e ⟨k,i,j,p,q⟩
      exact False.elim (bad (back (triple e z) (.inl rfl) (.inr (.inl rfl))))
    · exact False.elim (no ⟨k,i,j,p,q⟩)
  funext i j
  by_cases h : i = j
  · subst j; simp [turn,G.loop]
  by_cases k : i = e.dst
  · subst i; simp [turn,h,quiet j (Ne.symm h)]
  · simp [turn,h,k,quiet i k]

theorem outsideProbe (e : Move G) (safe : retains e (fun _ => True))
    (z : V) (a : G.edge e.src z = true) (b : G.edge e.dst z = true) :
    ∃ w, ¬triple e z w ∧
      G.edge z w ≠ xor (G.edge e.dst w) (G.edge e.src w) := by
  classical
  apply Classical.byContradiction
  intro no
  apply (exact e _ trivial trivial).mp safe
  refine ⟨z,trivial,?_⟩
  intro w _
  by_cases t : triple e z w
  · exact triSum e z a b w t
  · exact Classical.byContradiction (fun h => no ⟨w,t,h⟩)

namespace Four
abbrev N := Fin 4
def g : Graph N where
  edge i j := decide (i ≠ j ∧ (i = 0 ∨ j = 0 ∨ (i = 1 ∧ j = 2) ∨ (i = 2 ∧ j = 1)))
  symm := by decide +kernel
  loop := by decide +kernel
def ab : Move g := ⟨0,1,rfl⟩
def r := turn g.edge ab
theorem separate : Function.Injective g.edge ∧ Function.Injective r := by
  have h : ∀ i j, (∀ k, g.edge i k = g.edge j k) → i = j := by decide +kernel
  have k : ∀ i j, (∀ l, r i l = r j l) → i = j := by decide +kernel
  exact ⟨fun i j e => h i j (congrFun e),fun i j e => k i j (congrFun e)⟩

theorem global : retains ab (fun _ => True) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j eq
  have h : r i.val = r j.val := funext fun k => congrFun eq ⟨k,trivial⟩
  rw [show i = j from Subtype.ext (separate.2 h)]

theorem failure : gains g.edge ab ∧ ¬ independent g.edge ab ∧
    ¬retains ab (triple ab 2) ∧ r 1 2 = false ∧ r 1 3 = true ∧
    turn r ab = g.edge := by
  have c := triSum ab 2 rfl rfl
  refine ⟨⟨3,by decide +kernel,by decide +kernel,rfl,rfl⟩,?_,?_,rfl,rfl,?_⟩
  · rw [isolation]
    exact fun no => no ⟨2,by decide +kernel,by decide +kernel,rfl,rfl⟩
  · intro h
    exact (exact ab (triple ab 2) (.inl rfl) (.inr (.inl rfl))).mp h ⟨2,.inr (.inr rfl),c⟩
  · exact OrderTrace.reverseTurn _ g.loop ab
end Four
#print axioms unchangedPair
#print axioms merge
#print axioms sumLinks
#print axioms exact
#print axioms bit
#print axioms minimum
#print axioms triSum
#print axioms restriction
#print axioms reverseFailure
#print axioms bothDirections
#print axioms outsideProbe
#print axioms Four.separate
#print axioms Four.global
#print axioms Four.failure
end Isolation

namespace Isolation
open Reconstruction Detour
variable {V : Type} [DecidableEq V] {G : Graph V}
theorem occupied (e : Move G) (prod : ∃ z, ∀ j, G.edge z j =
    xor (G.edge e.dst j) (G.edge e.src j)) :
    ¬retains e (fun _ => True) ∧ ¬independent G.edge e := by
  obtain ⟨z,h⟩ := prod
  have bad : ¬retains e (fun _ => True) := fun ok =>
    (exact e _ trivial trivial).mp ok ⟨z,trivial,fun j _ => h j⟩
  exact ⟨bad,fun a => bad ((restriction e).mpr a _ trivial trivial)⟩

theorem threeEnough (e : Move G) :
    (∀ S, S e.src → S e.dst → retains e S) ↔
    (∀ z, z ≠ e.src → z ≠ e.dst → G.edge e.src z = true → retains e (triple e z)) := by
  constructor
  · exact fun h z _ _ _ => h _ (.inl rfl) (.inr (.inl rfl))
  · intro h
    rw [restriction,isolation]
    rintro ⟨z,i,j,a,b⟩
    exact (exact e (triple e z) (.inl rfl) (.inr (.inl rfl))).mp (h z i j a)
      ⟨z,.inr (.inr rfl),triSum e z a b⟩
#print axioms occupied
#print axioms threeEnough
end Isolation
