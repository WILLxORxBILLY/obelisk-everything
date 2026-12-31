import Std
namespace Guard
variable {w : Nat}
abbrev V (w : Nat) := BitVec w

theorem inject {A B : List (V w)} (nd : A.Nodup) (f : V w → V w)
    (i : ∀ x y, f x = f y → x = y) (h : ∀ a ∈ A, f a ∈ B) :
    (A.map f).Nodup ∧ A.map f ⊆ B ∧ A.length ≤ B.length := by
  have n : (A.map f).Nodup := by
    apply List.pairwise_map.mpr
    exact List.Pairwise.imp (fun {a b} u e => u (i a b e)) nd
  have s : A.map f ⊆ B := by
    intro x hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
    exact h a ha
  exact ⟨n,s,by simpa using n.length_le_of_subset s⟩

theorem oddShift (A : List (V w)) (x : V w) :
    (A.map (fun a => x ^^^ a)).foldr (· ^^^ ·) 0 =
    (if A.length % 2 = 1 then x else 0) ^^^ A.foldr (· ^^^ ·) 0 := by
  induction A with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons,List.foldr_cons,ih,List.length_cons]
    by_cases h : t.length % 2 = 1
    · rw [ite_eq_left h,ite_eq_right (show ¬((t.length+1)%2=1) by omega)]
      rw [BitVec.xor_assoc,← BitVec.xor_assoc a,BitVec.xor_comm a x,
          BitVec.xor_assoc x a,← BitVec.xor_assoc,BitVec.xor_self]
      rfl
    · rw [ite_eq_right h,ite_eq_left (show (t.length+1)%2=1 by omega)]
      simp [BitVec.xor_assoc]

-- B + a is inside the first marginal R of the changed rectangle. Inverting
-- the second grid at a fixed second marginal provides the injection back.
theorem collapse (A B R : List (V w)) (n : B.Nodup) (nr : R.Nodup)
    (odd : B.length % 2 = 1)
    (push : ∀ a ∈ A, ∀ b ∈ B, a ^^^ b ∈ R)
    (f : V w → V w) (i : ∀ x y, f x = f y → x = y) (back : ∀ a ∈ R, f a ∈ B) :
    ∀ x ∈ A, ∀ y ∈ A, x = y := by
  have size := (inject nr f i back).2.2
  have eq : ∀ a ∈ A, a ^^^ B.foldr (· ^^^ ·) 0 = R.foldr (· ^^^ ·) 0 := by
    intro a ha
    obtain ⟨nd,sub,_⟩ := inject n (fun b => a ^^^ b)
      (fun _ _ h => (BitVec.xor_right_inj a).mp h) (push a ha)
    have per : (B.map (fun b => a ^^^ b)).Perm R := by
      apply (List.perm_ext_iff_of_nodup nd nr).mpr
      intro t
      refine ⟨fun h => sub h, fun h => ?_⟩
      apply Classical.byContradiction
      intro bad
      have hnd := List.nodup_cons.mpr ⟨bad,nd⟩
      have hsub : t :: (B.map (fun b => a ^^^ b)) ⊆ R := by
        intro z hz
        rcases List.mem_cons.mp hz with e|e
        · exact e ▸ h
        · exact sub e
      have m := hnd.length_le_of_subset hsub
      simp only [List.length_cons,List.length_map] at m
      omega
    have p := per.foldr_eq' (f:=fun u v => u ^^^ v)
      (fun x _ y _ z => by rw [← BitVec.xor_assoc, BitVec.xor_comm y x, BitVec.xor_assoc]) 0
    rw [oddShift,ite_eq_left odd] at p
    exact p
  intro x hx y hy
  have t := (eq x hx).trans (eq y hy).symm
  rw [BitVec.xor_comm x, BitVec.xor_comm y] at t
  exact (BitVec.xor_right_inj _).mp t

theorem amortize (L cost bad stall progress : Nat)
    (cap : 79*L < cost) (fuel : bad ≤ 2*L) (jam : stall ≤ 40*L)
    (account : cost ≤ 2*progress+5*bad+stall) (path : progress ≤ 11*L) : False := by omega

theorem hit (x y z : Bool) :
    (((x && y) && x) && z) = (x && y && z) := by cases x <;> cases y <;> rfl

theorem missed (a b : Bool) (v : Bool) :
    (a && b) = true → (a && b && v) = v := by
  cases a <;> cases b <;> simp

#print axioms collapse
#print axioms amortize
#print axioms hit
#print axioms missed
end Guard
