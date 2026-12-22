import Obelisk
import Far
namespace PortGap
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous
noncomputable section
variable {P : Type} {H : Op P} {a : P} {x y z : Act H}

theorem covariance {V : Type} {G : Blind.Graph V} {f : Equiv.Perm V} (aut : Aut G f)
    {x y z : V} (fx : f x = x) (e : profile G x y = profile G x z) :
    profile G x (f y) = profile G x (f z) := by
  have k (v w : V) : profile G x (f v) (f w) ↔ profile G x v w := by
    have edge := aut x w
    rw [fx] at edge
    apply and_congr edge
    constructor
    · rintro ⟨p,l,r⟩
      obtain ⟨q,rfl⟩ := f.surjective p
      exact ⟨q,(aut _ _).mp l,(aut _ _).mp r⟩
    rintro ⟨p,l,r⟩
    exact ⟨f p,(aut _ _).mpr l,(aut _ _).mpr r⟩
  funext w
  obtain ⟨i,rfl⟩ := f.surjective w
  rw [propext (k y i),propext (k z i),e]

theorem reflected (h : Axiom H) (x y : Act H) :
    profile OrderFree x (turn h x y) = profile OrderFree x y :=
  preserved (x := x) (u := turn h x)
    ⟨permute_iso (acts h x),turn_twice h x,fun _ => turn_fixed h _ _⟩ y

namespace Rail
variable (r : Rail H a) (h : Axiom H) (m : Room P)
include h m

theorem opposite_any (p q : ℕ) (pp : 0 < p) (pq : 0 < q) (z : Act H)
    (hz : z.val (r.u 0) = r.u 0)
    (d : z.val (r.u p) = r.u p ∨
      z.val ((r.ray 0).val (r.u p)) = (r.ray 0).val (r.u p)) :
    profile OrderFree (r.ray 0) (r.ray q) ≠ profile OrderFree (r.ray 0) z := by
  apply ne_of_ne_of_eq (r.opposite h m p q pp pq)
  let x := r.ray 0
  have df := r.inj.ne (Nat.ne_of_lt pp)
  rcases d with d|d
  · exact congrArg (profile OrderFree x) ((fixes_both h m z df).mp ⟨hz,d⟩).symm
  have h0 : x.val (r.u 0) = r.u 0 := (fixed h m _ _).mpr (.inr rfl)
  have g : (turn h x z).val (r.u 0) = r.u 0 := by
    change x.val (z.val (x.val _)) = _
    rw [h0,hz,h0]
  have j : (turn h x z).val (r.u p) = r.u p := by
    change x.val (z.val (x.val _)) = _
    rw [d,twice h]
  exact (congrArg (profile OrderFree x) ((fixes_both h m _ df).mp ⟨g,j⟩).symm).trans
    (reflected h x z)

theorem barrier (p q : ℕ) (pp : 0 < p) (pq : 0 < q) (w z : Act H)
    (e : profile OrderFree (r.ray 0) (r.ray q) = profile OrderFree (r.ray 0) z)
    (pin : OrderFree (r.ray 0) w)
    (d : w.val (r.u q) = r.u p ∨ w.val (r.u q) = (r.ray 0).val (r.u p)) :
    profile OrderFree (r.ray 0) (turn h w z) ≠ profile OrderFree (r.ray 0) z := by
  let x := r.ray 0
  let y := r.ray q
  let f := turn h w
  have fx : f x = x := (turn_fixed h _ _).mpr (.inr ((PortChoice.reverse _ _).mp pin))
  have wa := (switch h m w (r.out 0)).mp ((PortChoice.reverse _ _).mp pin)
  have a0 : (f y).val (w.val a) = w.val a :=
    image_fix h w y ((fixed h m _ _).mpr (.inl rfl))
  rw [wa] at a0
  have b : (f y).val (w.val (r.u q)) = w.val (r.u q) :=
    image_fix h w y ((fixed h m _ _).mpr (.inr rfl))
  have no := r.opposite_any h m p q pp pq (f y) a0 (by
    rcases d with d|d
    · exact .inl (by rwa [d] at b)
    exact .inr (by rwa [d] at b))
  intro keep
  exact no (e.trans (keep.symm.trans (covariance (f := f) (permute_iso (acts h w)) fx e).symm))

theorem cells (t : ℕ) (pt : 0 < t) (z : Act H)
    (e : profile OrderFree (r.ray 0) (r.ray 1) = profile OrderFree (r.ray 0) z) :
    ¬ cell OrderFree (r.w h t pt) z ∧
      turn h (r.w h t pt) z ≠ turn h (r.ray 0) z := by
  have f := r.mul 0 1 (t*t) t (by decide) (Nat.mul_pos pt pt) pt (Nat.mul_one _)
  simp only [zero_add] at f
  have k := r.barrier h m _ 1 (Nat.mul_pos pt pt) (by decide) (r.w h t pt) z e
    (r.pin h m pt) (.inl f)
  refine ⟨fun b => k (congrArg _ ((turn_fixed h _ _).mpr b)),fun b => k ?_⟩
  rw [b,reflected h]
end Rail
end
end PortGap
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PortGap.covariance
#print axioms PortGap.reflected
#print axioms PortGap.Rail.opposite_any
#print axioms PortGap.Rail.barrier
#print axioms PortGap.Rail.cells
