import Realize
import Positive
namespace Record
open OnlyThoseTwo Realize Positive
set_option autoImplicit false
variable {I V : Type} [Add V] [Zero V] (f : Orbit.Form V)
variable {L : Law V} {r t : Rec V}

def write (s : I → Thing V) : Tree I → Thing V
  | .leaf i => s i
  | .node p q => .made (write s p) (write s q)

def Complete (r : Rec V) :=
  ∀ u v, Thing.made u v ∈ r → u ∈ r ∧ v ∈ r ∧ f.B (val f u) (val f v) = true

theorem later (h : Complete f r) (m : Later (frame f) L r t) : Complete f t := by
  induction m with
  | refl => exact h
  | act _ ok ih =>
    intro u v hv
    rcases List.mem_cons.mp hv with eq|z
    · cases eq
      exact ⟨List.mem_cons_of_mem _ ok.1,List.mem_cons_of_mem _ ok.2.1,ok.2.2.1⟩
    · obtain ⟨a,b,p⟩ := ih u v z
      exact ⟨List.mem_cons_of_mem _ a,List.mem_cons_of_mem _ b,p⟩

theorem meaning (s : I → Thing V) (u : Tree I) :
    val f (write s u) = value (fun i => val f (s i)) u := by
  induction u with
  | leaf i => rfl
  | node p q a b =>
    change val f (write s p) + val f (write s q) = _
    rw [a,b];rfl

theorem present (s : I → Thing V) (h : Complete f r) (u : Tree I) (m : write s u ∈ r) :
    Works f (fun i => val f (s i)) u := by
  induction u with
  | leaf i => trivial
  | node p q a b =>
    obtain ⟨v,w,k⟩ := h (write s p) (write s q) m
    rw [meaning,meaning] at k
    exact ⟨a v,b w,k⟩

variable (two : OnlyTwo L) (mg : ByMeaning (frame f) L)
  (nn : NoNames (frame f) L) (act : Acts (frame f) L)
include two mg nn act

theorem exact_tree (s : I → Thing V) (inputs : ∀ i, s i ∈ r) (h : Complete f r)
    (u : Tree I) :
    Makeable (frame f) L r (write s u) ↔ Works f (fun i => val f (s i)) u := by
  constructor
  · rintro ⟨t,g,m⟩
    exact present f s (later f h g) u m
  intro w
  induction u with
  | leaf i => exact ⟨r,.refl,inputs i⟩
  | node p q a b =>
    rw [Works] at w
    apply nothing_withheld (frame f) two mg nn act (a w.1) (b w.2.1)
    change f.B (val f (write s p)) (val f (write s q)) = true
    rw [meaning,meaning]; exact w.2.2

theorem recognize (e : I → V) (c : Orbit.Connected f e)
    (edge : ∃ i j, f.B (e i) (e j) = true)
    (pairs : List (I × I)) (all : ∀ i j, (i,j) ∈ pairs) :
    ∃ u : Tree I, ∀ s : I → Thing V, ∀ r t : Rec V, (∀ i, s i ∈ r) → Complete f r →
      Later (frame f) L r t →
      (Makeable (frame f) L t (write s u) ↔ Local.Match f e (fun i => val f (s i))) := by
  obtain ⟨u,k⟩ := Positive.recognize c edge pairs all
  refine ⟨u,?_⟩
  intro s r t inputs h m
  exact (exact_tree f two mg nn act s (fun i => m.sub (frame f) _ (inputs i))
    (later f h m) u).trans (k _)

#print axioms later
#print axioms meaning
#print axioms present
#print axioms exact_tree
#print axioms recognize
end Record
