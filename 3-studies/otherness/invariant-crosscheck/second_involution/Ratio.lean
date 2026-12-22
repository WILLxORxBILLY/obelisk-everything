import Price
namespace Second
open Obelisk.One PortPairs PortChoice Blind Classical
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}

def four (H : Op P) (a b d : P) := s H a (s H a d b) b

def TrackFour (H : Op P) (a b : P) (g : Equiv.Perm (Act H)) :=
  ∀ d, a ≠ d → b ≠ d → ∀ h : d ≠ four H a b d, g (pair H h) = pair H h

theorem rigid_pair (h : Axiom H) (m : Room P) (w y : Act H) {l i : P}
    (il : i ≠ l) (al : w.val l = y.val l) (ai : w.val i = y.val i)
    (fix : y.val i = i) : w = y := by
  by_contra d
  have k := (shared h m w y).mpr ⟨⟨i,ai.trans fix,fix⟩,d⟩
  exact il ((of_decide_eq_true k).unique ai al)

theorem carry (h : Axiom H) (m : Room P) (g : Equiv.Perm (Act H))
    (aut : Aut OrderFree g) (w : Act H) {l r : P} (lr : l ≠ r)
    (fix : g (pair H lr) = pair H lr) (hit : w.val l = r) :
    (g w).val l = w.val l ∧ (g w).val r = w.val r := by
  have e := (aut _ _).mpr ((switch h m w lr).mpr hit)
  rw [fix] at e
  have t := (switch h m _ lr).mp e
  exact ⟨t.trans hit.symm,by rw [← hit,← t.trans hit.symm,twice h,t.trans hit.symm,twice h]⟩

theorem from_four (h : Axiom H) (m : Room P) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (g : Equiv.Perm (Act H)) (aut : Aut OrderFree g) (ok : TrackFour H a b g) :
    g (pair H ac) = pair H ac := by
  obtain ⟨u,inj,e0,ec,out,step,mul⟩ := grid h ab ac bc 15400 (by decide)
  have calcH (l r i j o t : ℕ) (left : l+t=o) (right : o+t=r) (hi : o < i) (hj : o < j)
      (ht : 0 < t) (prod : (j-o)*(i-o)=t*t) : s H (u l) (u r) (u i) = u j := by
    have z := mul o (i-o) (j-o) t (by omega) (by omega) ht prod
    have z' := step l t
    rw [left,right] at z'
    rw [Nat.add_sub_of_le hi.le,Nat.add_sub_of_le hj.le,right] at z
    have w : s H a (u o) (u r) = u l := by
      rw [← z',((axiom_iff H).mp h).twice]
    rw [w,((axiom_iff H).mp h).sym (u r) (u l)] at z
    exact z
  have rev (l r i j o t : ℕ) (lr : l ≠ r) (ij : i ≠ j)
      (left : i+t=o) (right : o+t=j) (hi : o < l) (hj : o < r)
      (ht : 0 < t) (prod : (r-o)*(l-o)=t*t) : s H (u l) (u r) (u i) = u j :=
    (((axiom_iff H).mp h).exchange m).reciprocal (inj.ne ij) (inj.ne lr)
      (calcH i j l r o t left right hi hj ht prod)
  have mark (i j : ℕ) (pos : 0 < i) (ij : i ≠ j) (eq : (i+i)+(i+i)=j) :
      g (pair H (inj.ne ij)) = pair H (inj.ne ij) := by
    have e (n) : s H a (u n) b = u (n+n) := by
      have t := step 0 n
      rwa [zero_add,e0] at t
    have w : four H a b (u i) = u j := by rw [four,e,e,eq]
    have bi : b ≠ u i := e0 ▸ inj.ne (show 0 ≠ i by omega)
    have aux {z : P} (wz : four H a b (u i) = z) (iz : u i ≠ z) :
        g (pair H iz) = pair H iz := by
      subst z
      exact ok _ (out i) bi _
    exact aux w (inj.ne ij)
  let q := pair H (inj.ne (show 9240 ≠ 21560 by decide))
  have fixq : g q = q := by
    obtain ⟨a4,a16⟩ := carry h m g aut q (inj.ne (show 3080 ≠ 12320 by decide))
      (mark _ _ (by decide) (by decide) rfl)
      (rev _ _ _ _ 7700 4620 (by decide) (by decide) rfl rfl (by decide) (by decide) (by decide) rfl)
    obtain ⟨a21,_⟩ := carry h m g aut q (inj.ne (show 16170 ≠ 64680 by decide))
      (mark _ _ (by decide) (by decide) rfl)
      (calcH _ _ _ _ 15400 6160 rfl rfl (by decide) (by decide) (by decide) rfl)
    let A (i : ℕ) := (g q).val (u i) = q.val (u i)
    have add (l r i j : ℕ) (al : A l) (ar : A r) (ai : A i)
        (e : s H (u l) (u r) (u i) = u j) : A j := by
      have k := agree_closed h (g q) q al ar ai
      rwa [e] at k
    have d := add 3080 16170 12320 25520 a4 a21 a16
      (calcH _ _ _ _ 9625 6545 rfl rfl (by decide) (by decide) (by decide) rfl)
    have e := add 3080 12320 16170 10220 a4 a16 a21
      (calcH _ _ _ _ 7700 4620 rfl rfl (by decide) (by decide) (by decide) rfl)
    have f := add 16170 25520 10220 18788 a21 d e
      (rev _ _ _ _ 14504 4284 (by decide) (by decide) rfl rfl (by decide) (by decide) (by decide) rfl)
    have z := add 18788 25520 3080 21560 f d a4
      (rev _ _ _ _ 12320 9240 (by decide) (by decide) rfl rfl (by decide) (by decide) (by decide) rfl)
    exact rigid_pair h m _ _ (inj.ne (show 21560 ≠ 3080 by decide)) a4 z
      ((fixed h m _ _).mpr (.inr rfl))
  let y := pair H ac
  have swap (i j k : ℕ) (left : i+k=15400) (right : 15400+k=j) :
      y.val (u i) = u j := by
    have v := step i k
    rwa [left,right,ec] at v
  obtain ⟨a8,a32⟩ := carry h m g aut y (inj.ne (show 6160 ≠ 24640 by decide))
    (mark _ _ (by decide) (by decide) rfl) (swap _ _ 9240 rfl rfl)
  obtain ⟨_,a28⟩ := carry h m g aut y (inj.ne (show 9240 ≠ 21560 by decide))
    fixq (swap _ _ 6160 rfl rfl)
  let A (i : ℕ) := (g y).val (u i) = y.val (u i)
  have add (l r i j : ℕ) (al : A l) (ar : A r) (ai : A i)
      (e : s H (u l) (u r) (u i) = u j) : A j := by
    have k := agree_closed h (g y) y al ar ai
    rwa [e] at k
  have d := add 6160 24640 21560 29260 a8 a32 a28
    (calcH _ _ _ _ 15400 9240 rfl rfl (by decide) (by decide) (by decide) rfl)
  have e := add 6160 21560 29260 17710 a8 a28 d
    (calcH _ _ _ _ 13860 7700 rfl rfl (by decide) (by decide) (by decide) rfl)
  have f := add 6160 24640 17710 52360 a8 a32 e
    (calcH _ _ _ _ 15400 9240 rfl rfl (by decide) (by decide) (by decide) rfl)
  have z := add 6160 21560 52360 15400 a8 a28 f
    (calcH _ _ _ _ 13860 7700 rfl rfl (by decide) (by decide) (by decide) rfl)
  exact rigid_pair h m _ _ (inj.ne (show 15400 ≠ 6160 by decide)) a8 z
    (by rw [ec]; exact (fixed h m ac _).mpr (.inr rfl))
end
end Second
-- AUDIT
#print axioms Second.rigid_pair
#print axioms Second.carry
#print axioms Second.from_four
