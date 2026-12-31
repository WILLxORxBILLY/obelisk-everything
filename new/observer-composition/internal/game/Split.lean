import Std
namespace Interleave
set_option autoImplicit false
variable {B C : Type}
-- Each proper branch is one binary scalar query. A list of worlds gives
-- multiplicity one to each actual possibility at the root.
inductive Plan (B C : Type) where
  | done
  | polar (p : B → Bool) (lo hi : Plan B C)
  | role (q : B × C → Bool) (lo hi : Plan B C)
def depth : Plan B C → Nat
  | .done => 0
  | .polar _ l h | .role _ l h => (max (depth l) (depth h)).succ
def separates : Plan B C → List (B × C) → Prop
  | .done, x => x.length ≤ 1
  | .polar f l h, x =>
    separates l (x.filter (fun p => !(f p.1))) ∧ separates h (x.filter (fun p => f p.1))
  | .role f l h, x => separates l (x.filter (fun p => !(f p))) ∧ separates h (x.filter f)

theorem split {A : Type} (x : List A) (f : A → Bool) :
    (x.filter (fun a => !(f a))).length + (x.filter f).length = x.length := by
  induction x with
  | nil => rfl
  | cons a l ih =>
    cases h : f a <;> simp [h] <;> omega

theorem child {T U : Plan B C} : 2^depth T ≤ 2^max (depth T) (depth U) :=
  Nat.pow_le_pow_right (by decide) (Nat.le_max_left _ _)
theorem child' {T U : Plan B C} : 2^depth U ≤ 2^max (depth T) (depth U) :=
  Nat.pow_le_pow_right (by decide) (Nat.le_max_right _ _)

theorem capacity {T : Plan B C} {x : List (B × C)} (h : separates T x) :
    x.length ≤ 2 ^ depth T := by
  induction T generalizing x with
  | done => exact h
  | polar f l r il ir =>
    obtain ⟨a,b⟩ := h
    have u := Nat.le_trans (il a) (child (U:=r))
    have v := Nat.le_trans (ir b) (child' (T:=l))
    have s := split x (fun p => f p.1)
    rw [depth,Nat.pow_succ]
    omega
  | role f l r il ir =>
    obtain ⟨a,b⟩ := h
    have u := Nat.le_trans (il a) (child (U:=r))
    have v := Nat.le_trans (ir b) (child' (T:=l))
    have s := split x f
    rw [depth,Nat.pow_succ]
    omega

def worlds (chs : B → List C) (bs : List B) : List (B × C) :=
  bs.flatMap (fun b => (chs b).map (Prod.mk b))

@[simp] theorem keep {A : Type} (l : List A) : l.filter (fun _ => true) = l := by
  induction l with
  | nil => rfl
  | cons _ _ ih => simp [ih]

theorem polar_filter (chs : B → List C) (bs : List B) (f : B → Bool) :
    (worlds chs bs).filter (fun p => f p.1) = worlds chs (bs.filter f) := by
  induction bs with
  | nil => rfl
  | cons b l ih =>
    unfold worlds at *
    simp only [List.flatMap_cons, List.filter_append, ih, List.filter_cons]
    cases e : f b <;> simp [List.filter_map,Function.comp_def,e]

theorem many (chs : B → List C) (bs : List B) (f : B × C → Bool) (m : Nat)
    (h : ∀ b, m ≤ ((chs b).filter (fun c => !(f (b,c)))).length) :
    bs.length*m ≤ ((worlds chs bs).filter (fun p => !(f p))).length := by
  induction bs with
  | nil => simp
  | cons b l ih =>
    unfold worlds at *
    simp only [List.flatMap_cons,List.filter_append,List.length_append,List.filter_map,
      Function.comp_def,List.length_map,List.length_cons,Nat.succ_mul] at *
    have a := h b
    omega

-- Each allowed role test has at least m zeroes on each virgin chart fibre.
def permitted (chs : B → List C) (m : Nat) : Plan B C → Prop
  | .done => True
  | .polar _ l r => permitted chs m l ∧ permitted chs m r
  | .role f _ _ => ∀ b, m ≤ ((chs b).filter (fun c => !(f (b,c)))).length

theorem firstRole (chs : B → List C) (m : Nat) (h : 2 ≤ m)
    (hc : ∀ b, m ≤ (chs b).length) (bs : List B) (T : Plan B C)
    (hp : permitted chs m T) (ok : separates T (worlds chs bs)) :
    2 * (bs.length*m) ≤ 2 ^ depth T := by
  induction T generalizing bs with
  | done =>
    have n := many chs bs (fun _ => false) m (by simpa using hc)
    simp only [Bool.not_false,keep] at n
    have y : (worlds chs bs).length ≤ 1 := ok
    rw [depth];simp
    by_cases z : bs.length = 0
    · simp [z]
    have w : 1*m ≤ bs.length*m := Nat.mul_le_mul_right _ (by omega)
    omega
  | polar f l r il ir =>
    obtain ⟨a,b⟩ := ok
    obtain ⟨c,d⟩ := hp
    rw [polar_filter chs bs (fun b => !(f b))] at a
    rw [polar_filter chs bs f] at b
    have u := Nat.le_trans (il _ c a) (child (U:=r))
    have v := Nat.le_trans (ir _ d b) (child' (T:=l))
    rw [depth,Nat.pow_succ,← split bs f,Nat.add_mul]
    omega
  | role f l r il ir =>
    obtain ⟨a,_⟩ := ok
    have u := Nat.le_trans (capacity a) (child (U:=r))
    have n := many chs bs f m hp
    rw [depth,Nat.pow_succ]
    omega

theorem six (chs : B → List C) (hc : ∀ b, 20 ≤ (chs b).length)
    (bs : List B) (h : bs.length = 13888) (T : Plan B C)
    (hp : permitted chs 20 T) (ok : separates T (worlds chs bs)) :
    20 ≤ depth T := by
  have p := firstRole chs 20 (by decide) hc bs T hp ok
  rw [h] at p
  apply Classical.byContradiction
  intro q
  have k : 2^depth T ≤ 2^19 := Nat.pow_le_pow_right (by decide) (by omega)
  omega

-- A fixed-list kernel difference can always be completed with admissible offsets.
theorem overlap {A : Type} (univ x y : List A) (hx : x.Nodup) (hy : y.Nodup)
    (sx : x ⊆ univ) (sy : y ⊆ univ) (hu : univ.length < x.length + y.length) :
    ∃ a, a ∈ x ∧ a ∈ y := by
  apply Classical.byContradiction
  intro h
  have dis : (x++y).Nodup := by
    rw [List.nodup_append]
    exact ⟨hx,hy,fun a ha b hb e => h ⟨a,ha,e.symm ▸ hb⟩⟩
  have sub : x++y ⊆ univ := by
    intro a ha
    exact (List.mem_append.mp ha).elim (@sx a) (@sy a)
  have p := dis.length_le_of_subset sub
  rw [List.length_append] at p
  omega
#print axioms capacity
#print axioms firstRole
#print axioms six
#print axioms overlap
end Interleave
