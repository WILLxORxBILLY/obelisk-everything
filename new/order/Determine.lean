import Residual
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
namespace Ledger
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable {a b u v : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin n => false)
variable {U V N : P n → P n} {x y z : P n}
local notation "W" => Space D
local notation "K" => Fixed D
theorem equiv (e : EqualSpace D U V) : EqualSpace D V U := fun _ => (e _).symm
theorem join (e : EqualSpace D U V) (f : EqualSpace D V N) : EqualSpace D U N :=
  fun _ => (e _).trans (f _)

include sym
theorem unique_lift (k : Keeps D U) :
    W U a ↔ ∀ x y, Row D (delta U x) (delta U y) → B a x = B a y := by
  refine ⟨fun h _ _ l => stable D sym k h l,fun h => ?_⟩
  apply Classical.byContradiction
  intro miss
  obtain ⟨z,f,i⟩ := (dual D sym k).mp miss
  have t := h z (z +ₒ z) (by
    intro r; rw [delta,Routing.addR,f,Bool.xor_self,delta_add D sym k,Routing.addR,Bool.xor_self])
  rw [Routing.addR,Bool.xor_self,i] at t
  contradiction

omit sym in
theorem mirror (e : Agree D U V) : Agree D V U := by
  intro u x y i j q h
  exact (e _ _ _ j i (fun r => (q r).symm) ((q u).symm.trans h)).symm

theorem agreeSame (k : Keeps D U) (e : Same D U V) : Agree D U V := by
  intro u x y i _ q _
  exact stable D sym k i (fun r => (q r).trans (same_delta D e y r).symm)

omit sym in
theorem via (e : Agree D U N) (f : Agree D V N)
    (both : ∀ w, W U w → W V w → W N w) : Agree D U V := by
  intro u x y i j q h
  have z := both u i j
  obtain ⟨t,l⟩ := both _ (mem D U x) (transfer D (fun r => (q r).symm) (mem D V y))
  exact (e _ _ _ i z l h).trans (f _ _ _ j z
    (fun r => (q r).symm.trans (l r)) ((q u).symm.trans h)).symm

-- One internal positive witness extends equality of the column to all rows.
theorem column (k : Keeps D U) (l : Keeps D V) (s : EqualSpace D U V) (e : Agree D U V)
    (i : W U a) (h : B a (delta U x) = true) : Row D (U x) (V x) := by
  obtain ⟨y,t⟩ := (s _).mp (mem D U x)
  have eq (w) (p : W U w) : B w x = B w y := by
    cases g : B w (delta U x) with
    | true => exact e _ _ _ p ((s _).mp p) t g
    | false =>
      have a1 := e _ _ _ i ((s _).mp i) t h
      have m := closed D sym k i p
      have b1 := e _ _ _ m ((s _).mp m) t (by rw [Routing.add,h,g];rfl)
      rw [Routing.add,Routing.add,a1] at b1
      exact Bool.xor_right_inj.mp b1
  apply back_delta D
  intro r
  obtain ⟨z,q⟩ := onto D l r
  rw [t,side D sym q,side D sym q,← transport D l,← transport D l]
  exact (eq _ ((s _).mpr (mem D V z))).symm

-- Even the positive entries alone determine the complete old operator
-- once their domain contains one hit and the two supports are equal.
theorem determine (k : Keeps D U) (l : Keeps D V) (s : EqualSpace D U V) (r : Rich D U) :
    Agree D U V ↔ Same D U V := by
  refine ⟨fun e => ?_,agreeSame D sym k⟩
  obtain ⟨u,_,i,⟨z,f⟩,h⟩ := r
  rw [f] at h
  have p := column D sym k l s e i h
  intro x
  cases g : B u (delta U x) with
  | true => exact column D sym k l s e i g
  | false =>
    have q := column D sym k l s e (x:=z +ₒ x) i
      (by rw [delta_add D sym k,Routing.addR,h,g];rfl)
    intro t
    have w := q t
    rw [linear D sym k,linear D sym l,Routing.addR,Routing.addR,p] at w
    exact Bool.xor_right_inj.mp w

-- Define F15 recovery with the query pair supplied. No past-state or
-- actor label is a decoder input. Undefined queries impose no obligation.
def Recover (C : (P n → P n) → Prop) :=
  ∃ read : P n → P n → Bool, ∀ U, C U → ∀ u v x, W U u → Row D v (delta U x) →
      B u v = true → read u v = B u x

omit sym in
theorem fibres (C : (P n → P n) → Prop) :
    Recover D C ↔ ∀ U V, C U → C V → Agree D U V := by
  constructor
  · rintro ⟨f,g⟩ U V i j u x y a b q h
    exact (g U i u _ x a (fun _ => rfl) h).symm.trans (g V j u _ y b q h)
  · intro h
    classical
    let Yes (u v : P n) := ∃ U, C U ∧ W U u ∧ ∃ x, Row D v (delta U x) ∧ B u x = true
    refine ⟨fun u v => decide (Yes u v),fun U i u v x a q g => ?_⟩
    cases t : B u x with
    | true => exact decide_eq_true ⟨U,i,a,x,q,t⟩
    | false =>
      apply decide_eq_false
      rintro ⟨V,j,b,y,w,f⟩
      have ct := h U V i j u x y a b (fun r => (q r).symm.trans (w r)) ((q u).symm.trans g)
      rw [f,t] at ct
      contradiction
end Ledger
#print axioms Ledger.equiv
#print axioms Ledger.join
#print axioms Ledger.unique_lift
#print axioms Ledger.mirror
#print axioms Ledger.agreeSame
#print axioms Ledger.via
#print axioms Ledger.column
#print axioms Ledger.determine
#print axioms Ledger.fibres
