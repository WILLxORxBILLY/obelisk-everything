import Cone
namespace Cost
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

/-- A cost blind to comparison-preserving turns is flat off zero. -/
theorem flat {Y : Type} (alt : B.IsAlt) (nd : B.Nondegenerate)
    (price : V → Y) (blind : ∀ q v, price (turn B q v) = price v)
    {x y : V} (hx : x ≠ 0) (hy : y ≠ 0) : price x = price y := by
  obtain ⟨u,v,e⟩ := Separation.transitive alt nd hx hy
  rw [← e,blind,blind]

theorem sandwich (alt : B.IsAlt) (q v x : V) :
    turn B q (turn B v (turn B q x)) = turn B (turn B q v) x := by
  have p : B (turn B q x) v = B x (turn B q v) := by
    have h := isometry alt q x (turn B q v)
    rw [involutive alt q v] at h
    exact h
  rcases binary (B (turn B q x) v) with e|e
  · rw [miss e,miss (p.symm.trans e),involutive alt]
  rw [hit e,hit (p.symm.trans e)]
  have lin (a b : V) : turn B q (a+b) = turn B q a + turn B q b := by
    simp only [turn,map_add,LinearMap.add_apply,add_smul]
    rw [← add_assoc, add_right_comm a b, add_assoc]
  rw [lin,involutive alt]

inductive Word (B : LinearMap.BilinForm F V) (S : V → Prop) : ℕ → (V → V) → Prop
  | atom {v : V} : S v → Word B S 1 (turn B v)
  | wrap {k : ℕ} {q : V} {f : V → V} : S q → Word B S k f →
    Word B S (k+2) (fun x => turn B q (f (turn B q x)))

/-- The index counts the number of positive additions AFTER the first label. -/
inductive Grow (B : LinearMap.BilinForm F V) (S : V → Prop) : ℕ → V → Prop
  | first {v : V} : S v → Grow B S 0 v
  | step {k : ℕ} {q v : V} : Grow B S k v → S q → B v q = 1 →
    Grow B S (k+1) (v+q)

theorem costUpper (alt : B.IsAlt) {S : V → Prop} {k : ℕ} {v : V}
    (h : Grow B S k v) : Word B S (2*k+1) (turn B v) := by
  induction h with
  | first s => exact .atom s
  | @step k q v _ sq b ih =>
    have e : (fun x => turn B q (turn B v (turn B q x))) = turn B (v+q) := by
      funext x
      rw [sandwich alt,hit b]
    rw [← e,show 2*(k+1)+1=2*k+1+2 by omega]
    exact .wrap sq ih
#print axioms flat
#print axioms sandwich
#print axioms costUpper
end
end Cost
