import Core
open CoreRows Return
namespace Tree
abbrev Word := List Bool
def diff : Word → Word → Prop
  | [], _ => False
  | _::_, [] => False
  | a::s,b::t => a ≠ b ∨ diff s t

theorem swap (s t : Word) : diff s t ↔ diff t s := by
  induction s generalizing t with
  | nil => cases t <;> simp [diff]
  | cons a s ih => cases t <;> simp [diff,ih,ne_comm]

theorem quiet (s : Word) : ¬ diff s s := by
  induction s with
  | nil => simp [diff]
  | cons _ _ ih => simp [diff,ih]

theorem fork (s t : Word) :
    diff s t ↔ diff (s ++ [false]) t ∧ diff (s ++ [true]) t := by
  induction s generalizing t with
  | nil =>
    cases t with
    | nil => simp [diff]
    | cons a t => cases a <;> simp [diff]
  | cons a s ih =>
    cases t with
    | nil => simp [diff]
    | cons b t =>
      by_cases e : a = b <;> simp [diff,e,ih]

theorem apart (s : Word) : diff (s ++ [false]) (s ++ [true]) := by
  induction s with
  | nil => simp [diff]
  | cons _ _ ih => simp [diff,ih]

theorem distinct (s t : Word) (h : ∀ u, diff s u ↔ diff t u) : s = t := by
  induction s generalizing t with
  | nil =>
    cases t with
    | nil => rfl
    | cons b t => have k := h [!b]; cases b <;> simp [diff] at k
  | cons a s ih =>
    cases t with
    | nil => have k := h [!a]; cases a <;> simp [diff] at k
    | cons b t =>
      have e : a = b := Classical.byContradiction fun n =>
        quiet (a::s) ((h _).mpr (Or.inl (Ne.symm n)))
      subst b
      have g := ih t (fun u => by simpa [diff] using h (a::u))
      rw [g]

abbrev Point := Bool × Word
def word (p : Point) := p.1 :: p.2
def D (p q : Point) := diff (word p) (word q)
def child (p : Point) (b : Bool) : Point := (p.1,p.2 ++ [b])

theorem bare : (∀ p q, D p q → D q p) ∧ (∀ p, ¬ D p p) ∧
    (∀ p, ∃ q, D p q) ∧ (∀ p q, (∀ t, D p t ↔ D q t) → p = q) := by
  refine ⟨fun _ _ => (swap _ _).mp,fun _ => quiet _,?_,?_⟩
  · intro p
    exact ⟨(!p.1,[]),by cases p with | mk a s => cases a <;> simp [D,word,diff]⟩
  · intro p q h
    have k : word p = word q := distinct _ _ (by
      intro u
      cases u with
      | nil => simp [word,diff]
      | cons a s => exact h (a,s))
    exact Prod.ext (List.cons.inj k).1 (List.cons.inj k).2

theorem pair (p : Point) : D (child p false) (child p true) ∧
    ∀ t, D p t ↔ D (child p false) t ∧ D (child p true) t :=
  ⟨apart (word p),fun t => fork (word p) (word t)⟩

theorem strict (p : Point) (b : Bool) : higher D p (child p b) := by
  have k := pair p
  have n : ¬ D p (child p b) := by
    intro h
    have g := (k.2 _).mp h
    cases b
    · exact bare.2.1 _ g.1
    · exact bare.2.1 _ g.2
  constructor
  · intro t h
    cases b
    · exact ((k.2 t).mp h).1
    · exact ((k.2 t).mp h).2
  · intro h
    cases b
    · exact bare.2.1 _ (((k.2 _).mp (h _ k.1)).2)
    · exact bare.2.1 _ (((k.2 _).mp (h _ (bare.1 _ _ k.1))).1)

theorem dispensable (p : Point) : ¬ needed D p ∧ ¬ essential D p := by
  have u : ¬ needed D p := by
    intro h
    obtain ⟨t,n,k⟩ := (criterion D p).mp h
    exact n (((pair p).2 t).mpr ⟨k _ (strict p false),k _ (strict p true)⟩)
  exact ⟨u,fun e => u (fun S h =>
    ⟨p,e S h,fun _ a => a,fun _ a => a⟩)⟩

theorem finiteLoss (A : Point → Prop) (g : generates D A) (L : List Point) :
    generates D (fun z => A z ∧ z ∉ L) := by
  induction L with
  | nil => simpa
  | cons x xs ih =>
    have e := erase D ih (dispensable x).1
    simpa only [List.mem_cons,not_or,and_assoc,and_left_comm,and_comm] using e

theorem bothAxes (L : List Point) :
    ∃ S : Point → Point → Prop, (∀ i a, S i a → a ∉ L) ∧
      ∀ i j, D i j ↔ ∀ a b, S i a → S j b → D a b := by
  let S := fun i a => a ∉ L ∧ covers D i a
  have all : generates D (fun _ => True) :=
    (sep D _).mpr (fun x _ n => ⟨x,trivial,fun _ p => p,n⟩)
  have g := (sep D _).mp (finiteLoss _ all L)
  have row (x y : Point) : D x y ↔ ∀ a, S x a → D a y := by
    refine ⟨fun d _ k => k.2 y d,?_⟩
    intro h
    apply Classical.byContradiction
    intro n
    obtain ⟨a,k,c,f⟩ := g x y n
    exact f (h a ⟨k.2,c⟩)
  refine ⟨S,fun _ _ k => k.1,?_⟩
  intro i j
  constructor
  · exact fun d a b u v => bare.1 _ _ (v.2 a (bare.1 _ _ (u.2 j d)))
  · intro h
    exact (row i j).mpr (fun a u => bare.1 _ _ ((row j a).mpr
      (fun b v => bare.1 _ _ (h a b u v))))
end Tree
#print axioms Tree.bare
#print axioms Tree.pair
#print axioms Tree.dispensable
#print axioms Tree.finiteLoss
#print axioms Tree.bothAxes
