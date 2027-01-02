import Std
set_option autoImplicit false

namespace Cycle51

/- Binary alternating comparison service, with actual grade equalities. -/
structure Law (V : Type) where
  add : V → V → V
  B : V → V → Bool
  comm : ∀ x y, add x y = add y x
  assoc : ∀ x y z, add x (add y z) = add (add x y) z
  cancel : ∀ x y, add x (add x y) = y
  sym : ∀ x y, B x y = B y x
  alt : ∀ x, B x x = false
  dist : ∀ x y z, B (add x y) z = (B x z ^^ B y z)

variable {V : Type} (L : Law V)

def hit (x y : V) : V := if L.B x y then L.add x y else y

theorem hot {x y : V} (h : L.B x y = true) : hit L x y = L.add x y := by
  simp [hit,h]

theorem cold {x y : V} (h : L.B x y = false) : hit L x y = y := by
  simp [hit,h]

theorem edges (x y z : V) : L.B (hit L x y) z = (L.B y z ^^ (L.B x y && L.B x z)) := by
  cases h : L.B x y <;> simp [hit,h,L.dist,Bool.xor_comm]

theorem retains (x y : V) : L.B x (hit L x y) = L.B x y := by
  rw [L.sym, edges, L.alt, Bool.and_false, Bool.xor_false, L.sym]

theorem undo (x y : V) : hit L x (hit L x y) = y := by
  cases h : L.B x y with
  | false => rw [cold L h,cold L h]
  | true =>
    rw [hot L ((retains L x y).trans h), hot L h,L.cancel]

theorem altered (x y : V) : hit L x y ≠ y ↔ L.B x y = true := by
  constructor
  · intro h
    cases c : L.B x y
    · exact False.elim (h (cold L c))
    · rfl
  · intro h e
    have t := edges L x y y
    rw [e,L.alt,h] at t
    contradiction

/- Use the updated recipient as actor on the next tick.
   An even number of ticks returns the coordinate order. -/
def tick (w : V × V) := (hit L w.1 w.2, w.1)
def triple (w : V × V) := tick L (tick L (tick L w))
def six (w : V × V) := triple L (triple L w)

theorem side₁ {x y : V} (h : L.B x y = true) : L.B (L.add x y) x = true := by
  rw [L.dist,L.alt,L.sym y x,h]; rfl
theorem side₂ {x y : V} (h : L.B x y = true) : L.B y (L.add x y) = true := by
  rw [L.sym,L.dist,L.alt,h]; rfl

theorem hotTriple {x y : V} (h : L.B x y = true) : triple L (x,y) = (x,y) := by
  simp only [triple,tick]
  rw [hot L h,hot L (side₁ L h),L.comm (L.add x y) x,L.cancel,
    hot L (side₂ L h), L.comm x y, L.cancel]

theorem six_id (w : V × V) : six L w = w := by
  obtain ⟨x,y⟩ := w
  cases h : L.B x y with
  | true => rw [six,hotTriple L h,hotTriple L h]
  | false =>
    have h' := (L.sym y x).trans h
    simp only [six,triple,tick,cold L h,cold L h']

/- E can include an arbitrary correlated environment at the cut.
   R can itself be a predicate over whole possible futures or whole programs. -/
theorem all_futures {E R : Type} (w : V × V) (e : E) (k : (V × V) → E → R) :
    k (six L w) e = k w e := by rw [six_id]

theorem must_change {E R : Type} (w : V × V) (e e' : E) (k : (V × V) → E → R)
    (diff : k (six L w) e' ≠ k w e) : e' ≠ e := by
  intro eq
  apply diff
  rw [six_id,eq]

theorem conjugate {x y : V} (h : L.B x y = true) (z : V) :
    hit L (L.add x y) z = hit L x (hit L y (hit L x z)) := by
  have a : L.B y (hit L x z) = (L.B y z ^^ L.B x z) := by
    rw [L.sym,edges,L.sym z y,h,Bool.and_true]
  have b : L.B x (hit L y (hit L x z)) = L.B y z := by
    rw [L.sym,edges,L.sym (hit L x z) x,retains,a,L.sym y x,h]
    cases L.B x z <;> cases L.B y z <;> rfl
  have eval (s t : V) : hit L s t = if L.B s t then L.add s t else t := rfl
  rw [eval (L.add x y),eval x (hit L y (hit L x z)),b,eval y (hit L x z),a,L.dist,eval x z]
  cases p : L.B x z <;> cases q : L.B y z <;> simp [L.cancel,L.assoc]
  rw [L.comm y x]

/- Contact and outward offer are explicit consecutive turns, with no back-action on
   the pair during that offer. "fresh" selects the newly written recipient instead
   of the current actor. "send" enables this one outward offer. -/
def tapped (fresh send : Bool) (w : V × V × V) : V × V × V :=
  let x := w.1
  let t := hit L x w.2.1
  (t,x,if send then hit L (if fresh then t else x) w.2.2 else w.2.2)

def half (fresh p q : Bool) (w : V × V × V) :=
  tapped L fresh p (tapped L fresh q (tapped L fresh p w))

def loop (fresh p q : Bool) (w : V × V × V) :=
  half L fresh q p (half L fresh p q w)

theorem half_explicit {x y : V} (h : L.B x y = true) (z : V) (fresh p q : Bool) :
    let t := L.add x y
    let z₁ := if p then hit L (if fresh then t else x) z else z
    let z₂ := if q then hit L (if fresh then y else t) z₁ else z₁
    half L fresh p q (x,y,z) =
      (x,y,if p then hit L (if fresh then x else y) z₂ else z₂) := by
  have o : hit L (L.add x y) x = y := by
    rw [hot L (side₁ L h),L.comm (L.add x y) x,L.cancel]
  have m : hit L y (L.add x y) = x := by
    rw [hot L (side₂ L h),L.comm x y,L.cancel]
  simp only [half,tapped,hot L h,o,m]

theorem reverse_braid {x y : V} (h : L.B x y = true) (z : V) :
    hit L (L.add x y) z = hit L y (hit L x (hit L y z)) := by
  rw [L.comm,conjugate L ((L.sym y x).trans h)]

theorem universal_fresh {x y : V} (h : L.B x y = true) (z : V) :
    half L true true true (x,y,z) = (x,y,hit L y z) := by
  rw [half_explicit L h]
  change (_,_,hit L x (hit L y (hit L (L.add x y) z))) = _
  rw [reverse_braid L h,undo,undo]

theorem universal_old {x y : V} (h : L.B x y = true) (z : V) :
    half L false true true (x,y,z) = (x,y,hit L (L.add x y) z) := by
  rw [half_explicit L h]
  change (_,_,hit L y (hit L (L.add x y) (hit L x z))) = _
  rw [conjugate L h,undo,← reverse_braid L h]

theorem symmetric_silence {x y : V} (h : L.B x y = true) (z : V) (fresh p : Bool) :
    loop L fresh p p (x,y,z) = (x,y,z) := by
  rw [loop]
  cases p
  · simp only [half_explicit L h,Bool.false_eq_true,ite_false]
  · cases fresh
    · rw [universal_old L h,universal_old L h,undo]
    · rw [universal_fresh L h,universal_fresh L h,undo]

theorem fresh_first {x y : V} (h : L.B x y = true) (z : V) :
    loop L true true false (x,y,z) = (x,y,hit L x z) := by
  rw [loop,half_explicit L h,half_explicit L h]
  change (_,_,hit L y (hit L x (hit L (L.add x y) z))) = _
  rw [conjugate L h,undo,undo]

theorem old_first {x y : V} (h : L.B x y = true) (z : V) :
    loop L false true false (x,y,z) = (x,y,hit L y z) := by
  rw [loop,half_explicit L h,half_explicit L h]
  change (_,_,hit L (L.add x y) (hit L y (hit L x z))) = _
  rw [conjugate L h,← reverse_braid L h,conjugate L h,undo,undo]

theorem fresh_second {x y : V} (h : L.B x y = true) (z : V) :
    loop L true false true (x,y,z) = (x,y,hit L (L.add x y) z) := by
  rw [loop,half_explicit L h,half_explicit L h]
  change (_,_,hit L x (hit L (L.add x y) (hit L y z))) = _
  rw [reverse_braid L h,undo,← conjugate L h]

theorem old_second {x y : V} (h : L.B x y = true) (z : V) :
    loop L false false true (x,y,z) = (x,y,hit L x z) := by
  rw [loop,half_explicit L h,half_explicit L h]
  change (_,_,hit L y (hit L x (hit L (L.add x y) z))) = _
  rw [conjugate L h,undo,undo]

/- The next directed offer is the ordinary x onto z. Only a fixed old-actor
   side is coupled, in this instance the first side. -/
theorem next_toggle {x y : V} (h : L.B x y = true) (z : V) :
    L.B x (loop L false true false (x,y,z)).2.2 = (L.B x z ^^ L.B y z) := by
  rw [old_first L h]
  change L.B x (hit L y z) = _
  rw [L.sym,edges,L.sym z x,L.sym y x,h,Bool.and_true]

theorem next_live_iff {x y : V} (h : L.B x y = true) (z : V) :
    let v := (loop L false true false (x,y,z)).2.2
    (hit L x z = z ∧ hit L x v ≠ v) ↔
      (L.B x z = false ∧ L.B y z = true) := by
  have silent : hit L x z = z ↔ L.B x z = false := by
    constructor
    · intro k
      exact Bool.eq_false_iff.mpr (fun e => (altered L x z).mpr e k)
    · intro k; exact cold L k
  dsimp only
  rw [silent,altered,next_toggle L h]
  cases L.B x z <;> cases L.B y z <;> decide

theorem second_lap {x y : V} (h : L.B x y = true) (z : V) (fresh p q : Bool) :
    loop L fresh p q (loop L fresh p q (x,y,z)) = (x,y,z) := by
  cases p <;> cases q <;> cases fresh <;>
    simp [symmetric_silence L h,old_first L h,old_second L h,
          fresh_first L h,fresh_second L h,undo]

/- A precise arbitrary-spelling positive statement. Each directed pair offer
   can send to z when its own bit is set. Fixed bits are part of this contract. -/
def swap (w : V × V × V) : V × V × V := (w.2.1,w.1,w.2.2)
def fixed (p : Bool) (w : V × V × V) := swap (tapped L false p w)

theorem fixed_cancel (p : Bool) (w : V × V × V) : fixed L p (fixed L p w) = w := by
  cases p <;> simp [fixed,swap,tapped,undo]

theorem reverse_cancel (p : Bool) (w : V × V × V) :
    swap (fixed L p (swap (swap (fixed L p (swap w))))) = w := by
  cases p <;> simp [fixed,swap,tapped,undo]

theorem either_direction {x y : V} (h : L.B x y = true) (z : V) (p q : Bool) :
    swap (loop L false q p (y,x,z)) = loop L false p q (x,y,z) := by
  have k := (L.sym y x).trans h
  cases p <;> cases q <;>
    simp [swap, symmetric_silence L k,symmetric_silence L h,
          old_first L k,old_second L k,old_first L h,old_second L h]

theorem first_enabled {x y : V} (h : L.B x y = true) {z : V}
    (hz : L.B x z = false ∧ L.B y z = true) :
    let w := loop L false true false (x,y,z)
    hit L y w.2.2 = z ∧ hit L x z = z ∧ hit L x w.2.2 ≠ w.2.2 := by
  refine ⟨?_,(next_live_iff L h z).mpr hz⟩
  rw [old_first L h]
  exact undo L y z

theorem some_new_offer {I : Type} {x y : V} (h : L.B x y = true)
    (g : I → V) (a : ∃ i, L.B x (g i) = false ∧ L.B y (g i) = true)
    (b : ∃ j, L.B y (g j) = false ∧ L.B x (g j) = true) (p q : Bool) :
    (∃ i, ∃ k : V, (k = x ∨ k = y) ∧ L.B k (g i) = false ∧
         L.B k (loop L false p q (x,y,g i)).2.2 = true) ↔ p ≠ q := by
  constructor
  · rintro ⟨i,k,_,silent,live⟩ eq
    subst q
    rw [symmetric_silence L h] at live
    exact Bool.false_ne_true (silent.symm.trans live)
  · intro diff
    cases p <;> cases q
    · exact (diff rfl).elim
    · obtain ⟨j,hy,hx⟩ := b
      refine ⟨j,y,Or.inr rfl,hy,?_⟩
      have k := (L.sym y x).trans h
      rw [← either_direction L h]
      change L.B y (loop L false true false (y,x,g j)).2.2 = true
      rw [next_toggle L k,hy,hx]
      rfl
    · obtain ⟨i,hx,hy⟩ := a
      refine ⟨i,x,Or.inl rfl,hx,?_⟩
      rw [next_toggle L h,hx,hy]
      rfl
    · exact (diff rfl).elim

#print axioms hot
#print axioms cold
#print axioms edges
#print axioms retains
#print axioms undo
#print axioms altered
#print axioms side₁
#print axioms side₂
#print axioms hotTriple
#print axioms six_id
#print axioms all_futures
#print axioms must_change
#print axioms conjugate
#print axioms half_explicit
#print axioms reverse_braid
#print axioms universal_fresh
#print axioms universal_old
#print axioms symmetric_silence
#print axioms fresh_first
#print axioms old_first
#print axioms fresh_second
#print axioms old_second
#print axioms next_toggle
#print axioms next_live_iff
#print axioms second_lap
#print axioms fixed_cancel
#print axioms reverse_cancel
#print axioms either_direction
#print axioms first_enabled
#print axioms some_new_offer
end Cycle51
