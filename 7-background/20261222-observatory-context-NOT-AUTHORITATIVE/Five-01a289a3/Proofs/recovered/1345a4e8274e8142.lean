import EighthCorrection

/-!
Finite Witt extension over a binary quadratic space via character counts.

The input subspace is represented by two jointly additive, injective enumerations.
No basis, nondegeneracy of the subspace or choice of a polarization is needed.
-/
open Finset
namespace QB.Space
namespace Witt
variable {V W I : Type} (A : Space V) (B : Space W)

theorem pair {g : V → ℤ} {k : W → ℤ}
    (ag : ∀ x, A.Good g x) (bk : ∀ x, B.Good k x) (ug : UnitS g)
    {f : I → V} {j : I → W}
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (quad : ∀ i, g (f i) = k (j i)) (i u : I) :
    A.b (f i) (f u) = B.b (j i) (j u) := by
  obtain ⟨v, fv, jv⟩ := add i u
  have e := quad v
  rw [fv, jv, ag _ _, bk _ _, ← quad i, ← quad u] at e
  apply mul_left_cancel₀ _ e
  rcases ug (f i) with a|a <;> rcases ug (f u) with d|d <;> simp [a, d]

variable [Fintype I]

/-- The sum tests agreement of all pairings with the indexed subspace. -/
theorem filterSum {f : I → V} {j : I → W}
    (inj : Function.Injective f)
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (x : V) (y : W) :
    let P := fun i => A.b x (f i) * B.b y (j i)
    ((∀ i, A.b x (f i) = B.b y (j i)) ∧ ∑ i, P i = (Fintype.card I : ℤ)) ∨
      ∑ i, P i = 0 := by
  intro P
  by_cases yes : ∀ i, A.b x (f i) = B.b y (j i)
  · have one (i : I) : P i = 1 := by
      unfold P
      rw [yes i]
      rcases B.unit y (j i) with h | h <;> rw [h] <;> decide
    exact .inl ⟨yes, by simp [one]⟩
  push Not at yes
  obtain ⟨a, ne⟩ := yes
  have minus : P a = -1 := by
    unfold P
    rcases A.unit x (f a) with c|c <;> rcases B.unit y (j a) with d|d <;> rw [c,d] at ne ⊢ <;> first | contradiction | decide
  choose t ht using add a
  have it : Function.Injective t := by
    intro i u h
    have e := congrArg f h
    rw [(ht i).1, (ht u).1] at e
    apply inj
    simpa only [A.cancel] using congrArg (A.add (f a)) e
  let e := Equiv.ofBijective t (Finite.injective_iff_bijective.mp it)
  have move (i : I) : P (e i) = - P i := by
    change A.b x (f (t i)) * B.b y (j (t i)) = _
    rw [(ht i).1, (ht i).2, A.mul, B.mul, mul_mul_mul_comm]
    change P a * P i = _
    rw [minus, neg_one_mul]
  have s := Equiv.sum_comp e P
  simp only [move, sum_neg_distrib] at s
  exact .inr (by omega)

def test (g : V → ℤ) (k : W → ℤ) (f : I → V) (j : I → W) (x : V) (y : W) :=
  (1 + g x * k y) * ∑ i, A.b x (f i) * B.b y (j i)

theorem testSupport {g : V → ℤ} {k : W → ℤ} (ug : UnitS g) (uk : UnitS k)
    {f : I → V} {j : I → W}
    (inj : Function.Injective f)
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (x : V) (y : W) :
    test A B g k f j x y = 0 ∨
    (g x = k y ∧ (∀ i, A.b x (f i) = B.b y (j i)) ∧
     test A B g k f j x y = 2 * (Fintype.card I : ℤ)) := by
  unfold test
  rcases filterSum A B inj add x y with ⟨h, v⟩|v
  · rw [v]
    rcases ug x with a|a <;> rcases uk y with b|b <;> simp [a,b,h]
  rw [v, mul_zero]
  exact .inl rfl

variable [Fintype V] [Fintype W]

/-- A weighted sum of each character, using translation of the quadratic form. -/
theorem moment {g : V → ℤ} {q : ℤ} (bg : A.Base g q) (v : V) (t u : ℤ)
    [DecidableEq V] :
    (∑ y, (1 + t * g y) * (u * A.b y v)) =
      u * ((if v = A.z then (Fintype.card V : ℤ) else 0) + t * g v * q) := by
  have p (y : V) : (1 + t * g y) * (u * A.b y v) =
      u * (A.b v y + t * g v * g (A.add v y)) := by
    rw [bg.2.2.1 v y, A.sym y v]
    rcases bg.2.1 v with a|a <;> rw [a] <;> ring
  have s : ∑ y, A.b v y = if v = A.z then (Fintype.card V : ℤ) else 0 := by
    split
    · subst v; simp [A.sym A.z _, A.bz]
    · exact A.orth _ (by assumption)
  simp only [p, ← mul_sum, sum_add_distrib, s, A.shift, bg.2.2.2]

/-- Match one prescribed outside point by comparing both the total and internal masses. -/
theorem matchOutside (g : V → ℤ) (k : W → ℤ) (q : ℤ)
    (bg : A.Base g q) (bk : B.Base k q) (size : Fintype.card V = Fintype.card W)
    (f : I → V) (j : I → W) (inj : Function.Injective f) (jnj : Function.Injective j)
    (zero : ∃ i, f i = A.z ∧ j i = B.z)
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (quad : ∀ i, g (f i) = k (j i)) (x : V) (out : x ∉ Set.range f) :
    ∃ y, y ∉ Set.range j ∧ g x = k y ∧ ∀ i, A.b x (f i) = B.b y (j i) := by
  classical
  obtain ⟨o, of', oj⟩ := zero
  let L := test A A g g f f x
  let R := test A B g k f j x
  have inner (i : I) : L (f i) = R (j i) := by
    unfold L R test
    simp only [quad, pair A B bg.2.2.1 bk.2.2.1 bg.2.1 add quad i]
  have total : ∑ y, L y = ∑ y, R y := by
    unfold L R test
    simp only [mul_sum]
    rw [sum_comm]
    symm
    rw [sum_comm]
    symm
    apply sum_congr rfl
    intro i _
    have io : f i = A.z ↔ j i = B.z := by
      rw [← of', ← oj, inj.eq_iff, jnj.eq_iff]
    rw [moment A bg, moment B bk, size, quad i]
    simp only [io]
  have pos : 0 < L x := by
    have one (i : I) : A.b x (f i) * A.b x (f i) = 1 := by
      rcases A.unit x (f i) with a|a <;> rw [a] <;> decide
    have ip : 0 < Fintype.card I := Fintype.card_pos_iff.mpr ⟨o⟩
    unfold L test
    rcases bg.2.1 x with a|a <;> simp [a, one, ip]
  have verts : x ∉ univ.image f := by simpa [Set.mem_range] using out
  have le : ∑ y ∈ insert x (univ.image f), L y ≤ ∑ y, L y := by
    apply sum_le_sum_of_subset_of_nonneg (subset_univ _)
    intro y _ _
    have same (i u : I) : ∃ v, f v = A.add (f i) (f u) ∧ f v = A.add (f i) (f u) := by
      obtain ⟨v,a,_⟩ := add i u
      exact ⟨v,a,a⟩
    rcases testSupport A A bg.2.1 bg.2.1 inj same x y with a|⟨_,_,a⟩ <;>
      unfold L <;> rw [a]; omega
  rw [sum_insert verts, sum_image (inj.injOn), total] at le
  by_contra none
  have outside (y : W) (_ : y ∈ univ) (ne : y ∉ univ.image j) : R y = 0 := by
    rcases testSupport A B bg.2.1 bk.2.1 inj add x y with a|⟨a,b,_⟩
    · exact a
    exact (none ⟨y,by simpa [Set.mem_range] using ne,a,b⟩).elim
  have r := sum_subset (subset_univ _) outside
  rw [sum_image jnj.injOn] at r
  simp only [inner, r] at le
  omega

def extend (f : I → V) (x : V) (i : I × Bool) :=
  if i.2 then A.add x (f i.1) else f i.1

omit [Fintype I] [Fintype V] in
theorem extendInj {f : I → V} (inj : Function.Injective f)
    (closed : ∀ i u, ∃ v, f v = A.add (f i) (f u)) (x : V) (out : x ∉ Set.range f) :
    Function.Injective (extend A f x) := by
  have no (i u : I) (e : A.add x (f i) = f u) : False := by
    obtain ⟨v,h⟩ := closed i u
    rw [←e, A.rcan] at h
    exact out ⟨v,h⟩
  rintro ⟨i,b⟩ ⟨u,c⟩ h
  cases b <;> cases c <;> simp [extend] at h ⊢
  · exact inj h
  · exact (no u i h.symm).elim
  · exact (no i u h).elim
  · exact inj (by simpa only [A.cancel] using congrArg (A.add x) h)

omit [Fintype I] [Fintype V] in
theorem extendSum {f : I → V} {x : V} {i u v : I} (h : f v = A.add (f i) (f u))
    (b c : Bool) : extend A f x (v, b != c) =
      A.add (extend A f x (i,b)) (extend A f x (u,c)) := by
  have swap (y z : V) : A.add y (A.add x z) = A.add x (A.add y z) := by
    rw [←A.assoc, A.comm y x, A.assoc]
  cases b <;> cases c <;> simp [extend, h, A.assoc, swap, A.cancel]

theorem full {g : V → ℤ} {k : W → ℤ} {f : I → V} {j : I → W}
    (size : Fintype.card V = Fintype.card W)
    (inj : Function.Injective f) (jnj : Function.Injective j)
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (quad : ∀ i, g (f i) = k (j i)) (onto : Function.Surjective f) :
    ∃ F : V ≃ W, (∀ x y, F (A.add x y) = B.add (F x) (F y)) ∧
      (∀ x, g x = k (F x)) ∧ ∀ i, F (f i) = j i := by
  let s := Equiv.ofBijective f ⟨inj,onto⟩
  let t := Equiv.ofBijective j ((Fintype.bijective_iff_injective_and_card j).mpr
    ⟨jnj, (Fintype.card_congr s).trans size⟩)
  let F := s.symm.trans t
  have ext (i : I) : F (f i) = j i := by
    change t (s.symm (s i)) = t i
    rw [s.symm_apply_apply]
  refine ⟨F, ?_, ?_, ext⟩
  · intro x y
    obtain ⟨i,rfl⟩ := onto x
    obtain ⟨u,rfl⟩ := onto y
    obtain ⟨v,a,b⟩ := add i u
    rw [←a, ext, ext, ext, b]
  · intro x
    obtain ⟨i,rfl⟩ := onto x
    rw [ext, quad]

end Witt

open Witt
variable {V W I : Type} [Fintype V] [Fintype W] [Fintype I]

/-- Any isometry of (possibly degenerate) binary quadratic subspaces extends
to a global isometry when cardinalities and ambient sign sums coincide. -/
theorem witt (A : Space V) (B : Space W) (g : V → ℤ) (k : W → ℤ) (q : ℤ)
    (bg : A.Base g q) (bk : B.Base k q) (size : Fintype.card V = Fintype.card W)
    (f : I → V) (j : I → W) (inj : Function.Injective f) (jnj : Function.Injective j)
    (zero : ∃ i, f i = A.z ∧ j i = B.z)
    (add : ∀ i u, ∃ v, f v = A.add (f i) (f u) ∧ j v = B.add (j i) (j u))
    (quad : ∀ i, g (f i) = k (j i)) :
    ∃ F : V ≃ W, (∀ x y, F (A.add x y) = B.add (F x) (F y)) ∧
      (∀ x, g x = k (F x)) ∧ ∀ i, F (f i) = j i := by
  classical
  generalize deficit : Fintype.card V - Fintype.card I = n
  induction n using Nat.strong_induction_on generalizing I with
  | ind n ih =>
    by_cases onto : Function.Surjective f
    · exact Witt.full A B size inj jnj add quad onto
    obtain ⟨x,out⟩ : ∃ x, x ∉ Set.range f := by
      by_contra! all
      exact onto (fun x => all x)
    obtain ⟨y,avoid,same,rel⟩ := matchOutside A B g k q bg bk size f j inj jnj zero add quad x out
    obtain ⟨o,a,b⟩ := zero
    have small : Fintype.card V - Fintype.card (I × Bool) < n := by
      have t := Fintype.card_lt_of_injective_of_notMem f inj out
      have p : 0 < Fintype.card I := Fintype.card_pos_iff.mpr ⟨o⟩
      rw [Fintype.card_prod, Fintype.card_bool]
      omega
    have ef := extendInj A inj (fun i u => (add i u).imp (fun _ h => h.1)) x out
    have ej := extendInj B jnj (fun i u => (add i u).imp (fun _ h => h.2)) y avoid
    have e0 : ∃ i, Witt.extend A f x i = A.z ∧ Witt.extend B j y i = B.z := ⟨(o,false), a,b⟩
    have ea (i u : I × Bool) : ∃ v,
        Witt.extend A f x v = A.add (Witt.extend A f x i) (Witt.extend A f x u) ∧
        Witt.extend B j y v = B.add (Witt.extend B j y i) (Witt.extend B j y u) := by
      obtain ⟨v,va,vb⟩ := add i.1 u.1
      exact ⟨(v, i.2 != u.2), extendSum A va i.2 u.2, extendSum B vb i.2 u.2⟩
    have eq (i : I × Bool) : g (Witt.extend A f x i) = k (Witt.extend B j y i) := by
      rcases i with ⟨i,b'⟩
      cases b' <;> simp [Witt.extend, bg.2.2.1 x (f i), bk.2.2.1 y (j i), same, rel, quad]
    obtain ⟨F,r,s,e⟩ := ih _ small _ _ ef ej e0 ea eq rfl
    exact ⟨F,r,s,fun i => e (i,false)⟩
end QB.Space

#print axioms QB.Space.Witt.pair
#print axioms QB.Space.Witt.filterSum
#print axioms QB.Space.Witt.testSupport
#print axioms QB.Space.Witt.moment
#print axioms QB.Space.Witt.matchOutside
#print axioms QB.Space.Witt.extendInj
#print axioms QB.Space.Witt.extendSum
#print axioms QB.Space.Witt.full
#print axioms QB.Space.witt
