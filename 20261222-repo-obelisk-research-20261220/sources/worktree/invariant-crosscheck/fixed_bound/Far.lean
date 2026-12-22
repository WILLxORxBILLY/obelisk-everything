import Obelisk
import Exclude
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
namespace PortGap.Rail
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous
noncomputable section
variable {P : Type} {H : Op P} {a : P}
variable (r : Rail H a) (h : Axiom H) (m : Room P)

def other (d : ℕ) (pd : 0 < d) := pair H (r.inj.ne (Nat.ne_of_lt pd))

theorem refine_at (k : ℕ) (pk : 0 < k) (h : Axiom H) :
    ∃ s : Rail H a, ∀ i, s.u (k*i) = r.u i := by
  obtain ⟨u,g,e0,ek,out,step,mul⟩ := grid h (r.out 0) (r.out 1)
    (r.inj.ne (show 0 ≠ 1 by decide)) k pk
  let s' : Rail H a := ⟨u,g,out,step,mul⟩
  refine ⟨s',?_⟩
  intro i
  induction i using Nat.twoStepInduction with
  | zero => simpa only [Nat.mul_zero] using e0
  | one => simpa only [Nat.mul_one] using ek
  | more n hn hs =>
    have t : s H a (s'.u (k*(n+1))) (s'.u (k*n)) = s'.u (k*(n+2)) := by
      simp only [Nat.mul_succ]
      exact s'.step _ _
    rw [← t,hn,hs]
    exact r.step n 1

include h m
theorem away (d t c : ℕ) (pd : 0 < d) (pt : 0 < t) (pc : 0 < c)
    (eq : c*d=t*t) (p : profile OrderFree (r.ray 0) (r.other d pd) (r.w h t pt)) :
    profile OrderFree (r.ray 0) (r.ray c) (r.w h t pt) := by
  obtain ⟨xw,z,wz,yz⟩ := p
  have zd : z.val (r.u 0) = r.u d := (switch h m z (r.inj.ne (Nat.ne_of_lt pd))).mp
    ((PortChoice.reverse _ _).mp yz)
  have wa := (switch h m (r.w h t pt) (r.out 0)).mp ((PortChoice.reverse _ _).mp xw)
  have wd : (r.w h t pt).val (r.u d) = r.u c := by
    have e := r.mul 0 d c t pd pc pt eq
    simp only [zero_add] at e
    exact e
  have z0 : z.val a = r.u c := by
    have e := wz.2 a
    rw [wa] at e
    have u := congrArg (r.w h t pt).val e
    rwa [twice h,zd,wd] at u
  exact ⟨xw,z,wz,(PortChoice.reverse _ _).mpr ((switch h m z (r.out c)).mpr z0)⟩

theorem either_yes (c t i j : ℕ) (pt : 0 < t) (hi : 0 < i) (hj : 0 < j)
    (ne : i ≠ j) (sum : i+j=c+c) (sq : j*i=t*t) :
    profile OrderFree (r.ray 0) (r.ray c) (r.w h t pt) := by
  rcases Nat.lt_or_gt_of_ne ne with e|e
  · exact r.yes h m c t i j pt hi (by omega) (by omega) sq
  exact r.yes h m c t j i pt hj (by omega) (by omega) ((Nat.mul_comm i j).trans sq)

set_option maxHeartbeats 1200000 in
theorem separate (p q f g L J : ℕ)
    (pp : 0 < p) (pq : 0 < q) (pf : 0 < f) (pg : 0 < g)
    (pl : 0 < L) (pj : 0 < J) (ne : f*p ≠ g*q)
    (idn : let C := (f*p)^2 + (g*q)^2
           let U := 2*f*g*q^2
           C*C=U*U+L*L+J*J) :
    profile OrderFree (r.ray 0) (r.ray q) ≠
      profile OrderFree (r.ray 0) (r.other p pp) := by
  intro eq
  let S := f*p
  let T := g*q
  let C := S^2 + T^2
  let U := 2*f*g*q^2
  let D := 2*p*U
  let K := 2*J*C^2
  let t := D*J*C
  let c := D*J*U
  have ps : 0 < S := by unfold S; positivity
  have pt' : 0 < T := by unfold T; positivity
  have pc' : 0 < C := by unfold C; positivity
  have pu : 0 < U := by unfold U; positivity
  have pD : 0 < D := by unfold D; positivity
  have pk : 0 < K := by unfold K; positivity
  have pt : 0 < t := by unfold t; positivity
  have pc : 0 < c := by unfold c; positivity
  have sn : S*S ≠ T*T := by
    intro e
    rcases Nat.lt_or_gt_of_ne (show S ≠ T from ne) with a|a
    · exact (Nat.mul_lt_mul_of_lt_of_lt a a).ne e
    exact (Nat.mul_lt_mul_of_lt_of_lt a a).ne e.symm
  have big : C > U := by
    have z : C*C=U*U+L*L+J*J := idn
    have w : 0 < L*L := by positivity
    by_contra! bad
    have p' := Nat.mul_le_mul bad bad
    omega
  obtain ⟨v,u⟩ := r.refine_at K pk h
  have e0 : v.u 0 = r.u 0 := by simpa using u 0
  have ev : v.ray 0 = r.ray 0 := Subtype.ext (congrArg (s H a) e0)
  have eY : v.ray (K*q) = r.ray q := Subtype.ext (congrArg (s H a) (u q))
  have eZ : v.other (K*p) (Nat.mul_pos pk pp) = r.other p pp :=
    Subtype.ext (congrArg₂ (s H) e0 (u p))
  have yes' : profile OrderFree (v.ray 0) (v.ray (K*q)) (v.w h t pt) := by
    let A := 2*J*C*q
    have pa : 0 < A := by unfold A; positivity
    apply v.either_yes h m (K*q) t (2*A*(S*S)) (2*A*(T*T)) pt
      (by positivity) (by positivity) (fun e => sn (Nat.eq_of_mul_eq_mul_left (by positivity : 0 < 2*A) e))
    · unfold A K C
      ring
    · unfold t A D C S T U
      ring
  rw [ev,eY,eq,←ev,←eZ] at yes'
  have bad := v.away h m _ _ c (Nat.mul_pos pk pp) pt pc
    (by unfold c K t D; ring) yes'
  let i := D*J
  let j := D*(C-U)
  let n := U+C
  let b := J
  let y := D*(L*L)
  let z := D*L*J
  have ds := Nat.sub_pos_of_lt big
  apply v.exclusion h m c t i j n b y z pt (by unfold i; positivity)
    (by unfold j; positivity) (by unfold n; positivity) pj
    (by unfold y; positivity) (by unfold z; positivity) _ _ _ _ _ _ bad
  · have e : c = 2*(p*U*J*U) := by unfold c D; ring
    omega
  · unfold c t i n; ring
  · have e : C = U+(C-U) := (Nat.add_sub_of_le big.le).symm
    unfold c j b t
    calc
      _ = D*J*(U+(C-U)) := by ring
      _ = D*J*C := by rw [← e]
  · have e : (C-U)*(U+C)=J*J+L*L := by
      apply Nat.add_left_cancel (n := U*U)
      calc
        _ = (U+(C-U))*(U+(C-U)) := by
          conv_lhs => rhs; rhs; rhs; rw [← Nat.add_sub_of_le big.le]
          ring
        _ = C*C := by rw [Nat.add_sub_of_le big.le]
        _ = _ := by rw [show C*C=U*U+L*L+J*J from idn]; ring
    unfold i b y j n
    rw [Nat.mul_assoc D (C-U),e]
    ring
  · unfold y i b z; ring
  · have e : i*b = 2*(p*U*J*J) := by unfold i b D; ring
    omega

theorem opposite (p q : ℕ) (pp : 0 < p) (pq : 0 < q) :
    profile OrderFree (r.ray 0) (r.ray q) ≠
      profile OrderFree (r.ray 0) (r.other p pp) := by
  by_cases e : 12*p = 25*q
  · exact r.separate h m p q 60 169 (3600*p^2+20111*q^2) (7800*p*q)
      pp pq (by decide) (by decide) (by positivity) (by positivity) (by omega) (by dsimp; ring)
  exact r.separate h m p q 12 25 (144*p^2+175*q^2) (360*p*q)
    pp pq (by decide) (by decide) (by positivity) (by positivity) e (by dsimp; ring)
end
end PortGap.Rail
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PortGap.Rail.refine_at
#print axioms PortGap.Rail.away
#print axioms PortGap.Rail.either_yes
#print axioms PortGap.Rail.separate
#print axioms PortGap.Rail.opposite
