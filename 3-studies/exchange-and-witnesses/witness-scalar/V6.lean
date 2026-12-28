import Pauli
import ObeliskV6.Forms.Hermitian

/-! Read both basis columns of the executed signed permutations.
Linear combination and testing a form for positivity are explicit inputs. -/
namespace WitnessPorts.Pauli
open ObeliskV6.Forms.Gauss
open ObeliskV6.Forms.Hermitian

def unpack (v : Scalar) : GQ := ⟨v.1,v.2⟩

def columns (g : Bits → Bits) : MC :=
  let u := basis (g ⟨false,false,false⟩)
  let v := basis (g ⟨true,false,false⟩)
  ⟨unpack u.1,unpack v.1,unpack u.2,unpack v.2⟩

theorem columns_v6 :
    columns id = Ic ∧ columns X = Xc ∧ columns Y = Yc ∧ columns Z = Zc ∧
    columns I = smulM GQ.I Ic ∧ columns J = Ic.neg := by
  refine ⟨rfl,rfl,rfl,rfl,?_,rfl⟩
  change (⟨GQ.I,0,0,GQ.I⟩ : MC) = _
  simp only [smulM,Ic,ObeliskV6.Forms.HarmonicQuadruple.M2.mk.injEq]
  grind

def form (t x y z : Rat) : MC :=
  let entry := fun (f : MC → GQ) => rq t * f (columns id) + rq x * f (columns X) +
      rq y * f (columns Y) + rq z * f (columns Z)
  ⟨entry (·.a),entry (·.b),entry (·.c),entry (·.d)⟩

theorem form_v6 (t x y z : Rat) : form t x y z = herm t x y z := by
  obtain ⟨hi,hx,hy,hz,_⟩ := columns_v6
  unfold form
  rw [hi,hx,hy,hz]
  exact (herm_eq t x y z).symm

theorem gate_boundary (t x y z : Rat) :
    detM (form t x y z) = rq (t*t - x*x - y*y - z*z) ∧
    (PSD t x y z ↔ 0 ≤ t ∧ 0 ≤ t*t - x*x - y*y - z*z) := by
  rw [form_v6]
  exact ⟨det_herm t x y z,psd_iff t x y z⟩

end WitnessPorts.Pauli
#print axioms WitnessPorts.Pauli.columns_v6
#print axioms WitnessPorts.Pauli.form_v6
#print axioms WitnessPorts.Pauli.gate_boundary
