namespace Endpoint
noncomputable section
open Module
abbrev K := ZMod 2
abbrev F := ZMod 3
abbrev Mat (m l : ℕ) := Matrix (Fin m) (Fin l) K
variable {m l : ℕ}

theorem nullity (a : Mat m l) :
    a.rank + finrank K (LinearMap.ker a.mulVecLin) = l := by
  have h := LinearMap.finrank_range_add_finrank_ker a.mulVecLin
  rw [finrank_fintype_fun_eq_card,Fintype.card_fin] at h
  exact h

def solutions (a : Mat m l) := Nat.card (LinearMap.ker a.mulVecLin)

theorem incidence (a : Mat m l) :
    solutions a * solutions a.transpose * 4^a.rank = 2^(l+m) := by
  have p := nullity a
  have q := nullity a.transpose
  rw [Matrix.rank_transpose] at q
  unfold solutions
  rw [Module.natCard_eq_pow_finrank (K := K) (V := ↥(LinearMap.ker a.mulVecLin)),Module.natCard_eq_pow_finrank (K := K) (V := ↥(LinearMap.ker a.transpose.mulVecLin))]
  rw [Nat.card_eq_fintype_card,ZMod.card,show (4:ℕ) = 2^2 by rfl,←pow_mul,←pow_add,←pow_add]
  congr 1
  omega

theorem signpow (n : ℕ) : (2:F)^n * 2^n = 1 := by
  rw [←mul_pow, show (2:F)*2=1 by decide +kernel, one_pow]

theorem resolved (a : Mat m l) :
    ((2 * 4^l * solutions a * solutions a.transpose : ℕ) : F) = 2^(1+m)*(-1)^l := by
  have h := congrArg (Nat.cast : ℕ → F) (incidence a)
  push_cast at h ⊢
  rw [show (4:F)=1 by decide +kernel,one_pow,mul_one] at h
  rw [show (4:F)=1 by decide +kernel,one_pow,mul_one,mul_assoc,h,pow_add,pow_add,pow_one]
  rw [show (-1:F)=2 by decide +kernel]
  ring

-- A leaf permits any binary incidence matrix with the actual number of components.
-- At a split, the alternate routing joins two loops or splits one into two.
inductive Routing (m : ℕ) : ℕ → ℕ → F → Prop
  | leaf {l : ℕ} (a : Mat m l) :
    Routing m l 0 ((2 * 4^l * solutions a * solutions a.transpose : ℕ) : F)
  | tile {l k n : ℕ} {x y : F} (flip : k = l+1 ∨ l = k+1)
      (straight : Routing m l n x) (bent : Routing m k n y) :
    Routing m l (n+1) (4*x-y)

theorem signed {n : ℕ} {z : F} (h : Routing m l n z) :
    z = 2^(1+m)*(-1)^l*2^n := by
  induction h with
  | leaf a => rw [resolved,pow_zero,mul_one]
  | @tile l k n x y hk _ _ hx hy =>
    have e : (-1:F)^k = -((-1:F)^l) := by
      rcases hk with rfl|rfl <;> simp [pow_succ]
    rw [hx,hy,e,pow_succ (2:F) n]
    rw [show (4:F)=1 by decide +kernel]
    ring

theorem live {n : ℕ} {z : F} (h : Routing m l n z) : z ≠ 0 := by
  rw [signed h]
  have e : (2:F) ≠ 0 := by decide +kernel
  exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ e) (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero))) (pow_ne_zero _ e)

theorem shared_row {Ω : Type} [Fintype Ω] {n : ℕ} (a : Bool → Ω → ℤ)
    (common : ∀ i, a false i = a true i)
    (net : Routing m l n (∑ i, (a false i : F))) :
    ∃ i, ∀ t, a t i ≠ 0 := by
  obtain ⟨i,_,hi⟩ := Finset.exists_ne_zero_of_sum_ne_zero (live net)
  have hn : a false i ≠ 0 := fun h => hi (by rw [h,Int.cast_zero])
  refine ⟨i,?_⟩
  intro t
  cases t
  · exact hn
  · rw [←common]; exact hn

theorem inhabitedRouting (m : ℕ) :
    ∃ z, Routing m 2 1 z ∧ z ≠ 0 := by
  have e := Routing.tile (m:=m) (l:=2) (k:=1) (Or.inr rfl)
    (Routing.leaf 0) (Routing.leaf 0)
  exact ⟨_,e,live e⟩
end
end Endpoint

namespace Endpoint
def dark {I : Type} (p : ℕ) (v : I → ℤ) : Prop := ∀ i, (v i : ZMod p) = 0
def serial {I J : Type} (v : I → ℤ) (w : J → ℤ) (i : I × J) := v i.1 * w i.2

local instance : Fact (Nat.Prime 5) := ⟨by decide +kernel⟩
theorem reset_iff {I J : Type} (v : I → ℤ) (w : J → ℤ)
    (zero : dark 3 v) (i : I) (one : (v i : ZMod 5) ≠ 0) :
    (dark 3 (serial v w) ∧ dark 5 (serial v w)) ↔ dark 5 w := by
  constructor
  · intro h j
    have q := h.2 (i,j)
    simp only [serial,Int.cast_mul] at q
    exact (mul_eq_zero.mp q).resolve_left one
  · intro h
    constructor
    · intro k
      simp only [serial,Int.cast_mul,zero k.1,zero_mul]
    · intro k
      simp only [serial,Int.cast_mul,h k.2,mul_zero]

theorem repeat_nonzero {I J : Type} (v : I → ℤ) (w : J → ℤ) (i : I) (h : v i ≠ 0) :
    (∀ k, serial v w k = 0) ↔ (∀ j, w j = 0) := by
  constructor
  · exact fun g j => (mul_eq_zero.mp (g (i,j))).resolve_left h
  · intro g k
    simp [serial,g]

theorem one_prime {C : Type} (rows : C → Type) (v : (c : C) → rows c → ℤ)
    (put : C → C) (prefixAllowed : C → Prop)
    (ok : ∀ c, prefixAllowed (put c))
    (resets : ∀ c, (dark 3 (v (put c)) ∧ dark 5 (v (put c))) ↔ dark 5 (v c)) :
    (∃ c, prefixAllowed c ∧ dark 3 (v c) ∧ dark 5 (v c)) ↔ ∃ c, dark 5 (v c) := by
  constructor
  · rintro ⟨c,_,_,h⟩
    exact ⟨c,h⟩
  · rintro ⟨c,h⟩
    exact ⟨put c,ok c,(resets c).mpr h⟩

-- Keeping the subspace, never the sum of the branch vectors.
noncomputable section
variable {V A D : Type} [AddCommGroup V] [Module (ZMod 5) V]
abbrev Lin (V : Type) [AddCommGroup V] [Module (ZMod 5) V] := V →ₗ[ZMod 5] V
def step (L : A → D → Lin V) (s : Submodule (ZMod 5) V) (a : A) :=
  ⨆ d, Submodule.map (L a d) s
def branches (L : A → D → Lin V) (s : Set V) (a : A) : Set V := ⋃ d, (L a d) '' s
theorem exact_step (L : A → D → Lin V) (s : Set V) (a : A) :
    step L (Submodule.span (ZMod 5) s) a =
      Submodule.span (ZMod 5) (branches L s a) := by
  simp only [step,branches,Submodule.map_span,Submodule.span_iUnion]
theorem exact_word (L : A → D → Lin V) (s : Set V) (w : List A) :
    w.foldl (step L) (Submodule.span (ZMod 5) s) =
      Submodule.span (ZMod 5) (w.foldl (branches L) s) := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => rw [List.foldl_cons, List.foldl_cons, exact_step,ih]
theorem terminal (L : A → D → Lin V) (s : Set V) (w : List A)
    (cap : V →ₗ[ZMod 5] ZMod 5) :
    (w.foldl (step L) (Submodule.span (ZMod 5) s) ≤ LinearMap.ker cap) ↔
      ∀ v ∈ w.foldl (branches L) s, cap v = 0 := by
  rw [exact_word,Submodule.span_le]
  exact Iff.rfl

theorem finite_cutoff {S : Type} [Fintype S] (f : S → A → S) (start : S)
    (P : S → Prop) (w : List A) (h : P (w.foldl f start)) :
    ∃ v : List A, v.length < Fintype.card S ∧ P (v.foldl f start) := by
  let M : DFA A S := ⟨f,start,{s | P s}⟩
  induction w using WellFounded.induction (measure (List.length (α := A))).wf with
  | h w ih =>
    by_cases hlt : w.length < Fintype.card S
    · exact ⟨w,hlt,h⟩
    obtain ⟨q,a,b,c,hw,_,hb,hq,_,hc⟩ :=
      M.evalFrom_split (s:=start) (x:=w) (le_of_not_gt hlt) rfl
    have e : M.evalFrom start (a++c) = M.evalFrom start w := by
      rw [M.evalFrom_of_append,hq,hc]
    apply ih (a++c)
    · change (a++c).length < w.length
      rw [hw]; simp; grind
    · change P (M.evalFrom start (a++c))
      rw [e]
      exact h

theorem statuses {X Z : Type} [Fintype X] [DecidableEq Z] (r : X → Z) (q : X → Bool) :
   (∃ d : {y // ∃ x, r x = y} → Bool, ∀ x, d ⟨r x,x,rfl⟩ = q x) ↔
      ∀ z, Comp14.forceStatus r q z ≠ .undetermined :=
  (Obelisk.recovery_iff_constant_on_fibres r q).trans
    (Comp14.f16_covers_iff_no_undetermined r q)

end
end Endpoint
