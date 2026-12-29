import Stream
namespace Contacts
open OnlyThoseTwo OnlyThoseTwo.Thing
set_option autoImplicit false
variable {V A : Type} [DecidableEq A] {F : Frame V} {L : Law V}

def grid (xs ys : Rec V) := xs.flatMap fun u => ys.map (made u)

theorem grid_size (xs ys : Rec V) :
    (grid xs ys).length = xs.length * ys.length := by
  induction xs with
  | nil => simp [grid]
  | cons x xs ih => simp [grid] at *; rw [ih,Nat.succ_mul,Nat.add_comm]

theorem unique {xs ys : Rec V} (l : xs.Nodup) (r : ys.Nodup) : (grid xs ys).Nodup := by
  induction xs with
  | nil => exact .nil
  | cons x xs ih =>
    obtain ⟨ne,nd⟩ := List.nodup_cons.mp l
    change List.Pairwise _ (ys.map (made x) ++ grid xs ys)
    refine List.pairwise_append.mpr ⟨List.pairwise_map.mpr ?_,ih nd,?_⟩
    · exact r.imp fun h eq => h (made.inj eq).2
    · intro a m b n eq
      obtain ⟨v,_,rfl⟩ := List.mem_map.mp m
      obtain ⟨u,j,k⟩ := List.mem_flatMap.mp n
      obtain ⟨w,_,rfl⟩ := List.mem_map.mp k
      exact ne ((made.inj eq).1.symm ▸ j)

variable (c : Thing V → A) (r : Rec V) (x y : A)
def allPairs := grid (Stream.group c r x) (Stream.group c r y)
def letter : Thing V → Bool
  | start _ _ => false
  | made u v => decide (c u = x ∧ c v = y)

open Classical in
noncomputable def used (r : Rec V) (w : Thing V) := decide (w ∈ r)

noncomputable def available := (allPairs c r x y).filter fun w => !used r w

theorem inside (w : Thing V) :
    w ∈ allPairs c r x y ↔
      ∃ u ∈ r, ∃ v ∈ r, c u = x ∧ c v = y ∧ made u v = w := by
  simp only [allPairs,grid,Stream.group,List.mem_flatMap,List.mem_filter,List.mem_reverse,
    decide_eq_true_eq,List.mem_map]
  constructor
  · rintro ⟨u,⟨a,b⟩,v,⟨d,e⟩,f⟩
    exact ⟨u,a,v,d,b,e,f⟩
  · rintro ⟨u,a,v,d,b,e,f⟩
    exact ⟨u,⟨a,b⟩,v,⟨d,e⟩,f⟩

theorem allowed (two : OnlyTwo L) (mg : ByMeaning F L)
    (nn : NoNames F L) (act : Acts F L)
    (hit : ∀ u v, c u = x → c v = y → F.B (mean F u) (mean F v) = true)
    (u v : Thing V) :
    made u v ∈ available c r x y ↔ Allowed F L r u v ∧ c u = x ∧ c v = y := by
  simp only [available,List.mem_filter,inside,used,Bool.not_eq_true',decide_eq_false_iff_not]
  constructor
  · rintro ⟨⟨a,p,b,q,h,k,e⟩,s⟩
    cases e
    have t := hit u v h k
    exact ⟨⟨p,q,t,every_other F two mg nn act _ _ _ t,s⟩,h,k⟩
  · rintro ⟨⟨p,q,_,_,s⟩,h,k⟩
    exact ⟨⟨u,p,v,q,h,k,rfl⟩,s⟩

theorem count (nd : r.Nodup) (parents : ∀ u v, made u v ∈ r → u ∈ r ∧ v ∈ r) :
    (available c r x y).Nodup ∧
    (available c r x y).length + (r.filter (letter c x y)).length =
      (Stream.group c r x).length * (Stream.group c r y).length := by
  have g (a) : (Stream.group c r a).Nodup :=
    List.Pairwise.filter _ (List.pairwise_reverse.mpr (nd.imp fun h => Ne.symm h))
  have d : (allPairs c r x y).Nodup := unique (g x) (g y)
  have z : ((allPairs c r x y).filter (used r)).Perm (r.filter (letter c x y)) := by
    apply (List.perm_ext_iff_of_nodup (List.Pairwise.filter _ d) (List.Pairwise.filter _ nd)).mpr
    intro w
    simp only [List.mem_filter,inside,used,decide_eq_true_eq]
    constructor
    · rintro ⟨⟨u,_,v,_,h,k,rfl⟩,m⟩
      exact ⟨m,by simp [letter,h,k]⟩
    · rintro ⟨m,h⟩
      cases w with
      | start => cases h
      | made u v =>
        obtain ⟨a,b⟩ := parents u v m
        obtain ⟨i,j⟩ := of_decide_eq_true h
        exact ⟨⟨u,a,v,b,i,j,rfl⟩,m⟩
  refine ⟨List.Pairwise.filter _ d,?_⟩
  have e := (List.filter_append_perm (used r) (allPairs c r x y)).length_eq
  rw [List.length_append,z.length_eq,Nat.add_comm] at e
  exact e.trans (grid_size _ _)

#print axioms grid_size
#print axioms unique
#print axioms inside
#print axioms allowed
#print axioms count
end Contacts
