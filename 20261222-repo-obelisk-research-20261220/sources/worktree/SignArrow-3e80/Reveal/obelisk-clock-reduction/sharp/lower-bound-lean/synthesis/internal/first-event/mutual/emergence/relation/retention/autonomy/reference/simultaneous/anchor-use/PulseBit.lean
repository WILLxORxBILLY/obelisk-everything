namespace PulseBit
open Axis Pulse RefFrame RationalPorts Witness Synchrony
noncomputable section

def application (x : Pt) (w : State) := gate l (right w).1 x
theorem clash (x : Pt) : l.val x ≠ r.val (l.val (r.val x)) := by
  intro h
  have g := congrArg l.val h
  change l.val (l.val x) = p.val (p.val x) at g
  rw [il x] at g
  exact Landmarks.noTwo x g
theorem apart (e : motion) (x : Pt) :
    gate l e x ≠ gate l (join r e) x := by
  intro k
  exact clash (e.val.symm x) (e.val.injective k)
theorem detect (x : Pt) : Return.solve (fun w => (record w,application x w)) id := by
  rw [repair]
  exact fun d => apart d.1 x
theorem moving (q : SeedData → Pt) :
    Return.solve (fun w => (record w,application (q w.1) w)) id := by
  rw [repair]
  exact fun d => apart d.1 (q d)
theorem cost {Y : Type} (x : Pt) (tag : State → Y) :
    Return.solve (fun w => (record w,tag w)) (application x) ↔
      ∀ d : SeedData, tag (d,false) ≠ tag (d,true) := by
  constructor
  · rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro u d h
    exact apart d.1 x (u (d,false) (d,true) (Prod.ext ((fiber _ _).mpr rfl) h))
  · intro k
    have h := (repair tag).mpr k
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h ⊢
    exact fun a b t => congrArg (application x) (h a b t)
theorem lower (x : Pt) : ¬Return.solve record (application x) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  let d : SeedData := (identity op,false,false)
  exact apart d.1 x (h (d,false) (d,true) ((fiber _ _).mpr rfl))
theorem upper (x : Pt) :
    Return.solve (fun w => (record w,comparePorts w)) (application x) := by
  rw [cost]
  intro d;simp [bit]

def test (x : Pt) (w : State) : Bool := by
  classical exact decide (gate l (left w).1 x=application x w)
theorem fixed (e : motion) : gate l (join l e)=gate l e :=
  (gateEq _ _ _).mpr rfl
theorem response (x : Pt) (w : State) : test x w = !w.2 := by
  rcases w with ⟨⟨e,i,j⟩,_|_⟩
  · simp [test,application,right,left,atSide]
  · simp [test,application,right,left,atSide,fixed,apart]
theorem internal (x : Pt) :
    Return.solve (fun w => (record w,test x w)) id := by
  rw [repair]
  intro d;simp [response]

-- A separately required fixed reference has a stronger obstruction.
theorem localCollision (x : Pt) :
    ¬Return.solve B (fun w => gate l w.1.1 x) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  intro k
  let w : State := ((identity op,false,false),false)
  let v : State := ((join r (identity op),false,false),true)
  have same : right w=right v := Prod.ext (Tandem.undo ir _).symm rfl
  exact apart _ x (k w v ((rightRaw _ _).mpr same))
theorem corrected (x : Pt) :
    Return.solve (fun w => (B w,w.2)) (fun w => gate l w.1.1 x) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  rintro ⟨⟨e,i,j⟩,b⟩ ⟨⟨f,k,m⟩,c⟩ t
  obtain ⟨u,d⟩ := Prod.mk.inj t
  change b=c at d
  subst c
  have a := (Prod.mk.inj ((rightRaw _ _).mp u)).1
  change gate l e x=gate l f x
  cases b
  · exact congrArg (fun z => gate l z x) (show e=f from a)
  · have z : join r e=join r f := a
    have t := congrArg (join r) z
    rw [Tandem.undo ir,Tandem.undo ir] at t
    rw [t]
end
end PulseBit
