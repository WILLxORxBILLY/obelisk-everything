import Std

namespace Otherness
variable {A : Type} (D : A → A → Bool)

def row (s : List A) (a : A) := (s.map (fun b => D a b)).foldr Bool.xor false

def cross (s t : List A) := (s.map (row D t)).foldr Bool.xor false

def grade : List A → Bool
  | [] => false
  | a :: s => (!row D s a) ^^ grade s

theorem cons (a b : A) (s : List A) :
    row D (b::s) a = (D a b ^^ row D s a) := by rfl

theorem row_append (s t : List A) (a : A) :
    row D (s++t) a = (row D s a ^^ row D t a) := by
  induction s with
  | nil => simp [row]
  | cons b s ih =>
    rw [List.cons_append,cons,cons,ih]
    cases D a b <;> cases row D s a <;> cases row D t a <;> rfl

theorem polarization (s t : List A) :
    grade D (s++t) = (grade D s ^^ grade D t ^^ cross D s t) := by
  induction s with
  | nil => simp [grade,cross]
  | cons a s ih =>
    have step : cross D (a::s) t = (row D t a ^^ cross D s t) := rfl
    rw [List.cons_append,grade,grade,step,ih,row_append]
    cases row D s a <;> cases row D t a <;> cases grade D s <;>
      cases grade D t <;> cases cross D s t <;> rfl

theorem rows_perm {s t : List A} (p : s.Perm t) (a : A) :
    row D s a = row D t a := by
  induction p with
  | nil => rfl
  | cons b _ ih => rw [cons,cons,ih]
  | swap b c s =>
    simp only [cons]
    cases D a b <;> cases D a c <;> cases row D s a <;> rfl
  | trans _ _ h k => exact h.trans k

theorem perm (sym : ∀ a b, D a b = D b a) {s t : List A}
    (p : s.Perm t) : grade D s = grade D t := by
  induction p with
  | nil => rfl
  | cons b h ih => rw [grade,grade,ih,rows_perm D h]
  | swap b c s =>
    simp only [grade,cons]
    rw [sym b c]
    cases D c b <;> cases row D s b <;> cases row D s c <;> cases grade D s <;> rfl
  | trans _ _ h k => exact h.trans k

theorem cancel (diag : ∀ a, D a a = false) (a : A) (s : List A) :
    grade D (a::a::s) = grade D s := by
  simp only [grade,cons,diag]
  cases row D s a <;> cases grade D s <;> rfl

theorem flip (a : A) (s : List A) (h : row D s a = true) :
    grade D (a::s) = grade D s := by simp [grade,h]

theorem cross_self (sym : ∀ a b, D a b = D b a) (diag : ∀ a, D a a = false)
    (s : List A) : cross D s s = false := by
  have zero : grade D (s++s) = false := by
    induction s with
    | nil => rfl
    | cons a s ih =>
      have p : ((a::s)++(a::s)).Perm (a::a::(s++s)) :=
        List.Perm.cons a List.perm_middle
      rw [perm D sym p,cancel D diag,ih]
  rw [polarization] at zero
  simpa using zero

theorem descent (sym : ∀ a b, D a b = D b a) (diag : ∀ a, D a a = false) :
    (∀ s t, row D s = row D t → grade D s = grade D t) ↔
    (∀ s, (∀ a, row D s a = false) → grade D s = false) := by
  constructor
  · intro h s hs
    exact h s [] (funext hs)
  · intro h s t eq
    have z := h (s++t) (by intro a; rw [row_append,eq]; simp)
    have e : cross D s t = cross D s s := by unfold cross; rw [eq]
    rw [polarization,e,cross_self D sym diag] at z
    cases hs : grade D s <;> cases ht : grade D t <;> simp_all

variable {R : Type}

inductive Walk : A → A → Prop
  | start (a : A) : Walk a a
  | step {a b c : A} : Walk a b → D b c = true → Walk a c

theorem two_values (sym : ∀ a b, D a b = D b a)
    (diag : ∀ a, D a a = false) (root : A)
    (conn : ∀ a, Walk D root a)
    (r : List A → R) (update : A → R → R)
    (swap : ∀ a b, r [a,b] = r [b,a])
    (dup : ∀ a, r [a,a] = r [])
    (active : ∀ a s, row D s a = true → r (a::s) = r s)
    (silent : ∀ a s, row D s a = false → r (a::s) = update a (r s)) :
    ∀ s, r s = if grade D s then r [root] else r [] := by
  have one : ∀ a, r [a] = r [root] := by
    intro a
    have path := conn a
    induction path with
    | start => rfl
    | @step j k _ edge ih =>
      have h : row D [k] j = true := by simp [row,edge]
      have g : row D [j] k = true := by simp [row,sym k j,edge]
      exact (active j [k] h).symm.trans
        ((swap j k).trans ((active k [j] g).trans ih))
  intro s
  induction s with
  | nil => rfl
  | cons a s ih =>
    cases h : row D s a with
    | true => simpa [grade,h,active a s h] using ih
    | false =>
      have u : update a (r []) = r [root] :=
        (silent a [] rfl).symm.trans (one a)
      have v : update a (r [root]) = r [] := by
        rw [← one a, ← silent a [a] (by simp [row,diag]),dup]
      rw [silent a s h,ih,grade,h]
      cases grade D s <;> simp [u,v]
end Otherness
