import FieldOnly

/-! Even complete observability and ability to implement every function
of the endpoint do not force the changed-word operation to be one.
The distinction at issue has already been erased in these controls. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
open Circuit.Routes
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

set_option maxHeartbeats 12000000
attribute [local instance] allX

theorem control_short : NoVisibleInvolution Control.machine := by
  intro y w eq
  have e := congrArg Control.pack eq
  unfold act at e ⊢
  rw [Rival.eval,Rival.eval] at e
  have rule : ∀ g : X, ∀ a b : X, WithoutRenaming.mul g (WithoutRenaming.mul g (Control.pack a)) =
      Control.pack a → Control.pack b = WithoutRenaming.mul g (Control.pack a) → b.1 = a.1 :=
    by decide +kernel
  exact rule (Rival.value w) y _ e (Rival.eval y w)

theorem control_long : NoVisibleInvolution Long.machine := by
  intro y w eq
  rw [Long.right w (act Long.machine w y),Long.right w y] at eq
  rw [Long.right w y]
  exact (by decide +kernel : ∀ a b, Long.mul a (Long.mul a b) = b →
    (Long.mul a b).1 = b.1) _ _ eq

def Full (m : Machine) :=
  Reads (fun y w => idle (act m w y)) (fun y : X => y) ∧
  (∀ f : Move, ∃ pl, Restores m pl ∧ eval m pl = f)

theorem complete_control (x : X) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧
    Reading Control.machine x A c ∧ Reading Long.machine x A c ∧
    Full Control.machine ∧ Full Long.machine ∧
    (∀ i j d, Swap Control.machine i j d → ¬Works Control.machine x d) ∧
    (∀ i j d, Swap Long.machine i j d → ¬Works Long.machine x d) ∧
    Exact Control.machine x [0,0] 2 ∧ Exact Long.machine x [0,0] 4 := by
  obtain ⟨A,c,a,t,l,_,_,_,f⟩ := controls_zero
  obtain ⟨⟨r,_,b,e,_⟩,⟨u,_,k,g,_⟩,_⟩ := f x
  exact ⟨A,c,a,t,⟨l,b⟩,⟨l,k⟩,
    ⟨full_reading r control_short,all_maps r control_short⟩,
    ⟨full_reading u control_long,all_maps u control_long⟩,
    fun _ _ _ h => mt (works_iff r h).mp Control.failure.2,
    fun _ _ _ h => mt (works_iff u h).mp Long.bad,e,g⟩

-- If no question can be asked, every fixed program that fixes the
-- preparation fixes all endpoints. It cannot realize the switch.
theorem open_loop (r : Reuse m x) (h : Swap m i j d) (w : Path) :
    ¬Implements m x d (act m w) := by
  intro p
  have same (y) : act m w y = y := unif r w [] x p.1 y
  have n := p.2 i x
  rw [same,same] at n
  exact free h _ n.symm

#print axioms control_short
#print axioms control_long
#print axioms complete_control
#print axioms open_loop
end TwistStudy.Memory.React
