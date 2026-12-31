import Std

/- A finite, abstract vector-space proof.  Only the used group/metric identities
   are fields.  No unit, chosen orthogonal coordinate system or list of atoms. -/
namespace Reuse
set_option autoImplicit false
set_option maxHeartbeats 1600000
variable {V : Type} [Zero V] [Add V]

structure Bank (V : Type) [Zero V] [Add V] where
  points : List V
  all : ∀ x, x ∈ points
  eq : ∀ x y : V, x+y=0 → x=y
  double : ∀ x : V, x+x=0
  g : V → V → Bool
  sym : ∀ x y, g x y = g y x
  lin : ∀ x y z, g (x+y) z = (g x z ^^ g y z)
  sep : ∀ x y, (∀ z, g x z = g y z) → x=y
  mul : V → V → V
  represents : V → V → V → Bool
  rep : ∀ x y z, g (mul x y) z = represents x y z
  flip : ∀ x y z, represents x y z = represents y x z
  cyc : ∀ x y z, represents x y z = represents y z x
  bil : ∀ x y z w, represents (x+y) z w = (represents x z w ^^ represents y z w)
  cal : ∀ x z, represents x x z = g x z

namespace Bank
variable (A : Bank V)
local infixl:70 " ⋆ " => A.mul

theorem comm (x y : V) : x ⋆ y = y ⋆ x :=
  A.sep _ _ fun z => by rw [A.rep,A.rep,A.flip]
theorem inv (x y z : V) : A.g (x ⋆ y) z = A.g x (y ⋆ z) := by
  rw [A.rep,A.sym x,A.rep,A.cyc]
theorem idem (x : V) : x ⋆ x = x :=
  A.sep _ _ fun z => by rw [A.rep,A.cal]
theorem linL (x y z : V) : (x+y) ⋆ z = x ⋆ z + y ⋆ z :=
  A.sep _ _ fun w => by rw [A.rep,A.lin,A.rep,A.rep,A.bil]
theorem linR (x y z : V) : x ⋆ (y+z) = x ⋆ y + x ⋆ z := by
  rw [A.comm x,A.linL,A.comm y,A.comm z]
theorem zeroG (x : V) : A.g 0 x = false := by
  have h := A.lin 0 0 x
  rw [A.double] at h
  simpa using h
theorem zeroL (x : V) : 0 ⋆ x = 0 := by
  have h := A.linL 0 0 x
  rwa [A.double,A.double] at h
theorem zeroR (x : V) : x ⋆ 0 = 0 := by rw [A.comm,A.zeroL]

def Test (x : V) := ∀ y, x ⋆ (x ⋆ y) = x ⋆ y
def Assoc := ∀ x y z : V, (x ⋆ y) ⋆ z = x ⋆ (y ⋆ z)
def Swap (x y : V) := ∀ z, x ⋆ (y ⋆ z) = y ⋆ (x ⋆ z)
def Panel (E : V → Prop) :=
  (∀ x, E x → A.Test x) ∧ (∀ x y, E x → E y → x ≠ y → A.Test (x+y))
def Spans (E : V → Prop) := ∀ P : V → Prop, P 0 →
    (∀ x, E x → P x) → (∀ x y, P x → P y → P (x+y)) → ∀ x, P x

theorem polarize (x y : V) (a : A.Test x) (b : A.Test y)
    (h : A.Test (x+y)) : A.Swap x y := by
  intro z
  have q := h z
  rw [A.linL,A.linL,A.linR,A.linR,a z,b z] at q
  apply A.sep
  intro t
  have e := congrArg (fun w => A.g w t) q
  rw [A.lin,A.lin,A.lin,A.lin] at e
  revert e
  generalize A.g (x ⋆ z) t = a0
  generalize A.g (y ⋆ z) t = a1
  generalize A.g (x ⋆ (y ⋆ z)) t = a2
  generalize A.g (y ⋆ (x ⋆ z)) t = a3
  cases a0 <;> cases a1 <;> cases a2 <;> cases a3 <;> decide

theorem extend (E : V → Prop) (sp : Spans E) (x : V)
    (h : ∀ y, E y → A.Swap y x) : ∀ y, A.Swap y x := by
  apply sp (fun y => A.Swap y x)
  · intro z
    rw [A.zeroL,A.zeroL,A.zeroR]
  · exact h
  · intro a b ha hb z
    rw [A.linL,A.linL,A.linR,ha z,hb z]

theorem toAssoc (E : V → Prop) (sp : Spans E) (p : A.Panel E) : A.Assoc := by
  have s : ∀ x y, A.Swap x y := by
    intro x y
    apply A.extend E sp y _ x
    intro a ha z
    apply Eq.symm
    apply A.extend E sp a _ y z
    intro b hb
    by_cases e : b = a
    · subst b; exact fun _ => rfl
    · exact A.polarize b a (p.1 b hb) (p.1 a ha) (p.2 b a hb ha e)
  intro x y z
  rw [A.comm _ z,s z x y,A.comm z y]

theorem tests (a : A.Assoc) (x : V) : A.Test x := by
  intro y
  rw [← a,A.idem]
theorem toPanel (h : ∀ x, A.Test x) (E : V → Prop) : A.Panel E :=
  ⟨fun x _ => h x,fun x y _ _ _ => h (x+y)⟩


def Atom (x : V) := x ≠ 0 ∧ ∀ y, y ⋆ x = y → y ≠ 0 → y=x
def Eigen (x : V) := x ≠ 0 ∧ ∀ y, y ⋆ x = 0 ∨ y ⋆ x = x

theorem eigen (a : A.Assoc) (x : V) : A.Atom x ↔ A.Eigen x := by
  constructor
  · rintro ⟨nz,minim⟩
    refine ⟨nz,?_⟩
    intro y
    by_cases h : y ⋆ x = 0
    · exact Or.inl h
    · exact Or.inr (minim _ (by rw [a,A.idem]) h)
  · rintro ⟨nz,p⟩
    refine ⟨nz,?_⟩
    intro y sub ne
    have t := p y
    rw [sub] at t
    exact t.resolve_left ne

theorem refineList (a : A.Assoc) (l : List V) (x : V) (nz : x ≠ 0) :
    ∃ b, b ≠ 0 ∧ b ⋆ x = b ∧ ∀ y ∈ l, y ⋆ b = 0 ∨ y ⋆ b = b := by
  induction l generalizing x with
  | nil => exact ⟨x,nz,A.idem x,by simp⟩
  | cons y t ih =>
    by_cases z : y ⋆ x = 0
    · obtain ⟨b,ne,sub,h⟩ := ih x nz
      refine ⟨b,ne,sub,?_⟩
      intro w mem
      rcases List.mem_cons.mp mem with eq|m
      · subst w
        left
        calc
          y ⋆ b = y ⋆ (x ⋆ b) := by rw [A.comm x b,sub]
          _ = 0 := by rw [← a,z,A.zeroL]
      · exact h w m
    · obtain ⟨b,ne,sub,h⟩ := ih _ z
      have fixL : ∀ r s, b ⋆ (r ⋆ s) = b → b ⋆ s = b := by
        intro r s u
        calc
          b ⋆ s = (b ⋆ (r ⋆ s)) ⋆ s := by rw [u]
          _ = b := by rw [a,a,A.idem,u]
      refine ⟨b,ne,fixL _ _ sub,?_⟩
      intro w mem
      rcases List.mem_cons.mp mem with eq|m
      · subst w
        right
        rw [A.comm]
        exact fixL x y (by rw [A.comm x y,sub])
      · exact h w m

theorem norm (a : A.Assoc) (b : V) (hb : A.Atom b) : A.g b b = true := by
  apply Classical.byContradiction
  intro ne
  apply hb.1
  apply A.sep
  intro y
  rw [A.zeroG]
  have h := A.inv b b y
  rw [A.idem,A.comm b y] at h
  rw [h]
  rcases ((A.eigen a b).mp hb).2 y with z|z
  · rw [z,A.sym,A.zeroG]
  · rw [z]; exact Bool.eq_false_iff.mpr ne

theorem hit (a : A.Assoc) {b : V} (hb : A.Atom b) (x : V) :
    x ⋆ b = if A.g x b then b else 0 := by
  have h := A.inv x b b
  rw [A.idem] at h
  rcases ((A.eigen a b).mp hb).2 x with z|z
  · rw [z,A.zeroG] at h
    rw [z,← h]; rfl
  · rw [z,A.norm a b hb] at h
    rw [z,← h]; rfl

theorem orth (a : A.Assoc) {b c : V} (hb : A.Atom b) (hc : A.Atom c)
    (h : b ≠ c) : A.g b c = false := by
  apply Classical.byContradiction
  intro e
  have t : A.g b c = true := by revert e; cases A.g b c <;> decide
  have s := A.hit a hb c
  rw [A.sym c b,t,A.comm c b,A.hit a hc b,t] at s
  exact h (by simpa using s.symm)

theorem inject (a : A.Assoc) (x y : V)
    (h : ∀ b, A.Atom b → A.g x b = A.g y b) : x=y := by
  apply A.eq
  apply Classical.byContradiction
  intro nz
  obtain ⟨b,ne,sub,t⟩ := A.refineList a A.points _ nz
  have hb := (A.eigen a b).mpr ⟨ne,fun u => t u (A.all u)⟩
  rw [A.comm,A.hit a hb,A.lin,h b hb,Bool.xor_self] at sub
  exact ne sub.symm

theorem surject (a : A.Assoc) (w : V → Bool) (l : List V) :
    ∃ x, ∀ b ∈ l, A.Atom b → A.g x b = w b := by
  induction l with
  | nil => exact ⟨0,by simp⟩
  | cons b l ih =>
    obtain ⟨x,h⟩ := ih
    by_cases e : A.Atom b ∧ A.g x b ≠ w b
    · refine ⟨x+b,?_⟩
      intro c m hc
      rw [A.lin]
      by_cases k : b=c
      · subst c
        rw [A.norm a b hc]
        have ne := e.2
        revert ne
        cases A.g x b <;> cases w b <;> decide
      · rw [A.orth a e.1 hc k,h c ((List.mem_cons.mp m).resolve_left (Ne.symm k)) hc]
        simp
    · refine ⟨x,?_⟩
      intro c m hc
      rcases List.mem_cons.mp m with eq|mem
      · subst c
        exact Classical.byContradiction (fun ne => e ⟨hc,ne⟩)
      · exact h c mem hc

/-- An unordered orthonormal frame, specified by a bijective coordinate map
    with coordinatewise multiplication. -/
structure Frame (F : V → Prop) : Prop where
  unitNorm : ∀ b, F b → A.g b b = true
  orthogonal : ∀ b c, F b → F c → b ≠ c → A.g b c = false
  inj : ∀ x y, (∀ b, F b → A.g x b = A.g y b) → x=y
  onto : ∀ w : V → Bool, ∃ x, ∀ b, F b → A.g x b = w b
  product : ∀ x y b, F b → A.g (x ⋆ y) b = (A.g x b && A.g y b)

theorem construct (a : A.Assoc) : A.Frame A.Atom where
  unitNorm := A.norm a
  orthogonal := fun _ _ b c => A.orth a b c
  inj := A.inject a
  onto w := by
    obtain ⟨x,h⟩ := A.surject a w A.points
    exact ⟨x,fun b => h b (A.all b)⟩
  product x y b hb := by
    rw [A.inv,A.hit a hb]
    cases A.g y b <;> simp [A.sym x 0,A.zeroG]

theorem assocOfFrame {F : V → Prop} (f : A.Frame F) : A.Assoc := by
  intro x y z
  apply f.inj
  intro b hb
  rw [f.product _ _ b hb,f.product _ _ b hb,f.product _ _ b hb,f.product _ _ b hb,
      Bool.and_assoc]

theorem unique {F : V → Prop} (f : A.Frame F) : F = A.Atom := by
  have a := A.assocOfFrame f
  have nz : ∀ b, F b → b ≠ 0 := by
    intro b hb eq
    have h := f.unitNorm b hb
    rw [eq,A.zeroG] at h
    contradiction
  have sub : ∀ b, F b → A.Atom b := by
    intro b hb
    apply (A.eigen a b).mpr
    refine ⟨nz b hb,?_⟩
    intro y
    cases e : A.g y b
    · left; apply f.inj
      intro c hc
      rw [f.product y b c hc,A.zeroG]
      by_cases k : b=c
      · subst c; simp [e]
      · simp [f.orthogonal _ _ hb hc k]
    · right; apply f.inj
      intro c hc
      rw [f.product y b c hc]
      by_cases k : b=c
      · subst c; simp [e]
      · simp [f.orthogonal _ _ hb hc k]
  funext b
  apply propext
  refine ⟨sub b,?_⟩
  intro hb
  apply Classical.byContradiction
  intro no
  apply hb.1
  apply f.inj
  intro c hc
  rw [A.zeroG]
  exact A.orth a hb (sub c hc) (fun eq => no (eq.symm ▸ hc))

theorem rigidity (E : V → Prop) (sp : Spans E) :
    ((∃ F, A.Frame F) ↔ A.Assoc) ∧ (A.Assoc ↔ ∀ x, A.Test x) ∧
    ((∀ x, A.Test x) ↔ A.Panel E) := by
  exact ⟨⟨fun ⟨_,f⟩ => A.assocOfFrame f,fun a => ⟨_,A.construct a⟩⟩,
    ⟨A.tests,fun h => A.toAssoc E sp (A.toPanel h E)⟩,
    ⟨fun h => A.toPanel h E,fun p => A.tests (A.toAssoc E sp p)⟩⟩

#print axioms rigidity
#print axioms unique
end Bank
end Reuse
