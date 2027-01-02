import Algebra
import Rigidity
import ObeliskV6.Analysis.NonlinearEquilibrium

/-! A local test of a symmetric form on the null cone. No field equation
or interpretation of a form as curvature enters this linear algebra. -/
namespace BinaryGravity
open Balance BinarySign
open Forcing.Quantum (X Y Z M)
noncomputable section

def flipX (v : Raw) : Raw := ⟨v.x,-v.y,-v.z⟩
theorem conjugate (v : Raw) : X * axis v * X = axis (flipX v) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [axis,flipX,X,Y,Z]

def event (t : ℝ) (v : Raw) : M := (t : ℂ) • (1 : M) + axis v
theorem light (t : ℝ) (v : Raw) :
    (event t v).det = ((t^2 - dot v v : ℝ) : ℂ) := by
  simp [event,axis,X,Y,Z,Matrix.det_fin_two,dot]
  ring_nf
  simp [Complex.I_sq]
  ring

def mz : Raw := ⟨0,0,-1⟩
theorem frames :
    dot Tie.s Tie.n = 0 ∧ dot Tie.s Reverse.u = 0 ∧ dot Tie.n Reverse.u = 0 ∧
    dot Tie.s Tie.s = 1 ∧ dot Tie.n Tie.n = 1 ∧ dot Reverse.u Reverse.u = 1 ∧
    dot (flipX Reverse.u) (flipX Reverse.u) = 1 := by
  norm_num [dot,Tie.s,Tie.n,Reverse.u,flipX]

structure Form where
  tt : ℝ
  tx : ℝ
  ty : ℝ
  tz : ℝ
  xx : ℝ
  yy : ℝ
  zz : ℝ
  xy : ℝ
  xz : ℝ
  yz : ℝ

def q (H : Form) (t : ℝ) (v : Raw) :=
  H.tt*t^2 + 2*t*(H.tx*v.x + H.ty*v.y + H.tz*v.z) +
  H.xx*v.x^2 + H.yy*v.y^2 + H.zz*v.z^2 +
  2*(H.xy*v.x*v.y + H.xz*v.x*v.z + H.yz*v.y*v.z)

def eight (H : Form) :=
  q H 1 ex = 0 ∧ q H 1 Reverse.mx = 0 ∧ q H 1 ey = 0 ∧ q H 1 Reverse.my = 0 ∧
  q H 1 ez = 0 ∧ q H 1 mz = 0 ∧ q H 1 Tie.s = 0 ∧ q H 1 Tie.n = 0

def mixed (v : Raw) := v.x*v.y + v.x*v.z - v.y*v.z

set_option maxHeartbeats 800000 in
theorem remaining (H : Form) (h : eight H) (t : ℝ) (v : Raw) :
    q H t v = H.tt*(t^2-dot v v) + 2*H.xy*mixed v := by
  obtain ⟨a,b,c,d,e,f,g,k⟩ := h
  norm_num [q,ex,ey,ez,Reverse.mx,Reverse.my,mz,Tie.s,Tie.n] at a b c d e f g k
  have tx : H.tx = 0 := by linarith only [a,b]
  have ty : H.ty = 0 := by linarith only [c,d]
  have tz : H.tz = 0 := by linarith only [e,f]
  have xx : H.xx = -H.tt := by linarith only [a,b]
  have yy : H.yy = -H.tt := by linarith only [c,d]
  have zz : H.zz = -H.tt := by linarith only [e,f]
  have xz : H.xz = H.xy := by linarith
  have yz : H.yz = -H.xy := by linarith
  rw [q,tx,ty,tz,xx,yy,zz,xz,yz,dot,mixed]
  ring

theorem redundant (H : Form) (h : eight H) : q H 1 Reverse.u = 0 := by
  rw [remaining H h]
  norm_num [mixed,dot,Reverse.u]

theorem reveal (H : Form) (h : eight H) : q H 1 (flipX Reverse.u) = 8/9 * H.xy := by
  rw [remaining H h]
  norm_num [mixed,dot,Reverse.u,flipX]
  ring

theorem nine (H : Form) (h : eight H) :
    q H 1 (flipX Reverse.u) = 0 ↔ ∀ t v, q H t v = H.tt*(t^2-dot v v) := by
  constructor
  · intro h9 t v
    have e := reveal H h
    have a : H.xy = 0 := by linarith
    rw [remaining H h,a]
    ring
  · intro hall
    rw [hall]
    norm_num [dot,Reverse.u,flipX]

def hidden : Form := ⟨0,0,0,0,0,0,0,1,1,-1⟩
theorem witness : eight hidden ∧ q hidden 1 Reverse.u = 0 ∧
    q hidden 1 (flipX Reverse.u) = 8/9 := by
  norm_num [eight,q,ex,ey,ez,Reverse.mx,Reverse.my,mz,Tie.s,Tie.n,Reverse.u,hidden,flipX]

end
end BinaryGravity
#print axioms BinaryGravity.conjugate
#print axioms BinaryGravity.light
#print axioms BinaryGravity.frames
#print axioms BinaryGravity.remaining
#print axioms BinaryGravity.redundant
#print axioms BinaryGravity.reveal
#print axioms BinaryGravity.nine
#print axioms BinaryGravity.witness

namespace BinaryGravity
open ObeliskV6.Analysis.NonlinearEquilibrium
open ObeliskV6.Analysis.Information.EquilibriumCited
open Real Balance
noncomputable section

def residual (F T : Form) (c : ℝ) : Form :=
  ⟨F.tt-c*T.tt,F.tx-c*T.tx,F.ty-c*T.ty,F.tz-c*T.tz,F.xx-c*T.xx,
   F.yy-c*T.yy,F.zz-c*T.zz,F.xy-c*T.xy,F.xz-c*T.xz,F.yz-c*T.yz⟩

theorem residual_q (F T : Form) (c t : ℝ) (v : Raw) :
    q (residual F T c) t v = q F t v - c * q T t v := by
  unfold residual q
  ring

def probes : List Raw :=
  [ex,Reverse.mx,ey,Reverse.my,ez,mz,Tie.s,Tie.n,flipX Reverse.u]

theorem probes_null : ∀ v ∈ probes, dot v v = 1 := by
  simp [probes]
  norm_num [dot,ex,ey,ez,Reverse.mx,Reverse.my,mz,Tie.s,Tie.n,flipX,Reverse.u]

/-- The geometric area formula and Clausius law are inputs for nine separate
stationary local cuts. F and T encode a single Hessian and a single stress tensor. -/
theorem finite_clausius (F T : Form) {f G ħ : ℝ} (hf : 0 < f) (hG : G ≠ 0) (hh : ħ ≠ 0)
    (laws : ∀ v ∈ probes, PointwiseClausius ((f⁻¹)^2) (-2*q F 1 v/f^3)
        (1/(4*G*ħ)) ħ (q T 1 v)) :
    ∀ t v, t^2 = dot v v → q F t v = 4 * π * G * q T t v * f := by
  let H := residual F T (4*π*G*f)
  have van (v : Raw) (hv : v ∈ probes) : q H 1 v = 0 := by
    have hn : 1 / (4 * G * ħ) ≠ 0 := by exact one_div_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hG) hh)
    have a := nonlinear_null_equation (f2 := q F 1 v) hf hn hh rfl rfl (laws v hv)
    have b := einstein_null hG hh a
    unfold H
    rw [residual_q,b]
    ring
  have h8 : eight H := by
    unfold eight
    refine ⟨van _ ?_,van _ ?_,van _ ?_,van _ ?_,van _ ?_,van _ ?_,van _ ?_,van _ ?_⟩ <;>
      simp [probes]
  have all := (nine H h8).mp (van _ (by simp [probes]))
  intro t v ht
  have b := all t v
  rw [ht,sub_self,mul_zero] at b
  unfold H at b
  rw [residual_q] at b
  linarith only [b]

end
end BinaryGravity
#print axioms BinaryGravity.finite_clausius
