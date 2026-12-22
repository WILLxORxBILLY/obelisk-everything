import ObeliskV6.Bridges.RefinementTable

/-! The choice of the (true, true) row of the refinement table supplies the signed charge product. The lift fixes one axis. -/

/-!
Signed lifts of a charge exchange. We use exactly the multiplication in the
cone row of the Obelisk refinement table. Reversibility is a conclusion.
-/
namespace Forcing
open ObeliskV6.Cocycles.Z2xZ2
open ObeliskV6.Bridges.RefinementTable

abbrev Signed := Bool × G
def mul : Signed → Signed → Signed := emul (beta (true, true))
def X : Signed := (false, gX)
def Z : Signed := (false, gZ)
def neg (u : Signed) : Signed := (!u.1, u.2)

def Preserves (F : Signed → Signed) : Prop :=
  ∀ u v, F (mul u v) = mul (F u) (F v)

/-- Both choices fix X. They send Z to XZ and its negative respectively. -/
def turn (b : Bool) (u : Signed) : Signed :=
  (u.1 ^^ (u.2.1 && (b ^^ u.2.2)), u.2.1, u.2.2 ^^ u.2.1)

theorem turn_mul (b : Bool) : Preserves (turn b) := by
  rintro ⟨s,z,x⟩ ⟨t,w,y⟩
  cases b <;> cases s <;> cases z <;> cases x <;> cases t <;>
    cases w <;> cases y <;> rfl

theorem turn_images (b : Bool) :
    turn b X = X ∧ turn b Z = (b,gXZ) ∧ turn b (turn b Z) = neg Z := by
  cases b <;> exact ⟨rfl,rfl,rfl⟩

theorem turn_fourth (b : Bool) (u : Signed) :
    turn b (turn b (turn b (turn b u))) = u := by
  obtain ⟨s,z,x⟩ := u
  cases b <;> cases s <;> cases z <;> cases x <;> rfl

theorem turn_inverse (b : Bool) (u : Signed) :
    turn (!b) (turn b u) = u ∧ turn b (turn (!b) u) = u := by
  obtain ⟨s,z,x⟩ := u
  cases b <;> cases s <;> cases z <;> cases x <;> exact ⟨rfl,rfl⟩

/-- Fixing X excludes the neutral charge and X as images of Z, even
    without assuming bijectivity. -/
theorem image (F : Signed → Signed) (h : Preserves F) (hx : F X = X)
    (moves : (F Z).2 ≠ gZ) : (F Z).2 = gXZ := by
  have e : mul Z X = mul (mul X (mul X X)) Z := rfl
  have k := congrArg F e
  rw [h, h, h, h, hx] at k
  generalize F Z = v at k moves ⊢
  obtain ⟨s,z,x⟩ := v
  cases s <;> cases z <;> cases x <;> first | rfl | exact False.elim (moves rfl) | cases k

/-- The values on X and Z determine a multiplicative map on all eight lifts. -/
theorem ext_generators {F H : Signed → Signed} (hf : Preserves F) (hh : Preserves H)
    (hx : F X = H X) (hz : F Z = H Z) : F = H := by
  have pair {u v : Signed} (hu : F u = H u) (hv : F v = H v) :
      F (mul u v) = H (mul u v) := by rw [hf,hh,hu,hv]
  have n := pair hx hx
  have y := pair hx hz
  funext u
  obtain ⟨s,z,x⟩ := u
  cases s <;> cases z <;> cases x
  · exact pair n n
  · exact hx
  · exact hz
  · exact y
  · exact n
  · exact pair n hx
  · exact pair n hz
  · exact pair n y

theorem classify (F : Signed → Signed) :
    (Preserves F ∧ F X = X ∧ (F Z).2 ≠ gZ) ↔
      (F = turn false ∨ F = turn true) := by
  constructor
  · rintro ⟨h,hx,hm⟩
    have eq : F = turn (F Z).1 := by
      apply ext_generators h (turn_mul _) (hx.trans (turn_images _).1.symm)
      rw [(turn_images _).2.1]
      exact Prod.ext rfl (image F h hx hm)
    cases e : (F Z).1 <;> rw [e] at eq
    · exact Or.inl eq
    · exact Or.inr eq
  · rintro (rfl | rfl)
    · exact ⟨turn_mul _,rfl,by decide⟩
    · exact ⟨turn_mul _,rfl,by decide⟩

theorem forced (F : Signed → Signed) (h : Preserves F) (hx : F X = X)
    (moves : (F Z).2 ≠ gZ) :
    (F Z = mul X Z ∨ F Z = neg (mul X Z)) ∧ F (F Z) = neg Z ∧
    ∀ u, F (F (F (F u))) = u := by
  rcases (classify F).mp ⟨h,hx,moves⟩ with rfl | rfl
  · exact ⟨Or.inl rfl,rfl,turn_fourth _⟩
  · exact ⟨Or.inr rfl,rfl,turn_fourth _⟩

/-- Fixing only the underlying charge of X permits an involutive counterexample. -/
def mirror (u : Signed) : Signed :=
  turn false (u.1 ^^ u.2.2, u.2)

theorem unsigned_counterexample :
    Preserves mirror ∧ mirror X = neg X ∧ mirror Z = mul X Z ∧
    ∀ u, mirror (mirror u) = u := by
  refine ⟨?_, rfl, rfl, ?_⟩
  · rintro ⟨s,z,x⟩ ⟨t,w,y⟩
    cases s <;> cases z <;> cases x <;> cases t <;> cases w <;> cases y <;> rfl
  · rintro ⟨s,z,x⟩
    cases s <;> cases z <;> cases x <;> rfl

/-- Every non-cone row singles out one nonzero charge by its square. -/
theorem row_alternative (r : Bool × Bool) :
    r = (true,true) ∨ ∃ a : G, a ≠ zero ∧ ∀ b, refine r b = true ↔ b = a := by
  obtain ⟨x,z⟩ := r
  cases x <;> cases z
  · refine Or.inr ⟨gXZ,by decide,?_⟩
    rintro ⟨(_|_),(_|_)⟩ <;> decide
  · refine Or.inr ⟨gZ,by decide,?_⟩
    rintro ⟨(_|_),(_|_)⟩ <;> decide
  · refine Or.inr ⟨gX,by decide,?_⟩
    rintro ⟨(_|_),(_|_)⟩ <;> decide
  · exact Or.inl rfl

/-- Each nonzero charge can be moved by some symmetry preserving the refinement.
    Neither a chosen permutation nor transitivity is postulated. -/
def NoPreferred (q : G → Bool) : Prop :=
  ∀ a, a ≠ zero → ∃ g ∈ auts, autApply g a ≠ a ∧ ∀ b, q (autApply g b) = q b

theorem no_preference_iff (q : G → Bool) :
    (isRefinement q = true ∧ NoPreferred q) ↔ q = qCone := by
  constructor
  · rintro ⟨hq,move⟩
    have h0 : q zero = false := by
      simp only [isRefinement, allG, List.all_cons, List.all_nil, Bool.and_eq_true,
        beq_iff_eq] at hq
      have h : q zero = (q zero ^^ q zero ^^ false) := hq.1.1
      simpa using h
    have h := refinements_all q hq h0
    rcases row_alternative (q gX,q gZ) with e | ⟨a,ha,unique⟩
    · funext b
      rw [h b,e]
      rfl
    · obtain ⟨g,_,ne,keep⟩ := move a ha
      apply False.elim
      apply ne
      apply (unique _).mp
      rw [← h, keep a, h a]
      exact (unique a).mpr rfl
  · rintro rfl
    refine ⟨by decide, ?_⟩
    intro a ha
    refine ⟨(gZ,gXZ),by decide,?_,?_⟩
    · obtain ⟨x,z⟩ := a
      cases x <;> cases z <;> first | exact False.elim (ha rfl) | decide
    · rintro ⟨(_|_),(_|_)⟩ <;> rfl

theorem lift_witness : ∃ F H : Signed → Signed,
    (Preserves F ∧ F X = X ∧ (F Z).2 ≠ gZ) ∧
    (Preserves H ∧ H X = X ∧ (H Z).2 ≠ gZ) ∧ F Z ≠ H Z :=
  ⟨turn false,turn true,(classify _).mpr (.inl rfl),(classify _).mpr (.inr rfl),by decide⟩

end Forcing
