import Obelisk
import FiniteLaw

namespace RecursiveStorage
open Futures Weights Refinement RecursiveReader OrderMemory RecursiveBias
noncomputable section
set_option autoImplicit false
local notation "A" => false
local notation "B" => true
local notation "E" => RecursiveReader.code

abbrev Tape (d : ℕ) := Fin d → Bool
def cons {d : ℕ} : Bool × Tape d ≃ Tape (d+1) := Fin.consEquiv (fun _ => Bool)
def history : (d : ℕ) → Tape d → Word
  | 0,_ => []
  | d+1,t => E (history d (Fin.tail t)) ++ [t 0]

theorem push (d : ℕ) (a : Bool) (t : Tape d) :
    history (d+1) (cons (a,t)) = E (history d t) ++ [a] := by
  simp [history,cons,Fin.consEquiv]

theorem length (d : ℕ) (t : Tape d) : (history d t).length + 1 = 2^d := by
  induction d with
  | zero => rfl
  | succ d ih =>
    simp only [history,List.length_append,codeLength,List.length_cons,List.length_nil,pow_succ]
    have := ih (Fin.tail t)
    omega

def row (p : Parameter) (d : ℕ) (t : Tape d) := prefixLaw (limitLaw p) (history d t)
def pending (p : Parameter) (a : Bool) (f : W) : W := fun v => expand p f (a::v)

theorem stepRow (p : Parameter) (d : ℕ) (a : Bool) (t : Tape d) (v : Word) :
    row p (d+1) (cons (a,t)) v = (1/2 : ℝ)^(2^d-1) * pending p a (row p d t) v := by
  unfold row prefixLaw pending
  rw [push,List.append_assoc,show [a] ++ v = a::v from rfl]
  have z := mixed p (limitLaw p) (history d t) (a::v)
  rw [← fixed,show (history d t).length = 2^d-1 by have := length d t; omega] at z
  exact z

-- Any row at a pair boundary or with a letter held has the same
-- recurrence once one copy of the repeated symbol has passed.
def Run (p : Parameter) (f : W) : Prop :=
  ∀ (b : Bool) (v : Word), f (b::b::b::v) = m p b / 2 * f (b::v)

theorem runs (p : Parameter) (d : ℕ) (t : Tape d) : Run p (row p d t) := by
  intro b v
  cases d with
  | zero =>
    change limitLaw p (b::b::b::v) = _ * limitLaw p (b::v)
    rw [fixed p]
    simp only [expand,↓reduceIte]
  | succ d =>
    obtain ⟨⟨a,u⟩,rfl⟩ := cons.surjective t
    rw [stepRow,stepRow]
    simp only [pending,expand,↓reduceIte]
    split <;> ring

def Loop (x y : Bool) (r : ℝ) (f : W) : Prop :=
  ∀ v : Word, f (x::y::x::y::x::y::x::y::v) = r * f (x::y::x::y::v)

theorem pendingLoop (p : Parameter) (f : W) (h : Run p f) (a x y : Bool) (ne : x ≠ y) :
    Loop x y (m p y / 8) (pending p a f) := by
  intro v
  have e : (fun z => f (y::y::y::z)) = (fun z => f (y::z) / (2 / m p y)) := by
    funext z
    rw [h y z,div_div_eq_mul_div]
    ring
  have ee : (fun z => f (y::y::y::y::z)) = (fun z => f (y::y::z) / (2 / m p y)) := by
    funext z
    rw [h y (y::z),div_div_eq_mul_div]
    ring
  simp only [pending,expand,ite_eq_right ne.symm]
  split
  · rw [e,scaleExpand,div_div_eq_mul_div]
    ring
  · have ay : a = y := by cases a <;> cases x <;> cases y <;> simp_all
    subst a
    rw [ee,scaleExpand,div_div_eq_mul_div]
    ring

def cycleRate (p : Parameter) (d : ℕ) (x y : Bool) := m p (if d=0 then x else y) / 8

theorem cycles (p : Parameter) (d : ℕ) (t : Tape d) (x y : Bool) (ne : x ≠ y) :
    Loop x y (cycleRate p d x y) (row p d t) := by
  intro v
  cases d with
  | zero =>
    change limitLaw p (x::y::x::y::x::y::x::y::v) = m p x / 8 * limitLaw p (x::y::x::y::v)
    have e : (fun z => limitLaw p (x::x::x::x::z)) =
        (fun z => limitLaw p (x::x::z) / (2 / m p x)) := by
      funext z
      have h := runs p 0 t x (x::z)
      change limitLaw p (x::x::x::x::z) = _ * limitLaw p (x::x::z) at h
      rw [h,div_div_eq_mul_div]
      ring
    rw [fixed p]
    simp only [expand,ite_eq_right ne]
    rw [e,scaleExpand,div_div_eq_mul_div]
    ring
  | succ d =>
    obtain ⟨⟨a,u⟩,rfl⟩ := cons.surjective t
    rw [stepRow,stepRow,pendingLoop p _ (runs p d u) a x y ne v]
    simp only [cycleRate,Nat.succ_ne_zero,↓reduceIte]
    ring

theorem resonance {x y : Bool} {r k : ℝ} {f : W} (loop : Loop x y r f)
    (step : ∀ v : Word, f (x::y::v) = k * f v) (nz : k ≠ 0) (ne : k^2 ≠ r) :
    ∀ v, f v = 0 := by
  intro v
  have e := loop v
  simp only [step] at e
  have z : (k^2-r) * (k^2 * f v) = 0 := by linarith only [e]
  exact (mul_eq_zero.mp ((mul_eq_zero.mp z).resolve_left (sub_ne_zero.mpr ne))).resolve_left
    (pow_ne_zero _ nz)

theorem disentangle (p : Parameter) (bias : p.val ≠ 1/2) (d : ℕ) (f g : W)
    (l : Loop A B (cycleRate p d A B) f) (r : Loop B A (cycleRate p d B A) g)
    (u : ∀ v, m p A * f v + g (B::v) = 0)
    (w : ∀ v, f (A::v) + m p B * g v = 0) :
    (∀ v, f v = 0) ∧ (∀ v, g v = 0) := by
  have neq : cycleRate p d A B ≠ cycleRate p d B A := by
    cases d <;> simp [cycleRate,m] <;> intro e <;> exact bias (by linarith)
  let k := m p A * m p B
  have nz : k ≠ 0 := mul_ne_zero (RecursiveBias.positive p A).ne' (RecursiveBias.positive p B).ne'
  by_cases h : k^2 = cycleRate p d A B
  · have z := resonance r (k:=k) (fun v => by
      unfold k
      linarith only [u (A::v),congrArg (m p A * ·) (w v)]) nz (fun e => neq (h.symm.trans e))
    exact ⟨fun v => (mul_eq_zero.mp (by simpa only [z,add_zero] using u v :
      m p A * f v = 0)).resolve_left (RecursiveBias.positive p A).ne', z⟩
  · have z := resonance l (k:=k) (fun v => by
      unfold k
      linarith only [w (B::v),congrArg (m p B * ·) (u v)]) nz h
    exact ⟨z, fun v => (mul_eq_zero.mp (by simpa only [z,zero_add] using w v :
      m p B * g v = 0)).resolve_left (RecursiveBias.positive p B).ne'⟩

theorem observe (p : Parameter) (d : ℕ) (a b : Bool) (t : Tape d) (v : Word) :
    row p (d+1) (cons (a,t)) (b::E v) =
      ((1/2:ℝ)^(2^d-1) * (1/2)^v.length / 2) *
        (if a=b then m p a * row p d t v else row p d t (a::v)) := by
  have exactRead (f : W) : expand p f (E v) = (1/2:ℝ)^v.length * f v := by
    simpa only [List.append_nil,expand,prefixLaw] using mixed p f v []
  rw [stepRow]
  simp only [pending,expand,exactRead]
  split <;> ring

def blend (p : Parameter) (d : ℕ) (c : Tape d → ℝ) : W :=
  fun v => ∑ t, c t * row p d t v

theorem blendLoop (p : Parameter) (d : ℕ) (c : Tape d → ℝ) (x y : Bool) (ne : x ≠ y) :
    Loop x y (cycleRate p d x y) (blend p d c) := by
  intro v
  unfold blend
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro t _
  rw [cycles p d t x y ne v]
  ring

theorem peel (p : Parameter) (bias : p.val ≠ 1/2) (d : ℕ) (c : Tape (d+1) → ℝ)
    (z : ∀ v, blend p (d+1) c v = 0) (a : Bool) :
    ∀ v, blend p d (fun t => c (cons (a,t))) v = 0 := by
  let f := blend p d (fun t => c (cons (A,t)))
  let g := blend p d (fun t => c (cons (B,t)))
  have eq (b : Bool) (v : Word) := z (b::E v)
  have u (v : Word) : m p A * f v + g (B::v) = 0 := by
    have e := eq A v
    unfold blend at e
    rw [← cons.sum_comp, Fintype.sum_prod_type,Fintype.sum_bool] at e
    simp only [observe,Bool.true_eq_false,↓reduceIte] at e
    apply (mul_eq_zero.mp (show ((1/2:ℝ)^(2^d-1) * (1/2)^v.length / 2) *
      (m p A * f v + g (B::v)) = 0 from ?_)).resolve_left (by positivity)
    simp only [f,g,blend,mul_add,Finset.mul_sum]
    rw [add_comm,← e]
    congr 1 <;> apply Finset.sum_congr rfl <;> intros <;> ring
  have w (v : Word) : f (A::v) + m p B * g v = 0 := by
    have e := eq B v
    unfold blend at e
    rw [← cons.sum_comp, Fintype.sum_prod_type,Fintype.sum_bool] at e
    simp only [observe,Bool.false_eq_true,↓reduceIte] at e
    apply (mul_eq_zero.mp (show ((1/2:ℝ)^(2^d-1) * (1/2)^v.length / 2) *
      (f (A::v) + m p B * g v) = 0 from ?_)).resolve_left (by positivity)
    simp only [f,g,blend,mul_add,Finset.mul_sum]
    rw [add_comm,← e]
    congr 1 <;> apply Finset.sum_congr rfl <;> intros <;> ring
  have h := disentangle p bias d f g (blendLoop p d _ A B (by decide))
    (blendLoop p d _ B A (by decide)) u w
  cases a
  · exact h.1
  · exact h.2

theorem independent (p : Parameter) (bias : p.val ≠ 1/2) (d : ℕ) :
    LinearIndependent ℝ (row p d) := by
  induction d with
  | zero =>
    rw [Fintype.linearIndependent_iff]
    intro c z i
    have e := congrFun z []
    simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply] at e
    rw [Finset.sum_eq_single i] at e
    · exact (mul_eq_zero.mp e).resolve_right ((valid p).2.1 _).ne'
    · exact fun j _ ne => False.elim (ne (Subsingleton.elim _ _))
    · exact fun h => False.elim (h (Finset.mem_univ _))
  | succ d ih =>
    rw [Fintype.linearIndependent_iff] at ih ⊢
    intro c z i
    obtain ⟨⟨a,t⟩,rfl⟩ := cons.surjective i
    have zero (v : Word) : blend p (d+1) c v = 0 := by
      simpa only [blend,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply] using congrFun z v
    apply ih (fun u => c (cons (a,u))) _ t
    funext v
    simpa only [blend,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply] using
      peel p bias d c zero a v

-- Balance both raw clocks by wrapping every history once more.
def balanced (d : ℕ) (t : Tape d) := E (history d t)
def predict (p : Parameter) (d : ℕ) (t : Tape d) :=
  futureLaw (U (raw p)) (balanced d t)
def record (d : ℕ) (t : Tape d) :=
  (play (Native.path 0) (pack (balanced d t)), Elapsed.menu (balanced d t),
    Elapsed.clocks (balanced d t))

theorem count (x : Word) (a : Bool) : (E x).count a = x.length := by
  induction x with
  | nil => rfl
  | cons b x ih => cases a <;> cases b <;> simp [RecursiveReader.code,ih]

theorem same (d : ℕ) (s t : Tape d) : record d s = record d t := by
  refine Prod.ext ((loops _).2.trans (loops _).2.symm) (Prod.ext (Elapsed.sameMenu _ _) ?_)
  change Elapsed.clocks (balanced d s) = Elapsed.clocks (balanced d t)
  rw [Elapsed.sameClocks,List.perm_iff_count]
  intro a
  rw [balanced,balanced,count,count]
  exact Nat.add_right_cancel ((length d s).trans (length d t).symm)

theorem guarded (d : ℕ) (s t : Tape d) :
    ObeliskSearch.SameFuture question (future (pack (balanced d s))) (future (pack (balanced d t))) := by
  have irr : ObeliskSearch.Irredundant question :=
    fun _ j n => ⟨j,rfl,fun e => n (Eq.symm e)⟩
  rw [ObeliskSearch.memory_iff irr]
  exact fun _ => by rw [show future (pack (balanced d s)) = future (pack (balanced d t)) from
    Elapsed.sameMenu _ _]

theorem readCode (p : Parameter) (d : ℕ) (t : Tape d) (v : Word) :
    predict p d t (E v) =
      (1/2:ℝ)^v.length * (row p d t v / limitLaw p (history d t)) := by
  unfold predict balanced
  rw [returnsLaw,encodedFuture]
  simpa only [List.append_nil,expand,prefixLaw,row,futureLaw] using
    mixed p (futureLaw (limitLaw p) (history d t)) v []

theorem rank (p : Parameter) (bias : p.val ≠ 1/2) (d : ℕ) :
    LinearIndependent ℝ (predict p d) := by
  rw [Fintype.linearIndependent_iff]
  intro c z i
  have h := Fintype.linearIndependent_iff.mp (independent p bias d)
  have zero : (∑ t, (c t / limitLaw p (history d t)) • row p d t) = 0 := by
    funext v
    have e := congrFun z (E v)
    simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply,readCode] at e ⊢
    apply (mul_eq_zero.mp (show (1/2:ℝ)^v.length *
      (∑ t, c t / limitLaw p (history d t) * row p d t v) = 0 from ?_)).resolve_left (by positivity)
    rw [Finset.mul_sum,← e]
    apply Finset.sum_congr rfl
    intros
    ring
  exact (div_eq_zero_iff.mp (h _ zero i)).resolve_right ((valid p).2.1 _).ne'

theorem minimum (p : Parameter) (bias : p.val ≠ 1/2) (d : ℕ) :
    (∀ (Z : Type) (tag : Tape d → Z),
      Native.Rec (fun t => (record d t,tag t)) (predict p d) ↔ Function.Injective tag) ∧
    Native.Rec (fun t => (record d t,t)) (predict p d) ∧
    (∀ (Z : Type) [Fintype Z] (tag : Tape d → Z),
      Native.Rec (fun t => (record d t,tag t)) (predict p d) → 2^d ≤ Fintype.card Z) := by
  have exactTag (Z : Type) (tag : Tape d → Z) :
      Native.Rec (fun t => (record d t,tag t)) (predict p d) ↔ Function.Injective tag := by
    unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    exact ⟨fun h s t e => (rank p bias d).injective (h _ _ (Prod.ext (same d s t) e)),
      fun h _ _ e => congrArg _ (h (Prod.mk.inj e).2)⟩
  refine ⟨exactTag,⟨fun z => predict p d z.val.2,fun _ => rfl⟩,?_⟩
  intro Z inst tag h
  simpa only [Tape,Fintype.card_fun,Fintype.card_bool,Fintype.card_fin] using
    Fintype.card_le_of_injective tag ((exactTag Z tag).mp h)

theorem collision (p : Parameter) (bias : p.val ≠ 1/2) (d : ℕ) :
    ¬ Native.Rec (record (d+1)) (predict p (d+1)) := by
  intro h
  have bad := (rank p bias (d+1)).injective
    ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h (fun _ => A) (fun _ => B) (same _ _ _))
  exact Bool.false_ne_true (congrFun bad 0)

theorem hidden (p : Parameter) (bias : p.val ≠ 1/2) (d : ℕ)
    {S : Type} [Fintype S] (c : Tape d → S → ℝ) (b : S → W)
    (h : ∀ t v, predict p d t v = ∑ i, c t i * b i v) :
    2^d ≤ Fintype.card S := by
  let L : (S → ℝ) →ₗ[ℝ] W :=
    { toFun := fun x v => ∑ i, x i * b i v
      map_add' := by intro x y; funext v; simp [add_mul,Finset.sum_add_distrib]
      map_smul' := by intro a x; funext v; simp [mul_assoc,Finset.mul_sum] }
  have e : L ∘ c = predict p d := funext fun t => funext fun v => (h t v).symm
  have indep := LinearIndependent.of_comp L (e.symm ▸ rank p bias d :
    LinearIndependent ℝ (L ∘ c))
  simpa only [Tape,Fintype.card_fun,Fintype.card_bool,Fintype.card_fin,Module.finrank_pi] using
    indep.fintype_card_le_finrank

-- The online predictor. Every level has the same three states.
def odds (p : Parameter) : List Cell → Bool → ℝ
  | [],b => m p b
  | none::s,b => (m p b + odds p s b) / 2
  | some a::s,b => (if a=b then m p a else odds p s a) / (m p a + odds p s a)

theorem contract (h : Word) : 2 * (scan none h).length ≤ h.length := by
  match h with
  | [] => decide
  | [_] => decide +revert
  | a::b::v =>
    have := contract v
    simp only [scan,List.length_cons]
    split
    · omega
    · rw [List.length_cons]; omega

theorem factorize (p : Parameter) (f : W) (h : Word) :
    ∃ c : ℝ, 0 < c ∧ ∀ v : Word, expand p f (h++v) =
      c * expand p (prefixLaw f (scan none h)) (Elapsed.sample (rest none h) ++ v) := by
  match h with
  | [] => exact ⟨1,one_pos,fun _ => (one_mul _).symm⟩
  | [_] => exact ⟨1,one_pos,fun _ => (one_mul _).symm⟩
  | a::b::w =>
    by_cases ab : a=b
    · obtain ⟨c,hc,e⟩ := factorize p f w
      refine ⟨m p a / 2 * c,mul_pos (half_pos (RecursiveBias.positive p a)) hc,fun v => ?_⟩
      simp only [List.cons_append,expand,scan,rest,Elapsed.storeNext,ab,↓reduceIte,e,mul_assoc]
    · obtain ⟨c,hc,e⟩ := factorize p (fun z => f (a::z)) w
      refine ⟨c / 2,half_pos hc,fun v => ?_⟩
      simp only [List.cons_append,expand,scan,rest,Elapsed.storeNext,ite_eq_right ab,e]
      change c * expand p (prefixLaw f (a :: scan none w)) _ / 2 = _
      ring

theorem online (p : Parameter) (d : ℕ) (h : Word) (l : h.length < 2^d) (b : Bool) :
    futureLaw (limitLaw p) h [b] = odds p (live d h) b := by
  induction d generalizing h b with
  | zero =>
    have z : h = [] := List.eq_nil_of_length_eq_zero (by simpa using l)
    subst h
    simp [futureLaw,marginal,(valid p).1,live,odds]
  | succ d ih =>
    have small : (scan none h).length < 2^d := by
      rw [pow_succ] at l
      have := contract h
      omega
    let g := prefixLaw (limitLaw p) (scan none h)
    have pos : 0 < g [] := (valid p).2.1 _
    have q (a : Bool) : odds p (live d (scan none h)) a = g [a] / g [] := by
      rw [← ih _ small]
      simp only [futureLaw,g,prefixLaw,List.append_nil]
    obtain ⟨c,hc,eq⟩ := factorize p (limitLaw p) h
    rw [← fixed] at eq
    have base := eq []
    rw [List.append_nil] at base
    rw [futureLaw,eq,base,mul_div_mul_left _ _ hc.ne',live]
    change expand p g (Elapsed.sample (rest none h) ++ [b]) /
      expand p g (Elapsed.sample (rest none h) ++ []) = _
    cases rest none h with
    | none =>
      simp only [Elapsed.sample,List.nil_append,expand,odds,q]
      field_simp
    | some a =>
      have px : 0 < g [a] := (valid p).2.1 _
      have ma := RecursiveBias.positive p a
      simp only [Elapsed.sample,List.cons_append,List.nil_append,expand,odds,q]
      split <;> field_simp

-- Prediction needs only the finite boundary state, when both the next rate
-- and its update are determined there. No hypothesis about longer tests.
def forecastFrom {S : Type} (update : S → Bool → S) (rate : S → Bool → ℝ) : S → W
  | _,[] => 1
  | s,b::v => rate s b * forecastFrom update rate (update s b) v

theorem finiteCut {f : W} (pos : ∀ h, 0 < f h) {S : Type} [Fintype S]
    (state : Word → S) (update : S → Bool → S) (rate : S → Bool → ℝ)
    (step : ∀ h b, state (h++[b]) = update (state h) b)
    (now : ∀ h b, futureLaw f h [b] = rate (state h) b) :
    Module.Finite ℝ (FiniteLaw.V f) := by
  classical
  have all (v : Word) (h : Word) :
      futureLaw f h v = forecastFrom update rate (state h) v := by
    induction v generalizing h with
    | nil => simp [futureLaw,forecastFrom,(pos h).ne']
    | cons b v ih =>
      rw [forecastFrom,← step,← ih,← now]
      unfold futureLaw
      have e := (pos (h++[b])).ne'
      rw [← show (h++[b])++v = h++(b::v) by simp]
      field_simp
  apply FiniteLaw.finiteFromMixture pos (fun h s => if state h = s then 1 else 0)
    (forecastFrom update rate)
  intro h v
  simp [all v h]

-- Conversion back from the column space to finite signed coordinates.
theorem columnBound (p : Parameter) (bias : p.val ≠ 1/2)
    (fin : Module.Finite ℝ (FiniteLaw.V (U (raw p)))) (d : ℕ) :
    2^(d+1) ≤ Module.finrank ℝ (FiniteLaw.V (U (raw p))) := by
  classical
  let f := U (raw p)
  let R := FiniteLaw.V f
  let : Module.Finite ℝ R := fin
  let B0 := Module.finBasis ℝ R
  let I := Fin (Module.finrank ℝ R)
  let col (v : Word) : R := ⟨FiniteLaw.col f v,FiniteLaw.inV f v⟩
  have has (t : Tape (d+1)) : ∃ h : FiniteLaw.H, FiniteLaw.spelling h = balanced (d+1) t := by
    have len : (balanced (d+1) t).length > 0 := by
      rw [balanced,codeLength,history,List.length_append]
      simp
    cases e : balanced (d+1) t with
    | nil => simp [e] at len
    | cons b v => exact ⟨(b,v),rfl⟩
  choose h eq using has
  let c (t : Tape (d+1)) (i : I) := (B0 i).val (h t) / f (balanced (d+1) t)
  let b (i : I) (v : Word) := B0.repr (col v) i
  have rep (t : Tape (d+1)) (v : Word) : predict p (d+1) t v = ∑ i, c t i * b i v := by
    have e := congrArg (fun z : R => z.val (h t)) (B0.sum_repr (col v))
    simp only [Submodule.coe_sum,SetLike.val_smul,Finset.sum_apply,Pi.smul_apply,smul_eq_mul] at e
    change f (balanced (d+1) t ++ v) / f (balanced (d+1) t) = _
    rw [← eq t]
    change (col v).val (h t) / _ = _
    rw [← e,div_eq_mul_inv,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    simp only [c,b,eq]
    ring
  simpa only [I,R,f,Fintype.card_fin] using hidden p bias (d+1) c b rep

theorem infinite (p : Parameter) (bias : p.val ≠ 1/2) :
    ¬ Module.Finite ℝ (FiniteLaw.V (U (raw p))) := by
  intro fin
  let d := Module.finrank ℝ (FiniteLaw.V (U (raw p)))
  have h : d+1 < 2^(d+1) := Nat.lt_two_pow_self
  have e : 2^(d+1) ≤ d := columnBound p bias fin d
  omega

theorem fairOdds (p : Parameter) (eq : p.val = 1/2) (s : List Cell) (a : Bool) :
    odds p s a = 1/2 := by
  induction s generalizing a with
  | nil => cases a <;> norm_num [odds,m,eq]
  | cons q s ih =>
    cases q with
    | none => cases a <;> norm_num [odds,ih,m,eq]
    | some b => cases b <;> cases a <;> norm_num [odds,ih,m,eq]

theorem dichotomy (p : Parameter) :
    (Module.Finite ℝ (FiniteLaw.V (U (raw p))) ↔ p.val = 1/2) ∧
    (p.val = 1/2 ↔ raw p = fair) ∧
    (raw p = fair ↔ Erases (raw p)) := by
  have e : raw p = fair ↔ Erases (raw p) :=
    (rigid (full p).1 (full p).2 (rivals p)).symm.trans
      (erasure (full p).1 (full p).2 (rivals p))
  have fairIf (q : p.val = 1/2) : raw p = fair := by
    apply determined (full p).1 fairLaw.1
    funext v
    rw [returnsLaw,fairWeight]
    induction v using List.reverseRecOn with
    | nil => norm_num [(valid p).1]
    | append_singleton v b ih =>
      have z := online p v.length v Nat.lt_two_pow_self b
      rw [fairOdds p q,futureLaw,div_eq_iff ((valid p).2.1 v).ne',ih] at z
      rw [z,List.length_append,List.length_singleton,pow_succ]
      ring
  refine ⟨⟨fun fin => Classical.byContradiction fun ne => infinite p ne fin,fun q => ?_⟩,
    ⟨fairIf,fun h => ?_⟩,e⟩
  · rw [fairIf q]
    obtain ⟨_,_,fin,_⟩ := FiniteLaw.fairWitness
    exact fin
  · by_contra bad
    exact biasBreaksErasure p bad (e.mp h)

-- Explicitly recover the tag from the pending cells. The balanced layer is clear.
def cells : (d : ℕ) → Tape d → List Cell
  | 0,_ => []
  | d+1,t => some (t 0) :: cells d (Fin.tail t)

theorem realizes (d : ℕ) (t : Tape d) :
    live d (history d t) = cells d t := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [history,live,(decode _ _).1,(decode _ _).2]
    simpa only [cells,rest,scan,Elapsed.storeNext,List.append_nil] using
      congrArg (some (t 0) :: ·) (ih (Fin.tail t))

theorem stores (d : ℕ) (t : Tape d) :
    live (d+1) (balanced d t) = none :: cells d t := by
  have z := decode (history d t) []
  simp only [List.append_nil,rest,scan] at z
  rw [balanced,live,z.1,z.2,realizes]

-- The same feasible continuations and emission-count probabilities.
def profile (p : Parameter) :=
  (fun h v : Word => 0 < U (raw p) (h++v),
   fun n v => score n (U (raw p)) v / U (raw p) v)

theorem windowProfile (p : Parameter) (n : ℕ) (v : Word) :
    score n (U (raw p)) v / U (raw p) v = chance n v.length := by
  rw [returnsLaw]
  have e := expandedScores p n (limitLaw p) v
  rw [← fixed] at e
  exact (div_eq_iff ((valid p).2.1 _).ne').mpr e

theorem sameProfile (p q : Parameter) : profile p = profile q := by
  apply Prod.ext
  · funext h v
    exact propext (iff_of_true (positiveU (full p).2 _) (positiveU (full q).2 _))
  · funext n v
    exact (windowProfile p n v).trans (windowProfile q n v).symm

def quarter : Parameter := ⟨1/4,by norm_num,by norm_num⟩
def half : Parameter := ⟨1/2,by norm_num,by norm_num⟩

theorem selection :
    ¬ Native.Rec profile raw ∧
    (∀ (Z : Type) (tag : Parameter → Z),
      Native.Rec (fun p => (profile p,tag p)) raw ↔ Function.Injective tag) ∧
    Native.Rec (fun p => (profile p,p.val)) raw := by
  have inj : Function.Injective raw := by
    intro p q h
    apply Subtype.ext
    have eq := congrArg (fun u => U u [B]) h
    simpa only [returnsLaw,marginal,m,↓reduceIte] using eq
  refine ⟨fun e => ?_, fun Z tag => ?_,?_⟩
  · have bad := inj ((Obelisk.recovery_iff_constant_on_fibres _ _).mp e
      quarter half (sameProfile _ _))
    have := congrArg Subtype.val bad
    norm_num [quarter,half] at this
  · unfold Native.Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    exact ⟨fun e _ _ h => inj (e _ _ (Prod.ext (sameProfile _ _) h)),
      fun h _ _ e => congrArg _ (h (Prod.mk.inj e).2)⟩
  · exact ⟨fun z => raw ⟨z.val.2,by obtain ⟨p,h⟩ := z.property; rw [← h]; exact p.property⟩,
      fun _ => rfl⟩

theorem witness :
    Law (raw quarter) ∧ faithful (raw quarter) ∧ Reproduces (U (raw quarter)) ∧
    ¬ Erases (raw quarter) ∧ ¬ Module.Finite ℝ (FiniteLaw.V (U (raw quarter))) ∧
    (∀ d h b, List.length h < 2^d →
      futureLaw (U (raw quarter)) h [b] = odds quarter (live d h) b) ∧
    profile quarter = profile half ∧ raw half = fair := by
  have n : quarter.val ≠ 1/2 := by norm_num [quarter]
  exact ⟨(full quarter).1,(full quarter).2,rivals quarter,biasBreaksErasure quarter n,
    infinite quarter n,fun d h b l => by rw [returnsLaw]; exact online _ d h l b,
    sameProfile _ _,(dichotomy half).2.1.mp rfl⟩
end

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms OrderMemory.rivals
#print axioms RecursiveBias.fixed
#print axioms push
#print axioms length
#print axioms stepRow
#print axioms runs
#print axioms pendingLoop
#print axioms cycles
#print axioms resonance
#print axioms disentangle
#print axioms observe
#print axioms blendLoop
#print axioms peel
#print axioms independent
#print axioms count
#print axioms same
#print axioms guarded
#print axioms readCode
#print axioms rank
#print axioms minimum
#print axioms collision
#print axioms hidden
#print axioms contract
#print axioms factorize
#print axioms online
#print axioms finiteCut
#print axioms columnBound
#print axioms infinite
#print axioms fairOdds
#print axioms dichotomy
#print axioms realizes
#print axioms stores
#print axioms windowProfile
#print axioms sameProfile
#print axioms selection
#print axioms witness
end RecursiveStorage
