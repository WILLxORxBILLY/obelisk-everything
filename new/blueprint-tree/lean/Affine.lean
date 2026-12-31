import Init
/-!
Semantic proof of the pivot update in blueprint-tree/src/codec.rs.
A family of free columns may be redundant, including zero columns.
No independence assumption is used. The proof is for arbitrary linear
comparison rows, so in particular applies to the fixed actor row B(a,-).
-/
namespace Affine10
set_option autoImplicit false

abbrev V := Nat → Bool
def zero : V := fun _ => false
def add (x y : V) : V := fun i => x i ^^ y i
def lin (μ : V → Bool) : Prop := ∀ x y, μ (add x y) = (μ x ^^ μ y)

theorem zero_add (x : V) : add zero x = x := by
  funext i; simp [add,zero]
theorem add_zero (x : V) : add x zero = x := by
  funext i; simp [add,zero]
theorem self_add (x : V) : add x x = zero := by
  funext i; simp [add,zero]
theorem assoc (x y z : V) : add (add x y) z = add x (add y z) := by
  funext i; exact Bool.xor_assoc _ _ _
theorem comm (x y : V) : add x y = add y x := by
  funext i; exact Bool.xor_comm _ _
theorem cancel (x y : V) : add (add x y) y = x := by
  rw [assoc,self_add,add_zero]
theorem interchange (x y z : V) : add (add x y) z = add (add x z) y := by
  rw [assoc,comm y z,←assoc]

theorem at_zero {μ : V → Bool} (h : lin μ) : μ zero = false := by
  have e := h zero zero
  rw [zero_add,Bool.xor_self] at e
  exact e

variable {n : Nat}
abbrev Col (n : Nat) := Fin n → V

inductive Span (F : Col n) : V → Prop
  | nil : Span F zero
  | single (i : Fin n) : Span F (F i)
  | plus {x y : V} : Span F x → Span F y → Span F (add x y)

def affine (F : Col n) (y z : V) := Span F (add y z)

theorem represented (F : Col n) (y z : V) :
    affine F y z ↔ ∃ w, Span F w ∧ z = add y w := by
  constructor
  · intro h
    refine ⟨add y z,h,?_⟩
    rw [←assoc,self_add,zero_add]
  · rintro ⟨w,hw,rfl⟩
    rw [affine,←assoc,self_add,zero_add]
    exact hw

def erase (μ : V → Bool) (v x : V) := if μ x then add x v else x
def columns (μ : V → Bool) (v : V) (F : Col n) : Col n :=
  fun i => erase μ v (F i)
def center (μ : V → Bool) (v y : V) := if μ y then y else add y v

theorem erase_linear {μ : V → Bool} (h : lin μ) (v x y : V) :
    erase μ v (add x y) = add (erase μ v x) (erase μ v y) := by
  unfold erase
  rw [h x y]
  cases hx : μ x <;> cases hy : μ y <;> simp
  · rw [assoc]
  · rw [interchange]
  · rw [←assoc,interchange x v y,cancel]

theorem erase_span {μ : V → Bool} {F : Col n} (h : lin μ) (v : V)
    {x : V} (a : Span F x) : Span (columns μ v F) (erase μ v x) := by
  induction a with
  | nil => rw [erase,at_zero h,ite_eq_right (by decide)]; exact Span.nil
  | single i => exact Span.single i
  | plus hx hy ix iy => rw [erase_linear h]; exact Span.plus ix iy

theorem kernel {μ : V → Bool} {F : Col n} {v : V} (h : lin μ)
    (mem : Span F v) (pivot : μ v = true) (x : V) :
    Span (columns μ v F) x ↔ Span F x ∧ μ x = false := by
  constructor
  · intro a
    induction a with
    | nil => exact ⟨Span.nil,at_zero h⟩
    | single i =>
      rw [columns,erase]
      split
      · rename_i e
        exact ⟨Span.plus (Span.single i) mem,by rw [h _ _,e,pivot];rfl⟩
      · rename_i e
        exact ⟨Span.single i,by simpa using e⟩
    | plus hx hy ix iy =>
      exact ⟨Span.plus ix.1 iy.1,by rw [h _ _,ix.2,iy.2];rfl⟩
  · rintro ⟨a,b⟩
    have q := erase_span h v a
    rw [erase,ite_eq_right (by simp [b])] at q
    exact q

theorem move_origin {F : Col n} {y y' : V} (eq : affine F y y') (z : V) :
    affine F y' z ↔ affine F y z := by
  constructor
  · intro a
    have r := Span.plus eq a
    rw [←assoc,cancel] at r
    exact r
  · intro a
    have r := Span.plus eq a
    rw [←assoc,interchange y y' y,self_add,zero_add] at r
    exact r

theorem filtered {μ : V → Bool} {F : Col n} {v : V} (h : lin μ)
    (mem : Span F v) (pivot : μ v = true) (y z : V) :
    affine (columns μ v F) (center μ v y) z ↔ affine F y z ∧ μ z = true := by
  have live : μ (center μ v y) = true := by
    unfold center
    split
    · assumption
    · rename_i e
      simp [h _ _,pivot,e]
  have eq : affine F y (center μ v y) := by
    unfold center affine
    split
    · rw [self_add];exact Span.nil
    · rw [←assoc,self_add,zero_add];exact mem
  rw [←move_origin eq,affine,kernel h mem pivot,h _ _,live]
  cases μ z <;> simp [affine]


theorem translated (F : Col n) (y a z : V) :
    affine F (add y a) z ↔ affine F y (add z a) := by
  rw [affine,affine,assoc,comm a z]

theorem silent {μ : V → Bool} {F : Col n} (h : lin μ)
    (dead : ∀ i, μ (F i) = false) {y z : V} (ok : affine F y z) :
    μ z = μ y := by
  have spans : ∀ {w}, Span F w → μ w = false := by
    intro w hw
    induction hw with
    | nil => exact at_zero h
    | single i => exact dead i
    | plus hx hy ix iy => rw [h _ _,ix,iy];rfl
  have a := spans ok
  rw [h _ _] at a
  simp at a
  exact a.symm

structure State (n : Nat) where
  F : Col n
  y : V

def has (s : Option (State n)) (z : V) : Prop :=
  match s with
  | none => False
  | some q => affine q.F q.y z

def step (μ : V → Bool) (a : V) (q : State n) : Option (State n) :=
  match (List.finRange n).find? (fun i => μ (q.F i)) with
  | some j =>
    let v := q.F j
    some ⟨columns μ v q.F,add (center μ v q.y) a⟩
  | none => if μ q.y then some ⟨q.F,add q.y a⟩ else none

theorem step_iff {μ : V → Bool} (h : lin μ) (a z : V) (q : State n) :
    has (step μ a q) z ↔ affine q.F q.y (add z a) ∧ μ (add z a) = true := by
  rw [step]
  split
  · rename_i j eq
    have hit : μ (q.F j) = true := List.find?_some (p:=fun i => μ (q.F i)) eq
    simp only [has,translated,filtered h (Span.single j) hit]
  · rename_i eq
    have dead : ∀ i, μ (q.F i) = false := by
      intro i
      have u : ¬ μ (q.F i) = true := List.find?_eq_none.mp eq i (List.mem_finRange i)
      simpa using u
    split
    · rename_i yes
      rw [has,translated]
      exact ⟨fun e => ⟨e,(silent h dead e).trans yes⟩,fun e => e.1⟩
    · rename_i no
      rw [has]
      exact ⟨False.elim,fun e => no ((silent h dead e.1).symm.trans e.2)⟩

/-- Both directions including the inconsistent case. -/
theorem exact_step {μ : V → Bool} (h : lin μ) (a z : V) (q : State n) :
    has (step μ a q) z ↔ ∃ x, affine q.F q.y x ∧ μ x = true ∧ z = add x a := by
  rw [step_iff h]
  constructor
  · intro e
    exact ⟨add z a,e.1,e.2,(cancel z a).symm⟩
  · rintro ⟨x,u,v,rfl⟩
    rw [cancel]
    exact ⟨u,v⟩

theorem nonempty (q : State n) : has (some q) q.y := by
  rw [has,affine,self_add];exact Span.nil

theorem refuses {μ : V → Bool} (h : lin μ) (a : V) (q : State n) :
    step μ a q = none ↔ ¬∃ x, affine q.F q.y x ∧ μ x = true := by
  constructor
  · rintro bad ⟨x,hx,e⟩
    have xok := (exact_step h a (add x a) q).mpr ⟨x,hx,e,rfl⟩
    rw [bad,has] at xok
    exact xok
  · intro bad
    cases e : step μ a q with
    | none => rfl
    | some p =>
      have y := nonempty p
      rw [←e,exact_step h] at y
      obtain ⟨x,u,v,_⟩ := y
      exact False.elim (bad ⟨x,u,v⟩)

-- A list denotes just the active slots. Removing the zero placeholders
-- is harmless for the implementation's explicit padding convention.
variable (B : V → V → Bool)

def scan : Option (State n) → List V → Option (State n)
  | q,[] => q
  | q,a::w => scan (q.bind (step (B a) a)) w
def legal : V → List V → Prop
  | _,[] => True
  | x,a::w => B a x = true ∧ legal (add x a) w
def shift : List V → V
  | [] => zero
  | a::w => add a (shift w)

theorem scan_iff (h : ∀ a, lin (B a)) (w : List V) (q : Option (State n)) (z : V) :
    has (scan B q w) z ↔ has q (add z (shift w)) ∧ legal B (add z (shift w)) w := by
  induction w generalizing q z with
  | nil => simp [scan,legal,shift,add_zero]
  | cons a w ih =>
    rw [scan,ih,shift,comm a (shift w),←assoc,legal,cancel]
    cases q with
    | none => simp [has]
    | some q =>
      rw [Option.bind_some,step_iff (h a),has]
      simp only [and_assoc]

theorem recovers (h : ∀ a, lin (B a)) {w : List V} {q p : State n}
    (yes : scan B (some q) w = some p) :
    let x := add p.y (shift w)
    affine q.F q.y x ∧ legal B x w := by
  have y := nonempty p
  rw [←yes,scan_iff B h] at y
  exact y

theorem scan_refuses (h : ∀ a, lin (B a)) (w : List V) (q : State n) :
    scan B (some q) w = none ↔ ¬∃ x, affine q.F q.y x ∧ legal B x w := by
  constructor
  · rintro bad ⟨x,hx,e⟩
    have out := scan_iff B h w (some q) (add x (shift w))
    rw [bad,has,cancel,has] at out
    exact out.mpr ⟨hx,e⟩
  · intro bad
    cases e : scan B (some q) w with
    | none => rfl
    | some p =>
      exact False.elim (bad ⟨_,recovers B h e⟩)


def unit (i : Fin n) : V := fun j => decide (j = i.val)
def root (d : Nat) : State d := ⟨unit,zero⟩
def finite (d : Nat) (x : V) : Prop := ∀ i, d ≤ i → x i = false
def initial (d : Nat) (x : V) : V := fun i => if i < d then x i else false

theorem fill {k : Nat} (x : V) (hk : k ≤ n) : Span (unit (n:=n)) (initial k x) := by
  induction k with
  | zero =>
    rw [show initial 0 x = zero by funext i; simp [initial,zero]]
    exact Span.nil
  | succ k ih =>
    let e : Fin n := ⟨k,hk⟩
    let v := if x k then unit e else zero
    have u : Span (unit (n:=n)) v := by
      unfold v
      split
      · exact Span.single e
      · exact Span.nil
    have eq : initial (k+1) x = add (initial k x) v := by
      funext i
      by_cases m : i = k
      · subst i
        cases a : x k <;> simp [initial,add,v,a,unit,e,zero]
      · have t : v i = false := by
          unfold v
          split <;> simp [unit,e,m,zero]
        simp [add,initial,t,show i<k+1 ↔ i<k by constructor <;> intro <;> omega]
    rw [eq]
    exact Span.plus (ih (by omega)) u

theorem root_iff (d : Nat) (x : V) :
    affine (root d).F (root d).y x ↔ finite d x := by
  simp only [root,affine,zero_add]
  constructor
  · intro s
    induction s with
    | nil => intro i _;rfl
    | single j =>
      intro i hi
      simp [unit,show i ≠ j.val by omega]
    | plus hx hy a b => intro i hi; simp [add,a i hi,b i hi]
  · intro f
    have same : initial d x = x := by
      funext i
      unfold initial
      split
      · rfl
      · exact (f i (by omega)).symm
    exact same ▸ fill x (Nat.le_refl d)

theorem canonical (h : ∀ a, lin (B a)) {w : List V} {p : State n}
    (yes : scan B (some (root n)) w = some p) :
    let x := add p.y (shift w)
    finite n x ∧ legal B x w := by
  obtain ⟨a,b⟩ := recovers B h yes
  exact ⟨(root_iff n _).mp a,b⟩

theorem infeasible (h : ∀ a, lin (B a)) (w : List V) (d : Nat) :
    scan B (some (root d)) w = none ↔ ¬∃ x, finite d x ∧ legal B x w := by
  simp only [scan_refuses B h,root_iff]


theorem excludes_zero (h : ∀ a, lin (B a)) {a : V} {w : List V} {p : State n}
    (yes : scan B (some (root n)) (a::w) = some p) :
    add p.y (shift (a::w)) ≠ zero := by
  have first : B a (add p.y (shift (a::w))) = true := (canonical B h yes).2.1
  intro bad
  rw [bad,at_zero (h a)] at first
  contradiction

theorem padded (h : ∀ a, lin (B a)) (sym : ∀ x y, B x y = B y x) (q : State n) :
    center (B zero) zero q.y = q.y ∧
    columns (B zero) zero q.F = q.F ∧
    add q.y zero = q.y ∧ (∀ i, B zero i = false) := by
  have c : columns (B zero) zero q.F = q.F := by
    funext i
    simp [columns,erase,add_zero]
  exact ⟨by simp [center,add_zero],c,add_zero _,fun i => (sym zero i).trans (at_zero (h i))⟩
end Affine10

#print axioms Affine10.zero_add
#print axioms Affine10.add_zero
#print axioms Affine10.self_add
#print axioms Affine10.assoc
#print axioms Affine10.comm
#print axioms Affine10.cancel
#print axioms Affine10.interchange
#print axioms Affine10.at_zero
#print axioms Affine10.represented
#print axioms Affine10.erase_linear
#print axioms Affine10.erase_span
#print axioms Affine10.kernel
#print axioms Affine10.move_origin
#print axioms Affine10.filtered
#print axioms Affine10.translated
#print axioms Affine10.silent
#print axioms Affine10.step_iff
#print axioms Affine10.exact_step
#print axioms Affine10.nonempty
#print axioms Affine10.refuses
#print axioms Affine10.scan_iff
#print axioms Affine10.recovers
#print axioms Affine10.scan_refuses
#print axioms Affine10.fill
#print axioms Affine10.root_iff
#print axioms Affine10.canonical
#print axioms Affine10.infeasible
#print axioms Affine10.excludes_zero
#print axioms Affine10.padded
