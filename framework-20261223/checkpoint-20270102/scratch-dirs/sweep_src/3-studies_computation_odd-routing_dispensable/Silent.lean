import Irreducible
/-! An implementation can have arbitrarily many dispensable states.
The update uses the directed visible edge between blank and A. The
exposed record is the whole Q state, stronger than the visible label. -/
namespace Spare
open Shared ObeliskV6.Bridges.ReturnRecovery
abbrev Extra (n : Nat) := Cell × Fin (n+1)
def increment (n : Nat) (v : V) (a : L) : Nat :=
  if a = 0 then if v = 0 then 1 else if v = 1 then n else 0 else 0
def digit (n j : Nat) : Fin (n+1) := ⟨j%(n+1),Nat.mod_lt _ (by omega)⟩
def write (n : Nat) (x : Extra n) (a : L) : Extra n :=
  (qstep x.1 a,digit n (x.2.val+increment n x.1.1 a))
def extraStart (n j : Nat) : Extra n := ((0,0), digit n j)
theorem back (n) (x : Extra n) (a : L) :
    run (write n) x [a,a] = (run qstep x.1 [a,a],x.2) := by
  have edges : ∀ i b, ∀ m : Nat, increment m i b + increment m (add i b) b = 0 ∨
      increment m i b + increment m (add i b) b = m+1 := by
    intro i b m
    have u : ∀ y : V, y = 0 ∨ y = 1 ∨ y = 2 ∨ y = 3 := by decide
    have v : ∀ y : L, y = 0 ∨ y = 1 ∨ y = 2 := by decide
    rcases u i with rfl|rfl|rfl|rfl <;> rcases v b with rfl|rfl|rfl <;>
      simp [increment,add,key] <;> first | omega | right <;> rfl
  refine Prod.ext rfl (Fin.ext ?_)
  change ((x.2.val + increment n x.1.1 a)%(n+1)+increment n (add x.1.1 a) a)%(n+1) = x.2.val
  rw [Nat.mod_add_mod,Nat.add_assoc]
  rcases edges x.1.1 a n with h|h
  · rw [h,Nat.add_zero,Nat.mod_eq_of_lt x.2.isLt]
  · rw [h,Nat.add_mod_right,Nat.mod_eq_of_lt x.2.isLt]
theorem fourExtra (n) : Four (write n) := by
  intro x a
  change run (write n) (run (write n) x [a,a]) [a,a] = _
  rw [back,back]
  exact Prod.ext (q4 x.1 a) rfl
def enlarged (n) : Device (Extra n) :=
  ⟨extraStart n 0,fun x => x.1.1,write n,rfl,fun _ _ => rfl,revFour (fourExtra n)⟩
theorem enough (n) : Strong (enlarged n) := by
  refine ⟨fourExtra n,?_,?_⟩
  · intro x a b c i j k
    obtain ⟨u,v,w,z⟩ := qs.2.1 x.1 a b c i j k
    exact ⟨fun h => u (congrArg Prod.fst h),fun h => v (congrArg Prod.fst h),
      fun h => w (congrArg Prod.fst h),fun h => z (congrArg Prod.fst h)⟩
  · intro x a b c d i j k
    exact fun h => qs.2.2 x.1 a b c d i j k (congrArg Prod.fst h)
theorem forget (n) (x : Extra n) (w : W) :
    (run (write n) x w).1 = run qstep x.1 w := by
  induction w generalizing x with
  | nil => rfl
  | cons a _ ih => exact ih (write n x a)
def block (b : Bool) : W :=
  if b then [0,1,2,2,0,1] else [2,0,1,2,0,1]
theorem matched (b) : (block b).length = 6 ∧ ∀ a : L, (block b).count a = 2 := by
  revert b; decide
theorem storeOne (n j b) : run (write n) (extraStart n j) (block b) =
    extraStart n (j + if b then 1 else 0) := by
  have effect (c : Cell) (a : L) (d : Nat) (e : increment n c.1 a = d) (v : Nat) :
      write n (c,digit n v) a = (qstep c a,digit n (v+d)) := by
    simp only [write,digit,e,Nat.mod_add_mod]
  cases b
  · change run (write n) ((0,0),digit n j) [2,0,1,2,0,1] = _
    simp only [run,List.foldl_cons,List.foldl_nil]
    repeat rw [effect _ _ 0 rfl]
    rfl
  · change run (write n) ((0,0),digit n j) [0,1,2,2,0,1] = _
    simp only [run,List.foldl_cons,List.foldl_nil]
    rw [effect _ _ 1 rfl]
    repeat rw [effect _ _ 0 rfl]
    rfl
def blocks (b : Bool) : Nat → W
  | 0 => []
  | m+1 => blocks b m ++ block b
theorem storeMany (n j b m) :
    run (write n) (extraStart n j) (blocks b m) = extraStart n (j + if b then m else 0) := by
  induction m with
  | zero => cases b <;> rfl
  | succ m ih =>
    have e := (congrArg (fun y => run (write n) y (block b)) ih).trans (storeOne n _ b)
    rw [blocks]
    cases b <;> exact List.foldl_append.trans e
def history (n) (i : Fin (n+1)) := blocks true i.val ++ blocks false (n-i.val)
theorem produce (n) (i : Fin (n+1)) : read (enlarged n) (history n i) = ((0,0),i) := by
  rw [history,joinRun]
  change run (write n) (run (write n) (extraStart n 0) _) _ = _
  rw [storeMany,storeMany]
  simp only [extraStart,digit,ite_true,Bool.false_eq_true,ite_false,Nat.zero_add,
    Nat.add_zero,Nat.mod_eq_of_lt i.isLt]
theorem counts (n) (i : Fin (n+1)) :
    (history n i).length = 6*n ∧ ∀ a : L, (history n i).count a = 2*n := by
  have e (b : Bool) (m : Nat) : (blocks b m).length = 6*m ∧ ∀ a : L, (blocks b m).count a = 2*m := by
    induction m with
    | zero => simp [blocks]
    | succ m ih =>
      simp only [blocks,List.length_append,List.count_append,ih.1,ih.2,(matched b).1,(matched b).2]
      exact ⟨by omega,fun _ => by omega⟩
  simp only [history,List.length_append,List.count_append,(e _ _).1,(e _ _).2]
  exact ⟨by omega,fun _ => by omega⟩
end Spare
