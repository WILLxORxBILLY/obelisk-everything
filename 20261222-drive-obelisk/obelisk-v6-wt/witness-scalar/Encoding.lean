import Gates
import Ports

/-!
# The full three-bit register inside every witness family with an extra plane

The probe p can be chosen inside the family. With it fixed, the three
answers to b, a and p are the wires in Ports. The other coordinates are
retained in a residual witness and stay fixed under the three operations.
-/
set_option autoImplicit false
namespace Response.Algebra
open WitnessPorts

variable {W : Type} (B : Algebra W) {a b d p t : W}

def register (a b p t : W) : Bits := ⟨B.test t b, B.test t a, B.test t p⟩

/-- Toggle any of the three coordinates by a, b, d respectively. -/
def translateBits (d a b t : W) (v : Bits) : W :=
  let u := if v.x then B.join t a else t
  let w := if v.y then B.join u b else u
  if v.k then B.join w d else w

theorem translate_read (d a b t q : W) (v : Bits) :
    B.test (B.translateBits d a b t v) q =
    (((B.test t q ^^ (v.x && B.test a q)) ^^ (v.y && B.test b q)) ^^
      (v.k && B.test d q)) := by
  rcases v with ⟨x,y,k⟩
  cases x <;> cases y <;> cases k <;> simp [translateBits,B.law]

theorem translate_closed (ha : B.test d a = false) (hb : B.test d b = false)
    (ht : B.Sees d t) (v : Bits) : B.Sees d (B.translateBits d a b t v) := by
  unfold Sees at *
  rw [B.sym,B.translate_read,B.sym t d,B.sym a d,B.sym b d]
  simp [ha,hb,B.diag d,ht]

theorem register_probe (ha : B.test d a = false) (hb : B.test d b = false)
    (ab : B.test a b = true) (hd : B.Active d) :
    ∃ p, B.Sees d p ∧ B.test a p = false ∧ B.test b p = false := by
  obtain ⟨t,ht⟩ := hd
  let v : Bits := ⟨B.test t b,B.test t a,false⟩
  refine ⟨_, B.translate_closed ha hb ht v, ?_, ?_⟩
  · rw [B.sym,B.translate_read,B.sym b a]
    simp [v,B.diag a,ab]
  · rw [B.sym,B.translate_read]
    simp [v,B.diag b,ab]

/-- Remove the three indicated directions from a witness. -/
def residual (d a b p t : W) : W := B.translateBits d a b t (B.register a b p t)

theorem rebuild (d a b p t : W) :
    B.translateBits d a b (B.residual d a b p t) (B.register a b p t) = t := by
  apply B.sep
  intro q
  unfold residual
  rw [B.translate_read,B.translate_read]
  generalize B.test t q = j
  generalize ((B.register a b p t).x && B.test a q) = x
  generalize ((B.register a b p t).y && B.test b q) = y
  generalize ((B.register a b p t).k && B.test d q) = k
  revert j x y k
  decide +kernel

section
variable (ha : B.test d a = false) (hb : B.test d b = false)
    (ab : B.test a b = true) (hp : B.Sees d p)
    (ap : B.test a p = false) (bp : B.test b p = false)
include ha hb ab hp ap bp

theorem register_shift (t : W) (v : Bits) :
    B.register a b p (B.translateBits d a b t v) =
      ⟨B.test t b ^^ v.x, B.test t a ^^ v.y, B.test t p ^^ v.k⟩ := by
  unfold Sees at hp
  have ba := (B.sym b a).trans ab
  simp [register,B.translate_read,B.diag a,B.diag b,ha,hb,ab,ba,hp,ap,bp]

/-- A concrete witness for every one of the eight bit triples. -/
theorem register_onto (v : Bits) :
    ∃ t, B.Sees d t ∧ B.register a b p t = v := by
  refine ⟨_,B.translate_closed ha hb hp v,?_⟩
  rw [B.register_shift ha hb ab hp ap bp, B.sym p a, B.sym p b]
  simp [ap,bp,B.diag p]

theorem register_action (t : W) :
    B.register a b p (B.step d a b t) = R (B.register a b p t) ∧
    B.register a b p (B.step d b a t) = I (B.register a b p t) ∧
    B.register a b p (B.join t d) = J (B.register a b p t) := by
  unfold Sees at hp
  have ba := (B.sym b a).trans ab
  simp [register,B.step_read,B.law,B.diag a,B.diag b,ha,hb,ab,ba,hp,ap,bp,R,I_apply,J]

/-- Literal exchange programs implement the three induced actions. -/
theorem port_action {P : Type} {S : Op P} (F : Frame S) (t : W) :
    let code := fun u => F.encode (B.register a b p u)
    F.runR (code t) = code (B.step d a b t) ∧
    F.runI (code t) = code (B.step d b a t) ∧
    F.runJ (code t) = code (B.join t d) := by
  obtain ⟨r,i,j⟩ := B.register_action ha hb ab hp ap bp t
  dsimp only
  rw [r,i,j]
  exact F.execute _

theorem residual_zero (ht : B.Sees d t) :
    B.Sees d (B.residual d a b p t) ∧
    B.register a b p (B.residual d a b p t) = ⟨false,false,false⟩ := by
  refine ⟨B.translate_closed ha hb ht _,?_⟩
  unfold residual
  rw [B.register_shift ha hb ab hp ap bp]
  simp [register]

/-- The full witnesses can be reconstructed after running the gates.
The retained witness is the same for R, I and their common square. -/
theorem residual_fixed (t : W) :
    B.residual d a b p (B.step d a b t) = B.residual d a b p t ∧
    B.residual d a b p (B.step d b a t) = B.residual d a b p t ∧
    B.residual d a b p (B.join t d) = B.residual d a b p t := by
  obtain ⟨r,i,j⟩ := B.register_action ha hb ab hp ap bp t
  unfold residual
  rw [r,i,j]
  refine ⟨?_,?_,?_⟩
  all_goals
    apply B.sep
    intro q
    simp only [B.translate_read,B.step_read,B.law,R,I_apply,J,register]
    generalize B.test t q = h
    generalize B.test t a = y
    generalize B.test t b = x
    generalize B.test t p = k
    generalize B.test a q = u
    generalize B.test b q = v
    generalize B.test d q = w
    revert h y x k u v w
    decide +kernel

end

end Response.Algebra

#print axioms Response.Algebra.register_probe
#print axioms Response.Algebra.register_onto
#print axioms Response.Algebra.register_action
#print axioms Response.Algebra.port_action
#print axioms Response.Algebra.rebuild
#print axioms Response.Algebra.residual_zero
#print axioms Response.Algebra.residual_fixed
