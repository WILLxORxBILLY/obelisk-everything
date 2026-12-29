import Uniform
namespace Uniform
open Recursive Recursive.Term
set_option autoImplicit false
variable {A I : Type} {D : Table A}

def triple (p q : A → Bool) (i : Fin 3) : A → Bool :=
  if i = 0 then p else if i = 1 then q else fun a => xor (p a) (q a)

def Triples (F : Family D) :=
  ∀ p q, let E := add D (triple p q)
         ∃ t : Term (A ⊕ Fin 3), ∀ z, F _ E z = pair E.test t (atom z)

def Linear (f : (A → Bool) → Bool) :=
  ∀ p q, f (fun a => xor (p a) (q a)) = xor (f p) (f q)

theorem additive (F : Family D) (h : Coherent F) (k : Triples F) :
    Linear (response F) := by
  intro p q
  obtain ⟨a,_,_⟩ := D.hit
  obtain ⟨t,g⟩ := k p q
  let E := add D (triple p q)
  have v (i : Fin 3) : response F (triple p q i) = read (triple p q i) (strip a t) :=
    (fresh F h E i).symm.trans ((g (.inr i)).trans (strip_read (D:=D) _ a t i))
  have u : response F p = read p (strip a t) := v 0
  have w : response F q = read q (strip a t) := v 1
  rw [u,w,← Future.linear]
  exact v 2

theorem original (F : Family D) (h : Coherent F) (k : Triples F)
    (E : Ext D I) (a : A) : F I E (.inl a) = response F (col E (.inl a)) := by
  let p := col E (.inl a)
  let G := add D (triple p p)
  have z : F _ G (.inr 0) = response F p := fresh F h G 0
  have e : (fun y => G.test y (.inl a)) = (fun y => G.test y (.inr 0)) := by
    have m : p a = false := (E.old a a).trans (D.diag a)
    funext y
    cases y with
    | inl b => exact (E.old b a).symm
    | inr i =>
      change triple p p i a = false
      unfold triple
      split <;> first | exact m | split <;> simp [m]
  obtain ⟨t,g⟩ := k p p
  rw [base F h E a, ← base F h G a, ← z, g, g]
  exact congrArg (fun d => read d t) e

def restrict [DecidableEq A] (l : List A) (p : A → Bool) (i : A) : Bool :=
  if i ∈ l then p i else false

theorem represent [DecidableEq A] (a : A) (f : (A → Bool) → Bool) (lin : Linear f)
    (l : List A) : ∃ t : Term A, ∀ p, f (restrict l p) = read p t := by
  induction l with
  | nil =>
    have z := lin (fun _ => false) (fun _ => false)
    simp only [Bool.xor_self] at z
    refine ⟨diff (atom a) (atom a),fun p => ?_⟩
    have e : restrict [] p = fun _ => false := by funext i; simp [restrict]
    rw [e,z]; simp [Recursive.read]
  | cons i l ih =>
    obtain ⟨t,g⟩ := ih
    by_cases mem : i ∈ l
    · refine ⟨t,fun p => ?_⟩
      have e : restrict (i::l) p = restrict l p := by
        funext j
        by_cases v : j = i <;> simp [restrict,v,mem]
      rw [e,g]
    · refine ⟨if f (Future.bit i) then diff (atom i) t else t,fun p => ?_⟩
      cases w : p i with
      | false =>
        have e : restrict (i::l) p = restrict l p := by
          funext j
          by_cases v : j = i <;> simp [restrict,v,w]
        rw [e,g]
        split <;> simp [Recursive.read,w]
      | true =>
        have e : restrict (i::l) p = fun j => xor (Future.bit i j) (restrict l p j) := by
          funext j
          by_cases v : j = i <;> simp [restrict,Future.bit,v,mem,w]
        rw [e,lin,g]
        cases b : f (Future.bit i) <;> simp [Recursive.read,w]

theorem three [DecidableEq A] (all : List A) (covers : ∀ a, a ∈ all)
    (F : Family D) (h : Coherent F) : Triples F ↔ ∃ t, Formula F t := by
  constructor
  · intro k
    obtain ⟨a,_,_⟩ := D.hit
    obtain ⟨t,g⟩ := represent a _ (additive F h k) all
    refine ⟨t,fun I E z => ?_⟩
    have e : restrict all (col E z) = col E z := by funext i; simp [restrict,covers]
    rw [← g,e]
    cases z with
    | inl b => exact original F h k E b
    | inr i => exact fresh F h E i
  · intro k p q
    exact ((uniform F).mpr k).1 _ (add D (triple p q))

#print axioms additive
#print axioms original
#print axioms represent
#print axioms three
end Uniform
