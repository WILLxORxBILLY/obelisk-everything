import Threshold

/-! Remove the numeric encoding. The final theorem quantifies over arbitrary
subsets of the six optional ordered pairs and literal occurrence of triples. -/
set_option autoImplicit false
namespace OthernessThreshold

abbrev OptionalPair (x y : Label) := x ≠ 0 ∧ y ≠ 0 ∧ x ≠ y
def Joint (b : Bag) (x y : Label) : Prop :=
  ∃ i j k, 0 < b i j k ∧ i ^^^ j = x ∧ j ^^^ k = y

def AllSubsets (d m : Nat) : Prop :=
  ∀ p : Label → Label → Prop, ∃ b : Bag, Legal b d m ∧
    ∀ x y, Joint b x y ↔ (¬ OptionalPair x y ∨ p x y)

theorem sum4_hit (f : Label → Nat) : 0 < sum4 f ↔ ∃ i, 0 < f i := by
  unfold sum4
  constructor
  · intro h
    by_cases a : 0 < f 0
    · exact ⟨0,a⟩
    by_cases c : 0 < f 1
    · exact ⟨1,c⟩
    by_cases e : 0 < f 2
    · exact ⟨2,e⟩
    exact ⟨3,by omega⟩
  · rintro ⟨i,h⟩
    have hs : ∀ i : Label, i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by decide
    rcases hs i with rfl | rfl | rfl | rfl <;> omega

theorem joint_iff (b : Bag) (x y : Label) : Joint b x y ↔ 0 < count b x y := by
  have cancel : ∀ i j : Label, (i ^^^ j) ^^^ j = i ∧ i ^^^ (i ^^^ j) = j := by decide
  unfold count
  rw [sum4_hit]
  constructor
  · rintro ⟨i,j,k,h,rfl,rfl⟩
    exact ⟨j,by rw [(cancel i j).1,(cancel j k).2]; exact h⟩
  · rintro ⟨j,h⟩
    exact ⟨x ^^^ j,j,j ^^^ y,h,(cancel x j).1,(cancel j y).2⟩

theorem forced {b : Bag} (h : Required b) (x y : Label) (hp : ¬ OptionalPair x y) :
    Joint b x y := by
  have cancel : ∀ i : Label, i ^^^ 0 = i ∧ 0 ^^^ i = i := by decide
  by_cases hx : x = 0
  · exact ⟨0,0,y,(h 0 y).1,hx.symm,(cancel y).2⟩
  by_cases hy : y = 0
  · exact ⟨x,0,0,(h 0 x).2.2,(cancel x).1,hy.symm⟩
  have hc : x = y := Classical.byContradiction fun hne => hp ⟨hx,hy,hne⟩
  exact ⟨x,0,x,(h x 0).2.1,(cancel x).1,(cancel x).2.trans hc⟩

abbrev Flags := Bool × Bool × Bool × Bool × Bool × Bool
def code : Flags → Nat
  | (a,b,c,d,e,f) => a.toNat + 2*b.toNat + 4*c.toNat + 8*d.toNat + 16*e.toNat + 32*f.toNat

theorem short (u : Flags) : code u < 64 := by
  have h : ∀ a b c d e f : Bool, code (a,b,c,d,e,f) < 64 := by decide +kernel
  obtain ⟨a,b,c,d,e,f⟩ := u
  exact h a b c d e f

set_option maxHeartbeats 4000000 in
theorem separate (u v : Flags) (eq : code u = code v) : u = v := by
  have h : ∀ a b c d e f g i j k l m : Bool,
      code (a,b,c,d,e,f) = code (g,i,j,k,l,m) → (a,b,c,d,e,f) = (g,i,j,k,l,m) := by
    decide +kernel
  obtain ⟨a,b,c,d,e,f⟩ := u
  obtain ⟨g,i,j,k,l,m⟩ := v
  exact h a b c d e f g i j k l m eq

noncomputable def flags (p : Label → Label → Prop) : Flags := by
  classical
  exact (decide (p 1 2),decide (p 1 3),decide (p 2 1),decide (p 2 3),
    decide (p 3 1),decide (p 3 2))

theorem flags_iff (p r : Label → Label → Prop) :
    flags p = flags r ↔ ∀ x y, OptionalPair x y → (p x y ↔ r x y) := by
  simp only [flags, Prod.mk.injEq, decide_eq_decide]
  constructor
  · rintro ⟨a,b,c,d,e,f⟩ x y h
    have enumeration : ∀ x y, OptionalPair x y →
        (x=1 ∧ y=2) ∨ (x=1 ∧ y=3) ∨ (x=2 ∧ y=1) ∨ (x=2 ∧ y=3) ∨
        (x=3 ∧ y=1) ∨ (x=3 ∧ y=2) := by decide
    rcases enumeration x y h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ |
      ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> assumption
  · intro h
    exact ⟨h 1 2 (by decide), h 1 3 (by decide), h 2 1 (by decide), h 2 3 (by decide),
      h 3 1 (by decide), h 3 2 (by decide)⟩

theorem digit_iff (p : Prop) [Decidable p] (n : Nat) (h : p ↔ 0 < n) :
    (decide p).toNat = digit n := by
  by_cases hn : n = 0
  · have hp : ¬ p := fun hp => by have := h.mp hp; omega
    simp [hp,hn,digit]
  · have hp := h.mpr (by omega)
    simp [hp,hn,digit]

theorem code_joint (b : Bag) : code (flags (Joint b)) = mask b := by
  classical
  simp only [flags, code, mask, digit_iff _ _ (joint_iff b _ _)]

theorem all_iff_free (d m : Nat) : AllSubsets d m ↔ Free d m := by
  constructor
  · intro h i
    obtain ⟨a,_,he⟩ := free3 i
    obtain ⟨b,hb,hr⟩ := h (Joint a)
    have eq : flags (Joint b) = flags (Joint a) := by
      apply (flags_iff _ _).mpr
      intro x y ho
      simp [hr x y, ho]
    exact ⟨b,hb,(code_joint b).symm.trans ((congrArg code eq).trans ((code_joint a).trans he))⟩
  · intro h p
    obtain ⟨b,hb,he⟩ := h ⟨code (flags p),short _⟩
    have eq := separate (flags (Joint b)) (flags p) ((code_joint b).trans he)
    refine ⟨b,hb,?_⟩
    intro x y
    by_cases hp : OptionalPair x y
    · have e := (flags_iff _ _).mp eq x y hp
      exact ⟨fun ha => .inr (e.mp ha), fun hr => e.mpr (hr.resolve_left (fun hn => hn hp))⟩
    · exact ⟨fun _ => .inl hp,fun _ => forced hb.2 x y hp⟩

theorem exact_threshold (d m : Nat) :
    AllSubsets d m ↔ 3 ≤ m ∧ 1 + (3*m+1)/2 ≤ d :=
  (all_iff_free d m).trans (threshold d m)

#print axioms joint_iff
#print axioms all_iff_free
#print axioms exact_threshold
#print axioms sum4_hit
#print axioms forced
#print axioms short
#print axioms separate
#print axioms flags_iff
#print axioms digit_iff
#print axioms code_joint
end OthernessThreshold
