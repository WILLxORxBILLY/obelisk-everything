import Obelisk
namespace Supply
set_option maxRecDepth 10000
set_option maxHeartbeats 8000000

-- u and v compare the actor and old target with an outsider.
def opening (u v : Bool) := !v && (u != v)
theorem onset (u v : Bool) :
    opening u v = Obelisk.BinarySign.crossing u (!v) := by
  rw [Obelisk.BinarySign.crossing_eq_and]
  cases u <;> cases v <;> rfl

-- The actor's self-comparison is zero. Acting does not establish its own permission.
theorem selfLink (permission : Bool) : (permission != false) = permission := by
  cases permission <;> rfl

theorem incident {V X : Type} (B : X → X → Bool) (v w : V → X)
    (b c d : V) (stable : ∀ i, i ≠ b → w i = v i)
    (off : B (v c) (v d) = false) (on : B (w c) (w d) = true) :
    c = b ∨ d = b := by
  by_cases h : c = b
  · exact .inl h
  by_cases k : d = b
  · exact .inr k
  rw [stable c h, stable d k, off] at on
  contradiction

-- Once the new contact is fixed, the two orientations are still possible.
def optionAtFork (forward : Bool) :=
  if forward then (1,2) else (2,1)
def afterFirst (_ : Bool) : List Nat := [1,3,4,8,16,32,64,128]
def read (f : Bool) := (afterFirst f, (1,2))
theorem collision : ¬ (∃ d : {y // ∃ x, read x = y} → Nat × Nat,
    ∀ x, d ⟨read x,x,rfl⟩ = optionAtFork x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by decide : optionAtFork true ≠ optionAtFork false) (h true false rfl)
theorem cost {Y : Type} (r : Bool → Y) :
    (∃ d : {y // ∃ x, (read x,r x) = y} → Nat × Nat,
      ∀ x, d ⟨(read x,r x),x,rfl⟩ = optionAtFork x) ↔ r true ≠ r false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by decide : optionAtFork true ≠ optionAtFork false)
      (h true false (Prod.ext rfl e))
  · intro h x y e
    have eq := congrArg Prod.snd e
    change r x = r y at eq
    cases x <;> cases y <;> simp_all
theorem attaining : ∃ d : {y // ∃ x, (read x,x) = y} → Nat × Nat,
    ∀ x, d ⟨(read x,x),x,rfl⟩ = optionAtFork x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun _ _ e => congrArg optionAtFork (congrArg Prod.snd e)

-- An output is used if it acts at its own slot before the next write there.
def Used (actor target : Nat → Nat) (i : Nat) :=
  ∃ k, i < k ∧ actor k = target i ∧
    ∀ j, i < j → j < k → target j ≠ target i

theorem handoff (a b : Nat → Nat) (i : Nat)
    (touch : a (i+1) = b i ∨ b (i+1) = b i) :
    Used a b i ↔ a (i+1) = b i := by
  constructor
  · rintro ⟨k,hk,ha,hb⟩
    rcases touch with f|r
    · exact f
    · by_cases e : k = i+1
      · subst k
        exact ha
      · exact False.elim (hb (i+1) (by omega) (by omega) r)
  · intro h
    exact ⟨i+1,by omega,h,fun j hj hk => by omega⟩

-- In a period with n uses of n outputs, no double use implies no discarded output.
theorem counting {n : Nat} (uses : List (Fin n)) (size : uses.length = n)
    (once : uses.Nodup) (i : Fin n) : i ∈ uses := by
  apply Classical.byContradiction
  intro h
  have hd := List.nodup_cons.mpr (And.intro h once)
  have sub : i::uses ⊆ List.finRange n := fun j _ => List.mem_finRange j
  have le := hd.length_le_of_subset sub
  simp [size] at le
  omega

abbrev Edge := Nat × Nat
def seed := [1,2,4,8,16,32,64,128]
def lap : List Edge := [(0,1),(1,2),(2,3),(3,6),(6,4),(4,0),(0,2),(2,5),
 (5,3),(3,7),(7,1),(1,0),(0,5),(5,4),(4,3),(3,6),(6,2),(2,0),
 (0,4),(4,1),(1,3),(3,7),(7,5),(5,0)]
def detour : List Edge := [(0,1),(2,1),(6,1)]
def positive (a b : Nat) : Bool :=
  let rows := [102,121,193,130,34,211,167,108]
  let v := (List.range 8).foldl (fun m i =>
    if a.testBit i then m ^^^ rows.getD i 0 else m) 0
  (List.range 8).foldl (fun c i => c != (v.testBit i && b.testBit i)) false

def change (v : List Nat) (e : Edge) :=
  v.set e.2 ((v.getD e.1 0) ^^^ (v.getD e.2 0))
def contact (v : List Nat) (e : Edge) :=
  positive (v.getD e.1 0) (v.getD e.2 0)

-- Every edge must be legal and its successor must previously have been silent.
def audit (first : Edge) : List Nat → List Edge → Nat → Bool
  | v, [], n => v == seed && n == 0
  | v, e::w, n =>
    let f := w.headD first
    let h := change v e
    e.1 < 8 && e.2 < 8 && e.1 != e.2 && contact v e &&
      !contact v f && contact h f &&
      (if e.2 == f.1 then audit first h w n
       else e.2 == f.2 && n > 0 && audit first h w (n-1))
def long := (List.replicate 6 (detour ++ lap)).flatten
theorem six : audit (0,1) seed (detour ++ detour) 6 = true := by decide +kernel
theorem allEight : (long.length == 162 &&
    (List.range 8).all (fun i => long.any (fun e => e.1 == i) && long.any (fun e => e.2 == i))
    && audit (0,1) seed long 18) = true := by decide +kernel
theorem original : audit (0,1) seed (lap ++ lap ++ lap) 0 = true := by decide +kernel
theorem fork : (change seed (0,1) == afterFirst true &&
    !contact seed (1,2) && !contact seed (2,1) &&
    contact (afterFirst true) (1,2) && contact (afterFirst true) (2,1)) = true := by
  decide +kernel

-- A six-step alternating pair reuses the same open contact.
def pair : List Edge := [(0,1),(1,0),(0,1),(1,0),(0,1),(1,0)]
def reuse : List Nat → List Edge → Bool
  | v, [] => v == seed
  | v, e::w =>
    let f := w.headD (0,1)
    contact v e && contact v f && e.2 == f.1 && reuse (change v e) w
theorem oldContact : reuse seed pair = true := by decide +kernel
#print axioms selfLink
#print axioms incident
#print axioms oldContact
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms onset
#print axioms collision
#print axioms cost
#print axioms attaining
#print axioms handoff
#print axioms counting
#print axioms six
#print axioms allEight
#print axioms original
#print axioms fork
end Supply
