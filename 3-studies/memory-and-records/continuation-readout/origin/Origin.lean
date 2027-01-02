import Arrow
open Imprint
namespace Origin
set_option autoImplicit false

variable {X : Type} (g : X → X → Bool)
inductive Chain (g : X → X → Bool) (x : X) : X → Prop
| here : Chain g x x
| step {y z : X} : Chain g x y → g y z = true → Chain g x z

def Connected := ∀ x y, Chain g x y
def Simplex (x : X) := ∀ y z, g x y = true → g x z = true → y ≠ z → g y z = true
def Complete := ∀ x y, x ≠ y → g x y = true
def degree (l : List X) (x : X) := l.countP (g x)
def common (l : List X) (x y : X) := l.countP fun z => g x z && g y z
-- Net change in undirected edges, plus one for the contact itself.
def score (l : List X) (x y : X) : Int :=
  (degree g l x : Int) - 2 * (common g l x y : Int)
def oneScore (l : List X) := ∀ a b x y, g a b = true → g x y = true →
  score g l a b = score g l x y

variable {g} {l : List X}
theorem regularity (sym : ∀ x y, g x y = g y x) (con : Connected g)
    (one : oneScore g l) (x y : X) : degree g l x = degree g l y := by
  have walk := con x y
  induction walk with
  | here => rfl
  | @step u v _ e ih =>
    have h := one u v v u e ((sym v u).trans e)
    have k : common g l u v = common g l v u := by
      unfold common
      simp [Bool.and_comm]
    unfold score at h
    rw [k] at h
    omega

theorem propagate (sym : ∀ x y, g x y = g y x) (con : Connected g)
    (one : oneScore g l) (a b x y : X) (e : g a b = true) (f : g x y = true) :
    common g l a b = common g l x y := by
  have h := one a b x y e f
  have k := regularity sym con one a x
  unfold score at h
  omega

-- In a connected regular graph a single simplicial vertex suffices.
theorem forced (sym : ∀ x y, g x y = g y x) (diag : ∀ x, g x x = false)
    (con : Connected g) (all : ∀ x, x ∈ l) (reg : ∀ x y, degree g l x = degree g l y)
    (nodup : l.Nodup) (a : X) (sa : Simplex g a) : Complete g := by
  classical
  let closedN (x : X) := l.filter fun y => decide (y = x) || g x y
  have mem (x y : X) : y ∈ closedN x ↔ y = x ∨ g x y = true := by
    simp [closedN,all]
  have len (x : X) : (closedN x).length = degree g l x + 1 := by
    have aux (s : List X) (nd : s.Nodup) :
        (s.filter fun y => decide (y = x) || g x y).length =
        degree g s x + if x ∈ s then 1 else 0 := by
      induction s with
      | nil => simp [degree]
      | cons y s ih =>
        obtain ⟨n,d⟩ := List.nodup_cons.mp nd
        specialize ih d
        unfold degree at *
        by_cases h : y = x
        · subst y; simp [diag,n] at *; omega
        · cases p : g x y <;> simp [h,Ne.symm h,p,ih] <;> omega
    simpa [closedN,all] using aux l nodup
  have subset (x : X) (hx : x ∈ closedN a) : closedN a ⊆ closedN x := by
    intro y hy
    apply (mem x y).mpr
    rcases (mem a x).mp hx with h|e
    · subst x; exact (mem a y).mp hy
    rcases (mem a y).mp hy with h|f
    · subst y; exact .inr ((sym _ _).trans e)
    by_cases n : y = x
    · exact .inl n
    exact .inr (sa _ _ e f (Ne.symm n))
  have back (x : X) (hx : x ∈ closedN a) : closedN x ⊆ closedN a := by
    intro y hy
    by_cases h : y ∈ closedN a
    · exact h
    have nd : (y :: closedN a).Nodup := List.nodup_cons.mpr ⟨h,nodup.filter _⟩
    have inc : y :: closedN a ⊆ closedN x := List.cons_subset.mpr ⟨hy,subset x hx⟩
    have bad := nd.length_le_of_subset inc
    rw [List.length_cons,len,len,reg a x] at bad
    omega
  have every (y : X) : y ∈ closedN a := by
    have path := con a y
    induction path with
    | here => exact (mem _ _).mpr (.inl rfl)
    | step _ e ih => exact back _ ih ((mem _ _).mpr (.inr e))
  intro x y n
  exact ((mem x y).mp (subset x (every x) (every y))).resolve_left (Ne.symm n)

theorem classifier (sym : ∀ x y, g x y = g y x) (con : Connected g) :
    oneScore g l ↔ (∀ x y, degree g l x = degree g l y) ∧
    ∀ a b x y, g a b = true → g x y = true → common g l a b = common g l x y := by
  constructor
  · exact fun one => ⟨regularity sym con one,propagate sym con one⟩
  · rintro ⟨r,c⟩ a b x y e f
    unfold score
    rw [r a x,c a b x y e f]

theorem unique (sym : ∀ x y, g x y = g y x) (diag : ∀ x, g x x = false)
    (con : Connected g) (all : ∀ x, x ∈ l) (nd : l.Nodup)
    (a : X) (sa : Simplex g a) : oneScore g l ↔ Complete g := by
  constructor
  · exact fun h => forced sym diag con all (regularity sym con h) nd a sa
  · intro c
    classical
    have counts (x y : X) (e : g x y = true) (s : List X) (n : s.Nodup) :
        degree g s x + (if x ∈ s then 1 else 0) = s.length ∧
        common g s x y + (if x ∈ s then 1 else 0) + (if y ∈ s then 1 else 0) = s.length := by
      classical
      have ne : x ≠ y := by intro h; subst y; rw [diag] at e; contradiction
      induction s with
      | nil => simp [degree,common]
      | cons z s ih =>
        obtain ⟨m,d⟩ := List.nodup_cons.mp n
        specialize ih d
        unfold degree common at *
        by_cases hx : x = z
        · subst z; simp [diag,Ne.symm ne,m] at *; exact ⟨ih.1,by omega⟩
        by_cases hy : y = z
        · subst z; simp [diag,hx,m,e] at *; omega
        simp [hx,hy,c _ _ hx,c _ _ hy]; omega
    intro x y u v e f
    have p := counts _ _ e l nd
    have q := counts _ _ f l nd
    simp [all] at p q
    unfold score
    omega

-- Net number of links gained: each affected pair is counted once,
-- at the recipient. The constant offset in score is exactly one.
theorem impact [DecidableEq X] (nd : l.Nodup) (all : ∀ x, x ∈ l)
    (diag : ∀ x, g x x = false) {a b : X} (e : g a b = true) :
    (degree (exchange g a b) l b : Int) - degree g l b = score g l a b - 1 := by
  have calcStep (s : List X) (n : s.Nodup) :
      (degree (exchange g a b) s b : Int) - degree g s b =
        score g s a b - (if b ∈ s then 1 else 0) := by
    induction s with
    | nil => simp [degree,score,common]
    | cons z s ih =>
      obtain ⟨m,d⟩ := List.nodup_cons.mp n
      specialize ih d
      unfold score degree common at *
      by_cases h : b = z
      · subst z
        simp [exchange,diag,e,m] at *
        omega
      cases u : g a z <;> cases v : g b z <;>
        simp [exchange,h,u,v] <;> omega
  simpa [all] using calcStep l nd

section
variable {Y Z : Type}
-- Any state-only statistic has exactly the same value on these alternatives.
theorem occurrence (x : X) (menu : X → Y) (result : Bool → Z) (ne : result false ≠ result true) :
    (¬ Rec (fun _ : Bool => menu x) result) ∧
    ∀ (T : Type) (tag : Bool → T), Rec (fun i => (menu x,tag i)) result ↔
      tag false ≠ tag true := by
  constructor
  · intro h
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true rfl)
  intro T tag
  constructor
  · intro h e
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true (Prod.ext rfl e))
  · intro e
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h
    have p : tag i = tag j := (Prod.mk.inj h).2
    cases i <;> cases j
    · rfl
    · exact (e p).elim
    · exact (e p.symm).elim
    · rfl
end

section
variable [DecidableEq X]
abbrev Edge (X : Type) := X × X
def applyEdge (g : X → X → Bool) (p : Edge X) := exchange g p.1 p.2
def swap (p : Edge X) : Edge X := (p.2,p.1)
def block (p : Edge X) := [p,swap p,p,swap p,p,swap p]
inductive Run : (X → X → Bool) → List (Edge X) → (X → X → Bool) → Prop
| nil (f) : Run f [] f
| cons {f h : X → X → Bool} {w : List (Edge X)} (p : Edge X)
    (ok : f p.1 p.2 = true) (r : Run (applyEdge f p) w h) : Run f (p::w) h

theorem loop (sym : ∀ x y, g x y = g y x) (diag : ∀ x, g x x = false)
    (p : Edge X) (e : g p.1 p.2 = true) {w : List (Edge X)} (r : Run g w g) :
    Run g (block p ++ w) g := by
  have ne : p.1 ≠ p.2 := by intro h; rw [h,diag] at e; contradiction
  obtain ⟨⟨i,j⟩,k,m,n,t⟩ := Arrow.six g p.1 p.2 ne diag sym e
  refine .cons p e (.cons (swap p) i (.cons p j (.cons (swap p) k (.cons p m (.cons (swap p) n ?_)))))
  change Run (Arrow.braid (Arrow.braid g p.1 p.2) p.2 p.1) w g
  rw [t]
  exact r

theorem arbitrary {Y : Type} (sym : ∀ x y, g x y = g y x)
    (diag : ∀ x, g x x = false) (pick : Y → Edge X)
    (ok : ∀ i, g (pick i).1 (pick i).2 = true) (word : List Y) :
    Run g (word.flatMap fun i => block (pick i)) g := by
  induction word with
  | nil => exact .nil _
  | cons i _ ih => exact loop sym diag (pick i) (ok i) ih
end

-- Counts alone force an outcome exactly at a singleton support.
theorem determined {Y : Type} (f : Y → Bool) (answer : Y) (h : f answer = true) :
    (∀ y, f y = true ↔ y = answer) ↔ ∀ y, y ≠ answer → f y = false := by
  constructor
  · intro p y n
    exact Bool.eq_false_iff.mpr fun e => n ((p y).mp e)
  · intro p y
    constructor
    case mpr => intro z; rw [z,h]
    intro e
    by_cases n : y = answer
    · exact n
    rw [p y n] at e
    contradiction
#print axioms determined
#print axioms classifier
#print axioms unique
#print axioms impact
#print axioms occurrence
#print axioms arbitrary
end Origin

namespace Origin
open Imprint
set_option autoImplicit false
variable {X : Type} [DecidableEq X] {g : X → X → Bool}
theorem fixed {a b : X} (d : g a a = false) (e : g a b = true) (z : X) :
    exchange g a b a z = g a z := by
  have n : a ≠ b := by intro h; rw [← h,d] at e; contradiction
  simp [exchange,n,d]

theorem commute {a b c : X} (d : g a a = false) (e : g a b = true) (f : g a c = true) :
    exchange (exchange g a b) a c = exchange (exchange g a c) a b := by
  funext x y
  conv => lhs; rw [exchange]
  conv => rhs; rw [exchange]
  rw [fixed d e,fixed d e,fixed d f,fixed d f]
  by_cases n : x = y
  · simp [exchange,n]
  simp only [exchange,ite_eq_right n]
  repeat
    any_goals split
  all_goals cases g x y <;> cases g a x <;> cases g a y <;> rfl

theorem square {a b c : X} (d : g a a = false) (e : g a b = true) (f : g a c = true)
    {w : List (Edge X)} (tail : Run g w g) :
    Run g ((a,b)::(a,c)::(a,b)::(a,c)::w) g := by
  have z := fixed d e c
  refine .cons (a,b) e (.cons (a,c) (z.trans f) ?_)
  change Run (exchange (exchange g a b) a c) _ _
  rw [commute d e f]
  have q := undo (exchange g a c) a b ((fixed d f a).trans d) ((fixed d f b).trans e)
  refine .cons (a,b) q.1 ?_
  change Run (exchange (exchange (exchange g a c) a b) a b) _ _
  rw [q.2]
  refine .cons (a,c) (undo g a c d f).1 ?_
  change Run (exchange (exchange g a c) a c) _ _
  rwa [(undo g a c d f).2]

theorem program {Y : Type} (a : X) (p q : Y → X) (d : g a a = false)
    (e : ∀ y, g a (p y) = true) (f : ∀ y, g a (q y) = true) (word : List Y) :
    Run g (word.flatMap fun y => [(a,p y),(a,q y),(a,p y),(a,q y)]) g := by
  induction word with
  | nil => exact .nil _
  | cons i _ ih => exact square d (e i) (f i) ih
#print axioms program
end Origin
