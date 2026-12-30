import Promise

/- A commitment is a list of signed positions, each appended as a separate
   unit clause. Distinguish supporting each position and supporting them all. -/
namespace Passage.Promise.Fix
set_option autoImplicit false
variable {k l : Nat}

def commit (F : CNF k l) (U : Clause k l) : CNF k l :=
  F ++ U.map (fun a => [a])

def Agrees (U : Clause k l) (y : Word (k+1)) (z : Word l) : Prop :=
  ∀ a ∈ U, Sum.elim y z a.1 = a.2

theorem compose (F : CNF k l) (U V : Clause k l) :
    commit (commit F U) V = commit F (U ++ V) := by
  simp [commit]

theorem semantics (F : CNF k l) (U : Clause k l) (y : Word (k+1)) (z : Word l) :
    Sat (commit F U) y z ↔ Sat F y z ∧ Agrees U y z := by
  constructor
  · intro h
    refine ⟨fun c m => h c (List.mem_append_left _ m), ?_⟩
    intro a m
    obtain ⟨v,p,e⟩ := h [a] (List.mem_append_right _ (List.mem_map.mpr ⟨a,m,rfl⟩))
    obtain rfl := List.mem_singleton.mp p
    exact e
  · rintro ⟨s,t⟩ c h
    rcases List.mem_append.mp h with m | m
    · exact s c m
    · obtain ⟨a,n,rfl⟩ := List.mem_map.mp m
      exact ⟨a,List.mem_singleton.mpr rfl,t a n⟩

theorem preserves (x : Input k l) (U : Clause k l) :
    Promised (commit x.val U) ↔
      ∃ z, Sat x.val (answer x) z ∧ Agrees U (answer x) z := by
  constructor
  · rintro ⟨y,⟨z,h⟩,_⟩
    obtain ⟨p,q⟩ := (semantics ..).mp h
    rw [answer_eq x ⟨z,p⟩]
    exact ⟨z,p,q⟩
  · rintro ⟨z,s,t⟩
    refine ⟨answer x, ⟨z,(semantics ..).mpr ⟨s,t⟩⟩, ?_⟩
    rintro y ⟨w,h⟩
    exact (answer_eq x ⟨w,((semantics ..).mp h).1⟩).symm

theorem retained (x : Input k l) (U : Clause k l) (h : Promised (commit x.val U)) :
    answer ⟨commit x.val U,h⟩ = answer x := by
  obtain ⟨z,s,t⟩ := (preserves x U).mp h
  exact answer_eq _ ⟨z,(semantics ..).mpr ⟨s,t⟩⟩

theorem prefixUnit (x : Input k l) (i : Fin (k+1)) (b : Bool) :
    Promised (commit x.val [(.inl i,b)]) ↔ answer x i = b := by
  rw [preserves]
  constructor
  · rintro ⟨_,_,a⟩
    exact a (.inl i,b) (by simp)
  · intro h
    obtain ⟨z,s⟩ := Classical.choose_spec x.property.exists
    exact ⟨z,s,by simpa [Agrees] using h⟩

theorem suffixUnit (x : Input k l) (i : Fin l) (b : Bool) :
    Promised (commit x.val [(.inr i,b)]) ↔
      ∃ z, Sat x.val (answer x) z ∧ z i = b := by
  simp [preserves,Agrees]

theorem suffixBranches (x : Input k l) (i : Fin l) :
    Promised (commit x.val [(.inr i,false)]) ∨
    Promised (commit x.val [(.inr i,true)]) := by
  rw [suffixUnit,suffixUnit]
  obtain ⟨z,s⟩ := Classical.choose_spec x.property.exists
  cases e : z i
  · exact Or.inl ⟨z,s,e⟩
  · exact Or.inr ⟨z,s,e⟩

def suffix (z : Word l) : Clause k l := List.ofFn fun i => (.inr i,z i)

theorem complete (x : Input k l) (z : Word l) :
    Promised (commit x.val (suffix z)) ↔ Sat x.val (answer x) z := by
  rw [preserves]
  constructor
  · rintro ⟨w,h,t⟩
    have eq : w = z := funext fun i =>
      t (.inr i,z i) (List.mem_ofFn.mpr ⟨i,rfl⟩)
    exact eq ▸ h
  · intro h
    refine ⟨z,h,?_⟩
    intro a m
    obtain ⟨i,rfl⟩ := List.mem_ofFn.mp m
    rfl

#print axioms compose
#print axioms semantics
#print axioms preserves
#print axioms retained
#print axioms prefixUnit
#print axioms suffixUnit
#print axioms suffixBranches
#print axioms complete

/-- A positive prefix unit and one positive disjunction on the entire suffix. -/
def fork (l : Nat) : CNF 0 l :=
  [[(.inl 0,true)],List.ofFn fun i => (.inr i,true)]

def off (S : List (Fin l)) : Clause 0 l := S.map fun i => (.inr i,false)

theorem fixture (S : List (Fin l)) (y : Word 1) (z : Word l) :
    Sat (commit (fork l) (off S)) y z ↔
      y 0 = true ∧ (∃ i, z i = true) ∧ ∀ i ∈ S, z i = false := by
  rw [semantics]
  simp [fork,Sat,Agrees,off,List.mem_ofFn,and_assoc]

theorem sharp (S : List (Fin l)) :
    Promised (commit (fork l) (off S)) ↔ ∃ i : Fin l, i ∉ S := by
  constructor
  · rintro ⟨y,⟨z,h⟩,_⟩
    obtain ⟨_,⟨i,e⟩,zero⟩ := (fixture ..).mp h
    exact ⟨i,fun m => (by decide : true ≠ false) (e.symm.trans (zero i m))⟩
  · rintro ⟨i,m⟩
    refine ⟨fun _ => true,⟨fun j => decide (j = i),(fixture ..).mpr ?_⟩,?_⟩
    · refine ⟨rfl,⟨i,by simp⟩,?_⟩
      intro j u
      have h : j ≠ i := fun e => m (e ▸ u)
      simpa using h
    · rintro y ⟨z,h⟩
      funext j
      have e : j = 0 := by omega
      rw [e]
      exact ((fixture ..).mp h).1

theorem conflict :
    Promised (fork 2) ∧
    Promised (commit (fork 2) (off [0])) ∧
    Promised (commit (fork 2) (off [1])) ∧
    ¬Promised (commit (fork 2) (off [0,1])) := by
  have h := (sharp (l:=2) []).mpr ⟨0,by simp⟩
  refine ⟨by simpa [commit,off] using h,
    (sharp _).mpr ⟨1,by decide⟩,(sharp _).mpr ⟨0,by decide⟩,?_⟩
  rw [sharp]
  decide

#print axioms fixture
#print axioms sharp
#print axioms conflict

open Finset
open scoped Classical

/-- Count suffix completions by the nonempty set of true, unfixed variables.
    Repeating a unit adds syntax but changes no witness. -/
theorem count (S : List (Fin l)) :
    (univ.filter fun z : Word l =>
      Sat (commit (fork l) (off S)) (fun _ => true) z).card =
      2 ^ (l - S.toFinset.card) - 1 := by
  let free := (univ : Finset (Fin l)) \ S.toFinset
  let supp (z : Word l) := univ.filter fun i => z i = true
  let bits (T : Finset (Fin l)) : Word l := fun i => decide (i ∈ T)
  have sz : (free.powerset.erase ∅).card = 2 ^ (l - S.toFinset.card) - 1 := by
    rw [card_erase_of_mem (by simp),card_powerset]
    simp [free,card_sdiff_of_subset (subset_univ _)]
  rw [← sz]
  apply card_bij' (fun z _ => supp z) (fun T _ => bits T)
  · intro z hz
    obtain ⟨_,⟨i,on⟩,offAt⟩ := (fixture ..).mp (mem_filter.mp hz).2
    refine mem_erase.mpr ⟨nonempty_iff_ne_empty.mp ⟨i,by simp [supp,on]⟩,mem_powerset.mpr ?_⟩
    intro j m
    refine mem_sdiff.mpr ⟨mem_univ _,?_⟩
    intro c
    have e := offAt j (List.mem_toFinset.mp c)
    simp [supp,e] at m
  · intro T hT
    obtain ⟨ne,sub⟩ := mem_erase.mp hT
    obtain ⟨i,p⟩ := nonempty_iff_ne_empty.mpr ne
    refine mem_filter.mpr ⟨mem_univ _,(fixture ..).mpr ⟨rfl,⟨i,by simp [bits,p]⟩,?_⟩⟩
    intro j u
    have e : j ∉ T := fun m =>
      (mem_sdiff.mp (mem_powerset.mp sub m)).2 (List.mem_toFinset.mpr u)
    simp [bits,e]
  · intro z _
    funext i
    simp [bits,supp]
  · intro T _
    ext i
    simp [bits,supp]

#print axioms count

/-- One positive clause per specified obstruction to setting positions false. -/
def diagram (E : List (List (Fin l))) : CNF 0 l :=
  [(.inl 0,true)] :: E.map fun e => e.map fun i => (.inr i,true)

theorem survives (E : List (List (Fin l))) (S : List (Fin l)) :
    Promised (commit (diagram E) (off S)) ↔
      ∀ e ∈ E, ∃ i ∈ e, i ∉ S := by
  have spec (y : Word 1) (z : Word l) :
      Sat (commit (diagram E) (off S)) y z ↔
        y 0 = true ∧ (∀ e ∈ E, ∃ i ∈ e, z i = true) ∧ ∀ i ∈ S, z i = false := by
    rw [semantics]
    simp [diagram,Sat,Agrees,off,and_assoc]
  constructor
  · rintro ⟨y,⟨z,h⟩,_⟩ e m
    obtain ⟨_,p,q⟩ := (spec y z).mp h
    obtain ⟨i,u,v⟩ := p e m
    exact ⟨i,u,fun c => (by decide : true ≠ false) (v.symm.trans (q i c))⟩
  · intro h
    refine ⟨fun _ => true,⟨fun i => decide (i ∉ S),(spec ..).mpr ?_⟩,?_⟩
    · simpa using h
    · rintro y ⟨z,hy⟩
      funext j
      have e : j = 0 := by omega
      rw [e]
      exact ((spec ..).mp hy).1

/-- Every downward closed family containing the empty set occurs on a
    promised one-bit CNF. Explicitly listing all forbidden sets can be large. -/
theorem realization (P : Finset (Fin l) → Prop) (base : P ∅)
    (down : ∀ s t, s ⊆ t → P t → P s) :
    ∃ x : Input 0 l, ∀ S : List (Fin l),
      Promised (commit x.val (off S)) ↔ P S.toFinset := by
  let E := (univ.filter fun s : Finset (Fin l) => ¬P s).toList.map Finset.toList
  have eq (S : List (Fin l)) : Promised (commit (diagram E) (off S)) ↔ P S.toFinset := by
    rw [survives]
    constructor
    · intro h
      by_contra miss
      have m : S.toFinset.toList ∈ E :=
        List.mem_map.mpr ⟨S.toFinset,by simp [miss],rfl⟩
      obtain ⟨i,p,q⟩ := h _ m
      exact q (by simpa using p)
    · intro h e m
      obtain ⟨s,u,rfl⟩ := List.mem_map.mp m
      have fail : ¬P s := by simpa using u
      by_contra miss
      apply fail
      apply down s S.toFinset _ h
      intro i p
      by_contra n
      exact miss ⟨i,by simpa using p,by simpa using n⟩
  have ok := (eq []).mpr (by simpa using base)
  exact ⟨⟨diagram E,by simpa [commit,off] using ok⟩,eq⟩

#print axioms survives
#print axioms realization

theorem classification (P : Finset (Fin l) → Prop) :
    (∃ x : Input 0 l, ∀ S : List (Fin l),
      Promised (commit x.val (off S)) ↔ P S.toFinset) ↔
    P ∅ ∧ ∀ s t, s ⊆ t → P t → P s := by
  constructor
  · rintro ⟨x,h⟩
    constructor
    · simpa using (h []).mp (by simpa [commit,off] using x.property)
    · intro s t sub pt
      obtain ⟨z,sat,m⟩ := (preserves x _).mp ((h t.toList).mpr (by simpa using pt))
      have ok : Promised (commit x.val (off s.toList)) := by
        refine (preserves x _).mpr ⟨z,sat,?_⟩
        intro a p
        obtain ⟨i,u,rfl⟩ := List.mem_map.mp p
        exact m _ (List.mem_map.mpr ⟨i,by simpa using sub (Finset.mem_toList.mp u),rfl⟩)
      simpa using (h s.toList).mp ok
  · exact fun ⟨base,down⟩ => realization P base down

#print axioms classification
end Passage.Promise.Fix
