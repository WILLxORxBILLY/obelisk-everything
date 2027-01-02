import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Finset.Card
import Mathlib.Order.Bounds.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
The graph optimization argument of Memory.md. We define the chromatic
number by colorings into initial segments of ℕ, including zero for ∅.
The weighted objective is separate from any dynamical realization.
-/
noncomputable section
namespace SelectorGraph
open Classical Finset
variable {V : Type*} [Fintype V] (G : SimpleGraph V)

/-- A proper coloring of the induced subgraph, arbitrary away from U. -/
def Colors (U : Finset V) (m : ℕ) : Prop :=
  ∃ f : V → ℕ, (∀ v ∈ U, f v < m) ∧
    ∀ v ∈ U, ∀ w ∈ U, G.Adj v w → f v ≠ f w

theorem someColors (U : Finset V) : ∃ m, Colors G U m := by
  refine ⟨Fintype.card V,fun x => (Fintype.equivFin V x).val,fun v _ => (Fintype.equivFin V v).isLt,?_⟩
  intro v _ w _ h e
  exact h.ne ((Fintype.equivFin V).injective (Fin.ext e))

def chi (U : Finset V) : ℕ := Nat.find (someColors G U)

theorem colored (U : Finset V) : Colors G U (chi G U) :=
  Nat.find_spec (someColors G U)

theorem chi_le {U : Finset V} {m : ℕ} (h : Colors G U m) : chi G U ≤ m :=
  Nat.find_min' (someColors G U) h

theorem grow (U : Finset V) (v : V) :
    chi G (insert v U) ≤ chi G U + 1 := by
  obtain ⟨f,b,p⟩ := colored G U
  apply chi_le
  refine ⟨fun x => if x = v then chi G U else f x, ?_, ?_⟩
  · intro x hx
    dsimp only
    split
    · exact Nat.lt_succ_self _
    · apply Nat.lt_succ_of_lt
      exact b x ((mem_insert.mp hx).resolve_left ‹x ≠ v›)
  · intro x hx y hy a
    dsimp only
    by_cases ex : x = v
    · have ey : y ≠ v := by rw [← ex]; exact a.ne.symm
      rw [ite_eq_left ex,ite_eq_right ey]
      exact (b y ((mem_insert.mp hy).resolve_left ey)).ne'
    · rw [ite_eq_right ex]
      have xu := (mem_insert.mp hx).resolve_left ex
      by_cases ey : y = v
      · rw [ite_eq_left ey]
        exact (b x xu).ne
      · rw [ite_eq_right ey]
        exact p x xu y ((mem_insert.mp hy).resolve_left ey) a

def missing (U : Finset V) := Fintype.card V - U.card

theorem someDeletion (r : ℕ) :
    ∃ t, ∃ U : Finset V, chi G U ≤ r ∧ missing U = t :=
  ⟨missing (∅ : Finset V), ∅, chi_le G ⟨fun _ => 0,by simp,by simp⟩,rfl⟩

def tau (r : ℕ) := Nat.find (someDeletion G r)

theorem deletion {r : ℕ} :
    ∃ U : Finset V, chi G U ≤ r ∧ missing U = tau G r :=
  Nat.find_spec (someDeletion G r)

theorem tau_le {U : Finset V} {r : ℕ} (h : chi G U ≤ r) : tau G r ≤ missing U :=
  Nat.find_min' (someDeletion G r) ⟨U,h,rfl⟩

/-- One extra deletion can save at most one color, even when r < χ. -/
theorem deficit {r : ℕ} (U : Finset V) (h : chi G U ≤ r) :
    min (chi G univ) r + tau G r ≤ chi G U + missing U := by
  suffices H : ∀ n : ℕ, ∀ S : Finset V, missing S = n → chi G S ≤ r →
      min (chi G univ) r + tau G r ≤ chi G S + n by
    exact H _ U rfl h
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro S hn hc
    have ht := tau_le G hc
    by_cases hs : S = univ
    · subst S
      omega
    by_cases hr : chi G S = r
    · omega
    obtain ⟨x,_,hx⟩ := (ssubset_iff_of_subset (subset_univ S)).mp
      (lt_of_le_of_ne (subset_univ S) hs)
    have hg := grow G S x
    have hm : missing (insert x S) + 1 = n := by
      have hk := card_le_univ (insert x S)
      unfold missing at *
      rw [card_insert_of_notMem hx] at hk ⊢
      omega
    have hi := ih (missing (insert x S)) (by omega) (insert x S) rfl (by omega)
    omega

def weight (L : ℕ) (U : Finset V) := chi G U + L * missing U
def formula (r L : ℕ) := min (chi G univ) r + L * tau G r

theorem penalty {r L : ℕ} (hL : 1 ≤ L) (U : Finset V) (h : chi G U ≤ r) :
    formula G r L + (L-1)*(missing U - tau G r) ≤ weight G L U := by
  have h1 := deficit G U h
  have h2 := tau_le G h
  unfold formula weight
  rw [Nat.mul_sub, Nat.sub_mul, Nat.sub_mul, one_mul, one_mul]
  have h3 := Nat.mul_le_mul_right (missing U) hL
  have h4 := Nat.mul_le_mul_right (tau G r) hL
  have h5 := Nat.mul_le_mul_left (L-1) h2
  rw [Nat.sub_mul,Nat.sub_mul,one_mul,one_mul] at h5
  rw [one_mul] at h3 h4
  omega

theorem lower {r L : ℕ} (hL : 1 ≤ L) (U : Finset V) (h : chi G U ≤ r) :
    formula G r L ≤ weight G L U :=
  (Nat.le_add_right _ _).trans (penalty G hL U h)

theorem attaining {r : ℕ} :
    ∃ U : Finset V, chi G U ≤ r ∧ missing U = tau G r ∧ chi G U = min (chi G univ) r := by
  obtain ⟨U,hu,ht⟩ := deletion G (r:=r)
  have hd := deficit G U hu
  have hsub : chi G U ≤ chi G univ := by
    obtain ⟨f,b,p⟩ := colored G univ
    exact chi_le G ⟨f,fun i _ => b i (mem_univ _),
      fun i _ j _ => p i (mem_univ _) j (mem_univ _)⟩
  exact ⟨U,hu,ht,by omega⟩

theorem optimization (r L : ℕ) (hL : 1 ≤ L) :
    IsLeast {m | ∃ U : Finset V, chi G U ≤ r ∧ weight G L U = m}
      (min (chi G univ) r + L * tau G r) := by
  constructor
  · obtain ⟨U,hu,ht,hc⟩ := attaining G (r:=r)
    exact ⟨U,hu,by rw [weight,hc,ht]⟩
  · rintro m ⟨U,h,rfl⟩
    exact lower G hL U h

/-- An incidence plan declares U constant with colors below m and reserves
a local palette of size b(v) on its complement. Unused slots are allowed. -/
def Plan (r m : ℕ) (U : Finset V) (b : V → ℕ) (H : V → V → ℕ) : Prop :=
  m ≤ r ∧ (∀ v ∉ U, 2 ≤ b v ∧ b v ≤ r) ∧
    (∀ v w, G.Adj v w → H v w ≠ H w v) ∧
    (∀ v ∉ U, ∀ w, G.Adj v w → H v w < b v) ∧
    ∃ f : V → ℕ, (∀ v ∈ U, f v < m) ∧
      (∀ v ∈ U, ∀ w, G.Adj v w → H v w = f v)

theorem plan_colors {r m : ℕ} {U : Finset V} {b : V → ℕ} {H : V → V → ℕ}
    (hp : Plan G r m U b H) : chi G U ≤ m := by
  obtain ⟨_,_,hs,_,f,hf,hc⟩ := hp
  apply chi_le
  refine ⟨f,hf,?_⟩
  intro v hv w hw a
  have h := hs v w a
  rwa [hc v hv w a,hc w hw v a.symm] at h

/-- Extend colors by using the opposite of a neighbor's 0/nonzero test
at crossing edges and by canonically orienting edges outside U. -/
theorem extend {r : ℕ} (hr : 2 ≤ r) {U : Finset V} (h : chi G U ≤ r) :
    ∃ H, Plan G r (chi G U) U (fun _ => 2) H := by
  obtain ⟨f,b,p⟩ := colored G U
  let rank := Fintype.equivFin V
  let H := fun v w => if v ∈ U then f v else if w ∈ U then
    (if f w = 0 then 1 else 0) else (if rank v < rank w then 0 else 1)
  refine ⟨H,h,fun _ _ => ⟨le_rfl,hr⟩,?_,?_,f,b,?_⟩
  · intro v w a
    by_cases hv : v ∈ U <;> by_cases hw : w ∈ U
    · simpa [H,hv,hw] using p v hv w hw a
    · by_cases h0 : f v = 0 <;> simp [H,hv,hw,h0]
    · by_cases h0 : f w = 0
      · simp [H,hv,hw,h0]
      · simp [H,hv,hw,h0,Ne.symm h0]
    · have hrank : rank v ≠ rank w := fun e => a.ne (rank.injective e)
      rcases lt_or_gt_of_ne hrank with hl|hl
      · simp [H,hv,hw,hl,hl.not_gt]
      · simp [H,hv,hw,hl,hl.not_gt]
  · intro v hv w _
    simp only [H,ite_eq_right hv]
    split_ifs <;> decide
  · intro v hv w _
    simp [H,hv]

def planCost (T m : ℕ) (U : Finset V) (b : V → ℕ) :=
  m + ∑ v ∈ univ \ U, b v ^ (T+1)

theorem plan_lower {r m : ℕ} (T : ℕ) {U : Finset V} {b : V → ℕ} {H : V → V → ℕ}
    (hp : Plan G r m U b H) :
    formula G r (2^(T+1)) ≤ planCost T m U b := by
  have hm := plan_colors G hp
  have hl := lower G (L:=2^(T+1)) (Nat.one_le_pow _ _ (by decide)) U (hm.trans hp.1)
  apply hl.trans
  apply Nat.add_le_add hm
  calc
    _ = ∑ _v ∈ univ \ U, (2:ℕ)^(T+1) := by
      rw [sum_const,smul_eq_mul,card_sdiff_of_subset (subset_univ _),card_univ,Nat.mul_comm]
      rfl
    _ ≤ _ := by
      apply sum_le_sum
      intro v hv
      exact Nat.pow_le_pow_left (hp.2.1 v (mem_sdiff.mp hv).2).1 _

/-- Lower bound with arbitrary actual symbol names. U is any set of
constant vertices and b records the occupied counts on its complement.
The only count facts needed are at least two at each remaining vertex,
and that at most r distinct constant symbols occur. -/
theorem release_lower {r : ℕ} (T : ℕ) (U : Finset V) (f b : V → ℕ) (H : V → V → ℕ)
    (ha : ∀ v w, G.Adj v w → H v w ≠ H w v)
    (hu : ∀ v ∈ U, ∀ w, G.Adj v w → H v w = f v)
    (hr : (U.image f).card ≤ r) (hb : ∀ v ∉ U, 2 ≤ b v) :
    formula G r (2^(T+1)) ≤ planCost T (U.image f).card U b := by
  let S := U.image f
  let code := Fintype.equivFin (↥S)
  let g (v : V) := if h : f v ∈ S then (code ⟨f v,h⟩).val else 0
  have hm : chi G U ≤ S.card := by
    apply chi_le
    refine ⟨g,?_,?_⟩
    · intro v hv
      have h : f v ∈ S := mem_image_of_mem f hv
      simp only [g,dite_eq_left h]
      simpa only [Fintype.card_coe] using (code ⟨f v,h⟩).isLt
    · intro v hv w hw a
      have hv' : f v ∈ S := mem_image_of_mem f hv
      have hw' : f w ∈ S := mem_image_of_mem f hw
      simp only [g,dite_eq_left hv',dite_eq_left hw']
      intro he
      have he' : f v = f w := congrArg Subtype.val (code.injective (Fin.ext he))
      exact ha v w a ((hu v hv w a).trans (he'.trans (hu w hw v a.symm).symm))
  apply (lower G (L:=2^(T+1)) (Nat.one_le_pow _ _ (by decide)) U (hm.trans hr)).trans
  apply Nat.add_le_add hm
  calc
    _ = ∑ _v ∈ univ \ U, (2:ℕ)^(T+1) := by
      rw [sum_const,smul_eq_mul,card_sdiff_of_subset (subset_univ _),card_univ,Nat.mul_comm]
      rfl
    _ ≤ _ := sum_le_sum fun v hv => Nat.pow_le_pow_left (hb v (mem_sdiff.mp hv).2) _

/-- Exact optimum of the declared palette reservation objective. -/
theorem plan_optimization {r : ℕ} (hr : 2 ≤ r) (T : ℕ) :
    IsLeast {n | ∃ m U b H, Plan G r m U b H ∧ planCost T m U b = n}
      (min (chi G univ) r + 2^(T+1)*tau G r) := by
  constructor
  · obtain ⟨U,hu,ht,hc⟩ := attaining G (r:=r)
    obtain ⟨H,hH⟩ := extend G hr hu
    refine ⟨chi G U,U,fun _ => 2,H,hH,?_⟩
    unfold missing at ht
    rw [planCost,sum_const,smul_eq_mul,card_sdiff_of_subset (subset_univ _),card_univ,
        ht,hc,Nat.mul_comm]
  · rintro n ⟨m,U,b,H,hp,rfl⟩
    exact plan_lower G T hp

/-- At a minimum deletion set no outside vertex can accidentally be
constant on any legal palette symbol. -/
theorem forced_split {r m : ℕ} {U : Finset V} {b : V → ℕ} {H : V → V → ℕ}
    (hp : Plan G r m U b H) (ht : missing U = tau G r) (x : V) (hx : x ∉ U)
    (a : ℕ) (ha : a < r) : ∃ y, G.Adj x y ∧ H x y ≠ a := by
  by_contra! bad
  obtain ⟨hm,_,hneq,_,f,hf,hc⟩ := hp
  let g (v : V) := if v = x then a else f v
  have eq (v : V) (hv : v ∈ insert x U) : g v < r ∧
      ∀ w, G.Adj v w → H v w = g v := by
    rcases mem_insert.mp hv with h|h
    · subst v
      simpa [g] using And.intro ha (bad : ∀ y, G.Adj x y → H x y = a)
    · have hn : v ≠ x := fun e => hx (e ▸ h)
      simp only [g,ite_eq_right hn]
      exact ⟨lt_of_lt_of_le (hf v h) hm,hc v h⟩
  have hi : chi G (insert x U) ≤ r := by
    apply chi_le
    refine ⟨g,fun v hv => (eq v hv).1,?_⟩
    intro v hv w hw h
    rw [← (eq v hv).2 w h, ← (eq w hw).2 v h.symm]
    exact hneq v w h
  have hj := tau_le G hi
  have hk := card_le_univ (insert x U)
  unfold missing at ht hj
  rw [card_insert_of_notMem hx] at hj hk
  omega

end SelectorGraph
#print axioms SelectorGraph.deficit
#print axioms SelectorGraph.penalty
#print axioms SelectorGraph.lower
#print axioms SelectorGraph.attaining
#print axioms SelectorGraph.optimization
#print axioms SelectorGraph.extend
#print axioms SelectorGraph.plan_lower
#print axioms SelectorGraph.plan_optimization
#print axioms SelectorGraph.release_lower
#print axioms SelectorGraph.forced_split
