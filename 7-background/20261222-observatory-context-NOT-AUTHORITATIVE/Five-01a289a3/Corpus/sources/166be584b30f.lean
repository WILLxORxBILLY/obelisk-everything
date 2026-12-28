import Join
namespace LocalReturn
open Future
open Separate (Law)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X)
variable {I A B : Type}
theorem tiny : Small X := by
  let xs := List.finRange 4
  refine ⟨xs.flatMap (fun a => xs.map (fun b => (a,b))),?_⟩
  rintro ⟨a,b⟩
  exact List.mem_flatMap.mpr ⟨a,List.mem_finRange _,List.mem_map.mpr ⟨b,List.mem_finRange _,rfl⟩⟩

theorem tables (a : Small A) (b : Small B) (z : B) : Small (A → B) := by
  classical
  obtain ⟨xs,hx⟩ := a
  obtain ⟨ys,hy⟩ := b
  have aux (l : List A) : ∃ fs : List (A → B), ∀ f : A → B, ∃ g ∈ fs, ∀ i ∈ l, g i = f i := by
    induction l with
    | nil => exact ⟨[fun _ => z],fun _ => ⟨fun _ => z,by simp,by simp⟩⟩
    | cons i is ih =>
      obtain ⟨fs,hf⟩ := ih
      refine ⟨fs.flatMap (fun g => ys.map (fun y j => if j = i then y else g j)),?_⟩
      intro f
      obtain ⟨g,u,v⟩ := hf f
      refine ⟨fun j => if j = i then f i else g j,
        List.mem_flatMap.mpr ⟨g,u,List.mem_map.mpr ⟨f i,hy _,rfl⟩⟩,?_⟩
      intro j e
      by_cases w : j = i
      · simp [w]
      · simp [w,v j ((List.mem_cons.mp e).resolve_left w)]
  obtain ⟨fs,h⟩ := aux xs
  refine ⟨fs,fun f => ?_⟩
  obtain ⟨g,hg,eq⟩ := h f
  exact (show g = f from funext fun i => eq i (hx i)) ▸ hg

theorem repeats (small : Small A) (f : Nat → A) : ∃ i j, i < j ∧ f i = f j := by
  classical
  obtain ⟨xs,h⟩ := small
  apply Classical.byContradiction;intro no
  have aux (n : Nat) : ∃ l : List A, l.length = n ∧ l.Nodup ∧ ∀ a ∈ l, ∃ i, i < n ∧ f i = a := by
    induction n with
    | zero => exact ⟨[],by simp⟩
    | succ n ih =>
      obtain ⟨l,e,u,v⟩ := ih
      refine ⟨f n :: l,by simp [e],List.nodup_cons.mpr ⟨?_,u⟩,?_⟩
      · intro m
        obtain ⟨i,r,q⟩ := v _ m
        exact no ⟨i,n,r,q⟩
      · intro a m
        rcases List.mem_cons.mp m with rfl|b
        · exact ⟨n,by omega,rfl⟩
        · obtain ⟨i,r,q⟩ := v _ b
          exact ⟨i,by omega,q⟩
  obtain ⟨l,e,u,_⟩ := aux (xs.length+1)
  have := u.length_le_of_subset (show l ⊆ xs from fun {_} _ => h _)
  omega

def round (f : A → A) : Nat → A → A
 | 0 => id
 | n+1 => fun x => f (round f n x)

-- No monitor, flags, direction change or stored trace. Recurrence is automatic
-- for a repeated fixed selection. The period is not a stopping signal.
theorem recurrence {side : I → Bool} (small : Small I) (p : Plan side)
    (k : Law) (b : I → Bool) :
    ∃ n : Nat, 0 < n ∧ ∀ s, Clean p s → round (snap k (restrictPlan p b)) n s = s := by
  let f := snap k (restrictPlan p b)
  have sb : Small (Board I) := tables small tiny (0,0)
  obtain ⟨i,j,lt,e⟩ := repeats (tables sb sb (fun _ => (0,0))) (round f)
  have keep (s : Board I) (c : Clean p s) (n : Nat) : Clean p (round f n s) := by
    induction n with
    | zero => exact c
    | succ n ih => exact preserved ih (Trace.more .start b)
  have cancel (u v : Nat) (l : u < v) (eq : ∀ s, Clean p s → round f u s = round f v s) :
      ∀ s, Clean p s → round f (v-u) s = s := by
    induction u generalizing v with
    | zero => exact fun s c => (eq s c).symm
    | succ u ih =>
      cases v with
      | zero => omega
      | succ v =>
        rw [Nat.succ_sub_succ_eq_sub]
        exact ih v (by omega) fun s c => unique k p b _ _ (keep s c u) (keep s c v) (eq s c)
  exact ⟨j-i,by omega,cancel i j lt (fun s _ => congrFun e s)⟩
