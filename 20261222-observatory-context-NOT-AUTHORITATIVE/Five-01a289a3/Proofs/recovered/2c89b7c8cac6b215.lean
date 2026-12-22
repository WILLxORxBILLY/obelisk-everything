import Transvection

/-! The global third-sum rule already follows if just one nonzero
axis moves every other nonzero vector. No finite-dimensional assumption
enters until the final rank corollaries. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Return
open Module Submodule
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V}

def Four (x y : V) : Prop := ∀ z, z = 0 ∨ z = x ∨ z = y ∨ z = x+y

def OnePlane (B : LinearMap.BilinForm F V) : Prop :=
  ∃ x y : V, B x y = 1 ∧ Four x y

def AllPairs (B : LinearMap.BilinForm F V) : Prop :=
  ∀ x q, x ≠ 0 → q ≠ 0 → x ≠ q → turn B q x = x + q

theorem partner (nd : B.Nondegenerate) {x : V} (hx : x ≠ 0) : ∃ y, B x y = 1 := by
  by_contra h
  exact hx (nd.1 x (fun y => (binary _).resolve_right (fun e => h ⟨y,e⟩)))

theorem plane_of_axis (nd : B.Nondegenerate) {x : V} (hx : x ≠ 0)
    (small : ∀ t, B x t = 0 → t = 0 ∨ t = x) : OnePlane B := by
  obtain ⟨y,hy⟩ := partner nd hx
  refine ⟨x,y,hy,fun t => ?_⟩
  rcases binary (B x t) with ht|ht
  · exact or_assoc.mp (Or.inl (small t ht))
  · have vanish : B x (t+y) = 0 := by rw [map_add,ht,hy]; decide
    rcases small (t+y) vanish with e|e
    · exact Or.inr (Or.inr (Or.inl (sum_zero.mp e)))
    · exact Or.inr (Or.inr (Or.inr (by rw [← e,add_assoc,double,add_zero])))

theorem complete (a : B.IsAlt) (plane : OnePlane B) : AllPairs B := by
  obtain ⟨p,q,e,cover⟩ := plane
  intro x y hx hy ne
  apply hit
  have e' : B q p = 1 := (symm a q p).trans e
  rcases cover x with rfl|rfl|rfl|rfl <;> rcases cover y with rfl|rfl|rfl|rfl <;>
    first | contradiction | simp [map_add,LinearMap.add_apply,a.self_eq_zero,e,e']

theorem all_pairs [Nontrivial V] (a : B.IsAlt) (nd : B.Nondegenerate) :
    AllPairs B ↔ OnePlane B := by
  refine ⟨fun h => ?_,complete a⟩
  obtain ⟨x,hx⟩ := exists_ne (0:V)
  apply plane_of_axis nd hx
  intro t eq
  by_contra! bad
  have e := (agrees (B := B) bad.1 x).mp (h x t hx bad.1 bad.2.symm)
  exact zero_ne_one (eq.symm.trans e)

theorem including_trivial (a : B.IsAlt) (nd : B.Nondegenerate) :
    AllPairs B ↔ Subsingleton V ∨ OnePlane B := by
  constructor
  · intro h
    rcases subsingleton_or_nontrivial V with s|s
    · exact Or.inl s
    · exact Or.inr ((all_pairs a nd).mp h)
  · rintro (s|h)
    · exact fun x _ hx _ _ => (hx (s.elim x 0)).elim
    · exact complete a h

/-- In any larger space, every nonzero axis has both a partner it moves
and a different nonzero vector that it fixes. -/
theorem dichotomy (a : B.IsAlt) (nd : B.Nondegenerate) (large : ¬OnePlane B)
    {x : V} (hx : x ≠ 0) :
    (∃ p, p ≠ 0 ∧ p ≠ x ∧ B x p = 1 ∧
      turn B x p = x+p ∧ turn B p x = x+p ∧ ¬Function.Commute (turn B x) (turn B p)) ∧
    (∃ q, q ≠ 0 ∧ q ≠ x ∧ B x q = 0 ∧
      turn B x q = q ∧ turn B q x = x ∧ Function.Commute (turn B x) (turn B q) ∧
      x+q ≠ 0 ∧ (∀ t, B (x+q) t = B x t + B q t)) := by
  obtain ⟨p,hp⟩ := partner nd hx
  obtain ⟨_,pn,ne⟩ := edge_nonzero a hp
  have bad : ¬∀ t, B x t = 0 → t = 0 ∨ t = x :=
    fun h => large (plane_of_axis nd hx h)
  push Not at bad
  obtain ⟨q,hq,qn,nq⟩ := bad
  exact ⟨⟨p,pn,ne.symm,hp,(hit ((symm a p x).trans hp)).trans (add_comm p x),
      hit hp,(opposite a ne).mp ((outputs a ne).mpr hp)⟩,
    ⟨q,qn,nq,hq,miss ((symm a q x).trans hq),miss hq,(commute a x q).mpr hq,
      fun e => nq.symm (sum_zero.mp e),(reading nd x q _).mpr rfl⟩⟩

theorem four_iff_span (x y : V) :
    Four x y ↔ span F ({x,y} : Set V) = ⊤ := by
  constructor
  · intro cover
    apply eq_top_iff.mpr
    intro z _
    have u : x ∈ span F ({x,y} : Set V) := subset_span (by simp)
    have v : y ∈ span F ({x,y} : Set V) := subset_span (by simp)
    rcases cover z with rfl|rfl|rfl|rfl
    · exact zero_mem _
    · exact u
    · exact v
    · exact add_mem u v
  · intro top z
    have hz : z ∈ span F ({x,y} : Set V) := by rw [top]; exact mem_top
    obtain ⟨b,c,rfl⟩ := mem_span_pair.mp hz
    rcases binary b with rfl|rfl <;> rcases binary c with rfl|rfl <;> simp

theorem rank_of_plane (a : B.IsAlt) (h : OnePlane B) : finrank F V = 2 := by
  obtain ⟨x,y,e,h⟩ := h
  have eq := (Block.plane a (show B x y ≠ 0 by rw [e]; decide)).1
  rw [(four_iff_span _ _).mp h,finrank_top] at eq
  exact eq

theorem rank_two_iff [FiniteDimensional F V] (a : B.IsAlt) (nd : B.Nondegenerate) :
    OnePlane B ↔ finrank F V = 2 := by
  refine ⟨rank_of_plane a,fun rank => ?_⟩
  rcases subsingleton_or_nontrivial V with small|live
  · have eq := finrank_zero_of_subsingleton (R := F) (M := V)
    omega
  obtain ⟨x,hx⟩ := exists_ne (0:V)
  obtain ⟨y,hy⟩ := partner nd hx
  refine ⟨x,y,hy,(four_iff_span _ _).mpr (Submodule.eq_top_of_finrank_eq ?_)⟩
  rw [rank]
  exact (Block.plane a (show B x y ≠ 0 by rw [hy]; decide)).1

theorem all_pairs_rank [FiniteDimensional F V] (a : B.IsAlt) (nd : B.Nondegenerate) :
    AllPairs B ↔ finrank F V = 0 ∨ finrank F V = 2 := by
  rw [including_trivial a nd,rank_two_iff a nd]
  refine or_congr ?_ Iff.rfl
  constructor
  · intro s
    exact finrank_zero_of_subsingleton
  · intro h
    have h' := finrank_eq_zero_iff.mp h
    have zz (x : V) : x = 0 := by
      obtain ⟨b,hb,eq⟩ := h' x
      exact (smul_eq_zero.mp eq).resolve_left hb
    exact ⟨fun x y => (zz x).trans (zz y).symm⟩

theorem no_rank_one [FiniteDimensional F V] (a : B.IsAlt) (nd : B.Nondegenerate) :
    finrank F V ≠ 1 := by
  obtain ⟨m,hm⟩ := Block.paired_rank (K := F) _ V B a nd rfl
  omega

end Otherness.Return
#print axioms Otherness.Return.all_pairs
#print axioms Otherness.Return.including_trivial
#print axioms Otherness.Return.dichotomy
#print axioms Otherness.Return.all_pairs_rank
#print axioms Otherness.Return.no_rank_one
