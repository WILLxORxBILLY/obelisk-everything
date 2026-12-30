import Order
namespace Passage.Promise.Independent
open Wrap Cap Packet
set_option autoImplicit false
variable {l u m r k b : Nat} {R : Type}

/-- Extend just the suffix, retaining variable positions. -/
def extendVar (le : l ≤ u) : Var 0 l → Var 0 u :=
  Sum.elim Sum.inl (fun j => Sum.inr (Fin.castLE le j))

def extend (le : l ≤ u) (F : CNF 0 l) : CNF 0 u :=
  F.map (fun c => c.map (fun v => (extendVar le v.1,v.2)))

theorem assigns (le : l ≤ u) (F : CNF 0 l) (y : Word 1) (z : Word u) :
    Sat (extend le F) y z ↔ Sat F y (z ∘ Fin.castLE le) := by
  have eq (v : Var 0 l) :
      Sum.elim y z (extendVar le v) = Sum.elim y (z ∘ Fin.castLE le) v := by
    cases v <;> rfl
  constructor
  · intro h c hc
    obtain ⟨a,ha,p⟩ := h _ (List.mem_map_of_mem hc)
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp ha
    exact ⟨v,hv,(eq v.1).symm.trans p⟩
  · intro h c hc
    obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hc
    obtain ⟨v,hv,p⟩ := h d hd
    exact ⟨_,List.mem_map_of_mem hv,(eq v.1).trans p⟩

theorem ext (le : l ≤ u) (F : CNF 0 l) (y : Word 1) :
    Extends (extend le F) y ↔ Extends F y := by
  constructor
  · rintro ⟨z,h⟩
    exact ⟨_,(assigns ..).mp h⟩
  · rintro ⟨z,h⟩
    let t := Function.extend (Fin.castLE le) z (fun _ => false)
    have eq : t ∘ Fin.castLE le = z :=
      funext fun i => (Fin.castLE_injective le).extend_apply z (fun _ => false) i
    exact ⟨t,(assigns ..).mpr (eq.symm ▸ h)⟩

def pad (le : l ≤ u) (x : Input 0 l) : Input 0 u :=
  ⟨extend le x.val,by simpa only [Promised,ext] using x.property⟩

theorem padded (le : l ≤ u) (x : Input 0 l) :
    answer (pad le x) = answer x :=
  answer_eq _ ((ext ..).mpr (Classical.choose_spec x.property.exists))

abbrev Row (m : Nat) := Fin (m+1) → Domain 0
noncomputable def labels (x : Row m) : Alphabet m := fun i => Y (x i) 0

def align (x : Row r) : Batch r :=
  ⟨Finset.univ.sup (fun i => (x i).1),fun i =>
    pad (Finset.le_sup (f:=fun j => (x j).1) (Finset.mem_univ i)) (x i).2⟩

theorem alignment (x : Row r) : bits (align x) = labels x := by
  funext i
  simp only [bits,align,padded,labels,Y]

def array (P : Row r → R) (x : Row m) (f : Fin (r+1) → Fin (m+1)) := P (x ∘ f)

def Limit (P : Row r → R) (m c : Nat) :=
  ∀ g : Fin (c+1) → Row m, (∀ i j, array P (g i) = array P (g j)) →
    ¬ Function.Injective (fun i => labels (g i))

def test (r : Nat) (Q : Domain k → R) (z : Row r) := collect r Q (align z)

theorem independent (Q : Domain k → R) (limit : ¬ Big Q (r+2))
    (room : r+2 ≤ 2^(k+1)) (m : Nat) : Limit (test r Q) m (r+1) := by
  intro g same inj
  let v : Fin (r+2) ↪ Alphabet m := ⟨_,inj⟩
  obtain ⟨f,hf⟩ := project v
  obtain ⟨w⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card (Fin (r+2)) ≤ Fintype.card (Alphabet k) by
      rw [Fintype.card_fin,fits]; exact room)
  apply limit
  refine ⟨w,Cap.transfer Q (a:=r) ?_ w⟩
  refine ⟨⟨_,hf⟩,array (test r Q) (g 0) f,fun i =>
    ⟨Packet.pack (align (g i ∘ f)),congrFun (same i 0) f,?_⟩⟩
  exact (pack_bits _).trans (alignment _)

#print axioms assigns
#print axioms ext
#print axioms padded
#print axioms alignment
#print axioms independent
end Passage.Promise.Independent
