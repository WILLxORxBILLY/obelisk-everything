import Obelisk
import Ratio
namespace Ratio
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous PortGap
noncomputable section
variable {P : Type} {H : Op P} {a : P} (r : Rail H a) (h : Axiom H) (m : Room P)
include h m

theorem echo {v : Act H} (xv : OrderFree (r.ray 0) v) {i j : ℕ}
    (pi : 0 < i) (pj : 0 < j) :
    turn h v (r.w h (i*i) (by positivity)) = r.w h (j*j) (by positivity) ↔
      v = r.w h (i*j) (by positivity) := by
  constructor
  · intro eq
    have f := image_fix h v (r.w h (i*i) (by positivity))
      ((fixed h m (r.ne h (i*i) (by positivity)) _).mpr (.inl rfl))
    rw [eq] at f
    rcases (fixed h m (r.ne h (j*j) (by positivity)) _).mp f with e|e
    · have z := r.positive h m v xv pi pj pi pj e
      rw [Nat.mul_comm j i] at z
      exact at_pin h m xv z _
    · have z := r.rescale h m v xv pi pj pi pj e
      rw [Nat.mul_comm j i] at z
      exact (no_edge h m xv (r.pin h m (Nat.mul_pos pi pj))
        ((switch h m v (r.ne h _ (by positivity))).mpr z)).elim
  rintro rfl
  exact r.swap h m (i*i) (j*j) (i*j) (by positivity) (by positivity) (by positivity) (by ac_rfl)

omit h m in
theorem ray_eq (l : Rail H a) {i j : ℕ} (e : l.u i = r.u j) :
    l.ray i = r.ray j := by
  apply Subtype.ext
  change s H a (l.u i) = s H a (r.u j)
  rw [e]

omit m in
theorem w_eq (l : Rail H a) {i j : ℕ} (pi : 0 < i) (pj : 0 < j)
    (e0 : l.u 0 = r.u 0) (e : l.u i = r.u j) :
    l.w h i pi = r.w h j pj := by
  apply Subtype.ext
  change s H (l.u i) (s H a (l.u 0) (l.u i)) = s H (r.u j) (s H a (r.u 0) (r.u j))
  rw [e0,e]

theorem squared_scale {v : Act H} (xv : OrderFree (r.ray 0) v)
    {q p t u : ℕ} (pq : 0 < q) (pp : 0 < p) (pt : 0 < t) (pu : 0 < u)
    (ratio : u*q*q = t*p*p) :
    onTests h (r.w h q pq) v (r.w h t pt) = r.w h u pu ↔
      v = r.w h p pp := by
  let k := t*q*q
  have pk : 0 < k := by unfold k; positivity
  obtain ⟨l,hl⟩ := r.refine_at k pk h
  have e0 : l.u 0 = r.u 0 := by simpa only [Nat.mul_zero] using hl 0
  have vl : OrderFree (l.ray 0) v := by rw [ray_eq r l e0]; exact xv
  have E {i j : ℕ} (pi : 0 < i) (pj : 0 < j) (e : i = k*j) :
      l.w h i pi = r.w h j pj :=
    w_eq r h l pi pj e0 ((congrArg l.u e).trans (hl j))
  have e := echo l h m vl (Nat.mul_pos pq pq) (Nat.mul_pos pt pp)
  have U : t*p*(t*p)=k*u := by
    calc t*p*(t*p) = t*(t*p*p) := by ac_rfl
         _ = k*u := by rw [← ratio]; unfold k; ac_rfl
  rw [E (by positivity) pu U,E (i := q*q*(t*p)) (by positivity) pp (by unfold k; ac_rfl)] at e
  have y := l.swap h m (t*q*(t*q)) (q*q*(q*q)) (k*q)
    (by positivity) (by positivity) (by positivity) (by unfold k; ac_rfl)
  rw [E (i := k*q) (by positivity) pq rfl,E (i := t*q*(t*q)) (by positivity) pt (by unfold k; ac_rfl)] at y
  rw [onTests,y]
  exact e

theorem no_stationary {v : Act H} (xv : OrderFree (r.ray 0) v)
    {q t : ℕ} (pq : 0 < q) (pt : 0 < t) :
    onTests h (r.w h q pq) v (r.w h t pt) = r.w h t pt ↔ v = r.w h q pq :=
  squared_scale r h m xv pq pq pt pt rfl
end
end Ratio
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Ratio.echo
#print axioms Ratio.ray_eq
#print axioms Ratio.w_eq
#print axioms Ratio.squared_scale
#print axioms Ratio.no_stationary
