import Guard

namespace Passage.Promise.Mask
open Guard Fix
set_option autoImplicit false
variable {n d : Nat}

/-- Append z, a positive unit and one signed disjunction on z. -/
def lift (G : Plain n) : Plain (n+1) :=
  G.map fun c => c.map fun a => (a.1.castSucc, a.2)

def gate (G : Plain n) (a : Word d) : Plain (n+1) :=
  lift G ++ [[(Fin.last n,true)], List.ofFn (fun i => (Fin.last n,a i))]

def Live (G : Plain n) := ∃ u, Holds G u

theorem lift_ok (G : Plain n) (u : Word (n+1)) :
    Holds (lift G) u ↔ Holds G (u ∘ Fin.castSucc) := by
  constructor
  · intro h c hc
    obtain ⟨w,m,p⟩ := h _ (List.mem_map_of_mem (f:=fun c : List (Fin n × Bool) =>
      c.map fun a => (a.1.castSucc,a.2)) hc)
    obtain ⟨v,q,rfl⟩ := List.mem_map.mp m
    exact ⟨v,q,p⟩
  · intro h c hc
    obtain ⟨v,q,rfl⟩ := List.mem_map.mp hc
    obtain ⟨w,m,p⟩ := h v q
    exact ⟨_,List.mem_map_of_mem (f:=fun a : Fin n × Bool => (a.1.castSucc,a.2)) m,p⟩

theorem on (G : Plain n) (a : Word d) (u : Word (n+1)) :
    Holds (gate G a) u ↔ Holds G (u ∘ Fin.castSucc) ∧
      u (Fin.last n) = true ∧ ∃ i, a i = true := by
  rw [← lift_ok]
  constructor
  · intro h
    obtain ⟨v,m,p⟩ := h [(Fin.last n,true)] (by simp [gate])
    obtain rfl := List.mem_singleton.mp m
    obtain ⟨x,m,q⟩ := h (List.ofFn fun i => (Fin.last n,a i)) (by simp [gate])
    obtain ⟨i,rfl⟩ := List.mem_ofFn.mp m
    exact ⟨fun c hc => h c (List.mem_append_left _ hc),p,i,q.symm.trans p⟩
  · rintro ⟨h,p,i,q⟩ c hc
    rcases List.mem_append.mp hc with l | r
    · exact h c l
    rcases List.mem_cons.mp r with rfl|r
    · exact ⟨_,List.mem_singleton_self _,p⟩
    obtain rfl := List.mem_singleton.mp r
    exact ⟨_,List.mem_ofFn.mpr ⟨i,rfl⟩,p.trans q.symm⟩

theorem live_gate (G : Plain n) (a : Word d) :
    Live (gate G a) ↔ Live G ∧ ∃ i, a i = true := by
  constructor
  · rintro ⟨u,h⟩
    have ok := (on G a u).mp h
    exact ⟨⟨_,ok.1⟩,ok.2.2⟩
  · rintro ⟨⟨u,h⟩,p⟩
    refine ⟨Fin.snoc u true,(on ..).mpr ⟨?_,by simp,p⟩⟩
    simpa [Function.comp_def] using h

theorem commit_iff (G : Plain n) (a : Word d) :
    Promised (commit (base (gate G a)) (pin true)) ↔ Live G ∧ ∃ i, a i = true := by
  rw [survival,← live_gate]
  simp [Live]

theorem invisible {G : Plain n} (dead : ¬ Live G) (a : Word d)
    (y : Word 1) (z : Word (n+1+1)) :
    Sat (base (gate G a)) y z ↔ y 0 = true ∧ z 0 = false := by
  have imp : ¬ Holds (gate G a) (z ∘ Fin.succ) :=
    fun h => dead ((live_gate G a).mp ⟨_,h⟩).1
  simp [spec,imp]

theorem failed {G : Plain n} (dead : ¬ Live G) (a : Word d)
    (y : Word 1) (z : Word (n+1+1)) :
    ¬ Sat (commit (base (gate G a)) (pin true)) y z := by
  intro h
  have p := (semantics ..).mp h
  have t := (invisible dead a y z).mp p.1
  have q : z 0 = true := p.2 (.inr 0,true) (by simp [pin])
  simp [q] at t

#print axioms lift_ok
#print axioms on
#print axioms live_gate
#print axioms commit_iff
#print axioms invisible
#print axioms failed
end Passage.Promise.Mask
