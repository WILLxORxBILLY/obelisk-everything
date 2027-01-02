namespace TestLaw
open EncounterOrigin BoundaryFoundation Workshop OriginInterval Catalog Relational
open CommonOnly (I aa e idx step run)
set_option autoImplicit false
set_option maxHeartbeats 3600000
variable {X : Type} {f : W → X}

-- Opposite mature signs are the only extra identifications in this rival.
def unsigned (i : I) : I := if 9≤i.val then min i (run i aa) else i
theorem stable : RightStable unsigned := by unfold RightStable; decide +kernel
theorem partners : ∀ i j, unsigned i=unsigned j →
    i=j ∨ ∃ k : I, run 9 (word k)=i ∧ run 13 (word k)=j := by decide +kernel

theorem unsignedMax (h : Doubles f) (dead : ¬ OriginInterval.Pulse f)
    (u v : W) (eq : unsigned (idx u)=unsigned (idx v)) :
    Future f u=Future f v := by
  have pulseOff : Future f e=Future f (e++aa) := Classical.byContradiction dead
  rcases partners _ _ eq with a|⟨k,a,b⟩
  · exact CommonOnly.same h a
  have c : idx (e++word k)=idx u := (CommonOnly.splits _ _).trans a
  have d : idx ((e++aa)++word k)=idx v := (CommonOnly.splits _ _).trans b
  exact (show Future f u=Future f (e++word k) from CommonOnly.same h c.symm).trans
    ((BoundaryFoundation.right pulseOff _).trans (CommonOnly.same h d))

abbrev Queries := W → W → Prop
def Answers (p : Queries) (f : W → X) := ∀ u v, p u v → Future f u ≠ Future f v
def Forces (p : Queries) :=
  ∀ {Z : Type} (g : W → Z), Doubles g → Answers p g → Regime g
theorem exactLaw (p : Queries) : Forces p ↔
    (∃ u v, p u v ∧ code u=code v) ∧
    (∃ u v, p u v ∧ unsigned (idx u)=unsigned (idx v)) := by
  constructor
  · intro h
    constructor
    · by_contra n
      have r := h code (triangle.mp instance8).1
        (fun u v t eq => n ⟨u,v,t,(instance8 u v).mp eq⟩)
      exact r.2.1 e (by decide) ((instance8 e []).mpr (by decide +kernel))
    · by_contra n
      have k : Doubles (tableRead unsigned) := by
        intro w
        have z := CommonOnly.valid w
        exact ⟨congrArg (fun t => unsigned ∘ t) z.1,congrArg (fun t => unsigned ∘ t) z.2⟩
      have r := h (tableRead unsigned) k
        (fun u v t eq => n ⟨u,v,t,(kernel stable u v).mp eq⟩)
      exact r.2.2 ((kernel stable _ _).mpr (by decide +kernel))
  · rintro ⟨⟨u,v,a,b⟩,⟨s,t,c,d⟩⟩ Z g h j
    refine ⟨h,lost h b (j _ _ a),?_⟩
    exact Classical.byContradiction (fun n => j _ _ c (unsignedMax h n s t d))

theorem consistent (p : Queries) :
    (∃ g : W → I, Doubles g ∧ Answers p g) ↔ ∀ u v, p u v → idx u≠idx v := by
  constructor
  · rintro ⟨_,h,j⟩ u v k eq
    exact j _ _ k (CommonOnly.same h eq)
  · exact fun h => ⟨idx,CommonOnly.valid,fun u v k eq => h _ _ k (CommonOnly.now eq)⟩

-- Every possible positive distinction survives in the word register.
theorem beforeLaw (p : Queries) (h : Answers p f) :
    ∃ g : W → W, Answers p g ∧ ¬ Doubles g := by
  refine ⟨id,?_,?_⟩
  · intro u v q e
    have k : u=v := BoundaryFoundation.now e
    exact h u v q (by rw [k])
  · intro t
    exact (by decide : aa≠CommonOnly.bb) (BoundaryFoundation.now (t []).1)

-- For each of the nine orientations that retain the early asymmetry
-- one of two fixed lists supplies thirteen different futures.
def select (n : Fin 28) (a : Fin 13) : I :=
  if n.val≤10 then
    match a.val with
    | 10 => 12 | 11 => 14 | 12 => 15 | _ => a.castLE (by decide)
  else
    match a.val with
    | 5 => 6 | 6 => 7 | 7 => 8 | 8 => 9 | 9 => 11 | 10 => 14 | 11 => 15 | 12 => 16
    | _ => a.castLE (by decide)
theorem many : ∀ n : Fin 28, canon n 8≠canon n 7 →
    ∀ a b, canon n (select n a)=canon n (select n b) → a=b := by decide +kernel

theorem thirteen (h : Doubles f) (x : Break f) (y : Turn f)
    {Y : Type} (tag : W → Y) (k : Reads tag (Future f)) :
    ∃ inject : Fin 13 → W, Function.Injective (tag ∘ inject) := by
  obtain ⟨n,r,_⟩ := twentyEight.mp (twoTurns h x y)
  have z : canon n 8 ≠ canon n 7 := fun a => x ((r _ _).mpr a)
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres] at k
  refine ⟨fun a => word (select n a),?_⟩
  intro a b eq
  apply many n z
  have t := (r _ _).mp (k (word (select n a)) (word (select n b)) eq)
  simpa only [word,CommonOnly.reps] using t

def small (w : W) := decide (canon 10 (idx w)=3 ∨ canon 10 (idx w)=7)
def slot (i : I) : Fin 13 := match i.val with
  | 12 => 10 | 14 => 11 | 15 => 12 | _ => ⟨i.val%13,Nat.mod_lt _ (by decide)⟩
theorem tight : Doubles small ∧ small CommonOnly.abab ≠ small baba ∧
    small aaab ≠ small aaba ∧ Reads (fun w => slot (canon 10 (idx w))) (Future small) := by
  refine ⟨simple (fun i => decide (canon 10 i=3 ∨ canon 10 i=7)),
    by decide +kernel,by decide +kernel,?_⟩
  have back : ∀ i j : I, slot (canon 10 i)=slot (canon 10 j) → canon 10 i=canon 10 j :=
    by decide +kernel
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  intro u v q
  have t := (kernel (legitimate 10).1 _ _).mpr (back (idx u) (idx v) q)
  funext w
  have a : canon 10 (idx (u++w))=canon 10 (idx (v++w)) := congrFun t w
  simp only [Future,small,a]
end TestLaw

namespace TestLaw
open EncounterOrigin BoundaryFoundation Workshop OriginInterval Catalog Relational
open CommonOnly (I aa e idx)
set_option autoImplicit false
-- The last contact alone, alongside the universal row, suffices to
-- sabotage D without violating any D-consistent positive comparison.
def recent (w : W) : I × Bool := (idx w,w.foldl (fun _ a => a) false)
theorem finiteRival {X : Type} {f : W → X} (p : Queries) (k : Doubles f) (h : Answers p f) :
    Answers p recent ∧ ¬ Doubles recent := by
  constructor
  · intro u v a eq
    have b : idx u=idx v := congrArg Prod.fst (BoundaryFoundation.now eq)
    exact h _ _ a (CommonOnly.same k b)
  · intro t
    exact (by decide +kernel : recent aa≠recent CommonOnly.bb) (BoundaryFoundation.now (t []).1)

-- Read off all 17 universal rows plus one bit. A complete set of
-- positive comparisons cannot decide D, even among finite systems.
def rival (b : Bool) (w : W) : I × Bool := if b then recent w else (idx w,false)
def distinguish (b : Bool) := fun u v : W => idx u ≠ idx v ∧ Future (rival b) u≠Future (rival b) v
theorem comparisonCost {Y : Type} (tag : Bool → Y) :
    Reads (fun b => (distinguish b,tag b)) (fun b => Doubles (rival b)) ↔ tag false ≠ tag true := by
  have q : distinguish false = distinguish true := by
    funext u v
    apply propext
    constructor
    · intro t
      exact ⟨t.1,fun e => t.1 (congrArg Prod.fst (BoundaryFoundation.now e))⟩
    · intro t
      exact ⟨t.1,fun e => t.1 (congrArg Prod.fst (BoundaryFoundation.now e))⟩
  have y : Doubles (rival false) := by
    intro w
    have z := CommonOnly.valid w
    let pad := fun i : I => (i,false)
    exact ⟨congrArg (fun t => pad ∘ t) z.1,congrArg (fun t => pad ∘ t) z.2⟩
  have n : ¬ Doubles (rival true) :=
    fun t => (by decide +kernel : recent aa≠recent CommonOnly.bb) (BoundaryFoundation.now (t []).1)
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h k
    exact n (Eq.mp (h false true (Prod.ext q k)) y)
  · intro h u v eq
    have a := (Prod.mk.inj eq).2
    have s : u=v := by
      cases u <;> cases v
      · rfl
      · exact (h a).elim
      · exact (h a.symm).elim
      · rfl
    rw [s]
end TestLaw

namespace TestLaw
open EncounterOrigin BoundaryFoundation Workshop OriginInterval Catalog Relational
open CommonOnly (I aa abab e idx)
set_option autoImplicit false
set_option maxHeartbeats 1600000
variable {X : Type} {f : W → X}

def EqualDuration (f : W → X) := ∃ u v : W,
  u.length=v.length ∧ code u=code v ∧ Future f u ≠ Future f v

theorem onlyPair (h : Doubles f) (u v : W) (m : u.length=v.length) (q : code u=code v)
    (j : Future f u ≠ Future f v) : (u=baba ∧ v=abab) ∨ (u=abab ∧ v=baba) := by
  by_cases n : u.length≤4
  · exact onlyFour h u v n m q j
  · have k : 5≤u.length := Nat.lt_of_not_ge n
    have z : OriginInterval.Pulse idx :=
      fun eq => (by decide +kernel : idx e ≠ idx (e++aa)) (CommonOnly.now eq)
    have b := ((closed CommonOnly.valid).mp z u v).mpr q
    rw [project CommonOnly.valid,project CommonOnly.valid] at b
    have a : Future idx (u++e)=Future idx u := CommonOnly.afterLength CommonOnly.valid _ k
    have c : Future idx (v++e)=Future idx v := CommonOnly.afterLength CommonOnly.valid _ (m ▸ k)
    exact (j (CommonOnly.same h (BoundaryFoundation.now (a.symm.trans (b.trans c))))).elim

theorem equalDuration (h : Doubles f) : EqualDuration f ↔ Break f := by
  constructor
  · rintro ⟨u,v,m,q,j⟩
    rcases onlyPair h u v m q j with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact Ne.symm j
    · exact j
  · exact fun t => ⟨abab,baba,rfl,by decide +kernel,t⟩

theorem arbitraryLengthCost (h : Regime f) (t : EqualDuration f)
    {Y : Type} (tag : W → Y) (k : Reads tag (Future f)) :
    ∃ inject : Fin 13 → W, Function.Injective (tag ∘ inject) :=
  thirteen h.1 ((equalDuration h.1).mp t) ((afterOrder h.1).mpr h.2.2) tag k
end TestLaw
