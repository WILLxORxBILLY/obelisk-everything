import HiddenValue

/-! With a local change of basis, the same words that write the
record also read its value. No new coupling to the fields is used. -/
namespace TwistStudy.Memory.Auxiliary.Back
open Joint Return
variable {m : Machine} {c : Kit} {t : Bool} {s : Send} {d : Update} {x : X} {b : Bool}

-- A field relabelling after the controlled flip gives the actual
-- permutation of the pair of records. Thus these plans include all
-- the original commands, including their action on field coherences.
def relabel (m : Machine) (w : Path) : FieldMap X where
  op Y i j := Y (undo m w i) (undo m w j)
  additive _ _ := rfl

theorem command (m : Machine) (form : Toggles d) (w : Path) (ρ : JointState X) :
    pull m d w ρ = act (relabel m w) (controlled (toggleAt m d w) ρ) := by
  funext i j r k
  simp only [pull,toggle_word m form,act,relabel,controlled,shift]

-- H D Hᵀ, with H the normalized two-point Fourier transform.
-- The density map is rational even though the amplitude scale is not.
def fourier (D : Block) : Block := fun i j =>
  (D false false + (if j then -D false true else D false true) +
    (if i then -D true false else D true false) +
    (if i = j then D true true else -D true true)) / 2

def mix : Local where
  op := fourier
  linear D E := by
    funext i j; cases i <;> cases j <;> simp [fourier,add] <;> grind
  scalar r D := by
    funext i j; cases i <;> cases j <;> simp [fourier,scale] <;> grind
  trans D := by
    funext i j; cases i <;> cases j <;> simp [fourier,transpose] <;> grind
  norm D := by simp [trace,fourier]; grind

theorem mix_twice (D : Block) : mix.op (mix.op D) = D := by
  funext i j; cases i <;> cases j <;> simp [mix,fourier] <;> grind

theorem mix_basis : mix.op (basis false) = even ∧ mix.op (basis true) = odd := by
  constructor <;> funext i j <;> cases i <;> cases j <;> decide +kernel

theorem forced_response (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (res : Resolved m x c (feed m x d b)) (y : X) :
    ∃ w ∈ sample, y ≠ Joint.actual m y w ∧
      test m d y w even = 1 ∧ test m d y w odd = 0 ∧
      (∀ r, test m d y w (basis r) = 1/2) ∧
      (∀ r, test m d y w (mix.op (basis r)) = if r then 0 else 1) := by
  obtain ⟨w,h,e⟩ := hit p a bad ok res y
  have f := fringe ok (must_read p a bad ok d b res).2.1 y w e
  refine ⟨w,h,distinct _ _ _ _ e,?_⟩
  simp only [f]
  decide +kernel

-- One use of a local operation followed by a single tested block,
-- versus arbitrarily many uses in a field-controlled protocol.
def VisibleValue (L : Local) := ∃ (Y : Matrix X) (plan : Plan X),
  observeAll L (product Y (basis false)) plan ≠ observeAll L (product Y (basis true)) plan

theorem local_iff (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (res : Resolved m x c (feed m x d b)) (y : X) (L : Local) :
    (VisibleValue L ↔ ReadsValue L) ∧
    (ReadsValue L ↔ ∃ w ∈ sample, y ≠ Joint.actual m y w ∧
      test m d y w (L.op (basis false)) ≠ test m d y w (L.op (basis true))) := by
  have form := (must_read p a bad ok d b res).2.1
  have one (h : ReadsValue L) : ∃ w ∈ sample, y ≠ Joint.actual m y w ∧
      test m d y w (L.op (basis false)) ≠ test m d y w (L.op (basis true)) := by
    obtain ⟨w,k,e⟩ := hit p a bad ok res y
    refine ⟨w,k,distinct _ _ _ _ e,?_⟩
    rw [fringe ok form y w e,fringe ok form y w e,L.norm,L.norm,
      show trace (basis false) = trace (basis true) by decide +kernel]
    unfold ReadsValue at h; grind
  have signal (w : Path)
      (ne : test m d y w (L.op (basis false)) ≠ test m d y w (L.op (basis true))) :
      VisibleValue L := by
    let Y := arms y (Joint.actual m y w)
    let plan : Plan X := [fun _ => .boundary,fun _ => .interact (toggleAt m d w),
      fun _ => .field (relabel m w)]
    have prep (r) : advance L (product Y (basis r)) .boundary = product Y (L.op (basis r)) := by
      funext i j; exact L.scalar _ _
    refine ⟨Y,plan,fun e => ne ?_⟩
    simp only [plan,observeAll,prep,List.cons.injEq] at e
    simp only [test,command _ form]
    exact congrArg (fun M => plus M (Joint.actual m y w)
      (Joint.actual m (Joint.actual m y w) w)) e.2.2.2.1
  have need : VisibleValue L → ReadsValue L := by
    rintro ⟨Y,plan,n⟩
    exact Classical.byContradiction fun q => n (hidden L q Y plan)
  exact ⟨⟨need,fun h => by obtain ⟨w,_,_,n⟩ := one h; exact signal w n⟩,
    one,fun ⟨w,_,_,n⟩ => need (signal w n)⟩

#print axioms command
#print axioms mix_twice
#print axioms mix_basis
#print axioms forced_response
#print axioms local_iff
end TwistStudy.Memory.Auxiliary.Back
