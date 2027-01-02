import Flat

/-! The One Bit Theorem. Choose an arbitrary waiting time for every
history. On the resulting fixed measurement sites, one observed bit
decides whether there is a coarsest prediction. Both examples have
opposite observations within every cone. -/
namespace ChangeQuestion.Sparse
open Return Record Merge Conflict Boundary Overlap
set_option autoImplicit false

abbrev X := false
abbrev Z := true
abbrev Word := List Bool
abbrev Wait := Word → Nat

def tag (u : Word) := decide (u.count Z % 2 = 1)
def pad (u : Word) (m : Nat) := u ++ List.replicate m Z

/-- The only value depending on c is the XZ comparison after X. -/
inductive sites (g : Wait) (c : Bool) : Data Bool where
  | test (u : Word) (m : Nat) : g u ≤ m → sites g c (pad u m) Z X (tag (pad u m))
  | start : sites g c [] X Z true
  | next : sites g c [X] X Z c

variable (g : Wait) (c : Bool) {u v : Word}

theorem fixed (u : Word) (i j : Bool) :
    (∃ b, sites g c u i j b) ↔ (∃ b, sites g (!c) u i j b) := by
  constructor <;> rintro ⟨b,h⟩ <;> cases h with
    | test w m a => exact ⟨_,.test w m a⟩
    | start => exact ⟨_,.start⟩
    | next => exact ⟨_,.next⟩

theorem elsewhere (u : Word) (i j b : Bool) (h : ¬ (u = [X] ∧ i = X ∧ j = Z)) :
    sites g c u i j b ↔ sites g (!c) u i j b := by
  constructor <;> intro e <;> cases e with
    | test w m a => exact .test w m a
    | start => exact .start
    | next => exact (h ⟨rfl,rfl,rfl⟩).elim

theorem consistent (u : Word) (i j : Bool) : sites g c u i j true → ¬ sites g c u i j false := by
  have unique (w : Word) (x z b : Bool) (s : sites g c w x z b) :
      b = if x then tag w else if w.isEmpty then true else c := by
    cases s <;> rfl
  intro a b
  exact Bool.noConfusion ((unique _ _ _ _ a).trans (unique _ _ _ _ b).symm)

theorem diagonal (u : Word) (i : Bool) : ¬ sites g c u i i true := by
  have off (w : Word) (j k b : Bool) (h : sites g c w j k b) : j ≠ k := by
    cases h <;> decide
  exact fun h => off _ _ _ _ h rfl

theorem test_difference {p q : Word} (a : sites g c p Z X (tag p))
    (b : sites g c q Z X (tag q)) (d : tag p ≠ tag q) : Opposite (sites g c) p q := by
  refine ⟨Z,X,?_⟩
  cases e : tag p <;> cases f : tag q <;> rw [e,f] at d <;> try contradiction
  · exact .inr ⟨e ▸ a,f ▸ b⟩
  · exact .inl ⟨e ▸ a,f ▸ b⟩

theorem inside (u : Word) :
    Opposite (sites g c) (pad u (g u)) (pad u (g u + 1)) := by
  apply test_difference g c (.test _ _ (Nat.le_refl _)) (.test _ _ (by omega))
  simp only [tag,pad,List.count_append,List.count_replicate,beq_self_eq_true,ite_true,
    ne_eq,decide_eq_decide]
  omega

theorem append_iff (u v w : Word) : tag (u ++ w) = tag (v ++ w) ↔ tag u = tag v := by
  simp only [tag,decide_eq_decide,List.count_append]
  omega

/-- The same padding works for both histories, however large g is. -/
theorem different (h : tag u ≠ tag v) : Apart (sites g c) u v := by
  let m := max (g u) (g v)
  have d : tag (pad u m) ≠ tag (pad v m) := by
    exact fun e => h ((append_iff u v (List.replicate m Z)).mp e)
  exact Overlap.forced _ (move u v (List.replicate m Z))
    (test_difference g c (.test u m (Nat.le_max_left _ _)) (.test v m (Nat.le_max_right _ _)) d)

def equalTag (u v : Word) := tag u = tag v

theorem preserved (h : Close equalTag u v) : tag u = tag v := by
  induction h with
  | base h => exact h
  | refl => rfl
  | symm _ e => exact e.symm
  | trans _ _ a b => exact a.trans b
  | step i _ e => exact (append_iff _ _ _).mpr e

theorem restrictions {p q : Word} (h : Opposite (sites g c) p q) :
    tag p ≠ tag q ∨ (p = [] ∧ q = [X]) ∨ (q = [] ∧ p = [X]) := by
  have compare (w y : Word) (i j b a : Bool) (s : sites g c w i j b)
      (t : sites g c y i j a) (ne : b ≠ a) :
      tag w ≠ tag y ∨ (w = [] ∧ y = [X]) ∨ (y = [] ∧ w = [X]) := by
    cases s <;> cases t <;> simp_all
  obtain ⟨i,j,⟨a,b⟩|⟨a,b⟩⟩ := h <;> exact compare _ _ _ _ _ _ a b (by decide)

theorem two : Greatest (sites g true) ∧
    ∀ u v, Can (sites g true) u v ↔ tag u = tag v := by
  have stable (p q : Word) (i j b a : Bool) (h : tag p = tag q)
      (s : sites g true p i j b) (t : sites g true q i j a) : b = a := by
    cases s <;> cases t <;> first | exact h | rfl
  have safe : ¬ Clash (sites g true) equalTag := by
    rintro ⟨p,q,i,j,r,a,b⟩
    exact Bool.noConfusion (stable p q i j _ _ (preserved r) a b)
  obtain ⟨S,M,s,r,f⟩ := (criterion _ _).mpr safe
  have eq (u v : Word) : Can (sites g true) u v ↔ tag u = tag v := by
    constructor
    · intro e
      exact Classical.byContradiction (fun ne => different g true ne e)
    · exact fun e => ⟨_,M,s,r,f u v e⟩
  exact ⟨⟨_,M,s,r,fun u v => ⟨fun h => ⟨_,M,s,r,h⟩,fun h => f u v ((eq u v).mp h)⟩⟩,eq⟩

theorem x_count (r : Word) (n : Nat) (h : r.count Z = 0) : (power r n).count Z = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [power_succ,List.count_append,h,ih]

theorem can_loop (u r : Word) (a : r.count Z = 0) (b : 2 ≤ u.length + r.length) :
    Can (sites g false) u (u ++ r) := by
  apply Classical.byContradiction
  intro no
  obtain ⟨w,n,hn,e⟩ := (nested_apart _ (consistent g false) u r).mp no
  have size : 2 ≤ (u ++ power r n ++ w).length := by
    simp only [List.length_append,power_length]
    have le := Nat.mul_le_mul_right r.length hn
    rw [Nat.one_mul] at le
    omega
  rcases restrictions g false e with d|⟨_,h⟩|⟨h,_⟩
  · exact d (by simp only [tag,List.count_append,x_count r n a,Nat.add_zero])
  · rw [h] at size; contradiction
  · rw [h] at size; contradiction

theorem fork : Can (sites g false) [] [X,X] ∧ Can (sites g false) [X] [X,X] ∧
    Apart (sites g false) [] [X] := by
  refine ⟨can_loop g [] [X,X] rfl (by decide),can_loop g [X] [X] rfl (by decide),?_⟩
  exact Overlap.forced _ (.base ⟨rfl,rfl⟩) ⟨X,Z,.inl ⟨.start,.next⟩⟩

theorem no_greatest : ¬ Greatest (sites g false) := by
  rintro ⟨S,M,s,r,f⟩
  have a := (f _ _).mpr (fork g).1
  have b := (f _ _).mpr (fork g).2.1
  exact (fork g).2.2 ((f _ _).mp (same_trans M a (same_symm M b)))

theorem one_bit : Greatest (sites g c) ↔ c = true := by
  cases c
  · exact ⟨fun h => (no_greatest g h).elim,fun e => Bool.noConfusion e⟩
  · exact ⟨fun _ => rfl,fun _ => (two g).1⟩

end ChangeQuestion.Sparse
#print axioms ChangeQuestion.Sparse.fixed
#print axioms ChangeQuestion.Sparse.elsewhere
#print axioms ChangeQuestion.Sparse.consistent
#print axioms ChangeQuestion.Sparse.diagonal
#print axioms ChangeQuestion.Sparse.test_difference
#print axioms ChangeQuestion.Sparse.inside
#print axioms ChangeQuestion.Sparse.append_iff
#print axioms ChangeQuestion.Sparse.different
#print axioms ChangeQuestion.Sparse.preserved
#print axioms ChangeQuestion.Sparse.restrictions
#print axioms ChangeQuestion.Sparse.two
#print axioms ChangeQuestion.Sparse.x_count
#print axioms ChangeQuestion.Sparse.can_loop
#print axioms ChangeQuestion.Sparse.fork
#print axioms ChangeQuestion.Sparse.no_greatest
#print axioms ChangeQuestion.Sparse.one_bit
