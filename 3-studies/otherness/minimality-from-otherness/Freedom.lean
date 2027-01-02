import Incompatible

/-! The Unforced Identity Theorem. Even with immediate repetition, the
intersection of the future equivalences of every continuation of a
bounded data set contains no distinct histories. The extension is
allowed to depend on the pair being separated. -/
namespace ChangeQuestion.Freedom
open Return Record
set_option autoImplicit false
variable {Q S : Type} [DecidableEq Q] (M : Machine Q S) (s : S)

def Repeats (M : Machine Q S) := ∀ i p, M.answer i (M.step i p) = M.answer i p

def trim (i : Q) (u : List Q) := u.dropWhile (fun j => decide (j=i))

theorem size (i : Q) (u : List Q) : (trim i u).length ≤ u.length := by
  unfold trim
  induction u with
  | nil => exact Nat.le_refl 0
  | cons a u ih =>
    rw [List.dropWhile_cons]
    split
    · simp; omega
    · exact Nat.le_refl _

/-- The tape stores the history in reverse. For a question i, ignore
its most recent consecutive repetitions when deciding to write the
distinguishing bit. The original answers are unchanged through depth n. -/
def tape (n : Nat) (mark : Q) (target : List Q) : Machine Q (List Q) where
  step i u := i :: u
  answer i u :=
    if (trim i u).length ≤ n then M.answer i (go M s u.reverse)
    else decide (i = mark ∧ trim i u = target)

variable (n : Nat) (mark : Q) (target : List Q)
theorem path (u w : List Q) : go (tape M s n mark target) u w = w.reverse ++ u := by
  induction w generalizing u with
  | nil => rfl
  | cons i w ih => rw [go,ih,List.reverse_cons,List.append_assoc]; rfl

theorem repeats (r : Repeats M) : Repeats (tape M s n mark target) := by
  intro i u
  have a : trim i (i::u) = trim i u := by simp [trim]
  simp only [tape,a,List.reverse_cons,Return.append,go,r i]

theorem raw (u : List Q) (h : u.length ≤ n) (i : Q) :
    (tape M s n mark target).answer i u.reverse = M.answer i (go M s u) := by
  have e := size i u.reverse
  rw [List.length_reverse] at e
  simp [tape,Nat.le_trans e h]

theorem through (w : List Q) (h : w.length ≤ n) :
    Agrees M (tape M s n mark target) s [] w := by
  intro u i j v e
  rw [e,List.length_append,List.length_cons,List.length_cons] at h
  have f := raw M s n mark target (u ++ [i]) (by simp; omega) j
  rw [List.reverse_append,Return.append,go,go] at f
  change (tape M s n mark target).answer j (i :: u.reverse) = _ at f
  rw [path,List.append_nil,diff,diff,raw _ _ _ _ _ _ (by omega)]
  exact congrArg _ f.symm

def prefixFor (n : Nat) (j : Q) (u : List Q) :=
  j :: (List.replicate n j ++ u.reverse)

theorem write (j : Q) (ne : mark ≠ j) (u : List Q) :
    diff (tape M s n mark target) (prefixFor n j u) mark j =
      decide (prefixFor n j u = target) := by
  have a : trim mark (prefixFor n j u) = prefixFor n j u := by
    simp [trim,prefixFor,Ne.symm ne]
  have b : trim j (mark :: prefixFor n j u) = mark :: prefixFor n j u := by
    simp [trim,ne]
  have l : ¬ (prefixFor n j u).length ≤ n := by simp [prefixFor]; omega
  have r : ¬ (prefixFor n j u).length + 1 ≤ n := by omega
  simp [diff,tape,a,b,l,r,Ne.symm ne]

theorem split (j : Q) (ne : mark ≠ j) (u v : List Q) (d : u ≠ v) :
    let N := tape M s n mark (prefixFor n j u)
    ¬ Same N (go N [] u) (go N [] v) := by
  let a := prefixFor n j u
  let N := tape M s n mark a
  let w := (j :: List.replicate n j).reverse
  have advance (t : List Q) : go N (go N [] t) w = prefixFor n j t := by
    simp [N,path,w,prefixFor]
  have off : prefixFor n j v ≠ prefixFor n j u := by
    intro e
    exact d (List.reverse_inj.mp (List.append_cancel_left (List.cons.inj e.symm).2))
  intro _ h
  have t : diff N (go N (go N [] u) w) mark j = diff N (go N (go N [] v) w) mark j :=
    h (w ++ [mark,j]) w mark j [] rfl
  rw [advance,advance,write M s n mark a j ne,write M s n mark a j ne] at t
  simp [a,off] at t

/-- Quantify over every repeatable tape matching the data. The same
equivalence holds if still more realizations are allowed. -/
theorem intersection (j : Q) (ne : mark ≠ j) (r : Repeats M) (u v : List Q) :
    (∀ (N : Machine Q (List Q)) (t : List Q), Repeats N →
      (∀ w, w.length ≤ n → Agrees M N s t w) → Same N (go N t u) (go N t v)) ↔ u = v := by
  constructor
  · intro all
    by_cases d : u = v
    · exact d
    exact (split M s n mark j ne u v d
      (all _ [] (repeats M s n mark _ r) (through M s n mark _))).elim
  · rintro rfl N t _ _
    exact same_refl _ _

end ChangeQuestion.Freedom
#print axioms ChangeQuestion.Freedom.size
#print axioms ChangeQuestion.Freedom.path
#print axioms ChangeQuestion.Freedom.repeats
#print axioms ChangeQuestion.Freedom.raw
#print axioms ChangeQuestion.Freedom.through
#print axioms ChangeQuestion.Freedom.write
#print axioms ChangeQuestion.Freedom.split
#print axioms ChangeQuestion.Freedom.intersection
