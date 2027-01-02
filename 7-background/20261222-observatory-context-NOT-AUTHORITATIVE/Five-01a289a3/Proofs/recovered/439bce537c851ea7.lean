import Common

/-!
# Fixing d selects no nonzero direction, even modulo d

Two flips suffice to move between ungenerated profiles with the same
answers on a finite list of marks. Applied twice, this carries any ordered
comparison pair perpendicular to d to any other. No ambient dimension
bound, choice of coordinates or designated zero is needed.
-/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {s : List W} {d a b x y : W}

/-- Outside the span, agreement on all marked probes suffices for an
automorphism fixing each mark to send x to y. -/
theorem move_off_span (hx : ¬ B.InSpan s x) (hy : ¬ B.InSpan s y)
    (agree : ∀ p ∈ s, B.test p x = B.test p y) :
    ∃ L, B.IsAuto L ∧ (∀ p ∈ s, L p = p) ∧ L x = y := by
  have fix {u : W} (h : B.Silent s u) (p : W) (m : p ∈ s) :
      B.flipAt u p = p := by simp [flipAt,h p m]
  have diff : B.Silent s (B.join x y) := by
    intro p m
    simp [B.second,agree p m]
  cases edge : B.test x y with
  | true => exact ⟨_,B.flip_auto _,fix diff,B.edge_exchange edge⟩
  | false =>
    have closed (v w : W) (hv : B.Silent s v) (hw : B.Silent s w) :
        B.Silent s (B.join v w) := by
      intro p m
      rw [B.second,hv p m,hw p m]
      rfl
    obtain ⟨u,hu,xu,yu⟩ := B.common closed (B.witness_outside hx) (B.witness_outside hy)
    have hit : B.test (B.join x u) y = true := by
      rw [B.law,edge,B.sym u y,yu]; rfl
    have quiet : B.Silent s (B.join (B.join x u) y) := by
      intro p m
      simp [B.second,hu p m,agree p m]
    refine ⟨_,B.both (B.flip_auto u) (B.flip_auto (B.join (B.join x u) y)),?_,?_⟩
    · intro p m
      rw [fix hu p m, fix quiet p m]
    · rw [show B.flipAt u x = B.join x u by simp [flipAt,xu]]
      exact B.edge_exchange hit

/-- Joining d to itself represents zero. -/
theorem outside_single (n0 : a ≠ B.join d d) (nd : a ≠ d) :
    ¬ B.InSpan [d] a := by
  intro span
  have zero (t : W) : B.test (B.join d d) t = false := by simp [B.law]
  apply (show a = B.join d d ∨ a = d → False from fun h => h.elim n0 nd)
  apply span (fun t => t = B.join d d ∨ t = d)
  · exact fun t h => .inl (B.sep _ _ fun p => (h p).trans (zero p).symm)
  · exact fun _ m => .inr (List.mem_singleton.mp m)
  · rintro x y (rfl|rfl) (rfl|rfl)
    · left; apply B.sep; intro t; rw [B.law,zero]; rfl
    · right; apply B.sep; intro t; rw [B.law,zero,Bool.false_xor]
    · right; apply B.sep; intro t; rw [B.law,zero,Bool.xor_false]
    · exact .inl rfl

/-- One flip fixing d carries a to a positively paired direction.
Consequently even the unordered pair {a, a+d} cannot be intrinsic. -/
theorem no_axis (ha : B.test d a = false)
    (n0 : a ≠ B.join d d) (nd : a ≠ d) :
    ∃ L, B.IsAuto L ∧ L d = d ∧ B.test a (L a) = true ∧
      L a ≠ a ∧ L a ≠ B.join a d := by
  obtain ⟨u,hu,au⟩ := B.witness_outside (B.outside_single n0 nd)
  have hit : B.test a (B.flipAt u a) = true := by
    simp [flipAt,au,B.second,B.diag a]
  refine ⟨_,B.flip_auto u,by simp [flipAt,hu d (by simp)],hit,?_,?_⟩
  · intro eq
    rw [eq,B.diag] at hit
    contradiction
  · intro eq
    rw [eq,B.second,B.diag,B.sym a d,ha] at hit
    contradiction

/-- The zero class is the only class fixed by every change of names
preserving the comparison table and d. -/
theorem invariant_axis_iff (ha : B.test d a = false) :
    (∀ L, B.IsAuto L → L d = d → L a = a ∨ L a = B.join a d) ↔
      a = B.join d d ∨ a = d := by
  constructor
  · intro invariant
    by_cases zero : a = B.join d d
    · exact .inl zero
    right
    apply Classical.byContradiction
    intro ne
    obtain ⟨L,h,fix,_,moved,other⟩ := B.no_axis ha zero ne
    exact (invariant L h fix).elim moved other
  · rintro (rfl|rfl) L h fix
    · left; rw [B.respects h,fix]
    · exact .inl fix

/-- Transitivity holds on actual representatives, including the two
representatives of any nonzero class of d-perpendicular modulo d. -/
theorem move_axis (ha : B.test d a = false) (na : a ≠ B.join d d) (ad : a ≠ d)
    (hx : B.test d x = false) (nx : x ≠ B.join d d) (xd : x ≠ d) :
    ∃ L, B.IsAuto L ∧ L d = d ∧ L a = x := by
  obtain ⟨L,h,k,r⟩ := B.move_off_span (B.outside_single na ad) (B.outside_single nx xd)
    (by intro p m; rw [List.mem_singleton.mp m,ha,hx])
  exact ⟨L,h,k d (by simp),r⟩

/-- No choice of an ordered perpendicular comparison pair is privileged.
A second application fixes the first member while moving its partner. -/
theorem move_axes (ha : B.test d a = false) (hb : B.test d b = false)
    (ab : B.test a b = true) (hx : B.test d x = false) (hy : B.test d y = false)
    (xy : B.test x y = true) :
    ∃ L, B.IsAuto L ∧ L d = d ∧ L a = x ∧ L b = y := by
  have off {s : List W} {t u : W} (h : B.Silent s u) (e : B.test t u = true) :
      ¬ B.InSpan s t := fun m => Bool.false_ne_true (((B.double_perp s t).mpr m u h).symm.trans e)
  obtain ⟨L,l,f,g⟩ := B.move_off_span
    (off (s := [d]) (by simpa [Silent] using hb) ab)
    (off (s := [d]) (by simpa [Silent] using hy) xy)
    (by intro p m; rw [List.mem_singleton.mp m,ha,hx])
  have ld := f d (by simp)
  have dLb : B.test d (L b) = false := by rw [← ld,l.2,hb]
  have xLb : B.test x (L b) = true := by rw [← g,l.2,ab]
  have h : B.Silent [d,x] x := by simp [Silent,hx,B.diag x]
  obtain ⟨M,m,j,k⟩ := B.move_off_span
    (off h ((B.sym (L b) x).trans xLb)) (off h ((B.sym y x).trans xy)) (by
      intro p hp
      rcases List.mem_cons.mp hp with rfl|p'
      · rw [dLb,hy]
      · rw [List.mem_singleton.mp p',xLb,xy])
  exact ⟨_,B.both l m,by rw [ld,j d (by simp)],by rw [g,j x (by simp)],k⟩

end Response.Algebra
#print axioms Response.Algebra.move_off_span
#print axioms Response.Algebra.no_axis
#print axioms Response.Algebra.invariant_axis_iff
#print axioms Response.Algebra.move_axis
#print axioms Response.Algebra.move_axes
