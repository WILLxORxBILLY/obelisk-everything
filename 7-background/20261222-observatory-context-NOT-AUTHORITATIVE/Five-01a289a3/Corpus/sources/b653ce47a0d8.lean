import Base
open Obelisk.Readings.CalibratedPowers Obelisk.Readings.AnchorExchange
open Matrix ObeliskV6.Analysis.DetectorTransfer
namespace Poly
noncomputable section
set_option maxHeartbeats 4000000
set_option maxRecDepth 16000
variable {k n m : ℕ} {a : Lab k → Op n}

theorem Core.compress (s : Core a) {b : Lab k → Op m} (V : State n m)
    (iso : Vᴴ * V = 1) (inter : ∀ i, a i * V = V * b i) : Core b := by
  have pair (x y) : Vᴴ * (a x * a y * V) = b x * b y := by
    rw [Matrix.mul_assoc,inter,← Matrix.mul_assoc (a x),inter,Matrix.mul_assoc V,
      ← Matrix.mul_assoc Vᴴ,iso,Matrix.one_mul]
  have one (x) : Vᴴ * (a x * V) = b x := by rw [inter,← Matrix.mul_assoc,iso,Matrix.one_mul]
  refine ⟨fun i => ?_,fun x => ?_,fun i x y z h => ?_,fun i j ne x y => ?_,fun i => ?_⟩
  · rw [← one,s.zero,Matrix.one_mul,iso]
  · rw [← pair,s.inv,Matrix.one_mul,iso]
  · obtain ⟨p,q⟩ := s.rows i x y z h
    change _ = a (i,z) at p q
    change _ = b (i,z) ∧ _ = b (i,z)
    rw [← pair,← pair,p,q,one]
    exact ⟨rfl,rfl⟩
  · rw [← pair,← pair,s.cross i j ne]
  · rw [← pair,← pair,s.anti,Matrix.neg_mul,Matrix.mul_neg]

-- Adapt the guarded word construction to the generators alone.
inductive W (a : Lab k → Op n) (i : Fin k → Prop) : Op n → Prop
  | digit (j : Fin k) (hj : i j) (x : Digit) : W a i (a (j,x))
  | join {X Y} (x : W a i X) (y : W a i Y) (c : ℂ) : W a i (c • (X * Y))

theorem W.cross {i j : Fin k} (rel : Core a) (ne : i ≠ j)
    {X Y} (x : W a (· = i) X) (y : W a (· = j) Y) : X * Y = Y * X := by
  induction x with
  | digit u₀ hu u =>
    induction y with
    | digit v₀ hv v => exact rel.cross _ _ (fun e => ne (hu.symm.trans (e.trans hv))) u v
    | join _ _ c h l => rw [Matrix.mul_smul,Matrix.smul_mul,← Matrix.mul_assoc,h,Matrix.mul_assoc,l,Matrix.mul_assoc]
  | join _ _ c h l => rw [Matrix.mul_smul,Matrix.smul_mul,Matrix.mul_assoc,l,← Matrix.mul_assoc,h,Matrix.mul_assoc]


theorem word_sign {i j : Fin k → Prop} (inv : ∀ x, a x * a x = 1)
    (irr : ObeliskV6.Analysis.DetectorTransfer.Irreducible a) (cen : Central a) {X Y : Op n}
    (x : W a i X) (y : W a j Y) : ∃ p, X * Y = signed p (Y * X) := by
  induction x with
  | digit u₀ hu u =>
    induction y with
    | digit v₀ hv v =>
      rcases sign_commutation inv irr cen (u₀,u) (v₀,v) with h|h
      · exact ⟨false,h.2⟩
      exact ⟨true,h.2⟩
    | join _ _ c h l =>
      obtain ⟨_,hx⟩ := h
      obtain ⟨_,hy⟩ := l
      exact ⟨_,reverse_sign (combine_sign (reverse_sign hx) (reverse_sign hy) c)⟩
  | join _ _ c h l =>
    obtain ⟨_,hx⟩ := h
    obtain ⟨_,hy⟩ := l
    exact ⟨_,combine_sign hx hy c⟩


theorem generalize_word {i : Fin k} {X : Op n} (x : W a (· = i) X) :
    W a (fun _ => True) X := by
  induction x with
  | digit j _ u => exact .digit j trivial u
  | join _ _ _ h l => exact .join h l _


theorem active (hn : 0 < n) (rel : Core a)
    (irr : ObeliskV6.Analysis.DetectorTransfer.Irreducible a) (cen : Central a)
    (rich : ∀ i, Active (fun X Y : Invol n => exchangeBit X.val Y.val)
      (fun X => W a (· = i) X.val)) : ActiveFamily k n := by
  have inv := rel.inv
  let V := {X : Invol n // W a (fun _ => True) X.val}
  let T (X : V) := X.val.val
  let b (X Y : V) := exchangeBit (T X) (T Y)
  have sq (X : V) : T X * T X = 1 := X.val.property
  have sign (X Y : V) : T X * T Y = signed (b X Y) (T Y * T X) := by
    obtain ⟨p,h⟩ := word_sign inv irr cen X.property Y.property
    rw [show b X Y = p from bit_of_sign hn (sq X) (sq Y) h]
    exact h
  let plus (X Y : V) : V :=
    ⟨⟨twistProduct (T X) (T Y),twist_square X.val Y.val (sign X Y)⟩,
      .join X.property Y.property _⟩
  let P (i : Fin k) (X : V) := W a (· = i) (T X)
  refine ⟨V,plus,b,P,?_,?_,?_,?_,?_,?_,spectrum_of_matrices hn T sq sign⟩
  · exact fun X Y => bit_of_sign hn (sq X) (sq Y) (reverse_sign (sign Y X))
  · exact fun X => bit_of_sign hn (sq X) (sq X) (p := false) rfl
  · exact fun X Y Z => bit_of_sign hn (sq (plus X Y)) (sq Z)
      (combine_sign (sign X Z) (sign Y Z) _)
  · exact fun _ _ _ x y => .join x y _
  · intro i j ne X Y x y
    exact bit_of_sign hn (sq X) (sq Y) (p := false)
      (W.cross rel ne x y)
  intro i
  obtain ⟨anchor,v,ha,hv,fit,perp,edges⟩ := rich i
  exact ⟨fun x => ⟨anchor x,generalize_word (ha x)⟩,fun j => ⟨v j,generalize_word (hv j)⟩,
    ha,hv,fit,perp,edges⟩


/-- An occupied summand in the original support. -/

theorem lower (hn : 0 < n) (s : Core a) (cen : Central a) : 128^k ≤ n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases irr : ObeliskV6.Analysis.DetectorTransfer.Irreducible a
    · rw [show 128 = 2^7 by decide,← Nat.pow_mul]
      apply flip_cost
      apply active_flips
      apply active hn s irr cen
      intro i
      have signs (x y) : ∃ e, a (i,x)*a (i,y) = signed e (a (i,y)*a (i,x)) := by
        rcases sign_commutation s.inv irr cen (i,x) (i,y) with h|h
        · exact ⟨false,h.2⟩
        · exact ⟨true,h.2⟩
      rcases seed_alternative n hn (fun x => a (i,x)) (s.zero i) (fun x => s.inv (i,x))
          signs (s.rows i) with quiet|rich
      · have b := bit_of_sign hn (s.inv (i,16)) (s.inv (i,4)) (p := true) (s.anti i)
        have z := bit_of_sign hn (s.inv (i,16)) (s.inv (i,4)) (p := false)
          (quiet 16 (by decide +kernel) 4)
        exact False.elim (Bool.false_ne_true (z.symm.trans b))
      · have lift {X : Op n} (h : Word (fun x : Address 1 => a (i,x 0)) (· = 0) X) :
            W a (· = i) X := by
          induction h with
          | digit j hj u =>
            subst j
            simpa only [pureAt,ite_true] using (W.digit (a := a) (i := (· = i)) i rfl u)
          | join _ _ _ x y => exact .join x y _
        obtain ⟨u,v,hu,hv,t⟩ := rich
        exact ⟨u,v,fun x => lift (hu x),fun x => lift (hv x),t⟩
    unfold ObeliskV6.Analysis.DetectorTransfer.Irreducible at irr
    push Not at irr
    obtain ⟨S,stable,nz,nt⟩ := irr
    have hs : 0 < Module.finrank ℂ S := Nat.pos_of_ne_zero (mt Submodule.finrank_eq_zero.mp nz)
    have lt : Module.finrank ℂ S < n := by
      have le := Submodule.finrank_le S
      have ne := mt (Submodule.eq_top_of_finrank_eq (S := S)) nt
      simpa only [Module.finrank_pi,Fintype.card_fin] using lt_of_le_of_ne le ne
    obtain ⟨U,hu,hr⟩ := columns S
    obtain ⟨b,hb⟩ := restrict stable hu hr
    exact le_trans (ih _ lt hs (s.compress U hu hb) (central_block U hu hb cen)) lt.le

#print axioms Core.compress
#print axioms W.cross
#print axioms word_sign
#print axioms generalize_word
#print axioms active
#print axioms lower
end
end Poly
