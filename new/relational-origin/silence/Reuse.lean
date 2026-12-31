import Std
namespace Reuse
variable {S : Type} (F : Nat → S → S)
def rpt (j : Nat) (s : S) : Nat → S
  | 0 => s
  | k+1 => F j (rpt j s k)

-- Smallest index is the last applied block.
def encode (s : S) (i : Nat) : List Nat → S
  | [] => s
  | n::ns => rpt F i (encode s (i+1) ns) n

variable (ever : Nat → S → Prop)
def Update := ∀ i j s, ever i (F j s) ↔ i = j ∨ ever i s
def LeftCancel := ∀ j s t, F j s = F j t → s = t

theorem occurs (u : Update F ever) (i j n : Nat) (s : S) :
    ever i (rpt F j s n) ↔ (0 < n ∧ i=j) ∨ ever i s := by
  induction n with
  | zero => simp [rpt]
  | succ k ih =>
    rw [rpt,u,ih]
    by_cases h : i=j <;> simp [h]

theorem older (u : Update F ever) (s : S) (fresh : ∀ i, ¬ever i s)
    (l : List Nat) (i j : Nat) (lt : i < j) :
    ¬ever i (encode F s j l) := by
  induction l generalizing j with
  | nil => exact fresh _
  | cons n ns ih =>
    rw [encode,occurs F ever u]
    simp [Nat.ne_of_lt lt,ih (j+1) (by omega)]

theorem cancel (u : Update F ever) (c : LeftCancel F) (i : Nat) (s t : S)
    (a : ¬ever i s) (b : ¬ever i t) (m n : Nat)
    (e : rpt F i s m = rpt F i t n) : m=n ∧ s=t := by
  induction m generalizing n with
  | zero =>
    cases n with
    | zero => exact ⟨rfl,e⟩
    | succ n =>
      rw [rpt] at e
      have h := (occurs F ever u i i (n+1) t).mpr (.inl ⟨by omega,rfl⟩)
      exact False.elim (a (e.symm ▸ h))
  | succ m ih =>
    cases n with
    | zero =>
      have h := (occurs F ever u i i (m+1) s).mpr (.inl ⟨by omega,rfl⟩)
      have z : rpt F i s (m+1) = t := e
      exact False.elim (b (z ▸ h))
    | succ n =>
      have k := ih n (c i _ _ e)
      exact ⟨congrArg Nat.succ k.1,k.2⟩

theorem sorted (u : Update F ever) (c : LeftCancel F) (s : S)
    (fresh : ∀ i, ¬ever i s) (i : Nat) (l r : List Nat) (len : l.length = r.length)
    (eq : encode F s i l = encode F s i r) : l = r := by
  induction l generalizing i r with
  | nil => cases r with
    | nil => rfl
    | cons => simp at len
  | cons n ns ih =>
    cases r with
    | nil => simp at len
    | cons m ms =>
      have k := cancel F ever u c i _ _ (older F ever u s fresh ns i (i+1) (by omega))
        (older F ever u s fresh ms i (i+1) (by omega)) n m eq
      rw [k.1,ih (i+1) ms (by simpa using len) k.2]

-- Compatible positive supports can extend observed ones. No fairness premise.
variable {I : Type}
def Included (s t : I → Prop) := ∀ i, s i → t i
def Certified (legal : (I → Prop) → Prop) (seen : I → Prop) :=
  ∀ actual, legal actual → Included seen actual → Included actual seen

theorem antichain (legal : (I → Prop) → Prop) :
    (∀ h, legal h → Certified legal h) ↔
    (∀ h k, legal h → legal k → Included h k → Included k h) := by
  constructor
  · exact fun f h k s t => f h s k t
  · exact fun f h s k t => f h k s t

#print axioms sorted
#print axioms antichain
end Reuse
