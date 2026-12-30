import Std
/- No addition on items, no table common to different joins, no freshness.
   Recorded local condition on each hit: each parent comparison is
   recoverable from its sibling and the result, over the actual probe domain. -/
namespace Triangle
def pairwise (a b c d e f : Bool) : Prop :=
  (a = d → c = f → b = e) ∧ (b = e → c = f → a = d)
instance (a b c d e f : Bool) : Decidable (pairwise a b c d e f) := by
  unfold pairwise; infer_instance
theorem localBits : ∀ a b u t s : Bool,
    pairwise false true a t t s → pairwise true false b t t s →
    pairwise false true a a b u → pairwise true false b a b u →
    u = false → a = true ∧ b = true := by decide
theorem extendBits : ∀ a b c : Bool,
    pairwise false true true a b c → pairwise true false true a b c →
    pairwise true true false a b c →
    c = xor a b := by decide
theorem xorPair : ∀ a b d e : Bool,
    pairwise a b (xor a b) d e (xor d e) := by decide

variable {X : Type}
structure Model (X : Type) where
  D : X → X → Bool
  f : X → X → X
  sym : ∀ x y, D x y = D y x
  alt : ∀ x, D x x = false
  recov : ∀ x y, D x y = true → ∀ s t,
    pairwise (D x s) (D y s) (D (f x y) s) (D x t) (D y t) (D (f x y) t)

variable (M : Model X)
def Opp (x y : X) := ∀ t, M.D x t ≠ M.D y t

theorem rule {x y : X} (hit : M.D x y = true) (extra : ¬ Opp M x y) :
    ∀ w, M.D (M.f x y) w = xor (M.D x w) (M.D y w) := by
  obtain ⟨t,e⟩ : ∃ t, M.D x t = M.D y t := by
    apply Classical.byContradiction
    intro n
    exact extra (fun t k => n ⟨t,k⟩)
  have L (w : X) := M.recov x y hit x w
  have R (w : X) := M.recov x y hit y w
  have h := L t
  have g := R t
  have u := L (M.f x y)
  have v := R (M.f x y)
  rw [M.alt,M.sym y x,hit,e] at h
  rw [hit,M.alt,e] at g
  rw [M.alt,M.sym y x,hit,M.sym x (M.f x y),M.sym y (M.f x y),M.alt] at u
  rw [hit,M.alt,M.sym x (M.f x y),M.sym y (M.f x y),M.alt] at v
  obtain ⟨a,b⟩ := localBits _ _ _ _ _ h g u v rfl
  intro w
  have p := L w
  have q := R w
  rw [M.alt,M.sym y x,hit,a] at p
  rw [hit,M.alt,b] at q
  have d := M.recov x y hit (M.f x y) w
  rw [M.sym x (M.f x y), M.sym y (M.f x y),a,b,M.alt] at d
  exact extendBits _ _ _ p q d

theorem uniqueOpp {x y z : X} (a : Opp M x y) (b : Opp M x z) :
    M.D z = M.D y := by
  funext t
  have l := a t
  have r := b t
  cases e : M.D x t <;> cases f : M.D y t <;> cases g : M.D z t <;> grind

theorem neighbor {x y : X} (a : Opp M x y) (z : X) (b : M.D x z = true) :
    M.D z = M.D y := by
  apply uniqueOpp M a
  apply Classical.byContradiction
  intro e
  have g := rule M b e
  have h : M.D y z = false := by
    have d := a z; rw [b] at d; cases v : M.D y z <;> simp_all
  have k : M.D x y = true := by
    have d := a y; rw [M.alt] at d; cases v : M.D x y <;> simp_all
  apply a (M.f x z)
  rw [M.sym x (M.f x z), M.sym y (M.f x z),g,g,M.alt,M.sym z x,b,M.sym z y,h,k]
  rfl

theorem two {x y : X} (a : Opp M x y) (z : X) :
    M.D z = M.D x ∨ M.D z = M.D y := by
  by_cases b : M.D x z = true
  · exact Or.inr (neighbor M a z b)
  · have h : M.D y z = true := by
      have d := a z
      cases l : M.D x z <;> cases r : M.D y z <;> grind
    exact Or.inl (neighbor M (x:=y) (y:=x) (fun t => Ne.symm (a t)) z h)

theorem dichotomy :
    (∃ x y, Opp M x y ∧ ∀ z, M.D z = M.D x ∨ M.D z = M.D y) ∨
    (∀ x y, M.D x y = true → ∀ w, M.D (M.f x y) w = xor (M.D x w) (M.D y w)) := by
  by_cases a : ∃ x y, Opp M x y
  · obtain ⟨x,y,h⟩ := a
    exact Or.inl ⟨x,y,h,two M h⟩
  · exact Or.inr (fun x y h => rule M h (fun e => a ⟨x,y,e⟩))
end Triangle
#print axioms Triangle.localBits
#print axioms Triangle.extendBits
#print axioms Triangle.xorPair
#print axioms Triangle.rule
#print axioms Triangle.uniqueOpp
#print axioms Triangle.neighbor
#print axioms Triangle.two
#print axioms Triangle.dichotomy
