import SharedBoundary

/-! Exactly one extra bit always suffices, even when the three
transport letters have no visible alignment with their return keys. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Joint
open Return Circuit
set_option maxHeartbeats 30000000
set_option maxRecDepth 9000

-- The return index determines the parity of each key. Any transport's
-- image modulo the centre is an XOR sum of the same three parities.
def readV (p q r : V) : Path → V
  | [] => 0
  | i::w => xor (if i = 0 then p else if i = 1 then q else r) (readV p q r w)

theorem parity_step : ∀ p q r i g,
    readV p q r (spell (gmul (mark i) g)) = readV p q r (i::spell g) := by decide +kernel

theorem visible_word (t : Bool) (s : Send) (w : Path) :
    Two.vis (away t s w) =
    readV (Two.vis (s 0)) (Two.vis (s 1)) (Two.vis (s 2)) (spell (home w)) := by
  induction w with
  | nil => rw [home,show spell 0 = [] by decide,readV,away]; decide
  | cons i w ih =>
    rw [away,Two.quotient.1,home,parity_step,readV,ih]
    rcases (by decide : ∀ j : Key, j = 0 ∨ j = 1 ∨ j = 2) i with rfl|rfl|rfl <;> rfl

theorem one_bit (t : Bool) (s : Send) : Fits (paired t s) 32 := by
  let base := fun g => away t s (spell g)
  let r : Fin 32 → G := fun i => ⟨i.val%16,by omega⟩
  let q := fun i => if i.val < 16 then base (r i) else flip t (base (r i))
  refine ⟨r,q,?_⟩
  rintro g x ⟨w,h,e⟩
  have sameV : Two.vis x = Two.vis (base g) := by
    unfold base; rw [← e,visible_word,visible_word t s (spell g),reach,h]
  rcases (Two.quotient.2.2.1 t x (base g)).mp sameV with rfl|rfl
  · let i : Fin 32 := ⟨g.val,by omega⟩
    have p : r i = g := by apply Fin.ext; simp only [r,i]; omega
    exact ⟨i,p,by simp only [q,ite_eq_left (show i.val < 16 from g.isLt),p]⟩
  · let i : Fin 32 := ⟨g.val+16,by omega⟩
    have p : r i = g := by apply Fin.ext; simp only [r,i]; omega
    exact ⟨i,p,by simp only [q,ite_eq_right (show ¬ i.val < 16 by unfold i; simp),p]; rfl⟩

def Least (m : Machine) (x : X) (c : Kit) (n : Nat) :=
  Capacity m x c n ∧ ∀ j, Capacity m x c j → n ≤ j

theorem sharp {A : Dec} {m : Machine} {c : Kit}
    (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : Routes.I) (ha : Decorates f d i l A)
    (ok : m.Test) (x : X) (legal : Legal A c) (active : Sensitive c) :
    (tally c = 7 ∧ SameLaw c ∧ Matches f twist ∧ Least m x c 16) ∨
    (tally c ≠ 7 ∧ ¬ SameLaw c ∧ ¬ CommonBit m x c ∧ Least m x c 32) := by
  obtain ⟨t,tab⟩ := available f hf d hd odd i l ha
  obtain ⟨s,p⟩ := (realizations tab).1 c legal
  obtain ⟨seven,commonBit,small,classify,large⟩ := boundary f hf d hd odd i l ha ok x legal
  by_cases e : SameLaw c
  · refine Or.inl ⟨seven.mpr e,e,(classify e).2.1,(small.mpr e).2,?_⟩
    exact fun j cap => lower (system ((sensitive p).mp active)) ((capacity p ok x j).mp cap)
  · exact Or.inr ⟨fun k => e (seven.mp k),e,fun b => e (commonBit.mp b),
      (capacity p ok x _).mpr (one_bit _ _),large active e⟩

#print axioms parity_step
#print axioms visible_word
#print axioms one_bit
#print axioms sharp
end TwistStudy.Memory.Joint
