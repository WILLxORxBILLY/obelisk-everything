import Std
namespace Pulse
-- A bare family of involutions has a two-step productive run forever.
theorem bounce {S : Type} (f : S → S) (inv : ∀ x, f (f x) = x)
    (x : S) (p : f x ≠ x) :
    ∃ a : Nat → S, a 0 = x ∧ ∀ i, a (i+1) = f (a i) ∧ a (i+1) ≠ a i := by
  refine ⟨fun i => if i % 2 = 0 then x else f x, by simp, ?_⟩
  intro i
  by_cases h : i%2 = 0
  · have e : (i+1)%2 ≠ 0 := by omega
    simp [h,e,p]
  · have e : (i+1)%2 = 0 := by omega
    simp [h,e,inv,Ne.symm p]

-- Cold reverse: a constant turn with a cold guard on both endpoints.
theorem trap {S : Type} (f : S → S) (inv : ∀ x, f (f x) = x)
    (b : S → Bool) (x : S) (h : b x = false) (k : b (f x) = false) :
    let a := fun z => if b z then z else f z
    a (a x) = x := by simp [h,k,inv]

-- Branch-free source valve, reducing the two nested differences to bits.
theorem valve (hot test : Bool) :
    ((!(test && hot)) && hot) = (!test && hot) := by
  cases hot <;> cases test <;> rfl

abbrev Cell := Nat × Nat × Nat
def steps (hot req : Bool) (s : Cell) : List Cell :=
  let (g,z,f) := s
  (if g == 1 || g == 3 || g == (if req then 0 else 2)
   then [((g+1)%4,z,f)] else []) ++
  (if hot && ((g == 1 || g == 2) == (z == 0)) then [(g,1-z,f)] else []) ++
  (if f == 1 || f == 3 || (f == 0 && z == 1) || (f == 2 && z == 0)
   then [(g,z,(f+1)%4)] else [])
def clean (s : Cell) : Bool := s == (0,0,0) || s == (3,0,0)
def stable (s : Cell) : Bool := s.2.1 == 1 && s.2.2 == 2
-- Any order of productive writes, including dropping request at any time.
def drain : Nat → Bool → Bool → Cell → Bool
  | 0,_,_,_ => false
  | n+1,h,chosen,s =>
    let next := steps h false s
    (!chosen || s.2.2 != 0 || clean s) &&
    ((!next.isEmpty) || s == (0,0,0)) &&
    next.all (drain n h chosen)
def load : Nat → Bool → Cell → Bool
  | 0,_,_ => false
  | n+1,h,s =>
    let next := steps h true s
    (s.2.2 != 2 || (h && stable s && next.all stable)) &&
    (!next.isEmpty || s == (2,if h then 1 else 0,if h then 2 else 0)) &&
    drain 10 h (s.2.2 == 2) s &&
    next.all (load n h)
set_option maxHeartbeats 3000000 in
theorem latch :
    (load 7 true (3,0,0) && load 7 false (3,0,0)) = true := by decide +kernel

-- Any strictly descending work certificate forces a visit.
theorem progress (s : Nat → Nat) (done : Nat → Prop)
    (dec : ∀ i, ¬done i → s (i+1) < s i) :
    ∃ i, i ≤ s 0 ∧ done i := by
  apply Classical.byContradiction
  intro h
  have aux : ∀ i, i ≤ s 0 + 1 → s i + i ≤ s 0 := by
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
      intro le
      have ih' := ih (by omega)
      have d := dec i (fun e => h ⟨i, by omega, e⟩)
      omega
  have a := aux (s 0 + 1) (by omega)
  omega

-- Identical projected steps preserve every observation for arbitrary depth.
theorem twin {S X : Type} (view : S → X) (l r : Nat → S)
    (init : view (l 0) = view (r 0))
    (step : ∀ i, view (l i) = view (r i) → view (l (i+1)) = view (r (i+1))) :
    ∀ i, view (l i) = view (r i) := by
  intro i
  induction i with
  | zero => exact init
  | succ i ih => exact step i ih
#print axioms bounce
#print axioms trap
#print axioms valve
#print axioms latch
#print axioms progress
#print axioms twin
end Pulse
