import Joint.Probe
namespace Directions
namespace Static
set_option maxHeartbeats 1500000
structure Matching (I : Type) where
  F : I → Type
  inhabited : ∀ i, Nonempty (F i)
  two : ∀ i (x y : F i), x ≠ y → ∀ z : F i, z = x ∨ z = y
  T : ∀ i j, F i → F j
  id : ∀ i x, T i i x = x
  inv : ∀ i j x, T j i (T i j x) = x

variable {I Y : Type} (M : Matching I)
abbrev Pick := ∀ i, M.F i
def Section := ∃ a : Pick M, ∀ i j, M.T i j (a i) = a j
def Twist (i j k : I) := ∀ x, M.T j k (M.T i j x) ≠ M.T i k x
def Sees (r : ∀ i, M.F i → Y) (i : I) := Function.Injective (r i)
def Lawful (r : ∀ i, M.F i → Y) := ∀ i j x y, r i x = r i y →
  r j (M.T i j x) = r j (M.T i j y)
def Joint (r : ∀ i, M.F i → Y) := ∃ a : Pick M, ∀ i j, r j (M.T i j (a i)) = r j (a j)
def Local (r : ∀ i, M.F i → Y) := ∃ a : Pick M, ∀ i j, ∃ x,
  r i x = r i (a i) ∧ r j (M.T i j x) = r j (a j)
def FlatOn (S : I → Prop) := ∀ i j k, S i → S j → S k → ¬ Twist M i j k

theorem inj (i j : I) : Function.Injective (M.T i j) := by
  intro x y h
  simpa only [M.inv] using congrArg (M.T j i) h

theorem uniform (i j k : I) (x : M.F i)
    (e : M.T j k (M.T i j x) = M.T i k x) (y : M.F i) :
    M.T j k (M.T i j y) = M.T i k y := by
  by_cases h : M.T j k (M.T i j y) = M.T i k y
  · exact h
  rcases M.two k _ _ h (M.T i k x) with t|t
  · rw [← e] at t
    rw [← (inj M i j ((inj M j k) t))]
    exact e
  · rw [← (inj M i k t)]
    exact e

theorem twist_at (i j k : I) (x : M.F i) :
    Twist M i j k ↔ M.T j k (M.T i j x) ≠ M.T i k x := by
  constructor
  · exact fun d => d x
  · exact fun h y e => h (uniform M i j k y e x)

theorem obstruction (o : I) :
    ¬ Section M ↔ ∃ j k, Twist M o j k := by
  constructor
  · intro no
    obtain ⟨x⟩ := M.inhabited o
    apply Classical.byContradiction
    intro none
    apply no
    refine ⟨fun i => M.T o i x,fun j k => ?_⟩
    exact Classical.byContradiction fun h => none ⟨j,k,(twist_at M o j k x).mpr h⟩
  · rintro ⟨j,k,b⟩ ⟨a,h⟩
    apply b (a o)
    rw [h,h,h]

theorem distinct (i j k : I) (h : Twist M i j k) : i ≠ j ∧ j ≠ k ∧ i ≠ k := by
  obtain ⟨x⟩ := M.inhabited i
  specialize h x
  refine ⟨?_,?_,?_⟩ <;> rintro rfl <;> simp [M.id,M.inv] at h

variable (r : ∀ i, M.F i → Y)
theorem blind (i : I) (e : ¬ Sees M r i) (x y : M.F i) : r i x = r i y := by
  apply Classical.byContradiction
  intro ne
  apply e
  have d : x ≠ y := fun h => ne (congrArg (r i) h)
  intro a b h
  rcases M.two i _ _ d a with rfl|rfl <;> rcases M.two i _ _ d b with t|t <;>
    subst b <;> first | rfl | exact (ne h).elim | exact (ne h.symm).elim

theorem full_or_trivial (law : Lawful M r) (o : I) (e : Sees M r o) :
    ∀ i, Sees M r i :=
  fun i _ _ h => inj M i o (e (law i o _ _ h))

theorem joint_iff :
    Joint M r ↔ ∀ i j k, Sees M r i → Sees M r k → ¬ Twist M i j k := by
  classical
  constructor
  · rintro ⟨a,h⟩ i j k u v bad
    apply bad (a i)
    have s : M.T i j (a i) = a j := by
      rw [← u (h j i),M.inv]
    rw [s,v (h j k),v (h i k)]
  · intro h
    by_cases e : ∃ o, Sees M r o
    · obtain ⟨o,ho⟩ := e
      obtain ⟨x⟩ := M.inhabited o
      refine ⟨fun i => M.T o i x,fun i j => ?_⟩
      by_cases u : Sees M r j
      · exact congrArg (r j) (Classical.byContradiction fun d =>
          h o i j ho u ((twist_at M o i j x).mpr d))
      · exact blind M r j u _ _
    · exact ⟨fun i => Classical.choice (M.inhabited i),
        fun _ j => blind M r j (fun z => e ⟨j,z⟩) _ _⟩

theorem local_iff : Local M r ↔ FlatOn M (Sees M r) := by
  classical
  constructor
  · rintro ⟨a,h⟩
    have f (i j : I) (u : Sees M r i) (v : Sees M r j) : M.T i j (a i) = a j := by
      obtain ⟨x,l,t⟩ := h i j
      rw [← u l,v t]
    intro i j k u v w bad
    apply bad (a i)
    rw [f i j u v,f j k v w,f i k u w]
  · intro h
    by_cases e : ∃ o, Sees M r o
    · obtain ⟨o,ho⟩ := e
      obtain ⟨x⟩ := M.inhabited o
      refine ⟨fun i => M.T o i x,fun i j => ?_⟩
      by_cases u : Sees M r i
      · refine ⟨_,rfl,?_⟩
        by_cases v : Sees M r j
        · exact congrArg (r j) (Classical.byContradiction fun d =>
            h o i j ho u v ((twist_at M o i j x).mpr d))
        · exact blind M r j v _ _
      · exact ⟨M.T j i (M.T o j x),blind M r i u _ _,by rw [M.inv]⟩
    · exact ⟨fun i => Classical.choice (M.inhabited i),fun _ j =>
        ⟨_,rfl,blind M r j (fun z => e ⟨j,z⟩) _ _⟩⟩

theorem survives_iff (no : ¬ Section M) (law : Lawful M r) (o : I) :
    (¬ Local M r) ↔ (¬ Joint M r) ∧ ∀ i, Recover (r i) id := by
  have d (i : I) : Recover (r i) id ↔ Sees M r i := by
    rw [fibre]
    exact ⟨fun h _ _ => h _ _,fun h _ _ e => h e⟩
  simp only [d,joint_iff,local_iff]
  obtain ⟨j,k,t⟩ := (obstruction M o).mp no
  constructor
  · intro e
    have s : ∀ i, Sees M r i := by
      apply full_or_trivial M r law o
      intro x y h
      by_cases p : Sees M r o
      · exact p h
      · exact (e (fun i _ _ a => (p (full_or_trivial M r law i a o)).elim)).elim
    exact ⟨fun a => a o j k (s o) (s k) t,s⟩
  · exact fun h a => a o j k (h.2 o) (h.2 j) (h.2 k) t

theorem erased : Lawful M (fun _ _ => ()) ∧ Local M (fun _ _ => ()) ∧
    Joint M (fun _ _ => ()) := by
  let a := fun i => Classical.choice (M.inhabited i)
  exact ⟨fun _ _ _ _ _ => rfl,⟨a,fun i _ => ⟨a i,rfl,rfl⟩⟩,⟨a,fun _ _ => rfl⟩⟩


theorem local_minimum : ¬ Local M r ↔ ∃ i j k,
    Sees M r i ∧ Sees M r j ∧ Sees M r k ∧ Twist M i j k := by
  classical
  rw [local_iff]
  unfold FlatOn
  constructor
  · intro h
    apply Classical.byContradiction
    exact fun e => h fun i j k a b c d => e ⟨i,j,k,a,b,c,d⟩
  · rintro ⟨i,j,k,a,b,c,d⟩ h
    exact h i j k a b c d

theorem joint_minimum : ¬ Joint M r ↔ ∃ i j k,
    Sees M r i ∧ Sees M r k ∧ Twist M i j k := by
  classical
  rw [joint_iff]
  constructor
  · intro h
    apply Classical.byContradiction
    exact fun e => h fun i j k a b d => e ⟨i,j,k,a,b,d⟩
  · rintro ⟨i,j,k,a,b,d⟩ h
    exact h i j k a b d

theorem lawful_equivalence (law : Lawful M r) : Local M r ↔ Joint M r := by
  constructor
  · rintro ⟨a,h⟩
    refine ⟨a,fun i j => ?_⟩
    obtain ⟨x,l,t⟩ := h i j
    exact (law i j _ _ l.symm).trans t
  · rintro ⟨a,h⟩
    exact ⟨a,fun i j => ⟨a i,rfl,h i j⟩⟩

theorem exact_reflection (no : ¬ Section M) (law : Lawful M r) (o : I) :
    (¬ Local M r) ↔ ∀ i, Recover (r i) id := by
  constructor
  · exact fun h => ((survives_iff M r no law o).mp h).2
  · intro all l
    obtain ⟨a,h⟩ := (lawful_equivalence M r law).mp l
    exact no ⟨a,fun i j => (fibre _ _).mp (all j) _ _ (h i j)⟩

theorem disagreement (i j k : I) (t : Twist M i j k) (x : M.F i) :
    Recover (r k) id ↔ r k (M.T j k (M.T i j x)) ≠ r k (M.T i k x) := by
  rw [fibre]
  constructor
  · exact fun h e => t x (h _ _ e)
  · intro n a b e
    apply Classical.byContradiction
    intro ne
    exact n (blind M r k (fun d => ne (d e)) _ _)

theorem frozen (i j k : I) (t : Twist M i j k) (x : M.F i) :
    let endpt := fun a : Bool => if a then M.T j k (M.T i j x) else M.T i k x
    (¬ Recover (fun _ : Bool => (i,j,k)) endpt) ∧ Recover id endpt ∧
    (¬ Recover (fun _ : Bool => (i,j,k)) id) := by
  dsimp
  simp only [fibre]
  exact ⟨fun h => t x (h true false trivial),fun _ _ e => by cases e; rfl,
    fun h => Bool.false_ne_true (h false true trivial)⟩



def binary (I : Type) [DecidableEq I] : Matching I where
  F _ := Bool
  inhabited _ := ⟨false⟩
  two _ := by
    exact (by decide : ∀ x y : Bool, x ≠ y → ∀ z : Bool, z = x ∨ z = y)
  T i j a := if i = j then a else !a
  id _ _ := by simp
  inv i j a := by
    by_cases e : i = j
    · simp [e]
    · simp [e,Ne.symm e]

abbrev Three := Fin 3
abbrev tri := binary Three

theorem odd : Twist tri 0 1 2 := by
  unfold Twist
  intro x
  change Bool at x
  change (!(!x)) ≠ !x
  cases x <;> decide

theorem impossible : ¬ Section tri := (obstruction tri 0).mpr ⟨1,2,odd⟩

def view (p : Three → Bool) (i : Three) (x : tri.F i) : Bool := p i && x
theorem reads (p : Three → Bool) (i : Three) : Sees tri (view p) i ↔ p i = true := by
  constructor
  · intro e
    cases h : p i
    · exact (Bool.false_ne_true (@e false true (by simp [view,h]))).elim
    · rfl
  · intro e a b h
    change Bool at a b
    change (p i && a) = (p i && b) at h
    rw [e] at h
    cases a <;> cases b <;> first | rfl | contradiction

theorem local_three (p : Three → Bool) :
    ¬ Local tri (view p) ↔ ∀ i, p i = true := by
  rw [local_minimum]
  simp only [reads]
  constructor
  · rintro ⟨i,j,k,a,b,c,t⟩ x
    obtain ⟨d,e,f⟩ := distinct tri _ _ _ t
    have u : ∀ i j k x : Three, i ≠ j → j ≠ k → i ≠ k → x=i ∨ x=j ∨ x=k := by decide
    rcases u i j k x d e f with rfl|rfl|rfl <;> assumption
  · exact fun h => ⟨0,1,2,h _,h _,h _,odd⟩

theorem joint_two (p : Three → Bool) :
    ¬ Joint tri (view p) ↔ ∃ i k, i ≠ k ∧ p i = true ∧ p k = true := by
  rw [joint_minimum]
  simp only [reads]
  constructor
  · rintro ⟨i,j,k,a,b,t⟩
    exact ⟨i,k,(distinct tri i j k t).2.2,a,b⟩
  · rintro ⟨i,k,d,a,b⟩
    have e : ∀ i k : Three, i ≠ k → ∃ j, ∀ x : Bool,
        (if j = k then (if i = j then x else !x) else !(if i = j then x else !x)) ≠
          (if i = k then x else !x) := by decide
    obtain ⟨j,h⟩ := e i k d
    exact ⟨i,j,k,a,b,h⟩

theorem no_switch_bias : ∀ i j (x : Bool), tri.T i j (!x) = !(tri.T i j x) := by
  intro i j x
  change (if i = j then !x else !(!x)) = !(if i = j then x else !x)
  split <;> rfl

theorem no_fixed_side (i : Three) : ¬ ∃ x : tri.F i, (!x) = x := by
  change ¬ ∃ x : Bool, (!x) = x
  decide

theorem no_occurrence : ¬ Recover (fun _ : Bool => ((0,1,2) : Three × Three × Three)) id ∧
    Recover (fun x : Bool => x) id := by
  rw [fibre,fibre]
  exact ⟨fun h => Bool.false_ne_true (h false true rfl),fun _ _ h => h⟩

theorem too_little (w : Bool × Bool × Bool → Bool)
    (p : ∀ a b c, w (a,b,c) = (a ^^ b ^^ c)) :
    ¬ Recover (fun z : Bool × Bool × Bool => (z.1,z.2.1)) w ∧
    Recover (fun z : Bool × Bool × Bool => z.1 ^^ z.2.1 ^^ z.2.2) w := by
  rw [fibre,fibre]
  constructor
  · intro h
    have t := h (false,false,false) (false,false,true) rfl
    rw [p,p] at t
    contradiction
  · rintro ⟨a,b,c⟩ ⟨d,e,f⟩ h
    rw [p,p]; exact h


theorem arbitrary_static (R : Matching I → Y) :
    ¬ Recover (fun _ : Bool => R M) id := by
  rw [fibre]
  exact fun h => Bool.false_ne_true (h false true rfl)

theorem minimum_flag (R : Matching I → Y) (tag : Bool → Y) :
    Recover (fun b => (R M,tag b)) id ↔ tag false ≠ tag true := by
  rw [fibre]
  constructor
  · exact fun h e => Bool.false_ne_true (h false true (Prod.ext rfl e))
  · intro n a b e
    have u : tag a = tag b := congrArg Prod.snd e
    cases a <;> cases b <;> first | rfl | exact (n u).elim | exact (n u.symm).elim

theorem one_separation (law : Lawful M r) (i : I) (x y : M.F i) (h : r i x ≠ r i y) :
    ∀ j, Recover (r j) id := by
  have s : Sees M r i := Classical.byContradiction fun e => h (blind M r i e x y)
  intro j
  rw [fibre]
  exact fun _ _ e => full_or_trivial M r law i s j e

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms inj
#print axioms uniform
#print axioms twist_at
#print axioms obstruction
#print axioms distinct
#print axioms blind
#print axioms full_or_trivial
#print axioms joint_iff
#print axioms local_iff
#print axioms survives_iff
#print axioms erased
#print axioms local_minimum
#print axioms joint_minimum
#print axioms lawful_equivalence
#print axioms exact_reflection
#print axioms disagreement
#print axioms frozen
#print axioms odd
#print axioms impossible
#print axioms reads
#print axioms local_three
#print axioms joint_two
#print axioms no_switch_bias
#print axioms no_fixed_side
#print axioms no_occurrence
#print axioms too_little
#print axioms arbitrary_static
#print axioms minimum_flag
#print axioms one_separation
end Static
end Directions
