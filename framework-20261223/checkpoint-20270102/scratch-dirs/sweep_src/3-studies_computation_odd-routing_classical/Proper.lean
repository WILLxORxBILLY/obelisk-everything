import Global
/-! Proper means that at least two states are merged. The identity and
jointly lossless collections are excluded here as an extra choice. -/
namespace Joint
open Shared Spare ObeliskV6.Bridges.ReturnRecovery
def pt (s d : V) : Big := ((0,s),d)
def root : Big := pt 0 0
def orbit (s : V) : W :=
  if s = 0 then [] else if s = 1 then [0,0] else if s = 2 then [2,0,1] else [1,0,2]
def move (s d : V) : W := history 3 d ++ orbit s
theorem shifts : ∀ s d t e : V,
    run (write 3) (pt s d) (move t e) = pt (s ^^^ t) (d+e) := by
  set_option maxHeartbeats 30000000 in decide +kernel
theorem reachBlank (s d) : run (write 3) root (move s d) = pt s d := by
  unfold root
  rw [shifts]
  exact (show ∀ a b : V, pt (0 ^^^ a) (0+b) = pt a b by decide) s d

variable {Z : Type} {a : Device Z} (r : Reduction (enlarged 3) a)
def Proper := ∃ x y, x ≠ y ∧ r.get x = r.get y
theorem moveEq {x y : Big} (h : r.get x = r.get y) (w : W) :
    r.get (run (write 3) x w) = r.get (run (write 3) y w) :=
  (later r x w).trans ((congrArg (fun z => run a.step z w) h).trans (later r y w).symm)
theorem fromRoot (p : Proper r) : ∃ s d, pt s d ≠ root ∧ r.get root = r.get (pt s d) := by
  obtain ⟨x,y,ne,h⟩ := p
  have pos : ∀ i : V, ∀ j k : V, ∃ w : W, run (write 3) root w = ((i,j),k) := by
    intro i j k
    let out : W := if i = 0 then [] else if i = 1 then [0] else if i = 2 then [1] else [2]
    let d := if i = 1 then k+3 else k
    refine ⟨move j d ++ out,?_⟩
    change List.foldl (write 3) root (_ ++ _) = _
    rw [List.foldl_append]
    change run (write 3) (run (write 3) root (move j d)) out = _
    rw [reachBlank]
    dsimp [out,d]
    revert i j k
    decide +kernel
  obtain ⟨w,hw⟩ := pos x.1.1 x.1.2 x.2
  have u : run (write 3) x (undo w) = root := by
    have t := backwards (enlarged 3) (fourExtra 3) root w
    exact (congrArg (fun z => run (write 3) z (undo w)) hw.symm).trans t
  have e := moveEq r h (undo w)
  rw [u] at e
  have g : (run (write 3) y (undo w)).1.1 = 0 :=
    (r.visible _).symm.trans ((congrArg a.showV e.symm).trans (r.visible root))
  have hne : run (write 3) y (undo w) ≠ root :=
    fun eq => ne (inject (enlarged 3) (fourExtra 3) (undo w) x y (u.trans eq.symm))
  generalize run (write 3) y (undo w) = z at e g hne
  obtain ⟨⟨v,s⟩,d⟩ := z
  change v = 0 at g
  subst v
  exact ⟨s,d,hne,e⟩
theorem forbidden (h : Strong a) (s : V) (p : pt s 0 ≠ root) :
    r.get root ≠ r.get (pt s 0) := by
  have e := later r root (orbit s)
  have t : ∀ i, run (write 3) root (orbit i) = pt i 0 := by decide +kernel
  change r.get (run (write 3) root (orbit s)) = _ at e
  rw [t] at e
  rw [e]
  have cases4 : ∀ i : V, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by decide
  rcases cases4 s with rfl|rfl|rfl|rfl
  · exact False.elim (p rfl)
  · exact Ne.symm (h.2.1 _ 0 1 2 (by decide) (by decide) (by decide)).1
  · exact Ne.symm (h.2.1 _ 2 0 1 (by decide) (by decide) (by decide)).2.1
  · exact Ne.symm (h.2.1 _ 1 0 2 (by decide) (by decide) (by decide)).2.1
theorem hiddenPair (h : Strong a) (p : Proper r) :
    ∃ s, r.get root = r.get (pt s 2) := by
  obtain ⟨s,d,ne,e⟩ := fromRoot r p
  by_cases b : d = 0
  · subst d; exact False.elim (forbidden r h s ne e)
  by_cases c : d = 2
  · subst d; exact ⟨s,e⟩
  have k := moveEq r e (move s d)
  rw [reachBlank,shifts] at k
  have f : ∀ x y : V, y ≠ 0 → y ≠ 2 → pt (x ^^^ x) (y+y) = pt 0 2 := by decide
  rw [f s d b c] at k
  exact ⟨0,e.trans k⟩
def mix (odd : Bool) (s : V) : Big := pt s (if odd then 2 else 0)
theorem sameEnsembles (h : Strong a) (p : Proper r) :
    ∃ mask : V, (∀ i : V, mask ^^^ (mask ^^^ i) = i) ∧
      ∀ i w, r.get (run (write 3) (mix false i) w) =
        r.get (run (write 3) (mix true (mask ^^^ i)) w) := by
  obtain ⟨s,e⟩ := hiddenPair r h p
  refine ⟨s,(show ∀ x i : V, x ^^^ (x ^^^ i) = i by decide) s,?_⟩
  intro i w
  have k := moveEq r e (move i 0)
  rw [reachBlank,shifts] at k
  apply moveEq r
  exact k.trans (congrArg r.get ((show ∀ x : V, pt x (2+0) = pt x 2 by decide) _))
end Joint
