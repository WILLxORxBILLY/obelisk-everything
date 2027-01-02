import Division
namespace Moving
open Compatibility
open ObeliskV6.Bridges.QuaternionFourClass (G gmul)
set_option maxHeartbeats 24000000
set_option maxRecDepth 12000

def word (u v : G) : List Bool → G
  | [] => 0
  | i :: w => gmul (if i then u else v) (word u v w)
def Pure (f : G → G → G) := ∀ u v, active u v → ∃ w, f u v = word u v w
def pool (u v x : G) : Bool :=
  x == 0 || x == 4 || x == u || x == v || x == minus u || x == minus v ||
  x == gmul u v || x == gmul v u

theorem small : ∀ u v, active u v → ∀ x, pool u v x →
    (∀ i : Bool, pool u v (gmul (if i then u else v) x)) ∧
    (ok (seat true x u v) → x = gmul u v ∨ x = gmul v u) := by decide +kernel

theorem products {f : G → G → G} (a : Legal f) (p : Pure f) (u v : G)
    (h : active u v) : f u v = gmul u v ∨ f u v = gmul v u := by
  have t (w : List Bool) : pool u v (word u v w) := by
    induction w with
    | nil => rfl
    | cons i w ih => exact (small u v h _ ih).1 i
  obtain ⟨w,e⟩ := p u v h
  have c := t w
  rw [← e] at c
  exact (small u v h _ c).2 (a _ _ h true)

theorem oppositeTotals (u v x y : G) (h : active u v) (k : active x y) (r : Bool) :
    total (fill r true u v) = total (fill (!r) false x y) := by
  rw [(pairTable u v h r true).2.2.2.1,(pairTable x y k (!r) false).2.2.2.1]
  cases r <;> rfl

theorem uniform {f : G → G → G} (a : Legal f) (p : Pure f) :
    Good f ↔ ∃ r, ∀ u v, active u v → f u v = compose r u v := by
  rw [criterion a]
  constructor
  · intro g
    have t : active 1 2 := by decide
    have e : ∃ r, f 1 2 = compose r 1 2 := by
      rcases products a p 1 2 t with b | b
      · exact ⟨false,b⟩
      · exact ⟨true,b⟩
    obtain ⟨r,b⟩ := e
    refine ⟨r,?_⟩
    intro u v h
    have d : f u v ≠ compose (!r) u v := by
      intro m
      apply g 1 2 u v t h
      rw [b,m]
      exact oppositeTotals 1 2 u v t h r
    rcases products a p u v h with w | w
    · cases r
      · exact w
      · exact False.elim (d w)
    · cases r
      · exact False.elim (d w)
      · exact w
  · rintro ⟨r,b⟩ u v x y h k
    rw [b u v h,b x y k]
    change total (fill r true u v) ≠ total (fill r false x y)
    rw [(pairTable u v h r true).2.2.2.1,(pairTable x y k r false).2.2.2.1]
    cases r <;> decide

theorem works (r : Bool) : Legal (compose r) ∧ Pure (compose r) ∧ Good (compose r) := by
  have a : Legal (compose r) := fun u v h i => (pairTable u v h r i).2.1
  have b : Pure (compose r) := by
    intro u v h
    refine ⟨[!r,r],?_⟩
    have t : ∀ g : G, gmul g 0 = g := by decide
    cases r <;> simp [compose,word,t]
  exact ⟨a,b,(uniform a b).mpr ⟨r,fun _ _ _ => rfl⟩⟩
