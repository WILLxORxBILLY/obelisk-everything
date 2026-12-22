import Gates

/-!
The shifts and controls on one witness family close under composition.
They use every direction perpendicular to d. No basis, origin on the
witness family, tensor decomposition or finite rank is needed.
-/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {d : W}

abbrev WeylDir (d : W) := {x : W // B.test d x = false}

def weylSum (a c : B.WeylDir d) : B.WeylDir d :=
  ⟨B.join a.val c.val, by rw [B.second,a.property,c.property]; rfl⟩

def weylMate (a : B.WeylDir d) : B.WeylDir d :=
  ⟨B.join a.val d, by rw [B.second,a.property,B.diag]; rfl⟩

/-- W(a,b) = X_a Z_b, acting on the actual witnesses. -/
def weyl (a b : B.WeylDir d) (t : B.Witnesses d) : B.Witnesses d :=
  ⟨_,B.step_closed a.property b.val t.property⟩

/-- Comparison against another witness reads the shift and the control
as two independent summands. -/
theorem weyl_read (a b : B.WeylDir d) (t p : B.Witnesses d) :
    B.test (B.weyl a b t).val p.val =
      ((B.test t.val p.val ^^ B.test a.val p.val) ^^ B.test b.val t.val) := by
  change B.test (B.step d a.val b.val t.val) p.val = _
  rw [B.step_read,p.property,Bool.and_true,B.sym t.val b.val]

private theorem product_bits (x y z u v k : Bool) :
    ((((x ^^ y) ^^ z) ^^ u) ^^ (v ^^ k)) =
    (((x ^^ (u ^^ y)) ^^ (v ^^ z)) ^^ k) := by
  revert x y z u v k
  decide +kernel

/-- Composition adds the two labels, with one possible partner reversal.
The exponent is B(c,b) for the displayed right-to-left order. -/
theorem weyl_mul (a b c e : B.WeylDir d) (t : B.Witnesses d) :
    let u := B.weyl (B.weylSum a c) (B.weylSum b e) t
    B.weyl a b (B.weyl c e t) = if B.test c.val b.val then B.partner d u else u := by
  intro u
  apply Subtype.ext
  apply B.family_separates ⟨t.val,t.property⟩
  intro p hp
  let r : B.Witnesses d := ⟨p,hp⟩
  have mixed : B.test b.val (B.weyl c e t).val =
      (B.test b.val t.val ^^ B.test c.val b.val) := by
    rw [B.sym, B.sym b.val t.val]
    change B.test (B.step d c.val e.val t.val) b.val = _
    rw [B.step_read,b.property,Bool.and_false,Bool.xor_false]
  have read := B.weyl_read a b (B.weyl c e t) r
  rw [B.weyl_read c e t r,mixed,product_bits] at read
  have out := B.weyl_read (B.weylSum a c) (B.weylSum b e) t r
  simp only [weylSum,B.law] at out
  rw [← out] at read
  cases k : B.test c.val b.val
  · rw [k,Bool.xor_false] at read
    exact read
  · rw [k] at read
    change B.test (B.weyl a b (B.weyl c e t)).val p = B.test (B.join u.val d) p
    rw [B.law,hp]
    exact read

private theorem weylSum_comm (a c : B.WeylDir d) : B.weylSum a c = B.weylSum c a := by
  apply Subtype.ext
  apply B.sep
  intro p
  simp only [weylSum,B.law,Bool.xor_comm]

/-- Agreement of the two orders at a single witness decides commutation. -/
theorem weyl_commutes_iff (a b c e : B.WeylDir d) (t : B.Witnesses d) :
    B.weyl a b (B.weyl c e t) = B.weyl c e (B.weyl a b t) ↔
      B.test c.val b.val = B.test a.val e.val := by
  rw [B.weyl_mul,B.weyl_mul,B.weylSum_comm c a,B.weylSum_comm e b]
  cases B.test c.val b.val <;> cases B.test a.val e.val <;>
    simp [B.partner_free,Ne.symm (B.partner_free _)]

theorem weyl_square (a b : B.WeylDir d) (t : B.Witnesses d) :
    B.weyl a b (B.weyl a b t) = if B.test a.val b.val then B.partner d t else t := by
  have zero : B.weyl (B.weylSum a a) (B.weylSum b b) t = t := by
    apply Subtype.ext
    apply B.family_separates ⟨t.val,t.property⟩
    intro p hp
    simpa only [weylSum,B.law,Bool.xor_self,Bool.xor_false] using
      B.weyl_read (B.weylSum a a) (B.weylSum b b) t ⟨p,hp⟩
  rw [B.weyl_mul,zero]

theorem weyl_bijective (a b : B.WeylDir d) :
    Function.Injective (B.weyl a b) ∧ ∀ t, ∃ u, B.weyl a b u = t := by
  have four (t : B.Witnesses d) : B.weyl a b (B.weyl a b (B.weyl a b (B.weyl a b t))) = t := by
    rw [B.weyl_square,B.weyl_square]
    cases B.test a.val b.val <;> simp [B.partner_twice]
  constructor
  · intro t u eq
    exact (four t).symm.trans ((congrArg (fun x => B.weyl a b (B.weyl a b (B.weyl a b x)))
      eq).trans (four u))
  · exact fun t => ⟨_,four t⟩

private theorem witness_ext {t u : B.Witnesses d}
    (h : ∀ p : B.Witnesses d, B.test t.val p.val = B.test u.val p.val) : t = u :=
  Subtype.ext (B.family_separates ⟨t.val,t.property⟩ fun p hp => h ⟨p,hp⟩)

private theorem partner_read (t p : B.Witnesses d) :
    B.test (B.partner d t).val p.val = (B.test t.val p.val ^^ true) := by
  change B.test (B.join t.val d) p.val = _
  rw [B.law,p.property]

/-- Adding d to either label realizes the central partner reversal.
In particular the product above is again a single Weyl permutation. -/
theorem weyl_phase (a b : B.WeylDir d) (t : B.Witnesses d) :
    B.weyl (B.weylMate a) b t = B.partner d (B.weyl a b t) ∧
    B.weyl a (B.weylMate b) t = B.partner d (B.weyl a b t) ∧
    B.weyl a b (B.partner d t) = B.partner d (B.weyl a b t) := by
  refine ⟨?_,?_,?_⟩ <;> apply B.witness_ext <;> intro p <;>
    rw [B.weyl_read,B.partner_read (B.weyl a b t),B.weyl_read a b t p]
  · simp only [weylMate,B.law,show B.test d p.val = true from p.property]
    rw [← Bool.xor_assoc,Bool.xor_right_comm _ true]
  · simp only [weylMate,B.law,show B.test d t.val = true from t.property,Bool.xor_assoc]
  · rw [B.partner_read]
    have e : B.test b.val (B.partner d t).val = B.test b.val t.val := by
      change B.test b.val (B.join t.val d) = _
      rw [B.second,B.sym b.val d,b.property,Bool.xor_false]
    rw [e,Bool.xor_right_comm _ true,Bool.xor_right_comm _ true]

private theorem bit_balance (p x y u v : Bool) :
    ((p ^^ x) ^^ y) = ((p ^^ u) ^^ v) ↔ (x ^^ u) = (y ^^ v) := by
  revert p x y u v
  decide +kernel

private theorem dir_profile (hd : B.Active d) (a c : B.WeylDir d) (k : Bool)
    (h : ∀ p : B.Witnesses d, (B.test a.val p.val ^^ B.test c.val p.val) = k) :
    c = if k then B.weylMate a else a := by
  apply Subtype.ext
  apply B.family_separates hd
  intro p hp
  have r : (B.test a.val p ^^ B.test c.val p) = k := h ⟨p,hp⟩
  unfold Sees at hp
  rw [← r]
  cases i : B.test a.val p <;> cases j : B.test c.val p <;>
    simp [weylMate,B.law,hp,i]

/-- The complete ambiguity is simultaneous addition of d. No origin is
chosen to name either representative of a label modulo d. -/
theorem weyl_eq_iff (hd : B.Active d) (a b c e : B.WeylDir d) :
    (∀ t, B.weyl a b t = B.weyl c e t) ↔
      (c = a ∧ e = b) ∨ (c = B.weylMate a ∧ e = B.weylMate b) := by
  constructor
  · intro same
    have balance (t p : B.Witnesses d) :
        (B.test a.val p.val ^^ B.test c.val p.val) =
        (B.test b.val t.val ^^ B.test e.val t.val) := by
      have h := congrArg (fun u : B.Witnesses d => B.test u.val p.val) (same t)
      simp only [B.weyl_read] at h
      exact (bit_balance _ _ _ _ _).mp h
    obtain ⟨x,hx⟩ := hd
    let r : B.Witnesses d := ⟨x,hx⟩
    let k := B.test b.val r.val ^^ B.test e.val r.val
    have hc := B.dir_profile ⟨x,hx⟩ a c k (balance r)
    have he := B.dir_profile ⟨x,hx⟩ b e k (fun t => (balance t r).symm.trans (balance r r))
    cases i : k <;> rw [i] at hc he
    · exact .inl ⟨hc,he⟩
    · exact .inr ⟨hc,he⟩
  · rintro (⟨rfl,rfl⟩ | ⟨rfl,rfl⟩) t
    · rfl
    · rw [(B.weyl_phase a (B.weylMate b) t).1,(B.weyl_phase a b t).2.1,B.partner_twice]

theorem weylMate_ne (hd : B.Active d) (a : B.WeylDir d) : B.weylMate a ≠ a := by
  obtain ⟨x,hx⟩ := hd
  intro same
  have e := congrArg (fun v : B.WeylDir d => B.test v.val x) same
  simp only [weylMate,B.law,hx,Bool.xor_true] at e
  cases i : B.test a.val x <;> rw [i] at e <;> contradiction

/-- Even among all functions on the witnesses, the only ones commuting
with every Weyl permutation are the identity and partner reversal. -/
theorem weyl_centralizer (hd : B.Active d) (f : B.Witnesses d → B.Witnesses d) :
    (∀ (a b : B.WeylDir d) t, f (B.weyl a b t) = B.weyl a b (f t)) ↔
      (∀ t, f t = t) ∨ (∀ t, f t = B.partner d t) := by
  constructor
  · intro h
    obtain ⟨x,hx⟩ := hd
    let s : B.Witnesses d := ⟨x,hx⟩
    let diff (u : B.Witnesses d) : B.WeylDir d :=
      ⟨B.join s.val u.val,by rw [B.second,s.property,u.property]; rfl⟩
    let zero : B.WeylDir d := diff s
    have silent (p) : B.test zero.val p = false := by
      simp only [zero,diff,B.law,Bool.xor_self]
    have reach (u) : B.weyl (diff u) zero s = u := by
      apply B.witness_ext
      intro p
      rw [B.weyl_read,silent,Bool.xor_false]
      simp only [diff,B.law,← Bool.xor_assoc,Bool.xor_self,Bool.false_xor]
    -- Commuting with translations forces f to be a translation.
    let c := diff (f s)
    have shift (u) : f u = B.weyl c zero u := by
      have comm := (B.weyl_commutes_iff (diff u) zero c zero s).mpr
        (by rw [B.sym c.val zero.val,B.sym (diff u).val zero.val,silent,silent])
      rw [reach u,reach (f s)] at comm
      exact (congrArg f (reach u)).symm.trans ((h _ _ _).trans comm)
    -- Commuting with controls makes the translation's profile constant.
    have constant (p : B.Witnesses d) : B.test c.val p.val = B.test c.val s.val := by
      have eq := h zero (diff p) s
      rw [shift,shift s] at eq
      have bit := (B.weyl_commutes_iff c zero zero (diff p) s).mp eq
      simp only [silent,diff,B.second] at bit
      cases i : B.test c.val p.val <;> cases j : B.test c.val s.val <;>
        rw [i,j] at bit <;> first | rfl | contradiction
    cases bit : B.test c.val s.val
    · left
      intro t
      apply B.witness_ext
      intro p
      rw [shift,B.weyl_read,constant,bit,silent,Bool.xor_false,Bool.xor_false]
    · right
      intro t
      apply B.witness_ext
      intro p
      rw [shift,B.weyl_read,constant,bit,silent,Bool.xor_false,B.partner_read]
  · rintro (id | rev) a b t
    · rw [id,id]
    · rw [rev,rev,(B.weyl_phase a b t).2.2]

end Response.Algebra
#print axioms Response.Algebra.weyl_mul
#print axioms Response.Algebra.weyl_commutes_iff
#print axioms Response.Algebra.weyl_square
#print axioms Response.Algebra.weyl_bijective
#print axioms Response.Algebra.weyl_phase
#print axioms Response.Algebra.weyl_eq_iff
#print axioms Response.Algebra.weylMate_ne
#print axioms Response.Algebra.weyl_centralizer
