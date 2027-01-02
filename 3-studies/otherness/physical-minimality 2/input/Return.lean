import Std

/-! When one hidden start can return after every test, finite closed
reference states suffice to exchange two quantifiers. Reference updates
can merge states. No simultaneous reset or reference inverse is used.

First prove a general elimination lemma. Then specialize it to observing
only the XOR of each adjacent pair of answers along a word. Finally prove
the return condition for finite hidden systems with injective updates. -/
namespace ChangeQuestion.Return
set_option autoImplicit false

variable {W C H Q : Type}

/-- A passing candidate must pass the first test and, after advancing,
pass the remaining test. The advance may depend on the first test.
Each failed test eliminates one candidate from the current list. -/
theorem finite_tests [Nonempty W] (pool : List C) (ok : C → W → Prop)
    (chain : ∀ w, ∃ (advance : C → C) (join : W → W),
      (∀ c ∈ pool, advance c ∈ pool) ∧
      ∀ c v, ok c (join v) → ok c w ∧ ok (advance c) v)
    (fits : ∀ w, ∃ c ∈ pool, ok c w) :
    ∃ c ∈ pool, ∀ w, ok c w := by
  have reduce (n : Nat) (xs : List C) (size : xs.length = n)
      (sub : xs ⊆ pool) (live : ∀ w, ∃ c ∈ xs, ok c w) :
      ∃ c ∈ pool, ∀ w, ok c w := by
    induction n generalizing xs with
    | zero =>
      obtain ⟨c,hc,_⟩ := live (Classical.choice (inferInstance : Nonempty W))
      simp [List.length_eq_zero_iff.mp size] at hc
    | succ n ih =>
      cases xs with
      | nil => simp at size
      | cons c cs =>
        by_cases h : ∀ w, ok c w
        · exact ⟨c,sub (by simp),h⟩
        obtain ⟨w,bad⟩ := Classical.not_forall.mp h
        obtain ⟨advance,join,closed,split⟩ := chain w
        apply ih (cs.map advance) (by simpa using size)
        · intro d hd
          obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hd
          exact closed a (sub (by simp [ha]))
        · intro v
          obtain ⟨d,hd,pass⟩ := live (join v)
          obtain ⟨front,back⟩ := split d v pass
          rcases List.mem_cons.mp hd with rfl | tail
          · exact False.elim (bad front)
          exact ⟨advance d,List.mem_map.mpr ⟨d,tail,rfl⟩,back⟩
  exact reduce pool.length pool rfl (fun _ h => h) fits

structure Machine (Q H : Type) where
  step : Q → H → H
  answer : Q → H → Bool

def go (M : Machine Q H) (s : H) : List Q → H
  | [] => s
  | q::w => go M (M.step q s) w

theorem append (M : Machine Q H) (s : H) (u v : List Q) :
    go M s (u ++ v) = go M (go M s u) v := by
  induction u generalizing s with
  | nil => rfl
  | cons q u ih => exact ih (M.step q s)

def Returns (M : Machine Q H) (s : H) : Prop :=
  ∀ w, ∃ r, go M s (w ++ r) = s

/-- A single comparison made from two consecutive answers. -/
def diff (M : Machine Q H) (s : H) (q r : Q) :=
  xor (M.answer q s) (M.answer r (M.step q s))

/-- Every adjacent pair agrees in its disagreement bit. No comparison
between distinct runs, or absolute answer bit, is needed for this test. -/
def Agrees (A : Machine Q H) (B : Machine Q C) (s : H) (c : C) (w : List Q) : Prop :=
  ∀ u q r v, w = u ++ q::r::v →
    diff A (go A s u) q r = diff B (go B c u) q r

theorem cut {A : Machine Q H} {B : Machine Q C} {s : H} {c : C} (u v : List Q)
    (pass : Agrees A B s c (u ++ v)) :
    Agrees A B s c u ∧ Agrees A B (go A s u) (go B c u) v := by
  constructor
  · intro p q r t eq
    exact pass p q r (t ++ v) (by simp [eq])
  · intro p q r t eq
    rw [← append,← append]
    exact pass (u ++ p) q r t (by simp [eq])

theorem fixed (A : Machine Q H) (B : Machine Q C) (s : H) (pool : List C)
    (reset : Returns A s)
    (closed : ∀ q c, c ∈ pool → B.step q c ∈ pool)
    (fits : ∀ w, ∃ c ∈ pool, Agrees A B s c w) :
    ∃ c ∈ pool, ∀ w, Agrees A B s c w := by
  apply finite_tests pool (Agrees A B s) _ fits
  intro w
  obtain ⟨r,back⟩ := reset w
  refine ⟨fun c => go B c (w ++ r),fun v => (w ++ r) ++ v,?_,?_⟩
  · have stays (u : List Q) (c : C) (hc : c ∈ pool) : go B c u ∈ pool := by
      induction u generalizing c with
      | nil => exact hc
      | cons q u ih => exact ih _ (closed q c hc)
    exact stays _
  · intro c v h
    obtain ⟨front,tail⟩ := cut (w ++ r) v h
    rw [back] at tail
    exact ⟨(cut w r front).1,tail⟩

/-- A word acts injectively whenever each individual update does. -/
theorem word_injective (M : Machine Q H) (inj : ∀ q, Function.Injective (M.step q))
    (w : List Q) : Function.Injective (fun s => go M s w) := by
  induction w with
  | nil => exact fun _ _ h => h
  | cons q w ih => exact fun _ _ h => inj q (ih h)

/-- In a finite reversible hidden system, repetitions of each tested
word eventually return the actual start. If they never did, iterating
the injective word map would give arbitrarily long duplicate-free lists. -/
theorem finite_return (M : Machine Q H) (states : List H) (cover : ∀ s, s ∈ states)
    (inj : ∀ q, Function.Injective (M.step q)) (s : H) : Returns M s := by
  intro w
  let f := fun x => go M x w
  have one : Function.Injective f := word_injective M inj w
  apply Classical.byContradiction
  intro no
  have many (n : Nat) : ∃ l : List H, l.length = n ∧ l.Nodup ∧
      ∀ x ∈ l, ∃ r, f x = go M s (w ++ r) := by
    induction n with
    | zero => exact ⟨[],rfl,by simp⟩
    | succ n ih =>
      obtain ⟨l,len,nd,reach⟩ := ih
      refine ⟨s :: l.map f,by simp [len],List.nodup_cons.mpr ⟨?_,?_⟩,?_⟩
      · intro h
        obtain ⟨x,hx,eq⟩ := List.mem_map.mp h
        obtain ⟨r,hr⟩ := reach x hx
        exact no ⟨r,hr.symm.trans eq⟩
      · apply List.pairwise_map.mpr
        exact nd.imp (fun h e => h (one e))
      · intro x hx
        rcases List.mem_cons.mp hx with rfl | hm
        · exact ⟨[],by simp [f]⟩
        obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hm
        obtain ⟨r,hr⟩ := reach y hy
        exact ⟨r ++ w,by rw [hr,← List.append_assoc,append M s (w ++ r) w]⟩
  obtain ⟨l,len,nd,_⟩ := many (states.length + 1)
  have bound := nd.length_le_of_subset (l₂ := states) (fun x _ => cover x)
  omega

theorem exchange (A : Machine Q H) (B : Machine Q C) (states : List H) (pool : List C)
    (hidden : ∀ s, s ∈ states) (ref : ∀ c, c ∈ pool)
    (inj : ∀ q, Function.Injective (A.step q))
    (fits : ∀ s w, ∃ c, Agrees A B s c w) :
    ∀ s, ∃ c, ∀ w, Agrees A B s c w := by
  intro s
  have live (w : List Q) : ∃ c ∈ pool, Agrees A B s c w := by
    obtain ⟨c,h⟩ := fits s w
    exact ⟨c,ref c,h⟩
  obtain ⟨c,_,h⟩ := fixed A B s pool (finite_return A states hidden inj s)
    (fun _ _ _ => ref _) live
  exact ⟨c,h⟩

end ChangeQuestion.Return
#print axioms ChangeQuestion.Return.finite_tests
#print axioms ChangeQuestion.Return.cut
#print axioms ChangeQuestion.Return.fixed
#print axioms ChangeQuestion.Return.word_injective
#print axioms ChangeQuestion.Return.finite_return
#print axioms ChangeQuestion.Return.exchange
