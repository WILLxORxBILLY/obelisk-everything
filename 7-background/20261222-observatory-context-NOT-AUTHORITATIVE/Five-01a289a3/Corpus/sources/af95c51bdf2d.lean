import JointTransport

/-! The collapse to a common quotient is derived from size or from
one common order observation. A bulk criterion minimizes over legal
synchronous experiments, not over alternative bulk decorations. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Joint
open Return Circuit.Routes
variable {m : Machine} {t : Bool} {send : Send} {c : Kit}

theorem law_iff (p : Models c t send) (a : Sensitive c) :
    SameLaw c ↔ Shared t (paired t send) := by
  constructor
  · rintro ⟨k,e⟩
    apply (shared_iff (system ((sensitive p).mp a))).mpr
    rintro _ _ _ ⟨u,rfl,rfl⟩ ⟨v,h,rfl⟩
    exact (p _ _).mp ((e _ _).mpr (congrArg _ h.symm))
  · rintro ⟨k,f,iso,j⟩
    have eq (w) := (j _ _).mp ⟨w,rfl,rfl⟩
    refine ⟨k,fun u v => ?_⟩
    rw [p,← eq u,← eq v]
    exact ⟨iso.2.1 _ _,congrArg f⟩

-- Any noncommuting trial supplies the required reachability. A single
-- observed order difference then suffices to recover the entire class.
theorem exact (p : Models c t send) (ok : m.Test) (x : X) (a : Sensitive c) :
    (CommonBit m x c ↔ SameLaw c) ∧
    (Capacity m x c 16 ↔ SameLaw c) ∧
    (∀ n, Capacity m x c n → 16 ≤ n ∧ (n < 32 → SameLaw c)) ∧
    (SameLaw c → t = true ∧ Reads (actual m x) (away t send)) := by
  have act := (sensitive p).mp a
  have h := system act
  have e := (law_iff p a).trans (shared_iff h)
  refine ⟨by rw [common p,signal_iff m ok,and_iff_right act,law_iff p a],
    (capacity p ok x 16).trans ((fits_iff h).trans e.symm),?_,?_⟩
  · intro n q
    have fits := (capacity p ok x n).mp q
    exact ⟨lower h fits,fun b => e.mpr (Classical.byContradiction fun d =>
      Nat.not_le_of_gt b (gap h d fits))⟩
  · intro s
    have single := e.mp s
    obtain ⟨f,hf,_⟩ := graph h single
    refine ⟨(forced hf).2.2,(fibres _ _).mpr ?_⟩
    intro u v r
    exact single _ _ _ ⟨u,rfl,rfl⟩ ⟨v,((same m ok x u v).mp r).symm,rfl⟩

def Can (A : Dec) (m : Machine) (x : X) (n : Nat) :=
  ∃ c, Legal A c ∧ Sensitive c ∧ Capacity m x c n
def Minimum (A : Dec) (m : Machine) (x : X) (n : Nat) :=
  Can A m x n ∧ ∀ k, Can A m x k → n ≤ k

theorem optimum {A : Dec} (table : Table A (prod t)) (ok : m.Test) (x : X) :
    Minimum A m x (if t then 16 else 32) := by
  constructor
  · obtain ⟨kit,l,p⟩ := (realizations table).2 (wired false)
    refine ⟨kit,l,(sensitive p).mpr (wired_active _ _),(capacity p ok x _).mpr ?_⟩
    cases t
    · rw [mismatch]; exact one_more
    · exact compact false
  · rintro n ⟨kit,l,s,b⟩
    obtain ⟨send,p⟩ := (realizations table).1 kit l
    obtain ⟨_,_,h,r⟩ := exact p ok x s
    split
    · exact (h n b).1
    · rename_i ne
      exact Nat.le_of_not_gt fun lt => ne (r ((h n b).2 lt)).1

theorem unique_min {A : Dec} {x : X} {n k : Nat} (p : Minimum A m x n)
    (q : Minimum A m x k) : n = k := Nat.le_antisymm (p.2 _ q.1) (q.2 _ p.1)

theorem comparison (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (A : Dec) (ha : Decorates f d i l A)
    (ok : m.Test) (x : X) :
    (Minimum A m x 16 ↔ Matches f twist) ∧
    (Minimum A m x 32 ↔ Matches f zero) ∧
    (Can A m x 16 ↔ Changes f d i) ∧
    (∀ kit, Legal A kit → Sensitive kit →
      (CommonBit m x kit ↔ SameLaw kit) ∧ (Capacity m x kit 16 ↔ SameLaw kit) ∧
      (SameLaw kit → Matches f twist ∧ Changes f d i)) := by
  obtain ⟨flat,tw,ch⟩ := (end_iff f hf d hd odd i l).2 A ha
  have either : Table A D ∨ Table A H := (cases_bulk f hf).imp flat.mpr tw.mpr
  have low (h : Table A H) : Minimum A m x 16 := optimum (t := true) h ok x
  have high (h : Table A D) : Minimum A m x 32 := optimum (t := false) h ok x
  have cost : Can A m x 16 → Table A H := fun q => either.resolve_left fun e =>
    (by decide : ¬ 32 ≤ 16) ((high e).2 _ q)
  refine ⟨⟨fun q => tw.mp (cost q.1),fun q => low (tw.mpr q)⟩,
    ⟨fun q => flat.mp (either.resolve_right fun r =>
      (by decide : 32 ≠ 16) (unique_min q (low r))),fun q => high (flat.mpr q)⟩,
    ⟨fun q => ch.mp (cost q),fun q => (low (ch.mpr q)).1⟩,?_⟩
  intro kit leg s
  obtain ⟨t,h⟩ : ∃ t, Table A (prod t) :=
    either.elim (fun e => ⟨false,e⟩) (fun e => ⟨true,e⟩)
  obtain ⟨send,p⟩ := (realizations h).1 kit leg
  have r := exact p ok x s
  refine ⟨r.1,r.2.1,fun law => ?_⟩
  have ht := cost ⟨kit,leg,s,r.2.1.mpr law⟩
  exact ⟨tw.mp ht,ch.mp ht⟩

#print axioms law_iff
#print axioms exact
#print axioms optimum
#print axioms comparison
end TwistStudy.Memory.Joint
