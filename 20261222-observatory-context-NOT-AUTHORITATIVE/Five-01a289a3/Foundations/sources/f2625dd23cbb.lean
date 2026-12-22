import TwoBoundaryReadings

/-! Quotient by agreement on all word pairs. If two choices exist,
the single comparison C versus AB distinguishes all possible choices.
A third is impossible. The asymmetric control admits exactly one. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Privilege
open Joint Return Auxiliary Circuit.Routes
variable {m : Machine} {x : X} {c e : Kit} {A : Dec}

def Reading (m : Machine) (x : X) (A : Dec) (c : Kit) :=
  Legal A c ∧ CommonBit m x c
def Agree (c e : Kit) := ∀ u v, Equivalent c u v ↔ Equivalent e u v
def DirectAB (c : Kit) := Equivalent c [2] [0,1]

theorem rigid (p : SameLaw c) (q : SameLaw e) :
    Agree c e ↔ (DirectAB c ↔ DirectAB e) := by
  constructor
  · exact fun a => a _ _
  · obtain ⟨i,h⟩ := p
    obtain ⟨j,g⟩ := q
    intro k u v
    unfold DirectAB at k
    rw [h,g] at k
    have same : i = j := (by decide +kernel : ∀ i j,
      (project i (home [2]) = project i (home [0,1]) ↔
        project j (home [2]) = project j (home [0,1])) → i = j) _ _ k
    rw [h,g,same]

theorem distinguishing (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (r : Reuse m x)
    (u : Reading m x A c) (v : Reading m x A e) :
    Agree c e ↔ (DirectAB c ↔ DirectAB e) := by
  constructor
  · exact fun a => a _ _
  · intro h
    by_cases o : Options m x A
    · have reg := ((options_iff f hf d hd oddD i l ha r).mp o).1
      have ok := m.regular_iff.mpr reg
      obtain ⟨t,tab⟩ := available f hf d hd oddD i l ha
      have law {k : Kit} (s : Reading m x A k) : SameLaw k := by
        obtain ⟨z,p⟩ := (realizations tab).1 k s.1
        exact (Joint.exact p ok x ((shares_iff r p).mp s.2).1).1.mp s.2
      exact (rigid (law u) (law v)).mpr h
    · intro w z
      exact ⟨fun a => Classical.byContradiction fun b =>
        o ⟨c,e,u.1,v.1,u.2,v.2,w,z,a,b⟩,fun a => Classical.byContradiction fun b =>
        o ⟨e,c,v.1,u.1,v.2,u.2,w,z,a,b⟩⟩

theorem at_most_two (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (r : Reuse m x) {k : Kit}
    (u : Reading m x A c) (v : Reading m x A e) (w : Reading m x A k) :
    Agree c e ∨ Agree c k ∨ Agree e k := by
  rw [distinguishing f hf d hd oddD i l ha r u v,
      distinguishing f hf d hd oddD i l ha r u w,
      distinguishing f hf d hd oddD i l ha r v w]
  by_cases a : DirectAB c <;> by_cases b : DirectAB e <;> by_cases g : DirectAB k <;> simp [a,b,g]

theorem short_iff (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (oddD : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (r : Reuse m x) :
    (∃ c e, Reading m x A c ∧ Reading m x A e ∧ DirectAB c ∧ ¬ DirectAB e) ↔
      m.Regular ∧ Matches f twist := by
  rw [← options_iff f hf d hd oddD i l ha r]
  constructor
  · rintro ⟨c,e,u,v,h,k⟩
    exact ⟨c,e,u.1,v.1,u.2,v.2,[2],[0,1],h,k⟩
  · rintro ⟨c,e,a,b,h,k,w,z,p,n⟩
    have u : Reading m x A c := ⟨a,h⟩
    have v : Reading m x A e := ⟨b,k⟩
    have diff : ¬ (DirectAB c ↔ DirectAB e) := fun s =>
      n (((distinguishing f hf d hd oddD i l ha r u v).mpr s w z).mp p)
    by_cases y : DirectAB c
    · exact ⟨c,e,u,v,y,fun o => diff (iff_of_true y o)⟩
    · exact ⟨e,c,v,u,Classical.byContradiction fun o => diff (iff_of_false y o),y⟩

theorem exact_one (x : X) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Reading Control.machine x A c ∧
      Lone Control.machine x ∧ LoneRepeat c ∧ Aligned Control.machine x c ∧
      ∀ e, Reading Control.machine x A e → Agree c e := by
  obtain ⟨A,c,h,l,_,one,q⟩ := independent
  obtain ⟨⟨r,_,b,j,k⟩,_⟩ := q x
  have no : ¬ Options Control.machine x A := fun o => Control.failure.2
    (((options_iff zero controls.1 tt (by unfold Central; decide) (by decide) 0 0 h r).mp o).1)
  refine ⟨A,c,h,⟨l,b⟩,j,one,k,fun e v w z => ?_⟩
  exact ⟨fun a => Classical.byContradiction fun n => no ⟨c,e,l,v.1,b,v.2,w,z,a,n⟩,
    fun a => Classical.byContradiction fun n => no ⟨e,c,v.1,l,v.2,b,w,z,a,n⟩⟩

#print axioms rigid
#print axioms distinguishing
#print axioms at_most_two
#print axioms short_iff
#print axioms exact_one
end TwistStudy.Memory.Privilege
