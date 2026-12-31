import Std
namespace Movement
set_option autoImplicit false
abbrev V := Fin 5
abbrev E := BitVec 3

def swap (i j a : V) := if a = i then j else if a = j then i else a

def OnlyOne (i j a b c d : V) : Prop :=
  let m := fun x => swap i j x ≠ x
  (m a ∧ ¬m b ∧ ¬m c ∧ ¬m d) ∨ (¬m a ∧ m b ∧ ¬m c ∧ ¬m d) ∨
  (¬m a ∧ ¬m b ∧ m c ∧ ¬m d) ∨ (¬m a ∧ ¬m b ∧ ¬m c ∧ m d)

instance (i j a b c d : V) : Decidable (OnlyOne i j a b c d) := by
  unfold OnlyOne
  exact inferInstanceAs (Decidable (_ ∨ _ ∨ _ ∨ _))

set_option maxRecDepth 6000
set_option maxHeartbeats 2000000

theorem separates : ∀ a b c d : V, a < b → c < d → (a,b) ≠ (c,d) →
    ∃ i j : V, OnlyOne i j a b c d := by decide

theorem cancel (x y z : E) : x ^^^ y = x ^^^ z → y = z := by
  intro h
  simpa only [← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor] using
    congrArg (fun v => x ^^^ v) h

def Respects (r : V → E) := ∀ i j a b c d : V,
  r a ^^^ r b = r c ^^^ r d →
  r (swap i j a) ^^^ r (swap i j b) = r (swap i j c) ^^^ r (swap i j d)

theorem unique (r : V → E) (inj : Function.Injective r) (cl : Respects r)
    (a b c d : V) (ab : a < b) (cd : c < d) (neq : (a,b) ≠ (c,d)) :
    r a ^^^ r b ≠ r c ^^^ r d := by
  intro h
  obtain ⟨i,j,u⟩ := separates a b c d ab cd neq
  have e := cl i j a b c d h
  simp [OnlyOne] at u
  rcases u with ⟨A,B,C,D⟩|⟨A,B,C,D⟩|⟨A,B,C,D⟩|⟨A,B,C,D⟩
  · rw [B,C,D,← h,BitVec.xor_comm _ (r b),BitVec.xor_comm (r a)] at e
    exact A (inj (cancel _ _ _ e))
  · rw [A,C,D,← h] at e
    exact B (inj (cancel _ _ _ e))
  · rw [A,B,D,h,BitVec.xor_comm _ (r d),BitVec.xor_comm (r (swap i j c))] at e
    exact C (inj (cancel _ _ _ e.symm))
  · rw [A,B,C,h] at e
    exact D (inj (cancel _ _ _ e.symm))

def pairs : List (V × V) := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
theorem noThreeBits (r : V → E) (inj : Function.Injective r) (cl : Respects r) : False := by
  have p : List.Pairwise (fun a b : V × V => a.1 < a.2 ∧ b.1 < b.2 ∧ a ≠ b) pairs := by decide
  let f := fun a : V × V => (r a.1 ^^^ r a.2).toFin
  have k : (pairs.map f).Nodup := by
    apply List.nodup_iff_pairwise_ne.mpr
    apply p.map
    intro a b u e
    exact unique r inj cl a.1 a.2 b.1 b.2 u.1 u.2.1 u.2.2 (by
      simpa only [f,BitVec.toFin_inj] using e)
  have h := k.length_le_of_subset (l₂ := List.finRange (2^3)) (fun {_} _ => List.mem_finRange _)
  rw [List.length_map, List.length_finRange] at h
  exact (by decide : ¬pairs.length ≤ 2^3) h

end Movement
#print axioms Movement.separates
#print axioms Movement.cancel
#print axioms Movement.unique
#print axioms Movement.noThreeBits

namespace Movement

theorem splitOutput {X Y : Type} (f : X → Y → Bool) (x : X) (y : Y) :
    (∀ i j k l, (f i k ^^ f i l) = (f j k ^^ f j l)) ↔
      ∃ p : X → Bool, ∃ q : Y → Bool, ∀ i j, f i j = (p i ^^ q j) := by
  constructor
  · intro h
    refine ⟨fun i => f i y, fun j => f x y ^^ f x j, ?_⟩
    intro i j
    change f i j = (f i y ^^ (f x y ^^ f x j))
    rw [←h i x y j]
    cases f i y <;> cases f i j <;> rfl
  · rintro ⟨p,q,k⟩ i j a b
    rw [k,k,k,k]
    cases p i <;> cases p j <;> cases q a <;> cases q b <;> rfl

theorem obstructCycle (a b c d e f : Bool)
    (h : (a ^^ d) = true) (i : (b ^^ d) = false)
    (j : (b ^^ e) = false) (k : (c ^^ e) = false)
    (l : (c ^^ f) = false) (m : (a ^^ f) = false) : False := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> contradiction
end Movement
#print axioms Movement.splitOutput
#print axioms Movement.obstructCycle
