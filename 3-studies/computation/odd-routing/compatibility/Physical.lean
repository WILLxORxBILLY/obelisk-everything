import Closed
namespace Compatibility
open Succession
open Obelisk.Readings.MixedWrites.Persistent (V F)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X name state)
open ObeliskV6.Bridges.QuaternionFourClass (pq)
set_option maxHeartbeats 8000000

theorem eligible {s : Meet} (a : Triangle s) : ok (pack s) := by
  have h : ∀ x y z : V, x ≠ 0 → y ≠ 0 → z ≠ 0 → F x z = y → x ≠ y →
      x ≠ z ∧ y ≠ z := by decide
  obtain ⟨⟨⟨x,y,z⟩,e⟩,n⟩ := a
  obtain ⟨i,j⟩ := h _ _ _ x y z e n
  have v (w : X) : (name w).val % 4 = w.1.val := by
    unfold name;simp [Nat.add_mul_mod_self_left]
  simp only [pack,ok,v,Bool.and_eq_true,bne_iff_ne]
  exact ⟨⟨⟨⟨⟨fun u => x (Fin.ext u),fun u => y (Fin.ext u)⟩,
    fun u => z (Fin.ext u)⟩,fun u => n (Fin.ext u)⟩,fun u => i (Fin.ext u)⟩,fun u => j (Fin.ext u)⟩

theorem roundTrip (s : Meet) : unpack (pack s) = s := by
  have h (x : X) : state (name x) = x := by
    obtain ⟨u,v⟩ := x
    exact (by decide : ∀ i j : V, state (name (i,j)) = (i,j)) u v
  simp [unpack,pack,h]

theorem pairEffect {s : Meet} (a : Triangle s) (i : Bool) :
    pack (hop regular i s) = flip (pack s) i := by
  have h (w : X) (v : V) (e : v ≠ 0) :
      name (regular.add (regular.add w v) v) = minus (name w) := by
    obtain ⟨j,k⟩ := w
    exact (by decide +kernel : ∀ x y v, v ≠ 0 →
      name (put (put (x,y) v) v) = minus (name (x,y))) j k v e
  have u := (fork regular a.1 i).1
  cases i
  · exact congrArg (fun y => T.mk (name s.l) y (name s.b)) (h s.r _ u)
  · exact congrArg (fun x => T.mk x (name s.r) (name s.b)) (h s.l _ u)

theorem exactInverse {s : Meet} (a : Triangle s) (i : Bool) :
    hop regular i s ≠ s ∧ fire regular i (previous regular s i) = s := by
  refine ⟨fun h => ?_,retrace regular s i⟩
  have v := switch s a i
  rw [h] at v
  cases e : hand s <;> rw [e] at v <;> contradiction

theorem autonomous {p : T → Bool} (h : Steady p) : Facing regular (fun s => p (pack s)) := by
  intro s a i
  change p (pack (hop regular i s)) = !(p (pack s))
  rw [pairEffect a i,h _ (eligible a)]

theorem eightWrites {p : T → Bool} (h : Steady p) {s : Meet} (a : Triangle s) :
    let d := fun u => p (pack u)
    next d (two regular d s) = !(next d s) ∧ eight regular d s = s :=
  (orbit (autonomous h) a).2

-- A single target-local prescription on active triples. The other
-- field's sign chooses how to read the ordered product.
def alt (s : T) := yes s ^^ decide (4 ≤ (pq s.z).val)
theorem rival : Anonymous alt ∧ Steady alt ∧
    (∀ b, alt (base b) = true) ∧ ¬ Slides alt := by
  refine ⟨?_,?_,by decide,?_⟩
  · rintro ⟨x,y,z⟩ a
    have h := (valid x y z a).2.2.1
    unfold alt
    rw [h]
    change ((!yes ⟨x,y,z⟩) ^^ decide (4 ≤ (pq z).val)) = _
    cases yes ⟨x,y,z⟩ <;> cases decide (4 ≤ (pq z).val) <;> rfl
  · rintro ⟨x,y,z⟩ a i
    have h := ((valid x y z a).2.2.2.2 i).1
    unfold alt
    rw [h]
    have e : (flip ⟨x,y,z⟩ i).z = z := by cases i <;> rfl
    rw [e]
    change ((!yes ⟨x,y,z⟩) ^^ decide (4 ≤ (pq z).val)) = _
    cases yes ⟨x,y,z⟩ <;> cases decide (4 ≤ (pq z).val) <;> rfl
  · intro h
    exact (by decide : alt (slide (base false) 2) ≠ alt (base false)) (h _ (by decide : ok (base false)) 2)

theorem exampleContact :
    let t := slide (base false) 2
    t = ⟨11,2,13⟩ ∧ total t = total (base false) ∧
    Triangle (unpack t) ∧ alt t ≠ hand (unpack t) := by
  simp only [Triangle,Joint,Full]
  decide
