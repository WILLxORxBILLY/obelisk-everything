import Obelisk.Recovery

namespace Transfer
-- Incidence over F₂. The tag records the boundary of changes in the
-- link roles. Its identification with a physical transfer is conditional.
variable {E V R G : Type}

def Rec (read : E → R) (t : E → V) :=
  ∃ decode : {r // ∃ x, read x = r} → V, ∀ x, decode ⟨read x,x,rfl⟩ = t x

-- The strongest fact about the boundary that every cycle signature retains.
-- The graph calculation supplies the kernel equality for 'same' and the
-- boundary-of-a-cut identity. Take V to be attainable even boundaries,
-- and G to be all vertex renamings. No choice of vertex gauges enters the target.
theorem through_boundary (loops : E → R) (boundary : E → V) (shift : E → G → E)
    (translate : V → G → V) (image : ∀ b, ∃ x, boundary x = b)
    (same : ∀ x y, loops x = loops y ↔ ∃ r, y = shift x r)
    (incidence : ∀ x r, boundary (shift x r) = translate (boundary x) r)
    {Z : Type} (t : V → Z) :
    Rec loops (fun x => t (boundary x)) ↔ ∀ b r, t b = t (translate b r) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro ok b r
    obtain ⟨x,rfl⟩ := image b
    rw [← incidence]
    exact ok x _ ((same _ _).mpr ⟨r,rfl⟩)
  · intro ok x y eq
    obtain ⟨r,rfl⟩ := (same x y).mp eq
    rw [incidence]
    exact ok _ _

theorem silent_iff (read : E → R) (boundary : E → V) (blank : E) (cut : G → E)
    (same : ∀ y, read blank = read y ↔ ∃ r, y = cut r) (b : V) :
    (∃ y, boundary y = b ∧ read blank = read y) ↔ ∃ r, boundary (cut r) = b := by
  constructor
  · rintro ⟨y,bdy,obs⟩
    obtain ⟨r,rfl⟩ := (same y).mp obs
    exact ⟨r,bdy⟩
  · rintro ⟨r,eq⟩
    exact ⟨_,eq,(same _).mpr ⟨r,rfl⟩⟩

-- Six changed-link bits in the order AB, AC, AD, BC, BD, CD.
def tri (a b c : Bool) := (a ^^ b) ^^ c

-- Degree parity at A and C differs precisely by two measured triangles.
theorem square (ab ac ad bc bd cd : Bool) :
    (tri ab ac ad ^^ tri ac bc cd) =
      (tri ab ad bd ^^ tri bc bd cd) := by decide +revert

-- Two odd endpoints A, B force a detectable return on ABD or BCD.
theorem twoEndpoints (ab ac ad bc bd cd : Bool)
    (a : tri ab ac ad = true) (b : tri ab bc bd = true)
    (c : tri ac bc cd = false) (d : tri ad bd cd = false) :
    tri ab ad bd ≠ tri bc bd cd ∧ tri ab ac bc = tri ab ad bd ∧
    tri ac ad cd = tri bc bd cd := by
  revert d c b a
  decide +revert

-- This completely identifies the recoverable boundary of K4 modulo
-- simultaneous complement. Three triangle bits come from a star at A.
abbrev Links := Bool × Bool × Bool × Bool × Bool × Bool
def loops (x : Links) :=
  let (ab,ac,ad,bc,bd,cd) := x
  (tri ab ac bc,tri ab ad bd,tri ac ad cd)
def parity (x : Links) :=
  let (ab,ac,ad,bc,bd,cd) := x
  (tri ab ac ad,tri ab bc bd,tri ac bc cd,tri ad bd cd)
def relative (x : Links) :=
  let (a,b,c,_) := parity x
  (a ^^ b,a ^^ c)
theorem decoder (x : Links) :
    relative x = ((loops x).1 ^^ (loops x).2.1, (loops x).1 ^^ (loops x).2.2) := by
  rcases x with ⟨ab,ac,ad,bc,bd,cd⟩
  decide +revert

def restore (r : (Bool × Bool × Bool) × Bool) :=
  let ((l,m,n),a) := r
  (a,a ^^ l ^^ m,a ^^ l ^^ n,a ^^ m ^^ n)

theorem restore_at (x : Links) : restore (loops x,(parity x).1) = parity x := by
  rcases x with ⟨ab,ac,ad,bc,bd,cd⟩
  decide +revert

theorem oneBit : Rec (fun x => (loops x,(parity x).1)) parity := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro x y eq
  exact (restore_at x).symm.trans ((congrArg restore eq).trans (restore_at y))

theorem exact : Rec loops relative ∧ ¬ Rec loops parity := by
  simp only [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro x y eq
    rw [decoder x,decoder y,eq]
  · intro ok
    have k := ok (false,false,false,false,false,false)
      (true,true,true,false,false,false) rfl
    exact (by decide : parity (false,false,false,false,false,false) ≠
      parity (true,true,true,false,false,false)) k

-- Triangle path A-C-B is exactly the cut at C.
theorem triangle :
    tri false true true = false ∧ (false ^^ true) = true ∧
    (false ^^ true) = true ∧ (true ^^ true) = false := by decide

#print axioms through_boundary
#print axioms silent_iff
#print axioms square
#print axioms twoEndpoints
#print axioms decoder
#print axioms restore_at
#print axioms oneBit
#print axioms exact
#print axioms triangle
end Transfer
