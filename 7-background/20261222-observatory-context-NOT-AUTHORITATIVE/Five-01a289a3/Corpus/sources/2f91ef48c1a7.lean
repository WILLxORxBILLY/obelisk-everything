import Obelisk.Recovery
import Obelisk.Readings.Dynamics.Divisible
import ObeliskV6.Bridges.DefectShadowAll

namespace SignedRelay
open Obelisk.Readings.Dynamics
open ObeliskV6.Bridges.DefectShadowAll
open Obelisk ObeliskV6.Bridges.DefectShadow
abbrev Mat := Nat → Nat → Int
def four (a b c d : Int) : Nat → Int
  | 0 => a | 1 => b | 2 => c | _ => d
def rows (a b c d : Nat → Int) : Mat
  | 0 => a | 1 => b | 2 => c | _ => d
def diag (a b c d : Int) : Mat := rows (four a 0 0 0) (four 0 b 0 0)
  (four 0 0 c 0) (four 0 0 0 d)
def E := diag 1 1 1 1
def A := diag 1 1 (-1) (-1)
def B := diag 1 (-1) 1 (-1)
def G := diag 1 (-1) (-1) 1
def Q := rows (four 0 0 0 1) (four 0 0 (-1) 0) (four 0 (-1) 0 0) (four 1 0 0 0)
def X2 := rows (four 0 0 0 1) (four 0 0 1 0) (four 0 1 0 0) (four 1 0 0 0)
def S := rows (four 1 0 0 0) (four 0 0 1 0) (four 0 1 0 0) (four 0 0 0 1)
def C := rows (four 1 0 0 0) (four 0 1 0 0) (four 0 0 0 1) (four 0 0 1 0)
-- Integer numerators. Normalizations are sqrt(2), 2, and 2 respectively.
def P := rows (four 0 (-1) 1 0) (four 1 0 0 (-1)) (four (-1) 0 0 (-1)) (four 0 (-1) (-1) 0)
def L := rows (four (-1) 1 (-1) (-1)) (four (-1) (-1) (-1) 1)
  (four 1 1 (-1) 1) (four 1 (-1) (-1) (-1))
def V := rows (four 1 1 1 1) (four 1 (-1) 1 (-1)) (four 1 (-1) (-1) 1) (four 1 1 (-1) (-1))
def H2 := rows (four 1 1 1 1) (four 1 (-1) 1 (-1)) (four 1 1 (-1) (-1)) (four 1 (-1) (-1) 1)
def R := rows (four 1 0 0 0) (four 0 0 0 1) (four 0 1 0 0) (four 0 0 1 0)
def W := rows (four (-1) 0 0 0) (four 0 0 1 0) (four 0 1 0 0) (four 0 0 0 1)
def tp (a : Mat) : Mat := fun i j => a j i
def mm (a b : Mat) : Mat := fun i j => a i 0 * b 0 j + a i 1 * b 1 j +
    a i 2 * b 2 j + a i 3 * b 3 j
def sc (k : Int) (a : Mat) : Mat := fun i j => k * a i j
def heis (u a : Mat) := mm (tp u) (mm a u)
def same (a b : Mat) := ∀ i j : Fin 4, a i j = b i j
instance (a b : Mat) : Decidable (same a b) := by unfold same; infer_instance

theorem incompatible :
    same (mm A Q) (sc (-1) (mm Q A)) ∧ same (mm B Q) (sc (-1) (mm Q B)) ∧
    same (mm Q Q) E ∧ same (mm G X2) Q ∧ same (mm X2 G) Q := by decide +kernel

theorem fourCycle : same (mm (tp P) P) (sc 2 E) ∧
    same (mm P P) (sc 2 W) ∧ same (mm W W) E ∧ same (mm W P) (tp P) ∧
    same (heis P B) (sc 2 Q) ∧ same (heis (tp P) A) (sc 2 Q) ∧
    same (mm S (mm P S)) (tp P) := by decide +kernel

theorem threeCycle : same (mm (tp L) L) (sc 4 E) ∧ same (mm L L) (sc 2 (tp L)) ∧
    same (heis L B) (sc 4 Q) ∧ same (heis (tp L) A) (sc (-4) X2) := by decide +kernel

theorem temporal : same (mm C H2) V ∧ same (mm (tp V) V) (sc 4 E) ∧
    same (mm V V) (sc 4 R) ∧ same (mm R R) (tp R) ∧ same (mm (tp R) R) E ∧
    same (heis V B) (sc 4 X2) ∧ same (heis R A) G ∧
    same (mm S (mm V S)) (tp V) := by decide +kernel

theorem alternative : same (heis C B) G ∧ same (heis (mm H2 C) A) (sc 4 X2) ∧
    same (mm (tp C) C) E ∧ same (mm (tp H2) H2) (sc 4 E) := by decide +kernel

def twist := mm A P
def compensated := mm X2 S
theorem signTest :
    ¬same (mm S (mm twist S)) (tp twist) ∧
    ¬same (mm S (mm twist S)) (sc (-1) (tp twist)) ∧
    same (mm compensated (mm twist compensated)) (tp twist) ∧
    same (heis twist B) (sc 2 Q) ∧ same (heis (tp twist) A) (sc (-2) Q) := by decide +kernel

-- Chance tables on the four display outcomes, columns are the preparation.
def sq (u : Mat) (d : Rat) : ChanceTable := fun i j => (u i j * u i j : Int) / d
def Id4 := sq E 1
def Flat : ChanceTable := fun _ _ => 1/4
def Mix := sq P 2
def Swap := sq S 1
def Cycle := sq R 1
def Reverse := sq (tp R) 1
def CX := sq C 1
def snap4 : Nat → ChanceTable
  | 0 => Id4 | 1 => Mix | 2 => Swap | 3 => Mix | _ => Id4
def snap3 : Nat → ChanceTable
  | 0 => Id4 | 1 => Flat | 2 => Flat | _ => Id4
def snap6 : Nat → ChanceTable
  | 0 => Id4 | 1 => Flat | 2 => Cycle | 3 => Flat | 4 => Reverse | 5 => Flat | _ => Id4
def repeat4 (n : Nat) := snap4 (n%4)
def repeat3 (n : Nat) := snap3 (n%3)
def repeat6 (n : Nat) := snap6 (n%6)
def stopped : Nat → ChanceTable
  | 0 => Id4 | 1 => CX | _ => Flat

theorem entries :
    TEq 4 (sq W 1) Swap ∧ TEq 4 (sq (tp P) 2) Mix ∧
    TEq 4 (sq L 4) Flat ∧ TEq 4 (sq (tp L) 4) Flat ∧
    TEq 4 (sq V 4) Flat ∧ TEq 4 (sq (mm R V) 4) Flat ∧
    TEq 4 (sq (mm (tp R) V) 4) Flat ∧ TEq 4 (sq (mm H2 C) 4) Flat := by
  repeat' first | apply And.intro | exact checkTEq_sound _ _ _ (by decide +kernel)

theorem noDiv (a b : ChanceTable) (k : Nat) (hk : k < 4)
    (eq : ∀ j : Fin 4, a j 0 = a j k) (ne : b 0 0 ≠ b 0 k) :
    ¬ DividesFrom 4 a b := by
  rintro ⟨d,_,h⟩
  exact no_join_of_columns 4 a b 0 k 0 (by decide +kernel) hk (by decide +kernel)
    (fun j hj => eq ⟨j,hj⟩) ne ⟨d,h⟩

theorem indiv4 : Indivisible 4 repeat4 := by
  intro h
  exact noDiv Mix Swap 3 (by decide +kernel) (by decide +kernel) (by decide +kernel) (h 1 2 (by decide +kernel))
theorem indiv3 : Indivisible 4 repeat3 := by
  intro h
  exact noDiv Flat Id4 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (h 1 3 (by decide +kernel))
theorem indiv6 : Indivisible 4 repeat6 := by
  intro h
  exact noDiv Flat Cycle 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (h 1 2 (by decide +kernel))

theorem checked (t : ChanceTable)
    (pos : ∀ i j : Fin 4, 0 ≤ t i j)
    (sum : ∀ j : Fin 4, sumTo 4 (fun i => t i j) = 1) : Stochastic 4 t :=
  ⟨fun i j hi hj => pos ⟨i,hi⟩ ⟨j,hj⟩,fun j hj => sum ⟨j,hj⟩⟩

theorem valid (n : Nat) :
    Stochastic 4 (repeat4 n) ∧ Stochastic 4 (repeat3 n) ∧
    Stochastic 4 (repeat6 n) ∧ Stochastic 4 (stopped n) := by
  have a : ∀ j : Fin 4, (∀ x y : Fin 4, 0 ≤ snap4 j x y) ∧
    ∀ y : Fin 4, sumTo 4 (fun x => snap4 j x y) = 1 := by decide +kernel
  have b : ∀ j : Fin 3, (∀ x y : Fin 4, 0 ≤ snap3 j x y) ∧
    ∀ y : Fin 4, sumTo 4 (fun x => snap3 j x y) = 1 := by decide +kernel
  have c : ∀ j : Fin 6, (∀ x y : Fin 4, 0 ≤ snap6 j x y) ∧
    ∀ y : Fin 4, sumTo 4 (fun x => snap6 j x y) = 1 := by decide +kernel
  have u := a ⟨n%4,by omega⟩
  have v := b ⟨n%3,by omega⟩
  have w := c ⟨n%6,by omega⟩
  refine ⟨checked _ u.1 u.2,checked _ v.1 v.2,checked _ w.1 w.2,?_⟩
  match n with
  | 0 => exact checked Id4 (by decide +kernel) (by decide +kernel)
  | 1 => exact checked CX (by decide +kernel) (by decide +kernel)
  | _+2 => exact checked Flat (by decide +kernel) (by decide +kernel)

theorem counter : Divisible 4 stopped := by
  intro s t le
  match s,t with
  | 0,0 => exact ⟨Id4,(valid 0).1,checkTEq_sound 4 Id4 (tmul 4 Id4 Id4) (by decide +kernel)⟩
  | 0,1 => exact ⟨CX,(valid 1).2.2.2,checkTEq_sound 4 CX (tmul 4 CX Id4) (by decide +kernel)⟩
  | 0,_+2 => exact ⟨Flat,(valid 1).2.1,checkTEq_sound 4 Flat (tmul 4 Flat Id4) (by decide +kernel)⟩
  | 1,_+2 => exact ⟨Flat,(valid 1).2.1,checkTEq_sound 4 Flat (tmul 4 Flat CX) (by decide +kernel)⟩
  | 1,0 | _+2,0 | _+2,1 => omega
  | 1,1 => exact ⟨Id4,(valid 0).1,checkTEq_sound 4 CX (tmul 4 Id4 CX) (by decide +kernel)⟩
  | _+2,_+2 => exact ⟨Id4,(valid 0).1,checkTEq_sound 4 Flat (tmul 4 Id4 Flat) (by decide +kernel)⟩

-- B is physically measured at step 1 of V. Project out each branch
-- before squaring, sum probabilities. This differs from the coherent R.
def DB0 := diag 1 0 1 0
def DB1 := diag 0 1 0 1
def branch (b : Mat) := sq (mm V (mm b V)) 16
def measured : ChanceTable := fun i j => branch DB0 i j + branch DB1 i j
def revC (i : Nat) := if i = 1 then 3 else if i = 3 then 1 else i
theorem defectMatch :
    TEq 4 (sq V 4) (shadow 2) ∧
    TEq 4 measured (fun i j => shadowTwice 2 (revC i) j) ∧
    Stochastic 4 measured ∧ ¬ DividesFrom 4 Flat measured := by
  refine ⟨checkTEq_sound _ _ _ (by decide +kernel),checkTEq_sound _ _ _ (by decide +kernel),
    checked _ (by decide +kernel) (by decide +kernel),
    noDiv _ _ 1 (by decide) (by decide +kernel) (by decide +kernel)⟩

theorem defectRef (N : Nat) (h : 2 ≤ N) : Indivisible (2^N) (shadowProcess N) :=
  defect_shadow_indivisible N h

-- Q times a display and the display times Q have opposite signs.
-- Abstract obstruction valid for vectors over either the reals or complexes.
theorem incompatibleSharp {X : Type} (q z minus : X → X) (v : X)
    (noFix : minus v ≠ v) (comm : ∀ w, q (z w) = minus (z (q w)))
    (mq : ∀ w, q (minus w) = minus (q w)) (mz : ∀ w, z (minus w) = minus (z w))
    (inv : ∀ w, minus (minus w) = w)
    (hq : q v = v ∨ q v = minus v) (hz : z v = v ∨ z v = minus v) : False := by
  have h := comm v
  rcases hq with a | a <;> rcases hz with b | b <;>
    simp only [a,b,mq,mz,inv] at h <;> exact noFix (by first | exact h | exact h.symm)

-- Entries below are scaled by 16: two commuting half-projectors and rho=(I+sQ)/4.
def plus (m n : Mat) : Mat := fun i j => m i j + n i j
def trace (m : Mat) := m 0 0 + m 1 1 + m 2 2 + m 3 3
def sign (b : Bool) : Int := if b then -1 else 1
def signed (m : Mat) (b : Bool) := plus E (sc (sign b) m)
def joint (s u v : Bool) := trace (mm (signed G u) (mm (signed X2 v) (signed Q s)))
theorem temporalProbability (s u v : Bool) :
    joint s u v = (if (u != v) = s then 8 else 0) := by
  cases s <;> cases u <;> cases v <;> decide

theorem firstLocalErase :
    same (mm DB0 (mm Q DB0)) (sc 0 E) ∧
    same (mm DB1 (mm Q DB1)) (sc 0 E) := by decide

abbrev Trial := Bool × Bool
def history (w : Trial) := (w.2,w.1 != w.2)
def Recovers {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x, x, rfl⟩ = t x
theorem twoTimes :
    Recovers history Prod.fst ∧
    ¬Recovers (fun w => (history w).1) Prod.fst ∧
    ¬Recovers (fun w => (history w).2) Prod.fst := by
  simp only [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨?_,fun h => Bool.false_ne_true (h (false,false) (true,false) rfl),
    fun h => Bool.false_ne_true (h (false,false) (true,true) rfl)⟩
  rintro ⟨_|_,_|_⟩ ⟨_|_,_|_⟩ <;> decide

theorem repair {Z : Type} (i : Trial → Bool) (supp : Trial → Z)
    (miss : ¬Recovers i Prod.fst)
    (ok : Recovers (fun w => (i w,supp w)) Prod.fst) :
    ∃ x y, i x = i y ∧ supp x ≠ supp y := by
  classical
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres] at *
  apply Classical.byContradiction
  intro h
  exact miss (fun x y e => ok x y (Prod.ext e
    (Classical.byContradiction fun ne => h ⟨x,y,e,ne⟩)))


-- After a projective B read at slot 1 the input-frame channel is
-- rho ↦ (rho + Q rho Q)/2. Basis preparations become complement pairs.
def Pairing : ChanceTable := fun i j => (Id4 i j + sq X2 1 i j)/2
def monitored (n : Nat) : ChanceTable :=
  if n = 0 then Id4 else if n%2 = 0 then Pairing else Mix
theorem monitorEntries :
    TEq 4 Pairing (tmul 4 Swap Pairing) ∧ TEq 4 Mix (tmul 4 Mix Pairing) ∧
    TEq 4 Pairing (tmul 4 Mix Mix) ∧ TEq 4 Pairing (tmul 4 Pairing Pairing) := by
  repeat' first | apply And.intro | exact checkTEq_sound _ _ _ (by decide +kernel)

theorem monitoredDivisible : Divisible 4 monitored := by
  have hI := (valid 0).1
  have hM := (valid 1).1
  have hN : Stochastic 4 Pairing := checked _ (by decide +kernel) (by decide +kernel)
  have dII : DividesFrom 4 Id4 Id4 :=
    ⟨Id4,hI,checkTEq_sound 4 Id4 (tmul 4 Id4 Id4) (by decide +kernel)⟩
  have dIN : DividesFrom 4 Id4 Pairing :=
    ⟨Pairing,hN,checkTEq_sound 4 Pairing (tmul 4 Pairing Id4) (by decide +kernel)⟩
  have dIM : DividesFrom 4 Id4 Mix :=
    ⟨Mix,hM,checkTEq_sound 4 Mix (tmul 4 Mix Id4) (by decide +kernel)⟩
  have dNN : DividesFrom 4 Pairing Pairing :=
    ⟨Id4,hI,checkTEq_sound 4 Pairing (tmul 4 Id4 Pairing) (by decide +kernel)⟩
  have dNM : DividesFrom 4 Pairing Mix :=
    ⟨Mix,hM,checkTEq_sound 4 Mix (tmul 4 Mix Pairing) (by decide +kernel)⟩
  have dMN : DividesFrom 4 Mix Pairing :=
    ⟨Mix,hM,checkTEq_sound 4 Pairing (tmul 4 Mix Mix) (by decide +kernel)⟩
  have dMM : DividesFrom 4 Mix Mix :=
    ⟨Id4,hI,checkTEq_sound 4 Mix (tmul 4 Id4 Mix) (by decide +kernel)⟩
  intro s t le
  unfold monitored
  repeat' first | assumption | split | omega

theorem sectorSandwich (s : Bool) :
    same (mm (signed Q s) (mm A (signed Q s))) (sc 0 E) ∧
    same (mm (signed Q s) (mm B (signed Q s))) (sc 0 E) := by
  cases s <;> decide +kernel

-- J tensor X and I tensor J in computational order.
def g := rows (four 0 0 0 (-1)) (four 0 0 (-1) 0) (four 0 1 0 0) (four 1 0 0 0)
def h := rows (four 0 (-1) 0 0) (four 1 0 0 0) (four 0 0 0 (-1)) (four 0 0 1 0)
theorem quaternion :
    same (mm g g) (sc (-1) E) ∧ same (mm h h) (sc (-1) E) ∧
    same (mm g h) (sc (-1) (mm h g)) ∧
    same (mm (mm g h) (mm (tp g) (tp h))) (sc (-1) E) := by decide +kernel

-- A reading here is an entire probability column. This is distinct from
-- recovery of a hidden sign from single observed outcomes in twoTimes.
def column (t : ChanceTable) (j i : Fin 4) := t i j
theorem columnsFail (a b : ChanceTable) (k : Fin 4)
    (eq : ∀ j : Fin 4, a j 0 = a j k) (ne : b 0 0 ≠ b 0 k) :
    ¬ Recovers (column a) (column b) := by
  rw [Recovers,Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact ne (congrFun (h 0 k (funext eq)) 0)

def pBranch (b : Mat) := sq (mm P (mm b P)) 4
theorem monitoredRead :
    TEq 4 (fun i j => pBranch DB0 i j + pBranch DB1 i j) Pairing ∧
    TEq 4 measured (tmul 4 Cycle Pairing) ∧
    TEq 4 (tmul 4 Flat Pairing) Flat ∧ ¬ DividesFrom 4 Flat Pairing := by
  refine ⟨checkTEq_sound _ _ _ (by decide +kernel),checkTEq_sound _ _ _ (by decide +kernel),
    checkTEq_sound _ _ _ (by decide +kernel),noDiv _ _ 1 (by decide) (by decide +kernel) (by decide +kernel)⟩

def blind (u : Mat) := ∀ i : Fin 4, heis (tp u) Q i i = 0
instance (u : Mat) : Decidable (blind u) := by unfold blind; infer_instance
theorem temporalBlind :
    blind E ∧ blind V ∧ blind R ∧ blind (mm R V) ∧ blind (tp R) ∧ blind (tp V) ∧
    same (heis (tp V) A) (sc 4 X2) ∧ same (heis (tp R) B) G := by decide +kernel

end SignedRelay

#print axioms SignedRelay.incompatible
#print axioms SignedRelay.fourCycle
#print axioms SignedRelay.threeCycle
#print axioms SignedRelay.temporal
#print axioms SignedRelay.alternative
#print axioms SignedRelay.signTest
#print axioms SignedRelay.entries
#print axioms SignedRelay.noDiv
#print axioms SignedRelay.indiv4
#print axioms SignedRelay.indiv3
#print axioms SignedRelay.indiv6
#print axioms SignedRelay.checked
#print axioms SignedRelay.valid
#print axioms SignedRelay.counter
#print axioms SignedRelay.defectMatch
#print axioms SignedRelay.defectRef
#print axioms SignedRelay.incompatibleSharp
#print axioms SignedRelay.temporalProbability
#print axioms SignedRelay.firstLocalErase
#print axioms SignedRelay.twoTimes
#print axioms SignedRelay.repair
#print axioms SignedRelay.monitorEntries
#print axioms SignedRelay.monitoredDivisible
#print axioms SignedRelay.sectorSandwich
#print axioms SignedRelay.quaternion
#print axioms SignedRelay.columnsFail
#print axioms SignedRelay.monitoredRead
#print axioms SignedRelay.temporalBlind
