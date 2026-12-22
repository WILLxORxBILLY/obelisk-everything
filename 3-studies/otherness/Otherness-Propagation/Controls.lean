import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.BilinearForm.Orthogonal

/-! Common invariant subspaces for a menu of binary transvections.
No finiteness, choice of schedule, or transitivity of the state action is assumed.
The reachability graph has the nonzero controls as vertices, not all the states. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Controls
open Submodule

abbrev F := ZMod 2
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (M : Set V)

/-- The native exchange. A zero control acts as the identity. -/
def turn (q x : V) := x + B x q • q
def active := {q | q ∈ M ∧ q ≠ 0}
def Stable (W : Submodule F V) := ∀ q ∈ M, ∀ x ∈ W, turn B q x ∈ W
def Irred := ∀ W : Submodule F V, W ≠ ⊤ → Stable B M W → W = ⊥

/-- Each step uses an actual positive comparison between controls. -/
inductive Path (p : V) : V → Prop
  | start : p ∈ active M → Path p p
  | next {x q : V} : Path p x → q ∈ active M → B x q = 1 → Path p q

/-- Pairwise connectivity, vacuous for an empty vertex set. -/
def Connected := ∀ p ∈ active M, ∀ q ∈ active M, Path B M p q

/-- A union of graph components in the symmetric case. -/
def Closed (S : Set V) := ∀ x ∈ S, ∀ q ∈ active M, B x q = 1 → q ∈ S

theorem binary : ∀ a : F, a = 0 ∨ a = 1 := by decide +kernel

theorem hit {W : Submodule F V} (h : Stable B M W) {x q : V}
    (hx : x ∈ W) (hq : q ∈ M) (e : B x q = 1) : q ∈ W := by
  have inside := h q hq x hx
  rw [turn, e, one_smul] at inside
  exact (W.add_mem_iff_right hx).mp inside

/-- Each active axis either belongs to the subspace or is invisible on it. -/
theorem stable_iff (W : Submodule F V) :
    Stable B M W ↔ ∀ q ∈ active M, q ∈ W ∨ W ≤ LinearMap.ker (B.flip q) := by
  constructor
  · intro h q hq
    by_cases mem : q ∈ W
    · exact Or.inl mem
    right
    intro x hx
    exact (binary (B x q)).resolve_right (fun e => mem (hit B M h hx hq.1 e))
  · intro h q hq x hx
    by_cases z : q = 0
    · simp [turn, z, hx]
    rcases h q ⟨hq,z⟩ with mem | orth
    · exact W.add_mem hx (W.smul_mem _ mem)
    · have eq : B x q = 0 := orth hx
      simpa only [turn, eq, zero_smul, add_zero] using hx

theorem outside {S : Set V} (h : Closed B M S) {q : V} (hq : q ∈ active M)
    (out : q ∉ S) : span F S ≤ LinearMap.ker (B.flip q) := by
  apply span_le.mpr
  intro x hx
  exact (binary (B x q)).resolve_right (fun e => out (h x hx q hq e))

theorem closed_span {S : Set V} (h : Closed B M S) :
    Stable B M (span F S) := by
  apply (stable_iff B M _).mpr
  intro q hq
  by_cases e : q ∈ S
  · exact Or.inl (subset_span e)
  · exact Or.inr (outside B M h hq e)

theorem propagate {W : Submodule F V} (h : Stable B M W) {p q : V}
    (hp : p ∈ W) (walk : Path B M p q) : q ∈ W := by
  induction walk with
  | start _ => exact hp
  | next _ hq e ih => exact hit B M h ih hq.1 e

theorem span_of_irred (alt : B.IsAlt) (nd : B.Nondegenerate) (h : Irred B M) :
    span F (active M) = ⊤ := by
  by_contra bad
  have empty := h _ bad (closed_span B M (S := active M) (fun _ _ q hq _ => hq))
  have idle (W : Submodule F V) : Stable B M W := by
    apply (stable_iff B M W).mpr
    intro q hq
    have mem : q ∈ span F (active M) := subset_span hq
    rw [empty, mem_bot] at mem
    exact (hq.2 mem).elim
  apply bad
  apply top_unique
  intro x _
  by_cases z : x = 0
  · subst x; exact zero_mem _
  have proper : span F ({x} : Set V) ≠ ⊤ := by
    intro top
    have le : span F ({x} : Set V) ≤ LinearMap.ker (B x) :=
      (span_singleton_le_iff_mem _ _).mpr (alt.self_eq_zero x)
    rw [top] at le
    exact z (nd.1 x (fun y => le (mem_top : y ∈ (⊤ : Submodule F V))))
  have line := h _ proper (idle _)
  have mem : x ∈ span F ({x} : Set V) := subset_span (Set.mem_singleton _)
  rw [line, mem_bot] at mem
  exact (z mem).elim

theorem connected_of_irred (nd : B.Nondegenerate) (h : Irred B M) :
    Connected B M := by
  intro p hp q hq
  let S := {x | Path B M p x}
  have cl : Closed B M S := fun _ hx _ hy e => Path.next hx hy e
  have top : span F S = ⊤ := by
    by_contra bad
    have mem : p ∈ span F S := subset_span (show p ∈ S from Path.start hp)
    rw [h _ bad (closed_span B M cl), mem_bot] at mem
    exact hp.2 mem
  by_contra no
  have le := outside B M cl hq no
  rw [top] at le
  exact hq.2 (nd.2 q (fun x => le (mem_top : x ∈ (⊤ : Submodule F V))))

theorem separate (nd : B.Nondegenerate) (gen : span F (active M) = ⊤)
    {x : V} (orth : ∀ q ∈ active M, B x q = 0) : x = 0 := by
  have le : span F (active M) ≤ LinearMap.ker (B x) := span_le.mpr (fun q hq => orth q hq)
  rw [gen] at le
  exact nd.1 x (fun q => le (mem_top : q ∈ (⊤ : Submodule F V)))

theorem sufficient (nd : B.Nondegenerate) (gen : span F (active M) = ⊤)
    (conn : Connected B M) : Irred B M := by
  intro W proper h
  apply (Submodule.eq_bot_iff W).mpr
  intro x hx
  apply separate B M nd gen
  intro p hp
  apply (binary (B x p)).resolve_right
  intro edge
  have mem := hit B M h hx hp.1 edge
  have le : span F (active M) ≤ W :=
    span_le.mpr (fun q hq => propagate B M h mem (conn p hp q hq))
  rw [gen] at le
  exact proper (top_unique le)

/-- Joint irreducibility is decided by generation and graph connectivity.
    At dimension zero both sides hold with the stated empty-graph convention. -/
theorem criterion (alt : B.IsAlt) (nd : B.Nondegenerate) :
    Irred B M ↔ span F (active M) = ⊤ ∧ Connected B M :=
  ⟨fun h => ⟨span_of_irred B M alt nd h, connected_of_irred B M nd h⟩,
   fun h => sufficient B M nd h.1 h.2⟩


/-- The controls selected by a putative invariant subspace. -/
def selected (W : Submodule F V) := {q | q ∈ active M ∧ q ∈ W}

theorem selected_closed {W : Submodule F V} (h : Stable B M W) :
    Closed B M (selected M W) :=
  fun _ hx _ hq edge => ⟨hq, hit B M h hx.2 hq.1 edge⟩

theorem complement_closed (alt : B.IsAlt) {S : Set V} (h : Closed B M S) :
    Closed B M (active M \ S) := by
  intro x hx q hq e
  refine ⟨hq, fun hqS => hx.2 (h q hqS x hx.1 ?_)⟩
  exact (binary (B q x)).resolve_left (fun z => zero_ne_one ((alt.isRefl q x z).symm.trans e))

/-- Under generation, a closed set of axes and its complement span an
    orthogonal direct decomposition, even for infinite-dimensional V. -/
theorem split (alt : B.IsAlt) (nd : B.Nondegenerate) (gen : span F (active M) = ⊤)
    {S : Set V} (sub : S ⊆ active M) (h : Closed B M S) :
    IsCompl (span F S) (span F (active M \ S)) ∧
    ∀ x ∈ span F S, ∀ y ∈ span F (active M \ S), B x y = 0 := by
  have orth : ∀ x ∈ span F S, ∀ y ∈ span F (active M \ S), B x y = 0 := by
    intro x hx
    have le : span F (active M \ S) ≤ LinearMap.ker (B x) :=
      span_le.mpr (fun _ hq => outside B M h hq.1 hq.2 hx)
    exact fun _ hy => le hy
  refine ⟨⟨Submodule.disjoint_def.mpr ?_, codisjoint_iff.mpr ?_⟩, orth⟩
  · intro x hx hy
    apply separate B M nd gen
    intro q hq
    by_cases mem : q ∈ S
    · exact alt.isRefl q x (orth q (subset_span mem) x hy)
    · exact orth x hx q (subset_span ⟨hq,mem⟩)
  · rw [← span_union, Set.union_sdiff_cancel sub, gen]

theorem span_selected (alt : B.IsAlt) (nd : B.Nondegenerate) (gen : span F (active M) = ⊤)
    {W : Submodule F V} (h : Stable B M W) :
    span F (selected M W) = W := by
  have sub : selected M W ⊆ active M := fun _ hq => hq.1
  have le : span F (selected M W) ≤ W := span_le.mpr (fun _ hq => hq.2)
  obtain ⟨decomp,orth⟩ := split B M alt nd gen sub (selected_closed B M h)
  refine le_antisymm le ?_
  intro x hx
  have tot := codisjoint_iff.mp decomp.codisjoint
  obtain ⟨y,hy,z,hz,rfl⟩ := Submodule.mem_sup.mp
    (show x ∈ span F (selected M W) ⊔ span F (active M \ selected M W) by rw [tot]; exact mem_top)
  have wz := (W.add_mem_iff_right (le hy)).mp hx
  have zero : z = 0 := by
    apply separate B M nd gen
    intro q hq
    by_cases mem : q ∈ W
    · exact alt.isRefl q z (orth q (subset_span ⟨hq,mem⟩) z hz)
    · exact ((stable_iff B M W).mp h q hq).resolve_left mem wz
  rwa [zero, add_zero]

theorem selected_span (alt : B.IsAlt) (nd : B.Nondegenerate) (gen : span F (active M) = ⊤)
    {S : Set V} (sub : S ⊆ active M) (h : Closed B M S) :
    selected M (span F S) = S := by
  have disj := (split B M alt nd gen sub h).1.disjoint
  ext q
  constructor
  · rintro ⟨hq,mem⟩
    by_contra no
    exact hq.2 (Submodule.disjoint_def.mp disj q mem (subset_span ⟨hq,no⟩))
  · exact fun hq => ⟨sub hq, subset_span hq⟩

/-- Under generation, all common invariant subspaces correspond bijectively
    to unions of interaction components. -/
theorem classification (alt : B.IsAlt) (nd : B.Nondegenerate) (gen : span F (active M) = ⊤)
    (W : Submodule F V) :
    Stable B M W ↔ ∃! S : Set V, S ⊆ active M ∧ Closed B M S ∧ span F S = W := by
  constructor
  · intro h
    refine ⟨selected M W, ⟨fun _ hq => hq.1, selected_closed B M h, span_selected B M alt nd gen h⟩, ?_⟩
    rintro S ⟨hs,hc,rfl⟩
    exact (selected_span B M alt nd gen hs hc).symm
  · rintro ⟨S,⟨_,hc,rfl⟩,_⟩
    exact closed_span B M hc


/-- Each labelled control must commute separately. Permuting the menu is
    a different condition and is deliberately not assumed to suffice. -/
def Central (A : V →ₗ[F] V) := ∀ q ∈ M, Function.Commute A (turn B q)

variable {A : V →ₗ[F] V}

theorem axis (nd : B.Nondegenerate) (c : Central B M A) {q : V} (hq : q ∈ active M) :
    A q = 0 ∨ A q = q := by
  have hitq : ∃ x, B x q = 1 := by
    by_contra! bad
    exact hq.2 (nd.2 q (fun x => (binary _).resolve_right (bad x)))
  obtain ⟨x,e⟩ := hitq
  have eq := c q hq.1 x
  rw [turn, turn, e, one_smul, map_add] at eq
  have val := add_left_cancel eq
  rcases binary (B (A x) q) with z | o
  · left; rwa [z, zero_smul] at val
  · right; rwa [o, one_smul] at val

/-- Generation alone forces every commuting linear map to be a projection. -/
theorem idempotent (nd : B.Nondegenerate) (gen : span F (active M) = ⊤)
    (c : Central B M A) : A.comp A = A := by
  apply LinearMap.ext_on gen
  intro q hq
  change A (A q) = A q
  rcases axis B M nd c hq with h | h
  · rw [h, map_zero]
  · rw [h, h]

theorem rigid (nd : B.Nondegenerate) (gen : span F (active M) = ⊤)
    (c : Central B M A) (inj : Function.Injective A) : A = LinearMap.id := by
  ext x
  exact inj (DFunLike.congr_fun (idempotent B M nd gen c) x)

theorem kernel_stable (c : Central B M A) : Stable B M (LinearMap.ker A) := by
  intro q hq x hx
  rw [LinearMap.mem_ker, c q hq x, LinearMap.mem_ker.mp hx]
  simp [turn]

/-- In the connected spanning case the only two commuting linear maps
    are zero and identity. -/
theorem central_trivial (alt : B.IsAlt) (nd : B.Nondegenerate) (irr : Irred B M)
    (c : Central B M A) : A = 0 ∨ A = LinearMap.id := by
  by_cases h : A = 0
  · exact Or.inl h
  have ne : LinearMap.ker A ≠ ⊤ := mt LinearMap.ker_eq_top.mp h
  have inj := LinearMap.ker_eq_bot.mp (irr _ ne (kernel_stable B M c))
  exact Or.inr (rigid B M nd (span_of_irred B M alt nd irr) c inj)

end Otherness.Controls
