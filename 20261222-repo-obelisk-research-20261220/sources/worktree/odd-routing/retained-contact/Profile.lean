import Capacity
/-! The first answer need not leave the original input at its site.
Only the two right labels are observed. Three successive contacts
into the second right site reveal all three left labels. Every contact
uses the retained site. The fixed history before the reads can be arbitrary. -/
namespace Retained
open Shared Spare Joint Participation ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X J : Type}
def contactAt (i : V) (h : i ≠ 1) : Wire I :=
  ⟨some i,none,some 1,fun e => h (Option.some.inj e).symm,by decide⟩
def c0 := contactAt 0 (by decide)
def c2 := contactAt 2 (by decide)
def c3 := contactAt 3 (by decide)
def scan : Word := [c0,c2,c3]
def trace (m : Device X) (z : Board X) :=
  (m.showV (z none),m.showV (z (some 1)),m.showV (execute m z [c0] (some 1)),
    m.showV (execute m z [c0,c2] (some 1)),m.showV (execute m z scan (some 1)))
def view (m : Device X) (z : Board X) : I → V := fun i => m.showV (z i)
theorem restoreScan (m : Device X) (h : Four m.step) (z : Board X) :
    execute m (execute m z scan) (Participation.reverse scan) = z ∧
    legal (scan ++ Participation.reverse scan) ∧
    (scan ++ Participation.reverse scan).all (fun w => w.r == none && w.d != none) = true :=
  ⟨clean m h z scan,rfl,rfl⟩
theorem cancel (a b u v : V) (l : a ≠ 0)
    (e : (b ^^^ F u a) = (b ^^^ F v a)) : u = v := by
  revert a b u v; decide
theorem formula (m : Device X) (z : Board X) :
    trace m z =
    let a := view m z none
    let b := view m z (some 1)
    let d := b ^^^ F (view m z (some 0)) a
    let e := d ^^^ F (view m z (some 2)) a
    (a,b,d,e,e ^^^ F (view m z (some 3)) a) := by
  simp [trace,scan,c0,c2,c3,contactAt,execute,gate,sent,view]
theorem recoverBoard (m : Device X) (z y : Board X)
    (l : m.showV (z none) ≠ 0) (e : trace m z = trace m y) :
    view m z = view m y := by
  rw [formula,formula] at e
  simp only [Prod.mk.injEq] at e
  obtain ⟨a,b,c,d,t⟩ := e
  rw [← a,← b] at c d t
  rw [← c] at d t
  rw [← d] at t
  have u := cancel _ _ _ _ l c
  have v := cancel _ _ _ _ l d
  have w := cancel _ _ _ _ l t
  funext i
  cases i with
  | none => exact a
  | some j =>
    have k : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by revert j; decide
    rcases k with rfl|rfl|rfl|rfl
    · exact u
    · exact b
    · exact v
    · exact w

theorem evolve (m : Device X) (p : Word) (z y : Board X) (e : view m z = view m y) :
    view m (execute m z p) = view m (execute m y p) := by
  induction p generalizing z y with
  | nil => exact e
  | cons w p ih =>
    have eq (i : I) : m.showV (z i) = m.showV (y i) := congrFun e i
    apply ih
    funext i
    by_cases a : i = w.d <;> simp only [view,gate,a,ite_true,ite_false,sent,eq]

theorem allHistory (m : Device X) (h : Four m.step) (p : Word) (z : J → Board X)
    (l : ∀ j, m.showV (execute m (z j) p none) ≠ 0) :
    Decode (fun j => trace m (execute m (z j) p)) (fun j => view m (z j)) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j e
  have k := evolve m (Participation.reverse p) _ _ (recoverBoard m _ _ (l i) e)
  rw [clean m h,clean m h] at k
  exact k

theorem exactInfo (m : Device X) (h : Four m.step) (p : Word) (z : J → Board X)
    (l : ∀ j, m.showV (execute m (z j) p none) ≠ 0)
    {Y : Type} (target : J → Y) :
    Decode (fun j => trace m (execute m (z j) p)) target ↔
      Decode (fun j => view m (z j)) target := by
  rw [show Decode _ _ ↔ _ from Obelisk.recovery_iff_constant_on_fibres
    (fun j => trace m (execute m (z j) p)) target,
    show Decode _ _ ↔ _ from Obelisk.recovery_iff_constant_on_fibres
      (fun j => view m (z j)) target]
  constructor
  · intro k i j e
    apply k
    rw [formula,formula,evolve m p _ _ e]
  · intro k i j e
    exact k i j ((Obelisk.recovery_iff_constant_on_fibres _ _).mp
      (allHistory m h p z l) i j e)
end Retained
