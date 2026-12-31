import Std
/- Word notation here is operator order. Reverse chronological words at the interface. -/
namespace Degree
variable {A S : Type}

structure Names (A S : Type) where
  T : A → A → A
  U : A → S → S
  inv : ∀ a b, T a (T a b) = b
  cross : ∀ a b x, U a (U b x) = U (T a b) (U a x)
  onto : ∀ a y, ∃ x, U a x = y
  linked : ∀ a b, a = b ∨ (∃ c, T c a = b) ∨ (∃ c d, T d (T c a) = b)

namespace Names
variable (C : Names A S)

theorem central (a b : A) (x : S) :
    C.U a (C.U a (C.U b x)) = C.U b (C.U a (C.U a x)) := by
  rw [C.cross a b,C.cross a (C.T a b),C.inv]

theorem slideSq (a b : A) (y : S) :
    C.U (C.T b a) (C.U (C.T b a) y) = C.U a (C.U a y) := by
  obtain ⟨x,rfl⟩ := C.onto b y
  rw [C.central a b,C.cross b a,C.cross b a]

theorem common (a b : A) (y : S) :
    C.U a (C.U a y) = C.U b (C.U b y) := by
  rcases C.linked a b with h|⟨c,h⟩|⟨c,d,h⟩
  · rw [h]
  · rw [← h,C.slideSq]
  · rw [← h,C.slideSq,C.slideSq]
end Names

def pow (z : S → S) : Nat → S → S
  | 0,x => x
  | n+1,x => z (pow z n x)

theorem split (z : S → S) (m n : Nat) (x : S) :
    pow z (m+n) x = pow z m (pow z n x) := by
  induction m with
  | zero => simp [pow]
  | succ m ih => rw [Nat.succ_add,pow,ih,pow]

def run (u : A → S → S) : List A → S → S
  | [],x => x
  | a::w,x => u a (run u w x)

theorem cat (u : A → S → S) (v w : List A) (x : S) :
    run u (v++w) x = run u v (run u w x) := by
  induction v with
  | nil => rfl
  | cons a v ih => simp [run,ih]

def pool (L : List A) : Nat → List (List A)
  | 0 => [[]]
  | n+1 => [] :: L.flatMap (fun a => (pool L n).map (List.cons a))

theorem inPool (L : List A) (all : ∀ a, a ∈ L) (n : Nat) (w : List A)
    (h : w.length ≤ n) : w ∈ pool L n := by
  induction n generalizing w with
  | zero =>
    have hw : w = [] := by simpa using h
    simp [hw,pool]
  | succ n ih =>
    cases w with
    | nil => simp [pool]
    | cons a w =>
      exact List.mem_cons.mpr (.inr (List.mem_flatMap.mpr ⟨a,all a,
        List.mem_map.mpr ⟨w,ih w (by simpa using h),rfl⟩⟩))

-- Local positive rewriting suffices below, even without an inverse for each generator.
structure Law (A S : Type) where
  L : List A
  all : ∀ a, a ∈ L
  u : A → S → S
  T : A → A → A
  z : S → S
  square : ∀ a x, u a (u a x) = z x
  cross : ∀ a b x, u a (u b x) = u (T a b) (u a x)

namespace Law
variable (D : Law A S)
theorem comm (a : A) (x : S) : D.u a (D.z x) = D.z (D.u a x) := by
  rw [← D.square a x,D.square a (D.u a x)]
theorem commute (w : List A) (k : Nat) (x : S) :
    run D.u w (pow D.z k x) = pow D.z k (run D.u w x) := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    have aux (n : Nat) (y : S) : D.u a (pow D.z n y) = pow D.z n (D.u a y) := by
      induction n with
      | zero => rfl
      | succ n ind => rw [pow,D.comm,ind,pow]
    rw [run,run,ih,aux]
theorem slide (a : A) (w : List A) (x : S) :
    D.u a (run D.u w x) = run D.u (w.map (D.T a)) (D.u a x) := by
  induction w with
  | nil => rfl
  | cons b w ih => simp only [run,List.map_cons,D.cross a b,ih]

theorem normal (w : List A) :
    ∃ k r, r.Nodup ∧ w.length = 2*k+r.length ∧
    ∀ x, run D.u w x = pow D.z k (run D.u r x) := by
  induction w using (measure List.length).wf.induction with
  | h w ih =>
    cases w with
    | nil => exact ⟨0,[],by simp,by simp,fun x => rfl⟩
    | cons a w =>
      · obtain ⟨k,r,hr,len,eq⟩ := ih w (by exact Nat.lt_succ_self _)
        by_cases m : a ∈ r
        · obtain ⟨b,c,er⟩ := List.append_of_mem m
          subst r
          obtain ⟨j,t,ht,n,e⟩ := ih (b.map (D.T a) ++ c) (by
            change (b.map (D.T a) ++ c).length < (a::w).length
            simp at len ⊢; omega)
          refine ⟨k+(j+1),t,ht,by simp at len n ⊢; omega,fun x => ?_⟩
          rw [run,eq]
          have e1 := D.commute [a] k (run D.u (b++a::c) x)
          simp only [run] at e1
          rw [e1,cat,D.slide,run,D.square]
          have e2 := D.commute (b.map (D.T a)) 1 (run D.u c x)
          simp only [pow] at e2
          rw [e2,← cat,e,split]
          rfl
        · refine ⟨k,a::r,List.nodup_cons.mpr ⟨m,hr⟩,by simp; omega,fun x => ?_⟩
          rw [run,eq]
          exact D.commute [a] k (run D.u r x)

theorem reverse (w : List A) (x : S) :
    run D.u w.reverse (run D.u w x) = pow D.z w.length x := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    simp only [List.reverse_cons,cat,run,D.square,List.length_cons]
    have h := D.commute w.reverse 1 (run D.u w x)
    simp only [pow] at h
    rw [h,ih,pow]

def reps (w : List A) : Nat → List A
  | 0 => []
  | n+1 => w ++ reps w n

theorem amplify (w : List A) (n m : Nat) (x : S)
    (e : run D.u w x = pow D.z m x) :
    (reps w n).length = n*w.length ∧ run D.u (reps w n) x = pow D.z (n*m) x := by
  induction n with
  | zero => simp [reps,run,pow]
  | succ n ih =>
    rw [reps,List.length_append,ih.1,Nat.succ_mul,Nat.add_comm w.length]
    rw [cat,ih.2,D.commute,e,← split,Nat.succ_mul]
    exact ⟨rfl,rfl⟩

theorem cancel (inj : ∀ x y, D.z x = D.z y → x = y)
    (n : Nat) (x y : S) (h : pow D.z n x = pow D.z n y) : x = y := by
  induction n with
  | zero => exact h
  | succ n ih => exact ih (inj _ _ h)

theorem escape (x : S) (inj : ∀ a b, D.z a = D.z b → a = b)
    (fresh : ∀ n, pow D.z (n+1) x ≠ x) (l : List S) :
    ∃ m, ∀ n, m ≤ n → pow D.z n x ∉ l := by
  have grow (i j : Nat) (lt : i < j) (h : pow D.z i x = pow D.z j x) : False := by
    have e : j = i + (j - i - 1 + 1) := by omega
    rw [e,split] at h
    exact fresh (j-i-1) (D.cancel inj i _ _ h.symm)
  induction l with
  | nil => exact ⟨0,by simp⟩
  | cons y l ih =>
    obtain ⟨m,b⟩ := ih
    by_cases k : ∃ i, pow D.z i x = y
    · obtain ⟨i,rfl⟩ := k
      refine ⟨m+i+1,fun n hn h => ?_⟩
      rcases List.mem_cons.mp h with t|t
      · exact grow i n (by omega) t.symm
      · exact b n (by omega) t
    · refine ⟨m,fun n hn h => ?_⟩
      rcases List.mem_cons.mp h with t|t
      · exact k ⟨n,t⟩
      · exact b n hn t

theorem bound (x : S) (inj : ∀ a b, D.z a = D.z b → a = b)
    (fresh : ∀ n, pow D.z (n+1) x ≠ x)
    (v w : List A) (h : run D.u v x = run D.u w x) : w.length ≤ v.length := by
  apply Classical.byContradiction
  intro bad
  have lt : v.length < w.length := by omega
  let l := (pool D.L D.L.length).map (fun r => run D.u r x)
  obtain ⟨m,esc⟩ := D.escape x inj fresh l
  let n := 2*m+1
  have e : run D.u (w.reverse ++ v) x = pow D.z w.length x := by
    rw [cat,h,D.reverse]
  obtain ⟨len,rp⟩ := D.amplify _ n _ _ e
  obtain ⟨k,r,nd,size,eq⟩ := D.normal (reps (w.reverse ++ v) n)
  rw [len,List.length_append,List.length_reverse,Nat.mul_add] at size
  have large := Nat.mul_le_mul_left n (show v.length + 1 ≤ w.length from lt)
  rw [Nat.mul_add,Nat.mul_one] at large
  have ge : k + m ≤ n*w.length := by unfold n at *; omega
  have high : n*w.length = k+(n*w.length-k) := by omega
  rw [eq,high,split] at rp
  have drop := D.cancel inj k _ _ rp
  apply esc (n*w.length-k) (by omega)
  rw [← drop]
  have small := nd.length_le_of_subset (show r ⊆ D.L from fun ⦃_⦄ _ => D.all _)
  exact List.mem_map.mpr ⟨r,inPool _ D.all _ _ small,rfl⟩

theorem degree (x : S) (inj : ∀ a b, D.z a = D.z b → a = b)
    (fresh : ∀ n, pow D.z (n+1) x ≠ x)
    (v w : List A) (h : run D.u v x = run D.u w x) : v.length = w.length :=
  Nat.le_antisymm (D.bound x inj fresh w v h.symm) (D.bound x inj fresh v w h)

end Law
#print axioms Names.common
#print axioms Law.normal
#print axioms Law.degree
end Degree
