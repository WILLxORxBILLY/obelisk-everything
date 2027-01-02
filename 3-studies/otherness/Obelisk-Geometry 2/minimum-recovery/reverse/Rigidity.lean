import Inverse

namespace Reverse
open Balance
noncomputable section

structure Map3 where
  a : Raw
  b : Raw
  c : Raw
  d : Raw

def act (f : Map3) (v : Raw) : Raw :=
  ⟨dot f.a v + f.d.x, dot f.b v + f.d.y, dot f.c v + f.d.z⟩

def scale (r : ℝ) (v : Raw) : Raw := ⟨r*v.x,r*v.y,r*v.z⟩
def mx : Raw := ⟨-1,0,0⟩
def my : Raw := ⟨0,-1,0⟩
def u : Raw := ⟨2/3,-2/3,1/3⟩

def checks (F : Raw → Raw) : Prop :=
  read (F ey) ex = 1 ∧ read (F my) ex = 1 ∧ read (F ez) ex = 1 ∧
  read (F ex) ey = 1 ∧ read (F mx) ey = 1 ∧ read (F ez) ey = 1 ∧
  read (F ex) ez = 1 ∧ read (F mx) ez = 1 ∧ read (F ey) ez = 1 ∧
  read (F Tie.s) Tie.n = 1 ∧ read (F u) Tie.n = 1

theorem scalar_checks (r : ℝ) : checks (scale r) := by
  norm_num [checks,full,scale,dot,ex,ey,ez,mx,my,Tie.s,Tie.n,u]
  constructor <;> ring

theorem initially : checks id := by
  simpa [show scale 1 = id by funext v; simp [scale]] using scalar_checks 1

set_option maxHeartbeats 800000 in
theorem rigidity (f : Map3) : checks (act f) ↔ act f = scale f.a.x := by
  constructor
  · simp only [checks,full,act,dot,ex,ey,ez,mx,my,Tie.s,Tie.n,u,
      mul_one,mul_neg,mul_zero,add_zero,zero_add]
    rintro ⟨a,b,c,d,e,g,h,i,j,k,l⟩
    have dx : f.d.x = 0 := by linarith only [a,b]
    have dy : f.d.y = 0 := by linarith only [d,e]
    have dz : f.d.z = 0 := by linarith only [h,i]
    have ay : f.a.y = 0 := by linarith only [a,dx]
    have az : f.a.z = 0 := by linarith only [c,dx]
    have bx : f.b.x = 0 := by linarith only [d,dy]
    have bz : f.b.z = 0 := by linarith only [g,dy]
    have cx : f.c.x = 0 := by linarith only [h,dz]
    have cy : f.c.y = 0 := by linarith only [j,dz]
    simp only [dx,dy,dz,ay,az,bx,bz,cx,cy,zero_mul,add_zero,zero_add] at k l
    have byy : f.b.y = f.a.x := by linarith only [k,l]
    have cz : f.c.z = f.a.x := by linarith only [k,l]
    funext v
    simp [act,dot,scale,dx,dy,dz,ay,az,bx,bz,cx,cy,byy,cz]
  · intro h
    rw [h]
    exact scalar_checks _

theorem bounded (f : Map3) (h : checks (act f))
    (ball : ∀ v, legal v → legal (act f v)) : |f.a.x| ≤ 1 := by
  have t := ball ex (by norm_num [legal,ex])
  rw [(rigidity f).mp h] at t
  simp [legal,scale,ex] at t
  exact t

def dephase (r : ℝ) (v : Raw) : Raw := ⟨r*v.x,r*v.y,v.z⟩
theorem dephase_test (r : ℝ) : read (dephase r Tie.s) Tie.n = 1 ↔ r = 1 := by
  rw [full]
  simp only [dot,dephase,Tie.s,Tie.n]
  constructor <;> intro h <;> linarith

end
end Reverse
#print axioms Reverse.initially
#print axioms Reverse.rigidity
#print axioms Reverse.bounded
#print axioms Reverse.dephase_test
