import Obelisk
import ReturnCore

/- Anonymous comparison of whole moving frames. Only internal slot roles persist. -/
namespace ReturnStudy
open Obelisk.One LoopVisibility ReturnCompiler
noncomputable section
variable {A : Type} [Zero A] {H : Op (Option A)} {q : A}

theorem labels_add (w v : Word) : labels (w ++ v) = labels w ++ labels v := by
  induction w with
  | nil => rfl
  | cons a w ih => cases a; simp [labels,ih]

theorem score_add (w v : Word) : score (w ++ v) = score w + score v := by
  induction w with
  | nil => simp [score,pos,neg]
  | cons a w ih =>
    rcases a with ⟨i,j⟩
    unfold score at *
    cases i <;> cases j <;> simp [pos,neg] <;> omega

theorem continue_trip {P : Type} (K : Op P) (r : Frame P) (u v : List Bool) (z : P) :
    travel K r (u ++ v) z = travel K (afterWord K r u) v (travel K r u z) := by
  induction u generalizing r z with
  | nil => rfl
  | cons i u ih => exact ih (step K r i) (edge K r i z)

def arrived (H : Op (Option A)) (q : A) (w : Word) :=
  (afterWord H (seed none (some 0) (some q) false) (labels w), probe H q w)

def advance {P : Type} (H : Op P) (p : Frame P × P) (n : ℕ) :=
  travel H p.1 (labels (List.replicate n (true,false))) p.2

theorem relative (h : Axiom H) (hq : q ≠ 0) (w v : Word) (n : ℕ) :
    advance H (arrived H q w) n = (arrived H q v).2 ↔
    score w + n = score v := by
  have split : probe H q (w ++ List.replicate n (true,false)) =
      advance H (arrived H q w) n := by
    unfold probe advance arrived
    rw [labels_add,continue_trip]
    rfl
  rw [← split]
  change probe H q _ = probe H q v ↔ _
  rw [loop_counter q h hq,score_add]
  have r : score (List.replicate n (true,false)) = (n : ℤ) := RingRead.run n true
  rw [r]

def bag {P : Type} (p r t : P) : Set P := {x | x = p ∨ x = r ∨ x = t}

def triple (H : Op (Option A)) (q : A) (w : Word) :=
  bag (arrived H q w) (arrived H q (w ++ w)) (arrived H q ((w ++ w) ++ (w ++ w)))

/-- This test receives only an unordered collection of returned frames and probes. -/
def fork {P : Type} (H : Op P) (S : Set (Frame P × P)) : Prop :=
  ∃ a ∈ S, ∃ b ∈ S, ∃ c ∈ S, ∃ n : ℕ, 0 < n ∧
    advance H a n = b.2 ∧ advance H a (3*n) = c.2

/-- The Three Moving Returns Theorem. No initial port or block count in the test. -/
theorem three (h : Axiom H) (hq : q ≠ 0) (w : Word) :
    fork H (triple H q w) ↔ 0 < score w := by
  constructor
  · rintro ⟨a,ha,b,hb,c,hc,n,hn,hb',hc'⟩
    simp only [triple,bag,Set.mem_ofPred_eq] at ha hb hc
    rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
      rcases hc with rfl | rfl | rfl <;>
      simp only [relative h hq,score_add] at hb' hc' <;> omega
  · intro hs
    refine ⟨arrived H q w, Or.inl rfl, arrived H q (w ++ w), Or.inr (Or.inl rfl),
      arrived H q ((w ++ w) ++ (w ++ w)), Or.inr (Or.inr rfl), (score w).toNat,
      by omega, ?_, ?_⟩
    · rw [relative h hq,score_add]; omega
    · rw [relative h hq,score_add,score_add]; omega

/-- All readings of two integer offsets invariant under joint displacement and arm swap. -/
structure AnonymousPair (Y : Type) where
  read : ℤ → ℤ → Y
  move : ∀ x y t, read (x+t) (y+t) = read x y
  swap : ∀ x y, read x y = read y x

variable {Y : Type}
theorem pair_mirror (R : AnonymousPair Y) (x y : ℤ) : R.read (-x) (-y) = R.read x y := by
  have eq := R.move y x (-x-y)
  rw [show y + (-x-y) = -x by ring, show x + (-x-y) = -y by ring] at eq
  exact eq.trans (R.swap _ _)

section Model
open GravityCover ReturnCompiler.RingRead
variable {k n : ℕ} {C : Family (3*k) n}

def two (R : AnonymousPair Y) (a b : ℤ) (w : History C) :=
  R.read (a * score (route w)) (b * score (route w))

theorem flat_pair (hk : 0 < k) (ht : triples C) (R : AnonymousPair Y)
    (a b : ℤ) (w : History C) : two R a b w = two R a b (high C) := by
  rcases RingRead.split hk ht w with rfl | ⟨S,hc,rfl⟩
  · rfl
  · unfold two
    rw [(bottom S hc).1,(top hk C).1,mul_neg,mul_neg,pair_mirror]

theorem two_limit (hk : 0 < k) (ht : triples C) (R : AnonymousPair Y) (a b : ℤ) :
    Rec (two R a b) (@RingRead.value k n C) ↔ ¬ ∃ S, exactCover C S := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  have p := passive hk ht (two R a b) (flat_pair hk ht R a b)
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres] at p
  exact p

theorem minimum {Z : Type} (hk : 0 < k) (ht : triples C) (R : AnonymousPair Y)
    (a b : ℤ) (tag : History C → Z) :
    Rec (fun w => (two R a b w,tag w)) RingRead.value ↔
    ∀ S (hc : exactCover C S), tag (low S hc) ≠ tag (high C) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro recovers S hc he
    have e := recovers (low S hc) (high C) (Prod.ext (flat_pair hk ht R a b _) he)
    rw [(bottom S hc).2,(top hk C).2] at e
    norm_num at e
  · intro sep w v same
    have t : tag w = tag v := congrArg Prod.snd same
    have m := (RingRead.minimum hk ht tag).mpr sep
    rw [Rec,Obelisk.recovery_iff_constant_on_fibres] at m
    exact m w v (Prod.ext ((unsigned hk ht w).trans (unsigned hk ht v).symm)
      t)

open Classical in
def answer (H : Op (Option A)) (q : A) (w : History C) : Bool :=
  if fork H (triple H q (route w)) then true else false

theorem decode (h : Axiom H) (hq : q ≠ 0) (hk : 0 < k) (ht : triples C) (w : History C) :
    RingRead.value w = if answer H q w then 16/3 else 0 := by
  rcases RingRead.split hk ht w with rfl | ⟨S,hc,rfl⟩
  · have pos : (0:ℤ) < 3*k := by omega
    simp [answer,three h hq,(top hk C).1,(top hk C).2,pos]
  · simp [answer,three h hq,(bottom S hc).1,(bottom S hc).2]

theorem attain (h : Axiom H) (hq : q ≠ 0) (hk : 0 < k) (ht : triples C) :
    Rec (answer H q) (@RingRead.value k n C) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro w v same
  rw [decode h hq hk ht w,decode h hq hk ht v,same]

theorem scalar (h : Axiom H) (hq : q ≠ 0) (hk : 0 < k) (ht : triples C)
    (w : History C) (p : GravityProjection.Prediction 3 (6*k))
    (hp : GravityBridge.optimal p (GravityEarly.early w.z w.c)) (i : Fin (6*k)) :
    GravityBridge.curvature p i = if answer H q w then 16/3 else 0 :=
  (calibration hk w p hp i).trans (decode h hq hk ht w)

end Model
end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ReturnCompiler.loop_counter
#print axioms ReturnCompiler.RingRead.calibration
#print axioms labels_add
#print axioms score_add
#print axioms continue_trip
#print axioms relative
#print axioms three
#print axioms pair_mirror
#print axioms flat_pair
#print axioms two_limit
#print axioms minimum
#print axioms decode
#print axioms attain
#print axioms scalar
end ReturnStudy
