import Bridge
open CarbonHelixStudy
namespace Legacy
theorem same (n : Nat) (a : Trie20) (b : Trie16) (xs : List Bool)
    (len : xs.length = n) (h : eqTable n a b = true) (i j k l : Bool) :
    lookupTrie20 a (xs ++ [i,j,k,l]) =
    (lookupTrie16 b xs).map (fun p => unpackEntry16 p (signIdx4 i j k l)) := by
  induction xs generalizing n a b with
  | nil =>
    cases n with
    | succ n => simp at len
    | zero =>
      cases a <;> cases b <;> simp only [eqTable, decide_eq_true_eq] at h <;>
        first | contradiction | rfl | exact h i j k l
  | cons x xs ih =>
    cases n with
    | zero => simp at len
    | succ n =>
      simp only [List.length_cons, Nat.succ.injEq] at len
      cases a <;> cases b <;> simp only [eqTable, Bool.and_eq_true] at h <;>
        first | contradiction | rfl | (cases x; exact ih n _ _ len h.1; exact ih n _ _ len h.2)
theorem sameLookup (t : Tok4) :
    Legacy.lookupTok4 chTrie20 t = CarbonHelixStudy.lookupTok4 chTrie16 t := by
  have h := same 16 _ _ (tok4SympBits t) rfl matched t.t0.sgn t.t1.sgn t.t2.sgn t.t3.sgn
  change lookupTrie20 chTrie20 (tok4SympBits t ++ [t.t0.sgn,t.t1.sgn,t.t2.sgn,t.t3.sgn]) = _
  rw [h]
  unfold CarbonHelixStudy.lookupTok4
  cases lookupTrie16 chTrie16 (tok4SympBits t) <;> rfl
theorem historicalOptimal (c : Cl2) (hv : ValidCl2 c = true) :
    ∃ (w : List CHGen) (tier depth : Nat),
      Legacy.lookupTok4 chTrie20 (cl2ToTok4 c) = some (tier, depth) ∧
      evalCH w = c ∧ qecCostWord w = tier ∧ w.length = depth ∧ depth ≤ 18 ∧
      (∀ w' : List CHGen, evalCH w' = c → tier ≤ qecCostWord w') := by
  simp only [sameLookup]
  exact carbon_helix_generates_all_11520_with_exact_qec_cost c hv
end Legacy
