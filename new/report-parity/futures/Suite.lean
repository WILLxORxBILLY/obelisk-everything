import Eliminate
import Mask
import Probes

/-! One sign-sensitive gap. Fifty equality readings, one for each triple
in the list. Either the fixed prefix or its last actor alone suffices. -/
namespace Suite
open Turns Cross Signs SuiteData Eliminate
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 40000

def suffix (short : Bool) (t : Test) : List X :=
  let p : List X := [(false,edge 0 2),(false,edge 0 3),(false,edge 0 4)]
  let q := p.take t.depth
  if short then q.drop (q.length - 1) else q

theorem route (short : Bool) :
    ∀ t ∈ checks, Probes.project (suffix short t) (label t.a t.x t.y) = edge 0 1 := by
  have h : ∀ s : Bool, checks.all (fun t =>
      Probes.project (suffix s t) (label t.a t.x t.y) == edge 0 1) = true := by decide +kernel
  exact fun t ht => eq_of_beq (List.all_eq_true.mp (h short) t ht)

theorem costs :
    (checks.map (fun t => (suffix false t).length)).sum = 44 ∧
    (checks.map (fun t => (suffix true t).length)).sum = 28 := by decide +kernel

variable {c : Table} {O : Type}

theorem complete (o : Turns.Order c)
    (ok : ∀ t ∈ checks, error c t.a t.x t.y = false) : Full c := by
  obtain ⟨f,zero,lin,rep⟩ := Mask.represents c o
  have h : Vanish f rows := by
    intro u hu
    obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hu
    exact (rep t.x t.y t.a).trans (ok t ht)
  intro a x y
  rw [← rep]
  by_cases e : Signature.row x y a = 0
  · rw [e,zero]
  apply enough lin zero h
  apply List.mem_filter.mpr
  refine ⟨List.mem_flatMap.mpr ⟨x,List.mem_finRange _,?_⟩,by simp [e]⟩
  exact List.mem_flatMap.mpr ⟨y,List.mem_finRange _,List.mem_map.mpr ⟨a,List.mem_finRange _,rfl⟩⟩

def Passes (c : Table) (v : X → O) (short : Bool) :=
  ∀ t ∈ checks,
    let read := v ∘ Future.run (R c) (suffix short t)
    read (lhs c (false,t.a) (false,t.x) (false,t.y)) =
    read (rhs c (false,t.a) (false,t.x) (false,t.y))

theorem fifty (o : Turns.Order c) (v : X → O) (sensor : visible v (edge 0 1))
    (short : Bool) : Passes c v short ↔ Full c := by
  constructor
  · intro h
    apply complete o
    intro t ht
    let read := v ∘ Future.run (R c) (suffix short t)
    have sel : visible read (label t.a t.x t.y) := by
      unfold read
      rw [Probes.sees,route short t ht]
      exact sensor
    cases e : error c t.a t.x t.y with
    | false => rfl
    | true =>
      exact ((detected c read (false,t.a) (false,t.x) (false,t.y)).mpr
        ⟨sel,e⟩ (h t ht)).elim
  · intro full t _
    exact congrArg _ (Threshold.carries.mp full (false,t.a) (false,t.x) (false,t.y))

#print axioms route
#print axioms costs
#print axioms complete
#print axioms fifty
end Suite
