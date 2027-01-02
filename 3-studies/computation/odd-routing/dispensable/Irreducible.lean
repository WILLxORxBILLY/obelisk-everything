import Cycle
/-! A state merger must still determine the next merged state under each
command. We only require visible labels and separation of AA from idle. -/
namespace Spare
open Shared ObeliskV6.Bridges.ReturnRecovery
variable {k : Nat} {Y : Type}
def Stable (f : S k → Y) :=
  ∀ x y, f x = f y → ∀ a, f (step k x a) = f (step k y a)
def Keep (f : S k → Y) := ∀ x, f (run (step k) x [0,0]) ≠ f x
theorem extend {f : S k → Y} (s : Stable f) (x y) (h : f x = f y) (w : W) :
    f (run (step k) x w) = f (run (step k) y w) := by
  induction w generalizing x y with
  | nil => exact h
  | cons a _ ih => exact ih _ _ (s x y h a)

theorem blankSlots {f : S k → Y} (s : Stable f) (h : Keep f) (x d : Nat)
    (b : 0 < d) (c : d < size k) : f (base k x) ≠ f (base k (x+d)) := by
  intro e
  have many (n) : f (base k x) = f (base k (x+n*d)) := by
    induction n with
    | zero => simp
    | succ n ih =>
      have t := extend s _ _ e (turns (n*d))
      rw [roll,roll] at t
      rw [Nat.succ_mul,show x + (n*d+d) = x+d+n*d by omega]
      exact ih.trans t
  have eq : 2^(k+2)*2 = size k := by unfold size half; omega
  obtain ⟨r,hr⟩ := multiple (k+2) d (by rw [eq,Nat.mod_eq_of_lt c]; omega)
  rw [eq] at hr
  have t := many r
  apply h (base k x)
  rw [twice,t]
  change f (base k (x % size k + half k)) = _
  rw [← baseMod k (x % size k + half k),Nat.mod_add_mod,← baseMod k (x+r*d),
    ← Nat.add_mod_mod x (r*d),hr]
  rfl

theorem noMerger (f : S k → Y) (s : Stable f) (h : Keep f) (v : Decode f Prod.fst) :
    Decode f id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  have zero (x y : Fin (size k)) (e : f (0,x) = f (0,y)) : x = y := by
    have put (z : Fin (size k)) : base k z.val = (0,z) :=
      Prod.ext rfl (Fin.ext (Nat.mod_eq_of_lt z.isLt))
    have ord (a b : Fin (size k)) (ne : a.val < b.val) : f (0,a) ≠ f (0,b) := by
      have t := blankSlots s h a.val (b.val-a.val) (by omega) (by omega)
      rw [Nat.add_sub_of_le (by omega : a.val ≤ b.val),put,put] at t
      exact t
    apply Fin.ext
    have p : ¬ x.val < y.val := fun e' => ord x y e' e
    have q : ¬ y.val < x.val := fun e' => ord y x e' e.symm
    omega
  rintro ⟨i,x⟩ ⟨j,y⟩ e
  have a : i = j := (Obelisk.recovery_iff_constant_on_fibres _ _).mp v _ _ e
  subst j
  by_cases hi : i = 0
  · subst i; exact Prod.ext rfl (zero x y e)
  · have g : ∀ v : V, v ≠ 0 → ∃ a, add v a = 0 := by decide
    obtain ⟨a,ha⟩ := g i hi
    have ret (z : Fin (size k)) : step k (i,z) a = (0,(step k (i,z) a).2) :=
      Prod.ext ha rfl
    have p := s _ _ e a
    rw [ret x,ret y] at p
    apply ((machine k).rev a).1
    change step k (i,x) a = step k (i,y) a
    rw [ret x,ret y]
    exact Prod.ext rfl (zero _ _ p)

theorem historyBound (f : W → Y)
    (fromState : Decode (read (machine k)) f)
    (next : ∀ u v, f u = f v → ∀ a, f (u ++ [a]) = f (v ++ [a]))
    (test : ∀ u, f (u ++ [0,0]) ≠ f u)
    (visible : Decode f vis) : Decode f (read (machine k)) := by
  let path := fun x : S k => turns x.2.val ++ out x.1
  let g := fun x : S k => f (path x)
  have factor (u : W) : g (read (machine k) u) = f u :=
    (Obelisk.recovery_iff_constant_on_fibres _ _).mp fromState _ _ (reached k _)
  have after (x : S k) (w : W) : g (run (step k) x w) = f (path x ++ w) := by
    have t := factor (path x ++ w)
    rw [joinRun,show read (machine k) (path x) = x from reached k x] at t
    exact t
  have s : Stable g := by
    intro x y e a
    exact (after x [a]).trans ((next _ _ e a).trans (after y [a]).symm)
  have h : Keep g := by
    intro x e
    exact test (path x) ((after x _).symm.trans e)
  have v : Decode g Prod.fst := by
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    have z (x) : vis (path x) = x.1 := by
      rw [← project (machine k),show read (machine k) (path x) = x from reached k x]; rfl
    intro x y e
    exact (z x).symm.trans (((Obelisk.recovery_iff_constant_on_fibres _ _).mp visible _ _ e).trans (z y))
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro u w e
  exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp (noMerger g s h v) _ _
    ((factor u).trans (e.trans (factor w).symm))
end Spare
