import Obelisk
import Barrier

namespace PortGap.Rail
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous
noncomputable section
variable {P : Type} {H : Op P} {a : P}
variable (r : Rail H a) (h : Axiom H) (m : Room P)
include h m

theorem direct (p : Act H) (xp : OrderFree (r.ray 0) p)
    {i j n : ℕ} (pi : 0 < i) (pn : 0 < n)
    (e : p.val (r.u (i*n)) = (r.u j)) :
    p.val (r.u i) = (r.u (j*n)) := by
  let l := r.w h (i*n) (Nat.mul_pos pi pn)
  let x := r.ray 0
  have lx : OrderFree x l := r.pin h m _
  let g := p.val ∘ l.val
  have ax (q : Act H) (d : OrderFree x q) : q.val a = r.u 0 :=
    (switch h m q (r.out 0)).mp ((PortChoice.reverse _ _).mp d)
  have bx (q : Act H) (d : OrderFree x q) : q.val (r.u 0) = a :=
    (congrArg q.val (ax q d).symm).trans (twice h _ _)
  have ga : g a = a := by
    simp only [g,Function.comp_apply,ax l lx,bx p xp]
  have gz : g (r.u 0) = r.u 0 := by
    simp only [g,Function.comp_apply,bx l lx,ax p xp]
  have cv (q : Act H) (u v w : P) :
      q.val (s H u v w) = s H (q.val u) (q.val v) (q.val w) := by
    obtain ⟨i',j',_,eq⟩ := q.property
    rw [eq,((axiom_iff H).mp h).carry]
  have cf (u v w) : g (s H u v w) = s H (g u) (g v) (g w) := by
    simp only [g,Function.comp_apply,cv]
  have eq : g (r.u (i*n)) = r.u j := by
    have fix : l.val (r.u (i*n)) = r.u (i*n) := (fixed h m _ _).mpr (.inl rfl)
    simp only [g,Function.comp_apply,fix,e]
  have t := r.times ga gz cf eq n
  have d : l.val (r.u (i*n*n)) = r.u i := by
    have b := r.mul 0 (i*n*n) i (i*n) (Nat.mul_pos (Nat.mul_pos pi pn) pn) pi
      (Nat.mul_pos pi pn) (by ac_rfl)
    simp only [zero_add] at b
    exact b
  change (p.val (l.val (r.u (i*n*n)))) = _ at t
  rw [d] at t
  exact t

theorem positive (p : Act H) (xp : OrderFree (r.ray 0) p)
    {i j n b : ℕ} (pi : 0 < i) (pj : 0 < j) (pn : 0 < n) (pb : 0 < b)
    (e : p.val (r.u (i*n)) = r.u (j*b)) :
    p.val (r.u (i*b)) = r.u (j*n) := by
  have t := r.direct h m p xp pi pn e
  have u := twice h p (r.u i)
  rw [t,show j*b*n=j*n*b by ac_rfl] at u
  have q := r.direct h m p xp (Nat.mul_pos pj pn) pb u
  exact (congrArg p.val q.symm).trans (twice h p _)

theorem conflict (p : Act H) (xp : OrderFree (r.ray 0) p)
    {k v : ℕ} (pk : 0 < k) (z : Act H) (w : OrderFree (r.ray 0) z) (f : z.val (r.u k) = r.u v)
    (even : k/2+k/2 = k)
    (e : p.val (r.u k) = (r.ray 0).val (r.u (k+v))) : False := by
  let L := (axiom_iff H).mp h
  let x := r.ray 0
  have bk := r.inj.ne (show 0 ≠ k by omega)
  have bx : x.val (r.u 0) = r.u 0 := (fixed h m _ _).mpr (.inr rfl)
  have ax : x.val a = a := (fixed h m _ _).mpr (.inl rfl)
  have ev := response h m (r.out 0) w (x.val (r.u k))
  have wx : z.val (x.val (r.u k)) = x.val (r.u v) :=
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

theorem high (c t i j n b : ℕ) (pt : 0 < t)
    (pi : 0 < i) (pj : 0 < j) (pn : 0 < n) (pb : 0 < b)
    (ec : c/2+c/2=c) (plus : c+t=i*n) (minus : c+j*b=t) :
    profile OrderFree (r.ray 0) (r.ray c) (r.w h t pt) →
    ∃ z, OrderFree (r.ray 0) z ∧ z.val (r.u (i*b)) = (r.ray 0).val (r.u (j*n)) := by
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
  exact ⟨q,xq,r.rescale h m q xq pi pj pn pb q'⟩

theorem low (c t i j n b : ℕ) (pt : 0 < t)
    (pi : 0 < i) (pj : 0 < j) (pn : 0 < n) (pb : 0 < b)
    (ec : c/2+c/2=c) (plus : c+t=i*n) (minus : t+j*b=c) :
    profile OrderFree (r.ray 0) (r.ray c) (r.w h t pt) →
    ∃ z, OrderFree (r.ray 0) z ∧ z.val (r.u (i*b)) = r.u (j*n) := by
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
  have q' : q.val (r.u (i*n)) = r.u (j*b) := by
    change f.val (p.val (f.val _)) = _
    have q1 : f.val (r.u (c+t)) = x.val (r.u t) := by
      have u := r.cross h m (c/2) t
      rwa [ec] at u
    rw [← plus,q1,p']
    by_cases small : t ≤ c/2
    · exact r.forward small (by omega)
    have g : f.val (r.u (j*b)) = r.u t := r.forward (by omega) (by omega)
    exact (congrArg f.val g.symm).trans (twice h f _)
  exact ⟨q,xq,r.positive h m q xq pi pj pn pb q'⟩


theorem transfer (p : Act H) (xp : OrderFree (r.ray 0) p)
    {i j k u v : ℕ} (pi : 0 < i) (pj : 0 < j) (pk : 0 < k)
    (pu : 0 < u) (pv : 0 < v) (si : u*i=k*k) (sj : v*j=k*k)
    (e : p.val (r.u i) = r.u j) :
    ∃ z, OrderFree (r.ray 0) z ∧ z.val (r.u u) = r.u v := by
  let f := r.w h k pk
  have fx : turn h f (r.ray 0) = r.ray 0 :=
    (turn_fixed h _ _).mpr (.inr ((PortChoice.reverse _ _).mp (r.pin h m pk)))
  have edge := (permute_iso (acts h f) _ _).mpr xp
  change OrderFree (turn h f (r.ray 0)) (turn h f p) at edge
  rw [fx] at edge
  have a1 : f.val (r.u u) = r.u i := by
    have g := r.mul 0 u i k pu pi pk ((Nat.mul_comm i u).trans si)
    simp only [zero_add] at g
    exact g
  have a2 : f.val (r.u j) = r.u v := by
    have g := r.mul 0 j v k pj pv pk sj
    simp only [zero_add] at g
    exact g
  refine ⟨_,edge,?_⟩
  change f.val (p.val (f.val _)) = _
  rw [a1,e,a2]
end
end PortGap.Rail
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PortGap.Rail.direct
#print axioms PortGap.Rail.positive
#print axioms PortGap.Rail.conflict
#print axioms PortGap.Rail.high
#print axioms PortGap.Rail.low
#print axioms PortGap.Rail.transfer
