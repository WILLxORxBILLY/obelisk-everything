import Obelisk
import Opposite

namespace PortGap.Rail
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous
noncomputable section
variable {P : Type} {H : Op P} {a : P}
variable (r : Rail H a) (h : Axiom H) (m : Room P)
include h m

theorem rescale (p : Act H) (xp : OrderFree (r.ray 0) p)
    {i j n b : ℕ} (pi : 0 < i) (pj : 0 < j) (pn : 0 < n) (pb : 0 < b)
    (e : p.val (r.u (i*n)) = (r.ray 0).val (r.u (j*b))) :
    p.val (r.u (i*b)) = (r.ray 0).val (r.u (j*n)) := by
  have q := r.inverse_swap h p xp (r.transport h m p xp pi pn e)
  rw [show j*b*n=j*n*b by ac_rfl] at q
  exact r.inverse_swap h p xp (r.transport h m p xp (Nat.mul_pos pj pn) pb q)

theorem overflow (p : Act H) (xp : OrderFree (r.ray 0) p)
    {k v s' : ℕ} (pk : 0 < k) (pv : 0 < v) (ps : 0 < s') (sq : v*k = s'*s')
    (even : k/2+k/2 = k)
    (e : p.val (r.u k) = (r.ray 0).val (r.u (k+v))) : False := by
  let L := (axiom_iff H).mp h
  let x := r.ray 0
  have bk := r.inj.ne (show 0 ≠ k by omega)
  have bx : x.val (r.u 0) = r.u 0 := (fixed h m _ _).mpr (.inr rfl)
  have ax : x.val a = a := (fixed h m _ _).mpr (.inl rfl)
  have f := r.mul 0 k v s' pk pv ps sq
  simp only [zero_add] at f
  have w := r.pin h m ps
  have ev := response h m (r.out 0) w (x.val (r.u k))
  have wx : (r.w h s' ps).val (x.val (r.u k)) = x.val (r.u v) :=
    (w.2 _).symm.trans (congrArg x.val f)
  rw [wx] at ev
  have ep := response h m (r.out 0) xp (x.val (r.u k))
  have px : p.val (x.val (r.u k)) = r.u (k+v) :=
    (xp.2 _).symm.trans ((congrArg x.val e).trans (twice h x _))
  rw [px] at ep
  have inv := Function.LeftInverse.injective (show Function.LeftInverse x.val x.val from twice h x)
  have mid : s H (r.u 0) (r.u k) a = r.u (k/2) :=
    (L.exchange m).reciprocal (r.out _) bk (r.forward (Nat.zero_le _) (by omega))
  apply L.gap m _ _ _ (r.out 0) (fun d => (r.out k) (inv (ax.trans d)))
    (fun d => bk (inv (bx.trans d))) _ _ ev ep
  change s H a (s H (r.u 0) (x.val (x.val (r.u k))) a) (x.val (r.u v)) = _
  have cc := r.cross h m (k/2) v
  rw [even] at cc
  rw [twice h,mid,← cc,L.twice]

theorem exclusion (c t i j n b v s' : ℕ) (pt : 0 < t)
    (pi : 0 < i) (pj : 0 < j) (pn : 0 < n) (pb : 0 < b)
    (pv : 0 < v) (ps : 0 < s') (ec : c/2+c/2=c)
    (plus : c+t=i*n) (minus : c+j*b=t) (prod : i*b+v=j*n)
    (sq : v*(i*b)=s'*s') (even : i*b/2+i*b/2=i*b) :
    ¬ profile OrderFree (r.ray 0) (r.ray c) (r.w h t pt) := by
  rintro ⟨_,p,wp,yp⟩
  let f := r.ray (c/2)
  let x := r.ray 0
  let q := turn h f p
  have F : f.val (r.u 0) = r.u c := r.forward (Nat.zero_le _) (by omega)
  have fa : f.val a = a := (fixed h m _ _).mpr (.inl rfl)
  have pa := (switch h m p (r.out c)).mp ((PortChoice.reverse _ _).mp yp)
  have qa : q.val a = r.u 0 := by
    change f.val (p.val (f.val a)) = _
    rw [fa,pa]
    exact (congrArg f.val F.symm).trans (twice h _ _)
  have xq : OrderFree x q := (PortChoice.reverse _ _).mpr ((switch h m _ (r.out 0)).mpr qa)
  have pp := (switch h m p (r.ne h t pt)).mp ((PortChoice.reverse _ _).mp wp)
  have p' : p.val (x.val (r.u t)) = r.u t :=
    (congrArg p.val pp.symm).trans (twice h p _)
  have q' : q.val (r.u (i*n)) = x.val (r.u (j*b)) := by
    change f.val (p.val (f.val _)) = _
    have q1 : f.val (r.u (c+t)) = x.val (r.u t) := by
      have u := r.cross h m (c/2) t
      rwa [ec] at u
    rw [← plus,q1,p']
    have u := r.cross h m (c/2) (j*b)
    rwa [ec,minus] at u
  have u := r.rescale h m q xq pi pj pn pb q'
  rw [← prod] at u
  exact r.overflow h m q xq (Nat.mul_pos pi pb) pv ps sq even u
end
end PortGap.Rail
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PortGap.Rail.rescale
#print axioms PortGap.Rail.overflow
#print axioms PortGap.Rail.exclusion
