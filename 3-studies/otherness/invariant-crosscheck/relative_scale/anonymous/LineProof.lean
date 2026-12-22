import Obelisk
import PrevReconstruct
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Instances.Rat
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.Derivative

namespace Anonymous
open Filter Topology Polynomial
noncomputable section

def NS (x : ℚ) := ∃ r : ℚ, r ≠ 0 ∧ x = r^2

theorem ns_pos {x : ℚ} (h : NS x) : 0 < x := by
  obtain ⟨r,n,rfl⟩ := h
  exact sq_pos_of_ne_zero n

theorem ns_mul {x y : ℚ} (hx : NS x) (hy : NS y) : NS (x*y) := by
  obtain ⟨r,n,rfl⟩ := hx
  obtain ⟨s,m,rfl⟩ := hy
  exact ⟨r*s,mul_ne_zero n m,(mul_pow r s 2).symm⟩

theorem ns_cancel {x y : ℚ} (hx : NS x) : NS (x*y) ↔ NS y := by
  refine ⟨?_,ns_mul hx⟩
  obtain ⟨r,n,rfl⟩ := hx
  rintro ⟨s,m,e⟩
  refine ⟨s/r,div_ne_zero m n,?_⟩
  rw [div_pow,← e,mul_comm,mul_div_cancel_right₀ _ (pow_ne_zero _ n)]

/- A polynomial with a simple zero can be made negative, avoiding any
   finite exceptional set. At a double zero the sign of its next factor matters. -/
theorem choose_side (p : ℚ[X]) (n : p.eval 0 ≠ 0)
    {L : ℚ → Prop} (ok : ∀ᶠ t in 𝓝[≠] (0:ℚ), L t) :
    ∃ t, L t ∧ t * p.eval t < 0 := by
  rcases lt_or_gt_of_ne n with neg|pos
  · have ev := p.continuousAt.eventually_lt continuousAt_const neg
    have both := (ok.filter_mono (nhdsGT_le_nhdsNE 0)).and (ev.filter_mono nhdsWithin_le_nhds)
    have gt : ∀ᶠ t in 𝓝[>] (0:ℚ), 0 < t := self_mem_nhdsWithin
    obtain ⟨t,⟨k,lt⟩,g⟩ := (both.and gt).exists
    exact ⟨t,k,mul_neg_of_pos_of_neg g lt⟩
  · have ev := continuousAt_const.eventually_lt p.continuousAt pos
    have both := (ok.filter_mono (nhdsLT_le_nhdsNE 0)).and (ev.filter_mono nhdsWithin_le_nhds)
    have lt : ∀ᶠ t in 𝓝[<] (0:ℚ), t < 0 := self_mem_nhdsWithin
    obtain ⟨t,⟨k,g⟩,l⟩ := (both.and lt).exists
    exact ⟨t,k,mul_neg_of_neg_of_pos l g⟩

theorem choose_double (p : ℚ[X]) (n : p.eval 0 = 0) (d : (derivative p).eval 0 < 0)
    {L : ℚ → Prop} (ok : ∀ᶠ t in 𝓝[≠] (0:ℚ), L t) :
    ∃ t, L t ∧ t * p.eval t < 0 := by
  obtain ⟨q,rfl⟩ := X_dvd_iff.mpr ((p.coeff_zero_eq_eval_zero).trans n)
  simp only [derivative_mul,derivative_X,eval_add,eval_X,eval_mul,one_mul,zero_mul,add_zero] at d
  have ev := q.continuousAt.eventually_lt continuousAt_const d
  have ne : ∀ᶠ t in 𝓝[≠] (0:ℚ), t ≠ 0 := self_mem_nhdsWithin
  obtain ⟨t,⟨k,z⟩,l⟩ := ((ok.and ne).and (ev.filter_mono nhdsWithin_le_nhds)).exists
  refine ⟨t,k,?_⟩
  rw [eval_mul,eval_X,← mul_assoc,← sq]
  exact mul_neg_of_pos_of_neg (sq_pos_of_ne_zero z) l

theorem near_nonzero {p : ℚ[X]} (n : p ≠ 0) :
    ∀ᶠ t in 𝓝[≠] (0:ℚ), p.eval t ≠ 0 :=
  nhdsNE_le_cofinite 0 (finite_setOfPred_isRoot n).compl_mem_cofinite

variable (a b c : ℚ)
def U := (X-C a)*(X-C b)*(X-C c)
def V := (X-C a)*(X-C b)+(X-C a)*(X-C c)+(X-C b)*(X-C c)
def W := (X-C a)+(X-C b)+(X-C c)
def A := 4*U a b c*W a b c-(V a b c)^2
def D := (A a b c)^2
def E := V a b c*A a b c-8*(U a b c)^2
def N := X*D a b c-8*U a b c*E a b c

theorem dN : derivative (N a b c) = -3*D a b c + 24*X*U a b c*A a b c - 12*V a b c*E a b c := by
  have du : derivative (U a b c) = V a b c := by simp [U,V,derivative_mul]; ring
  have dv : derivative (V a b c) = 2*W a b c := by simp [V,W,derivative_mul]; ring
  have dw : derivative (W a b c) = 3 := by simp [W]; ring
  have da : derivative (A a b c) = 12*U a b c := by
    simp [A,derivative_mul,du,dv,dw,pow_two]; ring
  simp [N,D,E,derivative_mul,du,dv,da,pow_two]
  unfold A
  ring

theorem osculate (u v w h : ℚ) (root : u+v*h+w*h^2+h^3=0) (hn : h ≠ 0)
    (k : ℚ) (hk : k = 4*u*w-v^2) (kn : k ≠ 0) :
    h * (h + 8*u*(v*k-8*u^2)/k^2) = ((8*u^2+4*u*v*h+k*h^2)/(k*h))^2 := by
  field_simp
  subst k
  linear_combination -64*u^3*root

theorem root_square (t e : ℚ) (he : e = a ∨ e = b ∨ e = c)
    (te : t ≠ e) (dn : (D a b c).eval t ≠ 0)
    (ne : (N a b c).eval t ≠ e*(D a b c).eval t) :
    NS ((t-e)*((N a b c).eval t/(D a b c).eval t-e)) := by
  have root : (U a b c).eval t+(V a b c).eval t*(e-t)+(W a b c).eval t*(e-t)^2+(e-t)^3 = 0 := by
    rcases he with rfl|rfl|rfl <;> simp [U,V,W] <;> ring
  have kn : (A a b c).eval t ≠ 0 := by simpa [D] using dn
  have key := osculate _ _ _ _ root (sub_ne_zero.mpr te.symm) _ (by simp [A] : (A a b c).eval t = _) kn
  have nz := mul_ne_zero (sub_ne_zero.mpr te) (sub_ne_zero.mpr (mt (div_eq_iff dn).mp ne))
  unfold NS
  have same : (t-e)*((N a b c).eval t/(D a b c).eval t-e) =
      (e-t)*((e-t)+8*(U a b c).eval t*((V a b c).eval t*(A a b c).eval t-8*((U a b c).eval t)^2)/((A a b c).eval t)^2) := by
    simp only [N,D,E,eval_sub,eval_mul,eval_pow,eval_X,eval_ofNat]
    field_simp
    ring
  refine ⟨_,?_,same.trans key⟩
  intro z
  exact nz (by rw [same,key,z]; norm_num)
end
end Anonymous
-- AUDIT
#print axioms Anonymous.ns_pos
#print axioms Anonymous.ns_mul
#print axioms Anonymous.ns_cancel
#print axioms Anonymous.choose_side
#print axioms Anonymous.choose_double
#print axioms Anonymous.near_nonzero
#print axioms Anonymous.dN
#print axioms Anonymous.osculate
#print axioms Anonymous.root_square


namespace Anonymous
open Obelisk.One PortPairs PortChoice PortPairs.Line
noncomputable section
variable {t s' a b c : Pt}

theorem space : Room Pt := of_triple (show (none : Pt) ≠ some 0 by decide)
    (show (none : Pt) ≠ some 1 by decide) (by decide)

def Cross (t s' a b : Pt) := NS ((d t a*d s' a)*(d t b*d s' b))
def Path (t s' a b : Pt) := a ≠ t ∧ a ≠ s' ∧ b ≠ t ∧ b ≠ s' ∧
    ∃ u v, u ≠ v ∧ Harm t s' u v ∧ Harm a b u v

theorem path_marks (ts : t ≠ s') (ab : a ≠ b) :
    marks OrderFree (pair table ts) (pair table ab) ↔ Path t s' a b := by
  have via : Via (pair table ts) (pair table ab) ↔
      ∃ u v, u ≠ v ∧ Harm t s' u v ∧ Harm a b u v := by
    constructor
    · rintro ⟨w,i,j⟩
      obtain ⟨u,v,uv,e⟩ := w.property
      have k : w = pair table uv := Subtype.ext e
      rw [k,switch rational_model space] at i j
      exact ⟨u,v,uv,(spec ts u v).mp i,(spec ab u v).mp j⟩
    · rintro ⟨u,v,uv,i,j⟩
      exact ⟨pair table uv,(switch rational_model space _ uv).mpr ((spec ts u v).mpr i),
        (switch rational_model space _ uv).mpr ((spec ab u v).mpr j)⟩
  constructor
  · rintro ⟨ne,k⟩
    have apart : ¬ ∃ p, (pair table ts).val p = p ∧ (pair table ab).val p = p := by
      intro e
      exact ((elimination rational_model space _ _).mpr
        ((shared rational_model space _ _).mpr ⟨e,ne⟩)).2 k
    simp only [fixed rational_model space] at apart
    exact ⟨fun e => apart ⟨a,.inl e,.inl rfl⟩,fun e => apart ⟨a,.inr e,.inl rfl⟩,
      fun e => apart ⟨b,.inl e,.inr rfl⟩,fun e => apart ⟨b,.inr e,.inr rfl⟩,via.mp k⟩
  · rintro ⟨at',as',_,_,k⟩
    refine ⟨?_,via.mpr k⟩
    intro e
    have q := ((fixes_both rational_model space _ ab).mpr e).1
    exact as' (((fixed rational_model space ts a).mp q).resolve_left at')

theorem axis (a b : Pt) : Path none (some 0) a b ↔ Cross none (some 0) a b := by
  cases a with
  | none => simp [Path,Cross,d,NS]; exact fun _ n => Ne.symm (pow_ne_zero _ n)
  | some a =>
    cases b with
    | none => simp [Path,Cross,d,NS]; exact fun _ n => Ne.symm (pow_ne_zero _ n)
    | some b =>
      have eq : Cross none (some 0) (some a) (some b) ↔ NS (a*b) := by
        simp [Cross,d]
      rw [eq]
      constructor
      · rintro ⟨_,_,_,_,u,v,uv,i,j⟩
        cases u <;> cases v <;> simp [Harm,d] at i j uv
        next x y =>
          refine ⟨x,fun z => uv (by linarith),?_⟩
          have e : y = -x := by linarith
          subst y
          linarith
      · rintro ⟨r,n,e⟩
        have nz : a*b ≠ 0 := by rw [e]; exact pow_ne_zero _ n
        have rn : r ≠ -r := fun h => n (by linarith)
        refine ⟨by simp,by simp [(mul_ne_zero_iff.mp nz).1],by simp,
          by simp [(mul_ne_zero_iff.mp nz).2],some r,some (-r),by simpa using rn,?_,?_⟩
        · simp [Harm,d]
        · simp only [Harm,d]; linarith

def Natural (f : Pt ≃ Pt) := Pres f ∧
  ∀ t s' a b, Cross (f t) (f s') (f a) (f b) ↔ Cross t s' a b

theorem move_shift (x : ℚ) : Natural (shift x) := by
  refine ⟨shift_pres x,?_⟩
  have same (a b) : d (shift x a) (shift x b) = d a b := by
    cases a <;> cases b <;> simp [shift,d]
  intro t s' a b
  simp only [Cross,same]

theorem move_inv : Natural invInv.toPerm := by
  refine ⟨inv_pres,?_⟩
  intro t s' a b
  let r := weight t * weight s' * weight a * weight b
  have n : r ≠ 0 := mul_ne_zero (mul_ne_zero (mul_ne_zero (weight_ne _) (weight_ne _))
    (weight_ne _)) (weight_ne _)
  change Cross (invPt t) (invPt s') (invPt a) (invPt b) ↔ _
  unfold Cross
  refine Iff.trans ?_ (ns_cancel (x := r^2) ⟨r,n,rfl⟩)
  simp only [inv_d]
  unfold r
  apply iff_of_eq
  apply congrArg NS
  ring

theorem move_comp {f g : Pt ≃ Pt} (hf : Natural f) (hg : Natural g) :
    Natural (f.trans g) :=
  ⟨fun u v x y => (hg.1 _ _ _ _).trans (hf.1 u v x y),
    fun u v x y => (hg.2 _ _ _ _).trans (hf.2 u v x y)⟩

theorem coordinates (ab : a ≠ b) :
    ∃ f : Pt ≃ Pt, Natural f ∧ f a = none ∧ f b = some 0 := by
  have first : ∃ e : Pt ≃ Pt, Natural e ∧ e a = none := by
    cases a with
    | none => exact ⟨Equiv.refl _,⟨fun _ _ _ _ => Iff.rfl,fun _ _ _ _ => Iff.rfl⟩,rfl⟩
    | some x =>
      refine ⟨_,move_comp (move_shift x) move_inv,?_⟩
      change invPt (some (x-x)) = none
      simp [invPt]
  obtain ⟨e,he,ea⟩ := first
  obtain ⟨x,hx⟩ : ∃ x, e b = some x := by
    cases h : e b with
    | none => exact (ab (e.injective (ea.trans h.symm))).elim
    | some x => exact ⟨x,rfl⟩
  refine ⟨_,move_comp he (move_shift x),?_,?_⟩
  · rw [Equiv.trans_apply,ea]; rfl
  · rw [Equiv.trans_apply,hx]; change some (x-x) = some 0; rw [sub_self]

theorem square_test (ts : t ≠ s') (ab : a ≠ b) :
    marks OrderFree (pair table ts) (pair table ab) ↔ Cross t s' a b := by
  obtain ⟨f,h,ft,fs⟩ := coordinates ts
  have tr : Path (f t) (f s') (f a) (f b) ↔ Path t s' a b := by
    simp only [Path,ne_eq,f.injective.eq_iff]
    have step : (∃ u v, u ≠ v ∧ Harm (f t) (f s') u v ∧ Harm (f a) (f b) u v) ↔
        ∃ u v, u ≠ v ∧ Harm t s' u v ∧ Harm a b u v := by
      rw [f.surjective.exists]
      apply exists_congr
      intro u
      rw [f.surjective.exists]
      simp only [ne_eq,f.injective.eq_iff,h.1 _ _ _ _]
    exact and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => and_congr_right fun _ => step
  rw [path_marks ts ab,← tr,← h.2,ft,fs,axis]

theorem rational_cycles : cycles table := by
  intro a b c ab ac bc t x y
  obtain ⟨u,v,uv,e⟩ := t.property
  have eq : t = pair table uv := Subtype.ext e
  rw [eq,square_test uv ab] at x
  rw [eq,square_test uv ac] at y
  rw [eq,square_test uv bc]
  unfold Cross at *
  have nz : d u a * d v a ≠ 0 := (mul_ne_zero_iff.mp (ne_of_gt (ns_pos x))).1
  apply (ns_cancel (x := (d u a * d v a)^2) ⟨_,nz,rfl⟩).mp
  convert ns_mul x y using 1
  ring
end
end Anonymous
-- AUDIT
#print axioms Anonymous.space
#print axioms Anonymous.path_marks
#print axioms Anonymous.axis
#print axioms Anonymous.move_shift
#print axioms Anonymous.move_inv
#print axioms Anonymous.move_comp
#print axioms Anonymous.coordinates
#print axioms Anonymous.square_test
#print axioms Anonymous.rational_cycles


namespace Anonymous
open Filter Topology Polynomial PortPairs.Line
noncomputable section
variable {a b c : ℚ}

def Good (a b c t s : ℚ) := ∀ e, e = a ∨ e = b ∨ e = c → NS ((t-e)*(s-e))
def Ready (a b c t : ℚ) :=
  0 < (D a b c).eval t ∧ Good a b c t ((N a b c).eval t/(D a b c).eval t)

theorem regular (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    ∀ᶠ t in 𝓝[≠] (0:ℚ), Ready a b c t := by
  have da : (D a b c).eval a ≠ 0 := by
    simp [D,A,U,V,sub_ne_zero.mpr ab,sub_ne_zero.mpr ac]
  have db : (D a b c).eval b ≠ 0 := by
    simp [D,A,U,V,sub_ne_zero.mpr ab.symm,sub_ne_zero.mpr bc]
  have dn : D a b c ≠ 0 := fun e => da (by rw [e,eval_zero])
  have avoid (e : ℚ) : ∀ᶠ t in 𝓝[≠] (0:ℚ), t ≠ e ∧
      (N a b c).eval t ≠ e*(D a b c).eval t := by
    have ne : N a b c - C e * D a b c ≠ 0 := by
      intro eq
      have ea := congrArg (eval a) (sub_eq_zero.mp eq)
      have eb := congrArg (eval b) (sub_eq_zero.mp eq)
      simp [N,U] at ea eb
      exact ab ((ea.resolve_right da).trans (eb.resolve_right db).symm)
    have tn : X - C e ≠ 0 := X_sub_C_ne_zero e
    filter_upwards [near_nonzero tn,near_nonzero ne] with t ht he
    simpa only [eval_sub,eval_X,eval_mul,eval_C,ne_eq,sub_eq_zero] using And.intro ht he
  filter_upwards [near_nonzero dn,avoid a,avoid b,avoid c] with t hd ha hb hc
  refine ⟨lt_of_le_of_ne (by simp only [D,eval_pow]; exact sq_nonneg _) hd.symm,?_⟩
  intro e he
  have k : t ≠ e ∧ (N a b c).eval t ≠ e*(D a b c).eval t := by
    rcases he with rfl|rfl|rfl <;> assumption
  exact root_square a b c t e he k.1 hd k.2

theorem double_root (aa : a ≠ 0) (bb : b ≠ 0) (cc : c ≠ 0) (n : (N a b c).eval 0 = 0) :
    0 < (D a b c).eval 0 ∧ (derivative (N a b c)).eval 0 < 0 := by
  have u : (U a b c).eval 0 ≠ 0 := by simp [U,aa,bb,cc]
  have e : (E a b c).eval 0 = 0 := by simpa [N,u] using n
  have an : (A a b c).eval 0 ≠ 0 := by
    intro eq
    simp [E,eq,u] at e
  have dp : 0 < (D a b c).eval 0 := by simpa only [D,eval_pow] using sq_pos_of_ne_zero an
  refine ⟨dp,?_⟩
  rw [dN]
  simp [e]
  linarith

theorem negative_test (aa : a ≠ 0) (bb : b ≠ 0) (cc : c ≠ 0)
    (reg : ∀ᶠ t in 𝓝[≠] (0:ℚ), Ready a b c t) :
    ∃ t s, Good a b c t s ∧ t*s < 0 := by
  have key : ∃ t, Ready a b c t ∧ t*(N a b c).eval t < 0 := by
    by_cases n : (N a b c).eval 0 = 0
    · exact choose_double _ n (double_root aa bb cc n).2 reg
    · exact choose_side _ n reg
  obtain ⟨t,⟨pos,k⟩,lt⟩ := key
  exact ⟨_,_,k,by rw [← mul_div_assoc]; exact div_neg_of_neg_of_pos lt pos⟩

def factor (q : Pt) (t s : ℚ) := d (some t) q * d (some s) q

theorem bad_distinct (q : Pt) (t : ℚ) : 0 ≤ t*t*factor q t t := by
  unfold factor
  exact mul_nonneg (mul_self_nonneg _) (mul_self_nonneg _)

theorem test_exists (aa : a ≠ 0) (bb : b ≠ 0) (cc : c ≠ 0)
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (q : Pt) (nq : q ≠ some 0) :
    ∃ t s, t ≠ s ∧ Good a b c t s ∧ ¬ NS (t*s*factor q t s) := by
  have reg := regular ab ac bc
  have neg := negative_test aa bb cc reg
  suffices step : (∃ t s, Good a b c t s ∧ t*s*factor q t s < 0) ∨
      (∃ s, s ≠ 0 ∧ Good a b c 0 s) by
    rcases step with ⟨t,s,k,lt⟩ | ⟨s,n,k⟩
    · exact ⟨t,s,by rintro rfl; exact (not_lt.mpr (bad_distinct _ _)) lt,
        k,fun e => (not_lt.mpr (ns_pos e).le) lt⟩
    · exact ⟨0,s,n.symm,k,fun e => by simpa using ns_pos e⟩
  cases q with
  | none =>
    obtain ⟨t,s,k,lt⟩ := neg
    exact .inl ⟨_,_,k,by simpa [factor,d] using lt⟩
  | some q =>
    have qn : q ≠ 0 := fun e => nq (congrArg _ e)
    by_cases qr : q = a ∨ q = b ∨ q = c
    · obtain ⟨t,s,k,lt⟩ := neg
      exact .inl ⟨_,_,k,mul_neg_of_neg_of_pos lt (ns_pos (k q qr))⟩
    let n := N a b c
    let w := D a b c
    let f := (X-C q) * (n - C q*w)
    have pick : (∃ t, Ready a b c t ∧ t * (n*f).eval t < 0) ∨
        (n.eval 0 ≠ 0 ∧ n.eval 0 = q*w.eval 0) := by
      by_cases z : n.eval 0 = 0
      · obtain ⟨dp,lt⟩ := double_root aa bb cc z
        have fp : 0 < f.eval 0 := by
          simp only [f,eval_mul,eval_sub,eval_C,eval_X,z,zero_sub,neg_mul_neg]
          rw [← mul_assoc]
          exact mul_pos (mul_self_pos.mpr qn) dp
        left
        apply choose_double _ (by rw [eval_mul,z,zero_mul]) _ reg
        rw [derivative_mul,eval_add,eval_mul,eval_mul (p := n),z,zero_mul,add_zero]
        exact mul_neg_of_neg_of_pos lt fp
      by_cases eq : n.eval 0 = q*w.eval 0
      · exact .inr ⟨z,eq⟩
      left
      apply choose_side _ _ reg
      simp [f,z,qn,sub_ne_zero.mpr eq]
    rcases pick with ⟨t,⟨dp,k⟩,lt⟩|⟨nz,eq⟩
    · left
      refine ⟨_,_,k,?_⟩
      have conv : t*(n.eval t/w.eval t)*factor (some q) t (n.eval t/w.eval t) =
          t*(n*f).eval t/(w.eval t)^2 := by
        have wn : w.eval t ≠ 0 := ne_of_gt dp
        simp only [factor,d,f,eval_mul,eval_sub,eval_X,eval_C]
        field_simp
      rw [conv]
      exact div_neg_of_neg_of_pos lt (sq_pos_of_pos dp)
    · right
      have wn : w.eval 0 ≠ 0 := fun h => nz (by rw [eq,h,mul_zero])
      refine ⟨_,div_ne_zero nz wn,?_⟩
      intro e he
      have en : e ≠ 0 := by rcases he with rfl|rfl|rfl <;> assumption
      apply root_square _ _ _ _ _ he en.symm wn
      intro h
      have qe := mul_right_cancel₀ wn (eq.symm.trans h)
      exact qr (qe.symm ▸ he)
end
end Anonymous
-- AUDIT
#print axioms Anonymous.regular
#print axioms Anonymous.double_root
#print axioms Anonymous.negative_test
#print axioms Anonymous.bad_distinct
#print axioms Anonymous.test_exists


namespace Anonymous
open PortPairs PortPairs.Line PortChoice Obelisk.One
noncomputable section

theorem missing (x : Pt) (xn : x ≠ some 0) (a b : ℚ) :
    ∃ r : ℚ, r ≠ 0 ∧ r ≠ a ∧ r ≠ b ∧
      (x = none ∨ x = some a ∨ x = some b ∨ x = some r) := by
  obtain ⟨u,n⟩ := Finset.exists_notMem ({0,a,b} : Finset ℚ)
  simp only [Finset.mem_insert,Finset.mem_singleton,not_or] at n
  cases x with
  | none => exact ⟨u,n.1,n.2.1,n.2.2,.inl rfl⟩
  | some x =>
    by_cases e : x = a ∨ x = b
    · exact ⟨u,n.1,n.2.1,n.2.2,by grind⟩
    · exact ⟨x,fun h => xn (congrArg _ h),(not_or.mp e).1,(not_or.mp e).2,.inr (.inr (.inr rfl))⟩

theorem chart_test (x y z q : Pt) (ix : x ≠ none)
    (nx : x ≠ some 0) (ny : y ≠ some 0) (nz : z ≠ some 0) (nq : q ≠ some 0) :
    ∃ t s', t ≠ s' ∧ Cross t s' none x ∧ Cross t s' y z ∧ ¬ Cross t s' (some 0) q := by
  obtain ⟨a,rfl⟩ : ∃ a, x = some a := by cases x <;> simp_all
  have an : a ≠ 0 := fun e => nx (congrArg _ e)
  obtain ⟨b,bn,ba,_,yb⟩ := missing y ny a a
  obtain ⟨c,cn,ca,cb,zc⟩ := missing z nz a b
  obtain ⟨t,r,tr,g,bad⟩ := test_exists an bn cn ba.symm ca.symm cb.symm q nq
  have inf : NS (factor none t r) := ⟨1,one_ne_zero,by norm_num [factor,d]⟩
  have fa : NS (factor (some a) t r) := g a (.inl rfl)
  have fb : NS (factor (some b) t r) := g b (.inr (.inl rfl))
  have fc : NS (factor (some c) t r) := g c (.inr (.inr rfl))
  have fy : NS (factor y t r) := by rcases yb with rfl|rfl|rfl|rfl <;> assumption
  have fz : NS (factor z t r) := by rcases zc with rfl|rfl|rfl|rfl <;> assumption
  exact ⟨some t,some r,by simpa using tr,ns_mul inf fa,ns_mul fy fz,
    by simpa only [Cross,d,sub_zero,factor] using bad⟩

theorem rational_exposes : exposes table := by
  intro x y z _ _ _ p zp xp yp
  obtain ⟨a,b,ab,eq⟩ := x.property
  have hx : x = pair table ab := Subtype.ext eq
  subst x
  obtain ⟨c,d,cd,eq'⟩ := y.property
  have hy : y = pair table cd := Subtype.ext eq'
  subst y
  obtain ⟨q,pq,rfl⟩ := rebase rational_model space z zp
  rw [Ne,fixed rational_model space] at xp yp
  obtain ⟨f,h,fa,fp⟩ := coordinates (Ne.symm (not_or.mp xp).1)
  have zero {e : Pt} (ne : p ≠ e) : f e ≠ some 0 := fp ▸ f.injective.ne ne.symm
  have inf : f b ≠ none := fa ▸ f.injective.ne ab.symm
  obtain ⟨t,r,tr,i,j,k⟩ := chart_test (f b) (f c) (f d) (f q) inf
    (zero (not_or.mp xp).2) (zero (not_or.mp yp).1) (zero (not_or.mp yp).2) (zero pq)
  obtain ⟨u,rfl⟩ := f.surjective t
  obtain ⟨v,rfl⟩ := f.surjective r
  have uv : u ≠ v := fun e => tr (congrArg _ e)
  refine ⟨pair table uv,?_,?_,?_⟩
  · rw [square_test uv ab,← h.2,fa]; exact i
  · rw [square_test uv cd,← h.2]; exact j
  · rw [square_test uv pq,← h.2,fp]; exact k

theorem anonymous_line :
    touch (OrderFree (H := table)) = agrees table ∧
    ∃ i : Pt ≃ Ports (touch (OrderFree (H := table))),
      (∀ p x, (i p).val x ↔ x.val p = p) ∧
      ∀ a b c, decode OrderFree (i a) (i b) (i c) = i (s table a b c) :=
  full_reconstruction rational_model space rational_cycles rational_exposes
end
end Anonymous
-- AUDIT
#print axioms Anonymous.missing
#print axioms Anonymous.chart_test
#print axioms Anonymous.rational_exposes
#print axioms Anonymous.anonymous_line

#print axioms Obelisk.recovery_iff_constant_on_fibres
