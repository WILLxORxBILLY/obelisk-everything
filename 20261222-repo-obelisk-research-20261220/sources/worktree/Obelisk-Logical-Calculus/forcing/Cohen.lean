import Mathlib.Order.Ideal
import Mathlib.Data.Finset.Max
import Obelisk.Recovery

/-!
# An exact recovery test by Cohen forcing

Finite partial assignments to copies of an experiment. The index is external
bookkeeping for the forcing proof. No order on charges or experimental time
is used. Larger conditions in this file contain more information.
-/
namespace Forcing
open Order
variable {A B X Y Z : Type}

structure Cond (A : Type) where
  dom : Finset ℕ
  val : ∀ i, i ∈ dom → A

namespace Cond

def blank : Cond A := ⟨∅, fun _ h => (Finset.notMem_empty _ h).elim⟩

instance : Preorder (Cond A) where
  le p q := ∃ h : p.dom ⊆ q.dom, ∀ i hi, q.val i (h hi) = p.val i hi
  le_refl _ := ⟨fun _ h => h, fun _ _ => rfl⟩
  le_trans _ _ _ h k := by
    obtain ⟨h, e⟩ := h
    obtain ⟨k, f⟩ := k
    exact ⟨fun _ hi => k (h hi), fun i hi => (f i (h hi)).trans (e i hi)⟩

def Fits (p : Cond A) (g : ℕ → A) : Prop := ∀ i hi, g i = p.val i hi

def project (f : A → B) (p : Cond A) : Cond B :=
  ⟨p.dom, fun i h => f (p.val i h)⟩

theorem project_mono (f : A → B) {p q : Cond A} (h : p ≤ q) : project f p ≤ project f q := by
  obtain ⟨h, e⟩ := h
  exact ⟨h, fun i hi => congrArg f (e i hi)⟩

/-- Every stronger condition downstairs lifts while preserving all old assignments. -/
theorem lift (f : A → B) (hf : Function.Surjective f) (p : Cond A) (q : Cond B)
    (h : project f p ≤ q) : ∃ r : Cond A, p ≤ r ∧ project f r = q := by
  obtain ⟨sub, e⟩ := h
  let r : Cond A := ⟨q.dom, fun i hi =>
    if m : i ∈ p.dom then p.val i m else Classical.choose (hf (q.val i hi))⟩
  refine ⟨r, ⟨sub, fun i hi => dite_eq_left hi⟩, ?_⟩
  have same : (project f r).val = q.val := by
    funext i hi
    by_cases m : i ∈ p.dom
    · simp only [project, r, dite_eq_left m]
      exact (e i m).symm
    · simp only [project, r, dite_eq_right m]
      exact Classical.choose_spec (hf (q.val i hi))
  exact congrArg (Cond.mk q.dom) same

def write (p : Cond A) (i : ℕ) (a : A) : Cond A :=
  ⟨insert i p.dom, fun j _ => if h : j ∈ p.dom then p.val j h else a⟩

theorem write_extends (p : Cond A) (i : ℕ) (a : A) : p ≤ write p i a :=
  ⟨Finset.subset_insert _ _, fun _ h => dite_eq_left h⟩

theorem write_hits (p : Cond A) (i : ℕ) (a : A) (h : i ∉ p.dom) :
    ∃ m : i ∈ (write p i a).dom, (write p i a).val i m = a :=
  ⟨Finset.mem_insert_self _ _, dite_eq_right h⟩

/-- Forcing an atomic fact. Every extension deciding this site must agree. -/
def Forces (p : Cond A) (i : ℕ) (a : A) : Prop :=
  ∀ q : Cond A, p ≤ q → ∀ hi : i ∈ q.dom, q.val i hi = a

theorem persists {p q : Cond A} (h : p ≤ q) {i a} (ha : p.Forces i a) : q.Forces i a :=
  fun r hr => ha r (le_trans h hr)

theorem written {p : Cond A} {i : ℕ} (hi : i ∈ p.dom) :
    p.Forces i (p.val i hi) := by
  rintro _ ⟨_, e⟩ _
  exact e i hi

theorem fresh {p : Cond A} {i : ℕ} (h : i ∉ p.dom) (a : A) :
    ∃ q : Cond A, p ≤ q ∧ q.Forces i a := by
  obtain ⟨m,e⟩ := write_hits p i a h
  exact ⟨_, write_extends p i a, fun q hq j => (written m q hq j).trans e⟩

noncomputable def decideSite [Nonempty A] (i : ℕ) : Cofinal (Cond A) where
  carrier := {p | i ∈ p.dom}
  isCofinal p := ⟨write p i (Classical.arbitrary A), Finset.mem_insert_self _ _, write_extends ..⟩

def Meets (g : ℕ → A) (D : Cofinal (Cond A)) : Prop := ∃ p ∈ D, p.Fits g

noncomputable def pull (f : A → B) (hf : Function.Surjective f)
    (D : Cofinal (Cond B)) : Cofinal (Cond A) where
  carrier := {p | project f p ∈ D}
  isCofinal p := by
    obtain ⟨q, hq, h⟩ := D.isCofinal (project f p)
    obtain ⟨r, hr, er⟩ := lift f hf p q h
    exact ⟨r, show project f r ∈ D from er.symm ▸ hq, hr⟩

theorem projects {f : A → B} {hf : Function.Surjective f} {D : Cofinal (Cond B)}
    {g : ℕ → A} (h : Meets g (pull f hf D)) : Meets (f ∘ g) D := by
  obtain ⟨p,hp,he⟩ := h
  exact ⟨project f p, hp, fun i hi => congrArg f (he i hi)⟩

/-- A total assignment meeting each dense requirement, from any initial condition. -/
theorem generic [Nonempty A] {ι : Type} [Encodable ι] (p : Cond A) (D : ι → Cofinal (Cond A)) :
    ∃ g : ℕ → A, p.Fits g ∧ ∀ n, Meets g (D n) := by
  let E : ι ⊕ ℕ → Cofinal (Cond A) := Sum.elim D decideSite
  let I := idealOfCofinals p E
  have total (i : ℕ) : ∃ q ∈ I, i ∈ q.dom := by
    obtain ⟨q,hq,hI⟩ := cofinal_meets_idealOfCofinals p E (.inr i)
    exact ⟨q,hI,hq⟩
  choose q hq hdom using total
  let g := fun i => (q i).val i (hdom i)
  have agrees (r : Cond A) (hr : r ∈ I) : r.Fits g := by
    intro i hi
    obtain ⟨s,_,⟨_,u⟩,⟨_,v⟩⟩ := I.directed _ (hq i) _ hr
    exact (u i (hdom i)).symm.trans (v i hi)
  refine ⟨g, agrees p (mem_idealOfCofinals p E), ?_⟩
  intro n
  obtain ⟨r,hr,hI⟩ := cofinal_meets_idealOfCofinals p E (.inl n)
  exact ⟨r, hr, agrees r hI⟩

/-- Dense disagreement with an arbitrary proposed ground assignment. -/
def avoid (b : ℕ → Bool) : Cofinal (Cond Bool) where
  carrier := {q | ∃ i, ∃ hi : i ∈ q.dom, q.val i hi ≠ b i}
  isCofinal p := by
    obtain ⟨i,h⟩ := Infinite.exists_notMem_finset p.dom
    obtain ⟨m, e⟩ := write_hits p i (!(b i)) h
    refine ⟨_, ⟨i,m,?_⟩, write_extends p i (!(b i))⟩
    rw [e]
    cases b i <;> decide

theorem avoids {g b : ℕ → Bool} (h : Meets g (avoid b)) : g ≠ b := by
  obtain ⟨p,⟨i,hi,hne⟩,hp⟩ := h
  intro e
  exact hne ((hp i hi).symm.trans (congrFun e i))

/-- Genericity transfers to the image, including avoidance of every listed old pattern. -/
theorem generic_projection [Nonempty A] (f : A → Bool) (hf : Function.Surjective f)
    (p : Cond A) (D : ℕ → Cofinal (Cond A)) (E : ℕ → Cofinal (Cond Bool))
    (old : ℕ → ℕ → Bool) :
    ∃ g : ℕ → A, p.Fits g ∧ (∀ n, Meets g (D n)) ∧
      (∀ n, Meets (f ∘ g) (E n)) ∧ (∀ n, f ∘ g ≠ old n) := by
  let F : ℕ ⊕ ℕ ⊕ ℕ → Cofinal (Cond A) :=
    Sum.elim D (Sum.elim (fun i => pull f hf (E i)) (fun i => pull f hf (avoid (old i))))
  obtain ⟨g,hg,h⟩ := generic p F
  refine ⟨g, hg, fun n => h (.inl n), ?_, ?_⟩
  · exact fun n => projects (hf := hf) (h (.inr (.inl n)))
  · exact fun n => avoids (projects (hf := hf) (h (.inr (.inr n))))

end Cond

/-- Two possible realizations constrained only by their common retained record. -/
def Twin (r : X → Y) := { w : X × X // r w.1 = r w.2 }

noncomputable def differs {r : X → Y} (t : X → Z) (w : Twin r) : Bool := by
  classical
  exact if t w.val.1 = t w.val.2 then false else true

def Recovers (r : X → Y) (t : X → Z) : Prop :=
  ∃ decode : {y // ∃ x, r x = y} → Z, ∀ x, decode ⟨r x, x, rfl⟩ = t x

theorem all_agree (r : X → Y) (t : X → Z) :
    Recovers r t ↔ ∀ w : Twin r, differs t w = false := by
  classical
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h w
    simp [differs, h _ _ w.property]
  · intro a x x' hx
    simpa [differs] using a ⟨(x,x'),hx⟩

/-- One collision gives a full Cohen projection. The equal case is a diagonal pair. -/
theorem split_iff (r : X → Y) (t : X → Z) :
    Function.Surjective (differs (r := r) t) ↔ ¬ Recovers r t := by
  classical
  rw [all_agree]
  constructor
  · intro onto h
    obtain ⟨w, hw⟩ := onto true
    rw [h] at hw
    contradiction
  · intro h
    obtain ⟨w, hw⟩ := not_forall.mp h
    rintro (_|_)
    · exact ⟨⟨(w.val.1, w.val.1), rfl⟩, by simp [differs]⟩
    · exact ⟨w, by cases e : differs t w <;> first | rfl | exact (hw e).elim⟩

/-- An operational separation already suffices. -/
theorem split_of_witness {r : X → Y} {t : X → Z}
    (h : ∃ x y, r x = r y ∧ t x ≠ t y) :
    Function.Surjective (differs (r := r) t) := by
  obtain ⟨x,y,e,k⟩ := h
  exact (split_iff r t).mpr (fun recov =>
    k ((Obelisk.recovery_iff_constant_on_fibres r t).mp recov x y e))

/-- From any initial condition the disagreement real meets every listed dense
set and differs from every listed old real. The conditions for both sides
have the very same input reading at every site, by construction. -/
theorem missing_is_cohen {r : X → Y} {t : X → Z} (h : ¬ Recovers r t)
    (p : Cond (Twin r)) (D : ℕ → Cofinal (Cond (Twin r)))
    (E : ℕ → Cofinal (Cond Bool)) (old : ℕ → ℕ → Bool) :
    ∃ g : ℕ → Twin r, p.Fits g ∧ (∀ n, Cond.Meets g (D n)) ∧
      (∀ n, Cond.Meets (differs t ∘ g) (E n)) ∧ (∀ n, differs t ∘ g ≠ old n) := by
  have onto := (split_iff r t).mpr h
  let _ : Nonempty (Twin r) := ⟨Classical.choose (onto false)⟩
  exact Cond.generic_projection _ onto p D E old

/-- Minimality simultaneously for an arbitrary family of target readings. -/
theorem minimal {J : Type} (r : X → Y) (t : J → X → Z) :
    (∀ j, Recovers r (t j)) ↔ Recovers r (fun x j => t j x) := by
  simp only [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h x y e => funext (fun j => h j x y e)
  · exact fun h j x y e => congrFun (h x y e) j

end Forcing
#print axioms Forcing.Cond.lift
#print axioms Forcing.Cond.generic_projection
#print axioms Forcing.split_iff
#print axioms Forcing.missing_is_cohen
#print axioms Forcing.minimal

