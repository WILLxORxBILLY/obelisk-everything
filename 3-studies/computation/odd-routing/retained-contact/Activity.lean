import Minimum
/-! Only the activity of the second right site is observed. Every
wire uses the first right site as a source and preserves it. -/
namespace Retained
open Shared Spare Joint Participation ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X : Type}
def single (i : V) (hi : i ≠ 1) := [contactAt i hi]
def between (i j : V) (hi : i ≠ 1) (hj : j ≠ 1) := [contactAt i hi,contactAt j hj]
def outer (i j : V) (hi : i ≠ 1) (hj : j ≠ 1) (d : i ≠ j) : Word :=
  [contactAt j hj,⟨some i,none,some j,fun e => d (Option.some.inj e).symm,by simp⟩,
   contactAt j hj,contactAt i hi]
def blink (m : Device X) (z : Board X) (p : Word) :=
  flag (view m (execute m z p) (some 1))
def outside (a v : V) := decide (v ≠ 0 ∧ v ≠ a)
def pinned (p : Word) := p.all (fun w => mixed w && w.r == none && w.d != none)
theorem returnProbe (m : Device X) (h : Four m.step) (z : Board X) (w : Word)
    (e : pinned w = true) :
    execute m (execute m z w) (Participation.reverse w) = z ∧
    pinned (w ++ Participation.reverse w) = true := by
  refine ⟨clean m h z w,?_⟩
  have k (p : Word) (f : pinned p = true) : pinned (Participation.reverse p) = true := by
    induction p with
    | nil => rfl
    | cons u p ih =>
      simp only [pinned,List.all_cons,Bool.and_eq_true] at f
      have a := ih f.2
      simp only [pinned] at a
      simp only [pinned,Participation.reverse,List.all_append,List.all_cons,a,
        Bool.and_eq_true,List.all_nil]
      exact ⟨trivial,f.1,f.1,f.1,trivial⟩
  exact (show pinned (w ++ Participation.reverse w) = true by
    simp only [pinned,List.all_append,Bool.and_eq_true]; exact ⟨e,k _ e⟩)

theorem light (m : Device X) (z : Board X) (l : view m z none ≠ 0) (b : view m z (some 1) = 0)
    (i : V) (hi : i ≠ 1) :
    blink m z (single i hi) = flag (view m z (some i)) := by
  unfold view at l b
  simp only [blink,single,view,execute,List.foldl_cons,List.foldl_nil,contactAt,gate,
    ite_true,sent,b]
  exact (show ∀ v a : V, a ≠ 0 → flag (0 ^^^ F v a) = flag v by decide) _ _ l
theorem different (m : Device X) (z : Board X) (l : view m z none ≠ 0) (b : view m z (some 1) = 0)
    (i j : V) (hi : i ≠ 1) (hj : j ≠ 1) :
    blink m z (between i j hi hj) = decide (view m z (some i) ≠ view m z (some j)) := by
  unfold view at l b
  simp [blink,between,view,execute,contactAt,gate,sent,b,hj]
  exact (show ∀ v u a : V, a ≠ 0 → flag ((0 ^^^ F v a) ^^^ F u a) = decide (v ≠ u) by decide) _ _ _ l

theorem classTest (m : Device X) (z : Board X) (l : view m z none ≠ 0) (b : view m z (some 1) = 0)
    (i j : V) (hi : i ≠ 1) (hj : j ≠ 1) (d : i ≠ j) :
    blink m z (outer i j hi hj d) = outside (view m z none) (view m z (some i)) := by
  unfold view at l b
  simp [blink,outer,view,execute,contactAt,gate,sent,b,hi,hj,Ne.symm hj,d]
  exact (show ∀ v u a : V, a ≠ 0 →
    flag (((0 ^^^ F u a) ^^^ F (u ^^^ F v a) a) ^^^ F v a) = outside a v by decide) _ _ _ l

def menu : List Word :=
  [[c0],[c2],[c3],[c0,c2],[c0,c3],[c2,c3],
   outer 0 2 (by decide) (by decide) (by decide),
   outer 2 0 (by decide) (by decide) (by decide),
   outer 3 0 (by decide) (by decide) (by decide)]
theorem allPinned : menu.all pinned = true := rfl
end Retained
