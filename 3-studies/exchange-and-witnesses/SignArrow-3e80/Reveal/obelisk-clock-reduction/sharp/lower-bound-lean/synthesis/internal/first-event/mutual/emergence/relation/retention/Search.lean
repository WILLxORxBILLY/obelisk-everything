open Incidence Interval Partition Persistence
abbrev Rule := ℕ → ℕ → Domain
def history (L R : Rule) (t z : ℕ) := fun i : Fin t => whole (L i.val z) (R i.val z) z
def legal (L R : Rule) :=
  (∀ t z, rooted (L t z) ∧ rooted (R t z) ∧ disjoint (L t z) (R t z) z) ∧
  ∀ t, Return.solve (history L R t) (fun z => (L t z,R t z))
theorem later {P Q : Domain} (p : rooted P) (q : rooted Q) {t z : ℕ}
    (d : disjoint P Q t) (e : t < z) : ¬sees P Q z := by
  rintro ⟨i,j,a,b,_,k⟩
  have := gap p q (by omega) d a b
  omega
theorem indistinguishable {L R : Rule} (h : legal L R) (t : ℕ) :
    ∀ z w, t ≤ z → t ≤ w → history L R t z = history L R t w := by
  induction t with
  | zero => intro z w _ _;funext i;exact Fin.elim0 i
  | succ t ih =>
    intro z w hz hw
    have c := h.2 t
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at c
    obtain ⟨a,b⟩ := Prod.mk.inj (c z t (ih z t (by omega) le_rfl))
    obtain ⟨u,v⟩ := Prod.mk.inj (c w t (ih w t (by omega) le_rfl))
    obtain ⟨p,q,d⟩ := h.1 t t
    funext i
    by_cases j : i.val < t
    · exact congrFun (ih z w (by omega) (by omega)) ⟨i.val,j⟩
    unfold history
    rw [show i.val=t by omega,a,b,u,v,Incidence.fibres]
    exact Or.inr ⟨later p q d hz,later p q d hw⟩
theorem lower {L R : Rule} (h : legal L R) {t n : ℕ}
    (s : Return.solve (history L R t) (fun z => min n z)) : n ≤ t := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at s
  have k := s _ _ (indistinguishable h t t (t+1) le_rfl (by omega))
  omega
def scan (i z : ℕ) := region (↑(min i z : ℕ))
theorem resolves (n : ℕ) : Return.solve (history scan scan n) (fun z => min n z) := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  have k (z w : ℕ) (a : z < n) (b : z < w) (e : history scan scan n z = history scan scan n w) :
      False := by
    have r := congrFun e ⟨z,a⟩
    change Persistence.read (↑(min z z : ℕ)) (↑(min z z : ℕ)) z = Persistence.read (↑(min z w : ℕ)) (↑(min z w : ℕ)) w at r
    rw [min_self,min_eq_left b.le,labels] at r
    unfold label cap Boundary.read at r;omega
  intro z w e
  by_cases a : z < n ∧ z < w
  · exact (k z w a.1 a.2 e).elim
  by_cases b : w < n ∧ w < z
  · exact (k w z b.1 b.2 e.symm).elim
  omega
theorem causal : legal scan scan := by
  constructor
  · intro t z
    have r : rooted (scan t z) := (outward (a:=↑(min t z)) (by omega)).1
    refine ⟨r,r,?_⟩
    intro i j a b;unfold scan region at a b;omega
  · intro t
    have k := resolves t
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at k ⊢
    intro z w e
    unfold scan;rw [k z w e]
theorem exactTime (n t : ℕ) :
    (∃ L R, legal L R ∧ Return.solve (history L R t) (fun z => min n z)) ↔ n ≤ t := by
  constructor
  · rintro ⟨_,_,h,s⟩;exact lower h s
  · intro u
    refine ⟨scan,scan,causal,?_⟩
    have h := resolves t
    rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres] at h ⊢
    intro z w e;have := h z w e;omega
