import Local

/-! What remains of an extra marking on a relation between profiles? -/
namespace Relations
open Orbit Envelope Symmetry
set_option autoImplicit false
variable {A I V : Type} [Add V] [Zero V] {f : Form V} {e : A → V}
variable {l u q : V → Bool} {r : V}

/-- XOR over the positions of a list, including repetitions. -/
def bit (l : V → Bool) : List V → Bool
  | [] => false
  | x :: xs => l x ^^ bit l xs

def sum (xs : List V) : V := total id xs

theorem fold (f : Form V) (m : Additive l) (xs : List V) :
    bit l xs = l (sum xs) := by
  unfold sum
  induction xs with
  | nil =>
    have z := m 0 0
    rw [f.zero,Bool.xor_self] at z
    exact z.symm
  | cons x xs ih => rw [bit,total,m,ih]; rfl

private theorem start_exists (span : Spans e) (g : Extra f e l) : Nonempty A := by
  apply Classical.byContradiction
  intro no
  apply g.2.2
  refine ⟨fun _ => l 0,?_⟩
  intro x _
  obtain ⟨w,rfl⟩ := span x
  cases w with
  | nil => rfl
  | cons i _ => exact (no ⟨i⟩).elim

/-- A nonzero bit linear on the radical and zero on H has kernel H there
when the two translates cover the radical. -/
private theorem kernel (cover : Covers f e r)
    (lin : ∀ x y, R f x → R f y → u (x+y) = (u x ^^ u y))
    (van : ∀ x, H f e x → u x = false) (live : ¬ ∀ x, R f x → u x = false)
    {x : V} (rad : R f x) : u x = false ↔ H f e x := by
  have n : u r ≠ false := by
    intro z
    apply live
    intro t h
    rcases cover.2 t h with k|k
    · exact van t k
    have d := van _ k
    rwa [lin _ _ h cover.1,z,Bool.xor_false] at d
  refine ⟨?_,van _⟩
  intro z
  rcases cover.2 x rad with h|h
  · exact h
  have d := van _ h
  rw [lin _ _ rad cover.1,z,Bool.false_xor] at d
  exact (n d).elim

theorem extra_kernel (c : Connected f e) (span : Spans e)
    (g : Extra f e l) (cover : Covers f e r) {x : V} (rad : R f x) :
    l x = false ↔ H f e x := by
  obtain ⟨i⟩ := start_exists span g
  exact kernel cover (fun _ _ _ _ => g.1 _ _)
    ((on_products c i span g.1).mp g.2.1)
    (fun h => g.2.2 ((on_queries f span g.1).mpr h)) rad

theorem same (c : Connected f e) (span : Spans e) (cover : Covers f e r)
    (g : Extra f e l) (h : Extra f e u) {x : V} (rad : R f x) :
    l x = u x := by
  have k := (extra_kernel c span g cover rad).trans (extra_kernel c span h cover rad).symm
  simpa using k

theorem shifted (span : Spans e) (g : Extra f e l) (t : V) :
    Extra f e (shift f l t) := by
  have h := shift_class f g.1 t
  refine ⟨h.1,shift_through span g.2.1 t,?_⟩
  intro z
  apply g.2.2
  exact (on_queries f span g.1).mpr fun x k =>
    (h.2 x k).symm.trans ((on_queries f span h.1).mp z x k)

def Independent (f : Form V) (e : A → V) (xs : List V) :=
  ∀ l u : V → Bool, Extra f e l → Extra f e u → bit l xs = bit u xs

theorem canonical (c : Connected f e) (span : Spans e) (cover : Covers f e r)
    (g : Extra f e l) (xs : List V) : Independent f e xs ↔ R f (sum xs) := by
  constructor
  · intro inv t
    have h := shifted span g t
    have a := inv _ _ g h
    rw [fold f g.1,fold f h.1,shift,Delta] at a
    cases v : f.B (sum xs) t
    · rfl
    · rw [v] at a
      cases b : l (sum xs) <;> rw [b] at a <;> cases a
  · intro rad _ _ p q'
    rw [fold f p.1,fold f q'.1,same c span cover p q' rad]

theorem false_iff (c : Connected f e) (span : Spans e) (cover : Covers f e r)
    (g : Extra f e l) {xs : List V} (rad : R f (sum xs)) :
    bit l xs = false ↔ H f e (sum xs) := by
  rw [fold f g.1,extra_kernel c span g cover rad]

theorem all_false (c : Connected f e) (span : Spans e) (cover : Covers f e r)
    (g : Extra f e l) (xs : List V) :
    (∀ u, Extra f e u → bit u xs = false) ↔ H f e (sum xs) := by
  constructor
  · intro z
    have d := (canonical c span cover g xs).mp fun a b u v => (z a u).trans (z b v).symm
    exact (false_iff c span cover g d).mp (z _ g)
  · intro h _ u
    exact (false_iff c span cover u h.1).mpr h

theorem as_charge (c : Connected f e) (span : Spans e) (cover : Covers f e r)
    (g : Extra f e l) (z : Charge f e q) (odd : ∃ y, R f y ∧ q y = true)
    {xs : List V} (rad : R f (sum xs)) : bit l xs = q (sum xs) := by
  obtain ⟨i⟩ := start_exists span g
  have k : q (sum xs) = false ↔ H f e (sum xs) := by
    refine kernel cover ?_ (fun _ h => (neutral z (.start i) h).2) ?_ rad
    · intro x y a _
      rw [z.polar,a y,Bool.xor_false]
    · obtain ⟨y,h,t⟩ := odd
      intro none
      rw [none _ h] at t
      cases t
  simpa using (false_iff c span cover g rad).trans k.symm

/-- All unordered pairs of positions, once in their original order. -/
def pairs : List I → List (I × I)
  | [] => []
  | i :: is => is.map (Prod.mk i) ++ pairs is

def comparisons (f : Form V) (s : I → V) : List (I × I) → Bool
  | [] => false
  | (i,j) :: ps => f.B (s i) (s j) ^^ comparisons f s ps

private theorem append (f : Form V) (s : I → V) (ps qs : List (I × I)) :
    comparisons f s (ps ++ qs) = (comparisons f s ps ^^ comparisons f s qs) := by
  induction ps with
  | nil => simp [comparisons]
  | cons p ps ih =>
    obtain ⟨i,j⟩ := p
    rw [List.cons_append,comparisons,comparisons,ih,Bool.xor_assoc]

private theorem row (f : Form V) (s : I → V) (i : I) (is : List I) :
    comparisons f s (is.map (Prod.mk i)) = f.B (s i) (sum (is.map s)) := by
  unfold sum
  induction is with
  | nil => rw [List.map_nil,List.map_nil,total,f.sym,empty f]; rfl
  | cons j is ih =>
    rw [List.map_cons,List.map_cons,comparisons,total,right f,ih]; rfl

private theorem next (n : Nat) : decide ((n+1)%2=1) = (!decide (n%2=1)) := by
  apply Bool.eq_iff_iff.mpr
  simp
  omega

theorem expansion (z : Charge f e q) (s : I → V) (is : List I)
    (ok : ∀ i ∈ is, S f e (s i)) :
    q (sum (is.map s)) = (decide (is.length % 2 = 1) ^^ comparisons f s (pairs is)) := by
  induction is with
  | nil =>
    have t := z.polar 0 0
    rw [f.zero,Bool.xor_self,f.diag] at t
    exact t
  | cons i is ih =>
    have h := charged z (ok _ List.mem_cons_self)
    have k := ih (fun j hj => ok j (List.mem_cons.mpr (.inr hj)))
    change q (s i + sum (is.map s)) = _
    rw [z.polar,h,k,List.length_cons,next,pairs,append,row]
    cases decide (is.length % 2 = 1) <;> cases comparisons f s (pairs is) <;>
      cases f.B (s i) (sum (is.map s)) <;> rfl

open Local

/-- The same test for every assignment of values to these positions.
No query here refers to the charge, the marking, or a fresh actor. -/
def ask : List (I × I) → Bool → Test I Bool
  | [], b => .done b
  | (i,j) :: ps, b => .ask (.item i) (.item j) fun t => ask ps (b ^^ t)

def read (is : List I) := ask (pairs is) (decide (is.length % 2 = 1))

private theorem ask_eval (f : Form V) (s : I → V) (ps : List (I × I)) (b : Bool) :
    runTest f s (ask ps b) = (b ^^ comparisons f s ps) := by
  induction ps generalizing b with
  | nil => simp [ask,runTest,comparisons]
  | cons p ps ih =>
    obtain ⟨i,j⟩ := p
    rw [ask,runTest,value,value,ih,comparisons,Bool.xor_assoc]

theorem reads_charge (z : Charge f e q) (s : I → V) (is : List I)
    (ok : ∀ i ∈ is, S f e (s i)) :
    runTest f s (read is) = q (sum (is.map s)) := by
  rw [read,ask_eval,expansion z s is ok]

/-- With the radical relation promised, the comparison test returns the
common value of every extra marking in the charge-toggling case. -/
theorem visible (c : Connected f e) (span : Spans e) (cover : Covers f e r)
    (z : Charge f e q) (odd : ∃ y, R f y ∧ q y = true)
    (s : I → V) (is : List I) (ok : ∀ i ∈ is, S f e (s i))
    (rad : R f (sum (is.map s))) (g : Extra f e l) :
    runTest f s (read is) = bit l (is.map s) := by
  rw [reads_charge z s is ok,as_charge c span cover g z odd rad]

/-- A separate test of the promise, when a full bank of starting
positions is accessible. 'other' is a query, not a positive firing. -/
def query : List I → Term I
  | [] => .zero
  | i :: is => .other (.item i) (query is)

def check (is : List I) : List I → Test I Bool
  | [] => .done true
  | j :: js => .ask (query is) (.item j) fun b =>
      if b then .done false else check is js

private theorem query_eval (f : Form V) (s : I → V) (is : List I) :
    value f s (query is) = sum (is.map s) := by
  induction is with
  | nil => rfl
  | cons i is ih => rw [query,value,value,ih]; rfl

theorem check_eval (f : Form V) (s : I → V) (is bank : List I) :
    runTest f s (check is bank) = true ↔ ∀ j ∈ bank, f.B (sum (is.map s)) (s j) = false := by
  induction bank with
  | nil => simp [check,runTest]
  | cons j js ih =>
    rw [check,runTest,query_eval,value]
    cases h : f.B (sum (is.map s)) (s j) <;> simp [runTest,ih,h]

theorem certified (c : Connected f e) (span : Spans e) (cover : Covers f e r)
    (g : Extra f e l) (is bank : List A) (all : ∀ i, i ∈ bank) :
    runTest f e (check is bank) = true ↔ Independent f e (is.map e) := by
  rw [check_eval,canonical c span cover g]
  constructor
  · intro h
    have p : profile f e (sum (is.map e)) = profile f e 0 := by
      funext i
      unfold profile
      rw [h i (all i),empty f]
    have k := (profile_iff f span _ _).mp p
    rwa [f.zero] at k
  · exact fun rad j _ => rad (e j)

#print axioms fold
#print axioms extra_kernel
#print axioms same
#print axioms shifted
#print axioms canonical
#print axioms false_iff
#print axioms all_false
#print axioms as_charge
#print axioms expansion
#print axioms reads_charge
#print axioms visible
#print axioms check_eval
#print axioms certified
end Relations
