import Std

/- Reusable binary summaries. Only agreement of the two observed readings
   on triples is needed for the local obstruction. -/
set_option autoImplicit false
namespace Memory
structure Trial (X S : Type) where
  mark : X → S
  join : S → S → S
  read : S → X
  single : ∀ a, read (mark a) = a
  cut : ∀ a b c, read (join (join (mark a) (mark b)) (mark c)) =
    read (join (mark a) (join (mark b) (mark c)))

namespace Trial
variable {X S : Type} (T : Trial X S)
def block (a b : X) := T.join (T.mark a) (T.mark b)
def answer (a b : X) := T.read (T.block a b)
def triple (a b c : X) := T.read (T.join (T.block a b) (T.mark c))

theorem safe (a b c : X)
    (h : T.block a b = T.mark (T.answer a b))
    (k : T.block b c = T.mark (T.answer b c)) :
    T.answer (T.answer a b) c = T.answer a (T.answer b c) := by
  change T.read (T.join (T.mark (T.answer a b)) (T.mark c)) =
    T.read (T.join (T.mark a) (T.mark (T.answer b c)))
  rw [← h, ← k]
  exact T.cut a b c

theorem obstruction (a b c : X)
    (bad : T.answer (T.answer a b) c ≠ T.answer a (T.answer b c)) :
    T.block a b ≠ T.mark (T.answer a b) ∨ T.block b c ≠ T.mark (T.answer b c) := by
  by_cases h : T.block a b = T.mark (T.answer a b)
  · exact Or.inr fun k => bad (T.safe a b c h k)
  · exact Or.inl h

theorem split (a b : X) (h : T.block a b ≠ T.mark (T.answer a b)) :
    ∀ x, T.block a b ≠ T.mark x := by
  intro x e
  have eq : T.answer a b = x := by unfold answer; rw [e, T.single]
  exact h (eq.symm ▸ e : T.block a b = T.mark (T.answer a b))

theorem left (a b c d z : X) (h : T.block a b = T.block c d) :
    T.triple a b z = T.triple c d z := by unfold triple; rw [h]

theorem right (a b c d z : X) (h : T.block a b = T.block c d) :
    T.triple z a b = T.triple z c d := by
  change T.read (T.join (T.join (T.mark z) (T.mark a)) (T.mark b)) =
    T.read (T.join (T.join (T.mark z) (T.mark c)) (T.mark d))
  rw [T.cut, T.cut]
  change T.read (T.join (T.mark z) (T.block a b)) =
    T.read (T.join (T.mark z) (T.block c d))
  rw [h]

/-- Comparing a pair with its single answer. -/
theorem cycle_split (a b c : X) (rot : X → X)
    (nofix : ∀ x, rot x ≠ x) (cycle : T.triple c a b = rot (T.triple a b c)) :
    T.block a b ≠ T.mark c := by
  intro e
  apply nofix (T.triple a b c)
  rw [← cycle]
  unfold triple
  unfold block
  rw [T.cut]
  change T.read (T.join (T.mark c) (T.block a b)) =
    T.read (T.join (T.block a b) (T.mark c))
  rw [e]

/-- Only rotations on triples with three distinct marks are used. -/
theorem reversal (a b c : X) (rot inv : X → X)
    (apart : ∀ x, rot x ≠ inv x)
    (cycle : T.triple c a b = inv (T.triple a b c))
    (back : T.triple c b a = rot (T.triple b a c)) :
    T.block a b ≠ T.block b a := by
  intro e
  apply apart (T.triple a b c)
  have h := T.left a b b a c e
  have k := T.right a b b a c e
  rw [cycle, back, ← h] at k
  exact k.symm
end Trial

/-- The three states are the weights one, two, and three, shifted by one. -/
def cap (a b : Fin 3) : Fin 3 := ⟨min 2 (a.val+b.val+1),by omega⟩
def read3 (x : Fin 3) : Bool := x != 1
def enter3 (x : Bool) : Fin 3 := if x then 0 else 1

theorem three :
    (∀ x, read3 (enter3 x) = x) ∧
    (∀ x y, read3 (cap (enter3 x) (enter3 y)) = !(x && y)) ∧
    (∀ a b c, cap (cap a b) c = cap a (cap b c)) := by decide +kernel

theorem nand_fails :
    let f := fun (a b : Bool) => !(a && b)
    f (f false false) true ≠ f false (f false true) := by decide

/-- The matching upper construction, on an arbitrary set. -/
def ends {X : Type} (u v : X × X) := (u.1,v.2)
theorem square {X : Type} (op : X → X → X) (idem : ∀ a, op a a = a) :
    (∀ a b c : X × X, ends (ends a b) c = ends a (ends b c)) ∧
    (∀ a : X, op a a = a) ∧
    (∀ a b : X, let t := ends (a,a) (b,b); op t.1 t.2 = op a b) :=
  ⟨fun _ _ _ => rfl, idem, fun _ _ => rfl⟩

#print axioms Trial.obstruction
#print axioms Trial.split
#print axioms Trial.cycle_split
#print axioms Trial.reversal
#print axioms three
#print axioms nand_fails
#print axioms square
end Memory

namespace Memory
def third (a b : Fin 3) : Fin 3 := ⟨(6 - (a.val+b.val)) % 3, by omega⟩
def successor (a : Fin 3) : Fin 3 := ⟨(a.val+1)%3, by omega⟩
theorem third_diag : ∀ a, third a a = a := by decide +kernel
theorem third_separate : ∀ a b, a ≠ b → a ≠ third a b ∧ b ≠ third a b := by decide +kernel
theorem third_cases : ∀ a b c d : Fin 3, a ≠ b → c ≠ d → third a b = third c d →
    (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by decide +kernel

namespace Trial
variable {S : Type} (T : Trial (Fin 3) S)
def rep (a b : Fin 3) := if a = b then T.mark a else T.block a b
def DistinctTable := ∀ a b, a ≠ b → T.answer a b = third a b
def Rotation := ∀ a b c, a ≠ b → a ≠ c → b ≠ c →
    T.triple (successor a) (successor b) (successor c) = successor (T.triple a b c)

theorem rotated (cyc : T.Rotation) (a b c : Fin 3)
    (h : a ≠ b) (ha : a ≠ c) (hb : b ≠ c) :
    T.triple c a b ≠ T.triple a b c ∧
    (T.triple a b c = T.triple b a c → T.triple c a b ≠ T.triple c b a) := by
  have ab : successor a ≠ successor b := (by decide +kernel :
    ∀ i j, i ≠ j → successor i ≠ successor j) a b h
  have ac : successor a ≠ successor c := (by decide +kernel :
    ∀ i j, i ≠ j → successor i ≠ successor j) a c ha
  have bc : successor b ≠ successor c := (by decide +kernel :
    ∀ i j, i ≠ j → successor i ≠ successor j) b c hb
  have r := cyc a b c h ha hb
  have s := cyc b a c (Ne.symm h) hb ha
  have rr := cyc _ _ _ ab ac bc
  have ss := cyc _ _ _ (Ne.symm ab) bc ac
  rw [r] at rr
  rw [s] at ss
  have choices : ∀ x y z, x ≠ y → x ≠ z → y ≠ z →
      (successor x = y ∧ successor y = z ∧ successor z = x ∧
       successor (successor x) = z ∧ successor (successor y) = x ∧ successor (successor z) = y) ∨
      (successor x = z ∧ successor y = x ∧ successor z = y ∧
       successor (successor x) = y ∧ successor (successor y) = z ∧ successor (successor z) = x) := by
    decide +kernel
  have p : ∀ x, successor x ≠ x := by decide +kernel
  have q : ∀ x, successor (successor x) ≠ x := by decide +kernel
  have t : ∀ x, successor (successor x) ≠ successor x := by decide +kernel
  rcases choices _ _ _ h ha hb with ⟨u,v,w,i,j,k⟩ | ⟨u,v,w,i,j,k⟩
  · rw [i,j,k] at rr
    rw [u,v,w] at s
    rw [rr,s]
    exact ⟨q _,fun he => by rw [he]; exact t _⟩
  · rw [u,v,w] at r
    rw [i,j,k] at ss
    rw [r,ss]
    exact ⟨p _,fun he => by rw [he]; exact Ne.symm (t _)⟩

theorem off_single (tab : T.DistinctTable) (cyc : T.Rotation)
    (a b : Fin 3) (h : a ≠ b) (x : Fin 3) : T.block a b ≠ T.mark x := by
  apply T.split
  have u := third_separate a b h
  have v := (T.rotated cyc a b _ h u.1 u.2).1
  rw [tab a b h]
  intro e
  apply v
  unfold triple block
  rw [T.cut]
  unfold block at e
  rw [e]

/-- A distinct record for each ordered index. Diagonal indices use a
    singleton. No condition on the answer of a doubled mark is used. -/
theorem nine (tab : T.DistinctTable) (cyc : T.Rotation)
    (a b c d : Fin 3) (e : T.rep a b = T.rep c d) : a = c ∧ b = d := by
  unfold rep at e
  split at e <;> rename_i h
  · subst b
    split at e <;> rename_i k
    · subst d
      have v := congrArg T.read e
      rw [T.single,T.single] at v
      exact ⟨v,v⟩
    · exact False.elim (T.off_single tab cyc c d k a e.symm)
  · split at e <;> rename_i k
    · exact False.elim (T.off_single tab cyc a b h c e)
    · have v : T.answer a b = T.answer c d := congrArg T.read e
      rw [tab a b h,tab c d k] at v
      rcases third_cases a b c d h k v with r|⟨r,s⟩
      · exact r
      · subst d; subst c
        have u := third_separate a b h
        have z := (T.rotated cyc a b _ h u.1 u.2).2
        exact False.elim (z (T.left _ _ _ _ _ e) (T.right _ _ _ _ _ e))
#print axioms nine
end Trial
end Memory
