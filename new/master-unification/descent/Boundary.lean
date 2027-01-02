import ObeliskV6.Bridges.PortNotions
import ObeliskV6.Bridges.ConeSign

open ObeliskV6.Forms.Traceless
open ObeliskV6.Forms.Traceless.Traceless
open ObeliskV6.Forms.SharedPort

def lineOf (x y : Rat) : Traceless := ⟨x+y,-2,2*x*y⟩

theorem sqLine (x y : Rat) : (lineOf x y).sq = (x-y)*(x-y) := by
  simp only [sq,lineOf]
  grind

theorem fixes (x y t : Rat) : (lineOf x y).fixPoly 1 t = 2*(t-x)*(t-y) := by
  simp only [fixPoly,lineOf]
  grind

theorem point (x y : Rat) : Port (lineOf x y) 1 x := by
  exact ⟨Or.inl (by decide), by rw [fixes]; grind⟩

theorem crossed (x y z : Rat) (h : 0 < (x-y)*(x-y)) (hy : y ≠ x) (hz : y ≠ z) :
    comm (lineOf x y) (lineOf x z) ≠ Traceless.zero ∧
    (comm (lineOf x y) (lineOf x z)).sq = 0 ∧
    (comm (lineOf x y) (lineOf x z)).app 1 x = (0,0) := by
  have hx : Exterior (lineOf x y) := by unfold Exterior; rwa [sqLine]
  have hp : Port (lineOf x y) 1 y := ⟨Or.inl (by decide), by rw [fixes]; grind⟩
  have hs : SharesOne (lineOf x y) (lineOf x z) :=
    ⟨⟨1,x,point x y,point x z⟩,⟨1,y,hp,by rw [fixes]; grind⟩⟩
  obtain ⟨a,b⟩ := (shares_one_iff _ _ hx).mp hs
  exact ⟨a,b,(shared_port_is_kernel _ _ hx hs 1 x (point x y) (point x z)).1⟩

def choose4 (n : Nat) := n*(n-1)*(n-2)*(n-3)/24
def choose2 (n : Nat) := n*(n-1)/2

theorem cancellation : ∀ i j : Fin 3, (i.val+j.val)%2 = 0 →
    ((choose4 (2*i.val + 2*j.val) + choose2 (2*i.val))%2 = 1 ↔
       (i.val=2 ∧ j.val=0) ∨ (i.val=0 ∧ j.val=2)) := by decide +kernel

theorem noFixedSign {Actor Frame : Type} (act : Actor → Frame → Frame)
    (rev : Actor → Frame → Bool)
    (fixed : ∀ a, ∃ f, act a f = f ∧ rev a f = false)
    (flip : ∃ a f, rev a f = true) :
    ¬ ∃ sign : Actor → Bool, ∀ a f, rev a f = sign a := by
  rintro ⟨sign,eq⟩
  obtain ⟨a,f,h⟩ := flip
  obtain ⟨g,_,k⟩ := fixed a
  rw [eq] at h k
  simp_all

#print axioms sqLine
#print axioms fixes
#print axioms point
#print axioms crossed
#print axioms cancellation
#print axioms noFixedSign
