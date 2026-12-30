import Joint
/- When does the property of recovered comparison survive reversing
   every incidence across a cut? Both tables are defined on the same items. -/
namespace Switch
open Joint
variable {X : Type} (M N : World X) (f : X → Bool)
def Full := ∀ a b, M.D a b = true → ∃ c, Joint.Sum M a b c
def Cut := ∀ a b, N.D a b = xor (xor (M.D a b) (f a)) (f b)
def Linear := ∀ a b c, Joint.Sum M a b c → f c = xor (f a) (f b)
def Translate := ∀ a, f a = false → ∃ w, f w = false ∧ ∀ t, M.D w t = xor (M.D a t) (f t)
def Triple (a b c : X) := fun t => xor (xor (M.D a t) (M.D b t)) (M.D c t)

variable {M N f} {a b c : X}
theorem tripleLinear (x y z : X) : Linear M (Triple M x y z) := by
  intro a b c e
  unfold Triple
  rw [M.sym x c,M.sym y c,M.sym z c,e,e,e,M.sym a x,M.sym b x,M.sym a y,
      M.sym b y,M.sym a z,M.sym b z]
  exact (show ∀ a b c d p q : Bool,
     xor (xor (xor a b) (xor c d)) (xor p q) =
     xor (xor (xor a c) p) (xor (xor b d) q) by decide) _ _ _ _ _ _

theorem orient (s : Cut M N f) (e : Joint.Sum N a b c) :
    Cut M N (Triple M a b c) := by
  have aux (u : X) : Triple M a b c u = xor (xor (xor (f a) (f b)) (f c)) (f u) := by
    have k := e u
    rw [s,s,s] at k
    exact (show ∀ a b c i j l u : Bool, xor (xor c l) u =
      xor (xor (xor a i) u) (xor (xor b j) u) →
      xor (xor a b) c = xor (xor (xor i j) l) u by decide) _ _ _ _ _ _ _ k
  intro x y
  rw [s,aux,aux]
  exact (show ∀ r i j k : Bool, xor (xor r i) j = xor (xor r (xor k i)) (xor k j)
    by decide) _ _ _ _

theorem dual (s : Cut M N f) (l : Linear M f) (e : Joint.Sum M a b c) : Linear N f := by
  have k : f = Triple N a b c := by
    funext t
    unfold Triple
    rw [s,s,s,e,l a b c e]
    exact (show ∀ a b i j u : Bool, u =
      xor (xor (xor (xor a i) u) (xor (xor b j) u))
       (xor (xor (xor a b) (xor i j)) u) by decide) _ _ _ _ _
  rw [k]
  exact tripleLinear _ _ _

theorem transport (s : Cut M N f) (h : f c = xor (f a) (f b)) :
    Joint.Sum N a b c ↔ ∀ t, M.D c t = xor (xor (M.D a t) (M.D b t)) (f t) := by
  unfold Joint.Sum
  apply forall_congr'
  intro t
  rw [s,s,s,h]
  exact (show ∀ a b c i j u : Bool, (xor (xor c (xor i j)) u =
    xor (xor (xor a i) u) (xor (xor b j) u)) ↔ c = xor (xor a b) u by decide) _ _ _ _ _ _

theorem forced (s : Cut M N f) (d : Full M) (q : Full N)
    (l : Linear M f) (k : Linear N f) : Translate M f := by
  intro x hx
  by_cases pos : ∃ y, f y = true
  · obtain ⟨y,hy⟩ := pos
    cases e : M.D x y with
    | false =>
      have edge : N.D x y = true := by rw [s,e,hx,hy]; rfl
      obtain ⟨z,ez⟩ := q x y edge
      have r := k x y z ez
      have p := (transport s r).mp ez
      have yz : M.D y z = true := by rw [M.sym,p,e,M.alt,hy]; rfl
      obtain ⟨w,ew⟩ := d y z yz
      refine ⟨w,by rw [l y z w ew,r,hx,hy]; rfl,?_⟩
      intro t
      rw [ew,p]
      exact (show ∀ a b i : Bool, xor b (xor (xor a b) i) = xor a i by decide) _ _ _
    | true =>
      obtain ⟨z,ez⟩ := d x y e
      have r := l x y z ez
      have yz : N.D y z = true := by
        rw [s,M.sym y z,ez,e,M.alt,r,hx,hy]; rfl
      obtain ⟨w,ew⟩ := q y z yz
      have p := k y z w ew
      refine ⟨w,by rw [p,r,hx,hy]; rfl,?_⟩
      intro t
      rw [(transport s p).mp ew,ez]
      exact (show ∀ a b i : Bool, xor (xor b (xor a b)) i = xor a i by decide) _ _ _
  · refine ⟨x,hx,?_⟩
    intro t
    cases h : f t with
    | false => simp
    | true => exact False.elim (pos ⟨t,h⟩)

theorem sufficient (s : Cut M N f) (d : Full M) (l : Linear M f) (p : Translate M f) :
    Full N := by
  have step (x y : X) (h : N.D x y = true) (hx : f x = false) (hy : f y = true) :
      ∃ z, Joint.Sum N x y z := by
    obtain ⟨w,o,u⟩ := p x hx
    have k : M.D w y = true := by rw [u]; rw [s,hx] at h; simpa using h
    obtain ⟨z,e⟩ := d w y k
    refine ⟨z,(transport s (by rw [l w y z e,o,hx])).mpr ?_⟩
    intro t
    rw [e,u]
    exact (show ∀ a b i : Bool, xor (xor a i) b = xor (xor a b) i by decide) _ _ _
  intro x y h
  by_cases eq : f x = f y
  · have xy : M.D x y = true := by rw [s,eq] at h; simpa using h
    obtain ⟨u,e⟩ := d x y xy
    obtain ⟨z,o,b⟩ := p u (by rw [l x y u e,eq]; simp)
    refine ⟨z,(transport s (by rw [o,eq]; simp)).mpr ?_⟩
    intro t
    rw [b,e]
  · cases a : f x <;> cases b : f y
    · exact False.elim (eq (a.trans b.symm))
    · exact step x y h a b
    · obtain ⟨z,e⟩ := step y x ((N.sym y x).trans h) b a
      exact ⟨z,fun t => (e t).trans (Bool.xor_comm _ _)⟩
    · exact False.elim (eq (a.trans b.symm))

theorem criterion (s : Cut M N f) (d : Full M)
    (m : ∃ x y, M.D x y = true) (n : ∃ x y, N.D x y = true) :
    Full N ↔ ∃ g, Cut M N g ∧ Linear M g ∧ Translate M g := by
  constructor
  · intro q
    obtain ⟨x,y,h⟩ := n
    obtain ⟨z,e⟩ := q x y h
    obtain ⟨a,b,k⟩ := m
    obtain ⟨c,u⟩ := d a b k
    have r := orient s e
    have l := tripleLinear (M := M) x y z
    exact ⟨_,r,l,forced r d q l (dual r l u)⟩
  · rintro ⟨g,h,l,p⟩
    exact sufficient h d l p
end Switch
#print axioms Switch.tripleLinear
#print axioms Switch.orient
#print axioms Switch.dual
#print axioms Switch.transport
#print axioms Switch.forced
#print axioms Switch.sufficient
#print axioms Switch.criterion
