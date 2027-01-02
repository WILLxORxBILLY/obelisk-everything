import Rigidity
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Card
namespace Directions
namespace Positive
variable {X I J : Type} [Fintype X] [Fintype I] [Fintype J]
variable (G : Certificate X I J) (f : X → X)

def triple (a b c : X) :=
  G.adj a b ∧ ∀ x, G.adj c x ↔ ¬ (G.adj a x ↔ G.adj b x)

theorem faithful_bijection (hf : Keeps G f) (h : faithful G f) :
    Function.Bijective f ∧ ∀ x y, G.adj (f x) (f y) ↔ G.adj x y := by
  have k : ∀ x y, G.adj (f x) (f y) ↔ G.adj x y := by
    intro x y
    refine ⟨fun e => ?_,hf x y⟩
    by_cases a : x = y
    · subst y; exact (G.loop _ e).elim
    exact Classical.byContradiction fun d => (h x y ⟨a,d⟩).2 e
  have inj : Function.Injective f := by
    intro x y e
    by_cases u : x = y
    · exact u
    have a : ¬ G.adj x y := fun b => G.loop (f y) (e ▸ hf x y b)
    exact ((h x y ⟨u,a⟩).1 e).elim
  exact ⟨⟨inj,Finite.surjective_of_injective inj⟩,k⟩

theorem third_forced (hf : Keeps G f) (h : faithful G f) :
    ∀ a b c, triple G a b c → triple G (f a) (f b) (f c) := by
  obtain ⟨k,r⟩ := faithful_bijection G f hf h
  intro a b c t
  refine ⟨hf a b t.1,?_⟩
  intro z
  obtain ⟨x,rfl⟩ := k.2 z
  rw [r,r,r]
  exact t.2 x

theorem one_to_all (hf : Keeps G f) (h : localPaths G) (p : globalPaths G)
    (one : ∃ a b c, triple G a b c ∧ triple G (f a) (f b) (f c) ∧
      ∃ d, G.adj d a ∧ G.adj d b ∧ f d ≠ f c) :
    ∀ a b c, triple G a b c → triple G (f a) (f b) (f c) := by
  rcases dichotomy G f hf h p with t|t
  · exact third_forced G f hf t
  · obtain ⟨a,b,c,_,e,d,u,v,k⟩ := one
    exact ((e.2 (f d)).mp (t c d k.symm) ⟨fun _ => G.sym (hf d b v),fun _ => G.sym (hf d a u)⟩).elim

theorem no_coloring (w a : Nat)
    (capacity : w*a < Fintype.card X)
    (clique : coloring G f → ∃ q : X → Fin w, ∀ x y, q x = q y → f x = f y)
    (independent : ∃ r : X → Fin a, ∀ x y, f x = f y → r x = r y → x = y) :
    ¬ coloring G f := by
  intro col
  obtain ⟨q,hq⟩ := clique col
  obtain ⟨r,hr⟩ := independent
  let t := fun x => (q x,r x)
  have inj : Function.Injective t := by
    intro x y e
    exact hr x y (hq x y (congrArg Prod.fst e)) (congrArg Prod.snd e)
  have b := Fintype.card_le_of_injective t inj
  rw [Fintype.card_prod,Fintype.card_fin,Fintype.card_fin] at b
  exact Nat.not_le_of_gt capacity b

theorem rigid (hf : Keeps G f) (h : localPaths G) (p : globalPaths G)
    (nc : ¬ coloring G f) :
    Function.Bijective f ∧ (∀ a b c, triple G a b c → triple G (f a) (f b) (f c)) ∧
    (∃ d : {y // ∃ x, f x = y} → X, ∀ x, d ⟨f x,x,rfl⟩ = id x) := by
  have a := (dichotomy G f hf h p).resolve_right nc
  have b := (faithful_bijection G f hf a).1
  refine ⟨b,third_forced G f hf a,?_⟩
  rw [Obelisk.recovery_iff_constant_on_fibres f id]
  exact fun _ _ e => b.1 e

theorem exponential_gap (m : Nat) (h : 4 ≤ m) : 2*m+1 < 2^m-1 := by
  induction m, h using Nat.le_induction with
  | base => decide
  | succ m h ih =>
    rw [Nat.pow_succ]
    omega

theorem absorbing (g : X → X) (c : coloring G f) (hg : Keeps G g) :
    coloring G (g ∘ f) ∧ (∀ x y, g (f x) = g (f y) ↔ f x = f y) ∧
    (∀ x y, f (g x) ≠ f (g y) → G.adj (f (g x)) (f (g y))) := by
  refine ⟨?_,?_,fun x y => c (g x) (g y)⟩
  · intro x y ne
    exact hg _ _ (c _ _ (fun e => ne (congrArg g e)))
  · intro x y
    refine ⟨fun e => ?_,congrArg g⟩
    apply Classical.byContradiction
    intro d
    have a := hg _ _ (c _ _ d)
    rw [e] at a
    exact G.loop _ a

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms faithful_bijection
#print axioms third_forced
#print axioms one_to_all
#print axioms no_coloring
#print axioms rigid
#print axioms exponential_gap
#print axioms absorbing
end Positive
end Directions
