import Cap

namespace Passage.Promise.Packet
open Cap Finset
set_option autoImplicit false
variable {m r : Nat}

/-- A decision tree with q leaves uses at most q-1 different columns. -/
theorem columns (S : Finset (Alphabet m)) :
    ∃ T : Finset (Fin (m+1)), T.card ≤ S.card - 1 ∧
      ∀ x ∈ S, ∀ y ∈ S, (∀ i ∈ T, x i = y i) → x = y := by
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    by_cases h : S.card ≤ 1
    · exact ⟨∅,by simp, fun x a y b _ => card_le_one.mp h x a y b⟩
    obtain ⟨x,hx,y,hy,ne⟩ := one_lt_card.mp (lt_of_not_ge h)
    obtain ⟨i,d⟩ := Function.ne_iff.mp ne
    let p (v : Alphabet m) := v i = x i
    let L := S.filter p
    let R := S.filter (fun v => ¬p v)
    have l : x ∈ L := mem_filter.mpr ⟨hx,rfl⟩
    have r : y ∈ R := mem_filter.mpr ⟨hy,Ne.symm d⟩
    have ls : L ⊂ S := (ssubset_iff_of_subset (filter_subset ..)).mpr
      ⟨y,hy,fun a => (mem_filter.mp r).2 (mem_filter.mp a).2⟩
    have rs : R ⊂ S := (ssubset_iff_of_subset (filter_subset ..)).mpr
      ⟨x,hx,fun a => (mem_filter.mp a).2 rfl⟩
    obtain ⟨U,hu,u⟩ := ih L ls
    obtain ⟨V,hv,v⟩ := ih R rs
    refine ⟨insert i (U ∪ V),?_,?_⟩
    · have pl := card_pos.mpr (show L.Nonempty from ⟨_,l⟩)
      have pr := card_pos.mpr (show R.Nonempty from ⟨_,r⟩)
      have add : L.card + R.card = S.card := card_filter_add_card_filter_not p
      have e := card_union_le U V
      have f := card_insert_le i (U ∪ V)
      omega
    intro a ha b hb eq
    have same : p a ↔ p b := by unfold p; rw [eq i (mem_insert_self ..)]
    by_cases s : p a
    · exact u a (mem_filter.mpr ⟨ha,s⟩) b (mem_filter.mpr ⟨hb,same.mp s⟩)
        fun j m => eq j (mem_insert_of_mem (mem_union_left _ m))
    · exact v a (mem_filter.mpr ⟨ha,s⟩) b (mem_filter.mpr ⟨hb,mt same.mpr s⟩)
        fun j m => eq j (mem_insert_of_mem (mem_union_right _ m))

/-- Fixed arity r+1, allowing repetitions to pad a shorter separating tuple. -/
theorem project (v : Fin (r+2) ↪ Alphabet m) :
    ∃ f : Fin (r+1) → Fin (m+1), Function.Injective (fun j => v j ∘ f) := by
  let S := univ.image v
  have e : S.card = r+2 := by simp [S,card_image_of_injective _ v.injective]
  obtain ⟨T,h,sep⟩ := columns S
  obtain ⟨u⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card T ≤ Fintype.card (Fin (r+1)) by
      rw [Fintype.card_coe,Fintype.card_fin]; omega)
  let f := Function.extend u (fun t : T => t.val) (fun _ => (0 : Fin (m+1)))
  have mS (j) : v j ∈ S := mem_image_of_mem v (mem_univ j)
  refine ⟨f,fun i j eq => v.injective (sep _ (mS i) _ (mS j) ?_)⟩
  intro t ht
  have ef : f (u ⟨t,ht⟩) = t := u.injective.extend_apply _ _ _
  exact ef ▸ (show v i (f (u ⟨t,ht⟩)) = v j (f (u ⟨t,ht⟩)) from congrFun eq _)

#print axioms columns
#print axioms project
end Passage.Promise.Packet
