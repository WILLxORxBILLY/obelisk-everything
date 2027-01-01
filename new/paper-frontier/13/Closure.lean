import Std
namespace Closure
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 100000

-- A,B global parity sums. s,t count opposite banks, c the local second coefficient.
structure Cell where
  s : Bool
  t : Bool
  c : Bool

def hot (u : Cell) := u.s ^^ u.t
def coherent (u : Cell) : Prop := u.s = u.t → u.c = u.s
structure State (ι : Type) where
  a : Bool
  b : Bool
  f : ι → Cell

def Safe {ι : Type} (v : State ι) : Prop :=
  (v.a = true → v.b = false) ∧ (∀ i, coherent (v.f i)) ∧
  (∀ i, hot (v.f i) = true → v.a = true) ∧
  (∀ i j, hot (v.f i) = true → hot (v.f j) = true → i = j)

def move (a b d : Bool) (u : Cell) : Cell :=
  let p := !(a ^^ hot u)
  ⟨if d then u.s else u.s ^^ p, if d then u.t ^^ p else u.t,
   b ^^ (if d then u.s else u.t)⟩

def next {ι : Type} [DecidableEq ι] (v : State ι) (act : ι × Bool) : State ι :=
  let u := v.f act.1
  ⟨!(hot u),u.c ^^ (if act.2 then u.s else u.t),
   fun j => if j = act.1 then move v.a v.b act.2 u else v.f j⟩

theorem localStep (a b d : Bool) (x : Cell) (h : a = true → b = false)
    (g : coherent x) (e : hot x = true → a = true) :
    ((!hot x) = true → (x.c ^^ (if d then x.s else x.t)) = false) ∧
    coherent (move a b d x) ∧
    (hot (move a b d x) = true → (!hot x) = true) ∧
    (hot (move a b d x) = true → a = false) := by
  rcases x with ⟨s,t,c⟩
  cases a <;> cases b <;> cases d <;> cases s <;> cases t <;> cases c <;>
    simp_all [hot, coherent, move]

theorem step {ι : Type} [DecidableEq ι] (v : State ι) (i : ι) (d : Bool)
    (h : Safe v) : Safe (next v (i,d)) := by
  obtain ⟨a,b,c,e⟩ := h
  obtain ⟨p,q,r,t⟩ := localStep v.a v.b d (v.f i) a (b i) (c i)
  refine ⟨p,?_,?_,?_⟩
  · intro j
    by_cases g : j = i <;> simp [next,g,q,b]
  · intro j
    by_cases g : j = i
    · simpa [next,g] using r
    simp only [next, ite_eq_right g]
    intro hj
    cases hi : hot (v.f i)
    · rfl
    · exact False.elim (g (e j i hj hi))
  · intro j k
    by_cases g : j = i <;> by_cases l : k = i <;>
      simp only [next, g, l, ite_true, ite_false] <;> grind

theorem allWords {ι : Type} [DecidableEq ι] (v : State ι)
    (w : List (ι × Bool)) (h : Safe v) : Safe (w.foldl next v) := by
  induction w generalizing v with
  | nil => exact h
  | cons a w ih => exact ih _ (step v a.1 a.2 h)

def initial (ι : Type) : State ι := ⟨false,false,fun _ => ⟨false,false,false⟩⟩
theorem noEleven {ι : Type} [DecidableEq ι] (w : List (ι × Bool)) :
    let v := w.foldl next (initial ι)
    v.a = true → v.b = false :=
  (allWords (initial ι) w (by simp [Safe,initial,hot,coherent])).1

def bit (x i : Nat) := x / (2^i) % 2
def q (x : Nat) := (bit x 0 + bit x 1 + bit x 4 + bit x 5 +
  bit x 0 * bit x 4 + bit x 1 * bit x 5 + bit x 2 * bit x 3) % 2
def col (x : Nat) (D : List Nat) := (D.zipIdx.map fun (a,i) => bit x i * a).foldl Nat.xor 0
def P := [12,26,41,4,52]
def t (x : Nat) := ((P.map fun a =>
  ((List.range 6).map fun j => bit (col a [36,20,11,4,2,1]) j * bit x j).sum % 2).zipIdx.map
    fun (a,i) => a * 2^i).sum
def output (x : Nat) (a b d : Bool) :=
  let l := if d then [6,17,17,0,6] else [6,9,9,6,0]
  x ^^^ (if a then col (t x) P else 0) ^^^ (if b then col (col (t x) l) P else 0)
theorem finiteQ : ∀ (x : Fin 64) (a b d : Bool), (a = true → b = false) →
    q (output x.val a b d) = q x.val := by decide +kernel

theorem survival {ι : Type} [DecidableEq ι] (w : List (ι × Bool)) (x : Fin 64) (d : Bool) :
    let v := w.foldl next (initial ι)
    q (output x.val v.a v.b d) = q x.val :=
  finiteQ x _ _ d (noEleven w)

-- Every used letter in a negative central word needs even, positive multiplicity.
theorem lengthBound (L : List Nat) (h : ∀ n ∈ L, 0 < n ∧ n % 2 = 0) :
    2 * L.length ≤ L.sum := by
  induction L with
  | nil => simp
  | cons n L ih =>
    have a := h n (by simp)
    have b := ih (by intro j hj; exact h j (by simp [hj]))
    simp only [List.length_cons,List.sum_cons]
    omega
#print axioms survival
#print axioms lengthBound
end Closure
