import Generated
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Nat.Find

/-!
# Every finite nonzero progression has prime period

Fix a positive return count M. Minimize the positive return count over all
nonzero ports killed by M. The exchange recurrence only needs to run as far
as this minimum, and only where its last argument stays away from zero.
-/
namespace Universal.Exchange
open Forcing.Progression
noncomputable section
variable {A : Type} [Zero A] (L : Exchange (Option A))

private theorem returnV {t x : A} (ht : t ≠ 0) (hx : x ≠ 0)
    (k : ℕ) (hk : N L.T k x = 0) : N L.T k (L.V t x) = 0 := by
  have hj := companion L.generated t x ht hx k
  rw [hk,L.vz ht] at hj
  have hn := L.vn ht hx
  rw [← L.vv hn (N L.T k _),← hj,L.vz hn]

private theorem multiple {x : A} {M : ℕ} (h : N L.T M x = 0) (n : ℕ) :
    N L.T M (N L.T n x) = 0 := by
  rw [interchange L.generated,h]
  exact Function.iterate_fixed (L.t0 0) n

private theorem limited (M p : ℕ)
    (lower : ∀ y, y ≠ 0 → N L.T M y = 0 → ∀ i : ℕ, 0 < i → i < p → N L.T i y ≠ 0)
    (t x : A) (n : ℕ) (ht : t ≠ 0) (hx : x ≠ 0) (hM : N L.T M x = 0)
    (hn : 0 < n) (le : n ≤ p) (last : N L.T n x ≠ 0) :
    N L.T n (L.V t (N L.T n x)) = L.V t x := by
  induction n,hn using Nat.le_induction generalizing t x with
  | base => rw [one L.generated,one L.generated]
  | succ n hn ih =>
    have diag (a : A) (ha : a ≠ 0) (ma : N L.T M a = 0)
        (endpt : N L.T (n+1) a ≠ 0) : N L.T (n+1) (L.V a (N L.T (n+1) a)) = a := by
      have hna := lower a ha ma n hn le
      let u := L.V a (N L.T n a)
      have eu : N L.T n u = a := (ih a a ha ha ma (Nat.le_of_lt le) hna).trans (L.vf ha)
      have mu : N L.T M u = 0 := L.returnV ha hna M (L.multiple ma n)
      let w := L.T a u
      have ew : w = N L.T (n+1) u := by
        calc
          _ = L.T (N L.T n u) u := by rw [eu]
          _ = _ := advance L.generated _ _
      have hnw : N L.T n w = N L.T (n+1) a := by
        rw [ew,interchange L.generated,eu]
      have hw : w ≠ 0 := by
        intro h
        apply endpt
        rw [← hnw,h]
        exact Function.iterate_fixed (L.t0 0) n
      have mw : N L.T M w = 0 := by rw [ew]; exact L.multiple mu _
      let v := L.V a (N L.T (n+1) a)
      have ev : N L.T n v = L.V a w := by
        have k := ih a w ha hw mw (Nat.le_of_lt le) (lower w hw mw n hn le)
        rw [hnw] at k
        exact k
      have hstep := L.recurrence ha hna (by rw [succ (T := L.T)]; exact endpt)
      rw [succ (T := L.T) n a] at hstep
      have turn : v = L.T a (L.R 0 (N L.T n v)) := by rw [ev]; exact hstep
      apply L.uniqueT _ _ (L.R 0 (N L.T n v))
      exact (reflect L.generated n v).trans turn
    rw [companion L.generated t x ht hx]
    apply diag _ (L.vn ht hx) (L.returnV ht hx M hM)
    intro e
    apply L.vn ht last
    rw [companion L.generated t x ht hx,e,L.vz (L.vn ht hx)]

private theorem divides_return {x : A} {p M : ℕ} (hp : 0 < p)
    (h : N L.T p x = 0) (hM : N L.T M x = 0)
    (least : ∀ i : ℕ, 0 < i → i < p → N L.T i x ≠ 0) : p ∣ M := by
  apply Nat.dvd_of_mod_eq_zero
  by_contra ne
  apply least _ (Nat.pos_of_ne_zero ne) (Nat.mod_lt _ hp)
  have z : N L.T (p * (M / p)) x = 0 := by
    rw [← nest L.generated,h]
    exact Function.iterate_fixed (L.t0 0) _
  have e := shift L.generated x (M % p) (p * (M / p))
  rw [Nat.mod_add_div,z,L.t0,hM] at e
  exact e

/-- M is the first positive return count of e. -/
theorem prime_period (e : A) (he : e ≠ 0) (M : ℕ) (hM : 0 < M)
    (ret : N L.T M e = 0)
    (least : ∀ i : ℕ, 0 < i → i < M → N L.T i e ≠ 0) : Nat.Prime M := by
  classical
  let P := fun p : ℕ => 0 < p ∧ ∃ y, y ≠ 0 ∧ N L.T M y = 0 ∧ N L.T p y = 0
  have ex : ∃ p, P p := ⟨M,hM,e,he,ret,ret⟩
  let p := Nat.find ex
  obtain ⟨hp,y,hy,my,py⟩ : P p := Nat.find_spec ex
  have lower : ∀ z, z ≠ 0 → N L.T M z = 0 → ∀ i : ℕ, 0 < i → i < p → N L.T i z ≠ 0 :=
    fun z hz mz i hi hi' iz => Nat.find_min ex hi' ⟨hi,z,hz,mz,iz⟩
  have div := L.divides_return hp py my (lower y hy my)
  have ple : p ≤ M := Nat.le_of_dvd hM div
  have p2 : 2 ≤ p := by
    by_contra h
    have h1 : p = 1 := by omega
    rw [h1,one L.generated] at py
    contradiction
  have eq : p = M := by
    by_contra ne
    have pe := least p hp (by omega)
    obtain ⟨k,hk⟩ := div
    have kp : 0 < k := Nat.pos_of_ne_zero (fun e0 => by rw [e0,Nat.mul_zero] at hk; omega)
    have small : k < M := by
      have h := Nat.mul_le_mul_right k p2
      omega
    have inv := L.limited M p lower e e p he he ret hp (Nat.le_refl _) pe
    rw [L.vf he] at inv
    have kv : N L.T k (N L.T p e) = 0 := by rw [nest L.generated,← hk,ret]
    have kz := L.returnV he pe k kv
    apply least k kp small
    exact (congrArg (N L.T k) inv).symm.trans (L.multiple kz p)
  rw [← eq]
  refine Nat.prime_def_lt'.mpr ⟨p2,?_⟩
  intro a ha hlt hdiv
  obtain ⟨b,hb⟩ := hdiv
  have bp : 0 < b := Nat.pos_of_ne_zero (fun h => by rw [h,Nat.mul_zero] at hb; omega)
  have bs : b < p := by
    have h := Nat.mul_le_mul_right b ha
    omega
  exact lower _ (lower y hy my a (by omega) hlt) (L.multiple my a) b bp bs
    (by rw [nest L.generated,← hb,py])

/-- A nonzero port either never returns or returns exactly at the multiples
of an odd prime. The comparison is on external iteration counts only. -/
theorem period_dichotomy (e : A) (he : e ≠ 0) :
    Free L.T e ∨ ∃ p : ℕ, Nat.Prime p ∧ 3 ≤ p ∧
      ∀ k : ℕ, N L.T k e = 0 ↔ p ∣ k := by
  classical
  by_cases ex : ∃ p : ℕ, 0 < p ∧ N L.T p e = 0
  · let p := Nat.find ex
    obtain ⟨hp,ret⟩ : 0 < p ∧ N L.T p e = 0 := Nat.find_spec ex
    have least : ∀ i : ℕ, 0 < i → i < p → N L.T i e ≠ 0 :=
      fun _ h lt h0 => Nat.find_min ex lt ⟨h,h0⟩
    have prime := L.prime_period e he p hp ret least
    have p3 : 3 ≤ p := by
      have h2 := prime.two_le
      by_contra h
      have eq : p = 2 := by omega
      have k := L.rc (L.mid e) 0 (L.R (L.mid e) 0)
      rw [L.rr,L.mid_spec] at k
      change L.T e e = L.R e 0 at k
      rw [eq,← succ (T := L.T) 1,one L.generated,k] at ret
      exact he ((L.reflect_fixed e 0).mp ret).symm
    refine Or.inr ⟨p,prime,p3,fun k => ⟨fun h => L.divides_return hp ret h least,?_⟩⟩
    rintro ⟨m,rfl⟩
    rw [← nest L.generated,ret]
    exact Function.iterate_fixed (L.t0 0) m
  · exact Or.inl (fun i hi h => ex ⟨i,hi,h⟩)

end
end Universal.Exchange
#print axioms Universal.Exchange.prime_period
#print axioms Universal.Exchange.period_dichotomy
