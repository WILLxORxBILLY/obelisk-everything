import PairBridge
open ObeliskDictionary ObeliskBridge
namespace PairEffects

/-! Compare all positive candidate expressions. A set here is a set of profiles,
not a trace, a store of occurrences, or an instruction to execute any expression. -/
variable {n : Nat}
abbrev Profile (n : Nat) := Fin n → Bool
variable (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)

theorem read_sum (q x y : Profile n) :
    pairD D q (otherProfile x y) = (pairD D q x ^^ pairD D q y) := by
  have h := pairD_comb_right D q x y true
  simp only [Bool.true_and] at h
  exact h

theorem comm (u v : Profile n) : otherProfile u v = otherProfile v u := by
  funext j; exact Bool.xor_comm _ _

theorem undo (u v : Profile n) : otherProfile u (otherProfile u v) = v := by
  funext j; unfold otherProfile; cases u j <;> cases v j <;> rfl

theorem effect (u v : Profile n) (h : pairD D u v = true) :
    produceProfile D u v = otherProfile u v ∧ turnProfile D u v = otherProfile u v := by
  simp only [produceProfile, turnProfile, h, ↓reduceIte, true_and]
  exact comm v u

def InThree (a b x : Profile n) : Prop :=
  x = a ∨ x = b ∨ x = otherProfile a b

def Candidate (S : Profile n → Prop) (w : Profile n) : Prop :=
  ∃ u v, S u ∧ S v ∧ pairD D u v = true ∧ produceProfile D u v = w

variable (a b : Profile n) (pos : pairD D a b = true)
include sym diag pos

/-- The minimal witness embeds in every dimension. No nondegeneracy assumption. -/
theorem triangle :
    let p := otherProfile a b
    pairD D a p = true ∧ pairD D b p = true ∧
    produceProfile D a p = b ∧ produceProfile D b p = a ∧
    turnProfile D a p = b ∧ turnProfile D b p = a := by
  have ha : pairD D a (otherProfile a b) = true := by
    rw [read_sum, pairD_self D sym diag, pos]; rfl
  have hb : pairD D b (otherProfile a b) = true := by
    rw [read_sum, pairD_self D sym diag, pairD_symm D sym b a, pos]; rfl
  have ba : otherProfile b (otherProfile a b) = a := by rw [comm a b, undo]
  exact ⟨ha, hb, (effect D _ _ ha).1.trans (undo a b), (effect D _ _ hb).1.trans ba,
    (effect D _ _ ha).2.trans (undo a b), (effect D _ _ hb).2.trans ba⟩

/-- The two positive actions on p agree on B(p,-) and disagree on B(a,-).
The same further *total* turn by a separates the first reading as well. -/
theorem distinguish :
    let p := otherProfile a b
    let u := turnProfile D a p
    let v := turnProfile D b p
    pairD D p u = true ∧ pairD D p v = true ∧
    pairD D a u = true ∧ pairD D a v = false ∧
    pairD D p (turnProfile D a u) = false ∧ pairD D p (turnProfile D a v) = true := by
  obtain ⟨ha,hb,_,_,ta,tb⟩ := triangle D sym diag a b pos
  have fix : turnProfile D a a = a := by simp [turnProfile, pairD_self D sym diag]
  have ap := (pairD_symm D sym _ a).trans ha
  have bp := (pairD_symm D sym _ b).trans hb
  dsimp only
  rw [ta, tb, (effect D a b pos).2, fix]
  exact ⟨bp, ap, pos, pairD_self D sym diag a, pairD_self D sym diag _, ap⟩

/-- The positive outputs on the two original profiles form a singleton. -/
theorem before (w : Profile n) :
    Candidate D (fun u => u = a ∨ u = b) w ↔ w = otherProfile a b := by
  constructor
  · rintro ⟨u,v,hu,hv,h,e⟩
    rw [← e, (effect D _ _ h).1]
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
    · rw [pairD_self D sym diag] at h; contradiction
    · rfl
    · exact comm _ _
    · rw [pairD_self D sym diag] at h; contradiction
  · rintro rfl
    exact ⟨a,b,Or.inl rfl,Or.inr rfl,pos,(effect D _ _ pos).1⟩

/-- If the sum is retained, the set of positive outputs is exactly the triple.
Thus for this support any question of the returned profile is forced exactly
when it is constant on the support. No claim of selection is used. -/
theorem after (w : Profile n) :
    Candidate D (InThree a b) w ↔ InThree a b w := by
  obtain ⟨ha,hb,ea,eb,_,_⟩ := triangle D sym diag a b pos
  constructor
  · rintro ⟨u,v,hu,hv,h,e⟩
    rw [← e, (effect D _ _ h).1]
    have back : otherProfile b (otherProfile a b) = a := by rw [comm a b, undo]
    rcases hu with hu | hu | hu <;> rcases hv with hv | hv | hv <;> rw [hu,hv] at h ⊢
    · rw [pairD_self D sym diag] at h; contradiction
    · exact Or.inr (Or.inr rfl)
    · exact Or.inr (Or.inl (undo a b))
    · exact Or.inr (Or.inr (comm b a))
    · rw [pairD_self D sym diag] at h; contradiction
    · exact Or.inl back
    · exact Or.inr (Or.inl ((comm _ a).trans (undo a b)))
    · exact Or.inl ((comm _ b).trans back)
    · rw [pairD_self D sym diag] at h; contradiction
  · have ia : InThree a b a := Or.inl rfl
    have ib : InThree a b b := Or.inr (Or.inl rfl)
    have ip : InThree a b (otherProfile a b) := Or.inr (Or.inr rfl)
    rintro (rfl | rfl | rfl)
    · exact ⟨b,_,ib,ip,hb,eb⟩
    · exact ⟨a,_,ia,ip,ha,ea⟩
    · exact ⟨a,b,ia,ib,pos,(effect D _ _ pos).1⟩

/-- With a retained positive triple anywhere in S, a linear comparison with q
is forced over *all positive candidates* iff its forced value is zero and its
endpoint values agree along every positive edge of S. -/
theorem forced_probe_iff (S : Profile n → Prop)
    (ia : S a) (ib : S b) (ip : S (otherProfile a b)) (q : Profile n) (t : Bool) :
    (∀ w, Candidate D S w → pairD D q w = t) ↔
      t = false ∧ ∀ u v, S u → S v → pairD D u v = true → pairD D q u = pairD D q v := by
  constructor
  · intro all
    obtain ⟨ha,hb,ea,eb,_,_⟩ := triangle D sym diag a b pos
    have va := all a ⟨b,_,ib,ip,hb,eb⟩
    have vb := all b ⟨a,_,ia,ip,ha,ea⟩
    have vp := all _ ⟨a,b,ia,ib,pos,(effect D _ _ pos).1⟩
    rw [read_sum,va,vb] at vp
    have ht : t = false := by cases t <;> first | rfl | contradiction
    refine ⟨ht, ?_⟩
    intro u v hu hv h
    have eq := all _ ⟨u,v,hu,hv,h,(effect D _ _ h).1⟩
    rw [read_sum,ht] at eq
    revert eq
    cases pairD D q u <;> cases pairD D q v <;> decide
  · rintro ⟨rfl,agree⟩ w ⟨u,v,hu,hv,h,rfl⟩
    rw [(effect D _ _ h).1,read_sum,agree u v hu hv h]
    cases pairD D q v <;> rfl

end PairEffects
#print axioms PairEffects.effect
#print axioms PairEffects.triangle
#print axioms PairEffects.distinguish
#print axioms PairEffects.before
#print axioms PairEffects.after
#print axioms PairEffects.forced_probe_iff

open ObeliskFundamental
namespace Fresh
variable {U : Type}
def nodes : Term U → Nat
  | .atom _ => 1
  | .other u v => nodes u + nodes v + 1

theorem maximal (P : Term U → Prop) [DecidablePred P] (s : List (Term U))
    (live : ∃ t ∈ s, P t) :
    ∃ t ∈ s, P t ∧ ∀ v ∈ s, P v → nodes v ≤ nodes t := by
  induction s with
  | nil => simp at live
  | cons x xs ih =>
    by_cases h : ∃ t ∈ xs, P t
    · obtain ⟨t,ht,hp,best⟩ := ih h
      by_cases big : P x ∧ nodes t < nodes x
      · refine ⟨x,List.mem_cons_self,big.1,?_⟩
        intro v hv pv
        rcases List.mem_cons.mp hv with rfl | mem
        · exact Nat.le_refl _
        · exact Nat.le_trans (best v mem pv) (Nat.le_of_lt big.2)
      · refine ⟨t,List.mem_cons_of_mem _ ht,hp,?_⟩
        intro v hv pv
        rcases List.mem_cons.mp hv with rfl | mem
        · exact Nat.le_of_not_lt (fun lt => big ⟨pv,lt⟩)
        · exact best v mem pv
    · have only : ∀ v ∈ x :: xs, P v → v = x := by
        intro v hv pv
        exact (List.mem_cons.mp hv).resolve_right (fun mem => h ⟨v,mem,pv⟩)
      obtain ⟨v,hv,pv⟩ := live
      refine ⟨x,List.mem_cons_self,only v hv pv ▸ pv,?_⟩
      intro y hy py
      rw [only y hy py]
      exact Nat.le_refl _

/-- Within any finite set of terms, each active anchor has a partner
for which neither ordered composite is already present. No closure,
policy, performed act, or progress assumption occurs in this statement. -/
theorem open_construction {D : U → U → Bool} (hs : Sym D) (hd : SilentDiag D)
    (s : List (Term U)) (a : Term U) (live : ∃ b ∈ s, pair D a b = true) :
    ∃ t ∈ s, pair D a t = true ∧
      Term.other a t ∉ s ∧ Term.other t a ∉ s ∧
      pair D a (.other a t) = true ∧ pair D a (.other t a) = true := by
  obtain ⟨t,ht,pt,best⟩ := maximal (fun b => pair D a b = true) s live
  have e : pair D a (.other a t) = true := by
    rw [pair_right,pair_diag hs hd,pt]; rfl
  have d : pair D a (.other t a) = true := by
    rw [pair_right,pair_diag hs hd,pt]; rfl
  refine ⟨t,ht,pt,?_,?_,e,d⟩
  · intro h
    have b := best _ h e
    rw [nodes] at b
    omega
  · intro h
    have b := best _ h d
    rw [nodes] at b
    omega
end Fresh
#print axioms Fresh.open_construction
