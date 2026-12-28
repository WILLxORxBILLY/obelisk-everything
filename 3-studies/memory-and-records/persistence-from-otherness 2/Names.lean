import Persistence

/-! The questions are exactly the names of possible states. Ordinary
inequality supplies the answer. Only the effect of a question is unknown.
A renaming acts simultaneously on states, questions, and outputs. -/
namespace ChangeQuestion.Names
open Return Triangle Factor Cut Persistence
set_option autoImplicit false
variable {S : Type} {M : Machine S S}

def Plain (M : Machine S S) :=
  ∀ q p, M.answer q p = true ↔ q ≠ p

def Repeats (M : Machine S S) :=
  ∀ q p, M.answer q (M.step q p) = M.answer q p

def Covariant (M : Machine S S) :=
  ∀ g : S → S, Function.Injective g → Function.Surjective g →
    ∀ q p, M.step (g q) (g p) = g (M.step q p)

open scoped Classical
noncomputable def swap (a b x : S) := if x = a then b else if x = b then a else x

theorem twice (a b x : S) : swap a b (swap a b x) = x := by
  unfold swap
  grind

theorem inj (a b : S) : Function.Injective (swap a b) :=
  fun x y e => (twice a b x).symm.trans ((congrArg (swap a b) e).trans (twice a b y))

theorem onto (a b : S) : Function.Surjective (swap a b) :=
  fun x => ⟨swap a b x,twice a b x⟩

/-- This weaker law concerns only exchanges of two names. -/
def Unbiased (M : Machine S S) :=
  ∀ a b q p, M.step (swap a b q) (swap a b p) = swap a b (M.step q p)

theorem unbiased (cov : Covariant M) : Unbiased M :=
  fun a b => cov _ (inj a b) (onto a b)

variable (plain : Plain M) (rep : Repeats M) (sym : Unbiased M)
include plain rep

theorem fixed (q : S) : M.step q q = q := by
  apply Eq.symm
  apply Classical.byContradiction
  intro h
  have x := (plain q _).mpr h
  rw [rep] at x
  exact (plain q q).mp x rfl

theorem away {q p : S} (h : q ≠ p) : q ≠ M.step q p :=
  (plain q _).mp ((rep q p).trans ((plain q p).mpr h))

include sym
theorem involution (q p : S) : M.step q (M.step q p) = p := by
  by_cases e : q = p
  · subst p; rw [fixed plain rep,fixed plain rep]
  have h := sym p (M.step q p) q p
  by_cases same : M.step q p = p
  · rw [same,same]
  simpa [swap,e,away plain rep e,same] using h

theorem restore (p : S) (w : List S) : go M p (w ++ w.reverse) = p := by
  induction w generalizing p with
  | nil => rfl
  | cons q w ih =>
    rw [List.reverse_cons,List.cons_append,go,← List.append_assoc,Return.append,
      ih,go,go,involution plain rep sym]

theorem cover {q p : S} (moves : M.step q p ≠ p) (r : S) :
    r = q ∨ r = p ∨ r = M.step q p := by
  by_cases eq : r = q
  · exact .inl eq
  by_cases ep : r = p
  · exact .inr (.inl ep)
  have diff : q ≠ p := by
    intro h; subst p; exact moves (fixed plain rep q)
  have h := sym (M.step q p) r q p
  have left : swap (M.step q p) r q = q := by
    simp [swap,away plain rep diff,Ne.symm eq]
  have right : swap (M.step q p) r p = p := by simp [swap,Ne.symm moves,Ne.symm ep]
  rw [left,right] at h
  exact .inr (.inr (by simpa [swap] using h.symm))

omit plain rep in
theorem transport (a b x y : S) (ab : a ≠ b) (xy : x ≠ y) :
    ∃ g : S → S, Function.Injective g ∧ g a = x ∧ g b = y ∧
      ∀ q p, M.step (g q) (g p) = g (M.step q p) := by
  let f := swap a x
  have fa : f a = x := by simp [f,swap]
  have off : x ≠ f b := by
    rw [← fa]
    exact fun h => ab (inj _ _ h)
  let g := swap (f b) y
  have gx : g x = x := by simp [g,swap,off,xy]
  refine ⟨fun t => g (f t),fun i j e => inj a x (inj (f b) y e),?_,?_,?_⟩
  · exact (congrArg g fa).trans gx
  · simp [g,swap]
  · intro q p
    unfold g f
    rw [sym,sym]

theorem free {q p : S} (moves : M.step q p ≠ p) {i a : S} (off : i ≠ a) :
    M.step i a ≠ a := by
  have ne : q ≠ p := by intro h; subst p; exact moves (fixed plain rep q)
  obtain ⟨g,ig,rfl,rfl,e⟩ := transport sym q p i a ne off
  rw [e]
  exact fun eq => moves (ig eq)

omit plain rep in
theorem accessible {q p : S} (moves : M.step q p ≠ p) (a b : S) (off : a ≠ b) :
    ∃ i, M.step i a = b := by
  obtain ⟨g,_,rfl,rfl,e⟩ := transport sym p (M.step q p) a b (Ne.symm moves) off
  exact ⟨g q,e q p⟩

theorem classification :
    (∀ q p, M.step q p = p) ∨
    ((∃ a b c : S, a ≠ b ∧ b ≠ c ∧ a ≠ c ∧ ∀ i, i = a ∨ i = b ∨ i = c) ∧
     (∀ i, M.step i i = i) ∧
     ∀ i a, i ≠ a → M.step i a ≠ a ∧ M.step i a ≠ i) := by
  by_cases all : ∀ q p, M.step q p = p
  · exact .inl all
  obtain ⟨q,bad⟩ := Classical.not_forall.mp all
  obtain ⟨p,moves⟩ := Classical.not_forall.mp bad
  have ne : q ≠ p := by intro h; subst p; exact moves (fixed plain rep q)
  right
  exact ⟨⟨q,p,M.step q p,ne,Ne.symm moves,away plain rep ne,cover plain rep sym moves⟩,
    fixed plain rep, fun _ _ e => ⟨free plain rep sym moves e,Ne.symm (away plain rep e)⟩⟩


/-- The same ordered test distinguishes every pair of distinct states
once some name can move. -/
theorem detector {q p : S} (moves : M.step q p ≠ p) {a b : S} (d : a ≠ b) :
    diff M a a b = true ∧ diff M b a b = false := by
  have aa : M.answer a a = false := Bool.eq_false_iff.mpr (fun e => (plain a a).mp e rfl)
  have ab := (plain a b).mpr d
  have ba := (plain b a).mpr (Ne.symm d)
  have hit := (plain b _).mpr (Ne.symm (free plain rep sym moves d))
  rw [diff,diff,fixed plain rep,aa,ab,ba,hit]
  exact ⟨rfl,rfl⟩

theorem same_iff (s : S) (u v : List S) :
    Record.Same M (go M s u) (go M s v) ↔ go M s u = go M s v := by
  refine ⟨fun h => ?_,fun e => e ▸ Record.same_refl M _⟩
  by_cases all : ∀ q p, M.step q p = p
  · have zero (w : List S) : go M s w = s := by
      induction w with
      | nil => rfl
      | cons i w ih => rw [go,all,ih]
    rw [zero u,zero v]
  obtain ⟨q,bad⟩ := Classical.not_forall.mp all
  obtain ⟨p,moves⟩ := Classical.not_forall.mp bad
  apply Classical.byContradiction
  intro ne
  obtain ⟨l,r⟩ := detector plain rep sym moves ne
  have e : diff M (go M s u) (go M s u) (go M s v) = diff M (go M s v) (go M s u) (go M s v) :=
    h [go M s u,go M s v] [] _ _ [] rfl
  exact Bool.noConfusion (l.symm.trans (e.trans r))

theorem persists (s : S) (u v w : List S) :
    Record.Same M (go M s (u ++ w)) (go M s (v ++ w)) ↔
      Record.Same M (go M s u) (go M s v) := by
  rw [same_iff plain rep sym,same_iff plain rep sym,Return.append,Return.append]
  constructor
  · intro e
    have back := congrArg (fun p => go M p w.reverse) e
    rw [← Return.append M _ w w.reverse,← Return.append M _ w w.reverse,
      restore plain rep sym,restore plain rep sym] at back
    exact back
  exact fun e => by rw [e]

theorem zero (s : S) {f : S → Bool} (read : readable M s f) (q : S) : f q = false := by
  have hit : ∃ u, go M s (u ++ [q]) = go M s u := by
    by_cases e : M.step q s = s
    · exact ⟨[],e⟩
    have off : s ≠ q := by
      intro d; subst q; exact e (fixed plain rep _)
    obtain ⟨i,reach⟩ := accessible sym e s q off
    exact ⟨[i],by simp [go,reach,fixed plain rep]⟩
  obtain ⟨u,h⟩ := hit
  have a := read (u ++ [q]) u ((same_iff plain rep sym _ _ _).mpr h)
  rw [parity_append,parity,parity,Bool.xor_false] at a
  revert a
  cases parity f u <;> cases f q <;> decide

theorem no_cut (s : S) (D : Test S) (b : Binary D) (keep : Persists D)
    (obs : Observable M s D) (u v : List S) : D u v = false := by
  obtain ⟨f,read,rfl⟩ := (characterize D).mp ⟨b,keep,obs⟩
  have off (w : List S) : parity f w = false := by
    induction w with
    | nil => rfl
    | cons i w ih => rw [parity,zero plain rep sym s read i,ih]; rfl
  rw [make,off,off]
  rfl

theorem no_separation {q p : S} (moves : M.step q p ≠ p) (s : S) : ¬ Separates M s := by
  have awayFrom : ∃ i, M.step i s ≠ s := by
    by_cases ne : q = s
    · subst q
      have d : s ≠ p := by intro e; subst p; exact moves (fixed plain rep _)
      exact ⟨p,free plain rep sym moves (Ne.symm d)⟩
    exact ⟨q,free plain rep sym moves ne⟩
  obtain ⟨i,m⟩ := awayFrom
  intro h
  have linked : Linked M s [i] [] := by
    apply (linked_iff _ _).mpr
    intro f read
    simp [parity,zero plain rep sym s read i]
  exact m ((same_iff plain rep sym s [i] []).mp (h _ _ linked))

omit plain rep sym

/-- A concrete three-name realization. Arithmetic gives a representative.
The remaining-name property proves independence of all label choices. -/
def third (q p : Fin 3) : Fin 3 :=
  if q = p then p else ⟨(6 - q.val - p.val) % 3,by omega⟩

def three : Machine (Fin 3) (Fin 3) where
  answer q p := decide (q ≠ p)
  step := third

theorem remaining :
    ∀ i j : Fin 3, i ≠ j →
      third i j ≠ i ∧ third i j ≠ j ∧ ∀ x, x ≠ i → x ≠ j → third i j = x := by
  decide +kernel

theorem exchange :
    Plain three ∧ Repeats three ∧ Covariant three ∧ three.step 0 1 ≠ 1 := by
  refine ⟨fun _ _ => decide_eq_true_iff,?_,?_,by decide⟩
  · unfold Repeats
    decide +kernel
  intro g injG _ q p
  change third (g q) (g p) = g (third q p)
  by_cases e : q = p
  · subst q; simp [third]
  have f := remaining q p e
  exact (remaining _ _ (fun k => e (injG k))).2.2 _ (fun k => f.1 (injG k))
    (fun k => f.2.1 (injG k))

theorem contrast (s : Fin 3) :
    (∀ t, t ≠ s → ∃ i, three.step i s = t) ∧
    (∀ u v w, Record.Same three (go three s (u ++ w)) (go three s (v ++ w)) ↔
      Record.Same three (go three s u) (go three s v)) ∧
    (∀ D, Binary D → Persists D → Observable three s D → ∀ u v, D u v = false) ∧
    ¬ Separates three s := by
  obtain ⟨p,r,c,m⟩ := exchange
  have a := unbiased c
  exact ⟨fun t e => accessible a m s t (Ne.symm e),persists p r a s,
    no_cut p r a s,no_separation p r a m s⟩

/-- Exact return in reverse order can coexist with a visible
failure of repeating the questions in their original order. -/
theorem order_matters :
    go three 0 [0,1,1,0] = 0 ∧ go three 0 [0,1,0,1] = 1 ∧
    diff three 0 0 1 = true ∧ diff three (go three 0 [0,1,0,1]) 0 1 = false := by
  decide +kernel

/-- Both examples destroy a distinction reached from 2. -/
def copy : Machine (Fin 3) (Fin 3) where
  answer := three.answer
  step q _ := q

def biased : Machine (Fin 3) (Fin 3) where
  answer := three.answer
  step q p := if q = 0 ∧ p ≠ 0 then 1 else p

def Loss (A : Machine (Fin 3) (Fin 3)) :=
  ∃ u v w : List (Fin 3), ¬ Record.Same A (go A 2 u) (go A 2 v) ∧
    go A 2 (u ++ w) = go A 2 (v ++ w)

theorem drop_repeat : Plain copy ∧ Covariant copy ∧ ¬ Repeats copy ∧ Loss copy := by
  refine ⟨exchange.1,fun _ _ _ _ _ => rfl,?_,[],[0],[0],?_,rfl⟩
  · exact fun r => Bool.noConfusion (r 0 2)
  intro h
  exact Bool.noConfusion (h [2,0] [] 2 0 [] rfl)

theorem drop_symmetry : Plain biased ∧ Repeats biased ∧ ¬ Covariant biased ∧ Loss biased := by
  have r : Repeats biased := by unfold Repeats; decide +kernel
  refine ⟨exchange.1,r,?_,[],[0],[0],?_,rfl⟩
  · intro cov
    have back := involution (M := biased) exchange.1 r (unbiased cov) 0 2
    exact (by decide : biased.step 0 (biased.step 0 2) ≠ 2) back
  intro h
  exact Bool.noConfusion (h [2,0] [] 2 0 [] rfl)

end ChangeQuestion.Names
#print axioms ChangeQuestion.Names.unbiased
#print axioms ChangeQuestion.Names.fixed
#print axioms ChangeQuestion.Names.involution
#print axioms ChangeQuestion.Names.restore
#print axioms ChangeQuestion.Names.cover
#print axioms ChangeQuestion.Names.accessible
#print axioms ChangeQuestion.Names.classification
#print axioms ChangeQuestion.Names.detector
#print axioms ChangeQuestion.Names.same_iff
#print axioms ChangeQuestion.Names.persists
#print axioms ChangeQuestion.Names.zero
#print axioms ChangeQuestion.Names.no_cut
#print axioms ChangeQuestion.Names.no_separation
#print axioms ChangeQuestion.Names.exchange
#print axioms ChangeQuestion.Names.contrast
#print axioms ChangeQuestion.Names.order_matters
#print axioms ChangeQuestion.Names.drop_repeat
#print axioms ChangeQuestion.Names.drop_symmetry
