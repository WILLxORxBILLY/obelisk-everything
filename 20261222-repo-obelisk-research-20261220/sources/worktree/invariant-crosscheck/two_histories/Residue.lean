import Protection

namespace Join
open Obelisk.One LastDifference Universal Forcing.Progression
noncomputable section
variable {P Z : Type} {H : Op P} {p a b : P} {n e : ℕ}

-- Inverting the stride in the other direction. Any two distinct prescribed
-- non-p values at different sites are attained by one uniform-output line.
theorem stride (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b)
    (pos : 0 < n) :
    ∃ y, p ≠ y ∧ a ≠ y ∧ ray H p a y n = b := by
  let A := {z : P // z ≠ p}
  let _ : Zero A := ⟨⟨a,pa.symm⟩⟩
  let x : A := ⟨b,pb.symm⟩
  have xn : x ≠ 0 := fun u => ab (congrArg Subtype.val u.symm)
  let f := name p
  let k := transfer_law f ((axiom_iff H).mp h)
  let L := k.exchange (room xn)
  obtain ⟨z,root,_⟩ := L.individual_roots x n (k.free x xn) pos
  have free : Free L.T z := free_of_multiple L.generated (n := n)
    (root.symm ▸ (show Free L.T x from k.free x xn))
  have eq : ray H p a (f (some z)) n = f (some (N L.T n z)) :=
    inChart L f (transfer_s f H) z n
  refine ⟨f (some z),f.injective.ne (show none ≠ some z by simp),?_,?_⟩
  · have zn : z ≠ 0 := by simpa only [Forcing.Progression.one L.generated] using (free 1 (by decide))
    exact f.injective.ne (show some (0 : A) ≠ some z from fun e => zn (Option.some.inj e.symm))
  · rw [eq,root]; rfl

theorem interpolate (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b)
    {i j : ℤ} (ne : i ≠ j) :
    ∃ w : World H p, w.val i = a ∧ w.val j = b := by
  have order {a b : P} {i j : ℤ} (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b) (lt : i < j) :
      ∃ w : World H p, w.val i = a ∧ w.val j = b := by
    obtain ⟨y,py,ay,eq⟩ := stride h pa pb ab (show 0 < (j-i).toNat by omega)
    obtain ⟨w,start,move,nz⟩ := seed h pa py ay i
    have m := of_triple pa pb ab
    have next := (translation h m w.property nz 0).1 i
    change motion w (w.val i) = w.val (i+1) at next
    rw [start,move] at next
    have f := along h m w.property nz i (j-i).toNat
    rw [show i + ((j-i).toNat : ℤ) = j by omega,start,← next,eq] at f
    exact ⟨w,start,f⟩
  rcases lt_or_gt_of_ne ne with lt | lt
  · exact order pa pb ab lt
  obtain ⟨w,x,y⟩ := order pb pa ab.symm lt
  exact ⟨w,y,x⟩

theorem anyHit (boundary : n = 2*e+1) {pos : Fin n → ℤ} {t : World H p → Z}
    (ok : Safe pos e t) (i : Fin n) {x z : World H p}
    (hit : x.val (pos i) = z.val (pos i)) : t x = t z := by
  obtain ⟨L,R,l,r,s⟩ := hidden n e
  let last : Fin n := ⟨2*e,by omega⟩
  let f := Equiv.swap i last
  apply (budget _ _ _).mp ok x z (L.map f.toEmbedding) (R.map f.toEmbedding)
    (by simpa using l) (by simpa using r)
  intro j hj
  have q : f.symm j ∉ L ∪ R := by
    intro bad
    apply hj
    rcases Finset.mem_union.mp bad with l'|r'
    · exact Finset.mem_union_left _ (Finset.mem_map.mpr ⟨_,l',f.apply_symm_apply j⟩)
    · exact Finset.mem_union_right _ (Finset.mem_map.mpr ⟨_,r',f.apply_symm_apply j⟩)
  have a := s _ q
  have b : f.symm j = last := Fin.ext (show (f.symm j).val = 2*e by omega)
  have c : j = i := (f.symm_apply_eq.mp b).trans (Equiv.swap_apply_right _ _)
  rwa [c]

theorem nothing (pos : Fin n → ℤ) (small : n ≤ 2*e) (t : World H p → Z) :
    Safe pos e t ↔ ∀ x z, t x = t z := by
  rw [budget]
  constructor
  · intro ok x z
    obtain ⟨L,R,l,r,s⟩ := hidden n e
    exact ok x z L R l r (by intro i hi; have := s i hi; omega)
  · exact fun ok x z _ _ _ _ _ => ok x z

-- For a positive error budget the entire observable quotient has two classes.
theorem residue (h : Axiom H) (pa : p ≠ a) (pb : p ≠ b) (ab : a ≠ b)
    {pos : Fin n → ℤ} (inj : Function.Injective pos) (positive : 0 < e)
    (boundary : n = 2*e+1) (t : World H p → Z) :
    Safe pos e t ↔ Encounter.Rec changed t := by
  rw [Encounter.Rec,Obelisk.recovery_iff_constant_on_fibres]
  have m := of_triple pa pb ab
  have d := (detect h pa pb ab pos e).mpr (by omega)
  constructor
  · intro ok x z same
    let i : Fin n := ⟨0,by omega⟩
    let j : Fin n := ⟨1,by omega⟩
    let k : Fin n := ⟨2,by omega⟩
    by_cases live : changed x
    · have alive : changed z := same.mp live
      obtain ⟨u,nu⟩ := live
      obtain ⟨v,nv⟩ := alive
      have ax := away h m x.property nu
      have az := away h m z.property nv
      have join (l : Fin n) (il : i ≠ l) (diff : x.val (pos i) ≠ z.val (pos l)) :
          t x = t z := by
        obtain ⟨w,first,second⟩ := interpolate h (ax _) (az _) diff (inj.ne il)
        exact (anyHit boundary ok i first.symm).trans (anyHit boundary ok l second)
      by_cases eq : x.val (pos i) = z.val (pos j)
      · apply join k (by intro u; have := congrArg Fin.val u; simp [i,k] at this)
        rw [eq]
        apply (distinct h m z.property az).ne
        exact inj.ne (by intro u; have := congrArg Fin.val u; simp [j,k] at this)
      exact join j (by intro u; have := congrArg Fin.val u; simp [i,j] at this) eq
    have dead : ¬ changed z := fun ez => live (same.mpr ez)
    apply anyHit boundary ok i
    exact (show p = x.val (pos i) from Classical.byContradiction
      (fun neq => live ⟨_,neq⟩)).symm.trans (Classical.byContradiction (fun neq => dead ⟨_,neq⟩))
  · intro test
    exact (budget _ _ _).mpr fun x z L R l r c => test x z ((budget _ _ _).mp d x z L R l r c)

#print axioms stride
#print axioms interpolate
#print axioms anyHit
#print axioms nothing
#print axioms residue
end
end Join
