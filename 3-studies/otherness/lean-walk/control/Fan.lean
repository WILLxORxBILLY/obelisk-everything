import Device

/-! Four legal assignments on the two triples (u,v,w) and (u,v,z).
Every name is sampled once in the mean, including the two shared names.
A single direction per assignment suffices. The direction can vary between draws. -/
namespace Anon.Fan
open Anon Anon.Corner Forcing Obelisk
noncomputable section
set_option autoImplicit false

inductive Word where
  | bacc | bcaa | acbb | iccc
open Word

def labels : Word → Corner × Corner × Corner × Corner
  | bacc => (B,A,C,C)
  | bcaa => (B,C,A,A)
  | acbb => (A,C,B,B)
  | iccc => (I,C,C,C)

def point (a b : ℝ) : Corner → ℝ × ℝ
  | A => (a,a)
  | B => (b,b)
  | C => (a,b)
  | I => (b,a)

/-- Both rows of every witness give the original two endpoint records. -/
theorem legal (a b : ℝ) (w : Word) :
    let (i,j,k,l) := labels w
    Endpoint.record a b (point a b i) (point a b j) (point a b k) ∧
    Endpoint.record a b (point a b i) (point a b j) (point a b l) := by
  cases w <;> simp [labels,point,Endpoint.margins,Endpoint.once]

theorem interior {a b : ℝ} (ha : 0 < a) (hab : a < b) (hb : b ≤ 1) (c : Corner) (d : Dir) :
    inside (c,d) = 1 ↔ InStrictInterior (ofPair (point a b c).1 (point a b c).2 ()) := by
  have hx : (point a b c).1 = a ∨ (point a b c).1 = b := by cases c <;> simp [point]
  have hy : (point a b c).2 = a ∨ (point a b c).2 = b := by cases c <;> simp [point]
  rw [(Overlap.square () ha hab hb hx hy).1]
  cases c <;> simp [point,inside,hab.ne,hab.ne']

abbrev Draw := Word × Dir

def mean (f : Atom → ℝ) (s : Draw) : ℝ :=
  let (i,j,k,l) := labels s.1
  (f (i,s.2) + f (j,s.2) + f (k,s.2) + f (l,s.2)) / 4

def works (f : Atom → ℝ) := Recovers (avg (mean f)) (avg (mean inside))

/-- Recovery for two-assignment mixtures on this fan forces one affine
response for every corner and direction, with nonzero slope. -/
theorem affine {f : Atom → ℝ} (h : works f) :
    ∃ u v : ℝ, v ≠ 0 ∧ ∀ x, f x = u + v * inside x := by
  let p : Draw := (bacc,axis 0)
  let q : Draw := (iccc,axis 0)
  have diff : mean inside p ≠ mean inside q := by norm_num [mean,labels,inside,p,q]
  have neq : mean f q ≠ mean f p := by
    intro e
    let t : Set.Icc (0 : ℝ) 1 := ⟨0, le_rfl, zero_le_one⟩
    have recov := (recovery_iff_constant_on_fibres _ _).mp h
    have out := recov (p,p,t) (q,q,t) (by simp only [avg,e])
    exact diff (by simpa [avg,t] using out)
  refine ⟨mean f p, 4 * (mean f q - mean f p), mul_ne_zero (by norm_num) (sub_ne_zero.mpr neq), ?_⟩
  rintro ⟨c,d⟩
  have h₁ := flat h (bacc,d) p q (by rfl) diff
  have h₂ := flat h (bcaa,d) p q (by rfl) diff
  have h₃ := flat h (acbb,d) p q (by rfl) diff
  have h₄ := flat h (iccc,d) q p (by rfl) diff.symm
  simp only [mean,labels,p,q] at h₁ h₂ h₃ h₄ ⊢
  cases c <;> simp only [inside] <;> linarith only [h₁,h₂,h₃,h₄]

/-- Four witnesses suffice for every response, including randomized devices. -/
theorem lift {f : Atom → ℝ} (h : works f) : Recovers (avg f) (avg inside) := by
  obtain ⟨u,v,hv,e⟩ := affine h
  exact recover_affine u v hv e

theorem of_affine {f : Atom → ℝ} (u v : ℝ) (hv : v ≠ 0)
    (h : ∀ x, f x = u + v * inside x) : works f := by
  apply recover_affine u v hv
  intro s
  simp only [mean,h]
  ring

theorem iff_design {a b : ℝ} (ha : 0 < a) (hab : a < b) (p : Plan) :
    works (readout a b p) ↔ p = chosen ha hab := by
  constructor
  · exact fun h => (Anon.iff_design ha hab).mp (lift h)
  · rintro rfl
    apply of_affine (1/2) ((b-a)^2/12) (by have := sub_pos.mpr hab; positivity)
    rintro ⟨c,d⟩
    obtain ⟨aa,bb,ab,ba⟩ := four ha hab d
    cases c <;> simp [readout,inside,aa,bb,ab,ba]

theorem optimal {a b : ℝ} (ha : 0 < a) (hab : a < b) (w : Device)
    (h : works (readBit w a b)) :
    |readBit w a b (I,axis 0) - readBit w a b (A,axis 0)| ≤ (b-a)^2/12 :=
  Anon.optimal ha hab w (lift h)

end
end Anon.Fan
#print axioms Anon.Fan.legal
#print axioms Anon.Fan.interior
#print axioms Anon.Fan.affine
#print axioms Anon.Fan.lift
#print axioms Anon.Fan.iff_design
#print axioms Anon.Fan.optimal
