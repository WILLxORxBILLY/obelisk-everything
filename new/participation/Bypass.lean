import Depth
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Fixation
open WhatIsCounted Bridge
namespace Participation
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n)
variable {S : Nat → Prop} {h t : List Act} {i j k u v : Item} {q : Act} {x y : P n}
local notation "B" => pairD D
local notation "T" => turnProfile D
local notation "F" => produceProfile D
local infixl:65 " +ₒ " => otherProfile
local notation "M" => meaning D seed
local notation "pos" => positive D seed
local notation "O" => out D seed
variable {a b z w : P n} {l : List Act}
-- Has is presence modulo comparison rows, including degenerate dictionaries.
def Has (S : Nat → Prop) (h : List Act) (x : P n) :=
  ∃ i, present S h i ∧ Row D (M i) x
def Skips (z : P n) (q : Act) :=
  ¬ Row D (M q.1) z ∧ ¬ Row D (M q.2) z ∧ ¬ Row D (O q) z

-- Test an existing ordered trace for legal positive steps, absence of
-- z on all three ports, and novelty of every output row. No scheduling.
def Clean (S : Nat → Prop) (z : P n) : List Act → List Act → Prop
  | _, [] => True
  | h, q::t => ready S pos h q ∧ Skips D seed z q ∧
      ¬ Has D seed S h (O q) ∧ Clean S z (h ++ [q]) t

def Build (S : Nat → Prop) (z : P n) (h : List Act) (x : P n) (d : Nat) :=
  ∃ t, Clean D seed S z h t ∧ t.length ≤ d ∧ Has D seed S (h ++ t) x
local notation "V" => Has D seed
local notation "C" => Clean D seed
local notation "G" => Build D seed

theorem retain (e : V S h x) (l : List Act) : V S (h ++ l) x := by
  obtain ⟨i,m,r⟩ := e
  exact ⟨i,present_mono (fun _ k => List.mem_append.mpr (.inl k)) i m,r⟩

theorem changeRow (e : V S h x) (r : Row D x y) : V S h y := by
  obtain ⟨i,m,u⟩ := e
  exact ⟨i,m,fun j => (u j).trans (r j)⟩

theorem legal (r : C S z h t) : Runs S pos h t := by
  induction t generalizing h with
  | nil => exact Past.nilRuns _
  | cons q t ih => exact (runs_cons _ _ _).mpr ⟨r.1,ih r.2.2.2⟩

theorem combine (r : C S z h t) (v : C S z (h ++ t) l) : C S z h (t ++ l) := by
  induction t generalizing h with
  | nil => simpa using v
  | cons q t ih =>
    exact ⟨r.1,r.2.1,r.2.2.1,ih r.2.2.2 (by simpa using v)⟩

theorem old (d : Nat) (r : V S h x) : G S z h x d :=
  ⟨[],trivial,Nat.zero_le _,by simpa using r⟩

theorem sumRow (u : Row D a x) (v : Row D b y) : Row D (a +ₒ b) (x +ₒ y) := by
  intro r;rw [Routing.addR,Routing.addR,u,v]

theorem notSame (r : Row D a x) (d : ¬ Row D x z) : ¬ Row D a z :=
  fun k => d (fun j => (r j).symm.trans (k j))

include sym
theorem make (p : V S h a) (q : V S h b) (e : B a b = true)
    (i : ¬ Row D a z) (j : ¬ Row D b z) (k : ¬ Row D (a +ₒ b) z) :
    G S z h (a +ₒ b) 1 := by
  by_cases m : V S h (a +ₒ b)
  · exact old D seed 1 m
  obtain ⟨u,l,ru⟩ := p
  obtain ⟨v,r,rv⟩ := q
  have f : B (M u) (M v) = true := by rw [side D sym ru,rv,e]
  have o : Row D (O (u,v)) (a +ₒ b) := by
    change Row D (F (M u) (M v)) _
    rw [produceProfile,ite_eq_left f]
    exact sumRow D ru rv
  refine ⟨[(u,v)],⟨⟨l,r,f⟩,⟨notSame D ru i,notSame D rv j,notSame D o k⟩,
    fun g => m (changeRow D seed g o),trivial⟩,Nat.le_refl _,.made u v,?_,o⟩
  exact List.mem_append.mpr (.inr List.mem_cons_self)

include diag
theorem apart (e : B a b = true) : ¬ Row D a b := by
  intro r;rw [← r,pairD_self D sym diag] at e;contradiction

omit diag in
theorem split (sum : Row D (a +ₒ b) z) (e : B z w = true) :
    (B a w = true ∧ B b w = false) ∨ (B b w = true ∧ B a w = false) := by
  rw [← side D sym sum,Routing.add] at e
  cases i : B a w <;> cases j : B b w <;> simp [i,j] at e ⊢

-- The parent which hits w can be combined with w first, then the
-- other parent. If w already has the other parent's row, use a directly.
theorem route (g : B a b = true) (sum : Row D (a +ₒ b) z)
    (va : V S h a) (vb : V S h b) (vw : V S h w)
    (hit : B a w = true) (silent : B b w = false) :
    G S z h (z +ₒ w) 2 := by
  have az : B a z = true := by rw [← sum,Routing.addR,pairD_self D sym diag,g];rfl
  have bz : B b z = true := by
    rw [← sum,Routing.addR,pairD_symm D sym b a,g,pairD_self D sym diag];rfl
  have zw : B z w = true := by rw [← side D sym sum,Routing.add,hit,silent];rfl
  have wz := (pairD_symm D sym w z).trans zw
  have last : ¬ Row D (z +ₒ w) z :=
    apart D sym diag (by rw [Routing.add,pairD_self D sym diag,wz];rfl)
  have rearrange : Row D (b +ₒ (a +ₒ w)) (z +ₒ w) := by
    intro r
    rw [Routing.addR,Routing.addR,Routing.addR,← sum,Routing.addR]
    cases B r b <;> cases B r a <;> cases B r w <;> rfl
  by_cases eq : Row D w b
  · apply old D seed
    apply changeRow D seed va
    intro r
    rw [Routing.addR,← sum,Routing.addR,eq]
    cases B r a <;> cases B r b <;> rfl
  have middle : ¬ Row D (a +ₒ w) z := by
    intro d; apply eq; intro r
    have f := (d r).trans (sum r).symm
    rw [Routing.addR,Routing.addR] at f
    exact Bool.xor_right_inj.mp f
  obtain ⟨l,c,n,m⟩ := make D sym seed va vw hit (apart D sym diag az) (apart D sym diag wz) middle
  have e : B b (a +ₒ w) = true := by
    rw [Routing.addR,pairD_symm D sym b a,g,silent];rfl
  obtain ⟨t,k,o,f⟩ := make D sym seed (retain D seed vb l) m e (apart D sym diag bz) middle
    (notSame D rearrange last)
  exact ⟨l ++ t,combine D seed c k,by rw [List.length_append];omega,
    by rw [← List.append_assoc];exact changeRow D seed f rearrange⟩

theorem bypass (g : B a b = true) (sum : Row D (a +ₒ b) z)
    (va : V S h a) (vb : V S h b) (vw : V S h w) (e : B z w = true) :
    G S z h (z +ₒ w) 2 := by
  rcases split D sym sum e with f|f
  · exact route D sym diag seed g sum va vb vw f.1 f.2
  · have s : Row D (b +ₒ a) z := by rw [Activity.comm];exact sum
    exact route D sym diag seed ((pairD_symm D sym b a).trans g) s vb va vw f.1 f.2

end Participation
#print axioms Participation.retain
#print axioms Participation.changeRow
#print axioms Participation.legal
#print axioms Participation.combine
#print axioms Participation.old
#print axioms Participation.sumRow
#print axioms Participation.notSame
#print axioms Participation.make
#print axioms Participation.apart
#print axioms Participation.split
#print axioms Participation.route
#print axioms Participation.bypass
