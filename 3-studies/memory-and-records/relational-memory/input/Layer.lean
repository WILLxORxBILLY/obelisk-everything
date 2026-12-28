import Relative

/-! Arbitrary raw memory, arbitrary question type, no equivariance.
Observe ii and ijki from the initial state for all distinct i,j,k.
The first layer is forced. Each off-diagonal second step must either
discover a new state or reach the only remaining name. -/
namespace ChangeQuestion.Layer
open Return Record Charge Relative
set_option autoImplicit false
variable {Q S : Type} (M : Machine Q S) (s : S)

def one (i : Q) := M.step i s
def two (i j : Q) := M.step j (one M s i)
def start : Option Q → S
  | none => s
  | some i => one M s i

structure Data : Prop where
  twice : ∀ i, diff M s i i = false
  cycle : ∀ i j k, i ≠ j → j ≠ k → i ≠ k →
    diff M s i j = true ∧ diff M (one M s i) j k = true ∧ diff M (two M s i j) k i = false

def Fresh (p : S) := ∀ a, p ≠ start M s a
def Filled := ∀ i j, ∃ a, two M s i j = start M s a

variable {M s} {x y z : Q} (data : Data M s)
variable (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z)

include data
theorem trace {i j k : Q} (a : i ≠ j) (b : j ≠ k) (c : i ≠ k) :
    M.answer j (one M s i) = !(M.answer i s) ∧
    M.answer k (two M s i j) = M.answer i s ∧
    M.answer i (M.step k (two M s i j)) = M.answer i s := by
  obtain ⟨f,g,h⟩ := data.cycle i j k a b c
  change xor (M.answer i s) (M.answer j (one M s i)) = true at f
  change xor (M.answer j (one M s i)) (M.answer k (two M s i j)) = true at g
  unfold diff at h
  revert f g h
  cases M.answer i s <;> cases M.answer j (one M s i) <;>
    cases M.answer k (two M s i j) <;> cases M.answer i (M.step k (two M s i j)) <;> decide

theorem no_origin {i j k : Q} (a : i ≠ j) (b : j ≠ k) (c : i ≠ k) : two M s i j ≠ s := by
  intro eq
  obtain ⟨_,v,w⟩ := trace data a b c
  rw [eq] at v w
  have f := (trace data c.symm a b.symm).1
  change M.answer i (M.step k s) = _ at f
  rw [w,v] at f
  revert f
  cases M.answer i s <;> decide

theorem only_third {i j k r : Q} (a : i ≠ j) (b : j ≠ k) (c : i ≠ k)
    (e : two M s i j = one M s r) : r = k := by
  by_cases eq : r = k
  · exact eq
  obtain ⟨_,v,w⟩ := trace data a b c
  rw [e] at v w
  by_cases ri : r = i
  · subst r
    rw [(trace data c b.symm a).1] at v
    exfalso; revert v
    cases M.answer i s <;> decide
  have diff1 := (trace data eq c.symm ri).1
  have diff2 := (trace data eq c.symm ri).2.1
  change M.answer i (M.step k (one M s r)) = _ at diff2
  rw [diff1,← w,diff2] at v
  exfalso; revert v
  cases M.answer r s <;> decide

theorem alternative {i j k : Q} (a : i ≠ j) (b : j ≠ k) (c : i ≠ k) :
    Fresh M s (two M s i j) ∨ two M s i j = one M s k := by
  by_cases e : two M s i j = one M s k
  · exact .inr e
  left
  rintro (_|r) h
  · exact no_origin data a b c h
  · change two M s i j = one M s r at h
    exact e ((only_third data a b c h) ▸ h)

theorem fourth {i j k r : Q} (a : i ≠ j) (b : j ≠ k) (c : i ≠ k)
    (d : i ≠ r) (f : j ≠ r) (g : k ≠ r) : Fresh M s (two M s i j) := by
  rcases alternative data a b c with n|e
  · exact n
  · exact (g (only_third data a f d e)).elim

theorem self_answer (i : Q) : M.answer i (one M s i) = M.answer i s := by
  have h : xor (M.answer i s) (M.answer i (one M s i)) = false := data.twice i
  revert h
  cases M.answer i s <;> cases M.answer i (one M s i) <;> decide

omit data in
theorem outside (ab : x ≠ y) (bc : y ≠ z) (ac : x ≠ z) (i j : Q) :
    ∃ k, i ≠ k ∧ j ≠ k := by
  by_cases h : i ≠ x ∧ j ≠ x
  · exact ⟨x,h⟩
  by_cases g : i ≠ y ∧ j ≠ y
  · exact ⟨y,g⟩
  exact ⟨z,by grind⟩

include xy yz xz
theorem different (i j : Q) (ne : i ≠ j) : M.answer j (one M s i) = !(M.answer i s) := by
  obtain ⟨_,a,b⟩ := outside xy yz xz i j
  exact (trace data ne b a).1

theorem leaves (i : Q) : one M s i ≠ s := by
  obtain ⟨j,a,_⟩ := outside xy yz xz i i
  obtain ⟨k,c,b⟩ := outside xy yz xz i j
  intro e
  have f := (trace data a b c).1
  have h := (trace data b c.symm a.symm).2.1
  have l := (trace data a b c).2.2
  have eq : two M s i j = one M s j := by rw [two,e]; rfl
  rw [e] at f
  rw [eq] at l
  change M.answer i (M.step k (one M s j)) = _ at h
  rw [l,f] at h
  revert h
  cases M.answer i s <;> decide

theorem separated {i j : Q} (eq : one M s i = one M s j) : i = j := by
  obtain ⟨k,a,b⟩ := outside xy yz xz i j
  by_cases ne : i = j
  · exact ne
  have e := (trace data ne b a).1
  have f := (trace data a b.symm ne).1
  rw [eq,self_answer data] at e
  rw [eq,different data xy yz xz j k b,e] at f
  exfalso; revert f
  cases M.answer i s <;> decide

theorem lower : Function.Injective (start M s) := by
  rintro (_|i) (_|j) e
  · rfl
  · exact (leaves data xy yz xz j e.symm).elim
  · exact (leaves data xy yz xz i e).elim
  · exact congrArg some (separated data xy yz xz e)

variable (full : Filled M s)
include full

omit xy yz xz in
theorem cross {i j k : Q} (a : i ≠ j) (b : j ≠ k) (c : i ≠ k) :
    two M s i j = one M s k := by
  obtain ⟨o,e⟩ := full i j
  exact (alternative data a b c).elim (fun n => (n o e).elim) id

theorem cover (i : Q) : i=x ∨ i=y ∨ i=z := by
  by_cases a : i=x
  · exact .inl a
  by_cases b : i=y
  · exact .inr (.inl b)
  exact .inr (.inr (only_third data xy yz xz (cross data full xy (Ne.symm b) (Ne.symm a))))

theorem initial (i j : Q) : M.answer i s = M.answer j s := by
  by_cases e : i = j
  · rw [e]
  obtain ⟨r,a,b⟩ := outside xy yz xz i j
  have h := (trace data a b.symm e).2.1
  rw [cross data full a b.symm e,self_answer data] at h
  exact h.symm

theorem exit (k : Q) : two M s k k = s := by
  obtain ⟨o,e⟩ := full k k
  cases o with
  | none => exact e
  | some r =>
    obtain ⟨i,a,b⟩ := outside xy yz xz k r
    obtain ⟨j,c,d⟩ := outside xy yz xz i k
    have f := (trace data c d.symm a.symm).2.2
    rw [cross data full c d.symm a.symm] at f
    change M.answer i (two M s k k) = M.answer i s at f
    change two M s k k = one M s r at e
    rw [e,different data xy yz xz r i b,initial data xy yz xz full r i] at f
    exfalso; revert f
    cases M.answer i s <;> decide

omit data xy yz xz full in
noncomputable def lift (M : Machine Q S) (s : S) (full : Filled M s) :
    Machine Q (Option Q) where
  step i p := match p with
    | none => some i
    | some j => Classical.choose (full j i)
  answer i p := M.answer i (start M s p)

omit data xy yz xz in
theorem step (p : Option Q) (i : Q) :
    M.step i (start M s p) = start M s ((lift M s full).step i p) := by
  cases p with
  | none => rfl
  | some j => exact Classical.choose_spec (full j i)

omit data xy yz xz in
theorem path (p : Option Q) (u : List Q) :
    go M (start M s p) u = start M s (go (lift M s full) p u) := by
  induction u generalizing p with
  | nil => rfl
  | cons i w ih => rw [go,step full,ih,go]

omit data xy yz xz in
theorem read (p : Option Q) (i j : Q) :
    diff M (start M s p) i j = diff (lift M s full) p i j := by
  rw [diff,step full]
  rfl

theorem formula : Formula (normalize (lift M s full) (M.answer x s)) := by
  have zero (i : Q) : xor (M.answer x s) (M.answer i s) = false := by
    rw [initial data xy yz xz full x i,Bool.xor_self]
  refine ⟨zero,?_,fun _ => rfl,?_,?_⟩
  · intro i j
    change xor (M.answer x s) (M.answer i (one M s j)) = true ↔ i ≠ j
    by_cases eq : i=j
    · subst j; rw [self_answer data,zero]; simp
    rw [different data xy yz xz j i (Ne.symm eq),initial data xy yz xz full x j]
    simp [eq]
  · intro i
    apply lower data xy yz xz
    change start M s ((lift M s full).step i (some i)) = s
    rw [← step full]
    exact exit data xy yz xz full i
  · intro i j k a b c
    apply lower data xy yz xz
    change start M s ((lift M s full).step i (some j)) = one M s k
    rw [← step full]
    exact cross data full a.symm c b

omit data xy yz xz full in
def coord (M : Machine Q S) (x y z : Q) (p : S) := (diff M p x y,diff M p y z)

omit data xy yz xz in
theorem coordinate (x y z : Q) (p : Option Q) :
    coord M x y z (start M s p) = profile (normalize (lift M s full) (M.answer x s)) x y z p := by
  rw [coord,read full,read full,normalized]
  rfl

/-- The measured two-bit comparison separates reachable states and is
exactly invariant under every common continuation. -/
theorem persistence :
    (∀ i, i=x ∨ i=y ∨ i=z) ∧
    (∀ u v, coord M x y z (go M s u) = coord M x y z (go M s v) ↔ go M s u = go M s v) ∧
    (∀ u v w,
      contrast (coord M x y z (go M s (u ++ w))) (coord M x y z (go M s (v ++ w))) =
      contrast (coord M x y z (go M s u)) (coord M x y z (go M s v))) ∧
    (∀ u w, go M s (u ++ w ++ w) = go M s u) := by
  have f := formula data xy yz xz full
  have c := cover data xy yz xz full
  have l (w : List Q) : go M s w = start M s (go (lift M s full) none w) := path full none w
  refine ⟨c,?_,?_,?_⟩
  · intro u v
    rw [l u,l v,coordinate full,coordinate full]
    exact ⟨fun e => congrArg _ (faithful f xy yz xz c e),fun e =>
      congrArg _ (lower data xy yz xz e)⟩
  · intro u v w
    simp only [l,coordinate full,Return.append (lift M s full)]
    simpa only [Relative.path] using
      invariant f xy yz xz c (go (lift M s full) none u) (go (lift M s full) none v) w
  · intro u w
    rw [l,l u]
    exact congrArg _ (by simpa only [Relative.path] using replay f xy yz xz c u w)

open Cut Factor Triangle

omit data xy yz xz full in
def bit (M : Machine Q S) (s : S) (i j : Q) (u v : List Q) :=
  xor (diff M (go M s u) i j) (diff M (go M s v) i j)

theorem binary_tests :
    Law M s (bit M s x y) ∧ Law M s (bit M s y z) ∧ Separates M s := by
  obtain ⟨_,sep,inv,_⟩ := persistence data xy yz xz full
  have vis (i j : Q) : Observable M s (bit M s i j) := by
    intro u v a b h g
    have e : diff M (go M s u) i j = diff M (go M s a) i j := h [i,j] [] i j [] rfl
    have f : diff M (go M s v) i j = diff M (go M s b) i j := g [i,j] [] i j [] rfl
    rw [bit,bit,e,f]
  have bin (i j : Q) : Binary (bit M s i j) :=
    (binary_iff _).mpr ⟨fun u => diff M (go M s u) i j,fun _ _ => rfl⟩
  have a : Law M s (bit M s x y) :=
    ⟨bin _ _,fun u v w => congrArg Prod.fst (inv u v w),vis _ _⟩
  have b : Law M s (bit M s y z) :=
    ⟨bin _ _,fun u v w => congrArg Prod.snd (inv u v w),vis _ _⟩
  refine ⟨a,b,?_⟩
  intro u v h
  have eq (i j : Q) (law : Law M s (bit M s i j)) :
      diff M (go M s u) i j = diff M (go M s v) i j := by
    have e := h _ law [] []
    simp [bit] at e
    exact e
  rw [(sep u v).mp (Prod.ext (eq _ _ a) (eq _ _ b))]
  exact same_refl _ _

end ChangeQuestion.Layer
#print axioms ChangeQuestion.Layer.trace
#print axioms ChangeQuestion.Layer.no_origin
#print axioms ChangeQuestion.Layer.only_third
#print axioms ChangeQuestion.Layer.alternative
#print axioms ChangeQuestion.Layer.fourth
#print axioms ChangeQuestion.Layer.self_answer
#print axioms ChangeQuestion.Layer.outside
#print axioms ChangeQuestion.Layer.different
#print axioms ChangeQuestion.Layer.leaves
#print axioms ChangeQuestion.Layer.separated
#print axioms ChangeQuestion.Layer.lower
#print axioms ChangeQuestion.Layer.cross
#print axioms ChangeQuestion.Layer.cover
#print axioms ChangeQuestion.Layer.initial
#print axioms ChangeQuestion.Layer.exit
#print axioms ChangeQuestion.Layer.step
#print axioms ChangeQuestion.Layer.path
#print axioms ChangeQuestion.Layer.read
#print axioms ChangeQuestion.Layer.formula
#print axioms ChangeQuestion.Layer.coordinate
#print axioms ChangeQuestion.Layer.persistence
#print axioms ChangeQuestion.Layer.binary_tests
