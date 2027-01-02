import Clean
/-! Literal five-site wiring. The output is none. The same partner at
some 1 participates in the seven writes, the export and the undo. -/
namespace Participation
open Shared Spare Joint ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X : Type}

def pack (z : V → X) (o : X) : Option V → X
  | none => o
  | some i => z i

def embed (g : Wire V) : Wire (Option V) :=
  ⟨some g.l,some g.r,some g.d,fun e => g.dl (Option.some.inj e),
    fun e => g.dr (Option.some.inj e)⟩
def exportWire : Wire (Option V) := ⟨some 3,some 1,none,by decide,by decide⟩

theorem embedWord (m : Device X) (z : V → X) (o : X) (p : List (Wire V)) :
    execute m (pack z o) (p.map embed) = pack (execute m z p) o := by
  induction p generalizing z with
  | nil => rfl
  | cons g p ih =>
    have a : gate m (pack z o) (embed g) = pack (gate m z g) o := by
      funext i
      cases i <;> simp [gate,pack,embed]
    rw [List.map_cons]
    change execute m (gate m (pack z o) (embed g)) (p.map embed) =
      pack (execute m (gate m z g) p) o
    rw [a,ih]

def circuit := taps.map embed ++ [exportWire] ++ (reverse taps).map embed
theorem length29 : circuit.length = 29 := by rfl
theorem fiveSites (m : Device X) (h : Four m.step) (z : V → X) (o : X) :
    execute m (pack z o) circuit = pack z (cleanTap m h z o).2.2 := by
  have a (y : V → X) : gate m (pack y o) exportWire =
      pack y (send m o (F (m.showV (y 3)) (m.showV (y 1)))) := by
    funext i
    cases i <;> rfl
  have app (w v : List (Wire (Option V))) (u : Option V → X) :
      execute m u (w ++ v) = execute m (execute m u w) v := List.foldl_append
  have one (u : Option V → X) : execute m u [exportWire] = gate m u exportWire := rfl
  rw [circuit,app,app,embedWord,one,a,embedWord,clean m h z taps,
    fixed m h z 1 (by decide)]
  unfold cleanTap
  rw [cleanReport]
  rfl

theorem fiveClean (m : Device X) (h : Four m.step) (z : V → X) (o : X)
    (e : m.showV (z 1) ≠ 0) (b : m.showV (z 3) = 0) :
    execute m (pack z o) circuit =
      pack z (send m o (if flag (sense (m.showV (z 0)) (m.showV (z 1)))
        then m.showV (z 1) else 0)) := by
  rw [fiveSites m h,canonical m h z o e b]
end Participation
