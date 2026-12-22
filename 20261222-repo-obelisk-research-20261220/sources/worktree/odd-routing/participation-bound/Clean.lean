import Single
/-! Route the intermediate result through the same active partner, then
undo the seven mixed writes. Only one output stays changed. The flag
register needs visible blank and the scratch can be completely unknown.
The output is exactly a single push of the selected marker, or no push. -/
namespace Participation
open Shared Spare Joint ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X : Type}
def cleanTap (m : Device X) (h : Four m.step) (z : V → X) (output : X) :=
  report m (probe m h taps 3) (z,z 1,output)
theorem canonical (m : Device X) (h : Four m.step) (z : V → X) (o : X)
    (e : m.showV (z 1) ≠ 0) (b : m.showV (z 3) = 0) :
    cleanTap m h z o =
      (z,z 1,send m o (if flag (sense (m.showV (z 0)) (m.showV (z 1)))
        then m.showV (z 1) else 0)) := by
  unfold cleanTap
  rw [cleanReport]
  have k : ∀ x a : V, a ≠ 0 →
      F (0 ^^^ sense x a) a = (if flag (sense x a) then a else 0) := by decide
  have t : answer (probe m h taps 3) z = 0 ^^^ sense (m.showV (z 0)) (m.showV (z 1)) :=
    (reads m z e).trans (by rw [b])
  rw [t,k _ _ e]

theorem cleanFlag (m : Device X) (h : Four m.step) (z : V → X)
    (e : m.showV (z 1) ≠ 0) (b : m.showV (z 3) = 0) :
    flag (m.showV (cleanTap m h z m.start).2.2) =
      flag (sense (m.showV (z 0)) (m.showV (z 1))) := by
  rw [canonical m h z m.start e b]
  simp only [sent,m.blank]
  exact (show ∀ a : V, ∀ t : Bool, a ≠ 0 →
    flag (0 ^^^ (if t then a else 0)) = t by decide) _ _ e

def cleanRead (m : Device X) (h : Four m.step) (x y : Bool) (r : V) (a s : X) :=
  flag (m.showV (cleanTap m h (prepare (emit m x y r) a s m.start) m.start).2.2)

theorem cleanScores (m : Device X) (h : Four m.step) (x y : Bool) (a b c s : X)
    (ha : m.showV a = 2) (hb : m.showV b = 1) (hc : m.showV c = 3) :
    score4 (fun r => hit (cleanRead m h x y r a s) x) = 3 ∧
    score4 (fun r => hit (cleanRead m h x y r b s) y) = 3 ∧
    score4 (fun r => hit (cleanRead m h x y r c s) (x ^^ y)) = 2 := by
  have q (u : X) (hu : m.showV u ≠ 0) (r : V) :
      cleanRead m h x y r u s = flag (sense (noisy x y r) (m.showV u)) := by
    unfold cleanRead
    rw [cleanFlag m h _ hu m.blank]
    change flag (sense (m.showV (send m m.start _)) (m.showV u)) = _
    rw [sent,m.blank,(show ∀ v : V, 0 ^^^ v = v by decide)]
  simp only [q a (by rw [ha]; decide),q b (by rw [hb]; decide),
    q c (by rw [hc]; decide),ha,hb,hc]
  exact scores x y

theorem actual64 (x y : Bool) (s : Big) :
    let m := enlarged 3
    let h := fourExtra 3
    let tag := fun v => send m m.start v
    score4 (fun r => hit (cleanRead m h x y r (tag 2) s) x) = 3 ∧
    score4 (fun r => hit (cleanRead m h x y r (tag 1) s) y) = 3 ∧
    score4 (fun r => hit (cleanRead m h x y r (tag 3) s) (x ^^ y)) = 2 := by
  exact cleanScores (enlarged 3) (fourExtra 3) _ _ _ _ _ _ rfl rfl rfl
end Participation
