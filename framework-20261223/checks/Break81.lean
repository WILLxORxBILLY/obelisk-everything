/-
Break81.lean -- step 81 under test. Lean 4.15.0 core only. No `sorry`. Definitions as in LawCounts.lean.
-/
namespace Break81
def B (x y : Fin 4) : Bool := x != 0 && y != 0 && x != y
def add (x y : Fin 4) : Fin 4 := ⟨(x.val ^^^ y.val) % 4, Nat.mod_lt _ (by decide)⟩
def T (a x : Fin 4) : Fin 4 := if B x a then add x a else x
abbrev Law := List (Fin 4) → Fin 4 → Fin 4 → Bool
def ChoiceFree (L : Law) : Prop := ∀ a R u v, L (R.map (T a)) (T a u) (T a v) = L R u v
def Unnamed (L : Law) : Prop := ∀ R R' u v, R.Perm R' → L R u v = L R' u v
def Blind (L : Law) : Prop := ∀ z R u v, L (z :: R) u v = L R u v
/-- weaker than Blind: an added item never stops a pair from firing -/
def NeverStops (L : Law) : Prop := ∀ z R u v, L R u v = true → L (z :: R) u v = true

/-- **1. The premises do not give the chain's law.** The law that fires everything, silent pairs included, meets all of them. -/
def always : Law := fun _ _ _ => true
theorem always_meets_all : ChoiceFree always ∧ Unnamed always ∧ Blind always ∧ always [1, 2] 1 2 = true ∧
    always [1, 2] 1 1 = true ∧ B 1 1 = false := ⟨fun _ _ _ _ => rfl, fun _ _ _ _ _ => rfl, fun _ _ _ _ => rfl, rfl, rfl, by decide⟩
/-- a law on meanings alone that no comparison of u and v can express: it tells (0,0) from (u,u) -/
def odd_one : Law := fun _ u v => B u v || (u == v && u != 0)
theorem odd_one_meets_all : ChoiceFree odd_one ∧ Unnamed odd_one ∧ Blind odd_one ∧ odd_one [1, 2] 1 2 = true ∧
    odd_one [] 1 1 = true ∧ odd_one [] 0 0 = false ∧ B 1 1 = B 0 0 :=
  ⟨fun a _ u v => by show (B (T a u) (T a v) || (T a u == T a v && T a u != 0)) = (B u v || (u == v && u != 0)); revert a u v; decide,
   fun _ _ _ _ _ => rfl, fun _ _ _ _ => rfl, by decide, by decide, by decide, by decide⟩

/-- two turns carry (1, 2) to any other pair -/
def all4 : List (Fin 4) := [0, 1, 2, 3]
def wit (u v : Fin 4) : Fin 4 × Fin 4 :=
  ((all4.flatMap (fun a => all4.map (fun b => (a, b)))).find? (fun p => T p.1 (T p.2 1) == u && T p.1 (T p.2 2) == v)).getD (0, 0)
theorem wit_ok : ∀ u v : Fin 4, B u v = true → T (wit u v).1 (T (wit u v).2 1) = u ∧ T (wit u v).1 (T (wit u v).2 2) = v := by decide
theorem carry (u v : Fin 4) (h : B u v = true) : ∃ a b, T a (T b 1) = u ∧ T a (T b 2) = v := ⟨_, _, wit_ok u v h⟩
theorem back : ∀ a x : Fin 4, T a (T a x) = x := by decide
theorem map_back (a : Fin 4) : ∀ R : List (Fin 4), (R.map (T a)).map (T a) = R
  | [] => rfl
  | x :: R => by simp only [List.map_cons, back, map_back a R]
theorem move (L : Law) (hc : ChoiceFree L) (a b : Fin 4) (R : List (Fin 4)) (x y : Fin 4) :
    L R (T a (T b x)) (T a (T b y)) = L ((R.map (T a)).map (T b)) x y := by
  rw [← hc b ((R.map (T a)).map (T b)) x y, map_back, ← hc a (R.map (T a)) (T b x) (T b y), map_back]

/-- **2. `Unnamed` is not needed with Blind.** -/
theorem blind_without_unnamed (L : Law) (hc : ChoiceFree L) (hb : Blind L) (start : L [1, 2] 1 2 = true) :
    ∀ R u v, B u v = true → L R u v = true := by
  have base : ∀ R, L R 1 2 = true := by
    have e : ∀ R, L R 1 2 = L [] 1 2 := by intro R; induction R with
      | nil => rfl
      | cons z R ih => rw [hb, ih]
    intro R; rw [e R, ← e [1, 2]]; exact start
  intro R u v h
  obtain ⟨a, b, h1, h2⟩ := carry u v h
  rw [← h1, ← h2, move L hc]; exact base _

/-- **3. A weaker premise closes the fork** on every record that holds the pair: an added item never stops a pair from firing. -/
theorem never_stops_is_enough (L : Law) (hc : ChoiceFree L) (hu : Unnamed L) (hg : NeverStops L) (start : L [1, 2] 1 2 = true) :
    ∀ R u v, B u v = true → u ∈ R → v ∈ R → L R u v = true := by
  have grow : ∀ K : List (Fin 4), L (K ++ [1, 2]) 1 2 = true := by
    intro K; induction K with
    | nil => exact start
    | cons z K ih => exact hg z _ 1 2 ih
  have base : ∀ R : List (Fin 4), (1 : Fin 4) ∈ R → (2 : Fin 4) ∈ R → L R 1 2 = true := by
    intro R h1 h2
    have p1 : R.Perm (1 :: R.erase 1) := List.perm_cons_erase h1
    have h2' : (2 : Fin 4) ∈ R.erase 1 := by
      have := p1.mem_iff.mp h2
      rcases List.mem_cons.mp this with h | h
      · exact absurd h (by decide)
      · exact h
    have p2 : (R.erase 1).Perm (2 :: (R.erase 1).erase 2) := List.perm_cons_erase h2'
    have p : R.Perm (((R.erase 1).erase 2) ++ [1, 2]) :=
      (p1.trans (p2.cons 1)).trans (List.perm_append_comm (l₁ := [1, 2]) (l₂ := (R.erase 1).erase 2))
    rw [hu R _ 1 2 p]; exact grow _
  intro R u v h m n
  obtain ⟨a, b, h1, h2⟩ := carry u v h
  have q1 : T b (T a u) = 1 := by rw [← h1, back, back]
  have q2 : T b (T a v) = 2 := by rw [← h2, back, back]
  rw [← h1, ← h2, move L hc]
  apply base
  · rw [← q1]; exact List.mem_map_of_mem _ (List.mem_map_of_mem _ m)
  · rw [← q2]; exact List.mem_map_of_mem _ (List.mem_map_of_mem _ n)
/-- it is strictly weaker: "fires when both are present" has it and is not blind -/
def present : Law := fun R u v => B u v && (R.contains u && R.contains v)
theorem present_not_blind : ¬ Blind present := fun h => absurd (h 1 [2] 1 2) (by decide)
/-- `noCopy` breaks exactly this: one more item stops the pair -/
def noCopy : Law := fun R u v => B u v && !(R.contains (add u v))
theorem noCopy_stops : ¬ NeverStops noCopy := fun h => absurd (h 3 [1, 2] 1 2 (by decide)) (by decide)

/-- **4. On records that hold the pair, the premise IS the conclusion.** If every other pair present fires, then for such pairs
an added item never changes anything; so premise and conclusion are the same statement there. -/
theorem conclusion_gives_premise (L : Law) (all : ∀ R u v, B u v = true → u ∈ R → v ∈ R → L R u v = true) :
    ∀ z R u v, B u v = true → u ∈ R → v ∈ R → L (z :: R) u v = L R u v := by
  intro z R u v h m n
  rw [all R u v h m n, all (z :: R) u v h (List.mem_cons_of_mem _ m) (List.mem_cons_of_mem _ n)]
#print axioms always_meets_all
#print axioms odd_one_meets_all
#print axioms blind_without_unnamed
#print axioms never_stops_is_enough
#print axioms present_not_blind
#print axioms noCopy_stops
#print axioms conclusion_gives_premise
end Break81
