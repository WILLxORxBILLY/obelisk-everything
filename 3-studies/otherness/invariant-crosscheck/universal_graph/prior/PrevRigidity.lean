import PrevAction
namespace Anonymous
open Obelisk.One PortPairs PortChoice Classical
noncomputable section
variable {P Q : Type} {H : Op P} {K : Op Q}

theorem turn_pair (h : Axiom H) (x : Act H) {a b : P} (ab : a ≠ b) :
    turn h x (pair H ab) = pair H ((motion h x).injective.ne ab) :=
  permute_pair (acts h x) ab

theorem rigid [Nontrivial P] (h : Axiom H) (m : Room P) (x : Act H)
    (u : Act H ≃ Act H) (g : Iso u) (pres : Preserves u)
    (fix : ∀ y, u y = y ↔ x = y ∨ OrderFree x y) : u = turn h x := by
  obtain ⟨i,⟨conj,law⟩,_⟩ := (comparison_lift h m h m u g).mp pres
  have t : carries H i := fun a b c => (law a b c).symm
  have f := few_fixed h m x i (by
    intro y e
    apply (fix y).mp
    apply Subtype.ext
    funext p
    obtain ⟨a,rfl⟩ := i.surjective p
    rw [conj,e]) t
  have small : {p | i p ≠ x.val p}.Finite := by
    obtain ⟨a,b,ab,e⟩ := x.property
    apply ((f.insert a).insert b).subset
    intro p hp
    change i p ≠ x.val p at hp
    by_cases mov : p = x.val p
    · rw [e] at mov
      exact ((fixed h m ab p).mp mov.symm).elim (fun l => .inr (.inl l)) Or.inl
    have same := (fix (pair H mov)).mpr (.inr ((switch h m x mov).mpr rfl))
    have k := conj (pair H mov) p
    rw [same,((fixes_both h m (pair H mov) mov).mpr rfl).1] at k
    exact .inr (.inr (((fixed h m mov _).mp k).resolve_right hp))
  have eq := cofinite_action h m x i t small
  subst i
  apply Equiv.ext
  intro y
  apply Subtype.ext
  funext z
  obtain ⟨p,rfl⟩ := (motion h x).surjective z
  rw [conj]
  change _ = motion h x (y.val ((motion h x).symm (motion h x p)))
  rw [Equiv.symm_apply_apply]

theorem intertwine [Nontrivial Q] (h : Axiom H) (k : Axiom K) (n : Room Q)
    (auto : ∀ f : Act K ≃ Act K, Iso f → Preserves f)
    (e : Act H ≃ Act K) (g : Iso e) (x y : Act H) :
    e (turn h x y) = turn k (e x) (e y) := by
  let r := (e.symm.trans (turn h x)).trans e
  have step (a) : r (e a) = e (turn h x a) := by simp [r]
  have gi : Iso r := by
    intro a b
    obtain ⟨a,rfl⟩ := e.surjective a
    obtain ⟨b,rfl⟩ := e.surjective b
    rw [step,step,g,g]
    exact permute_iso (acts h x) a b
  have he : r = turn k (e x) := by
    apply rigid k n _ _ gi (auto _ gi)
    intro z
    obtain ⟨z,rfl⟩ := e.surjective z
    rw [step,e.injective.eq_iff,turn_fixed,e.injective.eq_iff,g]
  rw [← he,step]

theorem midpoint (h : Axiom H) (m : Room P) (x y : Act H) (xy : agrees H x y) :
    ∃ z, agrees H x z ∧ turn h z x = y := by
  obtain ⟨p,xp,yp,ne⟩ := stationary h x y xy
  obtain ⟨b,pb,rfl⟩ := rebase h m x xp
  obtain ⟨c,pc,rfl⟩ := rebase h m y yp
  let L := ((axiom_iff H).mp h).exchange m
  obtain ⟨d,⟨dp,e⟩,_⟩ := L.center pb.symm pc.symm
  have bd : b ≠ d := by
    intro eq
    subst d
    have bc := (((fixes_both h m (pair H pb) pb).mpr rfl).2).symm.trans e
    cases bc
    exact ne rfl
  refine ⟨pair H dp.symm,corner h m pb dp.symm bd,?_⟩
  rw [turn_pair]
  apply Subtype.ext
  change s H (s H p d p) (s H p d b) = s H p c
  change s H p d b = c at e
  rw [e,((axiom_iff H).mp h).anchor m p d dp.symm]

theorem no_braid (h : Axiom H) (m : Room P) (x y : Act H) (xy : agrees H x y) :
    turn h x y ≠ turn h y x := by
  obtain ⟨a,xa,ya,ne⟩ := stationary h x y xy
  obtain ⟨b,ab,rfl⟩ := rebase h m x xa
  obtain ⟨c,ac,rfl⟩ := rebase h m y ya
  have bc : b ≠ c := by rintro rfl; exact ne rfl
  have l := (axiom_iff H).mp h
  let d := s H a c b
  have da : d ≠ a := (h.fourth a c b ac ab bc.symm).1
  have db : d ≠ b := (h.fourth a c b ac ab bc.symm).2.2.1
  have mid : s H b d a = c := (l.exchange m).reciprocal ac db.symm rfl
  have samp : sample H a b (s H a b) (s H a c) d := by
    refine .inr ⟨da,d,da,db,?_⟩
    have df : d ≠ s H a b d := fun e => ((l.fixed m a b ab d).mp e.symm).elim da db
    exact l.anchor m d _ df
  have test := mt (l a b c ab ac _ _ (.inl rfl) (.inl rfl)
    d d samp samp a a b).mp (fun k => k.elim bc ab.symm)
  simp only [Obelisk.One.diag,id_eq,pull,push,db,ite_false,mid] at test
  intro braid
  have k := congrFun (congrArg Subtype.val braid) b
  change s H a b (s H a c (s H a b b)) = s H a c (s H a b (s H a c b)) at k
  have fb := (l.fixed m a b ab b).mpr (.inr rfl)
  rw [fb] at k
  rw [fb,← k,l.twice] at test
  exact test rfl
end
end Anonymous
-- AUDIT
#print axioms Anonymous.turn_pair
#print axioms Anonymous.rigid
#print axioms Anonymous.intertwine
#print axioms Anonymous.midpoint
#print axioms Anonymous.no_braid
