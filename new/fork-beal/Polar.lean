import Bound

namespace Passage
open Matrix ForkBeal
set_option autoImplicit false
set_option maxHeartbeats 700000
variable {X I : Type} [Fintype X]
         {add : X → X → X} {o : X}

structure XorLaw (add : X → X → X) (o : X) : Prop where
  zero : ∀ x, add o x = x
  comm : ∀ x y, add x y = add y x
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  twice : ∀ x a, add (add x a) a = x

def shift (add : X → X → X) (a : X) (u : X → K) (x : X) := u (add x a)

theorem invariant (law : XorLaw add o) (V : Submodule K (X → K))
    (closed : ∀ a u, u ∈ V → shift add a u ∈ V) (nz : ∃ u ∈ V, u ≠ 0) :
    (fun _ => (1:K)) ∈ V := by
  classical
  have step (S : Finset X) : ∃ u ∈ V, u ≠ 0 ∧ ∀ a ∈ S, shift add a u = u := by
    induction S using Finset.induction_on with
    | empty =>
      obtain ⟨u,m,h⟩ := nz
      exact ⟨u,m,h,by simp⟩
    | @insert a S _ ih =>
      obtain ⟨u,m,h,f⟩ := ih
      by_cases e : shift add a u = u
      · exact ⟨u,m,h,by simpa [e] using And.intro e f⟩
      refine ⟨_,V.add_mem (closed a u m) m,?_,?_⟩
      · intro z
        exact e (add_right_cancel (z.trans (funext fun x => (cancel (u x)).symm)))
      intro b hb
      rcases Finset.mem_insert.mp hb with rfl|hb
      · funext x
        simp only [shift,Pi.add_apply,law.twice,add_comm]
      · funext x
        change u (add (add x b) a) + u (add x b) = u (add x a) + u x
        rw [law.assoc,law.comm b a,← law.assoc]
        exact congrArg₂ (· + ·) (congrFun (f b hb) (add x a)) (congrFun (f b hb) x)
  obtain ⟨u,m,h,f⟩ := step Finset.univ
  have eq (a : X) : u a = u o := by
    have e := congrFun (f a (Finset.mem_univ _)) o
    simpa only [shift,law.zero] using e
  have one : u = fun _ => 1 := by
    rcases bit (u o) with e|e
    · exact (h (funext fun a => (eq a).trans e)).elim
    · exact funext fun a => (eq a).trans e
  rwa [one] at m

def center (o : X) : (X → K) →ₗ[K] (X → K) where
  toFun u x := u x + u o
  map_add' _ _ := funext fun _ => add_add_add_comm _ _ _ _
  map_smul' _ _ := funext fun _ => (mul_add _ _ _).symm

def cutRow (o : X) (M : Matrix X X K) : Matrix X X K :=
  Matrix.of fun x y => M x y + M o y

private theorem loss {V W : Type} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    [AddCommGroup W] [Module K W] (L : V →ₗ[K] W) (v : V) (hv : v ≠ 0) (hk : L v = 0) :
    Module.finrank K L.range + 1 ≤ Module.finrank K V := by
  have pos : 0 < Module.finrank K L.ker := by
    apply Module.finrank_pos_iff.mpr
    refine ⟨⟨⟨v,hk⟩,0,fun e => hv ?_⟩⟩
    exact congrArg (fun x : L.ker => x.val) e
  exact (Nat.add_le_add_left pos _).trans_eq L.finrank_range_add_finrank_ker

theorem dropRank (law : XorLaw add o) (M : Matrix X X K)
    (cl : ∀ a b, shift add a (M.col b) ∈ M.mulVecLin.range)
    (nz : ∃ b, M.col b ≠ 0) : (cutRow o M).rank + 1 ≤ M.rank := by
  let V := M.mulVecLin.range
  have col (a) : M.col a ∈ V := by
    unfold V; rw [range_mulVecLin]
    exact Submodule.subset_span (Set.mem_range_self a)
  obtain ⟨b,ne⟩ := nz
  have one : (fun _ => (1:K)) ∈ V := by
    refine invariant law V ?_ ⟨_,col b,ne⟩
    intro a u hu
    unfold V at hu; rw [range_mulVecLin] at hu
    induction hu using Submodule.span_induction with
    | mem u m =>
      obtain ⟨c,rfl⟩ := m
      exact cl a c
    | zero => exact V.zero_mem
    | add _ _ _ _ l r => exact V.add_mem l r
    | smul c _ _ l => exact V.smul_mem c l
  let L := (center o).domRestrict V
  have dim := loss L (⟨_,one⟩ : V)
    (fun e => one_ne_zero (α:=K) (congrArg (fun v : V => v.val o) e))
    (funext fun _ => cancel 1)
  have inc : (cutRow o M).mulVecLin.range ≤ L.range := by
    rw [range_mulVecLin]
    apply Submodule.span_le.mpr
    rintro _ ⟨z,rfl⟩
    exact ⟨⟨_, col z⟩,rfl⟩
  exact (Nat.add_le_add_right (Submodule.finrank_mono inc) 1).trans dim

theorem colMem (M : Matrix X X K) (a : X) : M.col a ∈ M.mulVecLin.range := by
  rw [range_mulVecLin]; exact Submodule.subset_span (Set.mem_range_self _)

def polar (add : X → X → X) (o : X) (f : X → K) : Matrix X X K :=
  Matrix.of fun x y => (f (add x y) + f x) + (f y + f o)

theorem twoLess (law : XorLaw add o) (f : X → K) (nz : ∃ x, f x ≠ f o) :
    (polar add o f).rank + 2 ≤ (tr add f).rank := by
  obtain ⟨x,h⟩ := nz
  let M := tr add f
  have first : (cutRow o M).rank + 1 ≤ M.rank := by
    apply dropRank law
    · intro a b
      have eq : shift add a (M.col b) = M.col (add a b) := by
        funext z; simp only [M,shift,col_apply,tr,of_apply,law.assoc]
      rw [eq]; exact colMem _ _
    · refine ⟨o,fun e => h ?_⟩
      have e' := (congrFun e x).trans (congrFun e o).symm
      simpa only [M,col_apply,tr,of_apply,law.comm x o,law.zero] using e'
  let N := (cutRow o M).transpose
  have ne : N.col x ≠ 0 := by
    intro e
    have z := congrFun e o
    simp only [N,col_apply,transpose_apply,cutRow,M,tr,of_apply,law.comm x o,
      law.zero,Pi.zero_apply] at z
    exact h (add_right_cancel (z.trans (cancel _).symm))
  have last : (cutRow o N).rank + 1 ≤ N.rank := by
    refine dropRank law N ?_ ⟨x,ne⟩
    intro a b
    have eq : shift add a (N.col b) = N.col (add b a) + N.col a := by
      funext z
      simp only [shift,N,col_apply,transpose_apply,cutRow,M,tr,of_apply,law.zero,Pi.add_apply]
      rw [law.assoc, law.comm a z]
      rw [add_add_add_comm, cancel, add_zero]
    rw [eq]; exact N.mulVecLin.range.add_mem (colMem _ _) (colMem _ _)
  have eq : cutRow o N = polar add o f := by
    ext a b
    simp only [N,cutRow,of_apply,transpose_apply,M,tr,polar,law.zero,law.comm b o,law.comm b a]
  rw [eq,show N.rank = (cutRow o M).rank from rank_transpose _] at last
  exact (Nat.succ_le_succ last).trans first

theorem polarBound [Fintype I] (law : XorLaw add o) {A : Bank X} {s : Nat}
    {O : I → Wire X} (d : (I → Bool) → K) (h : ∀ a, A a → affineAt add o a)
    (prog : Can A s O) (nz : ∃ x, decode d O x ≠ decode d O o)
    {J : Type} [Fintype J] (p : J → X) :
    ((polar add o (decode d O)).submatrix p p).rank + 2 ≤ 2 ^ (Fintype.card I + s) :=
  (Nat.add_le_add_right (rank_submatrix_le _ _ _) _).trans
    ((twoLess law _ nz).trans (translationBound d h prog))

#print axioms invariant
#print axioms dropRank
#print axioms twoLess
#print axioms polarBound
end Passage
