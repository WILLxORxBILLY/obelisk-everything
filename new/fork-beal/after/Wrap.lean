import Promise
import Mathlib.Data.Fintype.Pi

/- Recode the unique extendible word by any fixed Boolean table.
   The old prefix and every old completion move into the new suffix. -/
namespace Passage.Promise.Wrap
set_option autoImplicit false
variable {a b l : Nat}

def liftVar : Var a l → Fin (a+1+l) :=
  Sum.elim (Fin.castAdd l) (Fin.natAdd (a+1))

def old (F : CNF a l) : CNF b (a+1+l) :=
  F.map fun c => c.map fun v => (Sum.inr (liftVar v.1),v.2)

def left (u : Word (a+1+l)) : Word (a+1) := fun i => u (i.castAdd l)
def right (u : Word (a+1+l)) : Word l := fun j => u (j.natAdd (a+1))
def join (x : Word (a+1)) (z : Word l) : Word (a+1+l) :=
  Fin.addCases (motive:=fun _ => Bool) x z

theorem raised (F : CNF a l) (y : Word (b+1)) (u : Word (a+1+l)) :
    Sat (old F) y u ↔ Sat F (left u) (right u) := by
  have atVar (v : Var a l) : u (liftVar v) = Sum.elim (left u) (right u) v := by
    cases v <;> rfl
  constructor
  · intro h c hc
    obtain ⟨p,m,k⟩ := h _ (List.mem_map_of_mem (a:=c) (by exact hc))
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp m
    exact ⟨v,hv,(atVar v.1).symm.trans k⟩
  · intro h c hc
    obtain ⟨d,m,rfl⟩ := List.mem_map.mp hc
    obtain ⟨v,hv,s⟩ := h d m
    exact ⟨_,List.mem_map_of_mem hv,(atVar v.1).trans s⟩

/-- One clause for the implication that if the old prefix is x, the
    new j-th bit is h(x)_j. -/
def guard (h : Word (a+1) → Word (b+1)) (x : Word (a+1)) (j : Fin (b+1)) :
    Clause b (a+1+l) :=
  (.inl j,h x j) :: List.ofFn (fun i => (.inr (Fin.castAdd l i),!(x i)))

def words : (n : Nat) → List (Word n)
  | 0 => [fun _ => false]
  | n+1 => (words n).flatMap (fun x => [Fin.cons false x,Fin.cons true x])

theorem memWords {n : Nat} (x : Word n) : x ∈ words n := by
  induction n with
  | zero =>
    have e : x = fun _ => false := funext fun i => Fin.elim0 i
    simp [words,e]
  | succ n ih =>
    refine List.mem_flatMap.mpr ⟨Fin.tail x,ih _,?_⟩
    have t : Fin.cons (x 0) (Fin.tail x) = x := by
      funext j; cases j using Fin.cases <;> simp [Fin.tail]
    cases k : x 0 <;> rw [k] at t <;> simp [t]

def codebook (h : Word (a+1) → Word (b+1)) : CNF b (a+1+l) :=
  (words (a+1)).flatMap
    (fun x => List.ofFn (fun j => guard h x j))

theorem book (h : Word (a+1) → Word (b+1)) (y : Word (b+1)) (u : Word (a+1+l)) :
    Sat (codebook h) y u ↔ y = h (left u) := by
  constructor
  · intro p
    funext j
    have m : guard h (left u) j ∈ codebook (l:=l) h := by
      refine List.mem_flatMap.mpr ⟨left u,memWords _,List.mem_ofFn.mpr ⟨j,rfl⟩⟩
    obtain ⟨v,mem,e⟩ := p _ m
    rcases List.mem_cons.mp mem with rfl|t
    · exact e
    obtain ⟨i,rfl⟩ := List.mem_ofFn.mp t
    change left u i = !(left u i) at e
    cases k : left u i <;> simp [k] at e
  · intro e c m
    obtain ⟨x,_,m⟩ := List.mem_flatMap.mp m
    obtain ⟨j,rfl⟩ := List.mem_ofFn.mp m
    by_cases a : left u = x
    · exact ⟨_,List.mem_cons_self,(congrFun (e.trans (congrArg h a)) j)⟩
    · obtain ⟨i,t⟩ := Function.ne_iff.mp a
      exact ⟨_,List.mem_cons_of_mem _ (List.mem_ofFn.mpr ⟨i,rfl⟩),Bool.eq_not_of_ne t⟩

def recode (h : Word (a+1) → Word (b+1)) (F : CNF a l) : CNF b (a+1+l) :=
  old F ++ codebook h

theorem exactGraph (h : Word (a+1) → Word (b+1)) (F : CNF a l)
    (y : Word (b+1)) (u : Word (a+1+l)) :
    Sat (recode h F) y u ↔ Sat F (left u) (right u) ∧ y = h (left u) := by
  rw [← raised F y u,← book]
  simp only [recode,Sat,List.mem_append,or_imp,forall_and]

theorem image (h : Word (a+1) → Word (b+1)) (F : CNF a l) (y : Word (b+1)) :
    Extends (recode h F) y ↔ ∃ x, Extends F x ∧ y = h x := by
  constructor
  · rintro ⟨u,p⟩
    obtain ⟨p,e⟩ := (exactGraph h F y u).mp p
    exact ⟨_,⟨_,p⟩,e⟩
  · rintro ⟨x,⟨z,p⟩,e⟩
    refine ⟨join x z,(exactGraph ..).mpr ?_⟩
    have i : left (join x z) = x := by funext j; simp [left,join]
    have j : right (join x z) = z := by funext j; simp [right,join]
    rw [i,j]; exact ⟨p,e⟩

theorem valid (h : Word (a+1) → Word (b+1)) (F : Input a l) :
    Promised (recode h F.val) := by
  obtain ⟨x,p,u⟩ := F.property
  refine ⟨h x,(image ..).mpr ⟨x,p,rfl⟩,?_⟩
  intro y e
  obtain ⟨v,t,z⟩ := (image ..).mp e
  exact z.trans (congrArg h (u _ t))

def onInput (h : Word (a+1) → Word (b+1)) (F : Input a l) : Input b (a+1+l) :=
  ⟨recode h F.val,valid h F⟩

theorem word (h : Word (a+1) → Word (b+1)) (F : Input a l) :
    answer (onInput h F) = h (answer F) :=
  answer_eq _ ((image ..).mpr ⟨_,Classical.choose_spec F.property.exists,rfl⟩)

abbrev Domain (k : Nat) := Σ m : Nat, Input k m
noncomputable def Y (x : Domain a) := answer x.2
def pull (h : Word (a+1) → Word (b+1)) (x : Domain a) : Domain b :=
  ⟨_,onInput h x.2⟩

theorem transport (h : Word (a+1) → Word (b+1)) (x : Domain a) :
    Y (pull h x) = h (Y x) := word h x.2

#print axioms raised
#print axioms book
#print axioms exactGraph
#print axioms image
#print axioms valid
#print axioms transport
end Passage.Promise.Wrap
