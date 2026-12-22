namespace Workshop
open EncounterOrigin BoundaryFoundation
open CommonOnly (aa bb abab e)
set_option autoImplicit false
set_option maxHeartbeats 2000000

def retain : Rule := ⟨true,true,true,true⟩
def release : Rule := ⟨false,false,false,false⟩
def Stable (r : Rule) : Prop :=
  (r.a0=false ∧ r.b0=false) ∨ (r.a0≠r.a1 ∧ r.b0≠r.b1)
def test (r : Rule) (b : Bool) : Prop :=
  aa.foldl (policy r) b = bb.foldl (policy r) b ∧
  aa.foldl (policy r) b = abab.foldl (policy r) b
def Escapes {X : Type} (f : W → X) : Prop :=
  ∀ w : W, 0 < w.length → Future f w ≠ Future f []
def Goal (d : Seed) (r : Rule) := Doubles (read d r) ∧ Escapes (read d r)

theorem atPrefix (d : Seed) (r : Rule) (w : W) :
    (Future (read d r) (w++aa)=Future (read d r) (w++bb) ∧
     Future (read d r) (w++aa)=Future (read d r) (w++abab)) ↔ test r (status r w) := by
  have h := (triangle.mp (derived d)).1 w
  have hb : code (w++aa)=code (w++bb) := (derived d _ _).mp h.1
  have ht : code (w++aa)=code (w++abab) := (derived d _ _).mp h.2
  rw [Workshop.split,Workshop.split,←hb,←ht]
  simp only [and_true,status,List.foldl_append]
  rfl

theorem vacant (r : Rule) (h : r.a0=false ∧ r.b0=false) (w : W) :
    status r w=false := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    have k : policy r false c=false := by cases c <;> simp [policy,h]
    exact (congrArg (w.foldl (policy r)) k).trans ih

theorem switches (r : Rule) :
    (test r false ∧ test r (policy r false false) ∧ test r (policy r false true)) ↔
      Stable r ∨ r=retain := by
  rcases r with ⟨a,b,c,f⟩
  cases a <;> cases b <;> cases c <;> cases f <;>
    simp [test,aa,bb,abab,policy,Stable,retain]
theorem criteria (d : Seed) (r : Rule) :
    Doubles (read d r) ↔ Stable r ∨ r=retain := by
  constructor
  · intro h
    exact (switches r).mp ⟨(atPrefix d r []).mp (h []),
      (atPrefix d r [false]).mp (h _),(atPrefix d r [true]).mp (h _)⟩
  · intro h w
    apply (atPrefix d r w).mpr
    have q := (switches r).mpr h
    cases k : status r w
    · exact q.1
    · by_cases a : r.a0=true
      · simpa only [policy, Bool.false_eq_true,ite_false,a] using q.2.1
      by_cases b : r.b0=true
      · simpa only [policy, Bool.false_eq_true,ite_false,ite_true,b] using q.2.2
      have n := vacant r ⟨Bool.eq_false_iff.mpr a,Bool.eq_false_iff.mpr b⟩ w
      exact (Bool.false_ne_true (n.symm.trans k)).elim

theorem restored (r : Rule) (h : Stable r) : status r e=false := by
  rcases h with h|h
  · exact vacant r h e
  · rcases r with ⟨a,b,c,f⟩
    cases a <;> cases b <;> simp [e,status,policy] at h ⊢

theorem cyclic (d : Seed) (r : Rule) (h : Stable r) : Exact (read d r) := by
  apply triangle.mpr
  refine ⟨(criteria _ _).mpr (.inl h),⟨aa,?_⟩,fun eq => ?_⟩
  · exact (Workshop.split _ _ _ _).mpr ⟨restored _ h, by decide +kernel⟩
  · exact (by decide +kernel : code []≠code aa) ((Workshop.split _ _ _ _).mp eq).2

theorem stays (r : Rule) (ha : r.a1=true) (hb : r.b1=true) (w : W) :
    w.foldl (policy r) true=true := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    have y : policy r true c=true := by cases c <;> simp [policy,ha,hb]
    exact (congrArg (w.foldl (policy r)) y).trans ih
theorem full (c : Bool) (w : W) : status retain (c::w)=true := by
  cases c <;> exact stays retain rfl rfl w
theorem origin (d : Seed) (r : Rule) : Goal d r ↔ r=retain := by
  constructor
  · rintro ⟨h,k⟩
    rcases (criteria _ _).mp h with v|v
    · exact (k e (by decide) ((cyclic d r v e []).mpr (by decide +kernel))).elim
    · exact v
  · rintro rfl
    refine ⟨(criteria _ _).mpr (.inr rfl),?_⟩
    rintro (_|⟨c,w⟩) n eq
    · exact (Nat.lt_irrefl 0 n).elim
    · exact (by decide : true ≠ false) ((full c w).symm.trans ((Workshop.split _ _ _ _).mp eq).1)

theorem twoDoubles (d : Seed) (r : Rule) :
    Goal d r ↔ status r aa=true ∧ status r bb=true := by
  rw [origin]
  rcases r with ⟨a,b,c,f⟩
  cases a <;> cases b <;> cases c <;> cases f <;>
    simp [status,aa,bb,policy,retain]
end Workshop

namespace Workshop
open EncounterOrigin BoundaryFoundation
open CommonOnly (aa bb e)
set_option autoImplicit false
theorem escapeAlone (d : Seed) (r : Rule) :
    Escapes (read d r) ↔ r=retain := by
  refine ⟨fun k => (origin d r).mp ((twoDoubles d r).mpr ⟨?_,?_⟩),
    fun q => ((origin d r).mpr q).2⟩
  · by_contra n
    have h := Bool.eq_false_iff.mpr n
    apply k e (by decide)
    apply (Workshop.split _ _ _ _).mpr
    refine ⟨?_,by decide +kernel⟩
    change status r (aa++aa)=false
    unfold status at *
    rw [List.foldl_append,h];exact h
  · by_contra n
    have h := Bool.eq_false_iff.mpr n
    apply k (bb++bb) (by decide)
    apply (Workshop.split _ _ _ _).mpr
    refine ⟨?_,by decide +kernel⟩
    change status r (bb++bb)=false
    unfold status at *
    rw [List.foldl_append,h];exact h

theorem cleanReturn (d : Seed) (w : W) :
    physical d release (e++w)=physical d release w := by
  have h : release.a0=false ∧ release.b0=false := ⟨rfl,rfl⟩
  rw [realization,realization,vacant release h,vacant release h,fourth]
theorem sameWork (d : Seed) (r s : Rule) (w : W) :
    (physical d r w).2=(physical d s w).2 := by rw [realization,realization]
end Workshop
