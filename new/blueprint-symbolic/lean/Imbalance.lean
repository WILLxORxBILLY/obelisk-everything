import Triple
/- We sum over an arbitrary duplicate-free paid alphabet and use the
   local cancellation theorem, yielding a length-uniform recurrence. -/
namespace Imbalance26
open Triple26
variable {I : Type}

def S : List I → (I → Int) → Int
 | [],_ => 0
 | i::s,f => f i + S s f

theorem ext {f g : I → Int} (L : List I) (h : ∀ i ∈ L, f i=g i) : S L f = S L g := by
 induction L with
 | nil => rfl
 | cons i l ih =>
    simp only [List.forall_mem_cons] at h
    rw [S,S,h.1,ih h.2]

theorem zero (L : List I) : S L (fun _ => 0) = 0 := by induction L <;> simp_all [S]

theorem sumAdd (L : List I) (f g : I → Int) :
    S L (fun i => f i + g i) = S L f + S L g := by
 induction L with
 | nil => rfl
 | cons i s ih => simp only [S,ih]; omega

theorem sumSub (L : List I) (f g : I → Int) :
    S L (fun i => f i - g i) = S L f - S L g := by
 induction L with
 | nil => rfl
 | cons i s ih => simp only [S,ih]; omega

theorem sumNeg (L : List I) (f : I → Int) :
    S L (fun i => -f i) = -S L f := by
 induction L with
 | nil => rfl
 | cons i s ih => simp only [S,ih]; omega

theorem swap (X Y : List I) (f : I → I → Int) :
    S X (fun i => S Y (fun j => f i j)) = S Y (fun j => S X (fun i => f i j)) := by
 induction X with
 | nil => simp [S,zero]
 | cons i xs ih => simp only [S,ih,sumAdd]

theorem kill (X : List I) (f : I → I → Int) (h : ∀ i j, f i j = -f j i) :
    S X (fun i => S X (fun j => f i j)) = 0 := by
 have e := calc
   S X (fun i => S X (fun j => f i j)) = S X (fun j => S X (fun i => f i j)) := swap X X f
   _ = - S X (fun i => S X (fun j => f i j)) := by
     rw [← sumNeg]
     apply ext; intro j _
     rw [← sumNeg]
     apply ext; intro i _
     exact h i j
 omega

theorem exchange (L : List I) (f g : I → I → Int)
    (h : ∀ i j, f i j - g i j = -(f j i - g j i)) :
    S L (fun i => S L (fun j => f i j)) = S L (fun i => S L (fun j => g i j)) := by
 have t := kill L (fun i j => f i j - g i j) h
 simp only [sumSub] at t
 exact Int.sub_eq_zero.mp t

def words (L : List I) : Nat → (List I → Int) → Int
 | 0, f => f []
 | n+1, f => S L (fun i => words L n (fun w => f (i::w)))

theorem distribute (L : List I) (n : Nat) (f : I → List I → Int) :
    S L (fun i => words L n (fun t => f i t)) =
    words L n (fun t => S L (fun i => f i t)) := by
 induction n generalizing f with
 | zero => rfl
 | succ n ih =>
   simp only [words]
   rw [swap]
   apply ext
   intro j _
   exact ih (fun i t => f i (j::t))

variable [DecidableEq I]

omit [DecidableEq I] in
theorem singleton (L : List I) (j : I) (f : I → Int)
 (nd : L.Nodup) (mem : j ∈ L) (h : ∀ i ∈ L, i ≠ j → f i = 0) :
    S L f = f j := by
 induction L with
 | nil => contradiction
 | cons i l ih =>
   simp only [List.forall_mem_cons] at h
   have n := List.nodup_cons.mp nd
   rw [S]
   rcases List.mem_cons.mp mem with eq|m
   · subst j
     rw [ext (g := fun _ => 0) l (fun x hx => h.2 x hx (by rintro rfl; exact n.1 hx)),zero]
     simp
   · rw [ih n.2 m h.2, h.1 (by rintro rfl; exact n.1 m)]
     simp

variable (P : I → Bool) (K : I → I → Bool) (W : Weight I)
theorem diagonal (L : List I) (nd : L.Nodup) (j : I) (mem : j ∈ L) (t : List I) :
    S L (fun i => S L (fun k => diagTerm P K W t i j k)) =
    S L (fun i => value P K (bump W j) (i::t)) := by
 cases h : P j
 · apply ext
   intro i _
   rw [singleton L j _ nd mem (by intro k _ ne; simp [diagTerm,h,ne])]
   simp [diagTerm,h]
 · rw [singleton L j _ nd mem (by intro i _ ne; simp [diagTerm,h,ne,zero])]
   simp [diagTerm,h]

theorem three (h : Orientation K) (L : List I) (nd : L.Nodup) (t : List I) :
    S L (fun i => S L (fun j => S L (fun k => value P K W (i::j::k::t)))) =
    S L (fun j => S L (fun i => value P K (bump W j) (i::t))) := by
 rw [swap]
 apply ext
 intro j hj
 rw [← diagonal P K W L nd j hj t]
 exact exchange L _ _ (fun i k => skewResidue P K W h t i j k)

-- An indicator weight selects a histogram. Positive and negative words
-- then contribute +1 and -1 to the same finite sum.
def imbalance (L : List I) (n : Nat) := words L n (value P K W)

theorem peel (h : Orientation K) (L : List I) (nd : L.Nodup) (n : Nat) :
    imbalance P K W L (n+3) =
    S L (fun d => imbalance P K (bump W d) L (n+1)) := by
 unfold imbalance
 simp only [words,distribute L n,three P K W h L nd]

end Imbalance26
#print axioms Imbalance26.swap
#print axioms Imbalance26.kill
#print axioms Imbalance26.distribute
#print axioms Imbalance26.diagonal
#print axioms Imbalance26.three
#print axioms Imbalance26.peel
