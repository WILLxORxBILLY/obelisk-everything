import Polar
/- The BPZ symbol straightening argument. No dimension or genericity hypothesis. -/
set_option autoImplicit false
noncomputable section
namespace Symbols
variable {d : ℕ} {A : Type} [CommRing A] [Algebra ℂ A]
abbrev Word (d : ℕ) := Multiset (Fin d)
def cost (s : Word d) : ℕ := (s.map fun i => d^2 - i.val^2).sum
def basis (s : Word d) : Prop :=
  ∀ (i j : Fin d) (t : Word d), s = i ::ₘ j ::ₘ t → i ≤ j → i.val+1 < j.val
def mon (a : Fin d → A) (s : Word d) := (s.map a).prod
def grade (a : Fin d → A) (n : ℕ) : Submodule ℂ A :=
  Submodule.span ℂ {w | ∃ s, s.card = n ∧ basis (d := d) s ∧ mon a s = w}

def pairs (d n : ℕ) := (Finset.univ : Finset (Fin d × Fin d)).filter fun p =>
  p.1 ≤ p.2 ∧ p.1.val + p.2.val = n
def term (a : Fin d → A) (p : Fin d × Fin d) : A :=
  if p.1 = p.2 then a p.1 * a p.2 else a p.1 * a p.2 + a p.1 * a p.2
def SquareZero (a : Fin d → A) : Prop := ∀ n, ∑ p ∈ pairs d n, term a p = 0

theorem lower (i j u v : Fin d) (t : Word d)
    (h : i ≤ j) (g : j.val ≤ i.val + 1) (o : u ≤ v)
    (e : u.val + v.val = i.val + j.val) (ne : (u,v) ≠ (i,j)) :
    cost (u ::ₘ v ::ₘ t) < cost (i ::ₘ j ::ₘ t) := by
  have hu : u.val < i.val := by
    rw [Ne,Prod.mk.injEq] at ne
    omega
  have k : i.val^2 + j.val^2 < u.val^2 + v.val^2 := by
    have a : 0 < i.val - u.val := by omega
    have b : u.val + (i.val-u.val) = i.val := by omega
    have c : j.val + (i.val-u.val) = v.val := by omega
    have f : u.val < j.val := by omega
    nlinarith [Nat.mul_lt_mul_of_pos_right f a]
  have b (m : Fin d) : m.val^2 ≤ d^2 := Nat.pow_le_pow_left m.isLt.le 2
  simp only [cost, Multiset.map_cons, Multiset.sum_cons]
  have := b i
  have := b j
  have := b u
  have := b v
  omega

theorem straighten (a : Fin d → A) (sq : SquareZero a) (s : Word d) :
    mon a s ∈ grade a s.card := by
  by_cases ok : basis s
  · exact Submodule.subset_span ⟨s,rfl,ok,rfl⟩
  simp only [basis, not_forall,not_lt] at ok
  obtain ⟨i,j,t,rfl,h,g⟩ := ok
  let p := (i,j)
  let U := pairs d (i.val+j.val)
  let M := grade a (i ::ₘ j ::ₘ t).card
  have hp : p ∈ U := by simp [p,U,pairs,h]
  have w : (∑ q ∈ U.erase p, term a q * mon a t) ∈ M := by
    apply Submodule.sum_mem
    rintro ⟨u,v⟩ he
    obtain ⟨ne,hh⟩ := Finset.mem_erase.mp he
    obtain ⟨_,o,e⟩ := Finset.mem_filter.mp hh
    have step : cost (u ::ₘ v ::ₘ t) < cost (i ::ₘ j ::ₘ t) :=
      lower i j u v t h g o e ne
    have ih := straighten a sq (u ::ₘ v ::ₘ t)
    have mem : a u * a v * mon a t ∈ M := by
      simpa only [M,mon,Multiset.card_cons,Multiset.map_cons,Multiset.prod_cons,mul_assoc] using ih
    simp only [term]
    split
    · exact mem
    · rw [add_mul]
      exact M.add_mem mem mem
  rw [← Finset.sum_mul,Finset.sum_erase_eq_sub hp,show ∑ q ∈ U, term a q = 0 from sq _,zero_sub,neg_mul] at w
  have k := M.neg_mem w
  rw [neg_neg] at k
  change mon a (i ::ₘ j ::ₘ t) ∈ M
  simp only [mon,Multiset.map_cons,Multiset.prod_cons,← mul_assoc]
  simp only [term,p] at k
  split at k
  · exact k
  · rw [add_mul] at k
    have f (x : A) : (2:ℂ)⁻¹ • (x+x) = x := by
      rw [← two_smul ℂ,inv_smul_smul₀ (by norm_num : (2:ℂ) ≠ 0)]
    have k2 := M.smul_mem (2:ℂ)⁻¹ k
    rw [f] at k2
    exact k2
termination_by cost s
decreasing_by subst_vars; exact step

#print axioms lower
/-- Rational BPZ cancellation at every regular t. The i = j summands
are killed by the level-two null, simple poles by the level-three null. -/
theorem cancel {ι : Type} [Fintype ι] (z : ι → ℂ) (hz : Function.Injective z)
    (x : ι → A) (double : ∀ i, x i * x i = 0)
    (simple : ∀ i, ∑ j, (z i-z j)⁻¹ • (x i * x j) = 0)
    (t : ℂ) (reg : ∀ i, t ≠ z i) : (∑ i, (t-z i)⁻¹ • x i)^2 = 0 := by
  let b (i j : ι) := (t-z i)⁻¹ • ((z i-z j)⁻¹ • (x i*x j))
  have rows (i : ι) : ∑ j, b i j = 0 := by
    simp only [b, ← Finset.smul_sum, simple, smul_zero]
  have part (i j : ι) :
      ((t-z i)⁻¹ • x i) * ((t-z j)⁻¹ • x j) = b i j + b j i := by
    by_cases e : i = j
    · subst j
      simp [b,double]
    have ne := sub_ne_zero.mpr (hz.ne e)
    have nn := sub_ne_zero.mpr (Ne.symm (hz.ne e))
    have nt := sub_ne_zero.mpr (reg i)
    have ns := sub_ne_zero.mpr (reg j)
    simp only [b,smul_mul_assoc,mul_smul_comm,smul_smul,mul_comm (x j) (x i),← add_smul]
    congr 1
    field_simp
    ring
  rw [pow_two,Finset.sum_mul]
  simp only [Finset.mul_sum,part,Finset.sum_add_distrib,rows,zero_add]
  rw [Finset.sum_comm]
  simp [rows]

#print axioms cancel
#print axioms straighten
end Symbols
