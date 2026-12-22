import Obelisk
import Counting
namespace AnonymousScale
open Obelisk.One PortPairs PortPairs.Line PortChoice Second Blind FixedTests Classical PortGap
noncomputable section
variable {i j s t : ℚ} {p q : ℕ}

theorem separate_ends (n : i ≠ 0) (t : ℚ) : ray i ≠ flip (ray t) := by
  intro e
  have f := flip_zero t
  rw [← e,ray_fixed] at f
  exact n (Option.some.inj (f.resolve_left (by simp))).symm

theorem signs (hi : 0 < i) (hj : 0 < j) (pp : 0 < p) (pq : 0 < q)
    (u : s = i ∨ s = -i) (v : t = j ∨ t = -j) (eq : p*s = q*t) : p*i = q*j := by
  have f : 0 < (p:ℚ)*i := by positivity
  have g : 0 < (q:ℚ)*j := by positivity
  rcases u with rfl|rfl <;> rcases v with rfl|rfl <;> linarith

theorem counts (hi : 0 < i) (hj : 0 < j) (pp : 0 < p) (pq : 0 < q) :
    ratioQuery Lines pole (spoke i hi) (spoke j hj) p q ↔
      p*i = q*j ∨ p*(1/i) = q*(1/j) := by
  rw [query actual line_exact]
  constructor
  · rintro ⟨y,z,l,m,n,o,e⟩
    rcases (links hi y).mp ⟨l,m⟩ with ⟨s,u,rfl⟩|⟨s,u,rfl⟩ <;>
      rcases (links hj z).mp ⟨n,o⟩ with ⟨t,v,rfl⟩|⟨t,v,rfl⟩
    · rw [ray_count,ray_count] at e
      exact .inl (signs hi hj pp pq u v (ray_inj e))
    · rw [ray_count,flip_count] at e
      exact (separate_ends (mul_ne_zero (by positivity : (p:ℚ) ≠ 0)
        (show s ≠ 0 by rcases u with rfl|rfl <;> linarith)) _ e).elim
    · rw [flip_count,ray_count] at e
      exact (separate_ends (mul_ne_zero (by positivity : (q:ℚ) ≠ 0)
        (show t ≠ 0 by rcases v with rfl|rfl <;> linarith)) _ e.symm).elim
    rw [flip_count,flip_count] at e
    exact .inr (signs (by positivity) (by positivity) pp pq u v (ray_inj (flip.injective e)))
  rintro (e|e)
  · have a := (on_ray hi i).mpr (.inl rfl)
    have b := (on_ray hj j).mpr (.inl rfl)
    exact ⟨_,_,a.1,a.2,b.1,b.2,by rw [ray_count,ray_count,e]⟩
  have a := (links hi (flip (ray (1/i)))).mpr (.inr ⟨_,.inl rfl,rfl⟩)
  have b := (links hj (flip (ray (1/j)))).mpr (.inr ⟨_,.inl rfl,rfl⟩)
  exact ⟨_,_,a.1,a.2,b.1,b.2,by rw [flip_count,flip_count,e]⟩

theorem numeric (hi : 0 < i) (hj : 0 < j) (pp : 0 < p) (pq : 0 < q) :
    ratioQuery Lines pole (spoke i hi) (spoke j hj) p q ↔
      (p:ℚ)/q = j/i ∨ (p:ℚ)/q = i/j := by
  rw [counts hi hj pp pq]
  apply or_congr
  · rw [div_eq_div_iff (by positivity : (q:ℚ) ≠ 0) hi.ne',mul_comm j]
  rw [div_eq_div_iff (by positivity : (q:ℚ) ≠ 0) hj.ne',mul_comm i]
  field_simp

-- Actual full pointed graph in two anonymous enumerations.
abbrev Pointed (V : Type) := Graph V × V × V × V

def present {V : Type} (G : Graph V) (x a b : V) (f : V ≃ V) : Pointed V :=
  (fun y z => G (f y) (f z),f.symm x,f.symm a,f.symm b)

theorem rename_fixed {V : Type} {G : Graph V} {f : V ≃ V} (aut : Aut G f)
    {x a b : V} (fx : f x = x) (fa : f a = a) :
    present G x a (f b) f = present G x a b (Equiv.refl _) := by
  unfold present
  have e : (fun y z => G (f y) (f z)) = G := funext fun y => funext fun z => propext (aut y z)
  rw [e,show f.symm x = x from (f.symm_apply_eq).mpr fx.symm,
    show f.symm a = a from (f.symm_apply_eq).mpr fa.symm,f.symm_apply_apply]
  rfl

def twoReads (hi : 0 < i) (h : Bool) : Pointed Vertex :=
  if h then present Lines pole (spoke 1 (by decide)) (spoke (1/i) (by positivity)) flip
  else present Lines pole (spoke 1 (by decide)) (spoke i hi) (Equiv.refl _)

def oriented (i : ℚ) (h : Bool) := if h then 1/i else i

theorem collision (hi : 0 < i) : twoReads hi true = twoReads hi false := by
  change present Lines pole (spoke 1 _) (spoke (1/i) _) flip =
    present Lines pole (spoke 1 _) (spoke i _) (Equiv.refl _)
  rw [← flip_spoke hi]
  exact rename_fixed (Second.mirror actual _).1 flip_pole (self actual _)

theorem price (hi : 0 < i) (ne : i ≠ 1) {A : Type} (tag : Bool → A) :
    (∃ d : {g // ∃ w, (twoReads hi w,tag w) = g} → ℚ,
      ∀ w, d ⟨(twoReads hi w,tag w),w,rfl⟩ = oriented i w) ↔ tag true ≠ tag false := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun w => (twoReads hi w,tag w)) (oriented i)]
  constructor
  · intro ok e
    have t : 1/i = i := ok _ _ (Prod.ext (collision hi) e)
    have m := (div_eq_iff hi.ne').mp t
    rcases lt_or_gt_of_ne ne with l|l <;> nlinarith
  intro t x y eq
  have v := (Prod.mk.inj eq).2
  cases x <;> cases y
  · rfl
  · exact (t v.symm).elim
  · exact (t v).elim
  · rfl

theorem one_bit (hi : 0 < i) :
    ∃ d : {g // ∃ w : Bool, (twoReads hi w,w) = g} → ℚ,
      ∀ w, d ⟨(twoReads hi w,w),w,rfl⟩ = oriented i w := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun w => (twoReads hi w,w)) (oriented i)]
  exact fun _ _ e => congrArg _ (Prod.mk.inj e).2
end
end AnonymousScale
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms AnonymousScale.separate_ends
#print axioms AnonymousScale.signs
#print axioms AnonymousScale.counts
#print axioms AnonymousScale.numeric
#print axioms AnonymousScale.rename_fixed
#print axioms AnonymousScale.collision
#print axioms AnonymousScale.price
#print axioms AnonymousScale.one_bit
