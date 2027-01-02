import Release
namespace LocalReturn
open Future
variable {I : Type} {side : I → Bool} {p : Plan side}
def Edge (p : Plan side) (a d : I) :=
  ∃ i j, p.src d = some (i,j) ∧ (a = i ∨ a = j)

-- 0 and 3 look identical to a local cell. The distinction is for the proof.

def busy (z : (Fin 4)) := z = 1 ∨ z = 2
def fits (a b : (Fin 4)) : Prop :=
  (b = 0 → a = 0 ∨ a = 1) ∧ (busy b → busy a) ∧ (b = 3 → a = 2 ∨ a = 3)
def Sound (p : Plan side) (s : I → (Fin 4)) := ∀ a d, Edge p a d → fits (s a) (s d)
def Can (p : Plan side) (s : I → (Fin 4)) (d : I) :=
  (s d = 0 ∧ ∀ a, Edge p a d → s a = 1) ∨
  (s d = 1 ∧ ∀ b, Edge p d b → busy (s b)) ∨
  (s d = 2 ∧ (∀ a, Edge p a d → s a = 2) ∧ (∀ b, Edge p d b → ¬busy (s b)))
def Jump (p : Plan side) (s t : I → (Fin 4)) :=
  ∀ d, t d = s d ∨ (Can p s d ∧ (t d).val = (s d).val + 1)
def Between (a b c d : (Fin 4)) :=
  (c = a ∨ (c.val = a.val + 1 ∧ (a = 1 → busy b) ∧ (a = 2 → ¬ busy b))) ∧
  (d = b ∨ (d.val = b.val + 1 ∧ (b = 0 → a = 1) ∧ (b = 2 → a = 2)))

theorem edgeStep (a b c d : Fin 4) (h : fits a b) (m : Between a b c d) : fits c d := by
  simp only [fits,Between,busy] at *
  omega

theorem invariant {s t : I → (Fin 4)} (h : Sound p s) (m : Jump p s t) : Sound p t := by
  intro a d e
  apply edgeStep _ _ _ _ (h _ _ e)
  constructor
  · rcases m a with z|⟨u,v⟩
    · exact .inl z
    right;refine ⟨v,?_ ,?_⟩
    · intro w
      rcases u with ⟨g,_⟩|⟨_,l⟩|⟨g,_⟩
      · omega
      · exact l d e
      · omega
    · intro w
      rcases u with ⟨g,_⟩|⟨g,_⟩|⟨_,_,l⟩
      · omega
      · omega
      · exact l d e
  · rcases m d with z|⟨u,v⟩
    · exact .inl z
    right;refine ⟨v,?_ ,?_⟩
    · intro w
      rcases u with ⟨_,l⟩|⟨g,_⟩|⟨g,_⟩
      · exact l a e
      · omega
      · omega
    · intro w
      rcases u with ⟨g,_⟩|⟨g,_⟩|⟨_,l,_⟩
      · omega
      · omega
      · exact l a e

def Founded (p : Plan side) (s : I → (Fin 4)) := ∀ i, s i ≠ 0 → Settled p i
theorem moreFounded {s t : I → (Fin 4)} (h : Founded p s) (m : Jump p s t) : Founded p t := by
  intro d a
  by_cases v : s d = 0
  · have b : ∀ i, Edge p i d → s i = 1 := by
      rcases m d with e|⟨⟨_,g⟩|⟨u,_⟩|⟨u,_⟩,_⟩
      · exact (a (e.trans v)).elim
      · exact g
      · omega
      · omega
    cases e : p.src d with
    | none => exact .root d e
    | some z =>
      obtain ⟨i,j⟩ := z
      exact .via d i j e (h i (by rw [b i ⟨i,j,e,.inl rfl⟩];decide))
        (h j (by rw [b j ⟨i,j,e,.inr rfl⟩];decide))
  · exact h _ v

-- If a non-root is visibly empty after release, its parents prevent restarting.
theorem noRestart {s : I → (Fin 4)} (h : Sound p s) {d i : I} (e : Edge p i d)
    (u : s d = 3) : s i ≠ 1 := by
  have a := (h i d e).2.2 u
  omega

theorem earlier {s : I → (Fin 4)} (h : Sound p s) (stop : ∀ d, ¬ Can p s d)
    {d : I} (f : Settled p d) : s d ≠ 0 := by
  induction f with
  | root d e =>
    intro a;apply stop d;left;refine ⟨a,?_⟩
    rintro i ⟨x,y,b,_⟩;rw [e] at b;contradiction
  | via d i j e _ _ a b =>
    intro u;apply stop d;left;refine ⟨u,?_⟩
    rintro l ⟨x,y,z,q⟩
    rw [e] at z;cases z
    rcases q with rfl|rfl
    · exact ((h _ _ ⟨_,_,e,.inl rfl⟩).1 u).resolve_left a
    · exact ((h _ _ ⟨_,_,e,.inr rfl⟩).1 u).resolve_left b

theorem noOpen (ac : Acyclic p) {s : I → (Fin 4)} (h : Sound p s)
    (stop : ∀ d, ¬ Can p s d) (i : I) : s i ≠ 1 := by
  intro a
  apply stop i;right;left;refine ⟨a,?_⟩
  intro d e
  have b := earlier h stop (ac d)
  have c := (h _ _ e).2.2
  unfold busy;omega

-- A finite graph in which every member of a nonempty region has a
-- successor in that region cannot have finite derivations at every vertex.
def depthOK (p : Plan side) : Nat → I → Prop
  | 0, d => p.src d = none
  | n+1, d => ∀ i, Edge p i d → depthOK p n i

theorem depthMono {d : I} {n m : Nat} (a : depthOK p n d) (le : n ≤ m) :
    depthOK p m d := by
  induction n generalizing m d with
  | zero =>
    cases m with
    | zero => exact a
    | succ m =>
      simp only [depthOK] at a ⊢
      rintro i ⟨x,y,e,_⟩;rw [a] at e;contradiction
  | succ n ih =>
    cases m with
    | zero => omega
    | succ m =>
      simp only [depthOK] at a ⊢
      exact fun i e => ih (a i e) (by omega)

theorem finiteDepth {d : I} (f : Settled p d) : ∃ n, depthOK p n d := by
  induction f with
  | root d e => exact ⟨0,by rw [depthOK];exact e⟩
  | via d i j e _ _ a b =>
    obtain ⟨n,g⟩ := a
    obtain ⟨m,f⟩ := b
    refine ⟨n+m+1,?_⟩
    rw [depthOK]
    rintro l ⟨x,y,z,q⟩
    rw [e] at z;cases z
    rcases q with rfl|rfl
    · exact depthMono g (by omega)
    · exact depthMono f (by omega)

theorem height (small : Small I) (ac : Acyclic p) : ∃ n, ∀ i, depthOK p n i := by
  have aux (xs : List I) : ∃ n, ∀ i ∈ xs, depthOK p n i := by
    induction xs with
    | nil => exact ⟨0,by simp⟩
    | cons x xs ih =>
      obtain ⟨n,a⟩ := ih
      obtain ⟨m,b⟩ := finiteDepth (ac x)
      refine ⟨n+m,?_⟩
      intro i h
      rcases List.mem_cons.mp h with rfl|q
      · exact depthMono b (by omega)
      · exact depthMono (a _ q) (by omega)
  obtain ⟨xs,h⟩ := small
  obtain ⟨n,a⟩ := aux xs
  exact ⟨n,fun i => a i (h i)⟩

theorem drained (small : Small I) (ac : Acyclic p) {s : I → Fin 4} (h : Sound p s)
    (stop : ∀ d, ¬ Can p s d) : ∀ i, s i = 3 := by
  have off (i : I) := earlier h stop (ac i)
  have closed := noOpen ac h stop
  have later (i : I) (a : s i = 2) : ∃ d, Edge p i d ∧ s d = 2 := by
    apply Classical.byContradiction
    intro no
    apply stop i;right;right;refine ⟨a,?_,?_⟩
    · intro l e
      exact ((h _ _ e).2.1 (.inr a)).resolve_left (closed _)
    · intro l e b
      exact no ⟨l,e,b.resolve_left (closed _)⟩
  have long (n : Nat) (i : I) (a : s i = 2) : ∃ d, s d = 2 ∧ ¬depthOK p n d := by
    induction n with
    | zero =>
      obtain ⟨d,⟨x,y,e,_⟩,b⟩ := later i a
      exact ⟨d,b,by rw [depthOK,e];simp⟩
    | succ n ih =>
      obtain ⟨d,b,c⟩ := ih
      obtain ⟨j,e,f⟩ := later d b
      exact ⟨j,f,by rw [depthOK];intro g;exact c (g d e)⟩
  obtain ⟨n,m⟩ := height small ac
  intro i
  have ne : s i ≠ 2 := by
    intro a
    obtain ⟨d,_,c⟩ := long n i a
    exact c (m _)
  have := off i
  have := closed i
  omega

-- Strict jumps consume a finite budget, independent of which enabled sites move.
def weight (xs : List I) (s : I → Fin 4) := (xs.map (fun i => (s i).val)).sum
theorem weightUp {s t : I → Fin 4} (m : Jump p s t) (xs : List I) :
    weight xs s ≤ weight xs t ∧ (weight xs s = weight xs t → ∀ i ∈ xs, t i = s i) := by
  induction xs with
  | nil => simp [weight]
  | cons i xs ih =>
    have e : (s i).val ≤ (t i).val := by rcases m i with a|⟨_,a⟩ <;> omega
    simp only [weight,List.map_cons,List.sum_cons] at *
    refine ⟨by omega,?_⟩
    intro q j b
    rcases List.mem_cons.mp b with rfl|r
    · omega
    · exact ih.2 (by omega) _ r

theorem finiteRun {s t : I → Fin 4} (xs : List I) (all : ∀ i, i ∈ xs)
    (m : Jump p s t) (diff : t ≠ s) : weight xs s < weight xs t := by
  have z := weightUp m xs
  exact Nat.lt_of_le_of_ne z.1 fun eq => diff (funext fun i => z.2 eq i (all i))
