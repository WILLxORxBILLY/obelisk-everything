import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fin.Tuple.Basic

/- Free XOR and k distinct products. Intermediate products can feed any later operand. -/
set_option autoImplicit false
namespace Linearize21
variable {X V : Type}

abbrev Signal (X : Type) := X → Bool
abbrev Bank (X : Type) := Signal X → Prop
inductive Free (S : Bank X) : Signal X → Prop
  | read {f} : S f → Free S f
  | constant (b : Bool) : Free S (fun _ => b)
  | other {f g} : Free S f → Free S g → Free S (fun x => f x ^^ g x)

inductive Program : Bank X → ℕ → Signal X → Prop
  | done {S f} : Free S f → Program S 0 f
  | pay {S a b k f} : Free S a → Free S b →
      Program (fun t => S t ∨ t = (fun x => a x && b x)) k f → Program S (k+1) f

structure Cases (X V : Type) where
  origin : X
  single : V → X
  edge : V → V → Prop
  pair : ∀ i j, edge i j → X

variable (C : Cases X V)

def Aff (f : Signal X) : Prop :=
  ∀ i j e, f (C.pair i j e) = (f C.origin ^^ f (C.single i) ^^ f (C.single j))

def Reps (S : Bank X) (H : X → Prop) : Prop :=
  ∀ ⦃f⦄, S f → ∃ g, Aff C g ∧ ∀ x, H x → f x = g x

theorem affine_xor {f g : Signal X} (hf : Aff C f) (hg : Aff C g) :
    Aff C (fun x => f x ^^ g x) := by
  intro i j e
  have rearrange : ∀ a b c d e h : Bool,
      ((a ^^ b ^^ c) ^^ (d ^^ e ^^ h)) = ((a ^^ d) ^^ (b ^^ e) ^^ (c ^^ h)) := by decide
  exact (congrArg₂ Bool.xor (hf i j e) (hg i j e)).trans (rearrange _ _ _ _ _ _)

theorem affine_const (b : Bool) : Aff C (fun _ => b) := by
  intro i j e
  cases b <;> rfl

theorem free_represent {S : Bank X} {H : X → Prop} (h : Reps C S H)
    {f} (hf : Free S f) : ∃ g, Aff C g ∧ ∀ x, H x → f x = g x := by
  induction hf with
  | read p => exact h p
  | constant b => exact ⟨_,affine_const C b,fun _ _ => rfl⟩
  | other _ _ ih jh =>
    obtain ⟨g,p,r⟩ := ih
    obtain ⟨g',q,s⟩ := jh
    exact ⟨_,affine_xor C p q,fun x hx => congrArg₂ Bool.xor (r x hx) (s x hx)⟩

/-- Each new constraint uses a representative valid on the current slice.
    The representative is globally affine on the source cases. -/
theorem slices {S : Bank X} {H : X → Prop} (h : Reps C S H)
    {k f} (run : Program S k f) :
    ∃ (trace : Fin k → Signal X) (L : Signal X), (∀ i, Aff C (trace i)) ∧ Aff C L ∧
      ∀ x, H x → (∀ i, trace i x = trace i C.origin) → f x = L x := by
  induction run generalizing H with
  | done hf =>
    obtain ⟨g,p,r⟩ := free_represent C h hf
    exact ⟨Fin.elim0,g,fun i => Fin.elim0 i,p,fun x hx _ => r x hx⟩
  | @pay S a b k f ha hb _ ih =>
    obtain ⟨A,p,r⟩ := free_represent C h ha
    obtain ⟨B,q,s⟩ := free_represent C h hb
    let H' := fun x => H x ∧ A x = A C.origin
    have h' : Reps C (fun t => S t ∨ t = (fun x => a x && b x)) H' := by
      rintro t (ht|rfl)
      · obtain ⟨u,hu,eq⟩ := h ht
        exact ⟨u,hu,fun x hx => eq x hx.1⟩
      · have aff : Aff C (fun x => A C.origin && B x) := by
          cases e : A C.origin
          · exact affine_const C false
          · exact q
        refine ⟨_,aff,fun x hx => ?_⟩
        exact congrArg₂ Bool.and ((r x hx.1).trans hx.2) (s x hx.1)
    obtain ⟨z,L,az,al,eq⟩ := ih h'
    refine ⟨Fin.cons A z,L,?_,al,?_⟩
    · intro i
      cases i using Fin.cases with
      | zero => exact p
      | succ j => simpa using az j
    · intro x hx hz
      refine eq x ⟨hx,hz 0⟩ (fun i => ?_)
      simpa using hz i.succ

abbrev Label (k : ℕ) := (Fin k → Bool) × Bool
def forbidden (k : ℕ) : Label k := (fun _ => false,true)
abbrev Allowed (k : ℕ) := {c : Label k // ¬ (c = forbidden k)}

theorem count (k : ℕ) : Fintype.card (Allowed k) = 2^(k+1)-1 := by
  rw [Fintype.card_subtype_compl (fun x => x = forbidden k)]
  simp [Label,pow_succ]

theorem coloring {k : ℕ} {f : Signal X} {S : Bank X}
    (inputs : ∀ ⦃q⦄, S q → Aff C q) (run : Program S k f)
    (atZero : f C.origin = false) (atOne : ∀ i, f (C.single i) = false)
    (mark : ∀ ⦃i j⦄ (e : C.edge i j), f (C.pair i j e) = true) :
    ∃ color : V → Allowed k, ∀ ⦃i j⦄, C.edge i j → color i ≠ color j := by
  have h : Reps C S (fun _ => True) := fun q p => ⟨q,inputs p,fun _ _ => rfl⟩
  obtain ⟨z,L,az,al,r⟩ := slices C h run
  have eq (x) := r x trivial
  have l0 : L C.origin = false := (eq _ (fun _ => rfl)).symm.trans atZero
  let code : V → Label k :=
    fun i => (fun u => z u (C.single i) ^^ z u C.origin, L (C.single i))
  have valid (i : V) : ¬ (code i = forbidden k) := by
    intro bad
    have zero (u : Fin k) : z u (C.single i) = z u C.origin := by
      have e := congrFun (congrArg Prod.fst bad) u
      simpa [code,forbidden] using e
    have e : L (C.single i) = true := congrArg Prod.snd bad
    exact Bool.false_ne_true ((atOne i).symm.trans ((eq _ zero).trans e))
  refine ⟨fun i => ⟨code i,valid i⟩,?_⟩
  intro i j hij same
  have hc : code i = code j := congrArg Subtype.val same
  have hh : L (C.single i) = L (C.single j) := congrArg Prod.snd hc
  have zero (u : Fin k) : z u (C.pair i j hij) = z u C.origin := by
    have e := congrFun (congrArg Prod.fst hc) u
    have t : z u (C.single i) = z u (C.single j) := by
      cases a : z u C.origin <;> simpa [code,a] using e
    rw [az u i j hij,t]
    cases z u C.origin <;> cases z u (C.single j) <;> rfl
  have vanish := eq _ zero
  rw [al i j hij,hh,l0,mark hij] at vanish
  cases z' : L (C.single j) <;> simp [z'] at vanish

theorem complete_graph [Fintype V] {k : ℕ} {f : Signal X} {S : Bank X}
    (inputs : ∀ ⦃q⦄, S q → Aff C q) (run : Program S k f)
    (atZero : f C.origin = false) (atOne : ∀ i, f (C.single i) = false)
    (mark : ∀ ⦃i j⦄ (e : C.edge i j), f (C.pair i j e) = true)
    (clique : ∀ ⦃i j⦄, i ≠ j → C.edge i j) :
    Fintype.card V ≤ 2^(k+1)-1 := by
  obtain ⟨color,prop⟩ := coloring C inputs run atZero atOne mark
  have inj : Function.Injective color := fun _ _ e => by
    by_contra h
    exact prop (clique h) e
  exact (Fintype.card_le_of_injective color inj).trans_eq (count k)

#print axioms affine_xor
#print axioms affine_const
#print axioms free_represent
#print axioms slices
#print axioms count
#print axioms coloring
#print axioms complete_graph
end Linearize21
