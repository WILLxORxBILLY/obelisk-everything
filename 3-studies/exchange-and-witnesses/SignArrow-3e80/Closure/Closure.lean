import Arrow
open Obelisk Arrow
namespace Closure
variable {V : Type}
def Perfect (p : V → V) := (∀ x, p (p x) = x) ∧ ∀ x, p x ≠ x

-- The two local clauses of opposite comparison used below.
def Opposite (op : (V → V) → (V → V) → (V → V)) :=
  ∀ a b, Perfect a → Perfect b →
    (∀ x, a x = b x → op a b x = a x) ∧
    (∀ x, a x ≠ b x → b (a x) = a (b x) → op a b x = b (a x))

variable [DecidableEq V]
def sw (u v x : V) := if x = u then v else if x = v then u else x
def mirror (u v : V) (p : V → V) (x : V) := sw u v (p (sw u v x))

theorem swapTwice (u v x : V) : sw u v (sw u v x) = x := by
  unfold sw
  grind

theorem mirrorPerfect {p : V → V} (hp : Perfect p) (u v : V) :
    Perfect (mirror u v p) := by
  constructor
  · intro x
    unfold mirror
    rw [swapTwice,hp.1,swapTwice]
  · intro x h
    have h' := congrArg (sw u v) h
    unfold mirror at h'
    rw [swapTwice] at h'
    exact hp.2 _ h'

variable {op : (V → V) → (V → V) → (V → V)}
theorem lock (rule : Opposite op) {p : V → V} (hp : Perfect p)
    (u v : V) (uv : u ≠ v) : op p (mirror u v p) u = v := by
  obtain ⟨same,square⟩ := rule p _ hp (mirrorPerfect hp u v)
  have iu := hp.1 u
  have iv := hp.1 v
  have nu := hp.2 u
  have nv := hp.2 v
  by_cases h : p u = v
  · rw [same u, h]
    unfold mirror sw
    grind
  · have a : mirror u v p u = p v := by unfold mirror sw; grind
    have b : mirror u v p (p u) = v := by unfold mirror sw; grind
    rw [square u (by grind) (by rw [b,a,iv]),b]

theorem preserve (rule : Opposite op) {p : V → V} (hp : Perfect p)
    {u v x y : V} (h : p x = y) (hu : x ≠ u) (hv : x ≠ v)
    (yu : y ≠ u) (yv : y ≠ v) : op p (mirror u v p) x = y := by
  have e : p x = mirror u v p x := by simp [mirror,sw,hu,hv,h,yu,yv]
  exact ((rule p _ hp (mirrorPerfect hp u v)).1 x e).trans h

-- The vertices listed in xs are representatives or all vertices of the prescribed pairs.
-- Repetitions are harmless.
theorem forceList (rule : Opposite op) (family : (V → V) → Prop)
    (valid : ∀ p, family p → Perfect p)
    (closed : ∀ p q, family p → family q → family (op p q))
    (target : V → V) (ht : Perfect target)
    (sym : ∀ u p, family p → family (mirror u (target u) p))
    (existsP : ∃ p, family p) (xs : List V) :
    ∃ p, family p ∧ ∀ x ∈ xs, p x = target x := by
  induction xs with
  | nil =>
    obtain ⟨p,hp⟩ := existsP
    exact ⟨p,hp,by simp⟩
  | cons u xs ih =>
    obtain ⟨p,mem,ok⟩ := ih
    have hp := valid p mem
    let q := op p (mirror u (target u) p)
    have mq : family q := closed _ _ mem (sym u p mem)
    have hit : q u = target u := lock rule hp _ _ (Ne.symm (ht.2 u))
    refine ⟨q,mq,?_⟩
    intro x hx
    by_cases a : x = u
    · exact a.symm ▸ hit
    by_cases b : x = target u
    · subst x
      rw [ht.1,← hit,(valid q mq).1]
    have e := ok x (by simpa [a] using hx)
    have xu := ht.1 x
    have uu := ht.1 u
    exact preserve rule hp e a b (by grind) (by grind)

theorem compelled (rule : Opposite op) (family : (V → V) → Prop)
    (valid : ∀ p, family p → Perfect p)
    (closed : ∀ p q, family p → family q → family (op p q))
    (target : V → V) (ht : Perfect target)
    (sym : ∀ u p, family p → family (mirror u (target u) p))
    (existsP : ∃ p, family p) (xs : List V) (all : ∀ x, x ∈ xs) :
    family target := by
  obtain ⟨p,mem,ok⟩ := forceList rule family valid closed target ht sym existsP xs
  have e : p = target := funext fun x => ok x (all x)
  exact e ▸ mem

theorem static {X : Type} (valid : X → Prop) (x : X) (ok : valid x) :
    ∃ history : Nat → X, (∀ n, valid (history n)) ∧
      ∀ n, history (n+1) = history n := ⟨fun _ => x, fun _ => ok, fun _ => rfl⟩

theorem lastPrice (m : Nat) :
    (∃ s : Fin 2 → Fin m, Rec (fun x => ((),s x)) id) ↔ 2 ≤ m :=
  exactRepair _ _ id (fun _ _ => rfl) (fun _ _ e => e) id (fun _ _ _ e => e)

theorem pencilPrice (m : Nat) :
    (∃ s : Fin 13 → Fin m, Rec (fun x => ((),s x)) id) ↔ 13 ≤ m :=
  exactRepair _ _ id (fun _ _ => rfl) (fun _ _ e => e) id (fun _ _ _ e => e)

#print axioms lock
#print axioms preserve
#print axioms compelled
#print axioms static
#print axioms lastPrice
#print axioms pencilPrice
end Closure

namespace Closure
open Obelisk Arrow
-- Simultaneous differences on the verified four-bit labels of the six-point model.
abbrev Word := Bool × Bool × Bool × Bool
def add (x y : Word) : Word :=
  (x.1 ^^ y.1,x.2.1 ^^ y.2.1,x.2.2.1 ^^ y.2.2.1,x.2.2.2 ^^ y.2.2.2)
theorem xorStep (x y z : Bool) : ((x ^^ y) ^^ (x ^^ z)) = (y ^^ z) := by
  cases x <;> cases y <;> cases z <;> decide
theorem twice (x y z : Word) : add (add x y) (add x z) = add y z := by
  simp only [add]
  exact Prod.ext (xorStep _ _ _) (Prod.ext (xorStep _ _ _) (Prod.ext (xorStep _ _ _) (xorStep _ _ _)))

theorem foldPrice (n m : Nat) :
    (∃ s : Fin (n+1) → Fin m, Rec (fun x => ((),s x)) id) ↔ n+1 ≤ m :=
  exactRepair _ _ id (fun _ _ => rfl) (fun _ _ e => e) id (fun _ _ _ e => e)

-- Once a pair is present, reflecting in it changes nothing.
variable {V : Type} [DecidableEq V]
theorem fixed (op : (V → V) → (V → V) → (V → V)) (rule : Opposite op)
    (p : V → V) (hp : Perfect p) (u v : V) (h : p u = v) :
    op p (mirror u v p) = p := by
  funext x
  apply (rule p _ hp (mirrorPerfect hp u v)).1
  have a := hp.1 x
  have b := hp.1 u
  have c := hp.1 v
  unfold mirror sw
  grind

theorem idempotent (op : (V → V) → (V → V) → (V → V)) (rule : Opposite op)
    (valid : ∀ a b, Perfect a → Perfect b → Perfect (op a b))
    (p : V → V) (hp : Perfect p) (u v : V) (h : u ≠ v) :
    let q := op p (mirror u v p)
    op q (mirror u v q) = q :=
  fixed op rule _ (valid p _ hp (mirrorPerfect hp u v)) u v (lock rule hp _ _ h)
#print axioms twice
#print axioms foldPrice
#print axioms idempotent
end Closure
