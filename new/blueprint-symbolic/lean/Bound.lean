import Fragments
/- Every even paid histogram of an all-positive complete cross family
   has a live representative consisting of homogeneous adjacent pairs. -/
namespace Bound26
open Fragment26
variable {I : Type} [DecidableEq I]
def law (m : I → Nat) (K : I → I → Bool) : Law I where
 quota := fun i => 2 * m i
 target := fun _ => z
 step := fun j i => (j != i,0)
 sign := K

def pairs (f : I → Nat) : List I → List I
 | [] => []
 | i::xs => List.replicate (2*f i) i ++ pairs f xs

theorem multiplicity (f : I → Nat) (xs : List I) (i : I) :
    (pairs f xs).count i = 2 * f i * xs.count i := by
 induction xs with
 | nil => simp [pairs]
 | cons j xs ih =>
    simp only [pairs, List.count_append,List.count_replicate, List.count_cons,ih]
    by_cases h : j = i
    · subst j; simp [Nat.mul_add,Nat.add_comm]
    · simp [h]

variable (m : I → Nat) (K : I → I → Bool)
def clean (w : List I) :=
    passes (law m K) (fun _ => z) w ∧ (∀ i, move (law m K) w i = z)

theorem joinClean {u v : List I} (a : clean m K u) (b : clean m K v) :
    clean m K (u++v) := by
 have e : post (law m K) (fun _ => z) u = (fun _ => z) := by
    funext i
    unfold post
    rw [a.2,neutral]
 constructor
 · rw [chain,e]; exact ⟨a.1,b.1⟩
 · intro i; rw [displacement,a.2,b.2,neutral]

theorem pairClean (x : I) : clean m K [x,x] := by
 constructor
 · intro i d h
   simp only [need] at h
   rcases h with ⟨rfl,rfl⟩|⟨e,⟨rfl,rfl⟩|⟨_,h,_⟩,rfl⟩
   · rfl
   · simp [law,plus,z]
   · contradiction
 · intro i
   simp [move, law, plus, z]

theorem empty : clean m K [] := by
 exact ⟨fun i d h => False.elim h, fun _ => rfl⟩

theorem repeatClean (x : I) (n : Nat) :
    clean m K (List.replicate (2*n) x) := by
 induction n with
 | zero => exact empty m K
 | succ k ih =>
    rw [Nat.mul_succ,List.replicate_succ,List.replicate_succ]
    exact joinClean m K (pairClean m K x) ih

theorem cleanAll (f : I → Nat) (xs : List I) : clean m K (pairs f xs) := by
 induction xs with
 | nil => exact empty m K
 | cons a _ ih => exact joinClean m K (repeatClean m K a _) ih

variable {n : Nat}
def pack (f : Fin n → Nat) := pairs f (List.finRange n)
theorem packCount (f : Fin n → Nat) (i : Fin n) :
    (pack f).count i = 2 * f i := by
 simp [pack,multiplicity,(List.nodup_finRange n).count,List.mem_finRange]

theorem productive (M : Fin n → Nat) (H : Fin n → Fin n → Bool)
   (f : ∀ i, Fin (M i + 1)) :
    live (law M H) (pack (fun i => (f i).val)) := by
 let g := fun i => M i - (f i).val
 refine ⟨[],pack g,?_,?_⟩
 · intro i
   simp only [List.nil_append,List.count_append,packCount,law]
   have := (f i).isLt
   unfold g
   omega
 · rw [List.nil_append]
   exact (joinClean M H (cleanAll M H _ _) (cleanAll M H _ _)).1

-- Each sound code must contain a copy of the whole product of boxes,
-- even at a fixed initial comparison profile.
theorem boxes (M : Fin n → Nat) (H : Fin n → Fin n → Bool)
    {R : Type} (code : List (Fin n) → R)
    (sound : ∀ u v, code u = code v → agree (law M H) u v) :
    Function.Injective (fun f : ∀ i, Fin (M i+1) => code (pack (fun i => (f i).val))) := by
 intro f g e
 have h := (necessity _ (productive M H f)
     (sound _ (pack (fun i => (g i).val)) e)).1
 funext i
 apply Fin.ext
 have k := h i
 rw [packCount,packCount] at k
 omega

end Bound26
#print axioms Bound26.multiplicity
#print axioms Bound26.cleanAll
#print axioms Bound26.productive
#print axioms Bound26.boxes
