import Axiom

/-! Port observations which track repetitions. The primitive has no addition
or order on the ports. The pole is called none, the base point some 0 and
the reference some e. The variable n counts applications of a displacement. -/
namespace Forcing.PortProbe
noncomputable section
open Obelisk.One Forcing.Progression
variable {A : Type} [Zero A] {S : Op (Option A)} (h : Axiom S) {e : A} (he : e ≠ 0)

def table : Universal.Exchange (Option A) :=
  ((axiom_iff S).mp h).exchange (room he)

def step : A → A → A := (table h he).T

def power (n : ℕ) (x : A) : A := N (step h he) n x

theorem power_zero (n : ℕ) : power h he n 0 = 0 :=
  Function.iterate_fixed ((table h he).t0 0) n

theorem power_zero_iff {n : ℕ} (hn : 0 < n) (x : A) :
    power h he n x = 0 ↔ x = 0 := by
  constructor
  · intro c
    by_contra ne
    exact ((axiom_iff S).mp h).free x ne n hn c
  · rintro rfl
    exact power_zero h he n

/-- Two different ports cannot have the same positive repetition, even
when the common output is the origin. -/
theorem power_injective {n : ℕ} (hn : 0 < n) :
    Function.Injective (power h he n) := by
  intro x y c
  by_cases nz : power h he n y = 0
  · exact ((power_zero_iff h he hn x).mp (c.trans nz)).trans
      ((power_zero_iff h he hn y).mp nz).symm
  · have fr : Free (table h he).T (power h he n y) :=
      ((axiom_iff S).mp h).free _ nz
    exact ((table h he).individual_roots _ n fr hn).unique c rfl

/-- An integer difference is tested against zero. Its orientation is
irrelevant for this purpose, so counting nonnegative steps suffices. -/
def probe (k : ℤ) : A := power h he k.natAbs e

theorem probe_zero_iff (k : ℤ) : probe h he k = 0 ↔ k = 0 := by
  constructor
  · intro c
    have eq : k.natAbs = 0 :=
      index_injective (table h he).generated e (((axiom_iff S).mp h).free e he) c
    exact Int.natAbs_eq_zero.mp eq
  · rintro rfl
    rfl

theorem probe_repeat (n : ℕ) (k : ℤ) :
    probe h he ((n : ℤ)*k) = power h he n (probe h he k) := by
  simp only [probe,Int.natAbs_mul,Int.natAbs_natCast,Nat.mul_comm n]
  exact (nest (table h he).generated n k.natAbs e).symm

/-- On one orbit the same displacement combines two finite repetitions.
The proof requires no commutativity across different orbits. -/
theorem power_add (m n : ℕ) (x : A) :
    power h he (m+n) x = step h he (power h he m x) (power h he n x) :=
  (shift (table h he).generated x m n).symm

theorem orbit_injective : Function.Injective (fun n => power h he n e) :=
  Progression.index_injective (table h he).generated e (((axiom_iff S).mp h).free e he)

/- A local rule is sufficient if a readout already represents pooling
by the port displacement. It is extra structure on the readout. -/
section Merge
variable {M : Type*} [AddMonoid M] {f : M → A}
  (merge : ∀ x y, f (x+y) = step h he (f x) (f y))
include merge

theorem merge_zero : f 0 = 0 := by
  apply (table h he).uniqueT _ _ (f 0)
  change step h he (f 0) (f 0) = _
  rw [← merge,zero_add,(table h he).tzero,id_eq]

theorem merge_repeat (n : ℕ) (x : M) :
    f (n • x) = power h he n (f x) := by
  induction n with
  | zero => rw [zero_smul,merge_zero h he merge]; rfl
  | succ n ih =>
    rw [succ_nsmul',merge,ih]
    exact Progression.succ _ _

theorem merge_cancel (n : ℕ) (hn : 0 < n) (x y c : M) :
    f (n • x + c) = f (n • y + c) ↔ f x = f y := by
  rw [merge,merge,merge_repeat h he merge,merge_repeat h he merge]
  constructor
  · intro eq
    exact power_injective h he hn ((table h he).uniqueT _ _ (f c) eq)
  · intro eq
    rw [eq]

end Merge

/- A signed orbit uses the existing reflection at the base point. -/
def reflect (x : A) := (table h he).R 0 x

theorem reflect_twice (x : A) : reflect h he (reflect h he x) = x :=
  (table h he).rr 0 x

theorem reflect_step (a b : A) :
    reflect h he (step h he a b) = step h he (reflect h he a) (reflect h he b) := by
  let L := table h he
  have c : L.mid (L.R 0 a) = L.R 0 (L.mid a) := by
    apply L.mid_eq
    have k := L.rc 0 (L.mid a) 0
    rw [L.mid_spec,L.r0] at k
    exact k.symm
  change L.R 0 (L.R (L.mid a) (L.R 0 b)) = L.R (L.mid (L.R 0 a)) (L.R 0 (L.R 0 b))
  rw [L.rc,c]

def signed (k : ℤ) : A := match k with
  | .ofNat n => power h he n e
  | .negSucc n => reflect h he (power h he (n+1) e)

theorem signed_nat (n : ℕ) : signed h he (n : ℤ) = power h he n e := rfl

theorem signed_neg_nat (n : ℕ) :
    signed h he (-(n : ℤ)) = reflect h he (power h he n e) := by
  cases n with
  | zero => exact (table h he).r0.symm
  | succ => rfl

theorem signed_neg (k : ℤ) : signed h he (-k) = reflect h he (signed h he k) := by
  cases k with
  | ofNat n => exact signed_neg_nat h he n
  | negSucc n =>
    change signed h he (-(-((n+1 : ℕ) : ℤ))) = _
    rw [neg_neg,signed_nat]
    exact (reflect_twice h he _).symm

theorem signed_zero_iff (k : ℤ) : signed h he k = 0 ↔ k = 0 := by
  cases k with
  | ofNat n => exact probe_zero_iff h he (Int.ofNat n)
  | negSucc n =>
    change reflect h he (probe h he (Int.negSucc n)) = 0 ↔ _
    have q : reflect h he 0 = 0 := (table h he).r0
    rw [← probe_zero_iff h he (Int.negSucc n)]
    exact ⟨fun p => by rw [← reflect_twice h he (probe _ _ _),p,q],fun p => by rw [p,q]⟩

private theorem diff_left (n k : ℕ) :
    step h he (power h he (k+n) e) (reflect h he (power h he n e)) =
      power h he k e := by
  let L := table h he
  have b : L.T (N L.T n e) (L.R 0 (N L.T n e)) = 0 := by
    have u := L.reverse (N L.T n e) 0
    rw [L.t0,L.r0] at u
    exact u
  change L.T (N L.T (k+n) e) (L.R 0 (N L.T n e)) = N L.T k e
  rw [L.generated.powers,Function.iterate_add_apply,← L.generated.powers e n,b]
  rfl

private theorem diff_right (m k : ℕ) :
    step h he (power h he m e) (reflect h he (power h he (m+k) e)) =
      reflect h he (power h he k e) := by
  rw [power_add]
  exact (table h he).reverse _ _

theorem signed_diff (m n : ℕ) :
    signed h he ((m : ℤ) - n) =
      step h he (power h he m e) (reflect h he (power h he n e)) := by
  cases Nat.le_total m n with
  | inl u =>
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le u
    rw [show (m : ℤ) - ↑(m+k) = -(k : ℤ) by omega,signed_neg_nat,diff_right]
  | inr u =>
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le u
    rw [show (↑(n+k) : ℤ) - n = (k : ℤ) by omega,signed_nat,Nat.add_comm n k,diff_left]

theorem signed_merge (m n : ℤ) :
    signed h he (m+n) = step h he (signed h he m) (signed h he n) := by
  have split (k : ℤ) : ∃ i : ℕ, k = ↑i ∨ k = -↑i := by
    cases k with
    | ofNat n => exact ⟨n,.inl rfl⟩
    | negSucc n => exact ⟨n+1,.inr rfl⟩
  obtain ⟨i,rfl|rfl⟩ := split m
  all_goals obtain ⟨j,rfl|rfl⟩ := split n
  · rw [← Int.natCast_add,signed_nat,signed_nat,signed_nat,power_add]
  · rw [← sub_eq_add_neg,signed_diff,signed_neg_nat,signed_nat]
  · rw [show -(i : ℤ) + j = -((i : ℤ)-j) by omega,signed_neg,signed_diff,
      reflect_step,reflect_twice,signed_neg_nat,signed_nat]
  · rw [show -(i : ℤ) + -j = -((↑(i+j)) : ℤ) by omega,signed_neg_nat,power_add,
      reflect_step,signed_neg_nat,signed_neg_nat]


theorem merge_diff {M : Type*} [AddGroup M] {f : M → A}
    (merge : ∀ x y, f (x+y) = step h he (f x) (f y)) (x y : M) :
    f (x-y) = 0 ↔ f x = f y := by
  have eq : step h he (f (x-y)) (f y) = f x := by rw [← merge,sub_add_cancel]
  have org : step h he 0 (f y) = f y := by rw [step,(table h he).tzero,id_eq]
  constructor
  · intro z
    rw [← eq,z,org]
  · intro p
    exact (table h he).uniqueT _ _ (f y) (eq.trans (p.trans org.symm))

theorem signed_injective : Function.Injective (signed h he) := by
  intro m n p
  exact sub_eq_zero.mp ((signed_zero_iff h he _).mp
    ((merge_diff h he (signed_merge h he) m n).mpr p))

theorem merge_kill {M : Type*} [AddGroup M] {f : M → A}
    (merge : ∀ x y, f (x+y) = step h he (f x) (f y)) {x : M} (zx : f x = 0)
    (k : ℤ) : f (k • x) = 0 := by
  have pos (n : ℕ) : f (n • x) = 0 := by
    rw [merge_repeat h he merge,zx,power_zero]
  cases k with
  | ofNat n =>
    change f ((n : ℤ) • x) = 0
    rw [natCast_zsmul,pos]
  | negSucc n =>
    change f ((-((n+1 : ℕ) : ℤ)) • x) = 0
    rw [neg_zsmul,natCast_zsmul,← zero_sub,(merge_diff h he merge),pos,merge_zero h he merge]

end
end Forcing.PortProbe
#print axioms Forcing.PortProbe.power_injective
#print axioms Forcing.PortProbe.probe_zero_iff
#print axioms Forcing.PortProbe.probe_repeat
#print axioms Forcing.PortProbe.merge_cancel
#print axioms Forcing.PortProbe.power_add
#print axioms Forcing.PortProbe.signed_merge
#print axioms Forcing.PortProbe.signed_injective
