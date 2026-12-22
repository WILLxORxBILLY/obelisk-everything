import Detect
namespace Blind
open Obelisk.One PortPairs PortChoice Anonymous Classical
noncomputable section
variable {P : Type} {H : Op P} {a b : P}
section
variable (h : Axiom H) (m : Room P) (ab : a ≠ b) (i : P ≃ P) (t : carries H i)
  (either : ∀ p, (pair H ab).val p ≠ p → i p = p ∨ i p = (pair H ab).val p)
include h m t either

theorem fixes_first : i a = a := by
  let x := pair H ab
  obtain ⟨u,inj,out,mid⟩ := line h m ab
  let f (n : ℕ) := decide (i (u n) = u n)
  obtain ⟨k,pos,n,c,same⟩ := Combinatorics.exists_mono_homothetic_copy
    ({0,1,2} : Finset ℕ) f
  have c0 : f n = c := by simpa using same 0 (by simp)
  have c1 : f (n+k) = c := by simpa [add_comm] using same 1 (by simp)
  have c2 : f (n+k+k) = c := by
    have r := same 2 (by simp)
    simp only [smul_eq_mul] at r
    rwa [show k*2+n=n+k+k by omega] at r
  have hit (j) (hj : f j = c) : i (u j) = (if c then id else x.val) (u j) := by
    have d : x.val (u j) ≠ u j := fun e => ((fixed h m ab _).mp e).elim (out j).1 (out j).2
    rw [← hj]
    split
    next e => exact of_decide_eq_true e
    next e => exact (either _ d).resolve_left (fun eq => e (decide_eq_true eq))
  calc
    i a = s H (i (u n)) (i (u (n+k+k))) (i (u (n+k))) := by rw [← t,mid n k pos]
    _ = a := by
      rw [hit _ c0,hit _ c2,hit _ c1]
      cases c
      · change s H (motion h x _) (motion h x _) (motion h x _) = a
        rw [← acts h x,mid n k pos]
        exact (fixed h m ab _).mpr (.inl rfl)
      exact mid n k pos

theorem lifting_dichotomy : i = Equiv.refl P ∨ i = motion h (pair H ab) := by
  let x := pair H ab
  have ia := fixes_first h m ab i t either
  have ib : i b = b := by
    have r : pair H ab.symm = x := (fixes_both h m _ ab).mp
      ⟨(fixed h m ab.symm _).mpr (.inr rfl),(fixed h m ab.symm _).mpr (.inl rfl)⟩
    exact fixes_first h m ab.symm i t (by rw [r]; exact either)
  have alt (p) : i p = p ∨ i p = x.val p := by
    by_cases d : x.val p = p
    · rcases (fixed h m ab _).mp d with rfl|rfl
      · exact .inl ia
      · exact .inl ib
    exact either p d
  by_cases all : ∀ p, i p = p
  · exact .inl (Equiv.ext all)
  right
  push Not at all
  obtain ⟨q,mq⟩ := all
  have iq := (alt q).resolve_left mq
  have na : i q ≠ a := by
    intro eq
    have eq' := i.injective (eq.trans ia.symm)
    subst q
    exact mq ia
  apply Equiv.ext
  intro p
  change i p = x.val p
  by_contra no
  have ip := (alt p).resolve_right no
  have dp : x.val p ≠ p := fun e => no (ip.trans e.symm)
  have ap : a ≠ p := by rintro rfl; exact dp ((fixed h m ab _).mpr (.inl rfl))
  have axp : a ≠ x.val p := by
    have d := (motion h x).injective.ne ap
    have xa : motion h x a = a := (fixed h m ab _).mpr (.inl rfl)
    rwa [xa] at d
  have tx : x.val (s H a p q) = s H a (x.val p) (x.val q) := by
    have k := acts h x a p q
    rw [show motion h x a = a from (fixed h m ab _).mpr (.inl rfl)] at k
    exact k
  have u := alt (s H a p q)
  rw [t,ia,ip,tx,← iq] at u
  rcases u with r|r
  · exact mq ((motion h (pair H ap)).injective r)
  have uni := of_decide_eq_true (corner h m ap axp dp.symm)
  have eq := ((fixed h m ap a).mpr (.inl rfl)).trans ((fixed h m axp a).mpr (.inl rfl)).symm
  exact na (uni.unique r eq)
end

theorem pointwise [Nontrivial P] (h : Axiom H) (m : Room P) (x : Act H)
    (u : Act H ≃ Act H) (g : Iso u) (pres : Preserves u)
    (fix : ∀ y, cell OrderFree x y → u y = y) :
    u = Equiv.refl _ ∨ u = turn h x := by
  obtain ⟨i,⟨conj,law⟩,_⟩ := (comparison_lift h m h m u g).mp pres
  have t : carries H i := fun a b c => (law a b c).symm
  obtain ⟨a,b,ab,eq⟩ := x.property
  have ex : x = pair H ab := Subtype.ext eq
  subst x
  have alt (p) (d : (pair H ab).val p ≠ p) := by
    have hyp := fix (pair H d.symm) (.inr ((switch h m _ d.symm).mpr rfl))
    have v := conj (pair H d.symm) p
    rw [hyp,((fixes_both h m (pair H d.symm) d.symm).mpr rfl).1] at v
    exact (fixed h m d.symm _).mp v
  rcases lifting_dichotomy h m ab i t alt with rfl|rfl
  · left
    exact Equiv.ext (fun y => Subtype.ext (funext (conj y)))
  · right
    apply Equiv.ext
    intro y
    apply Subtype.ext
    funext p
    obtain ⟨q,rfl⟩ := (motion h (pair H ab)).surjective p
    rw [conj]
    change _ = motion h (pair H ab) (y.val ((motion h (pair H ab)).symm (motion h (pair H ab) q)))
    rw [Equiv.symm_apply_apply]
end
end Blind
-- AUDIT
#print axioms Blind.fixes_first
#print axioms Blind.lifting_dichotomy
#print axioms Blind.pointwise
