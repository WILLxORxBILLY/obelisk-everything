import Obelisk
import OrbitRigidity
open QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit.Polar
variable {V I : Type} {A : Space V} {p : I → V}

/-- An external realization may have arbitrary coordinates. The points span. -/
def Generates (A : Space V) (p : I → V) :=
  ∀ P : V → Prop, P A.z → (∀ i, P (p i)) → (∀ x y, P x → P y → P (A.add x y)) → ∀ x, P x

def gram (A : Space V) (p : I → V) : Table I where
  D i j := decide (A.b (p i) (p j) = -1)
  sym i j := by rw [A.sym]
  diag i := by simp [A.alt]

theorem polarEntry (A : Space V) (p : I → V) (i j : I) :
    sign ((gram A p).D i j) = A.b (p i) (p j) := by
  rcases A.unit (p i) (p j) with h|h <;> simp [gram,h,sign]

theorem separate (g : Generates A p) (x y : V)
    (e : ∀ i, A.b (p i) x = A.b (p i) y) : x = y := by
  have t : ∀ v, A.b x v = A.b y v := g (fun v => A.b x v = A.b y v)
    (by rw [A.bz,A.bz]) (fun i => by rw [A.sym, e i, A.sym])
    (fun u v a b => by rw [A.mul,A.mul,a,b])
  by_contra h
  have d : A.add x y ≠ A.z := by
    intro k
    have w := A.cancel x y
    rw [k,A.zero] at w
    exact h w
  obtain ⟨u,b⟩ := A.nondeg _ d
  rw [A.sym,A.mul,A.sym u x,A.sym u y,t u] at b
  rcases A.unit y u with l|l <;> rw [l] at b <;> contradiction

def tableSum (T : Table I) (i j k : I) : Prop := T.D k = plus (T.D i) (T.D j)

theorem readSum (g : Generates A p) (i j k : I) :
    tableSum (gram A p) i j k ↔ A.add (p i) (p j) = p k := by
  have row (t : I) : (gram A p).D k t = ((gram A p).D i t != (gram A p).D j t) ↔
      A.b (p t) (A.add (p i) (p j)) = A.b (p t) (p k) := by
    rw [A.mul,A.sym (p t) (p i),A.sym (p t) (p j),A.sym (p t) (p k),
        ←polarEntry,←polarEntry,←polarEntry,←signPlus]
    cases (gram A p).D i t <;> cases (gram A p).D j t <;> cases (gram A p).D k t <;> decide
  constructor
  · exact fun h => separate g _ _ (fun t => (row t).mp (congrFun h t))
  exact fun h => funext (fun t => (row t).mpr (by rw [h]))

theorem readPositive (g : Generates A p) (i j k : I) :
    ((gram A p).D i j = true ∧ tableSum (gram A p) i j k) ↔
      A.b (p i) (p j) = -1 ∧ A.add (p i) (p j) = p k := by
  rw [readSum g]
  simp [gram]

theorem profileIso (g : Generates A p) :
    ∃ F : V ≃ (gram A p).V, (∀ i, F (p i) = (gram A p).row i) ∧
      F A.z = (gram A p).origin ∧
      (∀ x y, F (A.add x y) = (gram A p).add (F x) (F y)) ∧
      ∀ x y, A.b x y = (gram A p).space.b (F x) (F y) := by
  let T := gram A p
  have l : ∀ x, ∃ v : T.V, ∀ i, sign (v.val i) = A.b x (p i) := by
    apply g
    · exact ⟨T.origin,fun i => by rw [A.sym,A.bz]; rfl⟩
    · exact fun j => ⟨T.row j,polarEntry A p j⟩
    rintro x y ⟨v,a⟩ ⟨w,b⟩
    refine ⟨T.add v w,fun i => ?_⟩
    change sign (v.val i != w.val i) = _
    rw [signPlus,a,b,A.sym (A.add x y),A.mul,A.sym (p i) x,A.sym (p i) y]
  choose f h using l
  have eq (u v : T.V) (w : ∀ i, sign (u.val i) = sign (v.val i)) : u = v := by
    apply Subtype.ext
    funext i
    specialize w i
    cases a : u.val i <;> cases b : v.val i <;> simp [a,b,sign] at w ⊢
  have z : f A.z = T.origin := eq _ _ (fun i => by rw [h,A.sym,A.bz]; rfl)
  have r (i : I) : f (p i) = T.row i :=
    eq _ _ (fun j => (h _ _).trans (polarEntry A p i j).symm)
  have add (x y : V) : f (A.add x y) = T.add (f x) (f y) := by
    apply eq
    intro i
    change _ = sign ((f x).val i != (f y).val i)
    rw [signPlus,h,h,h,A.sym (A.add x y),A.mul,A.sym (p i) x,A.sym (p i) y]
  have inj : Function.Injective f := by
    intro x y k
    apply separate g
    intro i
    rw [A.sym (p i) x,A.sym (p i) y,←h,←h,k]
  have surj : Function.Surjective f := by
    apply T.inductionV (fun v => ∃ x, f x = v) ⟨_,z⟩ (fun i => ⟨_,r i⟩)
    rintro _ _ ⟨x,rfl⟩ ⟨y,rfl⟩
    exact ⟨_,add x y⟩
  refine ⟨Equiv.ofBijective f ⟨inj,surj⟩,r,z,add,?_⟩
  intro x
  change ∀ y, A.b x y = T.space.b (f x) (f y)
  apply g
  · rw [A.bz,z]; exact (T.space.bz _).symm
  · intro i
    rw [r]
    change _ = sign (T.B _ _)
    rw [T.Br,h]
  intro y u b c
  rw [A.mul,add,b,c]
  exact (T.space.mul _ _ _).symm

variable [Fintype I]
def chosen (A : Space V) (p : I → V) (x : V) :=
  if x = A.z ∨ ∃ i, p i = x then (1 : ℤ) else -1

theorem gramOrbit (g : Generates A p) :
    Same A (chosen A p) (gram A p).space (gram A p).H := by
  obtain ⟨F,r,z,s,b⟩ := profileIso g
  refine ⟨F,s,b,fun x => ?_⟩
  have eq : F x ∈ (gram A p).S ↔ x = A.z ∨ ∃ i, p i = x := by
    rw [Table.memS,←z]
    simp only [←r,F.injective.eq_iff]
  unfold chosen
  split
  · rename_i t
    exact ((gram A p).hs _).mpr (eq.mpr t) |>.symm
  rename_i t
  exact (((gram A p).hu _).resolve_left (fun v => t (eq.mp (((gram A p).hs _).mp v)))).symm

theorem rawZero {X : Type} (D : X → Type) [∀ x, Fintype (D x)]
    (B : ∀ x, Space (D x)) (u : ∀ x, I → D x) (g : ∀ x, Generates (B x) (u x)) :
    ∃ decode : {d // ∃ x, (gram (B x) (u x)).D = d} → Catalogue × (I → I → I → Prop),
      ∀ x, decode ⟨(gram (B x) (u x)).D,x,rfl⟩ =
        (orbit (B x) (chosen (B x) (u x)), fun i j k =>
          (B x).b (u x i) (u x j) = -1 ∧ (B x).add (u x i) (u x j) = u x k) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  have d : gram (B x) (u x) = gram (B y) (u y) := by
    generalize gram (B x) (u x) = a at *
    generalize gram (B y) (u y) = b at *
    cases a; cases b; cases e; rfl
  refine Prod.ext (orbit_eq.mpr ?_) ?_
  · have s := gramOrbit (g x)
    rw [d] at s
    exact s.trans (gramOrbit (g y)).symm
  funext i j k
  exact propext (by dsimp only; rw [←readPositive (g x),←readPositive (g y),d])

omit [Fintype I] in
theorem tableSpans (T : Table I) : Generates T.space T.row := T.inductionV
end Orbit.Polar
end
