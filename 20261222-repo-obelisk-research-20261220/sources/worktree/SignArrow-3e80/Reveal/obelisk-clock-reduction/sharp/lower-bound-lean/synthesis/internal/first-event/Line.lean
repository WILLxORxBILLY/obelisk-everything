import Origin
open ConfinementClock Centers Origin
namespace Line
abbrev X := ℤ × Bool
def pair (b : Bool) (x : X) : X := ((if b then 1 else 0)-x.1,!x.2)
theorem perfect (b : Bool) : Function.Involutive (pair b) ∧ ∀ x, pair b x ≠ x := by
  constructor
  · rintro ⟨m,c⟩;simp [pair]
  · rintro ⟨m,c⟩;simp [pair]
def roll (x : X) := pair true (pair false x)
theorem shift (x : X) : roll x = (x.1+1,x.2) := by
  rcases x with ⟨m,c⟩;simp [roll,pair];ring
theorem reversible : Function.Bijective roll :=
  (perfect true).1.bijective.comp (perfect false).1.bijective
def sign (n : ℤ) (c : Bool) := if c then -n else n
def trans (n : ℤ) (x : X) : X := (x.1 + sign n x.2, x.2)
def flip (x : X) : X := (x.1,!x.2)
def sym (u : X → X) : Prop :=
  Function.Bijective u ∧ ∀ b x, u (pair b x) = pair b (u x)
theorem translation (n : ℤ) : sym (trans n) := by
  have inv (k : ℤ) : Function.LeftInverse (trans (-k)) (trans k) := by
    rintro ⟨m,c⟩;cases c <;> simp [trans,sign]
  constructor
  · exact ⟨(inv n).injective,(show Function.RightInverse (trans (-n)) (trans n) by
       intro x;simpa using inv (-n) x).surjective⟩
  · rintro b ⟨m,c⟩;cases c <;> simp [pair,trans,sign] <;> omega
theorem reflects : sym flip := by
  have h : Function.Involutive flip := by intro x;simp [flip]
  exact ⟨h.bijective,fun _ _ => rfl⟩
theorem noOrigin {Y : Type} (r : X → Y) (natural : ∀ u, sym u → ∀ x, r (u x) = r x)
    (x y : X) : r x = r y := by
  have a (z : X) : r z = r (0,false) := by
    rcases z with ⟨m,c⟩
    have v := natural _ (translation m) (0,false)
    change r (0 + m,false) = _ at v
    rw [zero_add] at v
    cases c
    · exact v
    · exact (natural _ reflects (m,false)).trans v
  exact (a x).trans (a y).symm
-- Marking chooses the cut between -1 and 0. The formulas supply no time input.
def signal (x : X) : Signal := if x.1 < -1 then none else some x.2
def mark (x : X) : Triple := if x.1 < 0 then full else update full x.2
def location (x : X) : V := if x.1 < 0 ∨ x.1 % 2 = 1 then 0 else step 0 x.2
theorem sites (x : X) : location (roll x) = route (location x) (signal x) := by
  rcases x with ⟨m,c⟩
  rw [shift]
  by_cases a : m < -1
  · simp [signal,location,a,show m < 0 by omega,show m+1 < 0 by omega,route]
  by_cases b : m < 0
  · have eq : m = -1 := by omega
    subst m;simp [signal,location,route]
  have z : ¬m+1 < 0 := by omega
  by_cases d : m % 2 = 1
  · simp [location,signal,a,b,z,d,show (m+1)%2 ≠ 1 by omega,route]
  · simp [location,signal,a,b,z,d,show (m+1)%2 = 1 by omega,route,back]
theorem writes (x : X) : mark (roll x) = move (mark x) (signal x) := by
  rcases x with ⟨m,c⟩
  rw [shift]
  by_cases a : m < -1
  · simp [signal,mark,a,show m < 0 by omega,show m+1 < 0 by omega,move]
  by_cases b : m < 0
  · have eq : m = -1 := by omega
    subst m;simp [signal,mark,move]
  · cases c <;> simp [signal,mark,move,a,b,show ¬m+1 < 0 by omega] <;> rfl
def system : Device X := ⟨roll,signal,location,mark,sites,writes⟩
def quiet : Device X := ⟨roll,fun _ => none,fun _ => 0,fun _ => full,fun _ => rfl,fun _ => rfl⟩
theorem moving : ∀ x, quiet.run x ≠ x ∧ quiet.view x = full := by
  intro x
  refine ⟨?_,rfl⟩
  change roll x ≠ x
  rw [shift];intro e
  have h : x.1+1 = x.1 := congrArg Prod.fst e
  omega
def birth (k : ℕ) (c : Bool) : X := (-(k:ℤ),c)
theorem orbit (i : ℕ) (x : X) : roll^[i] x = (x.1+i,x.2) := by
  induction i with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',shift,ih]
    simp [add_assoc]
theorem program (k i : ℕ) (c : Bool) :
    system.view (system.run^[i] (birth k c)) = if i < k then full else update full c := by
  change mark (roll^[i] (birth k c)) = _
  rw [orbit]
  simp only [mark,birth]
  simp only [show (-(k:ℤ) + i < 0) ↔ i < k by omega]
def profile (k i : ℕ) := system.view (system.run^[i] (birth (k+1) false))
theorem unchanged (k : ℕ) : location (birth (k+1) false) = 0 ∧ profile k 0 = full := by
  unfold profile;rw [program]
  exact ⟨ite_eq_left (Or.inl (by simp [birth];omega)),by simp⟩
theorem separates : Function.Injective profile := by
  have diff (k l : ℕ) (h : k < l) : profile k ≠ profile l := by
    intro e
    have g := congrFun e (k+1)
    unfold profile at g
    rw [program,program,ite_eq_right (by omega),ite_eq_left (by omega)] at g
    exact (by decide +kernel : update full false ≠ full) g
  intro i j e
  exact le_antisymm (le_of_not_gt (fun h => diff j i h e.symm)) (le_of_not_gt (fun h => diff i j h e))
theorem forecast {Y : Type} (tag : ℕ → Y) :
    Return.solve (fun k => (location (birth (k+1) false),profile k 0,tag k)) profile ↔
    Function.Injective tag := by
  unfold Return.solve
  rw [Obelisk.recovery_iff_constant_on_fibres]
  refine ⟨?_,fun inj _ _ e => congrArg profile (by exact inj (congrArg (fun z => z.2.2) e))⟩
  intro h k l e
  apply separates
  apply h
  rw [(unchanged k).1,(unchanged k).2,(unchanged l).1,(unchanged l).2,e]
theorem unbounded {Y : Type} [Finite Y] (tag : ℕ → Y) :
    ¬ Return.solve (fun k => (location (birth (k+1) false),profile k 0,tag k)) profile :=
  fun h => not_injective_infinite_finite tag ((forecast tag).mp h)
theorem sufficient : Return.solve (fun k => (location (birth (k+1) false),profile k 0,k)) profile :=
  (forecast id).mpr Function.injective_id
-- audit lines
#print axioms perfect
#print axioms shift
#print axioms reversible
#print axioms translation
#print axioms reflects
#print axioms noOrigin
#print axioms sites
#print axioms writes
#print axioms moving
#print axioms orbit
#print axioms program
#print axioms unchanged
#print axioms separates
#print axioms forecast
#print axioms unbounded
#print axioms sufficient
