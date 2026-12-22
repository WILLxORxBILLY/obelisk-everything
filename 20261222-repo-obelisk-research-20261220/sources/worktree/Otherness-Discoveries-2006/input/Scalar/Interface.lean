import Encoding
import Pauli

/-! A single test of witness dispensability gives a full register carrying
the signed qubit basis. No amplitudes, physical channels or states are assumed. -/
set_option autoImplicit false
namespace Response.Algebra
open WitnessPorts
variable {W : Type} (B : Algebra W) {d x : W}

/-- The interface required of a report. No relations among the three
chosen directions are assumed in the definition. -/
def HasRegister (d : W) : Prop :=
  ∃ a b p,
    let q := B.register a b p
    let rem := B.residual d a b p
    (∀ v, ∃ t, B.Sees d t ∧ q t = v) ∧
    ∀ t, B.Sees d t →
      B.Sees d (B.join t a) ∧ B.Sees d (B.shear d b t) ∧
      B.Sees d (B.step d b a t) ∧ B.Sees d (B.step d a b t) ∧
      q (B.join t a) = Pauli.X (q t) ∧
      q (B.shear d b t) = Pauli.Z (q t) ∧
      q (B.step d b a (B.step d a b t)) = Pauli.Y (q t) ∧
      q (B.step d a b t) = R (q t) ∧
      q (B.step d b a t) = I (q t) ∧
      q (B.join t d) = J (q t) ∧
      rem (B.step d a b t) = rem t ∧ rem (B.step d b a t) = rem t ∧
      rem (B.join t d) = rem t ∧ B.translateBits d a b (rem t) (q t) = t

theorem witness_register_iff (hx : B.Sees d x) :
    ¬B.Requires d x ↔ B.HasRegister d := by
  constructor
  · intro miss
    obtain ⟨a,b,ha,hb,ab⟩ := B.extra_pair hx miss
    obtain ⟨p,hp,ap,bp⟩ := B.register_probe ha hb ab (show B.Active d from ⟨x,hx⟩)
    refine ⟨a,b,p,B.register_onto ha hb ab hp ap bp,?_⟩
    intro t ht
    obtain ⟨r,i,j⟩ := B.register_action ha hb ab hp ap bp t
    obtain ⟨cr,ci,cj⟩ := B.residual_fixed ha hb ab hp ap bp t
    refine ⟨B.add_closed ha ht,B.shear_closed b ht,B.step_closed hb a ht,
      B.step_closed ha b ht,?_,?_,?_,r,i,j,cr,ci,cj,B.rebuild d a b p t⟩
    · simp [register,B.law,ab,ap,B.diag a,Pauli.X]
    · unfold Sees at hp
      simp [register,B.shear_read,hb,ha,hp,Pauli.Z]
    · change B.register a b p (B.step d b a _) = I (R _)
      rw [(B.register_action ha hb ab hp ap bp (B.step d a b t)).2.1,r]
  · rintro ⟨a,b,p,onto,_⟩ req
    let q := B.register a b p
    have atMostTwo (t) (h : B.Sees d t) :
        q t = q x ∨ q t = q (B.join x d) := by
      rcases (B.cell_sees hx t).mp ⟨(B.requires_iff hx).mp req t,h⟩ with e|e
      · exact Or.inl (congrArg q e)
      · exact Or.inr (congrArg q e)
    obtain ⟨v,hv,ev⟩ := onto ⟨!(q x).x,!(q (B.join x d)).y,false⟩
    change q v = _ at ev
    rcases atMostTwo v hv with e|e
    · rw [e] at ev
      have h := congrArg Reg.x ev
      simp at h
    · rw [e] at ev
      have h := congrArg Reg.y ev
      simp at h

end Response.Algebra
#print axioms Response.Algebra.witness_register_iff
