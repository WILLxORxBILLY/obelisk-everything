import Probes
namespace Passage.Promise.Probes
set_option autoImplicit false
variable {k l b : Nat} {R : Type}

def active (a : Word b) (y : Word (k+1)) : Layout k b :=
  fun j => if a j then some y else none

theorem active_solution (a : Word b) (y u : Word (k+1)) (z : Word l)
    (on : ∃ j, a j = true) :
    Sat (text (active a y)) u z ↔ u = y := by
  constructor
  · intro h
    obtain ⟨j,hj⟩ := on
    funext i
    have mem : entry (l:=l) (some y) i ∈ text (active a y) := by
      apply List.mem_ofFn.mpr
      exact ⟨pos j i,by simp [div_pos,mod_pos,active,hj]⟩
    obtain ⟨p,m,e⟩ := h _ mem
    have eq : p = (.inl i, y i) := by simpa [entry] using m
    rw [eq] at e
    exact e
  · rintro rfl c m
    obtain ⟨i,rfl⟩ := List.mem_ofFn.mp m
    refine ⟨(.inl i.modNat,u i.modNat),?_,rfl⟩
    cases v : a i.divNat <;> cases p : u i.modNat <;> simp [active,entry,v,p]

theorem point (Q : CNF k l → R) (b : Nat)
    (miss : ¬ Full (fun x : Input k l => Q x.val) answer) :
    ∃ y, ∀ a : Word b, Q (text (active a y)) = Q (text (blank k b)) ↔
      ∀ j, a j = false := by
  have absent : ∃ y, ∀ x : Input k l, Q x.val = Q (text (blank k b)) → answer x ≠ y := by
    by_contra! h
    exact miss ⟨_,h⟩
  obtain ⟨y,h⟩ := absent
  refine ⟨y,fun a => ⟨?_,?_⟩⟩
  · intro eq
    by_contra! bad
    have on : ∃ j, a j = true := by simpa using bad
    let x : Input k l := ⟨text (active a y), y, ⟨fun _ => false,
      (active_solution _ _ _ _ on).mpr rfl⟩,by
        rintro u ⟨z,s⟩
        exact (active_solution _ _ _ _ on).mp s⟩
    exact h x eq (answer_eq _ ⟨fun _ => false,(active_solution _ _ _ _ on).mpr rfl⟩)
  · intro off
    rw [show active a y = blank k b from funext fun i => by simp [active,off,blank]]

#print axioms active_solution
#print axioms point
end Passage.Promise.Probes
