import Silent
/-! Fixed interface. Every site exposes its Q state, which includes its
visible label. A protocol may select an arbitrary next wire from that
whole board. A separate theorem adds a test for exact initial state. -/
namespace Spare
open Shared ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X Y I : Type} {n : Nat}
def undo : W → W
  | [] => []
  | a::w => undo w ++ [a,a,a]
theorem backwards (m : Device X) (p : Four m.step) (x : X) (w : W) :
    run m.step (run m.step x w) (undo w) = x := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    rw [undo]
    exact List.foldl_append.trans ((congrArg (fun y => run m.step y [a,a,a]) (ih (m.step x a))).trans (p x a))
theorem inject (m : Device X) (p : Four m.step) (w : W) (x y)
    (e : run m.step x w = run m.step y w) : x = y :=
  (backwards m p x w).symm.trans ((congrArg (fun z => run m.step z (undo w)) e).trans (backwards m p y w))

def fullTest (m : Device X) (x : X) (w : W) : Prop := run m.step x w = m.start
theorem blankProfile (m : Device X) (p : Four m.step) :
    Decode (fun w => fullTest m (read m w)) (read m) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro u v e
  have h : fullTest m (read m u) (undo u) := backwards m p _ u
  have j : fullTest m (read m v) (undo u) := e ▸ h
  exact inject m p (undo u) _ _ (Eq.trans h (Eq.symm j))

def profile (n) (i : Fin (n+1)) (w : W) :=
  (run (write n) (read (enlarged n) (history n i)) w).1
theorem same (i j : Fin (n+1)) : profile n i = profile n j := by
  funext w
  simp only [profile,forget,produce]
theorem persisted (w : W) :
    Decode (fun i => run (write n) (read (enlarged n) (history n i)) w) id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j e
  have h := inject (enlarged n) (fourExtra n) w _ _ e
  rw [produce,produce] at h
  exact congrArg (fun p : Extra n => p.2) h
theorem supplement (n) (r : Fin (n+1) → Y) :
    Decode (fun i => (profile n i,r i)) id ↔ ∀ i j, r i = r j → i = j := by
  rw [show Decode _ _ ↔ _ from Obelisk.recovery_iff_constant_on_fibres
    (fun i => (profile n i,r i)) id]
  exact ⟨fun h i j e => h i j (Prod.ext (same i j) e),
    fun h i j e => h i j (congrArg (fun p : (W → Cell) × Y => p.2) e)⟩
theorem tight (n) : Decode (fun i => (profile n i,i)) id :=
  (supplement n id).mpr fun _ _ e => e
theorem blind (n) : ¬ Decode (profile (n+1)) id := by
  intro h
  have e : (0 : Fin (n+1+1)) = 1 :=
    (Obelisk.recovery_iff_constant_on_fibres _ _).mp h 0 1 (same 0 1)
  have a := congrArg Fin.val e
  simp [Fin.val_one] at a

structure Wire (I : Type) where
  l : I
  r : I
  d : I
  dl : d ≠ l
  dr : d ≠ r
def expose (z : I → Extra n) : I → Cell := fun i => (z i).1
def gate [DecidableEq I] (m : Device X) (z : I → X) (g : Wire I) (i : I) :=
  if i = g.d then send m (z i) (F (m.showV (z g.l)) (m.showV (z g.r))) else z i
theorem commute [DecidableEq I] (z : I → Extra n) (g : Wire I) :
    expose (gate (enlarged n) z g) = gate Q (expose z) g := by
  funext i
  unfold expose gate send
  simp only [enlarged,Q]
  by_cases h : F (z g.l).1.1 (z g.r).1.1 = 0 <;> by_cases t : i = g.d <;> simp [h,t,write]
theorem gateInj [DecidableEq I] (m : Device X) (z y : I → X) (g : Wire I)
    (h : gate m z g = gate m y g) : z = y := by
  have keep (i : I) (e : i ≠ g.d) : z i = y i := by simpa [gate,e] using congrFun h i
  funext i
  by_cases e : i = g.d
  · subst i
    have a := congrFun h g.d
    simp only [gate,ite_true,keep g.l g.dl.symm,keep g.r g.dr.symm,send] at a
    split at a
    · exact a
    · exact (m.rev _).1 _ _ a
  · exact keep i e
inductive Plan (I : Type) where
  | halt
  | ask (select : (I → Cell) → Wire I) (thenDo : (I → Cell) → Plan I)
def exec [DecidableEq I] (m : Device X) (look : (I → X) → I → Cell) :
    Plan I → (I → X) → (I → X)
  | .halt,z => z
  | .ask pick more,z => exec m look (more (look z)) (gate m z (pick (look z)))
theorem simulate [DecidableEq I] (p : Plan I) (z : I → Extra n) :
    expose (exec (enlarged n) expose p z) = exec Q id p (expose z) := by
  induction p generalizing z with
  | halt => rfl
  | ask pick more ih => rw [exec,ih,commute]; rfl
theorem noCleanErase [DecidableEq I] (p : Plan I) (z y : I → Extra n)
    (sameView : expose z = expose y)
    (e : exec (enlarged n) expose p z = exec (enlarged n) expose p y) : z = y := by
  induction p generalizing z y with
  | halt => exact e
  | ask pick more ih =>
    rw [exec,exec,sameView] at e
    apply gateInj (enlarged n) z y (pick (expose y))
    exact ih _ _ _ (by rw [commute,commute,sameView]) e
end Spare
