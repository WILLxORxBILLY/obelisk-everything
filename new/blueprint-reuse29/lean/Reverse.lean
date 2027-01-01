import Residual

/-!
Edge restoration. The label, successor control, and updated syndrome are
retained. A side code is charged on the control predecessor fibre. Rows
are over all syndromes for each listed source. For a trimmed subdomain
use a fibre list indexed by the actual target or by an enlarged control.
-/
namespace Reuse
variable {V L : Type} {n : Nat}

def tick (E : Rel V L) (h : L → Bits n) (i : V × Bits n) (a : L) (o : V × Bits n) : Prop :=
  E i.1 a o.1 ∧ o.2 = add i.2 (h a)

def backward (E : Rel V L) (h : L → Bits n) (o : V × Bits n) (a : L) (i : V × Bits n) : Prop :=
  E i.1 a o.1 ∧ i.2 = add o.2 (h a)

theorem converse (E : Rel V L) (h : L → Bits n)
    (i o : V × Bits n) (a : L) : tick E h i a o ↔ backward E h o a i := by
  unfold tick backward
  exact ⟨fun ⟨k,e⟩ => ⟨k,by rw [e, undo]⟩,fun ⟨k,e⟩ => ⟨k,by rw [e, undo]⟩⟩

theorem free_inverse_iff (E : Rel V L) (h : L → Bits n) :
    (∀ i j a o, tick E h i a o → tick E h j a o → i = j) ↔
    (∀ v b a u, E v a u → E b a u → v = b) := by
  constructor
  · intro all v b a u h₁ h₂
    have x := all (v,zero n) (b,zero n) a (u,add (zero n) (h a)) ⟨h₁,rfl⟩ ⟨h₂,rfl⟩
    exact congrArg Prod.fst x
  · intro uniq i j a o e f
    exact Prod.ext (uniq i.1 j.1 a o.1 e.1 f.1) ((cancel _ _ (h a)).mp (e.2.symm.trans f.2))

/-- If pre and post conditions both survive, the converse uses their transposes. -/
theorem constrained_converse (E : Rel V L) (h : L → Bits n)
    (before after : V × Bits n → Prop) (i o : V × Bits n) (a : L) :
    (before i ∧ tick E h i a o ∧ after o) ↔
    (after o ∧ backward E h o a i ∧ before i) := by
  rw [converse]
  exact ⟨fun ⟨x,y,z⟩ => ⟨z,y,x⟩,fun ⟨x,y,z⟩ => ⟨z,y,x⟩⟩

section Receipts
variable {X Y : Type} {k : Nat}

theorem known_rank [DecidableEq X] (xs : List X) (x : X) (mem : x ∈ xs) :
    xs[xs.idxOf x]? = some x := by
  have bound := List.idxOf_lt_length_iff.mpr mem
  rw [List.getElem?_eq_getElem bound, List.getElem_idxOf]

theorem rank_upper [DecidableEq X] (xs : List X) (bound : xs.length ≤ k)
    (x : X) (mem : x ∈ xs) :
    ∃ t : Fin k, xs[t.val]? = some x := by
  have i := List.idxOf_lt_length_iff.mpr mem
  exact ⟨⟨xs.idxOf x, Nat.lt_of_lt_of_le i bound⟩,known_rank xs x mem⟩

theorem mapped_distinct {xs : List X} (nd : xs.Nodup) (f : X → Y)
    (inj : Function.Injective f) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at nd
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_,ih nd.2⟩
    intro bad
    obtain ⟨b,h,e⟩ := List.mem_map.mp bad
    exact nd.1 ((inj e) ▸ h)

/-- A decoder with k possible receipts can cover at most k distinct originals. -/
theorem rank_lower {xs : List X} (nd : xs.Nodup) (read : Fin k → Option X)
    (full : ∀ x ∈ xs, ∃ i, read i = some x) : xs.length ≤ k := by
  have sub : (xs.map some) ⊆ ((List.finRange k).map read) := by
    intro item h
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp h
    obtain ⟨i,e⟩ := full x hx
    exact List.mem_map.mpr ⟨i,List.mem_finRange i,e⟩
  have len := (mapped_distinct nd some (fun _ _ e => Option.some.inj e)).length_le_of_subset sub
  simpa using len

/-- This version works for any enumerated fibre, including an unlabelled or
    syndrome-dependent one. Each member must be the actual item to restore. -/
theorem width_iff [DecidableEq X] (fib : Y → List X) (nd : ∀ y, (fib y).Nodup) :
    (∃ read : Y → Fin k → Option X, ∀ y, ∀ x ∈ fib y, ∃ t, read y t = some x) ↔
    ∀ y, (fib y).length ≤ k := by
  constructor
  · rintro ⟨read,full⟩ y
    exact rank_lower (nd y) (read y) (full y)
  · intro bound
    exact ⟨fun y i => (fib y)[i.val]?,fun y x h => rank_upper (fib y) (bound y) x h⟩

/-- Exact width given the literal edge label. Any post-syndrome has the
    same unique pre-syndrome, so it cannot encode the incoming control. -/
theorem labelled_width [DecidableEq V] (E : Rel V L) (h : L → Bits n)
    (sources : L → V → List V) (nd : ∀ a u, (sources a u).Nodup)
    (table : ∀ v a u, v ∈ sources a u ↔ E v a u) :
    (∃ read : L → V × Bits n → Fin k → Option (V × Bits n),
      ∀ i a o, tick E h i a o → ∃ t, read a o t = some i) ↔
    ∀ a u, (sources a u).length ≤ k := by
  constructor
  · rintro ⟨decode,can⟩ a u
    let observe := fun t => (decode a (u,add (zero n) (h a)) t).map Prod.fst
    apply rank_lower (nd a u) observe
    intro v hv
    obtain ⟨t,e⟩ := can (v,zero n) a (u,add (zero n) (h a)) ⟨(table v a u).mp hv,rfl⟩
    exact ⟨t, by unfold observe; rw [e]; rfl⟩
  · intro bound
    refine ⟨fun a o t => ((sources a o.1)[t.val]?).map
      (fun v => (v,add o.2 (h a))),?_⟩
    intro i a o edge
    obtain ⟨t,e⟩ := rank_upper (sources a o.1) (bound a o.1) i.1 ((table i.1 a o.1).mpr edge.1)
    refine ⟨t,?_⟩
    dsimp only
    rw [e, ← ((converse E h i o a).mp edge).2]
    rfl

end Receipts

section Conditioning
variable {X : Type}

/-- Partial test with no change to a surviving record. -/
def guardStep (p : X → Bool) (x y : X) := p x = true ∧ y = x

theorem guardConverse (p : X → Bool) (x y : X) : guardStep p x y ↔ guardStep p y x := by
  constructor <;> rintro ⟨k,rfl⟩ <;> exact ⟨k,rfl⟩

theorem guardRoundTrip (p : X → Bool) (x z : X) :
    (∃ y, guardStep p x y ∧ guardStep p y z) ↔ guardStep p x z := by
  constructor
  · rintro ⟨y,⟨k,rfl⟩,last⟩
    exact last
  · intro h
    exact ⟨x,⟨h.1,rfl⟩,h⟩

def retain {B : Type} (empty : B) (p : X → Bool) (f : X → B) (x : X) :=
  if p x then f x else empty

theorem split_recovery {B : Type} (empty : B) (p : X → Bool) (f : X → B) :
    (fun x => if p x then retain empty p f x else retain empty (fun i => !(p i)) f x) = f := by
  funext x
  by_cases h : p x = true <;> simp [retain, h]

theorem loss_iff (p : X → Bool) : Function.Injective (retain (0:Nat) p) ↔ ∀ x, p x = true := by
  constructor
  · intro inj x
    by_cases hx : p x = true
    · exact hx
    · have e : retain 0 p (fun _ => 0) = retain 0 p (fun y => if p y then 0 else 1) := by
        funext y
        dsimp only [retain]
        cases p y <;> rfl
      have v := congrFun (inj e) x
      simp [hx] at v
  · intro all f g h
    funext x
    simpa [retain, all x] using congrFun h x

/-- An inverse may encode the rejected part differently, but must distinguish
    every pair of populations sharing the retained part. -/
theorem supplement {B R : Type} (empty : B) (p : X → Bool)
    (pack : (X → B) → R) (read : (X → B) → R → X → B)
    (valid : ∀ f, read (retain empty p f) (pack f) = f)
    {f g : X → B} (eq : retain empty p f = retain empty p g) (ne : f ≠ g) :
    pack f ≠ pack g := by
  intro sameCode
  apply ne
  calc
    f = _ := (valid f).symm
    _ = _ := by rw [eq, sameCode]
    _ = g := valid g

end Conditioning
end Reuse
