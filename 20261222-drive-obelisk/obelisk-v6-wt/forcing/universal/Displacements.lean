import Carry

/-!
# Obtain displacements and inversions directly from Exchange
Option A names the chosen reference port by none. The chosen origin is 0.
No addition, multiplication, order or other algebra on A is assumed.
-/
namespace Universal.Exchange
noncomputable section
variable {A : Type} [Zero A] (L : Exchange (Option A))

def R (a x : A) := (L.s none (some a) (some x)).getD 0

omit [Zero A] in
theorem inf (a : A) : L.s none (some a) none = none :=
  (L.fixed _ _ (by simp) _).mpr (.inl rfl)

theorem point (a x : A) : L.s none (some a) (some x) = some (L.R a x) := by
  unfold R
  cases e : L.s none (some a) (some x) with
  | some y => rfl
  | none =>
    have h := L.twice none (some a) (some x)
    rw [e,L.inf] at h
    contradiction

theorem centerExists (x y : A) : ∃! a, L.R a x = y := by
  obtain ⟨o,⟨ne,h⟩,unique⟩ := L.center (o := none) (x := some x) (y := some y)
    (by simp) (by simp)
  cases o with
  | none => contradiction
  | some t =>
    rw [L.point] at h
    refine ⟨t, Option.some.inj h, ?_⟩
    intro a e
    exact Option.some.inj (unique (some a) ⟨by simp, by rw [L.point,e]⟩)

def mid (a : A) := (L.centerExists 0 a).exists.choose
theorem mid_spec (a : A) : L.R (L.mid a) 0 = a := (L.centerExists 0 a).exists.choose_spec
theorem mid_eq {a c : A} (h : L.R c 0 = a) : L.mid a = c :=
  (L.centerExists 0 a).unique (L.mid_spec a) h

theorem reflect_fixed (a x : A) : L.R a x = x ↔ x = a := by
  have h := L.fixed none (some a) (by simp) (some x)
  simpa only [L.point,Option.some.injEq,reduceCtorEq,false_or] using h

theorem rr (a x : A) : L.R a (L.R a x) = x := by
  have h := L.twice none (some a) (some x)
  simpa only [L.point,Option.some.injEq] using h

theorem rc (a b x : A) : L.R a (L.R b x) = L.R (L.R a b) (L.R a x) := by
  have h := L.carry none (some a) none (some b) (some x)
  simpa only [L.point,L.inf,Option.some.injEq] using h

def T (a x : A) := L.R (L.mid a) (L.R 0 x)
def U (a : A) := L.s none (some (L.mid a)) ∘ L.s none (some 0)
theorem r0 : L.R 0 0 = 0 := (L.reflect_fixed 0 0).mpr rfl
theorem t0 (a : A) : L.T a 0 = a := by rw [T,L.r0,L.mid_spec]
theorem tzero : L.T 0 = id := by
  funext x
  rw [T,L.mid_eq L.r0,L.rr,id_eq]
theorem reverse (a x : A) : L.T a (L.R 0 (L.T a x)) = L.R 0 x := by
  simp only [T,L.rr]

theorem uniqueT (a b x : A) (h : L.T a x = L.T b x) : a = b := by
  have e : L.mid a = L.mid b := (L.centerExists (L.R 0 x) (L.T b x)).unique h rfl
  exact (L.mid_spec a).symm.trans ((congrArg (fun c => L.R c 0) e).trans (L.mid_spec b))

theorem pal (a b : A) : L.T (L.T a (L.T b a)) = L.T a ∘ L.T b ∘ L.T a := by
  let c := L.R (L.mid a) (L.R 0 (L.mid b))
  have e (x : A) : L.T a (L.T b (L.T a x)) = L.R c (L.R 0 x) := by
    unfold c T
    rw [L.rc 0 (L.mid b), L.rc (L.mid a) (L.R 0 (L.mid b)),L.rr,L.rr]
  have zero := e 0
  rw [L.t0,L.r0] at zero
  funext x
  exact (show L.T (L.T a (L.T b a)) x = L.R c (L.R 0 x) by
    rw [T,L.mid_eq zero.symm]).trans (e x).symm

theorem up (a x : A) : L.U a (some x) = some (L.T a x) := by
  simp only [U,Function.comp_apply,L.point,T]
theorem uc (a : A) (x y z : Option A) :
    L.U a (L.s x y z) = L.s (L.U a x) (L.U a y) (L.U a z) := by
  simp only [U,Function.comp_apply]
  rw [L.carry none (some 0),L.carry none (some (L.mid a))]

def D (t : A) := L.s (some t) (some (L.R 0 t))
def V (t x : A) := (L.D t (some x)).getD 0

theorem di {t : A} (ht : t ≠ 0) : L.D t none = some 0 :=
  L.reciprocal (by simp) (fun e => ht ((L.reflect_fixed _ _).mp (Option.some.inj e.symm)))
    (L.point 0 t)

theorem dd (t : A) (x : Option A) : L.D t (L.D t x) = x := L.twice ..
theorem dz {t : A} (ht : t ≠ 0) : L.D t (some 0) = none :=
  (congrArg (L.D t) (L.di ht).symm).trans (L.dd t none)
theorem dp {t x : A} (ht : t ≠ 0) (hx : x ≠ 0) : L.D t (some x) = some (L.V t x) := by
  unfold V
  cases h : L.D t (some x) with
  | some y => rfl
  | none =>
    have e := L.dd t (some x)
    rw [h,L.di ht] at e
    exact (hx (Option.some.inj e.symm)).elim

theorem dc (t : A) (x y z : Option A) :
    L.D t (L.s x y z) = L.s (L.D t x) (L.D t y) (L.D t z) := L.carry ..
theorem df {t : A} (ht : t ≠ 0) : L.D t (some t) = some t :=
  (L.fixed _ _ (fun e => ht ((L.reflect_fixed _ _).mp (Option.some.inj e.symm))) _).mpr (.inl rfl)
theorem vz {t : A} (ht : t ≠ 0) : L.V t 0 = 0 := by rw [V,L.dz ht]; rfl
theorem vf {t : A} (ht : t ≠ 0) : L.V t t = t := by rw [V,L.df ht]; rfl
theorem vn {t x : A} (ht : t ≠ 0) (hx : x ≠ 0) : L.V t x ≠ 0 := by
  intro e
  have h := L.dd t (some x)
  rw [L.dp ht hx,e,L.dz ht] at h
  contradiction
theorem vv {t : A} (ht : t ≠ 0) (x : A) : L.V t (L.V t x) = x := by
  by_cases hx : x = 0
  · rw [hx,L.vz ht,L.vz ht]
  have h := L.dd t (some x)
  rw [L.dp ht hx,L.dp ht (L.vn ht hx)] at h
  exact Option.some.inj h

theorem chart {t y : A} (ht : t ≠ 0) (hy : y ≠ 0) (x : A) :
    L.V t (L.V y (L.T y x)) = L.T (L.V t y) (L.V t (L.V y x)) := by
  let g := L.D t ∘ L.D y
  have gi : g none = none := by simp only [g,Function.comp_apply,L.di hy,L.dz ht]
  have gp (z : A) : g (some z) = some (L.V t (L.V y z)) := by
    by_cases hz : z = 0
    · simp only [g,Function.comp_apply,hz,L.dz hy,L.di ht,L.vz hy,L.vz ht]
    · simp only [g,Function.comp_apply,L.dp hy hz,L.dp ht (L.vn hy hz)]
  have e (a b : A) : L.V t (L.V y (L.R a b)) =
      L.R (L.V t (L.V y a)) (L.V t (L.V y b)) := by
    have h : g (L.s none (some a) (some b)) = L.s (g none) (g (some a)) (g (some b)) := by
      unfold g
      simp only [Function.comp_apply]
      rw [L.dc y,L.dc t]
    rw [L.point,gi,gp,gp,gp,L.point] at h
    exact Option.some.inj h
  have m := e (L.mid y) 0
  rw [L.mid_spec, L.vf hy, L.vz hy,L.vz ht] at m
  rw [T,T,e,e,L.vz hy,L.vz ht,L.mid_eq m.symm]

theorem dmid {t : A} (ht : t ≠ 0) : L.D t (some (L.mid t)) = some (L.T t t) := by
  have g : L.s (some 0) (some t) none = some (L.mid t) := by
    apply L.reciprocal (show none ≠ some (L.mid t) by simp)
      (fun e => ht (Option.some.inj e.symm))
    rw [L.point,L.mid_spec]
  have p : L.T t t = L.R t 0 := by
    have h := L.rc (L.mid t) 0 (L.R (L.mid t) 0)
    rw [L.rr,L.mid_spec] at h
    exact h
  have e := L.dc t none (some t) (some 0)
  rw [L.di ht,L.df ht,L.dz ht,L.point,g] at e
  rw [p,← e,L.dd]

theorem recurrence {t x : A} (ht : t ≠ 0) (hx : x ≠ 0) (h : L.T t x ≠ 0) :
    L.V t (L.T t x) = L.T t (L.R 0 (L.V t (L.T t (L.V t x)))) := by
  have k := L.uc t (some t) (some (L.R 0 t)) (some x)
  have mt : L.T t (L.R 0 t) = 0 := by
    rw [T,L.rr]
    have a := L.rr (L.mid t) 0
    rw [L.mid_spec] at a
    exact a
  change L.U t (L.D t (some x)) = _ at k
  rw [L.dp ht hx,L.up,L.up,L.up,L.up,mt,L.sym (some (L.T t t))] at k
  have z := L.dc t none (some (L.mid t)) (L.D t (some (L.T t x)))
  rw [L.di ht,L.dmid ht,L.dd,← k,L.dp ht h,L.point] at z
  have e := congrArg (L.D t) z
  rw [L.dd] at e
  have u := congrArg (fun p : Option A => p.getD 0) e
  change L.R (L.mid t) (L.V t (L.T t x)) = L.V t (L.T t (L.V t x)) at u
  rw [show L.T t (L.R 0 (L.V t (L.T t (L.V t x)))) =
    L.R (L.mid t) (L.V t (L.T t (L.V t x))) by rw [T,L.rr], ← u,L.rr]

end
end Universal.Exchange
#print axioms Universal.Exchange.pal
#print axioms Universal.Exchange.chart
#print axioms Universal.Exchange.recurrence

