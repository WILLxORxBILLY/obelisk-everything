import Fresh
import Mathlib.Algebra.Polynomial.Roots

namespace Access
open Polynomial
abbrev Port (R : Type) := R × R
def det {R : Type} [CommRing R] (a b : Port R) := a.1*b.2-b.1*a.2

-- Homogeneous coordinates, without normalization.
def raw {R : Type} [CommRing R] (a b c : Port R) : Port R :=
  let s := a.1*b.2+b.1*a.2
  (s*c.1-2*a.1*b.1*c.2, 2*a.2*b.2*c.1-s*c.2)
def act {R : Type} [CommRing R] [DecidableEq R] (a b c : Port R) :=
  if det a b = 0 then c else raw a b c

inductive Word
| record
| fixed (x : Port ℚ)
| gate (a b c : Word)
deriving DecidableEq

def value (x : ℚ) : Word → Port ℚ
  | .record => (x,1)
  | .fixed a => a
  | .gate a b c => act (value x a) (value x b) (value x c)
noncomputable def generic : Word → Port ℚ[X]
  | .record => (X,1)
  | .fixed a => (C a.1,C a.2)
  | .gate a b c => act (generic a) (generic b) (generic c)

def atX (x : ℚ) (a : Port ℚ[X]) : Port ℚ := (eval x a.1,eval x a.2)

theorem stableZero (p : ℚ[X]) :
    ∃ bad : Finset ℚ, ∀ x ∉ bad, eval x p = 0 ↔ p = 0 := by
  refine ⟨p.roots.toFinset,fun x hx => ⟨fun e => ?_,fun e => by simp [e]⟩⟩
  by_contra ne
  exact hx (Multiset.mem_toFinset.mpr ((mem_roots ne).mpr e))

theorem test (a b : Port ℚ[X]) :
    ∃ bad : Finset ℚ, ∀ x ∉ bad, det (atX x a) (atX x b) = 0 ↔ det a b = 0 := by
  simpa [atX,det] using stableZero (det a b)

theorem stable (w : Word) :
    ∃ bad : Finset ℚ, ∀ x ∉ bad, value x w = atX x (generic w) := by
  induction w with
  | record => exact ⟨∅, by simp [value,atX,generic]⟩
  | fixed a => exact ⟨∅, by simp [value,atX,generic]⟩
  | gate a b c ia ib ic =>
    obtain ⟨A,ha⟩ := ia
    obtain ⟨B,hb⟩ := ib
    obtain ⟨D,hc⟩ := ic
    obtain ⟨E,he⟩ := test (generic a) (generic b)
    refine ⟨A ∪ B ∪ D ∪ E, fun x hx => ?_⟩
    simp only [Finset.mem_union,not_or] at hx
    rw [value,generic,ha x hx.1.1.1,hb x hx.1.1.2,hc x hx.1.2]
    simp only [act,he x hx.2]
    split
    · rfl
    · simp [raw,atX]

abbrev Query := Word × Word
def holds (x : ℚ) (q : Query) := det (value x q.1) (value x q.2) = 0

theorem stableQuery (q : Query) :
    ∃ bad : Finset ℚ, ∀ x y : ℚ, x ∉ bad → y ∉ bad → holds x q = holds y q := by
  obtain ⟨A,a⟩ := stable q.1
  obtain ⟨B,b⟩ := stable q.2
  obtain ⟨D,d⟩ := test (generic q.1) (generic q.2)
  refine ⟨A ∪ B ∪ D, fun x y hx hy => ?_⟩
  simp only [Finset.mem_union,not_or] at hx hy
  unfold holds
  rw [a x hx.1.1,b x hx.1.2,a y hy.1.1,b y hy.1.2,propext (d x hx.2),propext (d y hy.2)]

theorem stableSet (S : Finset Query) :
    ∃ bad : Finset ℚ, ∀ x y : ℚ, x ∉ bad → y ∉ bad → ∀ q ∈ S, holds x q = holds y q := by
  induction S using Finset.induction_on with
  | empty => exact ⟨∅,by simp⟩
  | @insert q S _ ih =>
    obtain ⟨A,a⟩ := ih
    obtain ⟨B,b⟩ := stableQuery q
    refine ⟨A ∪ B, fun x y hx hy r hr => ?_⟩
    simp only [Finset.mem_union,not_or] at hx hy
    rcases Finset.mem_insert.mp hr with e|e
    · exact e.symm ▸ b x y hx.2 hy.2
    · exact a x y hx.1 hy.1 r e

def sample (b : Bool) (n : ℕ) : ℚ := 4 * (Fresh.store (b :: List.replicate n false) : ℚ)

theorem inject (b : Bool) : Function.Injective (sample b) := by
  intro i j h
  unfold sample at h
  have e := mul_left_cancel₀ (by norm_num : (4:ℚ) ≠ 0) h
  have t := Fresh.unique (show Fresh.store (b :: List.replicate i false) =
      Fresh.store (b :: List.replicate j false) by exact_mod_cast e)
  simpa using congrArg List.length t

def answers (S : Finset Query) (z : Bool × ℕ) (q : S) :=
  holds (sample z.1 z.2) q.val

theorem hidden (S : Finset Query) :
    ¬ Visibility.Rec (answers S) Prod.fst := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro ok
  obtain ⟨A,h⟩ := stableSet S
  have rare (b : Bool) : (sample b ⁻¹' (A : Set ℚ)).Finite :=
    A.finite_toSet.preimage (inject b).injOn
  obtain ⟨n,hn⟩ := ((rare false).union (rare true)).exists_notMem
  have f := ok (false,n) (true,n) (funext fun q =>
    h _ _ (fun e => hn (Or.inl e)) (fun e => hn (Or.inr e)) q.val q.property)
  contradiction

theorem repaired (S : Finset Query) :
    Visibility.Rec (fun z => (answers S z, z.1)) Prod.fst := by
  rw [Visibility.Rec, Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => congrArg Prod.snd e
end Access
