import Obelisk.Recovery

namespace Nesting
structure Interval (k : Nat) where
  l : Nat
  r : Nat
  ok : l ≤ r
  endLe : r ≤ k

-- k is the last index, so there are k+1 steps.
variable {k : Nat}
def pt (i : Nat) (hi : i ≤ k) : Interval k := ⟨i,i,(Nat.le_refl _),hi⟩
def prefixI (x : Interval k) : Interval k := ⟨0,x.r,Nat.zero_le _,x.endLe⟩
def suffixI (x : Interval k) : Interval k := ⟨x.l,k,Nat.le_trans x.ok x.endLe,(Nat.le_refl _)⟩
def R (x y : Interval k) : Bool :=
  decide (x.r < y.l ∨ y.r < x.l)
theorem fromCross (x y : Interval k) :
    (decide (x.l ≤ y.r) != decide (y.l ≤ x.r)) = R x y := by
  have := x.ok
  have := y.ok
  unfold R
  by_cases a : x.l ≤ y.r <;> by_cases b : y.l ≤ x.r <;>
    simp [a,b] <;> omega

theorem split (x y : Interval k) :
    R x y = (R (prefixI x) y || R (suffixI x) y) ∧
    ¬ (R (prefixI x) y = true ∧ R (suffixI x) y = true) := by
  have hx := x.ok
  have hy := y.ok
  have hb := y.endLe
  simp only [R,prefixI,suffixI]
  grind

theorem inside (i : Nat) (hi : i ≤ k) (x : Interval k) :
    R x (pt i hi) = false ↔ x.l ≤ i ∧ i ≤ x.r := by
  simp only [R,pt]
  grind

theorem separated {x y : Interval k} (e : R x = R y) : x = y := by
  have sub (a b : Interval k) (eq : R a = R b) : b.l ≤ a.l ∧ a.r ≤ b.r := by
    have l := inside a.l (Nat.le_trans a.ok a.endLe) a
    have r := inside a.r a.endLe a
    rw [eq,inside] at l r
    exact ⟨(l.mpr ⟨(Nat.le_refl _),a.ok⟩).1,(r.mpr ⟨a.ok,(Nat.le_refl _)⟩).2⟩
  have h := sub x y e
  have g := sub y x e.symm
  obtain ⟨l,r,_,_⟩ := x
  obtain ⟨u,v,_,_⟩ := y
  simp only at h g
  congr <;> omega

theorem noPositive (x y z : Interval k) (edge : R x y = true)
    (rep : ∀ w, R z w = (R x w != R y w)) : False := by
  have xl := x.ok
  have yl := y.ok
  have zl := z.ok
  have ex := rep x
  have ey := rep y
  have flip : R y x = true := by simp only [R] at *; grind
  have silent (a : Interval k) : R a a = false := by
    have := a.ok
    unfold R
    grind
  rw [silent,flip] at ex
  rw [edge,silent] at ey
  change R z x = true at ex
  change R z y = true at ey
  have unique (u v w : Interval k) (uv : R u v = true) (uw : R u w = true) :
      u.l ≠ v.l ∧ u.l ≠ w.l := by
    have := u.ok
    have := v.ok
    have := w.ok
    simp only [R] at uv uw
    grind
  obtain ⟨zx,zy⟩ := unique z x y ex ey
  have xy := (unique x y y edge edge).1
  let t := max x.l (max y.l z.l) - 1
  have h : t ≤ k := by
    have := x.endLe
    have := y.endLe
    have := z.endLe
    unfold t
    omega
  let w : Interval k := ⟨0,t,Nat.zero_le _,h⟩
  have cut (u : Interval k) : R u w = decide (t < u.l) := by
    simp [R,w]
  have bad := rep w
  rw [cut,cut,cut] at bad
  by_cases i : t < z.l <;> by_cases j : t < x.l <;> by_cases l : t < y.l <;>
    simp [i,j,l] at bad <;> unfold t at * <;> omega
end Nesting

namespace Nesting
variable {V : Type}
def Lift (D : V → V → Bool) (e f : V × V) :=
  ((D e.1 f.1 != D e.1 f.2) != (D e.2 f.1 != D e.2 f.2))

theorem triangle (D : V → V → Bool) (a b c : V)
    (diag : D b b = false) (ab : D a b = true) (ac : D a c = true)
    (bc : D b c = true) :
    Lift D (a,b) (b,c) = true ∧
    ∀ w, Lift D (a,c) w = (Lift D (a,b) w != Lift D (b,c) w) := by
  constructor
  · simp [Lift,diag,ab,ac,bc]
  · intro w
    simp only [Lift]
    generalize (D a w.fst != D a w.snd) = i
    generalize (D b w.fst != D b w.snd) = j
    generalize (D c w.fst != D c w.snd) = l
    cases i <;> cases j <;> cases l <;> rfl

theorem second {k : Nat} (h : 2 ≤ k) :
    ∃ a b c : Interval k, R a b = true ∧ R b c = true ∧ R a c = true ∧
    Lift R (a,b) (b,c) = true ∧
    ∀ w, Lift R (a,c) w = (Lift R (a,b) w != Lift R (b,c) w) := by
  let a := pt 0 (Nat.zero_le k)
  let b := pt 1 (show 1 ≤ k by omega)
  let c := pt 2 h
  exact ⟨a,b,c,rfl,rfl,rfl,triangle R a b c rfl rfl rfl rfl⟩

theorem interior {k : Nat} (x : Interval k) (hl : 0 < x.l) (hr : x.r < k) :
    (∃ a, R (prefixI x) a = true) ∧ (∃ b, R (suffixI x) b = true) ∧
    ∀ w, R x w = (R (prefixI x) w != R (suffixI x) w) := by
  refine ⟨⟨pt k (Nat.le_refl _),?_⟩,⟨pt 0 (Nat.zero_le k),?_⟩,?_⟩
  · simp [R,prefixI,pt,hr]
  · simp [R,suffixI,pt,hl]
  · intro w
    obtain ⟨a,b⟩ := split x w
    rw [a]
    cases i : R (prefixI x) w <;> cases j : R (suffixI x) w <;> simp_all

def Recovers {X Y Z : Type} (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

theorem collision {X Y Z : Type} (read : X → Y) (target : X → Z)
    (x y : X) (h : read x = read y) (d : target x ≠ target y) :
    ¬ Recovers read target :=
  fun f => d ((Obelisk.recovery_iff_constant_on_fibres read target).mp f x y h)

theorem price {X Y Z : Type} (read : X → Y) (extra : X → Z) :
    Recovers (fun x => (read x,extra x)) id ↔
      ∀ x y, read x = read y → extra x = extra y → x = y := by
  unfold Recovers
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h x y a b => h x y (Prod.ext a b)
  · exact fun h x y eq => h x y (congrArg Prod.fst eq) (congrArg Prod.snd eq)
end Nesting
