import Obelisk
import Trial
namespace AnonymousScale
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical PortGap Anonymous
noncomputable section
variable {P : Type} {H : Op P} {a b d : P} {x w v z : Act H}

def factor (h : Axiom H) (x w v : Act H) (p q : ℕ) :=
  OrderFree x w ∧ OrderFree x v ∧ counting one (turn h) x w v p q

variable (h : Axiom H) (m : Room P)
include h m

theorem at_most (f : factor h x w v 1 3) (g : factor h x w z 1 3) :
    z = v ∨ z = turn h w v := by
  obtain ⟨a,r,ex,ew⟩ := generated h m f.1 (show 0 < 1*3 by decide)
  subst x w
  have u := (two_sides h m r (by decide : 0 < 1) (by decide : 0 < 3) f.2.1).mp f.2.2
  have t := (two_sides h m r (by decide : 0 < 1) (by decide : 0 < 3) g.2.1).mp g.2.2
  have sw := r.swap h m (1*1) (3*3) (1*3) (by decide) (by decide) (by decide) rfl
  rcases u with rfl|rfl <;> rcases t with rfl|rfl
  · exact .inl rfl
  · exact .inr sw.symm
  · exact .inr (by rw [← sw,turn_twice h _ _])
  · exact .inl rfl

theorem directionless (f : factor h x w v 1 3) : v ≠ w := by
  obtain ⟨a,r,ex,ew⟩ := generated h m f.1 (show 0 < 1*3 by decide)
  subst x w
  intro e
  subst v
  have u := (two_sides h m r (by decide : 0 < 1) (by decide : 0 < 3) f.2.1).mp f.2.2
  have eval (i : ℕ) (pi : 0 < i) : (r.w h i pi).val (r.u 1) = r.u (i*i) := by
    have k := r.mul 0 1 (i*i) i (by decide) (by positivity) pi (by rw [Nat.mul_one])
    simp only [Nat.zero_add] at k; exact k
  have E {i j : ℕ} {pi : 0 < i} {pj : 0 < j} (t : r.w h i pi = r.w h j pj) : i*i = j*j := by
    apply r.inj
    rw [← eval i pi,← eval j pj,t]
  rcases u with d|d
  · exact (by decide : 1*3*(1*3) ≠ 1*1*(1*1)) (E d)
  exact (by decide : 1*3*(1*3) ≠ 3*3*(3*3)) (E d)

theorem pole_trial (r : Rail H a) :
    factor h (r.w h 2 (by decide)) (r.ray 0)
      (pair H (r.inj.ne (show 1 ≠ 4 by decide))) 1 3 := by
  let X := r.ray 0
  let A := r.w h 2 (by decide)
  let B := pair H (r.inj.ne (show 1 ≠ 4 by decide))
  let l := X.val (r.u 2)
  have L := (axiom_iff H).mp h
  have xl : X.val l = r.u 2 := twice h X _
  have la : l ≠ a := by
    intro e
    have xa : X.val a = a := (fixed h m _ _).mpr (.inl rfl)
    rw [e,xa] at xl
    exact r.out 2 xl
  have lj (j : ℕ) (pj : 0 < j) : l ≠ r.u j := by
    intro e
    have tr : s H a (r.u j) l = r.u (j+j+2) := by
      have eq := r.cross h m j 2
      exact (congrArg (s H a (r.u j)) eq.symm).trans (L.twice _ _ _)
    rw [e,L.fixed m _ _ (r.out j) _ |>.mpr (.inr rfl)] at tr
    have := r.inj tr
    omega
  have l0 : l ≠ r.u 0 := by
    intro e
    have x0 : X.val (r.u 0) = r.u 0 := (fixed h m _ _).mpr (.inr rfl)
    rw [e,x0] at xl
    exact (by decide : 0 ≠ 2) (r.inj xl)
  let Y := pair H la
  let Z := pair H (lj 4 (by decide))
  let D := pair H (lj 10 (by decide))
  have A' : A = pair H (lj 2 (by decide)) := reverse_pair h m (r.ne h 2 (by decide))
  have ax : OrderFree A X := (PortChoice.reverse _ _).mp (r.pin h m (show 0 < 2 by decide))
  have ab : OrderFree A B := by
    apply (switch h m A _).mpr
    have k := r.mul 0 1 4 2 (by decide) (by decide) (by decide) rfl
    simp only [Nat.zero_add] at k; exact k
  have step : Z.val (r.u 2) = r.u 10 := by
    have e := r.mul 1 1 9 3 (by decide) (by decide) (by decide) rfl
    have f : s H a (r.u 1) (r.u 4) = l := r.cross h m 1 2
    change s H (r.u 4) (s H a (r.u 1) (r.u 4)) (r.u 2) = r.u 10 at e
    rw [f,L.sym (r.u 4)] at e
    exact e
  have last : D.val (r.u 4) = a := by
    have e : s H a (r.u 4) (r.u 10) = l := r.cross h m 4 2
    have t : s H l (r.u 10) a = r.u 4 :=
      (L.exchange m).reciprocal (r.out 4) (lj 10 (by decide))
        ((congrArg (s H a (r.u 4)) e.symm).trans (L.twice _ _ _))
    exact (congrArg D.val t.symm).trans (twice h D a)
  have zd : turn h Z A = D := by
    rw [A',turn_pair]
    apply Subtype.ext
    change s H (Z.val l) (Z.val (r.u 2)) = s H l (r.u 10)
    rw [step,show Z.val l = l from (fixed h m _ _).mpr (.inl rfl)]
  have dy : turn h D Z = Y := by
    unfold Z
    rw [turn_pair]
    apply Subtype.ext
    change s H (D.val l) (D.val (r.u 4)) = s H l a
    rw [last,show D.val l = l from (fixed h m _ _).mpr (.inl rfl)]
  have ay : one A Y := by rw [A']; exact corner h m _ _ (r.out 2).symm
  have az : one A Z := by rw [A']; exact corner h m _ _ (r.inj.ne (by decide))
  have xy : one X Y := by
    have e : Y = pair H la.symm := reverse_pair h m la
    rw [e]
    exact corner h m _ _ l0.symm
  have bz : one B Z := by
    have b' : B = pair H (r.inj.ne (show 4 ≠ 1 by decide)) := reverse_pair h m _
    have z' : Z = pair H (lj 4 (by decide)).symm := reverse_pair h m _
    rw [b',z']
    exact corner h m _ _ (lj 1 (by decide)).symm
  refine ⟨ax,ab,Y,Z,ay,xy,az,bz,?_⟩
  change Y = turn h (turn h Z A) Z
  rw [zd,dy]

theorem triples_four (ab : a ≠ b) (ad : a ≠ d) (bd : b ≠ d)
    (e : d ≠ four H a b d) :
    ∃ t, factor h t (pair H ab) (pair H e) 1 3 := by
  obtain ⟨U,inj,e0,ed,out,st,mul⟩ := grid h ab ad bd 1 (by decide)
  let r : Rail H a := ⟨U,inj,out,st,mul⟩
  have n : four H a b d = U 4 := by
    rw [four,← ed,← e0]
    have e1 : s H a (U 1) (U 0) = U 2 := st 0 1
    have e2 : s H a (U 2) (U 0) = U 4 := st 0 2
    rw [e1,e2]
  have x0 : pair H ab = r.ray 0 := Subtype.ext (congrArg (s H a) e0.symm)
  have y0 : pair H e = pair H (inj.ne (show 1 ≠ 4 by decide)) := by
    apply Subtype.ext
    change s H d (four H a b d) = s H (U 1) (U 4)
    rw [n,ed]
  rw [x0,y0]
  exact ⟨_,pole_trial h m r⟩
end
end AnonymousScale
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms AnonymousScale.at_most
#print axioms AnonymousScale.directionless
#print axioms AnonymousScale.pole_trial
#print axioms AnonymousScale.triples_four
