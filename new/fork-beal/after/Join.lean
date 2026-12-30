import Cap

/- Disjoint conjunction and one-bit projection for the same ordered CNFs.
   There is no test of the promise in either syntactic transformation. -/
namespace Passage.Promise.Packet
open Wrap Cap
set_option autoImplicit false

variable {m l : Nat}
abbrev Batch (m : Nat) := Σ l : Nat, Fin (m+1) → Input 0 l
noncomputable def bits (x : Batch m) : Alphabet m := fun i => answer (x.2 i) 0

def split (x : Domain m) : Batch m :=
  ⟨_,fun i => onInput (b:=0) (fun y _ => y i) x.2⟩

theorem split_bits (x : Domain m) : bits (split x) = Y x := by
  funext i
  simp [bits,split,word,Y]

def place (i : Fin (m+1)) : Var 0 l → Var m ((m+1)*l) :=
  Sum.elim (fun _ => .inl i) (fun j => .inr (finProdFinEquiv (i,j)))

def conjoin (F : Fin (m+1) → CNF 0 l) : CNF m ((m+1)*l) :=
  (List.finRange (m+1)).flatMap fun i =>
    (F i).map fun c => c.map fun v => (place i v.1,v.2)

def slice (z : Word ((m+1)*l)) (i : Fin (m+1)) : Word l :=
  fun j => z (finProdFinEquiv (i,j))

theorem allParts (F : Fin (m+1) → CNF 0 l) (y : Alphabet m) (z : Word ((m+1)*l)) :
    Sat (conjoin F) y z ↔ ∀ i, Sat (F i) (fun _ => y i) (slice z i) := by
  have eq (i : Fin (m+1)) (v : Var 0 l) :
      Sum.elim y z (place i v) = Sum.elim (fun _ => y i) (slice z i) v := by
    cases v <;> rfl
  constructor
  · intro h i c hc
    obtain ⟨a,ha,p⟩ := h _ (List.mem_flatMap.mpr
      ⟨i,by simp,List.mem_map_of_mem hc⟩)
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp ha
    exact ⟨v,hv,(eq i v.1).symm.trans p⟩
  · intro h c hc
    obtain ⟨i,_,hi⟩ := List.mem_flatMap.mp hc
    obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hi
    obtain ⟨v,hv,p⟩ := h i d hd
    exact ⟨_,List.mem_map_of_mem hv,(eq i v.1).trans p⟩

def combined (x : Batch m) := conjoin (fun i => (x.2 i).val)

theorem ext (x : Batch m) (y : Alphabet m) :
    Extends (combined x) y ↔ y = bits x := by
  constructor
  · rintro ⟨z,h⟩
    funext i
    have h' := (allParts ..).mp h i
    exact (congrFun (answer_eq (x.2 i) ⟨_,h'⟩) 0).symm
  · rintro rfl
    have ex (i) : ∃ z, Sat (x.2 i).val (answer (x.2 i)) z :=
      Classical.choose_spec (x.2 i).property.exists
    choose z hz using ex
    let u : Word ((m+1)*x.1) :=
      fun j => z (finProdFinEquiv.symm j).1 (finProdFinEquiv.symm j).2
    refine ⟨u,(allParts ..).mpr (fun i => ?_)⟩
    have a : slice u i = z i := by funext j; simp only [slice,u,Equiv.symm_apply_apply]
    have b : (fun _ : Fin 1 => bits x i) = answer (x.2 i) := by
      funext j
      rw [Subsingleton.elim j 0]
      rfl
    rw [a,b]
    exact hz i

def pack (x : Batch m) : Domain m :=
  ⟨_,combined x,bits x,(ext ..).mpr rfl,fun _ h => (ext ..).mp h⟩

theorem pack_bits (x : Batch m) : Y (pack x) = bits x :=
  answer_eq _ ((ext ..).mpr rfl)

#print axioms split_bits
#print axioms allParts
#print axioms ext
#print axioms pack_bits
end Passage.Promise.Packet
