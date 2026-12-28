import Device
namespace Loop
open Device
set_option autoImplicit false
def rotate : X → X
  | (.inl q,n) =>
     match q.val with
     | 0 => atQ 3 n | 3 => atQ 4 n | 4 => atQ 7 n | 7 => atQ 0 n | _ => atQ q n
  | (.inr b,n) => spare b n
def perm (f : ℕ → Bool) (x : X) := if f x.2 then rotate x else x
def gate (f : ℕ → Bool) (x : X) := follow (perm f x)
def loop (f : ℕ → Bool) (x : X) := follow (gate f (follow (follow x)))
theorem fourth (f : ℕ → Bool) (x : X) : perm f (perm f (perm f (perm f x)))=x := by
  rcases x with ⟨i|j,n⟩
  · fin_cases i <;> cases h : f n <;> simp [perm,h,rotate,atQ]
  · cases h : f n <;> simp [perm,h,rotate,spare]
theorem available (f : ℕ → Bool) (x : X) : gate f x=follow x ∨ gate f x=other x := by
  unfold gate perm
  split
  · rcases x with ⟨i|j,n⟩
    · fin_cases i <;> first | left; rfl | right; rfl
    · left; rfl
  · exact Or.inl rfl
theorem unitary (f : ℕ → Bool) : Function.Bijective (loop f) := by
  have a : Function.Bijective follow := mixed id
  have p : Function.Bijective (perm f) :=
    ⟨fun _ _ h => by
       have k := congrArg (fun x => perm f (perm f (perm f x))) h
       simpa only [fourth] using k,
     fun x => ⟨_,fourth f x⟩⟩
  exact a.comp ((a.comp p).comp (a.comp a))
theorem effective (f : ℕ → Bool) (n : ℕ) : loop f (atQ 4 n)=atQ 4 (policy f n) := by
  change follow (follow (if f n then atQ 3 n else atQ 0 n))=_
  unfold policy write
  cases f n <;> rfl
theorem allTimes (f : ℕ → Bool) (k : ℕ) :
    (loop f)^[k] (atQ 4 0)=atQ 4 ((policy f)^[k] 0) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Function.iterate_succ_apply',Function.iterate_succ_apply',ih,effective]
theorem first (f : ℕ → Bool) :
    (∃ k : ℕ, (loop f)^[k] (atQ 4 0)≠atQ 4 0) ↔ f 0=true := by
  rw [← origin f]
  simp only [allTimes]
  simp [atQ]
end Loop
#print axioms Loop.fourth
#print axioms Loop.available
#print axioms Loop.unitary
#print axioms Loop.effective
#print axioms Loop.allTimes
#print axioms Loop.first
namespace Loop
open Device
set_option autoImplicit false
theorem gatePerm (f : ℕ → Bool) : Function.Bijective (gate f) := by
  have a : Function.Bijective follow := mixed id
  refine a.comp (show Function.Bijective (perm f) from ?_)
  exact ⟨fun _ _ h => by
           have k := congrArg (fun x => perm f (perm f (perm f x))) h
           simpa only [fourth] using k,
          fun x => ⟨_,fourth f x⟩⟩
def duration (f : ℕ → Bool) (n : ℕ) := if f n then 6 else 4
theorem contact (f : ℕ → Bool) (n : ℕ) :
    (gate f)^[duration f n] (atQ 4 n)=atQ 4 (policy f n) := by
  have eq (b : Bool) (h : f n=b) (q : Q) :
      gate f (atQ q n)=gate (fun _ => b) (atQ q n) := by
    simp [gate,perm,atQ,h]
  unfold duration policy write
  cases h : f n
  · have a : gate f (atQ 4 n)=atQ 5 n := eq false h 4
    have b : gate f (atQ 5 n)=atQ 0 n := eq false h 5
    have c : gate f (atQ 0 n)=atQ 1 n := eq false h 0
    have d : gate f (atQ 1 n)=atQ 4 (2*n) := eq false h 1
    change gate f (gate f (gate f (gate f (atQ 4 n))))=atQ 4 (2*n)
    rw [a,b,c,d]
  · have a : gate f (atQ 4 n)=atQ 6 n := eq true h 4
    have b : gate f (atQ 6 n)=atQ 3 n := eq true h 6
    have c : gate f (atQ 3 n)=atQ 5 n := eq true h 3
    have d : gate f (atQ 5 n)=atQ 0 n := eq true h 5
    have e : gate f (atQ 0 n)=atQ 2 n := eq true h 0
    have g : gate f (atQ 2 n)=atQ 4 (2*n+1) := eq true h 2
    change gate f (gate f (gate f (gate f (gate f (gate f (atQ 4 n))))))=atQ 4 (2*n+1)
    rw [a,b,c,d,e,g]
def elapsed (f : ℕ → Bool) : ℕ → ℕ
  | 0 => 0
  | k+1 => duration f ((policy f)^[k] 0) + elapsed f k
theorem autonomous (f : ℕ → Bool) (k : ℕ) :
    (gate f)^[elapsed f k] (atQ 4 0)=atQ 4 ((policy f)^[k] 0) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [elapsed,Function.iterate_add_apply,ih,contact,Function.iterate_succ_apply']
theorem initiation (f : ℕ → Bool) :
    (∃ k : ℕ, (gate f)^[elapsed f k] (atQ 4 0)≠atQ 4 0) ↔ f 0=true := by
  rw [← origin f]
  simp only [autonomous]
  simp [atQ]
end Loop
#print axioms Loop.gatePerm
#print axioms Loop.contact
#print axioms Loop.autonomous
#print axioms Loop.initiation
