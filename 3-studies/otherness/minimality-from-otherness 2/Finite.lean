import Freedom

/-! Bounded storage suffices for a given pair of histories. For finite
Q even the reachable raw state set of this extension is finite. -/
namespace ChangeQuestion.Finite
open Return Record Freedom
set_option autoImplicit false
variable {Q S : Type} [DecidableEq Q] (M : Machine Q S) (s : S)
  (n : Nat) (mark : Q) (target : List Q) (limit : Nat)

def store : Machine Q (List Q) where
  step i u := if u.length < limit then i::u else u
  answer := (tape M s n mark target).answer

theorem repeats (r : Repeats M) : Repeats (store M s n mark target limit) := by
  intro i u
  change (tape M s n mark target).answer i (if u.length < limit then i::u else u) = _
  split
  · exact Freedom.repeats M s n mark target r i u
  · rfl

theorem bounded (w : List Q) :
    (go (store M s n mark target limit) [] w).length ≤ limit := by
  have f (u : List Q) (h : u.length ≤ limit) (v : List Q) :
      (go (store M s n mark target limit) u v).length ≤ limit := by
    induction v generalizing u with
    | nil => exact h
    | cons i v ih =>
      apply ih
      simp only [store]
      split
      · rw [List.length_cons]; omega
      · exact h
  exact f _ (Nat.zero_le _) _

theorem path (w : List Q) (h : w.length ≤ limit) :
    go (store M s n mark target limit) [] w = w.reverse := by
  have f (v u : List Q) (e : v.length + u.length ≤ limit) :
      go (store M s n mark target limit) u v = v.reverse ++ u := by
    induction v generalizing u with
    | nil => rfl
    | cons i v ih =>
      rw [List.length_cons] at e
      rw [go,show (store M s n mark target limit).step i u = i::u by simp [store,show u.length < limit by omega],
        ih _ (by simp; omega),List.reverse_cons,List.append_assoc]
      rfl
  simpa using f w [] (by simpa)

theorem local_read (u : List Q) (h : u.length < limit) (i j : Q) :
    diff (store M s n mark target limit) (go (store M s n mark target limit) [] u) i j =
    diff (tape M s n mark target) u.reverse i j := by
  rw [path _ _ _ _ _ _ _ (Nat.le_of_lt h)]
  simp only [diff,store,List.length_reverse,ite_eq_left h]
  rfl

theorem through (h : n ≤ limit) (w : List Q) (hw : w.length ≤ n) :
    Agrees M (store M s n mark target limit) s [] w := by
  intro u i j v e
  have f := Freedom.through M s n mark target w hw u i j v e
  rw [Freedom.path,List.append_nil] at f
  rw [e,List.length_append,List.length_cons,List.length_cons] at hw
  exact f.trans (local_read M s n mark target limit u (by omega) i j).symm

theorem separate (j : Q) (ne : mark ≠ j) (r : Repeats M) (u v : List Q) (d : u ≠ v) :
    let L := max u.length v.length + n + 2
    ∃ N : Machine Q (List Q), Repeats N ∧ (∀ w, (go N [] w).length ≤ L) ∧
      (∀ w, w.length ≤ n → Agrees M N s [] w) ∧ ¬ Same N (go N [] u) (go N [] v) := by
  intro L
  let w := (j :: List.replicate n j).reverse
  let a := prefixFor n j u
  let N := store M s n mark a L
  refine ⟨N,repeats _ _ _ _ _ _ r,bounded _ _ _ _ _ _,through _ _ _ _ _ _ (by unfold L; omega),?_⟩
  have act (t : List Q) (h : t.length ≤ max u.length v.length) :
      diff N (go N (go N [] t) w) mark j = decide (t = u) := by
    rw [← Return.append,local_read M s n mark a L (t ++ w) (by simp [w,L]; omega)]
    have eq : (t ++ w).reverse = prefixFor n j t := by simp [w,prefixFor]
    rw [eq,write M s n mark a j ne]
    simp [a,prefixFor]
  intro e
  have f := e (w ++ [mark,j]) w mark j [] rfl
  rw [act u (Nat.le_max_left _ _),act v (Nat.le_max_right _ _)] at f
  simp [Ne.symm d] at f
end ChangeQuestion.Finite
#print axioms ChangeQuestion.Finite.repeats
#print axioms ChangeQuestion.Finite.bounded
#print axioms ChangeQuestion.Finite.path
#print axioms ChangeQuestion.Finite.local_read
#print axioms ChangeQuestion.Finite.through
#print axioms ChangeQuestion.Finite.separate
