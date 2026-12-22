import Identity

namespace Observer
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

inductive Term (I : Type)
  | atom (i : I)
  | add (a b : Term I)
  | act (q x : Term I)

variable {I : Type}
def eval (B : LinearMap.BilinForm F V) (v : I → V) : Term I → V
  | .atom i => v i
  | .add a b => eval B v a + eval B v b
  | .act q x => turn B (eval B v q) (eval B v x)

theorem equivariant (alt : B.IsAlt) (u : V) (v : I → V) (a : Term I) :
    eval B (turn B u ∘ v) a = turn B u (eval B v a) := by
  induction a with
  | atom i => rfl
  | add a b ha hb =>
    simp only [eval,ha,hb,turn,map_add,LinearMap.add_apply,add_smul]
    rw [← add_assoc,add_right_comm _ (B _ u • u),add_assoc]
  | act q x hq hx =>
    simp only [eval,hq,hx]
    exact (Persistence.conjugate alt u _ _).symm

inductive Test (I : Type)
  | stop (b : Bool)
  | ask (a b : Term I) (yes no : Test I)

def answer (B : LinearMap.BilinForm F V) (v : I → V) : Test I → Bool
  | .stop b => b
  | .ask a b t f => if B (eval B v a) (eval B v b) = 1 then answer B v t else answer B v f

theorem invisible (alt : B.IsAlt) (u : V) (v : I → V) (t : Test I) :
    answer B (turn B u ∘ v) t = answer B v t := by
  induction t with
  | stop => rfl
  | ask a b t f ht hf =>
    simp only [answer,equivariant alt,isometry alt,ht,hf]

theorem witness (x q z : V) :
    B (turn B q x) z = B x z + B x q * B q z := by
  simp [turn,map_add,LinearMap.add_apply,smul_eq_mul]

theorem changed (x q z : V) :
    B (turn B q x) z ≠ B x z ↔ B x q = 1 ∧ B q z = 1 := by
  rw [witness]
  rcases binary (B x q) with h|h <;> rcases binary (B q z) with k|k <;> simp [h,k]

theorem dual (alt : B.IsAlt) (r : V →ₗ[F] F) (q z : V) :
    r (turn B q z) = r z + r q * B q z := by
  simp only [turn,map_add,map_smul,smul_eq_mul,Otherness.Return.symm alt z q,mul_comm (B q z)]

theorem constantHit (alt : B.IsAlt) (nd : B.Nondegenerate)
    (p : V → ℝ) (inv : ∀ q z, p (turn B q z) = p z)
    {x y : V} (hx : x ≠ 0) (hy : y ≠ 0) : p x = p y := by
  obtain ⟨u,v,e⟩ := Separation.transitive alt nd hx hy
  rw [← e,inv,inv]

/-- Sum the Fourier signs over a finite binary coordinate space. -/
theorem cancel {A : Type} [Fintype A] [AddCommGroup A] [Module F A]
    (r : A →ₗ[F] F) (x : A) (hx : r x = 1) :
    ∑ y : A, (if r y = 0 then (1:ℝ) else -1) = 0 := by
  let f := fun y : A => if r y = 0 then (1:ℝ) else -1
  have flip (y : A) : f (y+x) = -f y := by
    unfold f
    rw [map_add,hx]
    rcases binary (r y) with h|h
    · simp [h]
    simp [h, show (1:F)+1=0 by decide]
  have h := Equiv.sum_comp (Equiv.addRight x) f
  change ∑ y : A, f (y+x) = ∑ y : A, f y at h
  simp_rw [flip,Finset.sum_neg_distrib] at h
  change ∑ y : A, f y = 0
  linarith

#print axioms invisible
#print axioms changed
#print axioms dual
#print axioms constantHit
#print axioms cancel
end
end Observer
