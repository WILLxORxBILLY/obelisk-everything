import Costs

namespace Origins
set_option maxHeartbeats 1000000
variable {X : Type} (R : X → X → X → Prop)

structure Reversible : Prop where
  swap : ∀ {x y z}, R x y z → R y x z
  turn : ∀ {x y z}, R x y z → R x z y
  distinct : ∀ {x y z}, R x y z → x ≠ y

def Joined (x : X) := ∃ a b, R x a b
def Spans (l : List X) := ∀ t, Generates R (fun z => z ∈ l) t
def Best (l : List X) := Spans R l ∧ ∀ m, Spans R m → l.length ≤ m.length

theorem saturated (S : X → Prop) : Closed R (Generates R S) := by
  intro a b c u v e T k m
  exact k a b c (u T k m) (v T k m) e

/-- If x is needed over a closed D, a live triple must touch D at a partner of x. -/
theorem bridge (h : Reversible R) (D : X → Prop) (d : Closed R D) (x : X)
    (outside : ¬ D x) (used : Joined R x)
    (cover : ∀ S, Closed R S → S x → (∀ z, D z → S z) → ∀ t, S t) :
    ∃ a b, D a ∧ R x a b := by
  apply Classical.byContradiction
  intro none
  have k : Closed R (fun z => z = x ∨ D z) := by
    rintro a b c (rfl|u) (rfl|v) e
    · exact (h.distinct e rfl).elim
    · exact (none ⟨_,_,v,e⟩).elim
    · exact (none ⟨_,_,u,h.swap e⟩).elim
    · exact Or.inr (d _ _ _ u v e)
  obtain ⟨a,b,e⟩ := used
  have all := cover _ k (Or.inl rfl) (fun _ v => Or.inr v)
  exact none ⟨a,b,(all a).resolve_left (Ne.symm (h.distinct e)),e⟩

theorem replace_one (h : Reversible R) {x : X} {l : List X}
    (u : Best R (x::l)) (live : Joined R x) :
    ∃ y, y ≠ x ∧ y ∉ l ∧ x ∉ l ∧ Best R (y::l) := by
  let D := Generates R (fun t => t ∈ l)
  have inc {t : X} (m : t ∈ l) : D t := fun _ _ k => k t m
  have cover (S : X → Prop) (k : Closed R S) (sx : S x) (f : ∀ z, D z → S z) (t : X) : S t := by
    apply u.1 t _ k
    intro z m
    rcases List.mem_cons.mp m with rfl|m
    · exact sx
    · exact f z (inc m)
  have d : Closed R D := saturated R _
  have nx : ¬ D x := by
    intro v
    have bad := u.2 l (cover D d v (fun _ z => z))
    simp at bad
    omega
  obtain ⟨a,b,da,e⟩ := bridge R h D d x nx live cover
  have back := h.turn (h.swap e)
  refine ⟨b,Ne.symm (h.distinct (h.turn e)),fun m => nx (d _ _ _ da (inc m) back),
    fun m => nx (inc m),?_,fun m w => u.2 m w⟩
  intro t S k f
  have pull (z : X) (m : D z) : S z :=
    m S k (fun v i => f v (List.mem_cons_of_mem _ i))
  exact cover S k (k a b x (pull a da) (f _ List.mem_cons_self) back) pull t

theorem can_omit (h : Reversible R) (x : X) (live : Joined R x)
    {g : List X} (w : Best R g) : ∃ l, Best R l ∧ x ∉ l := by
  by_cases e : x ∈ g
  · obtain ⟨a,b,rfl⟩ := List.mem_iff_append.mp e
    have m : Best R (x::(a++b)) := by
      constructor
      · intro t S k f
        apply w.1 t S k
        intro y v
        apply f
        simp only [List.mem_append,List.mem_cons] at v ⊢
        exact v.elim (fun p => .inr (.inl p)) (fun p => p.imp_right Or.inr)
      · intro m u
        have q := w.2 m u
        simp only [List.length_cons,List.length_append] at q ⊢
        omega
    obtain ⟨y,d,_,n,j⟩ := replace_one R h m live
    exact ⟨_,j,fun v => (List.mem_cons.mp v).elim d.symm n⟩
  · exact ⟨g,w,e⟩

theorem unavoidable (h : Reversible R) (x : X) {g : List X} (w : Best R g) :
    (∀ l, Best R l → x ∈ l) ↔ ¬ Joined R x := by
  constructor
  · intro k v
    obtain ⟨l,b,n⟩ := can_omit R h x v w
    exact n (k l b)
  · intro no l b
    exact (rule_forced R x (fun a c e => no ⟨_,_,h.swap (h.turn e)⟩) _).mp (b.1 x)

abbrev World := {l : List X // Best R l}
def origin (w : World R) : X → Prop := fun x => x ∈ w.val
def complete (w : World R) := Generates R (origin R w)

theorem recover_iff_empty (h : Reversible R) (w : World R) :
    Recover (complete R) (origin R) ↔ ¬ ∃ a b c, R a b c := by
  rw [fibre]
  constructor
  · intro dec
    rintro ⟨a,b,c,e⟩
    have all (x : X) (mem : x ∈ w.val) : ¬ Joined R x := by
      apply (unavoidable R h x w.property).mp
      intro l best
      have eq : complete R w = complete R ⟨l,best⟩ := by
        funext t
        exact propext ⟨fun _ => best.1 t, fun _ => w.property.1 t⟩
      exact Eq.mp (congrFun (dec _ _ eq) x) mem
    have cld : Closed R (fun x => ¬ Joined R x) :=
      fun _ _ _ na _ t => (na ⟨_,_,t⟩).elim
    exact w.property.1 a _ cld all ⟨b,c,e⟩
  · intro no u v _
    funext x
    have k := (unavoidable R h x w.property).mpr (fun ⟨a,b,e⟩ => no ⟨x,a,b,e⟩)
    exact propext ⟨fun _ => k _ v.property,fun _ => k _ u.property⟩

/-- In a comparison-only language the triples are reversible without any choice of witness. -/
def Profile (B : X → X → Bool) (x y z : X) :=
  B x y = true ∧ ∀ t, B t z = (B t x ^^ B t y)

theorem profile_reversible (B : X → X → Bool) (sym : ∀ x y, B x y = B y x)
    (ir : ∀ x, B x x = false) : Reversible (Profile B) := by
  constructor
  · rintro x y z ⟨p,q⟩
    exact ⟨(sym y x).trans p,fun t => (q t).trans (Bool.xor_comm _ _)⟩
  · rintro x y z ⟨p,q⟩
    refine ⟨by rw [q,ir,p];rfl,?_⟩
    intro t
    rw [q]
    cases B t x <;> cases B t y <;> rfl
  · rintro x y z ⟨p,_⟩ rfl
    rw [ir] at p
    contradiction

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms saturated
#print axioms bridge
#print axioms replace_one
#print axioms can_omit
#print axioms unavoidable
#print axioms recover_iff_empty
#print axioms profile_reversible
end Origins
