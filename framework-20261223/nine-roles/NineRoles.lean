import PClosure
import Mathlib.LinearAlgebra.LinearIndependent
import Mathlib.LinearAlgebra.Dual
/-! # What can be told of a sign from inside a bank of held things. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027 (chain step 286).
PClosure is primitive-closure/Closure.lean (step 282). A bank: signed things in places. A hit of i on j: if the two are other, what stands at j becomes j times i, in its own place. Nothing is added, nothing is copied.
1. `names`           turn all signs round that t is other to, for any one t. No program sees it: not by comparing, not by "same or opposite", not by multiplying any held things together, and not after any number of hits.
   `a_name`          so if t is other to what stands at k and to nothing else there, the sign at k is only a name.
   `signs_that_are_names`  a pattern of signs is only a name just when each set of held things that adds up to nothing has an even number of them. So a bank has as many real signs as it has places more than its rank. `outside_the_others`: a thing that is no sum of the others has no real sign of its own.
2. `stays_free`, `no_two_alike`, `never_with_both_makers`  a bank that starts free (in meaning together with charge) stays so under all hits. Then no two places ever mean the same, and no thing ever stands beside both its makers. So neither "same or opposite" nor the makers can serve as a reference there, however long it runs.
3. `one_more_act`    the target x hits a thing e that is done with, and then goes on by a, b, c or by c, b, a. The three things d, e, x together tell the two apart.
4. `no_common_way_back`  two banks that differ in more than names, with the same meanings: no list of hits brings both to one bank, up to names. So what restores must know the answer, and the answer stays outside. -/
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
open PrimitiveClosure
namespace NineRoles
variable {G V : Type*} [Group G] (S : Signed G V)

/-! ## 1. Names -/
inductive Look | other (i j : ℕ) | same (i j : ℕ) | one (w : List ℕ) | minus (w : List ℕ)
open Classical in
noncomputable def look : Look → (ℕ → G) → Bool
  | .other i j, s => S.B (S.m (s i)) (S.m (s j)) | .same i j, s => decide (s i = s j)
  | .one w, s => decide ((w.map s).prod = 1) | .minus w, s => decide ((w.map s).prod = S.z)
/-- i hits j, in place -/
def hit (a : ℕ × ℕ) (s : ℕ → G) : ℕ → G := Function.update s a.2 (if S.B (S.m (s a.1)) (S.m (s a.2)) then s a.2 * s a.1 else s a.2)
def rename (t : G) (s : ℕ → G) : ℕ → G := fun i => t * s i * t⁻¹
theorem renamed (t a : G) : t * a * t⁻¹ = if S.B (S.m t) (S.m a) then S.z * a else a := by
  rw [S.swap t a]; split
  · rw [mul_assoc, mul_assoc, mul_inv_cancel, mul_one]
  · rw [mul_assoc, mul_inv_cancel, mul_one]
theorem rename_meaning (t a : G) : S.m (t * a * t⁻¹) = S.m a := by rw [renamed]; split; exacts [S.sign_free a, rfl]
theorem z_mid (t : G) : t * S.z * t⁻¹ = S.z := by rw [S.mid, mul_assoc, mul_inv_cancel, mul_one]
theorem prod_rename (t : G) (s : ℕ → G) : ∀ w : List ℕ, (w.map (rename t s)).prod = t * (w.map s).prod * t⁻¹
  | [] => by simp
  | i :: w => by rw [List.map_cons, List.prod_cons, List.map_cons, List.prod_cons, prod_rename t s w]; simp only [rename]; group
theorem look_rename (t : G) (q : Look) (s : ℕ → G) : look S q (rename t s) = look S q s := by
  cases q with
  | other i j => simp only [look, rename, rename_meaning]
  | same i j => simp only [look, rename]; exact decide_eq_decide.2 ⟨fun h => mul_left_cancel (mul_right_cancel h), fun h => by rw [h]⟩
  | one w => simp only [look]; rw [prod_rename]; exact decide_eq_decide.2 conj_eq_one_iff
  | minus w => simp only [look]; rw [prod_rename]; exact decide_eq_decide.2 ⟨fun h => by rw [← z_mid S t] at h; exact mul_left_cancel (mul_right_cancel h), fun h => by rw [h, z_mid]⟩
theorem hit_rename (t : G) (a : ℕ × ℕ) (s : ℕ → G) : hit S a (rename t s) = rename t (hit S a s) := by
  funext k; simp only [hit, rename, Function.update_apply, rename_meaning]; split
  · split
    · group
    · rfl
  · rfl
/-- **Names.** No program tells a bank from the same bank with its signs turned by any one t, however many hits are done and whatever held things are multiplied together -/
theorem names {R : Type*} (t : G) : ∀ (p : Prog Look (ℕ × ℕ) R) (n : ℕ) (s : ℕ → G), runN (look S) (hit S) n p (rename t s) = runN (look S) (hit S) n p s
  | .say r, n, s => by cases n <;> simp [runN]
  | .ask q k, n, s => by cases n <;> simp only [runN, look_rename] <;> exact names t _ _ s
  | .act a k, 0, s => by simp [runN]
  | .act a k, n + 1, s => by simp only [runN, hit_rename]; exact names t k n _
/-- if t is other to what stands at k and to nothing else, the sign at k is only a name -/
theorem a_name {R : Type*} (t : G) (k : ℕ) (s : ℕ → G) (one : S.B (S.m t) (S.m (s k)) = true) (none : ∀ i, i ≠ k → S.B (S.m t) (S.m (s i)) = false) (p : Prog Look (ℕ × ℕ) R) (n : ℕ) :
    runN (look S) (hit S) n p (Function.update s k (S.z * s k)) = runN (look S) (hit S) n p s := by
  rw [← names S t p n s]; congr 1; funext i; show _ = t * s i * t⁻¹; rw [renamed S]
  by_cases c : i = k
  · subst c; rw [Function.update_self, if_pos one]
  · rw [Function.update_of_ne c, if_neg (by rw [none i c]; simp)]

section Linear
variable {W : Type*} [AddCommGroup W] [Module (ZMod 2) W] (C : W →ₗ[ZMod 2] W →ₗ[ZMod 2] ZMod 2)
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
/-- **Which patterns of signs are only names.** v: what is held; e i = 1: the sign at i is turned. `full`: each yes-or-no question on meanings is asked by some meaning -/
theorem signs_that_are_names (full : ∀ f : Module.Dual (ZMod 2) W, ∃ t, ∀ x, f x = C t x) (v : ι → W) (e : ι → ZMod 2) :
    (∃ t, ∀ i, C t (v i) = e i) ↔ ∀ c : ι → ZMod 2, ∑ i, c i • v i = 0 → ∑ i, c i * e i = 0 := by
  constructor
  · rintro ⟨t, h⟩ c z
    have := congrArg (C t) z; rw [map_sum, map_zero] at this; rw [← this]
    exact Finset.sum_congr rfl fun i _ => by rw [map_smul, smul_eq_mul, h i]
  · intro h
    let L : (ι → ZMod 2) →ₗ[ZMod 2] W := Fintype.linearCombination (ZMod 2) (ZMod 2) v
    let E : Module.Dual (ZMod 2) (ι → ZMod 2) := Fintype.linearCombination (ZMod 2) (ZMod 2) e
    have mem : E ∈ LinearMap.range L.dualMap := by
      rw [LinearMap.range_dualMap_eq_dualAnnihilator_ker, Submodule.mem_dualAnnihilator]
      intro c hc; have := h c (by simpa [L, Fintype.linearCombination_apply] using hc)
      simpa [E, Fintype.linearCombination_apply] using this
    obtain ⟨f, hf⟩ := mem; obtain ⟨t, ht⟩ := full f
    refine ⟨t, fun i => ?_⟩
    have := LinearMap.congr_fun hf (Pi.single i 1)
    rw [← ht]; simpa [L, E, Fintype.linearCombination_apply, LinearMap.dualMap_apply, Pi.single_apply] using this
/-- a thing that is no sum of the others has no real sign of its own -/
theorem outside_the_others (full : ∀ f : Module.Dual (ZMod 2) W, ∃ t, ∀ x, f x = C t x) (v : ι → W) (k : ι) (out : ∀ c : ι → ZMod 2, ∑ i, c i • v i = 0 → c k = 0) : ∃ t, C t (v k) = 1 ∧ ∀ i, i ≠ k → C t (v i) = 0 := by
  obtain ⟨t, h⟩ := (signs_that_are_names C full v fun i => if i = k then 1 else 0).2 fun c z => by simp [out c z]
  exact ⟨t, by rw [h k, if_pos rfl], fun i n => by rw [h i, if_neg n]⟩

/-! ## 2. Free stays free -/
variable (q : W → ZMod 2)
/-- a meaning together with its charge -/
def lift (x : W) : W × ZMod 2 := (x, q x + 1)
theorem lift_add (pol : ∀ x y, q (x + y) = q x + q y + C x y) (x y : W) (h : C x y = 1) : lift q (x + y) = lift q x + lift q y := by
  refine Prod.ext rfl ?_; show q (x + y) + 1 = (q x + 1) + (q y + 1); rw [pol, h]; ring
theorem stays_free (pol : ∀ x y, q (x + y) = q x + q y + C x y) (v : ι → W) (free : LinearIndependent (ZMod 2) (lift q ∘ v)) (i j : ι) (ne : i ≠ j) (h : C (v j) (v i) = 1) : LinearIndependent (ZMod 2) (lift q ∘ Function.update v j (v j + v i)) := by
  rw [Fintype.linearIndependent_iff] at free ⊢
  intro g z
  have e : ∀ k, g k • (lift q ∘ Function.update v j (v j + v i)) k = g k • (lift q ∘ v) k + if k = j then g j • lift q (v i) else 0 := fun k => by
    by_cases c : k = j
    · subst c; simp only [Function.comp, Function.update_self, if_true]; rw [lift_add C q pol _ _ h, smul_add]
    · simp only [Function.comp, Function.update_of_ne c, if_neg c, add_zero]
  rw [Finset.sum_congr rfl fun k _ => e k, Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ j, if_pos (Finset.mem_univ _)] at z
  have f := free (fun k => g k + if k = i then g j else 0) (by
    rw [← z]; rw [Finset.sum_congr rfl fun k _ => add_smul (g k) _ _, Finset.sum_add_distrib]; congr 1
    rw [Finset.sum_eq_single i (fun k _ n => by rw [if_neg n, zero_smul]) fun n => absurd (Finset.mem_univ _) n, if_pos rfl]; rfl)
  have gj : g j = 0 := by have := f j; simpa [ne.symm] using this
  intro k; have := f k; simpa [gj] using this
/-- **No two places ever mean the same** -/
theorem no_two_alike (v : ι → W) (free : LinearIndependent (ZMod 2) (lift q ∘ v)) {i j : ι} (ne : i ≠ j) : v i ≠ v j := fun h => ne (free.injective (by show lift q (v i) = lift q (v j); rw [h]))
/-- **No thing ever stands beside both its makers** -/
theorem never_with_both_makers (pol : ∀ x y, q (x + y) = q x + q y + C x y) (v : ι → W) (free : LinearIndependent (ZMod 2) (lift q ∘ v)) {i j k : ι} (ki : k ≠ i) (kj : k ≠ j) (h : C (v i) (v j) = 1) : v k ≠ v i + v j := fun e => by
  have ij : i ≠ j := fun c => by
    subst c; have p := pol (v i) (v i); have two : ∀ x : ZMod 2, x + x = 0 := by decide
    have vv : v i + v i = 0 := by rw [← two_smul (ZMod 2) (v i), show (2 : ZMod 2) = 0 from rfl, zero_smul]
    have q0 : q 0 = 0 := by have := pol 0 0; rw [add_zero, map_zero, two, zero_add] at this; exact this
    rw [vv, q0, two, zero_add, h] at p; exact zero_ne_one p
  rw [Fintype.linearIndependent_iff] at free
  have l : lift q (v k) = lift q (v i) + lift q (v j) := by rw [e]; exact lift_add C q pol _ _ h
  have f := free (fun x => if x = k ∨ x = i ∨ x = j then 1 else 0) (by
    have s : ∀ x, (if x = k ∨ x = i ∨ x = j then (1 : ZMod 2) else 0) • (lift q ∘ v) x = (if x = k then lift q (v k) else 0) + (if x = i then lift q (v i) else 0) + if x = j then lift q (v j) else 0 := fun x => by
      by_cases a : x = k
      · subst a; simp [ki, kj]
      · by_cases b : x = i
        · subst b; simp [a, ij]
        · by_cases c : x = j
          · subst c; simp [a, b]
          · simp [a, b, c]
    rw [Finset.sum_congr rfl fun x _ => s x]; simp only [Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
    rw [l, add_assoc, ← two_smul (ZMod 2), show (2 : ZMod 2) = 0 from rfl, zero_smul]) k
  simp at f
end Linear

/-! ## 3. One more act -/
/-- the target x has hit e. It goes on by a, b, c or by c, b, a, three that are other to each other. Then d, e, x multiplied together are opposite in the two cases -/
theorem one_more_act (x a b c d e : G) (ab : S.B (S.m a) (S.m b) = true) (bc : S.B (S.m b) (S.m c) = true) (ac : S.B (S.m a) (S.m c) = true) : d * (e * x) * (x * a * b * c) = S.z * (d * (e * x) * (x * c * b * a)) := by
  have h1 := S.swap a b; have h2 := S.swap b c; have h3 := S.swap a c; rw [if_pos ab] at h1; rw [if_pos bc] at h2; rw [if_pos ac] at h3
  have k : a * b * c = S.z * (c * b * a) := by
    rw [h1, mul_assoc, mul_assoc, h3, ← mul_assoc b, S.mid, mul_assoc, ← mul_assoc S.z S.z, S.two, one_mul, ← mul_assoc, h2, mul_assoc]
  calc d * (e * x) * (x * a * b * c) = d * (e * x) * x * (a * b * c) := by simp only [mul_assoc]
    _ = d * (e * x) * x * S.z * (c * b * a) := by rw [k, ← mul_assoc]
    _ = S.z * (d * (e * x) * (x * c * b * a)) := by rw [S.mid]; simp only [mul_assoc]

/-! ## 4. The way back -/
def hits (l : List (ℕ × ℕ)) (s : ℕ → G) : ℕ → G := l.foldl (fun s a => hit S a s) s
theorem hit_keeps (a : ℕ × ℕ) (s t : ℕ → G) (m : ∀ i, S.m (s i) = S.m (t i)) : ∀ i, S.m (hit S a s i) = S.m (hit S a t i) := fun i => by
  simp only [hit, Function.update_apply, m]; split
  · split
    · exact S.made _ _ _ _ (m _) (m _)
    · exact m _
  · exact m _
theorem hit_inj (a : ℕ × ℕ) (ne : a.1 ≠ a.2) (s t : ℕ → G) (m : ∀ i, S.m (s i) = S.m (t i)) (h : hit S a s = hit S a t) : s = t := by
  have off : ∀ i, i ≠ a.2 → s i = t i := fun i n => by have := congrFun h i; simpa only [hit, Function.update_of_ne n] using this
  funext i; by_cases c : i = a.2
  · subst c; have := congrFun h a.2; simp only [hit, Function.update_self, m, off _ ne] at this; split at this
    · exact mul_right_cancel this
    · exact this
  · exact off i c
theorem hits_rename (t : G) : ∀ (l : List (ℕ × ℕ)) (s : ℕ → G), hits S l (rename t s) = rename t (hits S l s)
  | [], _ => rfl
  | a :: l, s => by show hits S l (hit S a (rename t s)) = rename t (hits S l (hit S a s)); rw [hit_rename]; exact hits_rename t l _
theorem hits_inj : ∀ (l : List (ℕ × ℕ)), (∀ a ∈ l, a.1 ≠ a.2) → ∀ s t : ℕ → G, (∀ i, S.m (s i) = S.m (t i)) → hits S l s = hits S l t → s = t
  | [], _, _, _, _, h => h
  | a :: l, ne, s, t, m, h => hit_inj S a (ne a (List.mem_cons_self _ _)) s t m (hits_inj l (fun b hb => ne b (List.mem_cons_of_mem _ hb)) _ _ (hit_keeps S a s t m) h)
/-- **No common way back.** s and s' have the same meanings and differ in more than names. Then no list of hits brings them to one bank, not even up to names. What restores both must know which it was -/
theorem no_common_way_back (l : List (ℕ × ℕ)) (ne : ∀ a ∈ l, a.1 ≠ a.2) (s s' : ℕ → G) (m : ∀ i, S.m (s i) = S.m (s' i)) (real : ∀ t, s' ≠ rename t s) (t : G) : hits S l s' ≠ rename t (hits S l s) := fun h => by
  rw [← hits_rename] at h
  exact real t (hits_inj S l ne s' (rename t s) (fun i => by simp only [rename, rename_meaning]; exact (m i).symm) h)
end NineRoles
open NineRoles
#print axioms names
#print axioms a_name
#print axioms signs_that_are_names
#print axioms outside_the_others
#print axioms stays_free
#print axioms no_two_alike
#print axioms never_with_both_makers
#print axioms one_more_act
#print axioms no_common_way_back
