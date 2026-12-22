import Residue

/-! The Escaping Pair Theorem. Every bounded set of starting levels can
be erased by a common suffix. Every fixed suffix still leaves infinitely
many pairwise distinct observable futures. Two repeatable, nonconstant
questions suffice and the machine is strongly connected. -/
namespace ChangeQuestion.Escape
open Return Record Cut Persistence
set_option autoImplicit false

inductive Ask | X | Z deriving DecidableEq
open Ask

def down : Nat → Nat
  | 0 => 0
  | 1 => 1
  | 2 => 1
  | 3 => 0
  | n + 4 => n + 3

def machine : Machine Ask Nat where
  answer q n := match q with
    | X => decide (n % 2 = 1)
    | Z => decide (n = 1 ∨ n = 2)
  step q n := match q with
    | X => n + 2
    | Z => down n

theorem active (i : Ask) :
    machine.answer i 0 = false ∧ machine.answer i 1 = true := by cases i <;> decide

theorem repeatable (i : Ask) (n : Nat) :
    machine.answer i (machine.step i n) = machine.answer i n := by
  cases i with
  | X => simp [machine]
  | Z =>
    match n with
    | 0 | 1 | 2 | 3 => rfl
    | n+4 => simp [machine,down]

theorem descent (n k : Nat) (large : 3 ≤ n) :
    go machine (n+k) (List.replicate k Z) = n := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have d : machine.step Z (n+(k+1)) = n+k := by
      obtain ⟨p,h⟩ := Nat.exists_eq_add_of_le (show 3 ≤ n+k by omega)
      rw [← Nat.add_assoc,h,Nat.add_comm 3 p]; rfl
    rw [List.replicate_succ,go,d,ih]

theorem absorbs (k : Nat) : go machine 0 (List.replicate k Z) = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => rw [List.replicate_succ,go]; exact ih

private theorem copy (a b : Nat) :
    List.replicate (a+b) Z = List.replicate a Z ++ List.replicate b Z := by
  induction a with
  | zero => simp
  | succ a ih => rw [Nat.succ_add,List.replicate_succ,List.replicate_succ,ih,List.cons_append]

def reset (bound : Nat) : List Ask := [X,X] ++ List.replicate (bound+2) Z

theorem bounded (n bound : Nat) (small : n ≤ bound) : go machine n (reset bound) = 0 := by
  have home : go machine n (reset n) = 0 := by
    change go machine (n+4) (List.replicate (n+2) Z) = 0
    rw [show n+4 = 3+(n+1) by omega,copy (n+1) 1,Return.append,descent 3 _ (by decide)]
    rfl
  have ext : reset bound = reset n ++ List.replicate (bound-n) Z := by
    rw [reset,reset,List.append_assoc,← copy,show n+2+(bound-n)=bound+2 by omega]
  rw [ext,Return.append,home,absorbs]

theorem rises (n k : Nat) : go machine n (List.replicate k X) = n + 2*k := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih => rw [List.replicate_succ,go,ih]; simp only [machine]; omega

theorem reach (m n : Nat) : ∃ w, go machine m w = n := by
  have base : ∃ u, go machine m u = n%2 := by
    by_cases e : n%2=0
    · exact ⟨reset m,by rw [bounded m m (by omega),e]⟩
    refine ⟨reset m ++ [X,Z],?_⟩
    rw [Return.append,bounded m m (by omega),show n%2=1 by omega]
    rfl
  obtain ⟨u,h⟩ := base
  exact ⟨u ++ List.replicate (n/2) X,by rw [Return.append,h,rises]; omega⟩

theorem returns (n : Nat) : Returns machine n := by
  intro w
  obtain ⟨u,h⟩ := reach (go machine n w) n
  exact ⟨u,by rw [Return.append,h]⟩

def probe (n : Nat) := diff machine n X Z

theorem probe_high (n : Nat) (high : 3 ≤ n) :
    probe n = decide (n%2=1) := by
  have a : n+2 ≠ 1 := by omega
  have b : n ≠ 0 := by omega
  simp [probe,diff,machine,a,b]

theorem edge (t : Nat) (high : 4 ≤ t) : probe t ≠ probe (down t) := by
  have d : down t = t-1 := by
    obtain ⟨p,rfl⟩ := Nat.exists_eq_add_of_le high
    rw [Nat.add_comm 4 p]; rfl
  rw [d,probe_high t (by omega),probe_high (t-1) (by omega)]
  simp; omega

theorem three (t : Nat) (high : 4 ≤ t) : ¬ Same machine 3 t := by
  intro e
  have a : probe 3 = probe t := e [X,Z] [] X Z [] rfl
  have b : probe 0 = probe (down t) := e [Z,X,Z] [Z] X Z [] rfl
  exact edge t high (a.symm.trans (show probe 3 = probe 0 by rfl) |>.trans b)

def prepare (n : Nat) := [X,X] ++ List.replicate (n+1) Z

theorem prepare_high (m n : Nat) (le : n ≤ m) :
    go machine m (prepare n) = 3+(m-n) := by
  change go machine (m+4) (List.replicate (n+1) Z) = _
  rw [show m+4=3+(m-n)+(n+1) by omega,descent _ _ (by omega)]

theorem distinct (m n : Nat) (lt : m < n) : ¬ Same machine m n := by
  intro h
  have test := Record.stable machine h (prepare m)
  rw [prepare_high m m (by omega),prepare_high n m (by omega),Nat.sub_self,Nat.add_zero] at test
  exact three _ (by omega) test

theorem exact (m n : Nat) : Same machine m n ↔ m=n := by
  constructor
  · intro h
    by_cases l : m<n
    · exact (distinct _ _ l h).elim
    by_cases r : n<m
    · exact (distinct _ _ r (same_symm machine h)).elim
    omega
  rintro rfl
  exact same_refl _ _

/-- High above the boundary, every occurrence of X adds two and
every Z loses just one. Consequently all initial differences survive. -/
def ups : List Ask → Nat
  | [] => 0
  | X::w => ups w + 1
  | Z::w => ups w

theorem tail (w : List Ask) (n : Nat) :
    go machine (w.length + 3 + n) w = 3 + 3*ups w + n := by
  induction w generalizing n with
  | nil => simp [go,ups]
  | cons q w ih =>
    cases q with
    | X =>
      rw [go,List.length_cons]
      have eq : machine.step X (w.length+1+3+n) = w.length+3+(n+3) := by
        simp only [machine]; omega
      rw [eq,ih,ups]; omega
    | Z =>
      rw [go,List.length_cons]
      have eq : machine.step Z (w.length+1+3+n) = w.length+3+n := by
        rw [show w.length+1+3+n = (w.length+n)+4 by omega]
        change (w.length+n)+3 = _
        omega
      rw [eq,ih,ups]

noncomputable def before (s : Nat) (w : List Ask) (n : Nat) :=
  Classical.choose (reach s (w.length + 3 + n))

theorem after (s : Nat) (w : List Ask) (n : Nat) :
    go machine s (before s w n ++ w) = 3 + 3*ups w + n := by
  rw [Return.append,before,Classical.choose_spec (reach s (w.length + 3 + n)),tail]

theorem infinite (s : Nat) (w : List Ask) (m n : Nat) :
    Same machine (go machine s (before s w m ++ w)) (go machine s (before s w n ++ w)) ↔ m=n := by
  rw [after,after,Escape.exact]; omega

theorem separate (s k : Nat) (w : List Ask) :
    ∃ us, k ≤ us.length ∧ Residue.DistinctAfter machine s w us := by
  refine ⟨(List.range k).map (before s w),by simp,?_⟩
  exact List.Pairwise.map _ (fun i j ne => fun e => ne ((infinite s w i j).mp e))
    List.nodup_range

theorem merge (s : Nat) (u v : List Ask) :
    ∃ w, go machine s (u ++ w) = 0 ∧ go machine s (v ++ w) = 0 := by
  let m := go machine s u
  let n := go machine s v
  exact ⟨reset (max m n),by rw [Return.append,bounded _ _ (Nat.le_max_left m n)],
    by rw [Return.append,bounded _ _ (Nat.le_max_right m n)]⟩

theorem vanishes (s : Nat) (u v : List Ask) : apart machine s u v = false := by
  cases h : apart machine s u v with
  | false => rfl
  | true =>
    obtain ⟨w,p,q⟩ := merge s u v
    exact ((apart_iff _ _).mp h w ((Escape.exact _ _).mpr (p.trans q.symm))).elim

theorem no_law (s : Nat) (D : Test Ask) (law : Law machine s D) (u v : List Ask) :
    D u v = false := by
  cases e : D u v with
  | false => rfl
  | true => exact Bool.noConfusion ((vanishes s u v).symm.trans (Persistence.bound D law u v e))

theorem gap (s : Nat) :
    (∀ w, ∃ u v, ¬ Same machine (go machine s (u ++ w)) (go machine s (v ++ w))) ∧
    ¬ ∃ u v, ∀ w, ¬ Same machine (go machine s (u ++ w)) (go machine s (v ++ w)) := by
  refine ⟨fun w => ⟨before s w 0,before s w 1,fun e => Nat.zero_ne_one
    ((infinite s w 0 1).mp e)⟩,?_⟩
  rintro ⟨u,v,h⟩
  exact Bool.noConfusion ((vanishes s u v).symm.trans ((apart_iff _ _).mpr h))

theorem no_finite_image (s : Nat) : ¬ Residue.FiniteImage machine s :=
  fun f => (gap s).2 ((Residue.exchange f).mp (gap s).1)

theorem only_singletons (s : Nat) (us : List (List Ask))
    (h : Residue.Permanent machine s us) : us.length ≤ 1 := by
  match us with
  | [] | [_] => simp
  | u::v::_ =>
    have x : apart machine s u v = true := (List.pairwise_cons.mp h).1 v List.mem_cons_self
    exact Bool.noConfusion ((vanishes s u v).symm.trans x)

/-- A strictly smaller repeatable menu cannot witness the obstruction. -/
theorem minimum {Q S : Type} (M : Machine Q S)
    (again : ∀ i n, M.answer i (M.step i n) = M.answer i n)
    {p q : S} (e : ¬ Same M p q) : ∃ i j : Q, i ≠ j := by
  apply Classical.byContradiction
  intro single
  apply e
  intro _ u i j _ _
  have eq : i = j := Classical.byContradiction fun h => single ⟨i,j,h⟩
  subst j
  simp [diff,again]

theorem erase_list (xs : List Nat) : ∃ w, ∀ n ∈ xs, go machine n w = 0 := by
  have cap (ys : List Nat) : ∀ n ∈ ys, n ≤ ys.sum := by
    induction ys with
    | nil => simp
    | cons x ys ih =>
      intro n mem
      rw [List.sum_cons]
      rcases List.mem_cons.mp mem with rfl | h
      · omega
      · have le := ih n h; omega
  exact ⟨reset xs.sum,fun n mem => bounded n _ (cap xs n mem)⟩

end ChangeQuestion.Escape
#print axioms ChangeQuestion.Escape.active
#print axioms ChangeQuestion.Escape.repeatable
#print axioms ChangeQuestion.Escape.descent
#print axioms ChangeQuestion.Escape.absorbs
#print axioms ChangeQuestion.Escape.bounded
#print axioms ChangeQuestion.Escape.rises
#print axioms ChangeQuestion.Escape.reach
#print axioms ChangeQuestion.Escape.returns
#print axioms ChangeQuestion.Escape.probe_high
#print axioms ChangeQuestion.Escape.edge
#print axioms ChangeQuestion.Escape.three
#print axioms ChangeQuestion.Escape.prepare_high
#print axioms ChangeQuestion.Escape.distinct
#print axioms ChangeQuestion.Escape.exact
#print axioms ChangeQuestion.Escape.tail
#print axioms ChangeQuestion.Escape.after
#print axioms ChangeQuestion.Escape.infinite
#print axioms ChangeQuestion.Escape.separate
#print axioms ChangeQuestion.Escape.merge
#print axioms ChangeQuestion.Escape.vanishes
#print axioms ChangeQuestion.Escape.no_law
#print axioms ChangeQuestion.Escape.gap
#print axioms ChangeQuestion.Escape.no_finite_image
#print axioms ChangeQuestion.Escape.only_singletons
#print axioms ChangeQuestion.Escape.minimum
#print axioms ChangeQuestion.Escape.erase_list
