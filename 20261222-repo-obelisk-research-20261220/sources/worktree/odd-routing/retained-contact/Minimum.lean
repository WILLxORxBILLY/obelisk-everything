import Profile
/-! Costs count additional reported values. We distinguish the one-bit
repair of the retained answer from the three readings of a variable
three-site input. Both costs use equality on attained fibres. -/
namespace Retained
open Shared Spare Joint Participation ObeliskV6.Bridges.ReturnRecovery
open Obelisk.Readings.PortRecovery (F)
variable {X Y : Type}
theorem lost (m : Device X) : ¬ Decode (saved m) high := by
  intro k
  exact Bool.noConfusion ((Obelisk.recovery_iff_constant_on_fibres _ _).mp k 0 2 rfl)

theorem repair (m : Device X) (r : V → Y) :
    Decode (fun v => (saved m v,r v)) id ↔ r 0 ≠ r 2 ∧ r 1 ≠ r 3 := by
  rw [show Decode _ _ ↔ _ from Obelisk.recovery_iff_constant_on_fibres
    (fun v => (saved m v,r v)) id]
  constructor
  · intro k
    exact ⟨fun e => (by decide : (0 : V) ≠ 2) (k 0 2 (Prod.ext rfl e)),
           fun e => (by decide : (1 : V) ≠ 3) (k 1 3 (Prod.ext rfl e))⟩
  · intro h i j e
    have b := congrArg (fun t => decide (m.showV t = 1)) (congrArg Prod.fst e)
    change decide (m.showV (saved m i) = 1) = decide (m.showV (saved m j) = 1) at b
    rw [(decodePair m i).1,(decodePair m j).1] at b
    have u : r i = r j := congrArg Prod.snd e
    have cases4 : ∀ x : V, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 := by decide
    rcases cases4 i with rfl|rfl|rfl|rfl <;> rcases cases4 j with rfl|rfl|rfl|rfl <;>
      first | rfl | exact Bool.noConfusion b | exact False.elim (h.1 u) |
            exact False.elim (h.1 u.symm) | exact False.elim (h.2 u) | exact False.elim (h.2 u.symm)

theorem oneBit (m : Device X) :
    Decode (fun v => (saved m v,flag (m.showV (output m v)))) id := by
  apply (repair m _).mpr
  simp only [(decodePair m _).2]
  decide

def finalBoard (m : Device X) (v : V) :=
  execute m (source m (tag m v) (tag m 2) m.start) (first ++ second)
theorem literal (m : Device X) (h : Four m.step) (v : V) :
    finalBoard m v = board (tag m v) (output m v) (tag m 2) m.start (saved m v) := by
  have app (z : Board X) : execute m z (first ++ second) =
      execute m (execute m z first) second := List.foldl_append
  rw [finalBoard,app,retain m h _ _ _ m.blank (tagV m 2),readNext m h _ _ _ m.blank,tagV]

def answers (m : Device X) (v : V) :=
  (decide (m.showV (finalBoard m v none) = 1),flag (m.showV (finalBoard m v (some 1))))
theorem exact (m : Device X) (h : Four m.step) (v : V) :
    answers m v = (lowBit v,high v) := by
  unfold answers
  rw [literal m h]
  exact Prod.ext (decodePair m v).1 (decodePair m v).2

theorem noisyScores (m : Device X) (h : Four m.step) (x y : Bool) :
    score4 (fun r => hit (answers m (noisy x y r)).1 x) = 3 ∧
    score4 (fun r => hit (answers m (noisy x y r)).2 y) = 3 := by
  simp only [exact m h]
  revert x y; decide +kernel
theorem noParity (m : Device X) (i : Fin 8) :
    finalBoard m (sample false i) = finalBoard m (sample true (matchRow i)) := by
  rw [(indistinguishable i).2]
theorem instance64 (x y : Bool) :
    answers (enlarged 3) (label x y) = (x,y) := by
  rw [exact _ (fourExtra 3)]
  revert x y; decide

abbrev Triple := V × V × V
def start3 (m : Device X) (a : X) (j : Triple) :=
  board (tag m j.1) m.start (tag m j.2.1) (tag m j.2.2) a
def samples3 (m : Device X) (a : X) (j : Triple) : Triple :=
  (trace m (start3 m a j)).2.2
def project3 (keep : Bool × Bool × Bool) (t : Triple) : Triple :=
  (if keep.1 then t.1 else 0,if keep.2.1 then t.2.1 else 0,if keep.2.2 then t.2.2 else 0)
def make3 (a : V) (t : Triple) : Triple :=
  (F t.1 a,F (t.1 ^^^ t.2.1) a,F (t.2.1 ^^^ t.2.2) a)
theorem onto (m : Device X) (a : X) (l : m.showV a ≠ 0) (t : Triple) :
    samples3 m a (make3 (m.showV a) t) = t := by
  have q : ∀ b u v : V, b ≠ 0 → u ^^^ F (F (u ^^^ v) b) b = v := by decide
  have z : ∀ v : V, 0 ^^^ v = v := by decide
  unfold samples3
  rw [formula]
  let b := m.showV a
  let j := make3 b t
  change (m.showV m.start ^^^ F (m.showV (tag m j.1)) b,
      (m.showV m.start ^^^ F (m.showV (tag m j.1)) b) ^^^ F (m.showV (tag m j.2.1)) b,
      ((m.showV m.start ^^^ F (m.showV (tag m j.1)) b) ^^^ F (m.showV (tag m j.2.1)) b)
        ^^^ F (m.showV (tag m j.2.2)) b) = t
  have k : (0 : V) ^^^ F (F t.1 b) b = t.1 := by simpa only [z] using q b 0 t.1 l
  simp only [j,make3,tagV,m.blank,k,q b _ _ l]
theorem allThree (m : Device X) (a : X) (l : m.showV a ≠ 0) :
    Decode (samples3 m a) id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro i j e
  have p : trace m (start3 m a i) = trace m (start3 m a j) :=
    Prod.ext rfl (Prod.ext rfl e)
  have u := recoverBoard m _ _ l p
  have k (d : I) := congrFun u d
  have p0 : m.showV (tag m i.1) = m.showV (tag m j.1) := k (some 0)
  have p2 : m.showV (tag m i.2.1) = m.showV (tag m j.2.1) := k (some 2)
  have p3 : m.showV (tag m i.2.2) = m.showV (tag m j.2.2) := k (some 3)
  simp only [tagV] at p0 p2 p3
  exact Prod.ext p0 (Prod.ext p2 p3)

theorem minimumThree (m : Device X) (a : X) (l : m.showV a ≠ 0)
    (keep : Bool × Bool × Bool) :
    Decode (fun i => project3 keep (samples3 m a i)) id ↔ keep = (true,true,true) := by
  constructor
  · intro k
    have t (u v : Triple) (e : project3 keep u = project3 keep v) : u = v := by
      have r := (Obelisk.recovery_iff_constant_on_fibres _ _).mp k
        (make3 (m.showV a) u) (make3 (m.showV a) v) (by rw [onto m a l,onto m a l,e])
      have g := congrArg (samples3 m a) r
      simp only [id] at g
      rwa [onto m a l,onto m a l] at g
    have b (i : Bool) (h : i = false → False) : i = true := by cases i <;> simp_all
    refine Prod.ext (b _ fun h => ?_) (Prod.ext (b _ fun h => ?_) (b _ fun h => ?_))
    · exact (by decide : ((0,0,0) : Triple) ≠ (1,0,0)) (t _ _ (by simp [project3,h]))
    · exact (by decide : ((0,0,0) : Triple) ≠ (0,1,0)) (t _ _ (by simp [project3,h]))
    · exact (by decide : ((0,0,0) : Triple) ≠ (0,0,1)) (t _ _ (by simp [project3,h]))
  · rintro rfl
    exact allThree m a l
end Retained
