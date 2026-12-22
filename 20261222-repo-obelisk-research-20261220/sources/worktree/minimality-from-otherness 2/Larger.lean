import Three

/-! Beyond three names the first layer cannot close. One additional
physical state suffices. Realizing only three observable futures costs
at least two additional physical states. All sizes use injections. -/
namespace ChangeQuestion.Larger
open Return Record Layer
set_option autoImplicit false

variable {Q S : Type} {M : Machine Q S} {s : S}
variable {a b c d i j k r : Q}

def Fits {T : Type} (M : Machine Q S) (s : S) (f : T → S) : Prop :=
  Function.Injective f ∧ ∀ t, ∃ w, go M s w = f t

def AtMost (M : Machine Q S) (s : S) : Prop :=
  ∃ x y z : S, ∀ w, Same M (go M s w) x ∨ Same M (go M s w) y ∨ Same M (go M s w) z

structure Four (a b c d : Q) : Prop where
  ab : a ≠ b
  ac : a ≠ c
  ad : a ≠ d
  bc : b ≠ c
  bd : b ≠ d
  cd : c ≠ d

variable (data : Data M s) (f : Four a b c d)
include data f

theorem first_layer : Fits M s (start M s) := by
  refine ⟨lower data f.ab f.bc f.ac,?_⟩
  rintro (_|i)
  · exact ⟨[],rfl⟩
  · exact ⟨[i],rfl⟩

omit data f in
theorem extend {T : Type} {g : T → S} (fits : Fits M s g)
    (w : List Q) (fresh : ∀ t, go M s w ≠ g t) :
    Fits M s (fun z : Option T => z.elim (go M s w) g) := by
  constructor
  · rintro (_|u) (_|v) e
    · rfl
    · exact (fresh v e).elim
    · exact (fresh u e.symm).elim
    · exact congrArg some (fits.1 e)
  · rintro (_|u)
    · exact ⟨w,rfl⟩
    · exact fits.2 u

theorem two_extra : ∃ g : Option (Option Q) → S, Fits M s g :=
  ⟨_,extend (first_layer data f) [a,b] (fourth data f.ab f.bc f.ac f.ad f.bd f.cd)⟩

omit data f
abbrev Carrier (Q : Type) := Option (Option Q)

def machine (Q : Type) [DecidableEq Q] : Machine Q (Carrier Q) where
  answer i p := match p with
    | some (some j) => decide (i ≠ j)
    | _ => false
  step i p := match p with
    | none => some (some i)
    | some _ => some none

theorem realizes (Q : Type) [DecidableEq Q] : Data (machine Q) none := by
  constructor
  · intro i
    simp [diff,machine]
  · intro i j k ij jk ik
    simp [diff,machine,one,two,Ne.symm ij]

theorem reached [DecidableEq Q] (i : Q) : Fits (machine Q) none (fun p => p) := by
  refine ⟨fun _ _ e => e,?_⟩
  rintro (_|(_|j))
  · exact ⟨[],rfl⟩
  · exact ⟨[i,i],rfl⟩
  · exact ⟨[j],rfl⟩

theorem test {p t : S} (same : Same M p t) (i j : Q) :
    diff M p i j = diff M t i j := same [i,j] [] i j [] rfl

theorem different {p t : S} {u v : Q} (e : diff M p u v = true)
    (g : diff M t u v = false) : ¬ Same M p t := by
  intro same
  have l := test same u v
  rw [e,g] at l
  contradiction

theorem disjoint {u v t : S} (no : ¬ Same M u v) (x : Same M u t) (y : Same M v t) : False :=
  no (same_trans M x (same_symm M y))

/-- If three reachable states agree on a particular test and a fourth
disagrees, at most two of the first three can have different futures
under a three-future budget. -/
theorem pigeon (h : AtMost M s) {u v w t : List Q}
    (uv : ¬ Same M (go M s u) (go M s v)) (uw : ¬ Same M (go M s u) (go M s w))
    (ut : ¬ Same M (go M s u) (go M s t)) (vt : ¬ Same M (go M s v) (go M s t))
    (wt : ¬ Same M (go M s w) (go M s t)) : Same M (go M s v) (go M s w) := by
  obtain ⟨_,_,_,rep⟩ := h
  rcases rep u with x|x|x <;> rcases rep v with y|y|y <;> rcases rep t with z|z|z
    <;> first | exact (disjoint uv x y).elim | exact (disjoint ut x z).elim |
      exact (disjoint vt y z).elim | skip
  all_goals
    rcases rep w with p|p|p <;> first
      | exact (disjoint uw x p).elim
      | exact (disjoint wt p z).elim
      | exact same_trans M y (same_symm M p)

include f
theorem outside (i j : Q) :
    ∃ k r, i ≠ k ∧ i ≠ r ∧ j ≠ k ∧ j ≠ r ∧ k ≠ r := by
  obtain ⟨ab,ac,ad,bc,bd,cd⟩ := f
  by_cases t : i ≠ a ∧ j ≠ a
  · by_cases z : i ≠ b ∧ j ≠ b
    · exact ⟨a,b,t.1,z.1,t.2,z.2,ab⟩
    by_cases u : i ≠ c ∧ j ≠ c
    · exact ⟨a,c,t.1,u.1,t.2,u.2,ac⟩
    exact ⟨a,d,by grind⟩
  by_cases z : i ≠ b ∧ j ≠ b
  · by_cases u : i ≠ c ∧ j ≠ c
    · exact ⟨b,c,z.1,u.1,z.2,u.2,bc⟩
    exact ⟨b,d,by grind⟩
  exact ⟨c,d,by grind⟩

include data
theorem first (j : Q) : ¬ Same M s (one M s j) := by
  obtain ⟨i,k,ji,jk,_,_,ik⟩ := outside f j j
  intro e
  exact different (data.cycle i k j ik jk.symm ji.symm).2.1
    (data.cycle j i k ji ik jk).2.2 (stable M e [i])

theorem uniform (h : AtMost M s) (j r : Q) : Same M (one M s j) (one M s r) := by
  obtain ⟨i,k,ji,jk,ri,rk,ik⟩ := outside f j r
  have no := (data.cycle i j k ji.symm jk ik).2.2
  exact pigeon (u := []) (v := [j]) (w := [r]) (t := [i,j]) h (first data f j) (first data f r)
    (different (data.cycle k i j ik.symm ji.symm jk.symm).1 no)
    (different (data.cycle j k i jk ik.symm ji).2.1 no)
    (different (data.cycle r k i rk ik.symm ri).2.1 no)

theorem novel (h : AtMost M s) (i j : Q) : Fresh M s (two M s i j) := by
  obtain ⟨t,k,jt,jk,_,_,tk⟩ := outside f j j
  have no := (data.cycle t j k jt.symm jk tk).2.2
  have e : Same M (two M s t j) (two M s i j) := stable M (uniform data f h t i) [j]
  rintro (_|r) a
  · change two M s i j = s at a
    rw [a] at e
    exact different (data.cycle k t j tk.symm jt.symm jk.symm).1 no (same_symm M e)
  · change two M s i j = one M s r at a
    rw [a] at e
    exact different (data.cycle j k t jk tk.symm jt).2.1 no
      (same_trans M (uniform data f h j r) (same_symm M e))

theorem distinguish : ∃ i, M.answer i (one M s a) ≠ M.answer i (one M s b) := by
  by_cases eq : M.answer a s = M.answer b s
  · refine ⟨a,?_⟩
    rw [self_answer data,Layer.different data f.ab f.bc f.ac b a f.ab.symm,eq]
    cases M.answer b s <;> decide
  · refine ⟨c,?_⟩
    rw [Layer.different data f.ab f.bc f.ac a c f.ac,
      Layer.different data f.ab f.bc f.ac b c f.bc]
    revert eq
    cases M.answer a s <;> cases M.answer b s <;> decide

theorem three_extra (h : AtMost M s) : ∃ g : Option (Option (Option Q)) → S, Fits M s g := by
  obtain ⟨i,ne⟩ := distinguish data f
  have fresh := novel data f h a i
  have fit := extend (first_layer data f) [a,i] fresh
  have split : two M s a i ≠ two M s b i := by
    intro e
    have other := test (uniform data f h a b) i i
    unfold diff at other
    unfold two at e
    rw [e] at other
    exact ne (Bool.xor_left_inj.mp other)
  refine ⟨_,extend fit [b,i] ?_⟩
  rintro (_|p)
  · exact Ne.symm split
  · exact novel data f h b i p


theorem lower (a : i ≠ j) :
    ¬ Same M s (one M s j) ∧ ¬ Same M s (two M s i j) ∧
      ¬ Same M (one M s j) (two M s i j) := by
  obtain ⟨k,_,ik,_,jk,_,_⟩ := outside f i j
  have no := (data.cycle i j k a jk ik).2.2
  exact ⟨first data f j,different (data.cycle k i j ik.symm a jk.symm).1 no,
    different (data.cycle j k i jk ik.symm a.symm).2.1 no⟩

omit data in
theorem another (i j r : Q) : ∃ k, i ≠ k ∧ j ≠ k ∧ r ≠ k := by
  obtain ⟨ab,ac,ad,bc,bd,cd⟩ := f
  by_cases x : i ≠ a ∧ j ≠ a ∧ r ≠ a
  · exact ⟨a,x⟩
  by_cases y : i ≠ b ∧ j ≠ b ∧ r ≠ b
  · exact ⟨b,y⟩
  by_cases z : i ≠ c ∧ j ≠ c ∧ r ≠ c
  · exact ⟨c,z⟩
  exact ⟨d,by grind⟩

theorem off (ij : i ≠ j) (ir : i ≠ r) :
    ¬ Same M (one M s r) (two M s i j) := by
  obtain ⟨k,ik,jk,rk⟩ := another f i j r
  exact different (data.cycle r k i rk ik.symm ir.symm).2.1 (data.cycle i j k ij jk ik).2.2

theorem collision_fresh (ir : i ≠ r) (e : Same M (one M s i) (one M s r)) (j : Q) :
    Fresh M s (two M s i j) := by
  have step {x y : Q} (xy : x ≠ y) (xj : x ≠ j) (same : Same M (one M s x) (one M s y)) :
      ∀ a, ¬ Same M (start M s a) (two M s x j) := by
    rintro (_|t)
    · exact (lower data f xj).2.1
    by_cases xt : x = t
    · subst t
      exact fun h => off data f xj xy (same_trans M (same_symm M same) h)
    exact off data f xj xt
  intro a eq
  by_cases ij : i = j
  · subst j
    exact step ir.symm ir.symm (same_symm M e) a (eq ▸ (show Same M (two M s i i) (two M s r i)
      from stable M e [i]))
  · exact step ir ij e a (by rw [eq]; exact same_refl _ _)

theorem collision_cost (ir : i ≠ r) (e : Same M (one M s i) (one M s r)) :
    ∃ g : Option (Option (Option Q)) → S, Fits M s g := by
  obtain ⟨k,_,ik,_,rk,_,_⟩ := outside f i r
  obtain ⟨l,il,kl,rl⟩ := another f i k r
  have g : Four i r k l := ⟨ir,ik,il,rk,rl,kl⟩
  obtain ⟨j,ne⟩ := distinguish data g
  have fit := extend (first_layer data g) [i,j] (collision_fresh data g ir e j)
  have split : two M s i j ≠ two M s r j := by
    intro eq
    have other := test e j j
    unfold diff at other
    unfold two at eq
    rw [eq] at other
    exact ne (Bool.xor_left_inj.mp other)
  refine ⟨_,extend fit [r,j] ?_⟩
  rintro (_|p)
  · exact Ne.symm split
  · exact collision_fresh data g ir.symm (same_symm M e) j p

theorem minimum_distinct (cover : ∀ w, go M s w = two M s a b ∨ ∃ t, go M s w = start M s t)
    (ir : i ≠ r) : ¬ Same M (one M s i) (one M s r) := by
  intro e
  obtain ⟨k,l,ik,il,rk,rl,kl⟩ := outside f i r
  have g : Four i r k l := ⟨ir,ik,il,rk,rl,kl⟩
  obtain ⟨j,ne⟩ := distinguish data g
  have pair (u v : Q) (uv : u ≠ v) (t : Same M (one M s u) (one M s v)) :
      two M s u j = two M s a b := by
    rcases cover [u,j] with h|⟨p,h⟩
    · exact h
    · exact (collision_fresh data f uv t j p h).elim
  have p := test e j j
  unfold diff at p
  have q := (pair _ _ ir e).trans (pair _ _ ir.symm (same_symm M e)).symm
  unfold two at q
  rw [q] at p
  exact ne (Bool.xor_left_inj.mp p)

theorem minimum_loss (cover : ∀ w, go M s w = two M s a b ∨ ∃ t, go M s w = start M s t) :
    (∀ i j, i ≠ j → two M s i j = two M s a b) ∧
    (∀ i, ¬ Same M (one M s i) (two M s a b)) ∧
    ¬ Same M (one M s a) (one M s b) ∧ two M s a c = two M s b c := by
  have all (i j : Q) (ij : i ≠ j) : two M s i j = two M s a b := by
    rcases cover [i,j] with e|⟨t,e⟩
    · exact e
    obtain ⟨k,r,ik,ir,jk,jr,kr⟩ := outside f i j
    exact (fourth data ij jk ik ir jr kr t e).elim
  refine ⟨all,?_,minimum_distinct data f cover f.ab,(all a c f.ac).trans (all b c f.bc).symm⟩
  intro i
  obtain ⟨j,_,ij,_,_,_,_⟩ := outside f i i
  rw [← all j i ij.symm]
  exact (lower data f ij.symm).2.2

end ChangeQuestion.Larger
#print axioms ChangeQuestion.Larger.first_layer
#print axioms ChangeQuestion.Larger.extend
#print axioms ChangeQuestion.Larger.two_extra
#print axioms ChangeQuestion.Larger.realizes
#print axioms ChangeQuestion.Larger.reached
#print axioms ChangeQuestion.Larger.test
#print axioms ChangeQuestion.Larger.different
#print axioms ChangeQuestion.Larger.disjoint
#print axioms ChangeQuestion.Larger.pigeon
#print axioms ChangeQuestion.Larger.outside
#print axioms ChangeQuestion.Larger.first
#print axioms ChangeQuestion.Larger.uniform
#print axioms ChangeQuestion.Larger.novel
#print axioms ChangeQuestion.Larger.distinguish
#print axioms ChangeQuestion.Larger.three_extra
#print axioms ChangeQuestion.Larger.lower
#print axioms ChangeQuestion.Larger.another
#print axioms ChangeQuestion.Larger.off
#print axioms ChangeQuestion.Larger.collision_fresh
#print axioms ChangeQuestion.Larger.collision_cost
#print axioms ChangeQuestion.Larger.minimum_distinct
#print axioms ChangeQuestion.Larger.minimum_loss
