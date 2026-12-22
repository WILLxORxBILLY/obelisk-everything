import Obelisk.Recovery
import Obelisk.Readings.MixedWrites
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Algebra.Field.ZMod

set_option autoImplicit false
set_option maxHeartbeats 1200000
namespace V8
variable {S A C U : Type}

def Reads (r : S → C) (p : S → U) :=
  ∃ d : {c // ∃ x, r x = c} → U, ∀ x, d ⟨r x,x,rfl⟩ = p x

theorem fibre (r : S → C) (p : S → U) :
    Reads r p ↔ ∀ x y, r x = r y → p x = p y :=
  Obelisk.recovery_iff_constant_on_fibres r p

def Stable (f : S → A → S) (r : S → C) :=
  ∀ x y, r x = r y → ∀ a, r (f x a) = r (f y a)
def Live (r : S → C) := ∃ x y, r x ≠ r y

theorem along {f : S → A → S} {r : S → C} (h : Stable f r)
    (w : List A) (x y : S) (e : r x = r y) :
    r (w.foldl f x) = r (w.foldl f y) := by
  induction w generalizing x y with
  | nil => exact e
  | cons a w ih => exact ih _ _ (h x y e a)

/-- A checkable certificate of a least nontrivial state partition. -/
structure Certificate (f : S → A → S) (p : S → U) : Prop where
  stable : Stable f p
  live : Live p
  connected : ∀ x y, ∃ w : List A, w.foldl f x = y
  separate : ∀ x y, p x ≠ p y → ∃ w : List A, ∀ a,
    f (w.foldl f x) a = w.foldl f x ∨ f (w.foldl f y) a = w.foldl f y

theorem compulsory {f : S → A → S} {p : S → U} (cert : Certificate f p)
    {r : S → C} (h : Stable f r) (live : Live r) : Reads r p := by
  apply (fibre _ _).mpr
  intro x y e
  by_contra diff
  obtain ⟨w,dis⟩ := cert.separate x y diff
  let u := w.foldl f x
  let v := w.foldl f y
  have eq : r u = r v := along h w x y e
  have fixed (a : A) : r (f u a) = r u := by
    rcases dis a with l|l
    · exact congrArg r l
    · exact (h u v eq a).trans ((congrArg r l).trans eq.symm)
  have all (z : S) : r z = r u := by
    obtain ⟨t,ht⟩ := cert.connected u z
    rw [← ht]
    clear ht
    induction t with
    | nil => rfl
    | cons a t ih => exact (along h t _ _ (fixed a)).trans ih
  obtain ⟨s,t,ne⟩ := live
  exact ne ((all s).trans (all t).symm)

abbrev Site := Bool × Bool
def send (x a : Site) := if x.1 = a.1 then x else a
theorem sample : Certificate send Prod.fst := by
  constructor
  · unfold Stable
    decide +kernel
  · exact ⟨(true,false),(false,false),by decide⟩
  · intro x y
    exact ⟨[(!y.1,false),y],by cases x; cases y; simp [send]; split_ifs <;> simp_all⟩
  · intro x y h
    refine ⟨[],?_⟩
    change ∀ a, send x a = x ∨ send y a = y
    exact (by decide +kernel : ∀ x y : Site, x.1 ≠ y.1 → ∀ a, send x a = x ∨ send y a = y) x y h

-- A sampled return forgets a sign. A coherent comparison can detect it.
def amp (b : Bool) : Int := if b then -64 else 64
def sampled (b : Bool) := (amp b)^2
def coherent (b : Bool) := (amp b + 64)^2
theorem wiring : ¬ Reads sampled id ∧ Reads coherent id := by
  rw [fibre, fibre]
  decide +kernel

theorem localFailure {X Y : Type} (K : X → Y) (Q : X → X) (Q' P : Y → Y)
    (n : X) (zero : Y) (locality : ∀ x, Q' (K x) = K (Q x))
    (killed : K (Q n) = zero) (sector : P (K n) = Q' (K n)) :
    P (K n) = zero := sector.trans ((locality n).trans killed)

/-- Retaining the complete failed branch permits backward recovery by additivity. -/
theorem backward {X Y : Type} [AddCommGroup X] [AddCommGroup Y]
    (p : X →+ X) (load run : X → Y) (undo : Y → Y) (failure : X →+ Y)
    (reverse : ∀ x, undo (run x) = load x) (proj : ∀ x, p (p x) = p x)
    (yes : ∀ a, p a = a → failure a = 0)
    (no : ∀ b, p b = 0 → failure b = run b) (x : X) :
    undo (failure x) = load (x - p x) ∧ p (x - p x) = 0 := by
  have z : p (x - p x) = 0 := by rw [map_sub, proj, sub_self]
  have e := no _ z
  rw [map_sub, yes _ (proj x), sub_zero] at e
  exact ⟨(congrArg undo e).trans (reverse _), z⟩

open Obelisk.Readings.MixedWrites.Persistent
theorem signed_order (u : H) :
    push (push u 1) 2 ≠ push (push u 2) 1 :=
  ((persistent u 1 2 3).2.2 (by decide) (by decide) (by decide)).1

theorem order_blind (u : H) :
    ¬ Reads (fun b : Bool => if b then (push (push u 1) 2).1 else (push (push u 2) 1).1)
      (fun b => if b then push (push u 1) 2 else push (push u 2) 1) := by
  intro h
  apply signed_order u
  exact (fibre _ _).mp h true false ((by decide +kernel :
    ∀ x : H, (push (push x 1) 2).1 = (push (push x 2) 1).1) u)

open Matrix
variable {m n : Type} [Fintype m] [Fintype n]
abbrev Bit := ZMod 2
theorem subadd (A B : Matrix m m Bit) : (A+B).rank ≤ A.rank + B.rank := by
  unfold Matrix.rank
  rw [Matrix.mulVecLin_add]
  exact (Submodule.finrank_mono (LinearMap.range_add_le A.mulVecLin B.mulVecLin)).trans
    ((Nat.le_add_right _ _).trans (Submodule.finrank_sup_add_finrank_inf_eq A.mulVecLin.range B.mulVecLin.range).le)

theorem gram (B X : Matrix m n Bit) (D : Matrix m m Bit) (N : Matrix n n Bit)
    (zero : N = 0) (lift : D = B * Xᵀ + X * Bᵀ + X * N * Xᵀ) :
    D.rank ≤ 2 * B.rank := by
  rw [lift, zero, Matrix.mul_zero, Matrix.zero_mul, add_zero, two_mul]
  exact (subadd _ _).trans (Nat.add_le_add (rank_mul_le_left _ _)
    ((rank_mul_le_right _ _).trans (rank_transpose B).le))

theorem shared (B C X : Matrix m n Bit) (D E : Matrix m m Bit)
    (h : D = B * Xᵀ + X * Bᵀ) (k : E = C * Xᵀ + X * Cᵀ) :
    (D+E).rank ≤ 2 * (B+C).rank := by
  apply gram _ X _ 0 rfl
  rw [h,k, Matrix.mul_zero, Matrix.zero_mul, add_zero, Matrix.transpose_add,
    Matrix.add_mul, Matrix.mul_add]
  ac_rfl

theorem impossible : ¬ ∃ X : Matrix (Fin 2) (Fin 2) Bit,
    (1 : Matrix (Fin 2) (Fin 2) Bit) = 0 * Xᵀ + X * (0 : Matrix (Fin 2) (Fin 2) Bit)ᵀ := by
  rintro ⟨X,h⟩
  have e := gram (0 : Matrix (Fin 2) (Fin 2) Bit) X 1 0 rfl (by simp at h)
  simp at e

theorem neededPorts {f : S → A → S} {p : S → U} (cert : Certificate f p)
    {r : S → C} (h : Stable f r) (live : Live r)
    {L : Type} (label : A → L)
    (update : ∀ s a b, label a = label b → r (f s a) = r (f s b))
    (separates : ∀ a b, a ≠ b → ∃ s, p (f s a) ≠ p (f s b)) :
    Function.Injective label := by
  intro a b eq
  by_contra ne
  obtain ⟨s,obs⟩ := separates a b ne
  exact obs ((fibre _ _).mp (compulsory cert h live) _ _ (update s a b eq))

theorem witness : Reads (id : Site → Site) Prod.fst ∧
    ¬ Reads sampled id ∧ Reads coherent id :=
  ⟨compulsory sample (fun _ _ e a => congrArg (fun s => send s a) e)
    ⟨(false,false),(true,true),by decide⟩, wiring⟩

#print axioms neededPorts
#print axioms witness
#print axioms subadd
#print axioms backward
#print axioms fibre
#print axioms compulsory
#print axioms sample
#print axioms wiring
#print axioms localFailure
#print axioms signed_order
#print axioms order_blind
#print axioms gram
#print axioms shared
#print axioms impossible
end V8
