import Persistence

/-! If some common continuation has finite image on observable futures,
its image can be compressed until every surviving pair is permanent.
No bound on the ambient states, questions or length of words is used. -/
namespace ChangeQuestion.Residue
open Return Record Persistence
set_option autoImplicit false
variable {Q S : Type} (M : Machine Q S) (s : S)

def Covers (w : List Q) (xs : List S) :=
  ∀ u, ∃ t ∈ xs, Same M (go M s (u ++ w)) t

def FiniteImage := ∃ w xs, Covers M s w xs

def Permanent (us : List (List Q)) :=
  us.Pairwise (fun u v => apart M s u v = true)

def DistinctAfter (w : List Q) (us : List (List Q)) :=
  us.Pairwise (fun u v => ¬ Same M (go M s (u ++ w)) (go M s (v ++ w)))

/-- A list of histories covering an image. -/
def Represents (w : List Q) (us : List (List Q)) :=
  ∀ u, ∃ v ∈ us, Same M (go M s (u ++ w)) (go M s v)

variable {M s} {w : List Q} {xs : List S} {us : List (List Q)}

theorem after_iff : Permanent M s us ↔ ∀ a, DistinctAfter M s a us := by
  constructor
  · intro h a
    exact List.Pairwise.imp (fun e => (apart_iff _ _).mp e a) h
  · unfold Permanent DistinctAfter
    induction us with
    | nil => exact fun _ => .nil
    | cons u us ih =>
      simp only [List.pairwise_cons]
      intro h
      exact ⟨fun v mem => (apart_iff _ _).mpr fun a => (h a).1 v mem,
        ih fun a => (h a).2⟩

theorem upper (cov : Covers M s w xs) (d : DistinctAfter M s w us) :
    us.length ≤ xs.length := by
  let rep := fun u => Classical.choose (cov u)
  have yes (u) : rep u ∈ xs ∧ Same M (go M s (u ++ w)) (rep u) :=
    Classical.choose_spec (cov u)
  have unique : (us.map rep).Nodup := by
    apply List.pairwise_map.mpr
    refine List.Pairwise.imp ?_ d
    intro u v forbidden eq
    have a := (yes u).2
    rw [eq] at a
    exact forbidden (same_trans M a (same_symm M (yes v).2))
  have sub : us.map rep ⊆ xs := by
    intro t ht
    obtain ⟨u,_,rfl⟩ := List.mem_map.mp ht
    exact (yes u).1
  simpa using unique.length_le_of_subset sub

theorem histories (cov : Covers M s w xs) :
    ∃ us, Represents M s w us ∧
      ∀ v ∈ us, ∃ u, v = u ++ w := by
  classical
  let rep (t : S) := if e : ∃ u, Same M (go M s (u ++ w)) t then
      Classical.choose e ++ w else [] ++ w
  refine ⟨xs.map rep,?_,?_⟩
  · intro u
    obtain ⟨t,mem,eq⟩ := cov u
    have e : ∃ x, Same M (go M s (x ++ w)) t := ⟨u,eq⟩
    refine ⟨rep t,List.mem_map.mpr ⟨t,mem,rfl⟩,same_trans M eq (same_symm M ?_)⟩
    unfold rep
    rw [dite_eq_left e]
    exact Classical.choose_spec e
  · intro v h
    obtain ⟨t,_,rfl⟩ := List.mem_map.mp h
    unfold rep
    split <;> exact ⟨_,rfl⟩

theorem as_cover (cov : Represents M s w us) : Covers M s w (us.map (go M s)) := by
  intro u
  obtain ⟨v,h,e⟩ := cov u
  exact ⟨_,List.mem_map.mpr ⟨v,h,rfl⟩,e⟩

/-- If the list is not yet permanently separated, choose a continuation
that merges a pair. One member can then be deleted. -/
theorem compress (bad : ¬ Permanent M s us) :
    ∃ a vs, vs.length < us.length ∧ vs ⊆ us ∧
      ∀ u ∈ us, ∃ v ∈ vs, Same M (go M s (u ++ a)) (go M s (v ++ a)) := by
  unfold Permanent at bad
  induction us with
  | nil => exact (bad .nil).elim
  | cons x us ih =>
    rw [List.pairwise_cons] at bad
    by_cases tail : us.Pairwise (fun u v => apart M s u v = true)
    · obtain ⟨y,no⟩ := Classical.not_forall.mp (fun h => bad ⟨h,tail⟩)
      have mem : y ∈ us := Classical.byContradiction fun h => no fun e => (h e).elim
      have ne : ¬ ∀ a, ¬ Same M (go M s (x ++ a)) (go M s (y ++ a)) :=
        fun h => no (fun _ => (apart_iff _ _).mpr h)
      obtain ⟨a,k⟩ := Classical.not_forall.mp ne
      refine ⟨a,us,by simp,List.subset_cons_of_subset _ (List.Subset.refl _),?_⟩
      intro u e
      rcases List.mem_cons.mp e with rfl|m
      · exact ⟨y,mem,Classical.byContradiction k⟩
      exact ⟨u,m,same_refl _ _⟩
    obtain ⟨a,vs,lt,sub,h⟩ := ih tail
    refine ⟨a,x::vs,by simp [lt],List.cons_subset_cons _ sub,?_⟩
    intro u e
    rcases List.mem_cons.mp e with rfl|m
    · exact ⟨_,List.mem_cons_self,same_refl _ _⟩
    obtain ⟨v,n,eq⟩ := h u m
    exact ⟨v,List.mem_cons_of_mem _ n,eq⟩

/-- A finite image can be made permanent by adding a common suffix.
The final histories actually lie in the final image. -/
theorem residue (cov : Covers M s w xs) :
    ∃ b vs, Represents M s (w ++ b) vs ∧ Permanent M s vs ∧
      ∀ v ∈ vs, ∃ u, v = u ++ (w ++ b) := by
  obtain ⟨us,initial,real⟩ := histories cov
  suffices aux : ∀ (n : Nat) (a : List Q) (ys : List (List Q)), ys.length ≤ n →
      Represents M s (w ++ a) ys → (∀ v ∈ ys, ∃ u, v = u ++ (w ++ a)) →
      ∃ b vs, Represents M s (w ++ b) vs ∧ Permanent M s vs ∧
        ∀ v ∈ vs, ∃ u, v = u ++ (w ++ b) by
    exact aux us.length [] us (Nat.le_refl _) (by simpa using initial) (by simpa using real)
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro a ys sz cover reached
    by_cases ok : Permanent M s ys
    · exact ⟨a,ys,cover,ok,reached⟩
    obtain ⟨c,zs,short,sub,h⟩ := compress ok
    refine ih zs.length (Nat.lt_of_lt_of_le short sz) (a ++ c)
        (zs.map (· ++ c)) (by simp) ?_ ?_
    · intro u
      obtain ⟨y,hy,eq⟩ := cover u
      obtain ⟨z,hz,eq'⟩ := h y hy
      refine ⟨z ++ c,List.mem_map.mpr ⟨z,hz,rfl⟩,same_trans M ?_ eq'⟩
      have k := stable M eq c
      rw [← Return.append,← Return.append,List.append_assoc u (w ++ a) c,
          List.append_assoc w a c] at k
      exact k
    · intro v hv
      obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hv
      obtain ⟨u,rfl⟩ := reached z (sub hz)
      exact ⟨u,by simp⟩

theorem minimax (fin : FiniteImage M s) :
    ∃ a vs, Represents M s a vs ∧ Permanent M s vs ∧
      (∀ w xs, Covers M s w xs → vs.length ≤ xs.length) ∧
      (∀ us, Permanent M s us → us.length ≤ vs.length) := by
  obtain ⟨w,xs,cov⟩ := fin
  obtain ⟨b,vs,rep,per,_⟩ := residue cov
  refine ⟨_,vs,rep,per,fun v _ cover => upper cover (after_iff.mp per v),?_⟩
  intro us d
  simpa using upper (as_cover rep) (after_iff.mp d _)

theorem many (fin : FiniteImage M s) (k : Nat) :
    (∀ w, ∃ us, k ≤ us.length ∧ DistinctAfter M s w us) ↔
    ∃ us, k ≤ us.length ∧ Permanent M s us := by
  constructor
  · intro h
    obtain ⟨w,vs,cov,per,_⟩ := minimax fin
    obtain ⟨us,sz,distinct⟩ := h w
    exact ⟨vs,Nat.le_trans sz (by simpa using upper (as_cover cov) distinct),per⟩
  · rintro ⟨us,sz,d⟩ w
    exact ⟨us,sz,after_iff.mp d w⟩

theorem exchange (fin : FiniteImage M s) :
    (∀ w, ∃ u v, ¬ Same M (go M s (u ++ w)) (go M s (v ++ w))) ↔
    ∃ u v, ∀ w, ¬ Same M (go M s (u ++ w)) (go M s (v ++ w)) := by
  constructor
  · intro h
    have k : ∀ w, ∃ us, 2 ≤ us.length ∧ DistinctAfter M s w us := by
      intro w
      obtain ⟨u,v,ne⟩ := h w
      exact ⟨[u,v],by simp,by simpa [DistinctAfter] using ne⟩
    obtain ⟨us,sz,p⟩ := (many fin 2).mp k
    match us with
    | [] => simp at sz
    | [_] => simp at sz
    | u::v::_ => exact ⟨u,v,(apart_iff _ _).mp ((List.pairwise_cons.mp p).1 v List.mem_cons_self)⟩
  · rintro ⟨u,v,h⟩ w
    exact ⟨u,v,h w⟩

end ChangeQuestion.Residue
#print axioms ChangeQuestion.Residue.after_iff
#print axioms ChangeQuestion.Residue.upper
#print axioms ChangeQuestion.Residue.histories
#print axioms ChangeQuestion.Residue.as_cover
#print axioms ChangeQuestion.Residue.compress
#print axioms ChangeQuestion.Residue.residue
#print axioms ChangeQuestion.Residue.minimax
#print axioms ChangeQuestion.Residue.many
#print axioms ChangeQuestion.Residue.exchange
