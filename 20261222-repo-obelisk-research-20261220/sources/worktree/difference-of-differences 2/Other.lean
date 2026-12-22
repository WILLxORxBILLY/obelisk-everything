import Std
namespace Other
set_option autoImplicit false
structure World where
  A : Type
  r : A → A → Bool
  sym : ∀ a b, r a b = r b a
  diag : ∀ a, r a a = false
variable (G : World)
structure Edge where
  a : G.A
  b : G.A
  hit : G.r a b = true

def delta (e : Edge G) (t : G.A) := xor (G.r e.a t) (G.r e.b t)
def rel (e f : Edge G) := xor (delta G e f.a) (delta G e f.b)

theorem swap (e f : Edge G) : rel G e f = rel G f e := by
  unfold rel delta
  rw [G.sym f.a e.a,G.sym f.a e.b,G.sym f.b e.a,G.sym f.b e.b]
  exact (show ∀ a b c d : Bool, xor (xor a b) (xor c d) = xor (xor a c) (xor b d) by decide) _ _ _ _

theorem zero (e : Edge G) : rel G e e = false := by
  simp [rel,delta,G.diag,G.sym e.a e.b]

def rev (e : Edge G) : Edge G := ⟨e.b,e.a,(G.sym _ _).trans e.hit⟩
theorem unoriented (e f : Edge G) : rel G (rev G e) f = rel G e f ∧ rel G e (rev G f) = rel G e f := by
  simp [rel,delta,rev,Bool.xor_comm]

def lift : World := ⟨Edge G,rel G,swap G,zero G⟩
def tower : Nat → World
  | 0 => G
  | k+1 => lift (tower k)
def live := ∃ a b, G.r a b = true
def flat := ∀ x y z, G.r x y = true → G.r y z = true → ∀ t, G.r x t = G.r z t

theorem triangle_edge {a b c : G.A} (i : G.r a b = true) (j : G.r b c = true) :
    rel G ⟨a,b,i⟩ ⟨b,c,j⟩ = G.r a c := by
  simp [rel,delta,i,j,G.diag]

theorem silent (h : ¬ live (lift G)) (e f : Edge G) : rel G e f = false := by
  cases k : rel G e f with
  | false => rfl
  | true => exact (h ⟨e,f,k⟩).elim

theorem necessity (h : ¬ live (lift G)) : flat G := by
  have aux (x y z : G.A) (a : G.r x y = true) (b : G.r y z = true) :
      G.r x z = false := (triangle_edge G a b).symm.trans (silent G h _ _)
  have dir (x y z t : G.A) (a : G.r x y = true) (b : G.r y z = true) (c : G.r x t = true) :
      G.r z t = true := by
    have d := (G.sym y x).trans a
    have e := silent G h ⟨y,z,b⟩ ⟨x,t,c⟩
    simp [rel,delta,d,aux y x t d c,aux z y x ((G.sym _ _).trans b) d] at e
    exact e
  intro x y z a b t
  apply Bool.eq_iff_iff.mpr
  exact ⟨dir x y z t a b,dir z y x t ((G.sym _ _).trans b) ((G.sym _ _).trans a)⟩

theorem enough (h : flat G) : ¬ live (lift G) := by
  rintro ⟨e,f,k⟩
  change rel G e f = true at k
  have aux (a b c d : G.A) (i : G.r a b = true) (j : G.r c d = true) (p : G.r a c = true) :
      G.r b c = false ∧ G.r a d = false ∧ G.r b d = true := by
    have v := h b a c ((G.sym _ _).trans i) p
    have w := h a c d p j
    exact ⟨(v c).trans (G.diag _),(w d).trans (G.diag _),(v d).trans j⟩
  have l := aux _ _ _ _ e.hit f.hit
  have r := aux _ _ _ _ (rev G e).hit f.hit
  have s := aux _ _ _ _ e.hit (rev G f).hit
  have t := aux _ _ _ _ (rev G e).hit (rev G f).hit
  simp only [rev] at r s t
  unfold rel delta at k
  revert k l r s t
  generalize G.r e.a f.a = a; generalize G.r e.b f.a = b
  generalize G.r e.a f.b = c; generalize G.r e.b f.b = d
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem boundary : ¬ live (lift G) ↔ flat G := ⟨necessity G,enough G⟩

def triangle := ∃ a b c, G.r a b = true ∧ G.r b c = true ∧ G.r c a = true

theorem survives (h : triangle G) : triangle (lift G) := by
  obtain ⟨a,b,c,i,j,k⟩ := h
  exact ⟨⟨a,b,i⟩,⟨b,c,j⟩,⟨c,a,k⟩,(triangle_edge G i j).trans ((G.sym _ _).trans k),
    (triangle_edge G j k).trans ((G.sym _ _).trans i),
    (triangle_edge G k i).trans ((G.sym _ _).trans j)⟩

theorem forever (h : triangle G) (n : Nat) : triangle (tower G n) := by
  induction n with
  | zero => exact h
  | succ n ih => exact survives _ ih

def two : World := ⟨Bool,fun a b => xor a b,by decide,by decide⟩
theorem bare : live two ∧ ¬ live (lift two) := by
  refine ⟨⟨false,true,rfl⟩,enough _ ?_⟩
  unfold flat two; decide

theorem no_execution (h : triangle G) :
    ∃ occurs : Edge G → Edge G → Prop,
      (∀ e f, occurs e f → rel G e f = true) ∧ (∀ e f, ¬ occurs e f) ∧
      ∀ n, triangle (tower G n) :=
  ⟨fun _ _ => False,fun _ _ e => e.elim,fun _ _ e => e,forever G h⟩
end Other
#print axioms Other.unoriented
#print axioms Other.swap
#print axioms Other.zero
#print axioms Other.boundary
#print axioms Other.forever
#print axioms Other.bare
#print axioms Other.no_execution

namespace Other
/-- Use the same binary predicate twice. Reversing the inputs must not
matter, equal inputs are silent, and at least one comparison is positive. -/
theorem binary_gate (g : Bool → Bool → Bool)
    (sym : ∀ a b, g a b = g b a) (z : ∀ a, g a a = false)
    (pos : ∃ a b, g a b = true) : ∀ a b, g a b = xor a b := by
  have on : g false true = true := by
    obtain ⟨a,b,h⟩ := pos
    cases a <;> cases b <;> (try simp [z,sym true false] at h) <;> exact h
  intro a b
  cases a <;> cases b <;> simp [z,sym true false,on]

/-- A performed initial positive encounter does not imply a second one. -/
theorem one_only (G : World) (e : Edge G) :
    ∃ events : List (Edge G), events = [e] ∧
      ¬ ∃ a b, a ∈ events ∧ b ∈ events ∧ rel G a b = true := by
  exact ⟨[e],rfl,by simp [zero]⟩
end Other
#print axioms Other.binary_gate
#print axioms Other.one_only
