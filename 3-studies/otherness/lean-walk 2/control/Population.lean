import Erasure
import Fan

/-! Finite real mixtures. Each component is a legal assignment on the same
network. Distinct names, not row occurrences, are sampled uniformly.
The decoder receives neither the network nor the mixture. -/
namespace Anon.Population
open Anon Fan Obelisk Forcing
open scoped Classical
noncomputable section
set_option autoImplicit false

structure Law (a b : ℝ) where
  n : ℕ
  pos : 0 < n
  rows : Fin n → Fin n → Fin n → Prop
  used : Endpoint.Used rows
  m : ℕ
  weight : Fin m → ℝ
  nonneg : ∀ i, 0 ≤ weight i
  total : ∑ i, weight i = 1
  draw : Fin m → Fin n → Atom
  legal : ∀ t i j k, rows i j k → Endpoint.record a b
    (point a b (draw t i).1) (point a b (draw t j).1) (point a b (draw t k).1)

variable {a b : ℝ}

def expect (f : Atom → ℝ) (p : Law a b) :=
  ∑ t, p.weight t * ((∑ i, f (p.draw t i)) / (p.n : ℝ))

def indicator (a b : ℝ) (x : Atom) : ℝ :=
  if InStrictInterior (ofPair (point a b x.1).1 (point a b x.1).2 ()) then 1 else 0

def fraction (p : Law a b) := expect (indicator a b) p

theorem native (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) :
    fraction (a := a) (b := b) = expect inside := by
  have e : indicator a b = inside := by
    funext x
    unfold indicator
    rw [← Fan.interior ha hab hb x.1 x.2]
    rcases x with ⟨c,d⟩
    cases c <;> simp [inside]
  unfold fraction
  rw [e]

theorem linear (p : Law a b) {f : Atom → ℝ} (u v : ℝ)
    (h : ∀ x, f x = u + v * inside x) :
    expect f p = u + v * expect inside p := by
  have hn : (p.n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr p.pos.ne'
  have row (t : Fin p.m) :
      (∑ i, f (p.draw t i)) / (p.n : ℝ) =
        u + v * ((∑ i, inside (p.draw t i)) / (p.n : ℝ)) := by
    simp only [h,Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,
      Fintype.card_fin,nsmul_eq_mul,← Finset.mul_sum]
    field_simp
  unfold expect
  simp only [row,mul_add,Finset.sum_add_distrib,← Finset.sum_mul,p.total,one_mul]
  rw [Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intros
  ring

def row4 (i j k : Fin 4) := i = 0 ∧ j = 1 ∧ (k = 2 ∨ k = 3)

def assignment (s : Draw) (i : Fin 4) : Atom :=
  let (u,v,w,z) := labels s.1
  (![u,v,w,z] i,s.2)

def embed (a b : ℝ) (x : Mix Draw) : Law a b where
  n := 4
  pos := by decide
  rows := row4
  used := by unfold Endpoint.Used row4; decide
  m := 2
  weight := ![1-x.2.2.val,x.2.2.val]
  nonneg := by
    intro i
    fin_cases i
    · exact sub_nonneg.mpr x.2.2.property.2
    · exact x.2.2.property.1
  total := by simp [Fin.sum_univ_two]
  draw := ![assignment x.1,assignment x.2.1]
  legal := by
    have valid (s : Draw) (i j k : Fin 4) (h : row4 i j k) :
        Endpoint.record a b (point a b (assignment s i).1) (point a b (assignment s j).1)
          (point a b (assignment s k).1) := by
      rcases s with ⟨w,d⟩
      have hw := Fan.legal a b w
      rcases h with ⟨rfl,rfl,rfl|rfl⟩
      · cases w <;> exact hw.1
      · cases w <;> exact hw.2
    intro t
    fin_cases t
    · exact valid x.1
    · exact valid x.2.1

theorem embedded (f : Atom → ℝ) (x : Mix Draw) :
    expect f (embed a b x) = avg (mean f) x := by
  have e (s : Draw) : (∑ i, f (assignment s i)) / (4:ℝ) = mean f s := by
    rw [Fin.sum_univ_four]
    rcases s with ⟨w,d⟩
    cases w <;> rfl
  change (∑ t : Fin 2, ![1-x.2.2.val,x.2.2.val] t *
    ((∑ i : Fin 4, f (![assignment x.1,assignment x.2.1] t i)) / ((4:ℕ):ℝ))) = _
  rw [Fin.sum_univ_two]
  norm_num only [Nat.cast_ofNat]
  unfold avg
  rw [← e x.1, ← e x.2.1]
  rfl

/-- The four fan witnesses completely determine recovery for all finite populations. -/
theorem iff_fan (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) (f : Atom → ℝ) :
    Recovers (expect f) (fraction (a := a) (b := b)) ↔ Fan.works f := by
  rw [native ha hab hb, Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro h
    rw [Fan.works, Recovers, recovery_iff_constant_on_fibres]
    intro x y same
    simpa only [embedded] using h (embed a b x) (embed a b y) (by simpa only [embedded])
  · intro h
    obtain ⟨u,v,hv,e⟩ := Fan.affine h
    intro p q same
    rw [linear p u v e,linear q u v e] at same
    exact mul_left_cancel₀ hv (add_left_cancel same)

theorem calibrated (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) (p : Law a b) :
    expect (readout a b (chosen ha hab)) p = 1/2 + (b-a)^2/12 * fraction p := by
  rw [native ha hab hb]
  apply linear
  rintro ⟨c,d⟩
  obtain ⟨aa,bb,ab,ba⟩ := Anon.four ha hab d
  cases c <;> simp [readout,inside,aa,bb,ab,ba]

theorem iff_design (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) (p : Plan) :
    Recovers (expect (readout a b p)) (fraction (a := a) (b := b)) ↔ p = chosen ha hab :=
  (iff_fan ha hab hb _).trans (Fan.iff_design ha hab p)

theorem optimal (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) (w : Device)
    (h : Recovers (expect (readBit w a b)) (fraction (a := a) (b := b))) :
    |readBit w a b (Corner.I,axis 0) - readBit w a b (Corner.A,axis 0)| ≤ (b-a)^2/12 :=
  Fan.optimal ha hab w ((iff_fan ha hab hb _).mp h)

end
end Anon.Population
#print axioms Anon.Population.iff_fan
#print axioms Anon.Population.calibrated
#print axioms Anon.Population.iff_design
#print axioms Anon.Population.optimal
