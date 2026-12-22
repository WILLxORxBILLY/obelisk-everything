import Elementary
import Marginals

namespace Removal
open GravityFusion
noncomputable section

theorem twoLines {p q : V} (hp : 0 < p 0) (hq : 0 < q 0) (ne : distinct p q)
    {X Y : M} (a : walls p (X-Y)) (b : walls q (X-Y)) : X = Y := by
  have e := splitResponse hp hq ne 0 0 0 (X-Y) (by simp [walls,symmetric])
    (by simp [walls,symmetric]) (by simpa) (by simpa)
  exact sub_eq_zero.mp (by simpa using e)

/-- A common outlet result for a particular input and its dephased version
is sufficient in each direction. The two outlets can be unrelated. -/
theorem oneCut {p q : V} (hp : 0 < p 0) (hq : 0 < q 0) (ne : distinct p q)
    (X Y R L : M) (a : walls p (X-R)) (b : walls p (Y-R))
    (c : walls q (X-L)) (d : walls q (Y-L)) : X = Y := by
  have dif (v : V) (Z : M) (h : walls v (X-Z)) (k : walls v (Y-Z)) :
      walls v (X-Y) := by
    rw [show X-Y = (X-Z)-(Y-Z) by abel]
    constructor
    · intro i j
      exact congrArg₂ (fun a b : ℝ => a-b) (h.1 i j) (k.1 i j)
    · intro i j
      change v 0 * ((X-Z) i j - (Y-Z) i j) = v i * ((X-Z) 0 j - (Y-Z) 0 j)
      rw [mul_sub,mul_sub,h.2 i j,k.2 i j]
  exact twoLines hp hq ne (dif p R a b) (dif q L c d)

variable {I : Type} [Fintype I] [DecidableEq I]
abbrev Word (I : Type) := I → Bool

def restrictTo (U : Finset I) (a : Arr (Word I)) : Arr (Word I) :=
  fun s t => if ∀ i ∈ U, s i = t i then a s t else 0

/-- For each bit, two *alternative* contacts. Only required on the
dephasings of a particular state. No constraint on the intermediate
surviving quantum states except equality under that bit dephasing. -/
theorem twoDirections {p q : V} (hp : 0 < p 0) (hq : 0 < q 0) (ne : distinct p q)
    (a : Arr (Word I)) (J : Arr (Word I) → M)
    (cuts : ∀ (U : Finset I) (i : I), i ∉ U →
      let x := restrictTo U a
      let y := mark (fun s : Word I => s i) x
      ∃ R L : M, walls p (J x-R) ∧ walls p (J y-R) ∧
                     walls q (J x-L) ∧ walls q (J y-L)) :
    J a = J (erase a) := by
  have step (U : Finset I) : J a = J (restrictTo U a) := by
    induction U using Finset.induction_on with
    | empty =>
      have z : restrictTo (∅ : Finset I) a = a := by
        funext s t
        simp [restrictTo]
      rw [z]
    | @insert i U fresh ih =>
      have e : restrictTo (insert i U) a =
          mark (fun s : Word I => s i) (restrictTo U a) := by
        funext s t
        simp only [restrictTo,mark,Finset.forall_mem_insert]
        by_cases h : s i = t i <;> simp [h]
      obtain ⟨R,L,b,c,d,f⟩ := cuts U i fresh
      rw [e]
      exact ih.trans (oneCut hp hq ne _ _ R L b c d f)
  have top : restrictTo Finset.univ a = erase a := by
    funext s t
    simp only [restrictTo,erase,mark,id_eq,Finset.mem_univ,forall_const]
    simp [funext_iff]
  rw [← top]
  exact step _

#print axioms oneCut
#print axioms twoDirections
end
end Removal

namespace Removal
open GravityFusion
noncomputable section
variable {I E Y : Type} [Fintype I] [DecidableEq I] [Fintype E]

/-- One direction of sharp release and a symmetry carrying its
tensor constraint to the other. We need neither a correct final
marginal nor a surviving system of the same dimension. -/
theorem rotatedRelease {p q : V} (hp : 0 < p 0) (hq : 0 < q 0) (ne : distinct p q)
    (a : Arr (Word I)) (J : Arr (Word I) → M)
    (turn : Arr (Word I) → Arr (Word I)) (rotate : M → M)
    (twice : ∀ x, turn (turn x) = x)
    (cov : ∀ x, rotate (J x) = J (turn x))
    (transport : ∀ A B, walls p (A-B) → walls q (rotate A-rotate B))
    (comm : ∀ i x, turn (mark (fun s : Word I => s i) x) =
      mark (fun s : Word I => s i) (turn x))
    (Vout : I → Y → E → Word I → ℂ) (readout : I → E → Bool)
    (sharp : ∀ i y e s, Vout i y e s ≠ 0 → readout i e = s i)
    (H : I → Arr Y → M)
    (test : ∀ i U,
       let x := restrictTo U a
       walls p (J x - H i (reduced (Vout i) x)) ∧
       walls p (J (turn x) - H i (reduced (Vout i) (turn x)))) :
    J a = J (erase a) := by
  apply twoDirections hp hq ne
  intro U i _
  let x := restrictTo U a
  let y := mark (fun s : Word I => s i) x
  have eq : restrictTo (insert i U) a = y := by
    funext s t
    simp only [y,x,restrictTo,mark,Finset.forall_mem_insert]
    by_cases h : s i = t i <;> simp [h]
  have ha := test i U
  have need : walls p (J y - H i (reduced (Vout i) y)) ∧
       walls p (J (turn y) - H i (reduced (Vout i) (turn y))) := by
    rw [← eq]
    exact test i (insert i U)
  have f := exported (fun s : Word I => s i) (readout i) (Vout i) (sharp i)
  have g : reduced (Vout i) (turn x) = reduced (Vout i) (turn y) := by
    unfold y
    rw [comm]
    exact f _
  have b := transport _ _ ha.2
  have d := transport _ _ need.2
  rw [cov,twice] at b d
  refine ⟨H i (reduced (Vout i) x),rotate (H i (reduced (Vout i) (turn x))),ha.1,?_,b,?_⟩
  · have ex : reduced (Vout i) x = reduced (Vout i) y := f x
    rw [ex]
    exact need.1
  · rw [g]
    exact d
#print axioms rotatedRelease
end
end Removal
