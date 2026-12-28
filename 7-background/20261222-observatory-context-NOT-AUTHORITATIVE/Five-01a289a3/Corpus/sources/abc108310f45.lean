import FirstContact
namespace Register
open Twin Extension
abbrev H := Line.X
abbrev State := H × Registers
def hot : Registers := (1,1)
lemma distinct : hot ≠ blank := by decide +kernel
def J (b : Bool) (p : State) : State :=
  if p.2 = blank then (Line.pair b p.1,p.2) else (Line.flip p.1,p.2)
theorem perfect (b : Bool) : Function.Involutive (J b) ∧ ∀ p, J b p ≠ p := by
  constructor
  · rintro ⟨z,p⟩
    by_cases e : p = blank
    · simp [J,e,(Line.perfect b).1 _]
    · rcases z with ⟨m,c⟩;simp [J,e,Line.flip]
  · rintro ⟨z,p⟩
    by_cases e : p = blank
    · simp [J,e,(Line.perfect b).2 z]
    · rcases z with ⟨m,c⟩;simp [J,e,Line.flip]
def shift (k : ℤ) (z : H) : H := (z.1+k,z.2)
def move (k : ℤ) (p : State) : State :=
  if p.2 = blank then (shift k p.1,p.2) else p
theorem zero (x : State) : move 0 x = x := by simp [move,shift]
theorem sum (k j : ℤ) (x : State) : move (k+j) x = move j (move k x) := by
  by_cases e : x.2 = blank
  · simp [move,shift,e,add_assoc]
  · simp [move,e]
theorem motion (x : State) : Encounter.turn J x = move 1 x := by
  by_cases e : x.2 = blank
  · have a := Line.shift x.1
    unfold Line.roll at a
    simp [Encounter.turn,J,e,move,a,shift]
  · simp [Encounter.turn,J,move,e,Line.flip]
def rotor : Equiv.Perm State := Dihedral.rot J (fun b => (perfect b).1)
theorem physical (k : ℤ) (x : State) : (rotor ^ k) x = move k x := by
  have pos (n : ℕ) (u : State) : (rotor ^ n) u = move n u := by
    induction n with
    | zero => simp [zero]
    | succ n ih =>
      rw [pow_succ',Equiv.Perm.mul_apply,ih,Nat.cast_succ,sum]
      exact motion _
  cases k with
  | ofNat n => exact (congrArg (fun r : Equiv.Perm State => r x) (zpow_natCast rotor n)).trans (pos _ _)
  | negSucc n =>
    rw [zpow_negSucc]
    apply (rotor ^ (n+1 : ℕ)).injective
    change (rotor^(n+1 : ℕ)) ((rotor^(n+1 : ℕ)).symm x) = _
    rw [Equiv.apply_symm_apply,pos,← sum,show Int.negSucc n+((n+1:ℕ):ℤ)=0 by omega,zero]
def ink (S : ℤ → Prop) [DecidablePred S] (z : H) :=
  if S z.1 then hot else blank
def chart (S : ℤ → Prop) [DecidablePred S] (p : State) : State :=
  (p.1,if S p.1.1 then Equiv.swap blank hot p.2 else p.2)
variable (S : ℤ → Prop) [DecidablePred S]
theorem twice : Function.Involutive (chart S) := by
  intro p;by_cases s : S p.1.1 <;> simp [chart,s]
lemma moving (z : H) : chart S (z,blank) = (z,ink S z) := by simp [chart,ink]
def run (k : ℤ) (p : State) := chart S (move k (chart S p))
theorem actual (k : ℤ) (p : State) : run S k p = chart S ((rotor ^ k) (chart S p)) := by
  rw [physical];rfl
theorem reversible (k : ℤ) : Function.Bijective (run S k) := by
  have rev : Function.LeftInverse (run S (-k)) (run S k) := by
    intro x;unfold run;rw [twice S _,← sum,add_neg_cancel,zero,twice S _]
  have r : Function.RightInverse (run S (-k)) (run S k) := by
    intro x;unfold run;rw [twice S _,← sum,neg_add_cancel,zero,twice S _]
  exact ⟨rev.injective,r.surjective⟩
theorem onLine (k : ℤ) (z : H) :
    run S k (z,ink S z) = (shift k z,ink S (shift k z)) := by
  rw [← moving,run,twice S _]
  have m : move k (z,blank) = (shift k z,blank) := by simp [move]
  rw [m,moving]
theorem still (k : ℤ) (p : State) (h : p.2 ≠ ink S p.1) : run S k p = p := by
  have e : (chart S p).2 ≠ blank := by
    intro a
    have g : chart S p = (p.1,blank) := Prod.ext rfl a
    have t := congrArg (chart S) g
    rw [twice S _,moving] at t
    exact h (congrArg Prod.snd t)
  rw [run,move,ite_eq_right e,twice S _]
def closed (k : ℤ) := ∀ t, S t → S (t+k)
def safe (k : ℤ) := ∀ p, (run S k p).2 = blank → p.2 = blank
def native (k : ℤ) := ∀ p, ∃ s, (run S k p).2 = gate s p.2
theorem safeIff (k : ℤ) : safe S k ↔ closed S k := by
  constructor
  · intro a t h
    by_contra e
    have bad := a ((t,false),ink S (t,false)) (by rw [onLine];simp [ink,shift,e])
    simp [ink,h,distinct] at bad
  · intro c p h
    by_cases a : p.2 = ink S p.1
    · have eq : p = (p.1,ink S p.1) := Prod.ext rfl a
      have f (z : H) : (run S k (z,ink S z)).2 = blank → ink S z = blank := by
        rw [onLine];by_cases g : S z.1
        · simp [ink,shift,g,c _ g,distinct]
        · simp [ink,g]
      exact a.trans (f _ (by simpa only [← eq] using h))
    · rwa [still S k p a] at h
theorem nativeIff (k : ℤ) : native S k ↔ closed S k := by
  constructor
  · intro n;apply (safeIff S k).mp
    intro p e
    obtain ⟨s,h⟩ := n p
    rw [h] at e
    exact Prod.ext (blankPreimage _ _ (Prod.mk.inj e).1).1 (blankPreimage _ _ (Prod.mk.inj e).2).1
  · intro c p
    by_cases a : p.2 = ink S p.1
    · have eq : p = (p.1,ink S p.1) := Prod.ext rfl a
      have f (z : H) : ∃ s, (run S k (z,ink S z)).2 = gate s (ink S z) := by
        rw [onLine]
        by_cases h : S z.1
        · exact ⟨none,by simp [ink,h,shift,c _ h];rfl⟩
        by_cases v : S (z.1+k)
        · exact ⟨some false,by simp [ink,h,shift,v];rfl⟩
        · exact ⟨none,by simp [ink,h,shift,v];rfl⟩
      rw [eq];exact f _
    · exact ⟨none,by rw [still S k p a];rfl⟩
