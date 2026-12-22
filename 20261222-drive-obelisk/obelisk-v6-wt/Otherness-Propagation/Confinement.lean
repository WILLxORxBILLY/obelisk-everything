import Memory

/-! A symmetry-respecting deterministic rule cannot create an independent
direction out of any finite list of inputs. The ambient space can be infinite. -/
noncomputable section
set_option autoImplicit false
namespace Otherness.Memory
open Otherness.Return Submodule
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

theorem finiteSpan (nd : B.Nondegenerate) (s : Finset V) (z : V)
    (h : ∀ q, (∀ x ∈ s, B x q = 0) → B z q = 0) : z ∈ span F (s : Set V) := by
  classical
  induction s using Finset.induction_on generalizing z with
  | empty =>
    have e : z = 0 := nd.1 z (fun q => h q (by simp))
    rw [e]; exact zero_mem _
  | @insert a s _ ih =>
    let W := span F (↑(insert a s : Finset V) : Set V)
    have le : span F (s : Set V) ≤ W :=
      span_mono (fun _ e => Finset.mem_insert_of_mem e)
    have mem : a ∈ W := subset_span (Finset.mem_insert_self _ _)
    by_cases no : ∀ q, (∀ x ∈ s, B x q = 0) → B a q = 0
    · apply le
      apply ih
      intro q k
      exact h q (by simp only [Finset.forall_mem_insert]; exact ⟨no q k,k⟩)
    push Not at no
    obtain ⟨q,hq,b⟩ := no
    have hitq := (binary _).resolve_left b
    have v : z - B z q • a ∈ span F (s : Set V) := by
      apply ih
      intro t ht
      have e := h (t - B a t • q) (by
        rw [Finset.forall_mem_insert]
        constructor
        · rw [map_sub,map_smul,hitq,smul_eq_mul,mul_one,sub_self]
        · intro x hx
          rw [map_sub,map_smul,hq _ hx,ht _ hx,smul_zero,sub_zero])
      rw [map_sub,map_smul,smul_eq_mul] at e
      rw [map_sub,LinearMap.sub_apply,map_smul,LinearMap.smul_apply,smul_eq_mul,mul_comm]
      exact e
    have inside := W.add_mem (le v) (W.smul_mem (B z q) mem)
    rwa [sub_add_cancel] at inside

theorem noNewDirection (nd : B.Nondegenerate) (H : List V → V)
    (eq : ∀ q l, H (l.map (turn B q)) = turn B q (H l)) (l : List V) :
    H l ∈ span F {v | v ∈ l} := by
  classical
  have h : (l.toFinset : Set V) = {v | v ∈ l} := by ext; simp
  rw [← h]
  apply finiteSpan nd
  intro q all
  have unchanged : l.map (turn B q) = l := by
    apply List.map_congr_left (g:=id) (l:=l) (fun x hx => miss (all x (by simpa using hx))) |>.trans
    exact List.map_id _
  apply (fixed _ _).mp
  rw [← eq,unchanged]

end Otherness.Memory
