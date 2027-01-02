import Profile

/-! The Eighteen Bits Theorem. On every subcollection of the nine
records, the two families of edges incident to double histories have
unique supports. All 18 bits on the six cycles are indispensable. -/
namespace ChangeQuestion.Bits
open Return Record Conflict Boundary Graph Overlap
set_option autoImplicit false

def Sub (E : Data I) := ∀ ⦃u i j b⦄, E u i j b → Nine u i j b
def Complete (E : Data I) := ∀ ⦃u i j b⦄, Nine u i j b → i ≠ j → E u i j b
def Exact (E : Data I) := ∀ u v, Apart E u v ↔ Apart Nine u v

variable {E : Data I} (sub : Sub E)
variable {i j k : I} (ij : i ≠ j) (jk : j ≠ k) (ik : i ≠ k)
include sub

theorem local_ok : ∀ u p q, E u p q true → ¬ E u p q false :=
  fun _ _ _ a b => consistent _ _ _ (sub a) (sub b)

theorem depth : Depth E 2 := by
  intro u p q b h
  cases sub h <;> simp

include ij jk ik
theorem entry {p q : I} (h : E [i,j] p q false) : p = k ∧ q = i := by
  have e := sub h
  cases e with
  | last a b c d f g =>
    exact ⟨only_name _ _ _ _ ik (Ne.symm jk) ij (Ne.symm f) (Ne.symm g),rfl⟩

theorem joined {u : Word} (h : Opposite E u [i,j]) :
    E u k i true ∧ E [i,j] k i false := by
  obtain ⟨p,q,⟨a,b⟩|⟨a,b⟩⟩ := h
  · obtain ⟨rfl,rfl⟩ := entry sub ij jk ik b
    exact ⟨a,b⟩
  · cases sub b

theorem side : Apart E [j] [i,j] ↔ E [j] k i true ∧ E [i,j] k i false := by
  have a : ¬ List.IsPrefix [j] [i,j] := by
    rintro ⟨w,h⟩
    exact ij (List.cons.inj h).1.symm
  have b : ¬ List.IsPrefix [i,j] [j] := by
    rintro ⟨w,h⟩
    exact ij (List.cons.inj h).1
  rw [incomparable_apart E (local_ok sub) a b]
  constructor
  · rintro ⟨w,o⟩
    have f := (bounds E (depth sub) o).2
    have h : w=[] := by
      simp only [List.length_append,List.length_cons,List.length_nil] at f
      exact List.length_eq_zero_iff.mp (by omega)
    subst w
    exact joined sub ij jk ik o
  · rintro ⟨a,b⟩
    exact ⟨[],k,i,.inl ⟨a,b⟩⟩

theorem second : Apart E [] [i,j] ↔ E [] k i true ∧ E [i,j] k i false := by
  refine (nested_apart E (local_ok sub) [] [i,j]).trans ?_
  constructor
  · rintro ⟨w,n,p,o⟩
    have f := (bounds E (depth sub) o).2
    simp only [List.length_append,power_length,List.length_cons,List.length_nil] at f
    obtain rfl : n=1 := by omega
    obtain rfl : w=[] := List.length_eq_zero_iff.mp (by omega)
    exact joined sub ij jk ik o
  · rintro ⟨a,b⟩
    exact ⟨[],1,by decide,k,i,.inl ⟨a,b⟩⟩

omit ij jk ik

theorem sufficient (all : Complete E) : Exact E := by
  intro u v
  rw [forced_by_data,forced_by_data]
  constructor
  · rintro ⟨w,t,p,q,h,a,b⟩
    exact ⟨w,t,p,q,h,sub a,sub b⟩
  · rintro ⟨w,t,p,q,h,a,b⟩
    have d : p ≠ q := by
      cases a <;> assumption
    exact ⟨w,t,p,q,h,all a d,all b d⟩

theorem necessary (a : Exact E) : Complete E := by
  intro u p q b h d
  cases h with
  | twice => contradiction
  | first i j k x y z =>
    exact ((second sub y z.symm x.symm).mp
      ((a _ _).mpr (direct (.second y)))).1
  | mid i j k x y z =>
    exact ((side sub z.symm x y.symm).mp
      ((a _ _).mpr (direct (.side z.symm)))).1
  | last i j k x y z =>
    exact ((second sub x y z).mp
      ((a _ _).mpr (direct (.second x)))).2

theorem criterion : Exact E ↔ Complete E := ⟨necessary sub,sufficient sub⟩

end ChangeQuestion.Bits
#print axioms ChangeQuestion.Bits.local_ok
#print axioms ChangeQuestion.Bits.depth
#print axioms ChangeQuestion.Bits.entry
#print axioms ChangeQuestion.Bits.joined
#print axioms ChangeQuestion.Bits.side
#print axioms ChangeQuestion.Bits.second
#print axioms ChangeQuestion.Bits.sufficient
#print axioms ChangeQuestion.Bits.necessary
#print axioms ChangeQuestion.Bits.criterion

namespace ChangeQuestion.Bits
open Return Record Conflict Boundary Graph Overlap
set_option autoImplicit false
variable {E : Data I} (sub : Sub E)

theorem contained {u v : Word} (a : Opposite E u v) (h : Sub E) : Opposite Nine u v := by
  obtain ⟨p,q,⟨x,y⟩|⟨x,y⟩⟩ := a
  · exact ⟨p,q,.inl ⟨h x,h y⟩⟩
  · exact ⟨p,q,.inr ⟨h x,h y⟩⟩

include sub in
theorem first (i : I) : Apart E [] [i] ↔ ∃ j, i ≠ j ∧ Apart E [j] [i,j] := by
  constructor
  · intro a
    obtain ⟨w,n,p,o⟩ := (nested_apart E (local_ok sub) [] [i]).mp a
    have f := (bounds E (depth sub) o).2
    simp only [List.length_append,power_length,List.length_cons,List.length_nil] at f
    have cases' : n=1 ∨ n=2 := by omega
    rcases cases' with rfl|rfl
    · change Opposite E w (i::w) at o
      rcases shape (contained o sub) with ⟨l,j,d,h,_⟩|⟨l,j,d,h,g⟩
      · obtain ⟨rfl,rfl⟩ := List.cons.inj h
        exact ⟨j,d,Overlap.forced E (move [j] [i,j] []) o⟩
      · simp [h] at g
    · obtain rfl : w=[] := List.length_eq_zero_iff.mp (by omega)
      change Opposite E [] [i,i] at o
      rcases shape (contained o sub) with ⟨l,j,d,h,_⟩|⟨l,j,d,h,_⟩
      · simp at h; exact (d (h.1.symm.trans h.2)).elim
      · contradiction
  · rintro ⟨j,_,sep⟩ ⟨T,M,s,h,r⟩
    exact sep ⟨T,M,s,h,stable M r [j]⟩

abbrev Cell := Word × I × I × Bool

def cycle (i j k : I) : List Cell :=
  [([],i,j,true),([i],j,k,true),([i,j],k,i,false)]

def entries : List Cell :=
  cycle 0 1 2 ++ cycle 0 2 1 ++ cycle 1 0 2 ++
  cycle 1 2 0 ++ cycle 2 0 1 ++ cycle 2 1 0

theorem counted : entries.length = 18 ∧ entries.Nodup := by decide +kernel

theorem included {i j k : I} (a : i ≠ j) (b : j ≠ k) (d : i ≠ k) :
    cycle i j k ⊆ entries := by
  have h : ∀ i j k : Fin 3, (i ≠ j ∧ j ≠ k ∧ i ≠ k) →
      (i=0 ∧ j=1 ∧ k=2) ∨ (i=0 ∧ j=2 ∧ k=1) ∨
      (i=1 ∧ j=0 ∧ k=2) ∨ (i=1 ∧ j=2 ∧ k=0) ∨
      (i=2 ∧ j=0 ∧ k=1) ∨ (i=2 ∧ j=1 ∧ k=0) := by
    have three : ∀ q : Fin 3, q=0 ∨ q=1 ∨ q=2 := by decide
    intro a b c h
    have x := three a
    have y := three b
    have z := three c
    grind
  intro e l
  simp only [entries,List.mem_append]
  rcases h i j k ⟨a,b,d⟩ with h|h|h|h|h|h <;> obtain ⟨rfl,rfl,rfl⟩ := h
  all_goals simp only [l,true_or,or_true]

theorem in_cycle {i j k : I} (a : i ≠ j) (b : j ≠ k) (d : i ≠ k)
    (c : Cell) (h : c ∈ cycle i j k) :
    Nine c.1 c.2.1 c.2.2.1 c.2.2.2 ∧ c.2.1 ≠ c.2.2.1 := by
  simp only [cycle,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl
  · exact ⟨.first i j k a b d,a⟩
  · exact ⟨.mid i j k a b d,b⟩
  · exact ⟨.last i j k a b d,d.symm⟩

theorem exactly_cells (u : Word) (p q : I) (b : Bool) :
    (u,p,q,b) ∈ entries ↔ Nine u p q b ∧ p ≠ q := by
  constructor
  · intro h
    simp only [entries,List.mem_append] at h
    rcases h with ((((a|a)|a)|a)|a)|a
    all_goals
      have e := in_cycle (by decide) (by decide) (by decide) _ a
      exact e
  · rintro ⟨h,d⟩
    cases h with
    | twice => contradiction
    | first _ _ _ a b c => exact included a b c (by simp [cycle])
    | mid _ _ _ a b c => exact included a b c (by simp [cycle])
    | last _ _ _ a b c => exact included a b c (by simp [cycle])

include sub in
theorem eighteen :
    Exact E ↔ ∀ u p q b, (u,p,q,b) ∈ entries → E u p q b := by
  rw [criterion sub]
  constructor
  · intro c u p q b h
    obtain ⟨a,d⟩ := (exactly_cells _ _ _ _).mp h
    exact c a d
  · intro h u p q b a d
    exact h u p q b ((exactly_cells _ _ _ _).mpr ⟨a,d⟩)

end ChangeQuestion.Bits
#print axioms ChangeQuestion.Bits.contained
#print axioms ChangeQuestion.Bits.first
#print axioms ChangeQuestion.Bits.counted
#print axioms ChangeQuestion.Bits.included
#print axioms ChangeQuestion.Bits.in_cycle
#print axioms ChangeQuestion.Bits.exactly_cells
#print axioms ChangeQuestion.Bits.eighteen

/-! The Twelve Choices Theorem. The six pairs of edges at the double
histories can be set independently. Those twelve bits determine all
unavoidable distinctions for any subset of the nine records. -/
namespace ChangeQuestion.Bits
open Boundary Graph Conflict Overlap
set_option autoImplicit false
variable {E F : Data I}

def choose (A B : I → I → Prop) : Data I :=
  fun u p q b => Nine u p q b ∧ match u with
    | [] => ∀ j, q ≠ j → j ≠ p → A q j
    | [j] => B q j
    | _ => True

theorem freedom (A B : I → I → Prop) :
    ∃ G : Data I, Sub G ∧ ∀ i j, i ≠ j →
      (Apart G [] [i,j] ↔ A i j) ∧ (Apart G [j] [i,j] ↔ B i j) := by
  have sub : Sub (choose A B) := fun _ _ _ _ h => h.1
  refine ⟨_,sub,?_⟩
  intro i j d
  obtain ⟨k,ik,jk⟩ := Three.spare (i:=i) (j:=j)
  rw [second sub d jk ik,side sub d jk ik]
  have last : choose A B [i,j] k i false := ⟨.last i j k d jk ik,trivial⟩
  constructor
  · constructor
    · exact fun h => h.1.2 j d jk
    · intro yes
      refine ⟨⟨.first k i j ik.symm d jk.symm,?_⟩,last⟩
      intro r f g
      rw [only_name i j k r d jk ik g f.symm]
      exact yes
  · exact ⟨fun h => h.1.2,fun yes => ⟨⟨.mid j k i jk ik.symm d.symm,yes⟩,last⟩⟩

theorem determines (s : Sub E) (t : Sub F)
    (h : ∀ i j, i ≠ j → (Apart E [] [i,j] ↔ Apart F [] [i,j]) ∧
      (Apart E [j] [i,j] ↔ Apart F [j] [i,j])) (u v : Word) :
    Apart E u v ↔ Apart F u v := by
  have pos {p q : Word} (a : Forward p q) : Apart E p q ↔ Apart F p q := by
    cases a with
    | first i =>
      rw [first s,first t]
      exact ⟨fun ⟨j,d,b⟩ => ⟨j,d,(h i j d).2.mp b⟩,fun ⟨j,d,b⟩ => ⟨j,d,(h i j d).2.mpr b⟩⟩
    | second d => exact (h _ _ d).1
    | side d => exact (h _ _ d).2
  by_cases a : Edge u v
  · rcases a with a|a
    · exact pos a
    · exact ⟨fun d => apart_reverse _ ((pos a).mp (apart_reverse _ d)),
        fun d => apart_reverse _ ((pos a).mpr (apart_reverse _ d))⟩
  have missing : ¬ Apart Nine u v := mt (exactly _ _).mp a
  have no {G : Data I} (sub : Sub G) : ¬ Apart G u v := by
    intro e
    obtain ⟨p,q,i,j,c,d,f⟩ := (forced_by_data _ _ _).mp e
    exact missing ((forced_by_data Nine _ _).mpr ⟨p,q,i,j,c,sub d,sub f⟩)
  exact iff_of_false (no s) (no t)

end ChangeQuestion.Bits
#print axioms ChangeQuestion.Bits.freedom
#print axioms ChangeQuestion.Bits.determines
