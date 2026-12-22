import Mathlib
/-!
An algebraic consequence of regular contacts and two-to-one fusion.
All component arrays have upper indices. Vectors for normals are covectors
in the formulas for flux. Tensors can be subtracted in a common frame.
-/
namespace GravityFusion
noncomputable section
set_option maxHeartbeats 1400000
abbrev V := Fin 4 → ℝ
abbrev M := Fin 4 → Fin 4 → ℝ

def stress (p : V) : M := fun i j => p i * p j / p 0
def gain (p : V) (B : M) := B 0 0 / p 0
def symmetric (B : M) := ∀ i j, B i j = B j i

/-- No normal jump across the three tangent-contact tests with normals
p(0) e^i - p(i) e^0. The case i = 0 is an identity. -/
def walls (p : V) (B : M) := symmetric B ∧ ∀ i j, p 0 * B i j = p i * B 0 j

theorem wallShape {p : V} {B : M} (pos : 0 < p 0) (h : walls p B) :
    B = gain p B • stress p := by
  funext i j
  change B i j = B 0 0 / p 0 * (p i * p j / p 0)
  field_simp
  have eq := h.2 j 0
  rw [h.1 j 0] at eq
  linear_combination p 0 * h.2 i j + p i * eq

def flux (n : V) (B : M) (i : Fin 4) := ∑ j, n j * B j i
def through (n p : V) := ∑ j, n j * p j

theorem carried {p n : V} {B : M} (pos : 0 < p 0) (h : walls p B)
    (t : through n p = p 0) (i : Fin 4) :
    flux n B i = gain p B * p i := by
  calc
    _ = flux n (gain p B • stress p) i := congrArg (fun X => flux n X i) (wallShape pos h)
    _ = through n p * (gain p B * p i / p 0) := by
      unfold flux through
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro j _
      change n j * (gain p B * (p j * p i / p 0)) = _
      ring
    _ = _ := by rw [t]; field_simp

def distinct (p q : V) := ∃ i, p i * q 0 ≠ q i * p 0

theorem separate {p q : V} {a b c : ℝ} (_hp : 0 < p 0) (hq : 0 < q 0)
    (ne : distinct p q)
    (eq : ∀ i, a * p i + b * q i = c * (p i + q i)) :
    a = c ∧ b = c := by
  obtain ⟨i,h⟩ := ne
  have e : (a-c) * (p i*q 0-q i*p 0) = 0 := by
    linear_combination q 0 * eq i - q i * eq 0
  have ac := sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_right (sub_ne_zero.mpr h))
  have bc : (b-c)*q 0 = 0 := by linear_combination eq 0 - p 0 * ac
  exact ⟨ac,sub_eq_zero.mp ((mul_eq_zero.mp bc).resolve_right hq.ne')⟩

variable {I : Type}
def delta (H : Multiset I → M) (w : Multiset I) (i : I) := H (i ::ₘ w) - H w

def channel (p : I → V) (H : Multiset I → M) (w : Multiset I) (i j : I) :=
  distinct (p i) (p j) ∧ ∃ (n : V) (B : M),
   through n (p i) = p i 0 ∧ through n (p j) = p j 0 ∧
   walls (p i + p j) B ∧
   ∀ k, flux n (H (i ::ₘ j ::ₘ w) - H w) k = flux n B k

theorem step {p : I → V} {H : Multiset I → M} (pos : ∀ i, 0 < p i 0)
    (side : ∀ w i, walls (p i) (delta H w i))
    {w : Multiset I} {i j : I} (edge : channel p H w i j) :
    gain (p i) (delta H w i) = gain (p j) (delta H w j) ∧
    gain (p j) (delta H (i ::ₘ w) j) = gain (p i) (delta H w i) := by
  obtain ⟨ne,n,B,ui,uj,wall,e⟩ := edge
  have u : through n (p i+p j) = (p i+p j) 0 := by
    unfold through at *
    simp only [Pi.add_apply,mul_add,Finset.sum_add_distrib,ui,uj]
  have out := carried (show 0 < (p i+p j) 0 by
    exact add_pos (pos i) (pos j)) wall u
  have split (r s : I) (k : Fin 4) :
      flux n (delta H w r) k + flux n (delta H (r ::ₘ w) s) k =
      flux n (H (s ::ₘ r ::ₘ w) - H w) k := by
    unfold flux delta
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro z _
    simp only [Pi.sub_apply]
    ring
  have one := separate (pos i) (pos j) (a := gain (p i) (delta H w i))
    (b := gain (p j) (delta H (i ::ₘ w) j)) (c := gain (p i+p j) B) ne (by
      intro k
      rw [← carried (pos i) (side w i) ui,← carried (pos j) (side _ j) uj,split,
        Multiset.cons_swap j i,e,out,Pi.add_apply])
  have two := separate (pos i) (pos j) (a := gain (p i) (delta H (j ::ₘ w) i))
    (b := gain (p j) (delta H w j)) (c := gain (p i+p j) B) ne (by
      intro k
      rw [add_comm,← carried (pos j) (side w j) uj,← carried (pos i) (side _ i) ui,
        split,e,out,Pi.add_apply])
  exact ⟨one.1.trans two.2.symm,one.2.trans one.1.symm⟩

#print axioms wallShape
#print axioms step
end
end GravityFusion

namespace GravityFusion
noncomputable section
variable {I : Type}

def total (p : I → V) (w : Multiset I) : M := (w.map (fun i => stress (p i))).sum

/-- The physical graph may even depend on the spectators. Its edges have
to be real available contacts. A difference of names does not supply them. -/
theorem fusionLaw (p : I → V) (H : Multiset I → M) (root : I)
    (pos : ∀ i, 0 < p i 0) (side : ∀ w i, walls (p i) (delta H w i))
    (connected : ∀ w i, Relation.ReflTransGen (channel p H w) root i)
    (partner : ∀ w i, ∃ j, channel p H w i j) :
    ∃ κ : ℝ, ∀ w, H w = H 0 + κ • total p w := by
  let k (w : Multiset I) := gain (p root) (delta H w root)
  have atW (w : Multiset I) (i : I) : gain (p i) (delta H w i) = k w := by
    have path := connected w i
    induction path with
    | refl => rfl
    | tail _ edge ih => exact (step pos side edge).1.symm.trans ih
  have fixed (w : Multiset I) : k w = k 0 := by
    induction w using Multiset.induction_on with
    | empty => rfl
    | @cons i w ih =>
      obtain ⟨j,edge⟩ := partner w i
      rw [← atW (i ::ₘ w) j,(step pos side edge).2,atW w i,ih]
  refine ⟨k 0,?_⟩
  intro w
  induction w using Multiset.induction_on with
  | empty => simp [total]
  | @cons i w ih =>
    have h := wallShape (pos i) (side w i)
    rw [atW w i,fixed w] at h
    unfold delta at h
    have g : total p (i ::ₘ w) = stress (p i) + total p w := by simp [total]
    rw [g,smul_add,sub_eq_iff_eq_add.mp h,ih]
    abel

def read (H : M) (v : V) := ∑ i, ∑ j, H i j * v i * v j
def gap (H : M) (u v : V) := read H u - read H v

theorem comparison (B T : M) (k : ℝ) (u v : V) (vac : gap B u v = 0) :
    gap (B+k • T) u v = k * gap T u v := by
  have r (w : V) : read (B+k • T) w = read B w + k * read T w := by
    unfold read
    rw [Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j _
    change (B i j + k*T i j)*w i*w j = _
    ring
  unfold gap at *
  rw [r,r]
  linarith

/-- The geometric bit may be any fixed function of the signed gap. -/
theorem physicalRecovery (p : I → V) (H : Multiset I → M) (root : I)
    (pos : ∀ i, 0 < p i 0) (side : ∀ w i, walls (p i) (delta H w i))
    (connected : ∀ w i, Relation.ReflTransGen (channel p H w) root i)
    (partner : ∀ w i, ∃ j, channel p H w i j)
    {Y : Type} (detector : ℝ → Y) :
    ∃ decoder : ℝ → Y, ∀ w u v, gap (H 0) u v = 0 →
      detector (gap (H w) u v) = decoder (gap (total p w) u v) := by
  obtain ⟨k,e⟩ := fusionLaw p H root pos side connected partner
  refine ⟨fun x => detector (k*x),?_⟩
  intro w u v h
  rw [e w,comparison _ _ _ _ _ h]

#print axioms fusionLaw
#print axioms comparison
#print axioms physicalRecovery
end
end GravityFusion
