import Word

/-! Reconstruct the three updates and the three answer columns from
the normalized absolute outputs on X Z Y Z Y X Y X Z. The only outside
transition hypothesis needed here is bijectivity of X. -/
namespace ChangeQuestion.Word
open ObeliskV6.Cocycles.Z2xZ2
set_option autoImplicit false

private def mate (p : G) : G := (p.1,!p.2)
private theorem twice (p : G) : mate (mate p) = p := by revert p; decide
private theorem distinct (p : G) : mate p ≠ p := by revert p; decide

private theorem fiber (p q : G) : x q = x p → q = p ∨ q = mate p := by
  revert p q
  decide

private theorem by_zy (p q : G) : z p = (!z q) → (!y p) = y q → q = mate p := by
  revert p q
  decide

private theorem by_xz (p q : G) : x q = (!x p) → (!z q) = z p →
    q = (!p.1,!p.2) := by
  revert p q
  decide

private theorem by_both (p q : G) : (!q.1,!q.2) = mate p → q = (!p.1,p.2) := by
  revert p q
  decide

private theorem by_xy (p q : G) : x q = x p → y (!q.1,q.2) = y p → q = mate p := by
  revert p q
  decide

theorem rigidity_of_x (X Z Y : Move) (a b c : Bit) (px : Reconstruction.Bijective X)
    (h : Raw X Z Y a b c (fun _ => false)) : Exact X Z Y a b c := by
  simp only [Raw,Bool.xor_false] at h
  -- Compare the first Z Y block with the second. Pull its starting
  -- state back through X. Both coordinates z and y have reversed.
  have three (p : G) : Y (Z (X p)) = X (mate p) := by
    obtain ⟨q,eq⟩ := px.2 (Y (Z (X p)))
    have bz := (h q).2.1
    have cy := (h q).2.2.1
    rw [eq,(h p).2.2.2.1] at bz
    rw [eq,(h p).2.2.2.2.1] at cy
    exact eq.symm.trans (congrArg X (by_zy p q bz cy))
  have five (p : G) : Y (Z (Y (Z (X p)))) = X p := by
    rw [three p,three (mate p),twice]
  -- At position six the state is X p and the answer is x p. The
  -- permutation X preserves each pair with common first coordinate.
  have keep (p : G) : x (X p) = x p := by
    have eq := (h p).2.2.2.2.2.1
    rw [five,(h (X p)).1] at eq
    exact eq
  have commute (p : G) : X (mate p) = mate (X p) := by
    have eq : x (X (mate p)) = x (X p) := by rw [keep,keep]; rfl
    rcases fiber _ _ eq with same | other
    · exact False.elim (distinct p (px.1 same))
    exact other
  have square (p : G) : X (X p) = p := by
    rcases fiber p _ (keep p) with fixed | swap
    · rw [fixed,fixed]
    rw [swap,commute,swap,twice]
  -- The final three states before emission are p, Y p and X (Y p).
  have last (p : G) : c p = y p ∧ x (Y p) = (!x p) ∧ (!z (Y p)) = z p := by
    have eq := (h p).2.2.2.2.2.2
    rw [five,square,(h (Y p)).1,(h (Y p)).2.1] at eq
    exact eq
  have hy (p : G) : Y p = (!p.1,!p.2) := by
    exact by_xz p _ (last p).2.1 (last p).2.2
  -- Recover Z through the first block, then X from the third answer.
  have hz (p : G) : Z p = (!p.1,p.2) := by
    have eq := three (X p)
    rw [square,commute,square,hy] at eq
    exact by_both p _ eq
  have hx (p : G) : X p = mate p := by
    have eq := (h p).2.2.1
    rw [hz,(last _).1] at eq
    exact by_xy p _ (keep p) eq
  intro p
  have hb := (h (X p)).2.1
  rw [square,hx] at hb
  simp only [mate,z,Bool.not_not] at hb
  exact ⟨hx p,hz p,hy p,(h p).1,hb,(last p).1⟩

theorem rigidity (X Z Y : Move) (a b c : Bit) (px : Reconstruction.Bijective X)
    (pz : Reconstruction.Bijective Z) (py : Reconstruction.Bijective Y)
    (h : Raw X Z Y a b c (fun _ => false)) : Exact X Z Y a b c := by
  have perms : Reconstruction.Bijective X ∧ Reconstruction.Bijective Z ∧
      Reconstruction.Bijective Y := ⟨px,pz,py⟩
  exact rigidity_of_x X Z Y a b c perms.1 h

end ChangeQuestion.Word
#print axioms ChangeQuestion.Word.rigidity_of_x
#print axioms ChangeQuestion.Word.rigidity
