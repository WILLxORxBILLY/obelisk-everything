import TwoPivots
/- Exact freedom remaining after omitting a whole interval of moving
sites. Every formal series on the internal cuts extends uniquely. -/
noncomputable section
set_option autoImplicit false
open Finset
namespace Radial
open scoped Classical
variable {d : ℕ}
def inside (a b : Site d) (m : Multi d) :=
  ∀ k, m k ≠ 0 → a.val ≤ k.val ∧ k.val < b.val
def outside (a b i : Site d) := i < a ∨ b < i
def depth (a b : Site d) (m : Multi d) := if inside a b m then 0 else wt m

theorem depthZero (a b : Site d) (m : Multi d) : depth a b m = 0 ↔ inside a b m := by
  unfold depth
  split
  · simp_all
  next h =>
    simp [h]
    intro e
    apply h
    rw [zero e]
    simp [inside]

theorem noInterval {a b i : Site d} (u : outside a b i) {m : Multi d} (v : inside a b m)
    (j : Site d) (p : ℕ) : ¬ hits i j p m := by
  rintro ⟨ne,nz,h⟩
  change i.val < a.val ∨ b.val < i.val at u
  have w : i.val ≠ j.val := fun e => ne (Fin.ext e)
  by_cases g : i.val < j.val
  · let k : Fin d := ⟨i.val,by omega⟩
    have x : k.val = i.val := rfl
    have y := h k (by omega) (by omega)
    have z := v k (by omega)
    omega
  · let k : Fin d := ⟨i.val-1,by omega⟩
    have x : k.val = i.val-1 := rfl
    have y := h k (by omega) (by omega)
    have z := v k (by omega)
    omega

theorem boundaryFree (eps : ℕ → Bool) {a b i : Site d} (u : outside a b i)
    {m : Multi d} (v : inside a b m) (f : Series d) : L eps 0 i f m = 0 := by
  have q (n : ℕ) (hn : n = i.val ∨ n = i.val+1) : cut 0 m n = 0 := by
    unfold cut
    split
    · rfl
    split
    next l =>
      by_contra bad
      have z := v ⟨n-1,by omega⟩ bad
      change a.val ≤ n-1 ∧ n-1 < b.val at z
      change i.val < a.val ∨ b.val < i.val at u
      omega
    · rfl
  simp [L,D,q _ (.inl rfl),q _ (.inr rfl),Pivot.diag,noInterval u v]

theorem retained (eps : ℕ → Bool) (a b : Site d) {m : Multi d} (v : ¬ inside a b m) :
    ∃ i : {i // outside a b i}, D eps 0 i.val m ≠ 0 := by
  have h : m ≠ 0 := by intro e; apply v; rw [e]; simp [inside]
  obtain ⟨i,j,_,bounds,x,y⟩ := outerPivots eps m h
  by_cases l : i.val < a.val
  · exact ⟨⟨i,.inl l⟩,x⟩
  by_cases r : b.val < j.val
  · exact ⟨⟨j,.inr r⟩,y⟩
  exfalso
  apply v
  intro k hk
  have := bounds k hk
  omega

theorem descends {a b i : Site d} (u : outside a b i) {j : Site d} {m : Multi d}
    {p : ℕ} (e : hits i j p m) : depth a b (interval i j p m) < depth a b m := by
  have g := smaller i j p m e
  have h : ¬ inside a b m := fun z => noInterval u z j p e
  unfold depth
  rw [ite_eq_right h]
  split <;> omega

theorem intervalData (eps : ℕ → Bool) (legal : separated eps d) (a b : Site d)
    (seed : Series d) :
    ∃! f : Series d, (∀ m, inside a b m → f m = seed m) ∧
       ∀ i, outside a b i → ∀ m, L eps 0 i f m = 0 := by
  let s : Closure.System (Multi d) {i // outside a b i} ℚ := {
    w := depth a b
    D := fun i => D eps 0 i.val
    L := fun i => L eps 0 i.val
    triangular := by
      intro i m f g h
      unfold L
      rw [sub_sub_sub_comm,← mul_sub]
      apply sub_eq_self.mpr
      apply sub_eq_zero.mpr
      refine sum_congr rfl fun j _ => sum_congr rfl fun p _ => ?_
      split
      next e => rw [h _ (descends i.property e)]
      · rfl
    init := fun i m e => boundaryFree eps i.property ((depthZero _ _ m).mp e)
    pivot := fun m g => retained eps a b (fun h => g.ne' ((depthZero _ _ m).mpr h))
    bracket := by
      intro i j m f x y
      apply sub_eq_zero.mp
      rw [bracket eps legal]
      apply sum_eq_zero
      intro p _
      split
      next g =>
        have l := descends i.property g
        rw [x _ l,y _ l,sub_zero,mul_zero]
      · rfl
  }
  obtain ⟨f,⟨x,y⟩,u⟩ := s.forced (fun i => vanish eps 0 i.val) seed
  exact ⟨f,⟨fun m h => x m ((depthZero _ _ m).mpr h),fun i h => y ⟨i,h⟩⟩,
    fun z h => u z ⟨fun m e => h.1 m ((depthZero _ _ m).mp e),fun i => h.2 i.val i.property⟩⟩

def ray (k : Fin d) (n : ℕ) : Multi d := fun i => if i = k then n else 0

theorem adjacentData (eps : ℕ → Bool) (start : eps 0 = false) (legal : separated eps d)
    (k : Fin d) (g : ℕ → ℚ) :
    ∃! f : Series d, (∀ n, f (ray k n) = g n) ∧
       ∀ i, i ≠ k.castSucc → i ≠ k.succ → (action eps 0).scaledD i f = 0 := by
  have incl (n : ℕ) : inside k.castSucc k.succ (ray k n) := by
    intro j h
    by_cases e : j = k
    · subst j; simp
    simp [ray,e] at h
  have axis (m : Multi d) (h : inside k.castSucc k.succ m) : m = ray k (m k) := by
    ext j
    by_cases e : j = k
    · simp [ray,e]
    simp only [ray,ite_eq_right e]
    by_contra bad
    have z := h j bad
    change k.val ≤ j.val ∧ j.val < k.val+1 at z
    exact e (Fin.ext (by omega))
  obtain ⟨f,⟨x,y⟩,u⟩ := intervalData eps legal k.castSucc k.succ (fun m => g (m k))
  refine ⟨f,⟨fun n => ?_,fun i a b => ?_⟩,?_⟩
  · rw [x _ (incl n)]
    simp [ray]
  · have h : outside k.castSucc k.succ i := by
      change i.val < k.val ∨ k.val+1 < i.val
      have p : i.val ≠ k.val := fun e => a (Fin.ext e)
      have q : i.val ≠ k.val+1 := fun e => b (Fin.ext e)
      omega
    ext m
    simp [legalAction eps start legal,y i h]
  · rintro z ⟨a,b⟩
    apply u z
    constructor
    · intro m h
      exact (congrArg z (axis m h)).trans (a _)
    · intro i h m
      have p : i ≠ k.castSucc := by
        rintro rfl
        simp [outside] at h
        exact Nat.not_succ_le_self _ (le_of_lt (show k.val+1 < k.val from h))
      have q : i ≠ k.succ := by
        rintro rfl
        simp [outside] at h
        exact Nat.not_succ_le_self _ (le_of_lt (show k.val+1 < k.val from h))
      have e := congrFun (b i p q) m
      simpa [legalAction eps start legal] using e

#print axioms boundaryFree
#print axioms retained
#print axioms intervalData
#print axioms adjacentData
end Radial
