import Gaps
import Mathlib.Data.Fintype.Option
open Charge Gaps
namespace Hole
variable {A : Type} [Fintype A] (B : A → A → Bool)

-- Every minimal distinction may miss at most one position, necessarily outside.
structure Near : Prop where
  sym : ∀ x y, B x y = B y x
  alt : ∀ x, B x x = false
  outside : ∀ d, Small B d → ∀ x, ¬ Paired B d x → x ∉ d
  single : ∀ d, Small B d → ∀ x y, ¬ Paired B d x → ¬ Paired B d y → x = y

theorem neq {d : Finset A} {x y : A} (m : Small B d) (k : delta B x y = d) :
    x ≠ y := by
  rintro rfl
  obtain ⟨i,a⟩ := m.1
  rw [← k,mem] at a
  exact a rfl

-- Any equality propagated along minimal pairs is constant on all pairs.
theorem connected (h : Near B) (P : A → Prop)
    (link : ∀ x y, Small B (delta B x y) → (P x ↔ P y))
    (base : ∀ x y, (∀ t, B x t = B y t) → (P x ↔ P y)) :
    ∀ x y, P x ↔ P y := by
  classical
  suffices ∀ s : Finset A, ∀ x y, delta B x y = s → (P x ↔ P y) from fun x y => this _ x y rfl
  intro s
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    intro x y eq
    subst s
    by_cases n : (delta B x y).Nonempty
    · obtain ⟨d,m,sub⟩ := descend B x y n
      have via (a b : A) (ab : delta B a b = delta B x y) (z : Paired B d a) : P a ↔ P b := by
        obtain ⟨u,k⟩ := z
        apply (link a u (by rw [k]; exact m)).trans
        refine ih _ ?_ u b rfl
        rw [← ab]
        have incl : delta B a u ⊆ delta B a b := by rw [k,ab]; exact sub
        constructor
        · intro t ht
          rw [mem] at ht ⊢
          intro same
          have l : t ∈ delta B a u := (mem B).mpr (by rw [same];exact Ne.symm ht)
          exact (mem B).mp (incl l) same
        · intro back
          obtain ⟨i,w⟩ := m.1
          rw [← k] at w
          have c := (mem B).mp (back (incl w))
          have e := (mem B).mp (incl w)
          have f := (mem B).mp w
          revert c e f
          cases B a i <;> cases B b i <;> cases B u i <;> decide
      by_cases v : Paired B d x
      · exact via x y rfl v
      have w : Paired B d y := by
        by_contra no
        have z := h.single d m x y v no
        obtain ⟨i,e⟩ := n
        exact (mem B).mp e (by rw [z])
      exact (via y x (by ext i; rw [mem,mem,ne_comm]) w).symm
    · apply base
      intro t
      by_contra ne
      exact n ⟨t,(mem B).mpr ne⟩

-- A failure at r cannot be shared by all minimal differences.
theorem another (h : Near B) (d : Finset A) (m : Small B d) (r : A) :
    ∃ e, Small B e ∧ Paired B e r := by
  by_contra no
  have all := connected B h (fun x => ∀ t, B r t = B x t) (by
    intro x y sm
    constructor
    · intro k
      exact False.elim (no ⟨_,sm,y,by ext t; rw [mem,mem,k t]⟩)
    · intro k
      exact False.elim (no ⟨_,sm,x,by ext t; rw [mem,mem,k t,ne_comm]⟩))
    (by intro x y eq; simp only [eq])
  obtain ⟨x,y,eq⟩ := m.2.1
  obtain ⟨t,w⟩ := m.1
  rw [← eq,mem] at w
  exact w (((all r x).mp (fun _ => rfl) t).symm.trans ((all r y).mp (fun _ => rfl) t))

open Classical in
noncomputable def guess (d : Finset A) (r t : A) := xor (B r t) (decide (t ∈ d))

theorem shift {x y : A} {d : Finset A} (eq : delta B x y = d) (t : A) :
    guess B d x t = B y t := by
  subst d
  unfold guess
  simp only [Charge.mem, decide_not]
  cases B x t <;> cases B y t <;> decide

theorem square (h : Near B) (d : Finset A) (m : Small B d) (r : A)
    (miss : ¬ Paired B d r) (e : Finset A) (n : Small B e) (ok : Paired B e r) :
    ∃ s, ¬ Paired B e s ∧ ∀ t, guess B d r t = guess B e s t := by
  classical
  obtain ⟨u,k⟩ := ok
  have good : Paired B d u := by
    by_contra bad
    exact neq B n k (h.single d m r u miss bad)
  obtain ⟨s,l⟩ := good
  have eq (t : A) : guess B d r t = guess B e s t := by
    have a := shift B k t
    have b := shift B l t
    unfold guess at *
    rw [← b,← a]
    generalize decide (t ∈ d) = i
    generalize decide (t ∈ e) = j
    cases B r t <;> cases i <;> cases j <;> rfl
  refine ⟨s,?_,eq⟩
  rintro ⟨w,p⟩
  apply miss
  refine ⟨w,?_⟩
  ext t
  have z := (eq t).trans (shift B p t)
  unfold guess at z
  rw [mem,← z]
  by_cases a : t ∈ d <;> cases B r t <;> simp [a]

theorem shared (h : Near B) (d : Finset A) (m : Small B d) (r : A)
    (miss : ¬ Paired B d r) (e : Finset A) (n : Small B e) :
    ∃ s, ¬ Paired B e s ∧ ∀ t, guess B d r t = guess B e s t := by
  by_cases a : Paired B e r
  · exact square B h d m r miss e n a
  obtain ⟨c,u,v⟩ := another B h d m r
  obtain ⟨s,i,j⟩ := square B h d m r miss c u v
  obtain ⟨w,k,l⟩ := square B h e n r a c u v
  have z := h.single c u s w i k
  subst w
  exact ⟨r,a,fun t => (j t).trans (l t).symm⟩

theorem silence (h : Near B) (d : Finset A) (m : Small B d) (r : A)
    (miss : ¬ Paired B d r) (t : A) : guess B d r t = false := by
  classical
  have same := connected B h (fun x => guess B d r x = false) (by
    intro x y sm
    obtain ⟨s,k,z⟩ := shared B h d m r miss _ sm
    have l := h.outside _ sm s k
    rw [Charge.mem,not_not] at l
    rw [z x,z y]
    unfold guess
    simp only [Charge.mem,h.alt,h.sym s x,h.sym s y,l,h.sym y x]
    cases B x y <;> simp)
    (by
      intro x y eq
      obtain ⟨a,b,k⟩ := m.2.1
      unfold guess
      rw [← k]
      simp only [Charge.mem,h.sym r x,h.sym r y,h.sym a x,h.sym a y,h.sym b x,h.sym b y,eq])
  apply (same r t).mp
  simp [guess,h.alt,h.outside d m r miss]

theorem missing_row (h : Near B) (d : Finset A) (m : Small B d) (r : A)
    (miss : ¬ Paired B d r) (t : A) : B r t = true ↔ t ∈ d := by
  have eq := silence B h d m r miss t
  unfold guess at eq
  by_cases a : t ∈ d <;> cases b : B r t <;> simp [a,b] at eq ⊢
end Hole
#print axioms Hole.connected
#print axioms Hole.shared
#print axioms Hole.silence
#print axioms Hole.missing_row

namespace Hole
open Charge Gaps
variable {A : Type} [Fintype A] (B : A → A → Bool)

def Available (s : Finset A) := s = ∅ ∨ ∃ x, ∀ t, B x t = true ↔ t ∈ s

theorem repair (h : Near B) (d : Finset A) (m : Small B d) (r : A)
    (miss : ¬ Paired B d r) (x y : A) : Available B (delta B x y) := by
  classical
  suffices ∀ s : Finset A, ∀ a b, delta B a b = s → Available B s from this _ x y rfl
  intro s
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    intro a b eq
    subst s
    by_cases nn : (delta B a b).Nonempty
    · obtain ⟨e,n,sub⟩ := descend B a b nn
      obtain ⟨q,absent,_⟩ := shared B h d m r miss e n
      have profile := missing_row B h e n q absent
      have via (u v : A) (k : delta B u v = delta B a b) (ok : Paired B e u) :
          Available B (delta B a b) := by
        obtain ⟨w,l⟩ := ok
        have reduced (t : A) : t ∈ delta B w v ↔ t ∈ delta B a b ∧ t ∉ e := by
          rw [← k,← l,mem,mem,mem]
          rw [← k,← l] at sub
          have z : B u t ≠ B w t → B u t ≠ B v t := fun g => (mem B).mp (sub ((mem B).mpr g))
          revert z
          cases B u t <;> cases B v t <;> cases B w t <;> decide
        have less : delta B w v ⊂ delta B a b := by
          refine ⟨fun i hi => ((reduced i).mp hi).1,?_⟩
          intro back
          obtain ⟨i,g⟩ := n.1
          exact ((reduced i).mp (back (sub g))).2 g
        rcases ih _ less w v rfl with zero | ⟨z,rep⟩
        · right
          refine ⟨q,fun t => (profile t).trans ⟨fun g => sub g,fun g => ?_⟩⟩
          by_contra bad
          have mem' := (reduced t).mpr ⟨g,bad⟩
          simp [zero] at mem'
        · have pair : Paired B e z := by
            by_contra bad
            obtain ⟨t,g⟩ := n.1
            have c := (rep t).mp ((missing_row B h e n z bad t).mpr g)
            exact ((reduced t).mp c).2 g
          obtain ⟨p,j⟩ := pair
          right
          refine ⟨p,fun t => ?_⟩
          have zt := (rep t).trans (reduced t)
          have pt : B z t ≠ B p t ↔ t ∈ e := by rw [← j,mem]
          have incl : t ∈ e → t ∈ delta B a b := fun g => sub g
          by_cases c : t ∈ e <;> by_cases f : t ∈ delta B a b <;>
            cases z0 : B z t <;> cases p0 : B p t <;> simp [c,f,z0,p0] at zt pt incl ⊢
      by_cases p : Paired B e a
      · exact via a b rfl p
      have z : Paired B e b := by
        by_contra bad
        have g := h.single _ n a b p bad
        obtain ⟨i,j⟩ := nn
        exact (mem B).mp j (by rw [g])
      exact via b a (by ext i; rw [mem,mem,ne_comm]) z
    · exact Or.inl (Finset.not_nonempty_iff_eq_empty.mp nn)

theorem no_silent (h : Near B) (d : Finset A) (m : Small B d) (r : A)
    (miss : ¬ Paired B d r) : ¬ ∃ x, silent B x := by
  rintro ⟨x,g⟩
  apply miss
  refine ⟨x,?_⟩
  ext t
  rw [mem,g t,← missing_row B h d m r miss t]
  cases B r t <;> decide
end Hole
#print axioms Hole.repair
#print axioms Hole.no_silent

namespace Hole
open Charge Gaps
variable {A : Type} [Fintype A] (B : A → A → Bool)
def addSilent : Option A → Option A → Bool
  | some a, some b => B a b
  | _, _ => false

theorem completed (h : Near B) (d : Finset A) (m : Small B d) (r : A)
    (miss : ¬ Paired B d r) : closed (addSilent B) := by
  rintro (_|x) (_|y)
  · exact ⟨none,by rintro (_|t) <;> rfl⟩
  · exact ⟨some y,by rintro (_|t) <;> simp [addSilent]⟩
  · exact ⟨some x,by rintro (_|t) <;> simp [addSilent]⟩
  · rcases repair B h d m r miss x y with zero|⟨z,k⟩
    · refine ⟨none,?_⟩
      rintro (_|t)
      · rfl
      have eq : B x t = B y t := by
        by_contra ne
        have w : t ∈ delta B x y := (mem B).mpr ne
        simp [zero] at w
      simp [addSilent,eq]
    · refine ⟨some z,?_⟩
      rintro (_|t)
      · rfl
      have a := k t
      rw [mem] at a
      change B z t = xor (B x t) (B y t)
      revert a
      cases B z t <;> cases B x t <;> cases B y t <;> decide

theorem unique_extension (h : Near B) (d : Finset A) (m : Small B d) (r : A)
    (miss : ¬ Paired B d r) (C : Option A → Option A → Bool)
    (old : ∀ x y, C (some x) (some y) = B x y)
    (sym : ∀ x y, C x y = C y x) (alt : C none none = false)
    (goal : uniform C) : ∀ x y, C x y = addSilent B x y := by
  obtain ⟨a,b,k⟩ := m.2.1
  obtain ⟨u,z⟩ := transport C goal (some a) (some b) (some r)
  have silentOld (t : A) : C u (some t) = false := by
    rw [z,old,old,old]
    have e := missing_row B h d m r miss t
    rw [← k,mem] at e
    revert e
    cases B a t <;> cases B b t <;> cases B r t <;> decide
  cases u with
  | some w => exact False.elim (no_silent B h d m r miss ⟨w,fun t => (old w t).symm.trans (silentOld t)⟩)
  | none =>
    rintro (_|x) (_|y)
    · exact alt
    · exact silentOld y
    · exact (sym _ _).trans (silentOld x)
    · exact old x y
end Hole
#print axioms Hole.completed
#print axioms Hole.unique_extension
