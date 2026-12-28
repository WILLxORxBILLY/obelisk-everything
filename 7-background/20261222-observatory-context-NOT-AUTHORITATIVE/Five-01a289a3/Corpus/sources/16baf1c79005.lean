import Mutual
namespace Archive
open Obelisk.One Intermediate Relay Visibility
variable {P : Type} {H : Op P}

-- Each incoming block starts with the same value p 0 in every slot.
-- Reversible on arbitrary input blocks, with no promise in the inverse.
abbrev Block (P : Type) := Cell P × Cell P
abbrev Tape (P : Type) := ℤ → Block P
def blank (u : P) : Block P := (fun _ => u,fun _ => u)

noncomputable def writeRow (H : Op P) (p r : Cell P) : Cell P :=
  fun i => Acquisition.swap H (p 0) (p i) (p (if i = 1 then 2 else 1)) (r i)

theorem twice (h : Axiom H) (p r : Cell P) :
    writeRow H p (writeRow H p r) = r := by
  funext i
  exact ((axiom_iff H).mp h).twice _ _ _

theorem copy (h : Axiom H) (room : Room P) {p : Cell P} (inj : Function.Injective p) :
    writeRow H p (fun _ => p 0) = p := by
  funext i
  by_cases e : i = 0
  · subst i
    simp [writeRow,Acquisition.swap,s]
  · have x : (0 : Fin 4) ≠ (if i = 1 then 2 else 1) := by split <;> decide
    have y : i ≠ (if i = 1 then 2 else 1) := by split <;> omega
    exact (Acquisition.pairSwap h room (inj.ne (Ne.symm e)) (inj.ne x) (inj.ne y)).1

noncomputable def target (H : Op P) (d : Block P) :=
  gate H false (Mutual.fix H d.1 d.2)

noncomputable def encode (H : Op P) (d r : Block P) : Block P :=
  (writeRow H (target H d) r.1,writeRow H (target H d) r.2)

noncomputable def forward (H : Op P) (z : Tape P) : Tape P :=
  fun i => if i = 0 then encode H (z 0) (z (-1)) else z (i-1)

noncomputable def backward (H : Op P) (z : Tape P) : Tape P :=
  fun i => if i = -1 then encode H (z 1) (z 0) else z (i+1)

theorem cancel (h : Axiom H) (d r : Block P) : encode H d (encode H d r) = r := by
  simp [encode,twice h]

theorem reversible (h : Axiom H) (z : Tape P) :
    backward H (forward H z) = z ∧ forward H (backward H z) = z := by
  constructor
  · funext i
    by_cases e : i = -1
    · subst i; simp [forward,backward,cancel h]
    · have k : i+1 ≠ 0 := by omega
      simp [backward,forward,e,k]
  · funext i
    by_cases e : i = 0
    · subst i; simp [forward,backward,cancel h]
    · have k : i-1 ≠ -1 := by omega
      simp [backward,forward,e,k]

def Ready (H : Op P) (p : Cell P) (z : Tape P) :=
  Good H p ∧ Function.Injective p ∧ Mutual.Fault p (z 0).1 (z 0).2 ∧
  ∀ i : ℤ, i < 0 → z i = blank (p 0)

theorem progress (h : Axiom H) (room : Room P) {p : Cell P} {z : Tape P}
    (ok : Ready H p z) :
    let q := gate H false p
    forward H z 0 = (q,q) ∧ Ready H q (forward H z) ∧ q 2 ≠ p 2 ∧
    diagram H q = diagram H p := by
  obtain ⟨g,inj,f,supply⟩ := ok
  obtain ⟨e,g'⟩ := step h room g false
  have iq : Function.Injective (gate H false p) := by
    rw [e]
    exact inj.comp (show Function.Injective (perm false) from by intro i j; revert i j; decide)
  have zero : gate H false p 0 = p 0 := by rw [e]; rfl
  have head : forward H z 0 = (gate H false p,gate H false p) := by
    have r := copy h room iq
    rw [zero] at r
    simp only [forward, ite_true, supply (-1) (by decide), blank, encode, target,
      Mutual.correct h room g inj f, r]
  refine ⟨head,⟨e.symm ▸ g',iq,?_,?_⟩,?_,blind h p [false]⟩
  · rw [head]
    exact ⟨0,Or.inl ⟨rfl,fun _ _ => rfl⟩⟩
  · intro i hi
    simp [forward, ne_of_lt hi, supply (i-1) (by omega),zero]
  · rw [e]
    exact inj.ne (show perm false 2 ≠ 2 from by decide)

theorem retained (H : Op P) (z : Tape P) (n : ℕ) :
    (forward H)^[n] z (n : ℤ) = z 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply',forward]
    split
    · omega
    · simpa using ih

end Archive

namespace Archive
open Obelisk.One Intermediate Relay Visibility
variable {P : Type} {H : Op P}

theorem forever (h : Axiom H) (room : Room P) {p : Cell P} {z : Tape P}
    (ok : Ready H p z) (n : ℕ) :
    let q := (gate H false)^[n] p
    Ready H q ((forward H)^[n] z) ∧
    (forward H)^[n+1] z 0 = (gate H false q,gate H false q) ∧
    diagram H q = diagram H p := by
  induction n with
  | zero => exact ⟨ok,(progress h room ok).1,rfl⟩
  | succ n ih =>
    have r := progress h room ih.1
    rw [Function.iterate_succ_apply' (gate H false)]
    have next : Ready H (gate H false ((gate H false)^[n] p)) ((forward H)^[n+1] z) := by
      rw [Function.iterate_succ_apply']
      exact r.2.1
    exact ⟨next,by rw [Function.iterate_succ_apply' (forward H) (n+1)]
                   exact (progress h room next).1, r.2.2.2.trans ih.2.2⟩

-- The reading itself must admit a predecessor on the trajectory.
theorem backtrack {Y : Type} (r : ℕ → Y)
    (inv : ∀ i j, r (i+1) = r (j+1) → r i = r j)
    (i d : ℕ) (e : r i = r (i+d)) : r 0 = r d := by
  induction i with
  | zero => simpa using e
  | succ i ih =>
    apply ih
    apply inv
    rwa [Nat.succ_add] at e

theorem noRepeat {Y : Type} (r : ℕ → Y)
    (inv : ∀ i j, r (i+1) = r (j+1) → r i = r j)
    (away : ∀ d, 0 < d → r 0 ≠ r d) : Function.Injective r := by
  have lt : ∀ i j, i < j → r i ≠ r j := by
    intro i j ij e
    apply away (j-i) (by omega)
    exact backtrack r inv i (j-i) (by rwa [show i+(j-i) = j by omega])
  intro i j e
  rcases lt_trichotomy i j with a|a|a
  · exact False.elim (lt i j a e)
  · exact a
  · exact False.elim (lt j i a e.symm)

theorem finiteReturn {Y : Type} [Finite Y] (r : ℕ → Y)
    (inv : ∀ i j, r (i+1) = r (j+1) → r i = r j) :
    ∃ d, 0 < d ∧ r 0 = r d := by
  by_contra! h
  have : Finite ℕ := Finite.of_injective r (noRepeat r inv h)
  exact not_finite ℕ

end Archive

namespace Archive
open Obelisk.One Intermediate Relay Visibility
variable {P : Type} {H : Op P}

abbrev Slot := Bool × Fin 4
def atSlot (d : Block P) (k : Slot) := if k.1 then d.2 k.2 else d.1 k.2
def mask (p : Cell P) (d : Block P) (k : Slot) := atSlot d k ≠ p k.2
noncomputable def test (H : Op P) (d : Block P) :=
  mask (Mutual.fix H d.1 d.2) d

theorem archiveTest (h : Axiom H) (room : Room P) {p : Cell P} {z : Tape P}
    (ok : Ready H p z) (n : ℕ) :
    test H ((forward H)^[n] z n) = mask p (z 0) := by
  rw [retained,test,Mutual.correct h room ok.1 ok.2.1 ok.2.2.1]

def damaged (p : Cell P) : Option Slot → Block P
  | none => (p,p)
  | some (false,i) => (Function.update p i (p (i+1)),p)
  | some (true,i) => (p,Function.update p i (p (i+1)))

theorem valid (p : Cell P) (j : Option Slot) :
    Mutual.Fault p (damaged p j).1 (damaged p j).2 := by
  rcases j with _ | ⟨b,i⟩
  · exact ⟨0,Or.inl ⟨rfl,fun _ _ => rfl⟩⟩
  · cases b
    · exact ⟨i,Or.inr ⟨rfl,fun _ e => Function.update_of_ne e _ _⟩⟩
    · exact ⟨i,Or.inl ⟨rfl,fun _ e => Function.update_of_ne e _ _⟩⟩

theorem single {p : Cell P} (inj : Function.Injective p) (j : Option Slot) (k : Slot) :
    mask p (damaged p j) k ↔ j = some k := by
  obtain ⟨b,i⟩ := k
  have ne : p (i+1) ≠ p i := inj.ne (by fin_cases i <;> decide)
  rcases j with _ | ⟨c,l⟩
  · cases b <;> simp [mask,atSlot,damaged]
  · by_cases e : i = l
    · subst l
      cases b <;> cases c <;> simp [mask,atSlot,damaged,ne]
    · cases b <;> cases c <;> simp [mask,atSlot,damaged,e,Ne.symm e]

def start (p : Cell P) (j : Option Slot) : Tape P :=
  fun i => if i = 0 then damaged p j else blank (p 0)

theorem prepared {p : Cell P} (g : Good H p) (inj : Function.Injective p) (j : Option Slot) :
    Ready H p (start p j) := by
  refine ⟨g,inj,?_,?_⟩
  · simpa [start] using valid p j
  · intro i hi; simp [start,ne_of_lt hi]

noncomputable def localData (H : Op P) (p : Cell P) (n : ℕ) (j : Option Slot) :=
  (forward H)^[n+1] (start p j) 0

theorem minimum {p : Cell P} (h : Axiom H) (room : Room P)
    (g : Good H p) (inj : Function.Injective p) (n : ℕ) {Y : Type} (r : Option Slot → Y) :
    Rec (fun j => (localData H p n j,r j)) id ↔ Function.Injective r := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro ok i j e
    apply ok
    refine Prod.ext ?_ e
    exact (forever h room (prepared g inj i) n).2.1.trans
      (forever h room (prepared g inj j) n).2.1.symm
  · intro ok i j e
    exact ok (congrArg Prod.snd e)

theorem upper {p : Cell P} (h : Axiom H) (room : Room P)
    (g : Good H p) (inj : Function.Injective p) (n : ℕ) :
    Rec (fun j => test H ((forward H)^[n] (start p j) n)) id := by
  rw [Rec, Obelisk.recovery_iff_constant_on_fibres]
  intro i j e
  rw [archiveTest h room (prepared g inj i), archiveTest h room (prepared g inj j)] at e
  have eq : ∀ k, i = some k ↔ j = some k := by
    intro k
    rw [← single inj i k,← single inj j k]
    simpa [start] using Iff.of_eq (congrFun e k)
  cases i with
  | none => cases j with
    | none => rfl
    | some k => exact False.elim (by simpa using eq k)
  | some k => exact ((eq k).mp rfl).symm

#print axioms reversible
#print axioms forever
#print axioms retained
#print axioms noRepeat
#print axioms finiteReturn
#print axioms minimum
#print axioms upper
end Archive

namespace Archive
open Obelisk.One Intermediate
variable {P : Type} {H : Op P}

def splitAt (d : Block P) (i : Fin 4) := d.1 i ≠ d.2 i

theorem passes (h : Axiom H) (d r : Block P) (i : Fin 4) :
    splitAt (encode H d r) i ↔ splitAt r i := by
  have inj (u v : P) : Function.Injective (s H u v) :=
    Function.LeftInverse.injective (show Function.LeftInverse (s H u v) (s H u v)
      from ((axiom_iff H).mp h).twice u v)
  unfold splitAt encode writeRow Acquisition.swap
  exact not_congr (inj _ _).eq_iff

theorem currentLaw (h : Axiom H) (z : Tape P) (n : ℕ) (j : ℤ) (i : Fin 4) :
    splitAt ((forward H)^[n] z j) i ↔ splitAt (z (j-n)) i := by
  induction n generalizing j with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',forward]
    split
    · subst j
      rw [passes h,ih]
      rw [show (-1 : ℤ) - (n : ℤ) = 0 - ↑(n+1 : ℕ) by omega]
    · rw [ih,show j-1-(n : ℤ) = j-↑(n+1 : ℕ) by omega]

#print axioms currentLaw
end Archive
