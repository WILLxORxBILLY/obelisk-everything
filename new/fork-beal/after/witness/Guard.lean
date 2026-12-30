import Fix
namespace Passage.Promise.Guard
open Fix
set_option autoImplicit false
variable {n : Nat}
abbrev Plain (n : Nat) := List (List (Fin n × Bool))
def Holds (G : Plain n) (u : Word n) : Prop :=
  ∀ c ∈ G, ∃ a ∈ c, u a.1 = a.2

def base (G : Plain n) : CNF 0 (n+1) :=
  [(.inl 0,true)] :: G.map (fun c =>
    (.inr 0,false) :: c.map (fun a => (.inr a.1.succ,a.2)))

def pin (b : Bool) : Clause 0 (n+1) := [(.inr 0,b)]

theorem spec (G : Plain n) (y : Word 1) (z : Word (n+1)) :
    Sat (base G) y z ↔ y 0 = true ∧ (z 0 = false ∨ Holds G (z ∘ Fin.succ)) := by
  constructor
  · intro h
    obtain ⟨a,ha,p⟩ := h [(.inl 0,true)] (by simp [base])
    obtain rfl := List.mem_singleton.mp ha
    refine ⟨p,or_iff_not_imp_left.mpr ?_⟩
    intro live c hc
    obtain ⟨v,hv,q⟩ := h _ (List.mem_cons_of_mem _ (List.mem_map_of_mem
      (f:=fun c : List (Fin n × Bool) => ((.inr 0,false) :: c.map
        (fun a => (.inr a.1.succ,a.2)) : Clause 0 (n+1))) hc))
    rcases List.mem_cons.mp hv with rfl|t
    · exact (live q).elim
    obtain ⟨w,m,rfl⟩ := List.mem_map.mp t
    exact ⟨w,m,q⟩
  · rintro ⟨p,q⟩ c hc
    rcases List.mem_cons.mp hc with rfl|h
    · exact ⟨(.inl 0,true),by simp,p⟩
    obtain ⟨d,m,rfl⟩ := List.mem_map.mp h
    rcases q with off|on
    · exact ⟨(.inr 0,false),by simp,off⟩
    obtain ⟨a,w,e⟩ := on d m
    exact ⟨_,List.mem_cons_of_mem _ (List.mem_map_of_mem w),e⟩

theorem known (G : Plain n) :
    Sat (base G) (fun _ => true) (fun _ => false) :=
  (spec ..).mpr ⟨rfl,Or.inl rfl⟩

def input (G : Plain n) : Input 0 (n+1) :=
  ⟨base G,fun _ => true,⟨_,known G⟩,by
    rintro y ⟨z,h⟩
    funext i
    rw [show i = 0 by omega]
    exact ((spec ..).mp h).1⟩

theorem value (G : Plain n) : answer (input G) = fun _ => true :=
  answer_eq _ ⟨_,known G⟩

theorem survival (G : Plain n) (b : Bool) :
    Promised (commit (base G) (pin b)) ↔ b = false ∨ ∃ u, Holds G u := by
  rw [show base G = (input G).val from rfl,pin,suffixUnit,value]
  constructor
  · rintro ⟨z,h,rfl⟩
    exact (((spec ..).mp h).2).imp_right fun t => ⟨_,t⟩
  · intro h
    obtain ⟨u,p⟩ : ∃ u : Word n, b = false ∨ Holds G u := by
      rcases h with e|⟨u,v⟩
      · exact ⟨fun _ => false,Or.inl e⟩
      · exact ⟨u,Or.inr v⟩
    refine ⟨Fin.cons b u,(spec ..).mpr ⟨rfl,?_⟩,by simp⟩
    simpa [Function.comp_def] using p

theorem forced (G : Plain n) (b : Bool) (h : Promised (commit (base G) (pin b))) :
    answer ⟨commit (base G) (pin b),h⟩ = fun _ => true :=
  (retained (input G) (pin b) h).trans (value G)

theorem length (G : Plain n) (b : Bool) :
    (commit (base G) (pin b)).length = G.length + 2 := by
  simp [commit,base,pin]

#print axioms spec
#print axioms known
#print axioms value
#print axioms survival
#print axioms forced
#print axioms length
end Passage.Promise.Guard
