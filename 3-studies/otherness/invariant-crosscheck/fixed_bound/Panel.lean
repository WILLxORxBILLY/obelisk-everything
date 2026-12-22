import Obelisk
import CoreGap

namespace PortGap
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical Anonymous
noncomputable section
variable {P : Type} {H : Op P} {a b : P}
structure Rail (H : Op P) (a : P) where
  u : ℕ → P
  inj : Function.Injective u
  out : ∀ i, a ≠ u i
  step : ∀ i j, s H a (u (i+j)) (u i) = u (i+j+j)
  mul : ∀ o i j t : ℕ, 0 < i → 0 < j → 0 < t → j*i = t*t →
    s H (u (o+t)) (s H a (u o) (u (o+t))) (u (o+i)) = u (o+j)

namespace Rail
variable (r : Rail H a) (h : Axiom H) (m : Room P)

def ray (i : ℕ) := pair H (r.out i)

include h in
theorem ne (i : ℕ) (p : 0 < i) : r.u i ≠ s H a (r.u 0) (r.u i) :=
  Ne.symm (h.fourth a _ _ (r.out 0) (r.out i) (r.inj.ne (Nat.ne_of_lt p))).2.2.1

def w (i : ℕ) (p : 0 < i) := pair H (r.ne h i p)

include h m
theorem pin {i : ℕ} (p : 0 < i) : OrderFree (r.ray 0) (r.w h i p) :=
  (switch h m (r.ray 0) (r.ne h i p)).mpr rfl

theorem yes (c t i j : ℕ) (pt : 0 < t) (hi : 0 < i) (lt : i < c)
    (sum : c+(c-i) = j) (sq : j*i=t*t) :
    profile OrderFree (r.ray 0) (r.ray c) (r.w h t pt) := by
  have eq := r.mul 0 i j t hi (by omega) pt sq
  simp only [zero_add] at eq
  have d := r.inj.ne (show i ≠ j by omega)
  have hit := r.step i (c-i)
  rw [Nat.add_sub_of_le lt.le,sum] at hit
  exact ⟨r.pin h m pt,pair H d,(switch h m _ d).mpr eq,(switch h m _ d).mpr hit⟩

theorem blocked (c : ℕ) (p : 0 < c) :
    ¬ profile OrderFree (r.ray 0) (r.ray c) (r.w h c p) := by
  rintro ⟨_,z,wz,yz⟩
  have eq := (switch h m z (r.ne h c p)).mp ((PortChoice.reverse _ _).mp wz)
  have ea := (switch h m z (r.out c)).mp ((PortChoice.reverse _ _).mp yz)
  have t := twice h z a
  rw [ea,eq] at t
  have L := (axiom_iff H).mp h
  exact r.out c ((L.anchor m a _ (r.out 0)).symm.trans (
    (congrArg (s H a (r.u 0)) t.symm).trans (L.twice _ _ _)))

theorem no (c t k : ℕ) (pt : 0 < t) (pc : 0 < c) (pk : 0 < k)
    (lt : c < t) (bd : 2*t ≤ 3*c) (even : 2*((t-c)/2) = t-c)
    (sq : (c+c)*(t-c) = k*k) :
    ¬ profile OrderFree (r.ray 0) (r.ray c) (r.w h t pt) := by
  rintro ⟨_,z,wz,yz⟩
  have L := (axiom_iff H).mp h
  have eq := (switch h m z (r.ne h t pt)).mp ((PortChoice.reverse _ _).mp wz)
  have ans := response h m (r.out c) yz (r.u t)
  rw [eq] at ans
  have alt : (L.exchange m).imageOf a (r.u c) (r.u t) (r.u (c+(c+c))) := by
    have f := r.mul c (t-c) (c+c) k (by omega) (by omega) pk sq
    rw [Nat.add_sub_of_le lt.le] at f
    exact .inr ⟨r.u (c+k),(r.out _).symm,r.inj.ne (by omega),f⟩
  apply L.gap m _ _ _ (r.out c) (r.out t) (r.inj.ne lt.ne) _ _ ans alt
  let v := c-(t-c)
  let o := c-(t-c)/2
  have f := r.step v (t-c)
  rw [show v+(t-c) = c by unfold v; omega, Nat.add_sub_of_le lt.le] at f
  have g := r.step v ((t-c)/2)
  rw [show v+(t-c)/2 = o by unfold v o; omega, show o+(t-c)/2 = c by unfold o; omega] at g
  have g' : s H (r.u c) (r.u v) a = r.u o :=
    (L.exchange m).reciprocal (r.out o) (r.inj.ne (show c ≠ v by unfold v; omega))
      (by change s H a (r.u o) (r.u c) = _; rw [← g,L.twice])
  have h0 := r.step 0 o
  rw [zero_add] at h0
  have h1 := r.step (o+o-t) (t-o)
  rw [show o+o-t+(t-o)=o by unfold o; omega,show o+(t-o)=t by unfold o; omega] at h1
  have h2 := r.step (o+o-t) t
  rw [show o+o-t+t=o+o by unfold o; omega,show o+o+t=c+(c+c) by unfold o; omega] at h2
  change s H a (s H (r.u c) (s H a (r.u c) (r.u t)) a) (s H a (r.u 0) (r.u t)) = _
  have f' : s H a (r.u c) (r.u t) = r.u v := by rw [← f,L.twice]
  have h1' : s H a (r.u o) (r.u t) = r.u (o+o-t) := by rw [← h1,L.twice]
  rw [f',g',L.carry,L.anchor m _ _ (r.out o),h0,h1',h2]

theorem swap (i j k : ℕ) (pi : 0 < i) (pj : 0 < j) (pk : 0 < k) (sq : j*i=k*k) :
    turn h (r.w h k pk) (r.w h i pi) = r.w h j pj := by
  let u := r.w h k pk
  have e : u.val (r.u i) = r.u j := by
    have q := r.mul 0 i j k pi pj pk sq
    simp only [zero_add] at q
    exact q
  have f : u.val ((r.ray 0).val (r.u i)) = (r.ray 0).val (r.u j) :=
    ((r.pin h m pk).2 _).symm.trans (congrArg (r.ray 0).val e)
  apply (fixes_both h m _ (r.ne h j pj)).mp
  have left := image_fix h u (r.w h i pi) ((fixed h m (r.ne h i pi) _).mpr (.inl rfl))
  have right := image_fix h u (r.w h i pi) ((fixed h m (r.ne h i pi) _).mpr (.inr rfl))
  change (turn h u (r.w h i pi)).val (u.val ((r.ray 0).val (r.u i))) = u.val ((r.ray 0).val (r.u i)) at right
  rw [e] at left
  rw [f] at right
  exact ⟨left,right⟩
end Rail
end
end PortGap
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PortGap.Rail.ne
#print axioms PortGap.Rail.pin
#print axioms PortGap.Rail.yes
#print axioms PortGap.Rail.blocked
#print axioms PortGap.Rail.no
#print axioms PortGap.Rail.swap
