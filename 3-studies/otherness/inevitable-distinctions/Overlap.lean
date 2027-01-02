import Cotransitivity

/-! The Prefix Overlap Theorem. A single proposed identification either
joins two disjoint subtrees point by point or identifies successive
copies of the same initial block within one subtree. -/
namespace ChangeQuestion.Overlap
open Merge Conflict Boundary
set_option autoImplicit false

variable {Q : Type} {u v r x y z : List Q}

def Pair (u v x y : List Q) : Prop := x = u ∧ y = v

theorem flip : Close (Pair u v) x y → Close (Pair v u) x y := by
  intro h
  induction h with
  | base h => exact .symm (.base ⟨h.2,h.1⟩)
  | refl => exact .refl _
  | symm _ h => exact .symm h
  | trans _ _ a b => exact .trans a b
  | step i _ h => exact .step i h

theorem move (u v w : List Q) :
    Close (Pair u v) (u ++ w) (v ++ w) :=
  suffix _ (.base ⟨rfl,rfl⟩) w

/-- Include both orientations of a directed relation, and equality. -/
def Both (R : Links Q) (x y : List Q) := x = y ∨ R x y ∨ R y x

theorem reverse {R : Links Q} (h : Both R x y) : Both R y x := by
  rcases h with e|a|a
  · exact .inl e.symm
  · exact .inr (.inr a)
  · exact .inr (.inl a)

theorem close_of {R : Links Q} (base : R u v)
    (successor : ∀ {a b}, R a b → ∀ i, R (a ++ [i]) (b ++ [i]))
    (seq : ∀ {a b c}, R a b → R b c → Both R a c)
    (outward : ∀ {a b c}, R b a → R b c → Both R a c)
    (inward : ∀ {a b c}, R a b → R c b → Both R a c)
    (h : Close (Pair u v) x y) : Both R x y := by
  induction h with
  | base h =>
    obtain ⟨rfl,rfl⟩ := h
    exact .inr (.inl base)
  | refl => exact .inl rfl
  | symm _ h => exact reverse h
  | trans _ _ h g =>
    rcases h with rfl|a|a
    · exact g
    · rcases g with rfl|b|b
      · exact .inr (.inl a)
      · exact seq a b
      · exact inward a b
    · rcases g with rfl|b|b
      · exact .inr (.inr a)
      · exact outward a b
      · exact reverse (seq b a)
  | step i _ h =>
    rcases h with rfl|a|a
    · exact .inl rfl
    · exact .inr (.inl (successor a i))
    · exact .inr (.inr (successor a i))

theorem incomparable_close (a : ¬ List.IsPrefix u v) (b : ¬ List.IsPrefix v u) :
    Close (Pair u v) x y ↔
      x = y ∨ (∃ w, x = u ++ w ∧ y = v ++ w) ∨ (∃ w, y = u ++ w ∧ x = v ++ w) := by
  constructor
  · refine close_of (R := fun p q => ∃ w, p = u ++ w ∧ q = v ++ w)
      ⟨[],by simp⟩ ?_ ?_ ?_ ?_
    · rintro _ _ ⟨w,rfl,rfl⟩ i
      exact ⟨w ++ [i],by simp⟩
    · rintro _ _ _ ⟨w,rfl,rfl⟩ ⟨t,e,rfl⟩
      exact ((List.prefix_or_prefix_of_prefix (List.prefix_append v w)
        (show List.IsPrefix u (v ++ w) from ⟨t,e.symm⟩)).elim b a).elim
    · rintro _ _ _ ⟨w,rfl,rfl⟩ ⟨t,e,rfl⟩
      exact .inl (congrArg (v ++ ·) (List.append_cancel_left e))
    · rintro _ _ _ ⟨w,rfl,rfl⟩ ⟨t,rfl,e⟩
      exact .inl (congrArg (u ++ ·) (List.append_cancel_left e))
  · rintro (rfl|⟨w,rfl,rfl⟩|⟨w,rfl,rfl⟩)
    · exact .refl _
    · exact move u v w
    · exact .symm (move u v w)

def power (r : List Q) (n : Nat) := (List.replicate n r).flatten

@[simp] theorem power_zero (r : List Q) : power r 0 = [] := rfl

theorem power_succ (r : List Q) (n : Nat) : power r (n+1) = r ++ power r n := by
  simp [power,List.replicate_succ]

theorem power_add (r : List Q) (m n : Nat) :
    power r (m+n) = power r m ++ power r n := by
  induction m with
  | zero => simp
  | succ m ih => rw [Nat.succ_add,power_succ,power_succ r m,ih,List.append_assoc]

@[simp] theorem power_length (r : List Q) (n : Nat) :
    (power r n).length = n * r.length := by
  induction n with
  | zero => simp
  | succ n ih => rw [power_succ,List.length_append,ih,Nat.succ_mul,Nat.add_comm]

def Span (u r x y : List Q) := ∃ w n, x = u ++ w ∧ y = u ++ power r n ++ w

theorem advance (u r w : List Q) (n : Nat) :
    Close (Pair u (u ++ r)) (u ++ w) (u ++ power r n ++ w) := by
  induction n with
  | zero => simp only [power_zero,List.append_nil]; exact .refl _
  | succ n ih =>
    apply Close.trans ih
    simpa only [power_succ,List.append_assoc] using move u (u ++ r) (power r n ++ w)

theorem span_close (a : Span u r x y) : Close (Pair u (u ++ r)) x y := by
  obtain ⟨w,n,rfl,rfl⟩ := a
  exact advance u r w n

theorem span_trans (a : Span u r x y) (b : Span u r y z) : Span u r x z := by
  obtain ⟨w,n,rfl,rfl⟩ := a
  obtain ⟨t,m,h,rfl⟩ := b
  rw [List.append_assoc] at h
  rw [← List.append_cancel_left h]
  exact ⟨w,m+n,rfl,by simp [power_add]⟩

theorem upper {m n : Nat} (le : m ≤ n) (u r w : List Q) :
    Span u r (u ++ power r m ++ w) (u ++ power r n ++ w) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le le
  exact ⟨power r m ++ w,k,List.append_assoc _ _ _,by rw [Nat.add_comm]; simp [power_add]⟩

theorem lower {m n : Nat} (le : m ≤ n) {w t : List Q}
    (e : power r m ++ w = power r n ++ t) :
    Span u r (u ++ t) (u ++ w) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le le
  rw [power_add,List.append_assoc] at e
  exact ⟨t,k,rfl,by rw [List.append_cancel_left e,List.append_assoc]⟩

theorem nested_close :
    Close (Pair u (u ++ r)) x y ↔ x = y ∨ Span u r x y ∨ Span u r y x := by
  constructor
  · refine close_of (R := Span u r) ⟨[],1,by simp [power_succ]⟩ ?_ ?_ ?_ ?_
    · rintro _ _ ⟨w,n,rfl,rfl⟩ i
      exact ⟨w ++ [i],n,by simp⟩
    · exact fun a b => .inr (.inl (span_trans a b))
    · rintro _ _ _ ⟨w,m,rfl,rfl⟩ ⟨t,n,h,rfl⟩
      rw [← List.append_cancel_left h]
      rcases Nat.le_total m n with e|e
      · exact .inr (.inl (upper e u r w))
      · exact .inr (.inr (upper e u r w))
    · rintro _ _ _ ⟨w,m,rfl,rfl⟩ ⟨t,n,rfl,h⟩
      rw [List.append_assoc,List.append_assoc u (power r n)] at h
      have d := List.append_cancel_left h
      rcases Nat.le_total m n with e|e
      · exact .inr (.inr (lower e d))
      · exact .inr (.inl (lower e d.symm))
  · rintro (rfl|a|a)
    · exact .refl _
    · exact span_close a
    · exact .symm (span_close a)

variable (E : Data Q)

def Opposite (x y : List Q) :=
  ∃ i j, (E x i j true ∧ E y i j false) ∨ (E x i j false ∧ E y i j true)

theorem forced (c : Close (Pair u v) x y) (h : Opposite E x y) : Apart E u v := by
  apply (forced_by_data E u v).mpr
  obtain ⟨i,j,⟨a,b⟩|⟨a,b⟩⟩ := h
  · exact ⟨x,y,i,j,c,a,b⟩
  · exact ⟨y,x,i,j,.symm c,b,a⟩

variable (ok : ∀ w i j, E w i j true → ¬ E w i j false)
include ok

/-- Disjoint subtrees have a single common distinguishing continuation. -/
theorem incomparable_apart (a : ¬ List.IsPrefix u v) (b : ¬ List.IsPrefix v u) :
    Apart E u v ↔ ∃ w, Opposite E (u ++ w) (v ++ w) := by
  constructor
  · intro d
    obtain ⟨p,q,i,j,c,t,f⟩ := (forced_by_data E u v).mp d
    rcases (incomparable_close a b).mp c with rfl|⟨w,rfl,rfl⟩|⟨w,rfl,rfl⟩
    · exact (ok _ _ _ t f).elim
    · exact ⟨w,i,j,.inl ⟨t,f⟩⟩
    · exact ⟨w,i,j,.inr ⟨f,t⟩⟩
  · rintro ⟨w,h⟩
    exact forced E (move u v w) h

/-- A comparison across n copies of r can force u and ur apart even if
no observed difference directly compares a single copy of r. -/
theorem nested_apart (u r : List Q) :
    Apart E u (u ++ r) ↔
      ∃ w n, 0 < n ∧ Opposite E (u ++ w) (u ++ power r n ++ w) := by
  constructor
  · intro d
    obtain ⟨p,q,i,j,c,t,f⟩ := (forced_by_data E u (u ++ r)).mp d
    rcases nested_close.mp c with rfl|⟨w,n,rfl,rfl⟩|⟨w,n,rfl,rfl⟩
    · exact (ok _ _ _ t f).elim
    · cases n with
      | zero => simp only [power_zero,List.append_nil] at f; exact (ok _ _ _ t f).elim
      | succ n => exact ⟨w,n+1,Nat.zero_lt_succ _,i,j,.inl ⟨t,f⟩⟩
    · cases n with
      | zero => simp only [power_zero,List.append_nil] at t; exact (ok _ _ _ t f).elim
      | succ n => exact ⟨w,n+1,Nat.zero_lt_succ _,i,j,.inr ⟨f,t⟩⟩
  · rintro ⟨w,n,_,h⟩
    exact forced E (advance u r w n) h

end ChangeQuestion.Overlap
#print axioms ChangeQuestion.Overlap.flip
#print axioms ChangeQuestion.Overlap.move
#print axioms ChangeQuestion.Overlap.reverse
#print axioms ChangeQuestion.Overlap.close_of
#print axioms ChangeQuestion.Overlap.incomparable_close
#print axioms ChangeQuestion.Overlap.power_zero
#print axioms ChangeQuestion.Overlap.power_succ
#print axioms ChangeQuestion.Overlap.power_add
#print axioms ChangeQuestion.Overlap.power_length
#print axioms ChangeQuestion.Overlap.advance
#print axioms ChangeQuestion.Overlap.span_close
#print axioms ChangeQuestion.Overlap.span_trans
#print axioms ChangeQuestion.Overlap.upper
#print axioms ChangeQuestion.Overlap.lower
#print axioms ChangeQuestion.Overlap.nested_close
#print axioms ChangeQuestion.Overlap.forced
#print axioms ChangeQuestion.Overlap.incomparable_apart
#print axioms ChangeQuestion.Overlap.nested_apart

/-! The Finite Tests Theorem. Every forced separation has a fixed
finite family of tests. If all measured prefixes have length at most
d, the family needs at most d words. Neither run ever exceeds d+2
questions including the two histories being compared. -/
namespace ChangeQuestion.Overlap
open Return Merge Conflict Boundary
set_option autoImplicit false

variable {Q : Type} {u v w r : List Q} {d n : Nat}
variable (E : Data Q)

def Separates (u v : List Q) (tests : List (List Q)) :=
  ∀ (S : Type) (M : Machine Q S) (s : S), Reads E M s →
    ∃ t ∈ tests, ¬ Agrees M M (go M s u) (go M s v) t

theorem apart_reverse (a : Apart E u v) : Apart E v u := by
  rintro ⟨S,M,s,ok,h⟩
  exact a ⟨S,M,s,ok,Record.same_symm M h⟩

theorem swap {tests : List (List Q)} (a : Separates E u v tests) :
    Separates E v u tests := by
  intro S M s ok
  obtain ⟨t,h,f⟩ := a S M s ok
  exact ⟨t,h,fun g => f (fun w i j z e => (g w i j z e).symm)⟩

theorem signal (h : Opposite E (u ++ w) (v ++ w)) :
    ∃ i j, Separates E u v [w ++ [i,j]] := by
  obtain ⟨i,j,obs⟩ := h
  refine ⟨i,j,?_⟩
  intro S M s ok
  refine ⟨_,List.mem_cons_self,fun r => ?_⟩
  have eq := r w i j [] rfl
  rw [← Return.append,← Return.append] at eq
  rcases obs with ⟨a,b⟩|⟨a,b⟩ <;> rw [ok _ _ _ _ a,ok _ _ _ _ b] at eq <;> contradiction

def trials (r w : List Q) (n : Nat) (i j : Q) :=
  (List.range n).map (fun k => power r k ++ w ++ [i,j])

theorem chain (h : Opposite E (u ++ w) (u ++ power r n ++ w)) :
    ∃ i j, Separates E u (u ++ r) (trials r w n i j) := by
  obtain ⟨i,j,obs⟩ := h
  refine ⟨i,j,?_⟩
  intro S M s ok
  apply Classical.byContradiction
  intro no
  let a := fun k => diff M (go M s (u ++ power r k ++ w)) i j
  have flat (k : Nat) (b : k ≤ n) : a 0 = a k := by
    induction k with
    | zero => rfl
    | succ k ih =>
      have mem : power r k ++ w ++ [i,j] ∈ trials r w n i j :=
        List.mem_map.mpr ⟨k,List.mem_range.mpr b,rfl⟩
      have pass : Agrees M M (go M s u) (go M s (u ++ r)) (power r k ++ w ++ [i,j]) :=
        Classical.byContradiction (fun f => no ⟨_,mem,f⟩)
      have eq := pass (power r k ++ w) i j [] rfl
      apply Eq.trans (ih (by omega))
      rw [← Return.append,← Return.append] at eq
      simpa only [a,power_succ,List.append_assoc] using eq
  have eq := flat n (Nat.le_refl _)
  simp only [a,power_zero,List.append_nil] at eq
  rcases obs with ⟨a,b⟩|⟨a,b⟩ <;> rw [ok _ _ _ _ a,ok _ _ _ _ b] at eq <;> contradiction

def Depth (d : Nat) := ∀ p i j b, E p i j b → p.length ≤ d

def Within (u v : List Q) (d : Nat) (ts : List (List Q)) := ts.length ≤ d ∧
  ∀ t ∈ ts, (u ++ t).length ≤ d + 2 ∧ (v ++ t).length ≤ d + 2

theorem bounds {x y : List Q} (depth : Depth E d) (h : Opposite E x y) :
    x.length ≤ d ∧ y.length ≤ d := by
  obtain ⟨i,j,⟨a,b⟩|⟨a,b⟩⟩ := h <;> exact ⟨depth _ _ _ _ a,depth _ _ _ _ b⟩

variable (ok : ∀ w i j, E w i j true → ¬ E w i j false)
include ok

theorem single_test (a : ¬ List.IsPrefix u v) (b : ¬ List.IsPrefix v u) (h : Apart E u v) :
    ∃ t, Separates E u v [t] ∧ ∀ d, Depth E d → Within u v d [t] := by
  obtain ⟨w,f⟩ := (incomparable_apart E ok a b).mp h
  obtain ⟨i,j,g⟩ := signal E f
  refine ⟨_,g,?_⟩
  intro d depth
  obtain ⟨l,r⟩ := bounds E depth f
  have p : 0 < u.length :=
    List.length_pos_iff.mpr (by rintro rfl; exact a List.nil_prefix)
  simp only [List.length_append] at l r
  simp only [Within,List.length_cons,List.length_nil,List.mem_singleton]
  constructor
  · omega
  · rintro _ rfl
    simp only [List.length_append,List.length_cons,List.length_nil]; omega

theorem nested_tests (h : Apart E u (u ++ r)) :
    ∃ ts, Separates E u (u ++ r) ts ∧ ∀ d, Depth E d → Within u (u ++ r) d ts := by
  have pos : 0 < r.length := by
    apply List.length_pos_iff.mpr
    rintro rfl
    obtain ⟨w,n,_,i,j,o⟩ := (nested_apart E ok u []).mp h
    have z : power ([] : List Q) n = [] := List.length_eq_zero_iff.mp (by simp)
    simp only [z,List.append_nil] at o
    exact o.elim (fun a => ok _ _ _ a.1 a.2) (fun a => ok _ _ _ a.2 a.1)
  obtain ⟨w,n,_,o⟩ := (nested_apart E ok u r).mp h
  obtain ⟨i,j,g⟩ := chain E o
  refine ⟨_,g,?_⟩
  intro d depth
  have l := (bounds E depth o).2
  simp only [List.length_append,power_length] at l
  constructor
  · simp only [trials,List.length_map,List.length_range]
    have := Nat.le_mul_of_pos_right n pos
    omega
  · intro t m
    obtain ⟨k,hk,rfl⟩ := List.mem_map.mp m
    have q := Nat.mul_le_mul_right r.length (List.mem_range.mp hk)
    rw [Nat.succ_mul] at q
    simp only [List.length_append,power_length,List.length_cons,List.length_nil]
    omega

theorem uniform (u v : List Q) :
    Apart E u v ↔
      ∃ ts, Separates E u v ts ∧ ∀ d, Depth E d → Within u v d ts := by
  constructor
  · intro h
    by_cases a : List.IsPrefix u v
    · obtain ⟨r,rfl⟩ := a
      exact nested_tests E ok h
    by_cases b : List.IsPrefix v u
    · obtain ⟨r,rfl⟩ := b
      obtain ⟨ts,s,b⟩ := nested_tests E ok (apart_reverse E h)
      refine ⟨ts,swap E s,fun d f => ⟨(b d f).1,fun t m => ?_⟩⟩
      exact ((b d f).2 t m).symm
    obtain ⟨t,s,b⟩ := single_test E ok a b h
    exact ⟨[t],s,b⟩
  · rintro ⟨ts,test,_⟩ ⟨S,M,s,r,same⟩
    obtain ⟨t,_,no⟩ := test S M s r
    exact no (same t)

end ChangeQuestion.Overlap
#print axioms ChangeQuestion.Overlap.apart_reverse
#print axioms ChangeQuestion.Overlap.swap
#print axioms ChangeQuestion.Overlap.signal
#print axioms ChangeQuestion.Overlap.chain
#print axioms ChangeQuestion.Overlap.bounds
#print axioms ChangeQuestion.Overlap.single_test
#print axioms ChangeQuestion.Overlap.nested_tests
#print axioms ChangeQuestion.Overlap.uniform
