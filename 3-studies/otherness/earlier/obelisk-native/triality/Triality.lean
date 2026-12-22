import ObeliskV6.Bridges.EmergentTriality

/-! Simultaneous commutation on a connected family of triples.
The network conditions are additional hypotheses on the existing two-cell algebra. -/
namespace TrialityNetwork
open ObeliskV6.Bridges.EmergentTriality
set_option autoImplicit false
set_option maxHeartbeats 3000000

def orbit (u v : W2) : Prop := v = u ∨ v = J2 u ∨ v = J2 (J2 u)

theorem turned_test (u v : W2) : P2 (J2 u) (J2 v) = R2 u v := by
  rcases u with ⟨⟨_ | _, _ | _⟩, ⟨_ | _, _ | _⟩⟩ <;>
    rcases v with ⟨⟨_ | _, _ | _⟩, ⟨_ | _, _ | _⟩⟩ <;> rfl

theorem joint_centralizer (u v : W2) (hu : u ≠ zeroW2) :
    (P2 u v = false ∧ Q2 u v = false) ↔
    (v = zeroW2 ∨ v = u ∨ v = J2 u ∨ v = J2 (J2 u)) := by
  rcases u with ⟨⟨_ | _, _ | _⟩, ⟨_ | _, _ | _⟩⟩ <;>
    rcases v with ⟨⟨_ | _, _ | _⟩, ⟨_ | _, _ | _⟩⟩ <;>
    revert hu <;> decide

def legal (u v w : W2) : Prop :=
  u ≠ zeroW2 ∧ v ≠ zeroW2 ∧ w ≠ zeroW2 ∧
    addW2 u v = w ∧ P2 u v = false ∧ Q2 u v = false

theorem two_reads (u v w : W2) :
    legal u v w ↔
    (u ≠ zeroW2 ∧ v ≠ zeroW2 ∧ w ≠ zeroW2 ∧ addW2 u v = w ∧
      P2 u v = false ∧ P2 (J2 u) (J2 v) = false) := by
  rw [turned_test]
  unfold legal R2
  cases P2 u v <;> simp

theorem local_cycle {u v w : W2} (h : legal u v w) :
    (v = J2 u ∧ w = J2 (J2 u)) ∨ (v = J2 (J2 u) ∧ w = J2 u) := by
  obtain ⟨hu, hv, hw, hsum, hp, hq⟩ := h
  rcases (joint_centralizer u v hu).mp ⟨hp,hq⟩ with h0 | he | h1 | h2
  · exact False.elim (hv h0)
  · subst v
    apply False.elim
    apply hw
    rw [← hsum]
    exact Prod.ext (add_self_G _) (add_self_G _)
  · left
    refine ⟨h1, ?_⟩
    rw [← hsum, h1]
    rcases u with ⟨⟨_ | _, _ | _⟩, ⟨_ | _, _ | _⟩⟩ <;> rfl
  · right
    refine ⟨h2, ?_⟩
    rw [← hsum, h2]
    rcases u with ⟨⟨_ | _, _ | _⟩, ⟨_ | _, _ | _⟩⟩ <;> rfl

theorem orbit_step (u v : W2) : orbit u (J2 v) ↔ orbit u v := by
  have step (x : W2) : orbit u x → orbit u (J2 x) := by
    rintro (rfl | rfl | rfl)
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr rfl)
    · exact Or.inl (J2_cube _)
  refine ⟨fun h => ?_, step _⟩
  simpa only [J2_cube] using step _ (step _ h)

variable {X : Type} {T : X → X → X → Prop}

/-- Closure under adjoining the rest of any incident triple reaches every label. -/
def connected (T : X → X → X → Prop) : Prop :=
  ∀ p : X → Prop, (∃ x, p x) →
    (∀ x y z, T x y z → (p x ∨ p y ∨ p z) → p x ∧ p y ∧ p z) → ∀ x, p x

theorem common_orbit (hc : connected T) (w : X → W2)
    (hw : ∀ x y z, T x y z → legal (w x) (w y) (w z)) (root : X) :
    ∀ x, orbit (w root) (w x) := by
  refine hc (fun x => orbit (w root) (w x)) ⟨root, Or.inl rfl⟩ ?_
  intro x y z h
  rcases local_cycle (hw x y z h) with ⟨hy,hz⟩ | ⟨hy,hz⟩ <;>
    rw [hy,hz] <;> simp only [orbit_step, or_self, and_self] <;> exact id

/-- The three actual words on any nonzero orbit are distinct. -/
theorem distinct (u : W2) (hu : u ≠ zeroW2) :
    u ≠ J2 u ∧ J2 u ≠ J2 (J2 u) ∧ u ≠ J2 (J2 u) := by
  rcases u with ⟨⟨_ | _, _ | _⟩, ⟨_ | _, _ | _⟩⟩ <;> revert hu <;> decide

/-- A fixed color palette is sufficient for every properly colored network. -/
def paint (i : Fin 3) : W2 :=
  if i = 0 then e1W2 else if i = 1 then J2 e1W2 else J2 (J2 e1W2)

theorem lift (i j k : Fin 3) (hi : i ≠ j) (hj : j ≠ k) (hk : k ≠ i) :
    legal (paint i) (paint j) (paint k) := by
  unfold legal
  revert hi hj hk i j k
  decide

def decode (u v : W2) : Fin 3 :=
  if v = u then 0 else if v = J2 u then 1 else 2

theorem encode_decode (u v : W2) (h : orbit u v) :
    (if decode u v = 0 then u else if decode u v = 1 then J2 u else J2 (J2 u)) = v := by
  unfold decode
  by_cases he : v = u
  · simp [he]
  by_cases he' : v = J2 u
  · rw [ite_eq_right he, ite_eq_left he']
    simp [he']
  have hv := (h.resolve_left he).resolve_left he'
  simp only [ite_eq_right he, ite_eq_right he', show (2 : Fin 3) ≠ 0 by decide, show (2 : Fin 3) ≠ 1 by decide]
  exact hv.symm

theorem coloring_iff (hc : connected T) (root : X) :
    (∃ w : X → W2, ∀ x y z, T x y z → legal (w x) (w y) (w z)) ↔
    (∃ c : X → Fin 3, ∀ x y z, T x y z → c x ≠ c y ∧ c y ≠ c z ∧ c z ≠ c x) := by
  constructor
  · rintro ⟨w,hw⟩
    let c := fun x => decode (w root) (w x)
    have back (x y : X) (he : c x = c y) : w x = w y := by
      have h := common_orbit hc w hw root
      have hx := encode_decode (w root) (w x) (h x)
      have hy := encode_decode (w root) (w y) (h y)
      unfold c at he
      rw [he] at hx
      exact hx.symm.trans hy
    refine ⟨c, ?_⟩
    intro x y z h
    have a := hw x y z h
    obtain ⟨h1,h2,h3⟩ := distinct (w x) a.1
    have hn : w x ≠ w y ∧ w y ≠ w z ∧ w z ≠ w x := by
      rcases local_cycle a with ⟨hy,hz⟩ | ⟨hy,hz⟩
      · rw [hy,hz]
        exact ⟨h1,h2,Ne.symm h3⟩
      · rw [hy,hz]
        exact ⟨h3,Ne.symm h2,Ne.symm h1⟩
    exact ⟨fun e => hn.1 (back x y e), fun e => hn.2.1 (back y z e), fun e => hn.2.2 (back z x e)⟩
  · rintro ⟨c,hc'⟩
    refine ⟨fun x => paint (c x), ?_⟩
    intro x y z h
    obtain ⟨h1,h2,h3⟩ := hc' x y z h
    exact lift _ _ _ h1 h2 h3

/-- Bits from least significant to most significant, two per cell. -/
def word (x : Nat) : W2 :=
  let bit := fun i : Nat => (x / 2^i) % 2 == 1
  ((bit 0, bit 1), (bit 2, bit 3))

/-- Petersen star triples after the edge assignment in README.md. -/
def witness : List (Nat × Nat × Nat) :=
  [(1,13,12), (1,4,5), (4,2,6), (2,10,8), (10,13,7),
   (15,3,12), (11,14,5), (15,9,6), (11,3,8), (9,14,7)]

def firstOnly (t : Nat × Nat × Nat) : Bool :=
  let u := word t.1
  let v := word t.2.1
  let w := word t.2.2
  u != zeroW2 && v != zeroW2 && w != zeroW2 &&
    addW2 u v == w && !(P2 u v) && !(P2 v w) && !(P2 w u)

theorem petersen_values :
    witness.all firstOnly = true ∧
    witness.map (fun t => Q2 (word t.1) (word t.2.1)) =
      [true,true,false,true,false,false,false,true,true,true] := by
  decide

#print axioms turned_test
#print axioms two_reads
#print axioms petersen_values
#print axioms joint_centralizer
#print axioms local_cycle
#print axioms common_orbit
#print axioms distinct
#print axioms lift
#print axioms coloring_iff
end TrialityNetwork
