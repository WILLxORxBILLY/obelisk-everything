import Common

namespace Shared
open ObeliskV6.Bridges.ReturnRecovery
variable {X Y : Type}
def loop (b : Bool) : W :=
  if b then [0,1,0,1,0,1,2] else [0,1,0,1,0,2,1]

theorem loops (b : Bool) :
    read (M b) (loop b) = read (M b) [] ∧
    read (R b) (loop b) = read (R b) [] ∧
    read Q (loop b) = (0, if b then 3 else 2) := by
  cases b <;> decide +kernel

theorem joinRun (m : Device X) (u v : W) :
    read m (u ++ v) = run m.step (read m u) v :=
  List.foldl_append
theorem future (m : Device X) (u v : W) (e : read m u = read m v) (w : W) :
    read m (u ++ w) = read m (v ++ w) := by rw [joinRun,joinRun,e]

def toggle (i : V) (x : Cell) : Cell := (x.1,x.2 ^^^ i)
theorem toggleRun (i : V) (x : Cell) (w : W) :
    run qstep (toggle i x) w = toggle i (run qstep x w) := by
  have h : ∀ i a b l, qstep (toggle i (a,b)) l = toggle i (qstep (a,b) l) := by decide +kernel
  induction w generalizing x with
  | nil => rfl
  | cons a u ih =>
    change run qstep (qstep (toggle i x) a) u = toggle i (run qstep (qstep x a) u)
    rw [h i x.1 x.2 a,ih]

theorem shiftLoop (b : Bool) (w : W) :
    read Q (loop b ++ w) = toggle (if b then 3 else 2) (read Q w) := by
  rw [joinRun,(loops b).2.2]
  have h : ∀ i, (0,i) = toggle i Q.start := by decide
  rw [h]
  exact toggleRun _ _ _

theorem collapse (t : W → Y) (q : Decode (read Q) t)
    (hide : ∀ b w, t (loop b ++ w) = t w) : Decode vis t := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro u v e
  have eq := (Obelisk.recovery_iff_constant_on_fibres _ _).mp q
  have a : (read Q u).1 = (read Q v).1 := (project Q u).trans (e.trans (project Q v).symm)
  have all : ∀ i j x y : V, i = j →
      (i,x) = (j,y) ∨ toggle 2 (i,x) = (j,y) ∨ toggle 3 (i,x) = (j,y) ∨
      toggle 2 (toggle 3 (i,x)) = (j,y) := by decide +kernel
  rcases all _ _ (read Q u).2 (read Q v).2 a with h|h|h|h
  · exact eq u v h
  · exact (hide false u).symm.trans (eq _ v ((shiftLoop false u).trans h))
  · exact (hide true u).symm.trans (eq _ v ((shiftLoop true u).trans h))
  · refine (hide true u).symm.trans ((hide false _).symm.trans (eq _ v ?_))
    rw [shiftLoop,shiftLoop]
    exact h

theorem universal (t : W → Y) :
    (∀ (Z : Type) (m : Device Z), Strong m → Decode (read m) t) ↔ Decode vis t := by
  refine ⟨fun h => collapse t (h _ Q qs) ?_, fun h _ m _ => liftDecode m h⟩
  intro b w
  exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp (h _ (M b) (ms b)) _ _
    (future (M b) _ [] (loops b).1 w)

theorem small (t : W → Y) :
    (∀ m : Device Cell, Four m.step → Basic m.step → Decode (read m) t) ↔ Decode vis t := by
  refine ⟨fun h => collapse t (h Q q4 qs.2.1) ?_, fun h m _ _ => liftDecode m h⟩
  intro b w
  exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp (h (R b) (o4 b) (rb b)) _ _
    (future (R b) _ [] (loops b).2.1 w)

def paths (m : Device X) (u w : W) := read m (u ++ w)
theorem universal_future (t : W → Y) :
    (∀ (Z : Type) (m : Device Z), Strong m → Decode (paths m) t) ↔ Decode vis t := by
  rw [← universal]
  constructor <;> intro h Z m hm <;> apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  · intro u v e
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp (h Z m hm) u v
      (funext (future m u v e))
  · intro u v e
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp (h Z m hm) u v
      (by simpa [paths] using congrFun e [])
end Shared
