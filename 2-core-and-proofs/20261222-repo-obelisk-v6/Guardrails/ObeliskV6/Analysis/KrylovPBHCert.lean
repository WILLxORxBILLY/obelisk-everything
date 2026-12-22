import ObeliskV6.Analysis.KrylovPBHCert

/-! # Guard entries for `ObeliskV6.Analysis.KrylovPBHCert`. See `Guardrails.lean` for the rules. -/

set_option pp.funBinderTypes true
set_option pp.coercions.types true

/-! ## ObeliskV6.Analysis.KrylovPBHCert — `ObeliskV6/Analysis/KrylovPBHCert.lean` -/

/--
info: @[reducible] def ObeliskV6.Analysis.KrylovPBH.Cert.IPoly : Type :=
List ℤ
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.IPoly

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.ev : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly → ℂ → ℂ :=
fun (x : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) (x_1 : ℂ) =>
  List.brecOn (motive := fun (x : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) => ℂ → ℂ) x
    ObeliskV6.Analysis.KrylovPBH.Cert.ev._f x_1
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.ev

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.padd : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly →
  ObeliskV6.Analysis.KrylovPBH.Cert.IPoly → ObeliskV6.Analysis.KrylovPBH.Cert.IPoly :=
fun (x x_1 : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) =>
  List.brecOn (motive := fun (x : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) =>
    ObeliskV6.Analysis.KrylovPBH.Cert.IPoly → ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) x
    ObeliskV6.Analysis.KrylovPBH.Cert.padd._f x_1
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.padd

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.pscale : ℤ →
  ObeliskV6.Analysis.KrylovPBH.Cert.IPoly → ObeliskV6.Analysis.KrylovPBH.Cert.IPoly :=
fun (c : ℤ) (x : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) =>
  List.brecOn x (ObeliskV6.Analysis.KrylovPBH.Cert.pscale._f c)
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.pscale

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.pmul : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly →
  ObeliskV6.Analysis.KrylovPBH.Cert.IPoly → ObeliskV6.Analysis.KrylovPBH.Cert.IPoly :=
fun (x x_1 : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) =>
  List.brecOn (motive := fun (x : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) =>
    ObeliskV6.Analysis.KrylovPBH.Cert.IPoly → ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) x
    ObeliskV6.Analysis.KrylovPBH.Cert.pmul._f x_1
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.pmul

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.psub : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly →
  ObeliskV6.Analysis.KrylovPBH.Cert.IPoly → ObeliskV6.Analysis.KrylovPBH.Cert.IPoly :=
fun (l m : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) =>
  ObeliskV6.Analysis.KrylovPBH.Cert.padd l (ObeliskV6.Analysis.KrylovPBH.Cert.pscale (-1) m)
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.psub

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.isZero : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly → Bool :=
fun (x : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) => List.brecOn x ObeliskV6.Analysis.KrylovPBH.Cert.isZero._f
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.isZero

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.unpack : ℕ → ℕ → ℕ → ObeliskV6.Analysis.KrylovPBH.Cert.IPoly :=
fun (B x x_1 : ℕ) =>
  Nat.brecOn (motive := fun (x : ℕ) => ℕ → ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) x
    (ObeliskV6.Analysis.KrylovPBH.Cert.unpack._f B) x_1
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.unpack

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.ev_nil' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.ev_nil

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.ev_nil (z : ℂ) : ObeliskV6.Analysis.KrylovPBH.Cert.ev [] z = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.ev_nil

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.ev_cons' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.ev_cons

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.ev_cons (a : ℤ) (l : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) (z : ℂ) :
  ObeliskV6.Analysis.KrylovPBH.Cert.ev (a :: l) z = (↑a : ℂ) + z * ObeliskV6.Analysis.KrylovPBH.Cert.ev l z
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.ev_cons

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.ev_padd' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.ev_padd

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.ev_padd (l m : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) (z : ℂ) :
  ObeliskV6.Analysis.KrylovPBH.Cert.ev (ObeliskV6.Analysis.KrylovPBH.Cert.padd l m) z =
    ObeliskV6.Analysis.KrylovPBH.Cert.ev l z + ObeliskV6.Analysis.KrylovPBH.Cert.ev m z
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.ev_padd

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.ev_pscale' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.ev_pscale

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.ev_pscale (c : ℤ) (l : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) (z : ℂ) :
  ObeliskV6.Analysis.KrylovPBH.Cert.ev (ObeliskV6.Analysis.KrylovPBH.Cert.pscale c l) z =
    (↑c : ℂ) * ObeliskV6.Analysis.KrylovPBH.Cert.ev l z
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.ev_pscale

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.ev_pmul' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.ev_pmul

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.ev_pmul (l m : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) (z : ℂ) :
  ObeliskV6.Analysis.KrylovPBH.Cert.ev (ObeliskV6.Analysis.KrylovPBH.Cert.pmul l m) z =
    ObeliskV6.Analysis.KrylovPBH.Cert.ev l z * ObeliskV6.Analysis.KrylovPBH.Cert.ev m z
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.ev_pmul

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.ev_psub' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.ev_psub

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.ev_psub (l m : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) (z : ℂ) :
  ObeliskV6.Analysis.KrylovPBH.Cert.ev (ObeliskV6.Analysis.KrylovPBH.Cert.psub l m) z =
    ObeliskV6.Analysis.KrylovPBH.Cert.ev l z - ObeliskV6.Analysis.KrylovPBH.Cert.ev m z
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.ev_psub

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.ev_of_isZero' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.ev_of_isZero

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.ev_of_isZero (l : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)
  (h : ObeliskV6.Analysis.KrylovPBH.Cert.isZero l = true) (z : ℂ) : ObeliskV6.Analysis.KrylovPBH.Cert.ev l z = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.ev_of_isZero

/--
info: @[reducible] def ObeliskV6.Analysis.KrylovPBH.Cert.Row : Type :=
List ((ℕ × ℕ) × ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.Row

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.rowVal : ObeliskV6.Analysis.KrylovPBH.Cert.Row → ℂ → (ℕ → ℕ → ℂ) → ℂ :=
fun (r : ObeliskV6.Analysis.KrylovPBH.Cert.Row) (lam : ℂ) (x : ℕ → ℕ → ℂ) =>
  (List.map
      (fun (e : (ℕ × ℕ) × ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) =>
        ObeliskV6.Analysis.KrylovPBH.Cert.ev e.2 lam * x e.1.1 e.1.2)
      r).sum
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.rowVal

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.collect : ℕ × ℕ →
  ObeliskV6.Analysis.KrylovPBH.Cert.Row → ObeliskV6.Analysis.KrylovPBH.Cert.IPoly :=
fun (k : ℕ × ℕ) (x : ObeliskV6.Analysis.KrylovPBH.Cert.Row) =>
  List.brecOn x (ObeliskV6.Analysis.KrylovPBH.Cert.collect._f k)
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.collect

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.comb : List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly →
  List ObeliskV6.Analysis.KrylovPBH.Cert.Row → ObeliskV6.Analysis.KrylovPBH.Cert.Row :=
fun (x : List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) (x_1 : List ObeliskV6.Analysis.KrylovPBH.Cert.Row) =>
  List.brecOn (motive := fun (x : List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) =>
    List ObeliskV6.Analysis.KrylovPBH.Cert.Row → ObeliskV6.Analysis.KrylovPBH.Cert.Row) x
    ObeliskV6.Analysis.KrylovPBH.Cert.comb._f x_1
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.comb

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_nil' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_nil

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_nil (lam : ℂ) (x : ℕ → ℕ → ℂ) :
  ObeliskV6.Analysis.KrylovPBH.Cert.rowVal [] lam x = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_nil

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_cons' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_cons

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_cons (e : (ℕ × ℕ) × ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)
  (r : ObeliskV6.Analysis.KrylovPBH.Cert.Row) (lam : ℂ) (x : ℕ → ℕ → ℂ) :
  ObeliskV6.Analysis.KrylovPBH.Cert.rowVal (e :: r) lam x =
    ObeliskV6.Analysis.KrylovPBH.Cert.ev e.2 lam * x e.1.1 e.1.2 + ObeliskV6.Analysis.KrylovPBH.Cert.rowVal r lam x
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_cons

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_append' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_append

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_append (r s : ObeliskV6.Analysis.KrylovPBH.Cert.Row) (lam : ℂ)
  (x : ℕ → ℕ → ℂ) :
  ObeliskV6.Analysis.KrylovPBH.Cert.rowVal (r ++ s) lam x =
    ObeliskV6.Analysis.KrylovPBH.Cert.rowVal r lam x + ObeliskV6.Analysis.KrylovPBH.Cert.rowVal s lam x
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_append

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_scale

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_scale (a : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)
  (r : ObeliskV6.Analysis.KrylovPBH.Cert.Row) (lam : ℂ) (x : ℕ → ℕ → ℂ) :
  ObeliskV6.Analysis.KrylovPBH.Cert.rowVal
      (List.map
        (fun (e : (ℕ × ℕ) × ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) =>
          (e.1, ObeliskV6.Analysis.KrylovPBH.Cert.pmul a e.2))
        r)
      lam x =
    ObeliskV6.Analysis.KrylovPBH.Cert.ev a lam * ObeliskV6.Analysis.KrylovPBH.Cert.rowVal r lam x
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_scale

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_comb_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_comb_eq_zero

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_comb_eq_zero (A : List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)
  (R : List ObeliskV6.Analysis.KrylovPBH.Cert.Row) (lam : ℂ) (x : ℕ → ℕ → ℂ)
  (hR : ∀ r ∈ R, ObeliskV6.Analysis.KrylovPBH.Cert.rowVal r lam x = 0) :
  ObeliskV6.Analysis.KrylovPBH.Cert.rowVal (ObeliskV6.Analysis.KrylovPBH.Cert.comb A R) lam x = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_comb_eq_zero

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_eq_sum_collect' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_eq_sum_collect

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_eq_sum_collect (S : Finset (ℕ × ℕ)) (r : ObeliskV6.Analysis.KrylovPBH.Cert.Row)
  (lam : ℂ) (x : ℕ → ℕ → ℂ) (hr : ∀ e ∈ r, e.1 ∈ S ∨ ObeliskV6.Analysis.KrylovPBH.Cert.isZero e.2 = true) :
  ObeliskV6.Analysis.KrylovPBH.Cert.rowVal r lam x =
    ∑ k ∈ S, ObeliskV6.Analysis.KrylovPBH.Cert.ev (ObeliskV6.Analysis.KrylovPBH.Cert.collect k r) lam * x k.1 k.2
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_eq_sum_collect

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.checkCell : List (ℕ × ℕ) →
  List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly →
    List ObeliskV6.Analysis.KrylovPBH.Cert.Row → ℕ × ℕ → ObeliskV6.Analysis.KrylovPBH.Cert.IPoly → Bool :=
fun (cs : List (ℕ × ℕ)) (A : List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)
    (R : List ObeliskV6.Analysis.KrylovPBH.Cert.Row) (c : ℕ × ℕ) (t : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) =>
  (List.all (ObeliskV6.Analysis.KrylovPBH.Cert.comb A R) fun (e : (ℕ × ℕ) × ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) =>
        decide (e.1 ∈ cs) || ObeliskV6.Analysis.KrylovPBH.Cert.isZero e.2) &&
      decide (c ∈ cs) &&
    cs.all fun (k : ℕ × ℕ) =>
      ObeliskV6.Analysis.KrylovPBH.Cert.isZero
        (ObeliskV6.Analysis.KrylovPBH.Cert.psub
          (ObeliskV6.Analysis.KrylovPBH.Cert.collect k (ObeliskV6.Analysis.KrylovPBH.Cert.comb A R))
          (if k = c then t else []))
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.checkCell

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.checkCell_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.checkCell_sound

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.checkCell_sound (cs : List (ℕ × ℕ)) (A : List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)
  (R : List ObeliskV6.Analysis.KrylovPBH.Cert.Row) (c : ℕ × ℕ) (t : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)
  (h : ObeliskV6.Analysis.KrylovPBH.Cert.checkCell cs A R c t = true) (lam : ℂ) (x : ℕ → ℕ → ℂ)
  (hR : ∀ r ∈ R, ObeliskV6.Analysis.KrylovPBH.Cert.rowVal r lam x = 0) :
  ObeliskV6.Analysis.KrylovPBH.Cert.ev t lam * x c.1 c.2 = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.checkCell_sound

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet : List (ℕ × ℕ) →
  List ObeliskV6.Analysis.KrylovPBH.Cert.Row →
    ObeliskV6.Analysis.KrylovPBH.Cert.IPoly →
      List (ℕ × ℕ) → List (List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) → Bool :=
fun (cs0 : List (ℕ × ℕ)) (R : List ObeliskV6.Analysis.KrylovPBH.Cert.Row) (t : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)
    (x : List (ℕ × ℕ)) (x_1 : List (List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)) =>
  List.brecOn (motive := fun (x : List (ℕ × ℕ)) => List (List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) → Bool) x
    (ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet._f cs0 R t) x_1
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet_sound

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet_sound (cs0 : List (ℕ × ℕ)) (R : List ObeliskV6.Analysis.KrylovPBH.Cert.Row)
  (t : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) (cs : List (ℕ × ℕ))
  (A : List (List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly))
  (h : ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet cs0 R t cs A = true) (lam : ℂ) (x : ℕ → ℕ → ℂ)
  (hR : ∀ r ∈ R, ObeliskV6.Analysis.KrylovPBH.Cert.rowVal r lam x = 0) (c : ℕ × ℕ) :
  c ∈ cs → ObeliskV6.Analysis.KrylovPBH.Cert.ev t lam * x c.1 c.2 = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet_sound

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet_nil' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet_nil

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet_nil (cs0 : List (ℕ × ℕ)) (R : List ObeliskV6.Analysis.KrylovPBH.Cert.Row)
  (t : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) : ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet cs0 R t [] [] = true
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet_nil

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet_cons' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet_cons

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet_cons {cs0 : List (ℕ × ℕ)} {R : List ObeliskV6.Analysis.KrylovPBH.Cert.Row}
  {t : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly} {c : ℕ × ℕ} {cs : List (ℕ × ℕ)}
  {a : List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly} {A : List (List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)}
  (h1 : ObeliskV6.Analysis.KrylovPBH.Cert.checkCell cs0 a R c t = true)
  (h2 : ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet cs0 R t cs A = true) :
  ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet cs0 R t (c :: cs) (a :: A) = true
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet_cons

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.bezCheck : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly →
  ObeliskV6.Analysis.KrylovPBH.Cert.IPoly →
    ObeliskV6.Analysis.KrylovPBH.Cert.IPoly → ObeliskV6.Analysis.KrylovPBH.Cert.IPoly → ℤ → Bool :=
fun (S T fE fI : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) (R : ℤ) =>
  ObeliskV6.Analysis.KrylovPBH.Cert.isZero
    (ObeliskV6.Analysis.KrylovPBH.Cert.psub
      (ObeliskV6.Analysis.KrylovPBH.Cert.padd (ObeliskV6.Analysis.KrylovPBH.Cert.pmul S fE)
        (ObeliskV6.Analysis.KrylovPBH.Cert.pmul T fI))
      [R])
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.bezCheck

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.bezCheck_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.bezCheck_sound

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.bezCheck_sound (S T fE fI : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly) (R : ℤ)
  (h : ObeliskV6.Analysis.KrylovPBH.Cert.bezCheck S T fE fI R = true) (z : ℂ) :
  ObeliskV6.Analysis.KrylovPBH.Cert.ev S z * ObeliskV6.Analysis.KrylovPBH.Cert.ev fE z +
      ObeliskV6.Analysis.KrylovPBH.Cert.ev T z * ObeliskV6.Analysis.KrylovPBH.Cert.ev fI z =
    (↑R : ℂ)
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.bezCheck_sound

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.cells : ℕ → List (ℕ × ℕ) :=
fun (n : ℕ) => List.flatMap (fun (p : ℕ) => List.map (fun (q : ℕ) => (p, q)) (List.range (p + 1))) (List.range n)
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.cells

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.mem_cells' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.mem_cells

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.mem_cells (n p q : ℕ) :
  (p, q) ∈ ObeliskV6.Analysis.KrylovPBH.Cert.cells n ↔ Obelisk.Readings.ConeReductions.inTri n p q
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.mem_cells

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.pencilRow : ℕ →
  ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ObeliskV6.Analysis.KrylovPBH.Cert.Row :=
fun (n p q b u d r l : ℕ) =>
  have cu := if p + 1 < n then 2 * (↑u : ℤ) else 0;
  have cd := if q < p then 2 * (↑d : ℤ) else 0;
  have cr := if q + 1 ≤ p then 2 * (↑r : ℤ) else 0;
  have cl := if 0 < q then 2 * (↑l : ℤ) else 0;
  [((p, q), [cu + cd + cr + cl, if p = q then (↑b : ℤ) else 2 * (↑b : ℤ)]), ((p + 1, q), [-cu]), ((p - 1, q), [-cd]),
    ((p, q + 1), [-cr]), ((p, q - 1), [-cl])]
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.pencilRow

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_pencilRow_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_pencilRow_eq_zero

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_pencilRow_eq_zero (n p q b u d r l : ℕ) (lam : ℂ) (x : ℕ → ℕ → ℂ)
  (e :
    (if p = q then ObeliskV6.Analysis.KrylovPBH.ratHomComplex.toFun (1 / 2) else 1) *
            ObeliskV6.Analysis.KrylovPBH.ratHomComplex.toFun (↑b : ℚ) *
          lam *
        x p q =
      (((if p + 1 < n then ObeliskV6.Analysis.KrylovPBH.ratHomComplex.toFun (↑u : ℚ) * (x (p + 1) q - x p q) else 0) +
            if q < p then ObeliskV6.Analysis.KrylovPBH.ratHomComplex.toFun (↑d : ℚ) * (x (p - 1) q - x p q) else 0) +
          if q + 1 ≤ p then ObeliskV6.Analysis.KrylovPBH.ratHomComplex.toFun (↑r : ℚ) * (x p (q + 1) - x p q) else 0) +
        if 0 < q then ObeliskV6.Analysis.KrylovPBH.ratHomComplex.toFun (↑l : ℚ) * (x p (q - 1) - x p q) else 0) :
  ObeliskV6.Analysis.KrylovPBH.Cert.rowVal (ObeliskV6.Analysis.KrylovPBH.Cert.pencilRow n p q b u d r l) lam x = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.rowVal_pencilRow_eq_zero

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.rowsE : ℕ → List ObeliskV6.Analysis.KrylovPBH.Cert.Row :=
fun (n : ℕ) =>
  List.map
    (fun (c : ℕ × ℕ) =>
      ObeliskV6.Analysis.KrylovPBH.Cert.pencilRow n c.1 c.2 (2 * c.1 + 1) (2 * (c.1 + 1)) (2 * c.1) (2 * c.1 + 1)
        (2 * c.1 + 1))
    (ObeliskV6.Analysis.KrylovPBH.Cert.cells n)
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.rowsE

/--
info: def ObeliskV6.Analysis.KrylovPBH.Cert.rowsI : ℕ → List ObeliskV6.Analysis.KrylovPBH.Cert.Row :=
fun (n : ℕ) =>
  List.map
    (fun (c : ℕ × ℕ) =>
      ObeliskV6.Analysis.KrylovPBH.Cert.pencilRow n c.1 c.2 (2 * c.2 + 1) (2 * c.2 + 1) (2 * c.2 + 1) (2 * (c.2 + 1))
        (2 * c.2))
    (ObeliskV6.Analysis.KrylovPBH.Cert.cells n)
-/
#guard_msgs in
#print ObeliskV6.Analysis.KrylovPBH.Cert.rowsI

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.sheetLE_eig_of_cert' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.sheetLE_eig_of_cert

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.sheetLE_eig_of_cert (n : ℕ) (hn : 1 ≤ n)
  (A : List (List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)) (f : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)
  (hc :
    ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet (ObeliskV6.Analysis.KrylovPBH.Cert.cells n)
        (ObeliskV6.Analysis.KrylovPBH.Cert.rowsE n) (0 :: f) (ObeliskV6.Analysis.KrylovPBH.Cert.cells n) A =
      true)
  (lam : ℂ) (hlam : lam ≠ 0)
  (h :
    Obelisk.Readings.ConeJointPBH.HasSheetEig ObeliskV6.Analysis.KrylovPBH.ratHomComplex n lam
      (Obelisk.Readings.ConeReductions.sheetLEKernel n)) :
  ObeliskV6.Analysis.KrylovPBH.Cert.ev f lam = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.sheetLE_eig_of_cert

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.sheetLIT_eig_of_cert' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.sheetLIT_eig_of_cert

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.sheetLIT_eig_of_cert (n : ℕ) (hn : 1 ≤ n)
  (A : List (List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)) (f : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)
  (hc :
    ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet (ObeliskV6.Analysis.KrylovPBH.Cert.cells n)
        (ObeliskV6.Analysis.KrylovPBH.Cert.rowsI n) (0 :: f) (ObeliskV6.Analysis.KrylovPBH.Cert.cells n) A =
      true)
  (lam : ℂ) (hlam : lam ≠ 0)
  (h :
    Obelisk.Readings.ConeJointPBH.HasSheetEig ObeliskV6.Analysis.KrylovPBH.ratHomComplex n lam
      (Obelisk.Readings.ConeReductions.sheetLITKernel n)) :
  ObeliskV6.Analysis.KrylovPBH.Cert.ev f lam = 0
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.sheetLIT_eig_of_cert

/--
info: 'ObeliskV6.Analysis.KrylovPBH.Cert.sheetsDisjoint_of_cert' depends on axioms: [propext, Classical.choice, Quot.sound]
-/
#guard_msgs in
#print axioms ObeliskV6.Analysis.KrylovPBH.Cert.sheetsDisjoint_of_cert

/--
info: ObeliskV6.Analysis.KrylovPBH.Cert.sheetsDisjoint_of_cert (n : ℕ) (hn : 1 ≤ n)
  (AE AI : List (List ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)) (fE fI S T : ObeliskV6.Analysis.KrylovPBH.Cert.IPoly)
  (R : ℤ)
  (hE :
    ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet (ObeliskV6.Analysis.KrylovPBH.Cert.cells n)
        (ObeliskV6.Analysis.KrylovPBH.Cert.rowsE n) (0 :: fE) (ObeliskV6.Analysis.KrylovPBH.Cert.cells n) AE =
      true)
  (hI :
    ObeliskV6.Analysis.KrylovPBH.Cert.checkSheet (ObeliskV6.Analysis.KrylovPBH.Cert.cells n)
        (ObeliskV6.Analysis.KrylovPBH.Cert.rowsI n) (0 :: fI) (ObeliskV6.Analysis.KrylovPBH.Cert.cells n) AI =
      true)
  (hB : ObeliskV6.Analysis.KrylovPBH.Cert.bezCheck S T fE fI R = true) (hR : R ≠ 0) :
  ObeliskV6.Analysis.KrylovPBH.SheetsDisjoint n
-/
#guard_msgs in
#check ObeliskV6.Analysis.KrylovPBH.Cert.sheetsDisjoint_of_cert
