import Local
namespace Positive
open Orbit
set_option autoImplicit false
variable {I V : Type} [Add V] [Zero V] {f : Form V}
variable {s t : I → V} {x : V}

inductive Tree (I : Type)
  | leaf : I → Tree I
  | node : Tree I → Tree I → Tree I
open Tree

def value (s : I → V) : Tree I → V
  | leaf i => s i
  | node a b => value s a + value s b

def Works (f : Form V) (s : I → V) : Tree I → Prop
  | leaf _ => True
  | node a b => Works f s a ∧ Works f s b ∧ f.B (value s a) (value s b) = true

theorem link (s t : I → V) (a : Tree I) : Local.Linked s t (value s a) (value t a) := by
  induction a with
  | leaf i => exact .initial i
  | node _ _ u v => exact .sum u v

theorem transfer (h : Local.Match f s t) (a : Tree I) (w : Works f s a) : Works f t a := by
  induction a with
  | leaf i => trivial
  | node a b u v =>
    rw [Works] at w ⊢
    exact ⟨u w.1,v w.2.1,(Local.compare h (link s t a) (link s t b)).symm.trans w.2.2⟩

theorem reached {a : Tree I} (w : Works f s a) : S f s (value s a) := by
  induction a with
  | leaf i => exact .start i
  | node a b u v =>
    rw [Works] at w
    exact .fire (u w.1) (v w.2.1) w.2.2

theorem build (w : S f s x) : ∃ a, Works f s a ∧ value s a = x := by
  induction w with
  | start i => exact ⟨leaf i,trivial,rfl⟩
  | fire _ _ h u v =>
    obtain ⟨a,p,rfl⟩ := u
    obtain ⟨b,q,rfl⟩ := v
    exact ⟨node a b,⟨p,q,h⟩,rfl⟩

/-- Keep the old test as a subtree, moving its output to any reached value. -/
theorem route (c : Connected f s) {a : Tree I} (p : Works f s a) (v : S f s x) :
    ∃ u, Works f s u ∧ value s u = x ∧ ∀ t, Works f t u → Works f t a := by
  induction graph c (reached p) v with
  | here => exact ⟨a,p,rfl,fun _ h => h⟩
  | next _ h ih =>
    obtain ⟨b,q,r,k⟩ := ih h.1
    obtain ⟨d,w,m⟩ := build h.2.1
    have e : f.B (value s b) (value s d) = true := by rw [m,r];exact h.2.2
    refine ⟨node b (node b d),⟨q,⟨q,w,e⟩,?_⟩,?_,?_⟩
    · rw [value,right f,f.diag,e];rfl
    · rw [value,value,remove f,m]
    · intro t z; rw [Works] at z;exact k t z.1

variable (c : Connected f s) (edge : ∃ i j, f.B (s i) (s j) = true)
include c edge

theorem both {a b : Tree I} (p : Works f s a) (q : Works f s b) :
    ∃ u, Works f s u ∧ ∀ t, Works f t u → Works f t a ∧ Works f t b := by
  obtain ⟨i,j,h⟩ := edge
  obtain ⟨l,v,d,k⟩ := route c p (.start i)
  obtain ⟨r,w,m,n⟩ := route c q (.start j)
  refine ⟨node l r,⟨v,w,by rw [d,m];exact h⟩,?_⟩
  intro t z;rw [Works] at z
  exact ⟨k t z.1,n t z.2.1⟩

theorem entry (i j : I) : ∃ u, Works f s u ∧
    ∀ t, Works f t u → f.B (s i) (s j) = f.B (t i) (t j) := by
  cases h : f.B (s i) (s j) with
  | true =>
    refine ⟨node (leaf i) (leaf j),⟨trivial,trivial,h⟩,?_⟩
    intro t k;rw [Works] at k;exact k.2.2.symm
  | false =>
    obtain ⟨a,b,p⟩ := remade c edge (.start i)
    obtain ⟨ha,hb,ab,r⟩ := p
    have ia : f.B (s i) a = true := by rw [← r,f.linear,f.diag,f.sym b,ab];rfl
    obtain ⟨v,hv,vi,vj⟩ := Collision.neighbour c (.start i) ha ia (.start j)
      ((f.sym _ _).trans h)
    obtain ⟨d,w,rfl⟩ := build hv
    have id' : Works f s (node d (leaf i)) := ⟨w,trivial,vi⟩
    have jd' : Works f s (node (node d (leaf j)) (leaf i)) :=
      ⟨⟨w,trivial,vj⟩,trivial,by rw [value,value,f.linear,vi,value,f.sym (s j),h];rfl⟩
    obtain ⟨u,g,k⟩ := both c edge id' jd'
    refine ⟨u,g,?_⟩
    intro t m
    obtain ⟨z,y⟩ := k t m
    rw [Works] at z y
    have e := y.2.2
    have zi : f.B (value t d) (t i) = true := z.2.2
    rw [value,value,f.linear,zi,value,f.sym (t j)] at e
    cases b : f.B (t i) (t j) with
    | false => rfl
    | true => rw [b] at e;cases e

theorem entries (pairs : List (I × I)) :
    ∃ u, Works f s u ∧ ∀ t, Works f t u →
      ∀ p ∈ pairs, f.B (s p.1) (s p.2) = f.B (t p.1) (t p.2) := by
  induction pairs with
  | nil =>
    obtain ⟨i,_,_⟩ := edge
    exact ⟨leaf i,trivial,by simp⟩
  | cons p ps ih =>
    obtain ⟨u,g,k⟩ := ih
    obtain ⟨v,w,m⟩ := entry c edge p.1 p.2
    obtain ⟨a,b,d⟩ := both c edge g w
    refine ⟨a,b,?_⟩
    intro t z r h
    obtain ⟨x,y⟩ := d t z
    rcases List.mem_cons.mp h with rfl|hx
    · exact m t y
    · exact k t x _ hx

theorem recognize (pairs : List (I × I)) (all : ∀ i j, (i,j) ∈ pairs) :
    ∃ u, ∀ t, Works f t u ↔ Local.Match f s t := by
  obtain ⟨u,h,k⟩ := entries c edge pairs
  exact ⟨u,fun t => ⟨fun w i j => k t w (i,j) (all i j),fun m => transfer m u h⟩⟩

#print axioms link
#print axioms transfer
#print axioms reached
#print axioms build
#print axioms route
#print axioms both
#print axioms entry
#print axioms entries
#print axioms recognize
end Positive
