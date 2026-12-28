import Std

/-!
The two readings over a gap are given arbitrary bit names. For a simple path
i,j,k the product of the two zero-named readings has bit c(i,j,k).
Opposite orders differ. No cyclic return or group realization is assumed.
-/
namespace Paths
set_option autoImplicit false
abbrev Site := Fin 6
abbrev Rule := Site → Site → Site → Bool
abbrev Names := Site → Site → Bool
abbrev Tri (i j k : Site) := i ≠ j ∧ i ≠ k ∧ j ≠ k
abbrev Four (i j k l : Site) := Tri i j k ∧ i ≠ l ∧ j ≠ l ∧ k ≠ l
def Order (c : Rule) := ∀ i j k, Tri i j k → (c i j k ^^ c k j i) = true
def PathsAgree (c : Rule) := ∀ i j k l, Four i j k l →
  (c i j k ^^ c i k l) = (c j k l ^^ c i j l)

def pick (j k : Site) : Site :=
  if j ≠ 0 ∧ k ≠ 0 then 0 else if j ≠ 1 ∧ k ≠ 1 then 1 else 2

theorem fresh : ∀ j k, j ≠ k → Tri (pick j k) j k := by decide +kernel
def square (c : Rule) (j k : Site) : Bool := c (pick j k) j k ^^ c (pick j k) k j
def coboundary (w : Names) (i j k : Site) := w i j ^^ w j k ^^ w i k
def Directed (c : Rule) (w : Names) := ∀ i j k, Tri i j k → c i j k = coboundary w i j k

variable {c : Rule} {w : Names}

theorem independent (p : PathsAgree c) (i j k : Site) (h : Tri i j k) :
    (c i j k ^^ c i k j) = square c j k := by
  unfold square
  let l := pick j k
  by_cases e : l = i
  · unfold l at e; rw [e]
  obtain ⟨ij,ik,jk⟩ := h
  have hl : Tri l j k := fresh j k jk
  have a := p l i j k ⟨⟨e,hl.1,ij⟩,hl.2.1,ik,jk⟩
  have b := p l i k j ⟨⟨e,hl.2.1,ik⟩,hl.1,ij,jk.symm⟩
  exact (show ∀ a b d e f g : Bool, (a ^^ b) = (d ^^ e) → (e ^^ f) = (g ^^ a) →
    (d ^^ g) = (b ^^ f) by decide) _ _ _ _ _ _ a b

def base (c : Rule) (r i j : Site) :=
  if i = r then square c j r else if j = r then false else c i j r

theorem directed (o : Order c) (p : PathsAgree c) (r : Site) : Directed c (base c r) := by
  intro i j k h
  obtain ⟨ij,ik,jk⟩ := h
  unfold coboundary base
  by_cases ir : i = r
  · subst i
    simp only [Ne.symm ij,Ne.symm ik,↓reduceIte]
    have a := independent p k j r ⟨jk.symm,ik.symm,ij.symm⟩
    have b := independent p j k r ⟨jk,ij.symm,ik.symm⟩
    have d := o r j k ⟨ij,ik,jk⟩
    have e := o k r j ⟨ik.symm,jk.symm,ij⟩
    exact (show ∀ a b d e f g l : Bool,
      (a ^^ b) = d → (e ^^ f) = g → (l ^^ a) = true → (b ^^ f) = true →
      l = (d ^^ e ^^ g) by decide) _ _ _ _ _ _ _ a b d e
  by_cases jr : j = r
  · subst j
    simp only [ir,Ne.symm jk,↓reduceIte,Bool.false_xor]
    have eq := independent p i k r ⟨ik,ij,jk.symm⟩
    exact (show ∀ a b d : Bool, (a ^^ b) = d → b = (d ^^ a) by decide) _ _ _ eq
  by_cases kr : k = r
  · subst k; simp [ir,jr]
  simp only [ir,jr,kr,↓reduceIte]
  have eq := p i j k r ⟨⟨ij,ik,jk⟩,ir,jr,kr⟩
  exact (show ∀ a b d e : Bool, (a ^^ b) = (d ^^ e) → a = (e ^^ d ^^ b)
    by decide) _ _ _ _ eq

theorem agrees (d : Directed c w) : PathsAgree c := by
  intro i j k l h
  obtain ⟨⟨ij,ik,jk⟩,il,jl,kl⟩ := h
  rw [d _ _ _ ⟨ij,ik,jk⟩,d _ _ _ ⟨ik,il,kl⟩,d _ _ _ ⟨jk,jl,kl⟩,d _ _ _ ⟨ij,il,jl⟩]
  exact (show ∀ a b d e f g : Bool,
    ((a ^^ b ^^ d) ^^ (d ^^ e ^^ f)) = ((b ^^ e ^^ g) ^^ (a ^^ g ^^ f))
    by decide) _ _ _ _ _ _

theorem iff_directed (o : Order c) : PathsAgree c ↔ ∃ w, Directed c w :=
  ⟨fun p => ⟨_,directed o p 0⟩,fun ⟨_,d⟩ => agrees d⟩

theorem square_names (d : Directed c w) (j k : Site) (ne : j ≠ k) :
    square c j k = (w j k ^^ w k j) := by
  let i := pick j k
  have h : Tri i j k := fresh _ _ ne
  rw [← independent (agrees d) _ _ _ h,d _ _ _ h,d _ _ _ ⟨h.2.1,h.1,ne.symm⟩]
  exact (show ∀ a b d e : Bool, ((a ^^ b ^^ d) ^^ (d ^^ e ^^ a)) = (b ^^ e)
    by decide) _ _ _ _

theorem triangle_sum (o : Order c) (p : PathsAgree c) (i j k : Site) (h : Tri i j k) :
    (square c i j ^^ square c j k ^^ square c i k) = true := by
  have d := directed o p 0
  rw [square_names d i j h.1,square_names d j k h.2.2,square_names d i k h.2.1]
  have he := o i j k h
  rw [d _ _ _ h,d _ _ _ ⟨h.2.2.symm,h.2.1.symm,h.1.symm⟩] at he
  exact (show ∀ a b d e f g : Bool, ((a ^^ b ^^ d) ^^ (e ^^ f ^^ g)) = true →
    ((a ^^ f) ^^ (b ^^ e) ^^ (d ^^ g)) = true by decide) _ _ _ _ _ _ he

def colour (c : Rule) (r i : Site) := if i = r then false else !(square c r i)
theorem partition (o : Order c) (p : PathsAgree c) (r i j : Site) (ne : i ≠ j) :
    square c i j = (colour c r i == colour c r j) := by
  unfold colour
  by_cases ir : i = r
  · subst i; simp [Ne.symm ne]
  by_cases jr : j = r
  · subst j
    have d := directed o p 0
    simp [ir,square_names d i r ir,square_names d r i (Ne.symm ir),Bool.xor_comm (base c 0 i r)]
  have e := triangle_sum o p r i j ⟨(Ne.symm ir),(Ne.symm jr),ne⟩
  simp only [ir,jr,↓reduceIte]
  exact (show ∀ a b d : Bool, (a ^^ b ^^ d) = true → b = ((!a) == (!d))
    by decide) _ _ _ e

#print axioms fresh
#print axioms independent
#print axioms directed
#print axioms agrees
#print axioms iff_directed
#print axioms square_names
#print axioms triangle_sum
#print axioms partition
end Paths
