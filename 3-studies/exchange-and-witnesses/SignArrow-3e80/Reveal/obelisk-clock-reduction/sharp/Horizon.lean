import ClockReduction
import Obelisk.Recovery
noncomputable section
open Module LinearMap Submodule
open scoped InnerProductSpace
namespace Sharp
abbrev Op (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] := Module.End ℂ H
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable {κ : Type} [Fintype κ]
-- Scalar data of the divided difference of the squarefree spectral polynomial.
structure FilterData (κ : Type) [Fintype κ] (n : ℕ) where
  val : κ → ℂ
  b : ℕ → κ → ℂ
  c : ℕ → ℂ
  start : ∀ k, b 0 k = 1
  recur : ∀ i k, b (i+1) k = b i k * val k + c i
  off : ∀ k l, k ≠ l → ∑ i ∈ Finset.range (n+1), val k ^ (n-i) * b i l = 0
  diag : ∀ k, ∑ i ∈ Finset.range (n+1), val k ^ (n-i) * b i k ≠ 0
variable {n : ℕ}
structure Frame (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (D : FilterData κ n) where
  U : Op H
  E : κ → Op H
  iso : ∀ x y, ⟪U x,U y⟫_ℂ = ⟪x,y⟫_ℂ
  sum : ∀ x, ∑ k, E k x = x
  par : ∀ x y, ⟪x,y⟫_ℂ = ∑ k, ⟪E k x,E k y⟫_ℂ
  left : ∀ k x, E k (U x) = D.val k • E k x
  right : ∀ k x, U (E k x) = D.val k • E k x
variable {D : FilterData κ n} (F : Frame H D)

def v (x : H) (i : ℕ) := ∑ k, D.b i k • F.E k x
lemma initial (x) : v F x 0 = x := by simp [v,D.start,F.sum]
lemma next (x i) : v F x (i+1) = F.U (v F x i) + D.c i • x := by
  simp [v,D.recur,map_sum,map_smul,F.right,add_smul,mul_smul,Finset.sum_add_distrib,
    ← Finset.smul_sum,F.sum]
lemma leftPow (k x m) : F.E k ((F.U^m) x) = D.val k ^ m • F.E k x := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ',mul_apply_eq_comp,F.left,ih,← mul_smul,← pow_succ']
lemma isop (m : ℕ) (x y) : ⟪(F.U^m) x,(F.U^m) y⟫_ℂ = ⟪x,y⟫_ℂ := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ',mul_apply_eq_comp,mul_apply_eq_comp,F.iso,ih]

def Mixed (P Q : Op H) (x : H) (gap : ℕ) :=
  ∀ a t : ℕ, gap ≤ t → a + t ≤ n → Q ((F.U^t) (P ((F.U^a) x))) = 0
lemma extend {P Q x gap} (h : Mixed F P Q x gap) (j a t : ℕ) (u : gap ≤ t)
    (w : j+a+t ≤ n) : Q ((F.U^t) (P ((F.U^a) (v F x j)))) = 0 := by
  induction j generalizing a with
  | zero => rw [initial]; exact h a t u (by omega)
  | succ j ih =>
    rw [next,map_add,map_smul,← mul_apply_eq_comp (F.U^a) F.U,← pow_succ,map_add,map_add,map_add,
      ih (a+1) (by omega),zero_add,map_smul,map_smul,map_smul,h a t u (by omega),smul_zero]

def wave (P : Op H) (x : H) := ∑ i ∈ Finset.range (n+1), (F.U^(n-i)) (P (v F x i))
variable [FiniteDimensional ℂ H]
lemma half {P Q x gap} (hq : star Q = Q) (h : Mixed F P Q x gap)
    (i j : ℕ) (ij : j+gap ≤ i) (b : i ≤ n) :
    ⟪(F.U^(n-i)) (Q (v F x i)),(F.U^(n-j)) (P (v F x j))⟫_ℂ = 0 := by
  have e := extend F h j 0 (i-j) (by omega) (by omega)
  rw [pow_zero,one_apply_eq_self] at e
  have q : adjoint Q = Q := (star_eq_adjoint _).symm.trans hq
  rw [show n-j = (n-i)+(i-j) by omega,pow_add,mul_apply_eq_comp,isop,
    ← adjoint_inner_right,q]
  simp [e]
lemma perp {P Q x} (hp : star P = P) (hq : star Q = Q)
    (a : Mixed F P Q x 0) (b : Mixed F Q P x 1) :
    ⟪wave F Q x,wave F P x⟫_ℂ = 0 := by
  rw [wave,wave,sum_inner]
  apply Finset.sum_eq_zero
  intro i hi
  rw [inner_sum]
  apply Finset.sum_eq_zero
  intro j hj
  rw [Finset.mem_range] at hi hj
  by_cases e : j ≤ i
  · exact half F hq a i j (by omega) (by omega)
  rw [← inner_conj_symm,half F hp b j i (by omega) (by omega),map_zero]

def weight (D : FilterData κ n) (k) := ∑ i ∈ Finset.range (n+1), D.val k ^ (n-i) * D.b i k
omit [FiniteDimensional ℂ H] in
lemma focus (P : Op H) (x k) :
    F.E k (wave F P x) = weight D k • F.E k (P (F.E k x)) := by
  simp only [wave,v,map_sum,leftPow,map_smul,mul_comm (D.b _ _) (D.val _ ^ _),smul_smul]
  rw [Finset.sum_comm,Finset.sum_eq_single k]
  · rw [weight,Finset.sum_smul]
  · intro l _ ne
    rw [← Finset.sum_smul,D.off k l (Ne.symm ne),zero_smul]
  · simp

structure Gate (F : Frame H D) where
  A : Op H
  herm : star A = A
  level : κ → ℝ
  pos : ∀ k, 0 ≤ level k
  compress : ∀ k x, F.E k (A (F.E k x)) = (level k : ℂ) • F.E k x
  dark : ∀ k, level k = 0 → ∀ x, A (F.E k x) = 0

def mode (x : H) (k : κ) := weight D k • F.E k x
lemma resolve (P : Gate F) (x : H) (k) :
    F.E k (wave F P.A x) = (P.level k : ℂ) • mode F x k := by
  rw [focus,P.compress,mode,smul_comm]
theorem separate (P Q : Gate F) {x}
    (a : Mixed F P.A Q.A x 0) (b : Mixed F Q.A P.A x 1) (k : κ) :
    P.A (F.E k x) = 0 ∨ Q.A (F.E k x) = 0 := by
  have z := perp F P.herm Q.herm a b
  rw [F.par] at z
  have u : ∑ j, Q.level j * (P.level j * ‖mode F x j‖ ^ 2) = 0 := by
    apply Complex.ofReal_injective
    simp only [Complex.ofReal_sum, Complex.ofReal_mul, Complex.ofReal_pow,Complex.ofReal_zero]
    simp only [resolve,inner_smul_left,inner_smul_right,Complex.conj_ofReal,
      inner_self_eq_norm_sq_to_K,mul_left_comm] at z ⊢
    exact z
  have t := (Finset.sum_eq_zero_iff_of_nonneg
    (fun j _ => mul_nonneg (Q.pos j) (mul_nonneg (P.pos j) (sq_nonneg ‖mode F x j‖)))).mp u k
    (Finset.mem_univ _)
  rcases mul_eq_zero.mp t with h|h
  · exact Or.inr (Q.dark k h x)
  rcases mul_eq_zero.mp h with h|h
  · exact Or.inl (P.dark k h x)
  have m : mode F x k = 0 := by simpa using h
  have y : F.E k x = 0 := (smul_eq_zero.mp m).resolve_left (D.diag k)
  simp [y]

theorem split (P Q : Gate F) {x}
    (a : Mixed F P.A Q.A x 0) (b : Mixed F Q.A P.A x 1) :
    ∃ y z : H, x = y + z ∧ (∀ j : ℕ, P.A ((F.U ^ j) y) = 0) ∧
      (∀ j : ℕ, Q.A ((F.U ^ j) z) = 0) := by
  classical
  let y := fun k => if P.A (F.E k x) = 0 then F.E k x else 0
  let z := fun k => if P.A (F.E k x) = 0 then 0 else F.E k x
  have e (k j) : (F.U ^ j) (F.E k x) = D.val k ^ (j : ℕ) • F.E k x := by
    induction j with
    | zero => simp
    | succ j ih => rw [pow_succ',mul_apply_eq_comp,ih,map_smul,F.right,← mul_smul,pow_succ]
  refine ⟨∑ k, y k, ∑ k, z k, ?_, ?_, ?_⟩
  · rw [← Finset.sum_add_distrib]
    exact (F.sum x).symm.trans (Finset.sum_congr rfl fun k _ => by
      by_cases h : P.A (F.E k x) = 0 <;> simp [y,z,h])
  · intro j
    rw [map_sum,map_sum]
    exact Finset.sum_eq_zero fun k _ => by
      by_cases h : P.A (F.E k x) = 0 <;> simp [y,h,e]
  · intro j
    rw [map_sum,map_sum]
    apply Finset.sum_eq_zero
    intro k _
    by_cases h : P.A (F.E k x) = 0
    · simp [z,h]
    simp [z,h,e,(separate F P Q a b k).resolve_left h]

#print axioms Sharp.focus
#print axioms Sharp.perp
#print axioms Sharp.separate
#print axioms Sharp.split
#print axioms Obelisk.recovery_iff_constant_on_fibres
end Sharp
namespace Sharp
open Module LinearMap Submodule
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable {ι : Type}
def prod (T : ι → Op H) : List ι → Op H
| [] => 1
| a::w => prod T w * T a
def hit (p : ι → Prop) (w : List ι) := ∃ a ∈ w, p a

def avoid (T : ι → Op H) (p : ι → Prop) : ℕ → Submodule ℂ H
| 0 => ⊤
| n+1 => (⨅ a, ⨅ (_ : p a), ker (T a)) ⊓ ⨅ a, (avoid T p n).comap (T a)

variable (T : ι → Op H) (p : ι → Prop)
lemma step {n x} : x ∈ avoid T p (n+1) ↔
    (∀ a, p a → T a x = 0) ∧ ∀ a, T a x ∈ avoid T p n := by simp [avoid]

lemma finite {n x} : x ∈ avoid T p n ↔
    ∀ w, List.length w ≤ n → hit p w → prod T w x = 0 := by
  induction n generalizing x with
  | zero => simp [avoid,hit]
  | succ n ih =>
    rw [step]
    constructor
    · rintro ⟨a,b⟩ w h ⟨i,hi,r⟩
      cases w with
      | nil => simp at hi
      | cons j w =>
        change prod T w (T j x) = 0
        rcases List.mem_cons.mp hi with e|e
        · subst i; rw [a j r,map_zero]
        exact (ih.mp (b j)) w (Nat.le_of_succ_le_succ h) ⟨i,e,r⟩
    · intro h
      constructor
      · exact fun a ha => h [a] (by simp) ⟨a,by simp,ha⟩
      intro a
      apply ih.mpr
      rintro w hw ⟨i,hi,r⟩
      exact h (a::w) (Nat.succ_le_succ hw) ⟨i,List.mem_cons_of_mem _ hi,r⟩

lemma down (n) : avoid T p (n+1) ≤ avoid T p n :=
  fun _ h => (finite T p).mpr fun w e => (finite T p).mp h w (e.trans (Nat.le_succ n))

variable [FiniteDimensional ℂ H]
lemma stable (r) (d : finrank ℂ H ≤ r) : avoid T p r ≤ avoid T p (r+1) := by
  have drop (n) (h : ¬ avoid T p n ≤ avoid T p (n+1)) :
      finrank ℂ (avoid T p n) + n ≤ r := by
    induction n with
    | zero => rw [Nat.add_zero]; exact (Submodule.finrank_le _).trans d
    | succ n ih =>
      have g : ¬ avoid T p n ≤ avoid T p (n+1) := by
        intro z
        apply h
        intro x hx
        obtain ⟨u,v⟩ := (step T p).mp hx
        exact (step T p).mpr ⟨u,fun a => z (v a)⟩
      have := Submodule.finrank_lt_finrank_of_lt (lt_of_le_not_ge (down T p n) g)
      specialize ih g
      omega
  by_contra e
  have := drop r e
  have z : finrank ℂ (avoid T p r) = 0 := by omega
  exact e ((Submodule.finrank_eq_zero.mp z).le.trans bot_le)

theorem forever {r x} (d : finrank ℂ H ≤ r) (h : x ∈ avoid T p r) :
    ∀ w, hit p w → prod T w x = 0 := by
  intro w
  induction w generalizing x with
  | nil => simp [hit]
  | cons a w ih =>
    obtain ⟨u,v⟩ := (step T p).mp (stable T p r d h)
    rintro ⟨j,m,k⟩
    change prod T w (T a x) = 0
    rcases List.mem_cons.mp m with f|f
    · subst j; rw [u a k,map_zero]
    exact ih (v a) ⟨j,f,k⟩

variable {κ : Type} [Fintype κ] {n : ℕ} {D : FilterData κ n}
variable (q : ι → Prop) (F : Frame H D) (P Q : Gate F)

omit [FiniteDimensional ℂ H] in
lemma blanks (o : ι) (e : T o = F.U) (j : ℕ) (w) (x : H) :
    prod T (List.replicate j o ++ w) x = prod T w ((F.U^j) x) := by
  induction j generalizing x with
  | zero => simp
  | succ j ih =>
    rw [List.replicate_succ,List.cons_append,prod,mul_apply_eq_comp,e,ih,pow_succ,mul_apply_eq_comp]

lemma ordered {x r} (dim : n+1 ≤ r) (o u v : ι)
    (eo : T o = F.U) (eu : T u = F.U * P.A) (ev : T v = F.U * Q.A)
    (pu : p u) (qv : q v)
    (tests : ∀ w, List.length w ≤ r → hit p w → hit q w → prod T w x = 0) :
    Mixed F P.A Q.A x 1 := by
  intro a t l h
  cases t with
  | zero => omega
  | succ t =>
    let w := List.replicate a o ++ u :: (List.replicate t o ++ [v])
    have m : prod T w x = 0 :=
      tests w (by simp [w]; omega) ⟨u,by simp [w],pu⟩ ⟨v,by simp [w],qv⟩
    unfold w at m
    rw [blanks T F o eo,prod,mul_apply_eq_comp,eu,mul_apply_eq_comp,
      blanks T F o eo,prod,mul_apply_eq_comp,prod,one_apply_eq_self,ev,mul_apply_eq_comp,
      ← mul_apply_eq_comp (F.U^t) F.U,← pow_succ] at m
    have j : Function.Injective F.U := by
      intro b c g
      apply sub_eq_zero.mp
      apply (inner_self_eq_zero (𝕜 := ℂ)).mp
      rw [← F.iso,map_sub,g,sub_self]
      simp
    exact j (m.trans (map_zero F.U).symm)

theorem bondSeparation {x r} (d : finrank ℂ H ≤ r) (dim : n+1 ≤ r)
    (o u v w : ι) (eo : T o = F.U) (eu : T u = F.U * P.A) (ev : T v = F.U * Q.A)
    (ew : T w = F.U * (Q.A * P.A)) (pu : p u) (qv : q v) (pw : p w) (qw : q w)
    (base : ∀ a, ¬ p a → ¬ q a → T a = F.U)
    (killA : ∀ a, p a → ∀ y, P.A y = 0 → T a y = 0)
    (killB : ∀ a, q a → ¬ p a → ∀ y, Q.A y = 0 → T a y = 0)
    (tests : ∀ l, List.length l ≤ r → hit p l → hit q l → prod T l x = 0) :
    ∃ y z : H, x = y+z ∧ (∀ l, hit p l → prod T l y = 0) ∧
      (∀ l, hit q l → prod T l z = 0) := by
  have pq : Mixed F P.A Q.A x 0 := by
    intro a t _ ht
    by_cases e : t = 0
    · subst t
      let l := List.replicate a o ++ [w]
      have h := tests l (by simp [l]; omega) ⟨w,by simp [l],pw⟩ ⟨w,by simp [l],qw⟩
      unfold l at h
      rw [blanks T F o eo,prod,mul_apply_eq_comp,prod,one_apply_eq_self,ew,mul_apply_eq_comp,
        mul_apply_eq_comp] at h
      rw [pow_zero,one_apply_eq_self]
      apply (inner_self_eq_zero (𝕜 := ℂ)).mp
      rw [← F.iso,h]
      simp
    exact ordered T p q F P Q dim o u v eo eu ev pu qv tests a t (by omega) ht
  have qp := ordered T q p F Q P dim o v u eo ev eu qv pu (x := x)
    (fun l h f g => tests l h g f)
  obtain ⟨y,z,e,hy,hz⟩ := Sharp.split F P Q pq qp
  subst x
  have sep (l : List ι) (h : hit p l ∨ hit q l) :
      (hit p l ∧ prod T l y = 0) ∨ (hit q l ∧ prod T l z = 0) := by
    suffices g : ∀ j : ℕ, (hit p l ∧ prod T l ((F.U^j) y) = 0) ∨
        (hit q l ∧ prod T l ((F.U^j) z) = 0) by simpa using g 0
    induction l with
    | nil => simp [hit] at h
    | cons a l ih =>
      intro j
      rw [prod,mul_apply_eq_comp,mul_apply_eq_comp]
      by_cases ha : p a
      · exact Or.inl ⟨⟨a,by simp,ha⟩,by rw [killA a ha _ (hy j),map_zero]⟩
      by_cases hb : q a
      · exact Or.inr ⟨⟨a,by simp,hb⟩,by rw [killB a hb ha _ (hz j),map_zero]⟩
      rw [base a ha hb,← mul_apply_eq_comp F.U (F.U^j),← mul_apply_eq_comp F.U (F.U^j),← pow_succ']
      simp [hit,ha,hb] at h ⊢
      simpa [hit] using ih h (j+1)
  refine ⟨y,z,rfl,forever T p d ((finite T p).mpr ?_),forever T q d ((finite T q).mpr ?_)⟩
  · intro l h hp
    rcases sep l (.inl hp) with u1|⟨hq,g⟩
    · exact u1.2
    simpa [g] using tests l h hp hq
  · intro l h hq
    rcases sep l (.inr hq) with ⟨hp,g⟩|u1
    · simpa [g] using tests l h hp hq
    exact u1.2
#print axioms Sharp.bondSeparation
#print axioms Sharp.stable
#print axioms Sharp.ordered
#print axioms Sharp.forever
end Sharp

-- At a shortest successful path, a suffix at position j kills every
-- earlier arrival. These separating suffixes certify the return budget.
namespace ReturnBudget
open Module
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [FiniteDimensional ℂ H]

theorem visits {s : ℕ} (entry : Fin s → H) (suffix : Fin s → Sharp.Op H)
    (live : ∀ i, suffix i (entry i) ≠ 0)
    (splice : ∀ i j, j < i → suffix i (entry j) = 0) :
    s ≤ finrank ℂ H := by
  classical
  have h : LinearIndependent ℂ entry := by
    rw [Fintype.linearIndependent_iff]
    intro c e i
    by_contra ni
    let W := Finset.univ.filter fun j => c j ≠ 0
    have ne : W.Nonempty := ⟨i,by simp [W,ni]⟩
    let k := W.max' ne
    have nk : c k ≠ 0 := (Finset.mem_filter.mp (W.max'_mem ne)).2
    have a := congrArg (suffix k) e
    rw [map_sum,map_zero,Finset.sum_eq_single k] at a
    · rw [map_smul] at a
      exact (live k) ((smul_eq_zero.mp a).resolve_left nk)
    · intro j _ nj
      by_cases z : c j = 0
      · rw [z,zero_smul,map_zero]
      have l : j ≤ k := Finset.le_max' W j (by simp [W,z])
      rw [map_smul,splice _ _ (lt_of_le_of_ne l nj),smul_zero]
    · simp
  simpa using h.fintype_card_le_finrank

theorem ticks {r d s : ℕ} (entry : Fin s → H) (suffix : Fin s → Sharp.Op H)
    (live : ∀ i, suffix i (entry i) ≠ 0)
    (splice : ∀ i j, j < i → suffix i (entry j) = 0)
    (capacity : r + finrank ℂ H ≤ d) : 1 + 2*r + 2*s ≤ 2*d+1 := by
  have := visits entry suffix live splice
  omega
#print axioms visits
#print axioms ticks
end ReturnBudget
namespace Small
abbrev Site := Fin 6
abbrev Slot := Fin 12
def label : Bool → Slot → Site
| false => ![0,1,2,1,0,5,4,3,2,3,4,5]
| true => ![0,1,2,1,0,5,4,3,2,3,4,5]
def tick : Bool → Slot → Slot
| false => ![1,2,3,0,5,6,7,8,9,10,11,4]
| true => fun i => i+1
def orbit (b) (i) (t : ℕ) := label b ((tick b)^[t] i)
def trapped (b : Bool) := ∃ c : Site, ∀ j : Fin 12,
  let v := orbit b 0 j.val
  v = c ∨ v = c+1 ∨ v = c+5
instance (b) : Decidable (trapped b) := by unfold trapped; infer_instance
theorem geometry : ∀ b i, label b (tick b i) = label b i+1 ∨ label b (tick b i) = label b i+5 :=
  by decide +kernel
theorem reversible : ∀ b i j, tick b i = tick b j → i = j := by decide +kernel
theorem capacity : ∀ b v, ((List.finRange 12).filter (fun i => label b i == v)).length = 2 :=
  by decide +kernel
theorem fair : ∀ b i, ∀ c : Site, ∃ t : Fin 7, orbit b i t.val ≠ c ∧ orbit b i t.val ≠ c+1 :=
  by decide +kernel
theorem outcome : trapped false ∧ ¬ trapped true := by decide +kernel
theorem repeats : (tick false)^[4] 0 = 0 := by decide +kernel
def move (b : Bool) (n : ℕ) : Bool :=
  decide ((orbit b 0 n).val/2 = (orbit b 0 (n+1)).val/2)
def obs (n : ℕ) (b : Bool) := (List.range n).map (move b)
theorem delay : obs 4 false = obs 4 true ∧ obs 5 false ≠ obs 5 true := by decide +kernel
theorem minimum {B : Type} (r : Bool → B) :
    (∃ decode : {y // ∃ x, (obs 4 x,r x) = y} → Bool,
      ∀ x, decode ⟨(obs 4 x,r x),x,rfl⟩ = x) ↔ r false ≠ r true := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x => (obs 4 x,r x)) (fun x => x)]
  constructor
  · intro h e
    exact Bool.false_ne_true (h false true (Prod.ext delay.1 e))
  · intro h x y e
    have g := congrArg Prod.snd e
    cases x <;> cases y
    · rfl
    · exact False.elim (h g)
    · exact False.elim (h g.symm)
    · rfl
theorem attained : move false 4 ≠ move true 4 := by decide +kernel

#print axioms geometry
#print axioms reversible
#print axioms capacity
#print axioms fair
#print axioms outcome
#print axioms repeats
#print axioms delay
#print axioms minimum
#print axioms attained
end Small
#print axioms Sharp.initial
#print axioms Sharp.next
#print axioms Sharp.leftPow
#print axioms Sharp.isop
#print axioms Sharp.extend
#print axioms Sharp.half
#print axioms Sharp.resolve
#print axioms Sharp.step
#print axioms Sharp.finite
#print axioms Sharp.down
#print axioms Sharp.blanks
