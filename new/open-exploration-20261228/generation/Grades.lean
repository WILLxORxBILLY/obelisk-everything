import Std
set_option autoImplicit false
namespace Grades
abbrev Support := Nat → Prop
def Within (H : List Nat) (a : Support) :=
  ∀ i j, a i → a j → i ^^^ j ∈ H
def Group (H : List Nat) :=
  0 ∈ H ∧ ∀ x ∈ H, ∀ y ∈ H, x ^^^ y ∈ H

-- A bank retains every intermediate support. Only an unrestricted sum
-- across two inhabited supports needs the paid constructor.
inductive Bank : List Support → Nat → Prop where
  | start {L} : (∀ a ∈ L, Within [0] a) → Bank L 0
  | sub {L n a b} : Bank L n → a ∈ L → (∀ i, b i → a i) → Bank (b::L) n
  | prod {L n a b c} : Bank L n → a ∈ L → b ∈ L →
      (∀ k, c k → ∃ i j, a i ∧ b j ∧ k=i ^^^ j) → Bank (c::L) n
  | turn {L n a b c} : Bank L n → a ∈ L → b ∈ L → (∃ i, a i ∧ b i) →
      (∀ i, c i → a i ∨ b i) → Bank (c::L) n
  | sum {L n a b c} : Bank L n → a ∈ L → b ∈ L → (∃ i, a i) → (∃ j, b j) →
      (∀ i, c i → a i ∨ b i) → Bank (c::L) (n+1)

variable {H : List Nat} {a b c : Support}
def grow (H : List Nat) (d : Nat) := H ++ H.map (fun x => x ^^^ d)

private theorem swap (a b c d : Nat) :
    (a ^^^ b) ^^^ (c ^^^ d) = (a ^^^ c) ^^^ (b ^^^ d) := by
  rw [Nat.xor_assoc, ← Nat.xor_assoc b c, Nat.xor_comm b c, Nat.xor_assoc c b,
      ← Nat.xor_assoc]

theorem larger (d : Nat) (g : Group H) :
    Group (grow H d) ∧ H ⊆ grow H d ∧ d ∈ grow H d := by
  have old : H ⊆ grow H d := fun _ h => List.mem_append_left _ h
  have new (x) (h : x ∈ H) : x ^^^ d ∈ grow H d :=
    List.mem_append_right _ (List.mem_map.mpr ⟨x,h,rfl⟩)
  refine ⟨⟨old g.1,?_⟩,old,by simpa using new _ g.1⟩
  intro x hx y hy
  rcases List.mem_append.mp hx with p|p <;> rcases List.mem_append.mp hy with q|q
  · exact old (g.2 _ p _ q)
  · obtain ⟨z,h,rfl⟩ := List.mem_map.mp q
    rw [← Nat.xor_assoc]
    exact new _ (g.2 _ p _ h)
  · obtain ⟨z,h,rfl⟩ := List.mem_map.mp p
    rw [Nat.xor_comm, ← Nat.xor_assoc]
    exact new _ (g.2 _ q _ h)
  · obtain ⟨u,h,rfl⟩ := List.mem_map.mp p
    obtain ⟨v,k,rfl⟩ := List.mem_map.mp q
    rw [swap,Nat.xor_self,Nat.xor_zero]
    exact old (g.2 _ h _ k)

theorem together (g : Group H) (wa : Within H a) (wb : Within H b)
    (i j : Nat) (hai : a i) (hbj : b j) (ij : i ^^^ j ∈ H)
    (u : ∀ k, c k → a k ∨ b k) : Within H c := by
  have cross (k l) (ak : a k) (bl : b l) : k ^^^ l ∈ H := by
    have h := g.2 _ (g.2 _ (wa k i ak hai) _ ij) _ (wb j l hbj bl)
    simpa only [Nat.xor_assoc, ← Nat.xor_assoc i i, ← Nat.xor_assoc j j,
      Nat.xor_self,Nat.zero_xor] using h
  intro k l hk hl
  rcases u k hk with s|s <;> rcases u l hl with t|t
  · exact wa _ _ s t
  · exact cross _ _ s t
  · rw [Nat.xor_comm]; exact cross _ _ t s
  · exact wb _ _ s t

theorem bound {L n} (p : Bank L n) :
    ∃ H : List Nat, Group H ∧ H.length ≤ 2^n ∧ ∀ a ∈ L, Within H a := by
  induction p with
  | start first => exact ⟨[0],by simp [Group],by decide,first⟩
  | sub _ ha inc ih =>
    obtain ⟨H,g,sz,old⟩ := ih
    refine ⟨H,g,sz,List.forall_mem_cons.mpr ⟨?_,old⟩⟩
    exact fun i j u v => old _ ha i j (inc _ u) (inc _ v)
  | prod _ ha hb mul ih =>
    obtain ⟨H,g,sz,old⟩ := ih
    refine ⟨H,g,sz,List.forall_mem_cons.mpr ⟨?_,old⟩⟩
    intro k l hk hl
    obtain ⟨i,j,u,v,rfl⟩ := mul k hk
    obtain ⟨s,t,a,b,rfl⟩ := mul l hl
    rw [swap]
    exact g.2 _ (old _ ha _ _ u a) _ (old _ hb _ _ v b)
  | turn _ ha hb w union ih =>
    obtain ⟨H,g,sz,old⟩ := ih
    obtain ⟨i,s,t⟩ := w
    refine ⟨H,g,sz,List.forall_mem_cons.mpr ⟨?_,old⟩⟩
    exact together g (old _ ha) (old _ hb) i i s t (by rw [Nat.xor_self]; exact g.1) union
  | @sum L n a b c _ ha hb aa bb union ih =>
    obtain ⟨H,g,sz,old⟩ := ih
    obtain ⟨i,s⟩ := aa
    obtain ⟨j,t⟩ := bb
    obtain ⟨h,sub,mem⟩ := larger (i ^^^ j) g
    have keep : ∀ x ∈ L, Within (grow H (i ^^^ j)) x :=
      fun x k u v p q => sub (old x k u v p q)
    refine ⟨_,h,?_,List.forall_mem_cons.mpr ⟨?_,keep⟩⟩
    · simp only [grow,List.length_append,List.length_map,Nat.pow_succ]
      omega
    · exact together h (keep _ ha) (keep _ hb) _ _ s t mem union

theorem allGrades {L n k} (p : Bank L n) (ha : a ∈ L)
    (full : ∀ j, j < 2^k → a j) : k ≤ n := by
  obtain ⟨H,_,sz,old⟩ := bound p
  have sub : List.range (2^k) ⊆ H := by
    intro j hj
    simpa only [Nat.zero_xor] using old a ha 0 j (full _ (Nat.pow_pos (by decide : 0 < 2))) (full _ (List.mem_range.mp hj))
  have le := List.nodup_range.length_le_of_subset sub
  rw [List.length_range] at le
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp (Nat.le_trans le sz)

#print axioms bound
#print axioms allGrades
end Grades
