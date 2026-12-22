import Factor
import Local

/-! No replay law, stationarity law, state bound or inverses are
assumed in the classification. Histories can be concatenated. -/
namespace ChangeQuestion.Cut
open Return Triangle Factor
set_option autoImplicit false
variable {Q S : Type} {M : Machine Q S} {s : S}
abbrev Test (Q : Type) := List Q → List Q → Bool

def Preserved (D : Test Q) := ∀ u v w, D (u ++ w) (v ++ w) = D u v
def make (f : Q → Bool) (u v : List Q) := xor (parity f u) (parity f v)
def readable (M : Machine Q S) (s : S) (f : Q → Bool) :=
  ∀ u v, Record.Same M (go M s u) (go M s v) → parity f u = parity f v
def Law (M : Machine Q S) (s : S) (D : Test Q) :=
  Binary D ∧ Preserved D ∧ Observable M s D

theorem classify (D : Test Q) :
    Binary D ∧ Preserved D ↔ ∃ f, D = make f := by
  constructor
  · rintro ⟨binary,inv⟩
    let f := fun i => D [] [i]
    have sum (u : List Q) : D [] u = parity f u := by
      induction u with
      | nil =>
        have e := binary [] [] []
        rw [Bool.xor_self] at e
        exact e.symm
      | cons i u ih =>
        have e : D u (i::u) = D [] [i] := inv [] [i] u
        rw [← binary [] u (i::u),e,ih,parity,Bool.xor_comm]
    refine ⟨f,?_⟩
    funext u v
    have eq := binary [] u v
    rw [sum,sum] at eq
    rw [make,← eq]
    simp
  · rintro ⟨f,rfl⟩
    refine ⟨(binary_iff _).mpr ⟨parity f,fun _ _ => rfl⟩,?_⟩
    intro u v w
    rw [make,make,parity_append,parity_append]
    cases parity f u <;> cases parity f v <;> cases parity f w <;> rfl

theorem unique (f : Q → Bool) (i : Q) : make f [] [i] = f i := by simp [make,parity]

theorem criterion (D : Test Q) : Law M s D ↔ ∃ f, readable M s f ∧ D = make f := by
  constructor
  · rintro ⟨p,q,obs⟩
    obtain ⟨f,rfl⟩ := (classify D).mp ⟨p,q⟩
    refine ⟨f,fun u v same => ?_,rfl⟩
    simpa [make,parity] using obs [] u [] v (Record.same_refl M _) same
  · rintro ⟨f,h,rfl⟩
    have laws := (classify (make f)).mpr ⟨f,rfl⟩
    exact ⟨laws.1,laws.2,fun u v a b p q => by rw [make,make,h u a p,h v b q]⟩

def Linked (M : Machine Q S) (s : S) (a b : List Q) :=
  ∀ D, Law M s D → ∀ u v, D (u ++ a) (v ++ b) = D u v

theorem linked_iff (a b : List Q) :
    Linked M s a b ↔ ∀ f, readable M s f → parity f a = parity f b := by
  constructor
  · intro h f ok
    have e := h (make f) ((criterion _).mpr ⟨f,ok,rfl⟩) [] []
    simp [make,parity] at e
    exact e
  · intro eq D law u v
    obtain ⟨f,h,rfl⟩ := (criterion D).mp law
    rw [make,make,parity_append,parity_append,eq f h]
    cases parity f u <;> cases parity f v <;> cases parity f b <;> rfl

def Separates (M : Machine Q S) (s : S) :=
  ∀ a b, Linked M s a b → Record.Same M (go M s a) (go M s b)

theorem complete (h : LocalLaw.Four M s) : Separates M s := by
  intro a b same
  apply (LocalLaw.future_iff h a b).mpr
  have add := LocalLaw.four_iff.mp h
  intro i j
  have ok : readable M s (fun q => LocalLaw.inc M s q i j) := by
    intro w v eq
    have x := (LocalLaw.future_iff h w v).mp eq i j
    rw [add w,add v] at x
    exact Bool.xor_right_inj.mp x
  rw [add a,add b,(linked_iff a b).mp same _ ok]

theorem shared_iff (h : Separates M s) (a b : List Q) :
    Linked M s a b ↔ Record.Same M (go M s a) (go M s b) :=
  ⟨h a b,fun e => (linked_iff a b).mpr fun _ read => read a b e⟩

theorem shared_replay (st : Stable M s) (co : Coherent M s) (a b : List Q) :
    Linked M s a b ↔ ∃ c : Bool, ∀ j, column (outer M s) a j = xor (column (outer M s) b j) c := by
  rw [shared_iff (complete (LocalLaw.triangle_forces_four st co)),future st co,gauge]

/-- If the conserved binary tests distinguish all observable futures,
replay follows for all prefixes, in any order with the same parity. -/
theorem inevitable (h : Separates M s) (u w : List Q) :
    Record.Same M (go M s (u ++ w ++ w)) (go M s u) := by
  apply h
  rw [linked_iff]
  intro f _
  simp [parity_append]

/-- Even without any separation hypothesis a double word is invisible
to every conserved binary test. -/
theorem double (M : Machine Q S) (s : S) (u w : List Q) : Linked M s (u ++ w ++ w) u := by
  rw [linked_iff]
  intro f _
  simp [parity_append]

end ChangeQuestion.Cut
#print axioms ChangeQuestion.Cut.classify
#print axioms ChangeQuestion.Cut.unique
#print axioms ChangeQuestion.Cut.criterion
#print axioms ChangeQuestion.Cut.linked_iff
#print axioms ChangeQuestion.Cut.complete
#print axioms ChangeQuestion.Cut.shared_iff
#print axioms ChangeQuestion.Cut.shared_replay
#print axioms ChangeQuestion.Cut.inevitable
#print axioms ChangeQuestion.Cut.double
