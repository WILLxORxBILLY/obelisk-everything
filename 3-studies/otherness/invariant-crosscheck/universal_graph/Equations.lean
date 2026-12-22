import Mirror
namespace Blind
open Obelisk.One PortPairs PortChoice Anonymous Classical
noncomputable section
variable {P : Type} {H : Op P} {a b : P}

abbrev MapPair (P : Type) := P → P → P × P
def same (p : P × P) (a b : P) :=
  (p.1 = a ∧ p.2 = b) ∨ (p.1 = b ∧ p.2 = a)

structure Test (H : Op P) (a b : P) (F : MapPair P) : Prop where
  distinct : ∀ c d, c ≠ d → (F c d).1 ≠ (F c d).2
  order : ∀ c d, c ≠ d → F c d = F d c
  square : ∀ c d, c ≠ d → same (F (F c d).1 (F c d).2) c d
  locus : ∀ c d, c ≠ d → (same (F c d) c d ↔ same (a,b) c d ∨ s H a b c = d)
  edge : ∀ c d p q, c ≠ d → p ≠ q →
    (s H (F c d).1 (F c d).2 (F p q).1 = (F p q).2 ↔ s H c d p = q)

def different (H : Op P) (a b : P) (F : MapPair P) :=
  ∃ c d, c ≠ d ∧ ¬ same (F c d) (s H a b c) (s H a b d)

def tracks (H : Op P) (F : MapPair P) (v : Act H → Act H) :=
  ∀ c d (cd : c ≠ d), ∃ t : (F c d).1 ≠ (F c d).2, v (pair H cd) = pair H t

section
variable (h : Axiom H) (m : Room P)
include h m
theorem pair_eq {c d : P} (ab : a ≠ b) (cd : c ≠ d) :
    pair H ab = pair H cd ↔ same (a,b) c d := by
  rw [← fixes_both h m,fixed h m,fixed h m]
  simp only [same]
  grind

theorem rep_of_map (v : Act H → Act H) :
    ∃ F : MapPair P, tracks H F v ∧ ∀ c d, c ≠ d → F c d = F d c := by
  have ex (x : Act H) : ∃ p : P × P, ∃ t : p.1 ≠ p.2, v x = pair H t := by
    obtain ⟨p,q,pq,eq⟩ := (v x).property
    exact ⟨(p,q),pq,Subtype.ext eq⟩
  choose f j using ex
  let F : MapPair P := fun c d => if cd : c ≠ d then f (pair H cd) else (c,c)
  refine ⟨F,?_,?_⟩
  · intro c d cd
    simpa only [F,dite_eq_left cd] using j (pair H cd)
  · intro c d cd
    have eq := (pair_eq h m cd cd.symm).mpr (.inr ⟨rfl,rfl⟩)
    simp only [F,dite_eq_left cd,dite_eq_left cd.symm,eq]

theorem map_of_rep (F : MapPair P) (dist : ∀ c d, c ≠ d → (F c d).1 ≠ (F c d).2)
    (ord : ∀ c d, c ≠ d → F c d = F d c) : ∃ v, tracks H F v := by
  have img (x : Act H) : ∃ y : Act H, ∀ c d (cd : c ≠ d), x = pair H cd →
      y = pair H (dist c d cd) := by
    obtain ⟨p,q,pq,t⟩ := x.property
    have e : x = pair H pq := Subtype.ext t
    refine ⟨pair H (dist p q pq),?_⟩
    intro c d cd g
    have u : F p q = F c d := by
      rcases (pair_eq h m pq cd).mp (e.symm.trans g) with ⟨r,s⟩|⟨r,s⟩
      · change p = c at r
        change q = d at s
        rw [r,s]
      change p = d at r
      change q = c at s
      rw [r,s,ord _ _ cd.symm]
    apply Subtype.ext
    change s H (F p q).1 (F p q).2 = s H (F c d).1 (F c d).2
    rw [u]
  choose f k using img
  exact ⟨f,fun c d cd => ⟨_,k _ c d cd rfl⟩⟩

variable (ab : a ≠ b) {F : MapPair P} {v : Act H → Act H} (tv : tracks H F v)
include ab tv

theorem equations :
    Test H a b F ↔ (∀ c d, c ≠ d → F c d = F d c) ∧ Function.Involutive v ∧
      (∀ x, v x = x ↔ cell OrderFree (pair H ab) x) ∧
      ∀ x y, OrderFree (v x) (v y) ↔ OrderFree x y := by
  have sq {c d} (cd : c ≠ d) :
      v (v (pair H cd)) = pair H cd ↔ same (F (F c d).1 (F c d).2) c d := by
    obtain ⟨u,j⟩ := tv c d cd
    obtain ⟨w,f⟩ := tv _ _ u
    rw [j,f,pair_eq h m]
  have loc {c d} (cd : c ≠ d) :
      (v (pair H cd) = pair H cd ↔ cell OrderFree (pair H ab) (pair H cd)) ↔
      (same (F c d) c d ↔ same (a,b) c d ∨ s H a b c = d) := by
    obtain ⟨u,j⟩ := tv c d cd
    rw [j,cell,pair_eq h m,pair_eq h m,switch h m]
    rfl
  have edge {c d p q} (cd : c ≠ d) (pq : p ≠ q) :
      (OrderFree (v (pair H cd)) (v (pair H pq)) ↔ OrderFree (pair H cd) (pair H pq)) ↔
      (s H (F c d).1 (F c d).2 (F p q).1 = (F p q).2 ↔ s H c d p = q) := by
    obtain ⟨u,j⟩ := tv c d cd
    obtain ⟨w,f⟩ := tv p q pq
    rw [j,f,switch h m,switch h m]
    rfl
  constructor
  · intro k
    refine ⟨k.order,?_,?_,?_⟩
    · intro x
      obtain ⟨c,d,cd,e⟩ := x.property
      rw [show x = pair H cd from Subtype.ext e,sq]
      exact k.square _ _ cd
    · intro x
      obtain ⟨c,d,cd,e⟩ := x.property
      rw [show x = pair H cd from Subtype.ext e]
      exact (loc cd).mpr (k.locus _ _ cd)
    · intro x y
      obtain ⟨c,d,cd,e⟩ := x.property
      obtain ⟨p,q,pq,f⟩ := y.property
      rw [show x = pair H cd from Subtype.ext e,show y = pair H pq from Subtype.ext f]
      exact (edge cd pq).mpr (k.edge _ _ _ _ cd pq)
  · rintro ⟨ord,inv,fix,g⟩
    exact ⟨fun c d cd => (tv c d cd).choose,ord,fun _ _ cd => (sq cd).mp (inv _),
      fun _ _ cd => (loc cd).mp (fix _),fun _ _ _ _ cd pq => (edge cd pq).mp (g _ _)⟩

theorem difference : different H a b F ↔ v ≠ ⇑(turn h (pair H ab)) := by
  have cmp {c d} (cd : c ≠ d) : v (pair H cd) = turn h (pair H ab) (pair H cd) ↔
      same (F c d) (s H a b c) (s H a b d) := by
    obtain ⟨u,j⟩ := tv c d cd
    rw [j,turn_pair,pair_eq h m]
    rfl
  constructor
  · rintro ⟨c,d,cd,no⟩ eq
    exact no ((cmp cd).mp (congrFun eq _))
  intro ne
  obtain ⟨x,k⟩ := Function.ne_iff.mp ne
  obtain ⟨c,d,cd,e⟩ := x.property
  rw [show x = pair H cd from Subtype.ext e] at k
  exact ⟨c,d,cd,fun yes => k ((cmp cd).mpr yes)⟩

omit tv in
theorem ground :
    (∃ F : MapPair P, Test H a b F ∧ different H a b F) ↔
    (¬ ∃ d : {g // ∃ w, rec (OrderFree (H := H)) w = g} → Graph (Act H),
       ∀ w, d ⟨rec OrderFree w,w,rfl⟩ = goal OrderFree w) := by
  rw [obstruction h m (pair H ab)]
  constructor
  · rintro ⟨F,t,d⟩
    obtain ⟨v,k⟩ := map_of_rep h m F t.distinct t.order
    obtain ⟨_,inv,fix,g⟩ := (equations h m ab k).mp t
    exact ⟨inv.toPerm,⟨g,inv,fix⟩,fun e =>
      (difference h m ab k).mp d (congrArg DFunLike.coe e)⟩
  · rintro ⟨w,⟨g,inv,fix⟩,ne⟩
    obtain ⟨f,k,o⟩ := rep_of_map h m w
    exact ⟨f,(equations h m ab k).mpr ⟨o,inv,fix,g⟩,
      (difference h m ab k).mpr (fun e => ne (Equiv.ext (congrFun e)))⟩
end
end
end Blind
#print axioms Obelisk.recovery_iff_constant_on_fibres
-- AUDIT
#print axioms Blind.pair_eq
#print axioms Blind.rep_of_map
#print axioms Blind.map_of_rep
#print axioms Blind.equations
#print axioms Blind.difference
#print axioms Blind.ground
