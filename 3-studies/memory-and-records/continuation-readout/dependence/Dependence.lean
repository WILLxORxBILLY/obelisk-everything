import Third
namespace Dependence
open Third
set_option autoImplicit false
variable {X : Type} {B : X → X → Bool}
-- No function, arithmetic, witness identity or schedule is specified.
def follows (B : X → X → Bool) (a b c : X) :=
  ∀ x y, B a x = B a y → B b x = B b y → B c x = B c y
def varies (B : X → X → Bool) (a c : X) :=
  ∃ x y, B a x = B a y ∧ B c x ≠ B c y
def joint (B : X → X → Bool) (a b c : X) :=
  follows B a b c ∧ varies B a c ∧ varies B b c
def inter (B : X → X → Bool) := ∀ a b, B a b = true → ∃ c, joint B a b c
def good (B : X → X → Bool) (a b : X) := ∃ c, sum B a b c
def meet (B : X → X → Bool) (a b c : X) := ∀ x, B c x = (B a x && B b x)
def cover (B : X → X → Bool) (a b : X) :=
  ∀ x, B a x = false → B b x = true

theorem fibre (a b c : X) : joint B a b c ↔
    Rec (fun x => (B a x,B b x)) (B c) ∧ ¬ Rec (B a) (B c) ∧ ¬ Rec (B b) (B c) := by
  have one (z : X) : varies B z c ↔ ¬ Rec (B z) (B c) := by
    unfold Rec
    rw [Obelisk.recovery_iff_constant_on_fibres]
    constructor
    · rintro ⟨x,y,e,n⟩ h
      exact n (h _ _ e)
    · intro h
      apply Classical.byContradiction
      intro n
      exact h fun x y e => Classical.byContradiction fun ne => n ⟨x,y,e,ne⟩
  unfold joint
  rw [one,one]
  unfold Rec
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x => (B a x,B b x)) (B c)]
  simp only [Prod.mk.injEq,follows,and_imp]
theorem flip {a b c : X} (j : joint B a b c) : joint B b a c :=
  ⟨fun x y e f => j.1 x y f e,j.2.2,j.2.1⟩


theorem side {a b c : X} (j : joint B a b c) (u : Bool)
    (h : ∀ x, B a x ≠ u → B b x = u) :
    (∃ z, B a z = u ∧ B b z = u) ∧
    ∀ z w, B a z = u → B a w = u → B b z ≠ B b w → B c z ≠ B c w := by
  obtain ⟨x,y,e,n⟩ := j.2.1
  have ne : B b x ≠ B b y := fun f => n (j.1 x y e f)
  have ax : B a x = u := Classical.byContradiction fun m =>
    ne ((h x m).trans (h y (fun l => m (e.trans l))).symm)
  have ay := e.symm.trans ax
  constructor
  · by_cases k : B b x = u
    · exact ⟨x,ax,k⟩
    · exact ⟨y,ay,by cases u <;> cases i : B b x <;> cases r : B b y <;> simp_all⟩
  intro z w az aw d
  have alt : (B b x = B b z ∧ B b y = B b w) ∨ (B b x = B b w ∧ B b y = B b z) := by
    revert ne d
    generalize B b x = i; generalize B b y = k; generalize B b z = l; generalize B b w = m
    cases i <;> cases k <;> cases l <;> cases m <;> decide
  rcases alt with ⟨i,k⟩|⟨i,k⟩
  · rwa [j.1 x z (ax.trans az.symm) i,j.1 y w (ay.trans aw.symm) k] at n
  · rw [j.1 x w (ax.trans aw.symm) i,j.1 y z (ay.trans az.symm) k] at n
    exact Ne.symm n

theorem yes {t : Bool} (h : t ≠ false) : t = true := by cases t <;> simp_all
theorem no {t : Bool} (h : t ≠ true) : t = false := by cases t <;> simp_all

theorem common (T : Table B) (I : inter B) {a b : X} (e : B a b = true) :
    ∃ x, B a x = true ∧ B b x = true := by
  obtain ⟨c,j⟩ := I a b e
  apply Classical.byContradiction
  intro n
  have h : ∀ x, B a x ≠ false → B b x = false := fun x g =>
    Bool.eq_false_iff.mpr (fun k => n ⟨x,yes g,k⟩)
  have k : ∀ x, B b x ≠ false → B a x = false := fun x g =>
    Bool.eq_false_iff.mpr (fun l => n ⟨x,l,yes g⟩)
  obtain ⟨⟨z,az,bz⟩,f⟩ := side j false h
  have u := f z a az (T.diag a) (by rw [bz,T.sym b a,e]; decide)
  have v := (side (flip j) false k).2 z b bz (T.diag b) (by rw [az,e]; decide)
  rw [T.sym c a] at u
  rw [T.sym c b] at v
  have same : B a c = B b c := by
    cases r : B c z <;> cases s : B a c <;> cases t : B b c <;> simp_all
  have bc : B b c ≠ false := by
    intro r
    have l := j.1 c z (same.trans (r.trans az.symm)) (r.trans bz.symm)
    rw [T.diag] at l
    exact u (l.symm.trans (r.symm.trans same.symm))
  have ht := yes bc
  exact n ⟨c,same.trans ht,ht⟩

theorem symcover {a b : X} (h : cover B a b) : cover B b a :=
  fun x e => yes (fun f => by rw [h x f] at e; contradiction)

theorem covered (T : Table B) (I : inter B) {a b : X} (e : B a b = true)
    (h : cover B a b) : good B a b := by
  obtain ⟨c,j⟩ := I a b e
  obtain ⟨⟨z,az,bz⟩,f⟩ := side j true (fun x m => h x (no m))
  have g := (side (flip j) true (fun x m => symcover h x (no m))).2
  have u := f z b az e (by rw [bz,T.diag]; decide)
  have v := g z a bz ((T.sym b a).trans e) (by rw [az,T.diag]; decide)
  rw [T.sym c b] at u
  rw [T.sym c a] at v
  have ac : B a c = true := yes (fun s => by
    have t := h c s
    cases r : B c z <;> simp_all)
  have bc : B b c = true := by cases r : B c z <;> cases t : B b c <;> simp_all
  refine ⟨c,fun x => ?_⟩
  cases r : B a x <;> cases t : B b x
  · rw [h x r] at t; contradiction
  · rw [j.1 x a (r.trans (T.diag a).symm) (by rw [t,T.sym b a,e]),T.sym c a,ac]; rfl
  · rw [j.1 x b (r.trans e.symm) (t.trans (T.diag b).symm),T.sym c b,bc]; rfl
  · rw [j.1 x c (r.trans ac.symm) (t.trans bc.symm),T.diag]; rfl

theorem exchangeGood {a b : X} (h : good B a b) : good B b a := by
  obtain ⟨c,s⟩ := h
  exact ⟨c,fun p => by rw [s,Bool.xor_comm]⟩

-- If 00 would activate c, the pairs a,c and b,c admit no 00.
theorem triangle (T : Table B) (I : inter B) {a b c : X} (ab : B a b = true)
    (ac : B a c = true) (bc : B b c = true) (f : follows B a b c) : good B a b := by
  by_cases h : ∀ x, B a x = false → B b x = false → B c x = false
  · refine ⟨c,fun x => ?_⟩
    cases r : B a x <;> cases t : B b x
    · exact h x r t
    · rw [f x a (r.trans (T.diag a).symm) (by rw [t,T.sym b a,ab]),T.sym c a,ac]; rfl
    · rw [f x b (r.trans ab.symm) (t.trans (T.diag b).symm),T.sym c b,bc]; rfl
    · rw [f x c (r.trans ac.symm) (t.trans bc.symm),T.diag]; rfl
  have on : ∀ p, B a p = false → B b p = false → B c p = true := by
    intro p x y
    exact yes fun z => h fun w i k => (f w p (i.trans x.symm) (k.trans y.symm)).trans z
  have ca : cover B a c := by
    intro p x
    cases y : B b p
    · exact on p x y
    · rw [f p a (x.trans (T.diag a).symm) (by rw [y,T.sym b a,ab]),T.sym c a,ac]
  have cb : cover B b c := by
    intro p y
    cases x : B a p
    · exact on p x y
    · rw [f p b (x.trans ab.symm) (y.trans (T.diag b).symm),T.sym c b,bc]
  obtain ⟨d,hd⟩ := covered T I ac ca
  obtain ⟨e,he⟩ := covered T I bc cb
  have de : B d e = true := by
    rw [hd,T.sym a e,T.sym c e,he,he,T.sym b a,T.sym c a,ab,ac,bc,T.diag];rfl
  have hh : cover B d e := by
    intro p dp
    rw [hd] at dp
    rw [he]
    cases x : B a p <;> cases y : B b p
    · rw [on p x y];rfl
    · rw [ca p x] at dp; rw [x] at dp; contradiction
    · rw [cb p y];rfl
    · rw [f p c (x.trans ac.symm) (y.trans bc.symm),T.diag] at dp
      rw [x] at dp; contradiction
  obtain ⟨w,hw⟩ := covered T I de hh
  refine ⟨w,fun p => ?_⟩
  rw [hw,hd,he]
  cases B a p <;> cases B b p <;> cases B c p <;> rfl

theorem feedback (T : Table B) (I : inter B) {a b c : X} (ab : B a b = true)
    (ac : B a c = true) (j : joint B a b c) : good B a b := by
  cases bc : B b c with
  | true => exact triangle T I ab ac bc j.1
  | false =>
    obtain ⟨w,aw,cw⟩ := common T I ac
    have bw : B b w = true := by
      apply yes
      intro m
      have eq := j.1 w b (aw.trans ab.symm) (m.trans (T.diag b).symm)
      rw [cw,T.sym c b,bc] at eq; contradiction
    have h : cover B a c := by
      intro p ap
      cases bp : B b p
      · apply yes
        intro cp
        have one : ∀ u, B c u = B b u := by
          intro u
          cases x : B a u <;> cases y : B b u
          · exact (j.1 u p (x.trans ap.symm) (y.trans bp.symm)).trans cp
          · rw [j.1 u a (x.trans (T.diag a).symm) (by rw [y,T.sym b a,ab]),T.sym c a,ac]
          · rw [j.1 u b (x.trans ab.symm) (y.trans (T.diag b).symm),T.sym c b,bc]
          · exact (j.1 u w (x.trans aw.symm) (y.trans bw.symm)).trans cw
        obtain ⟨u,v,e,n⟩ := j.2.2
        exact n ((one u).trans (e.trans (one v).symm))
      · rw [j.1 p a (ap.trans (T.diag a).symm) (by rw [bp,T.sym b a,ab]),T.sym c a,ac]
    obtain ⟨d,hd⟩ := covered T I ac h
    have ad : B a d = true := by rw [T.sym,hd,T.diag,T.sym c a,ac];rfl
    have bd : B b d = true := by rw [T.sym,hd,ab,T.sym c b,bc];rfl
    exact triangle T I ab ad bd (fun x y u v => by rw [hd,hd,u,j.1 x y u v])

theorem alternative (T : Table B) (I : inter B) {a b : X} (ab : B a b = true)
    (bad : ¬ good B a b) : ∃ c, meet B a b c ∧ ∃ p, B c p = true := by
  obtain ⟨c,j⟩ := I a b ab
  have ac := no (fun h => bad (feedback T I ab h j))
  have bc := no (fun h => bad (exchangeGood (feedback T I ((T.sym b a).trans ab) h (flip j))))
  obtain ⟨p,q,_,n⟩ := j.2.1
  have ex : ∃ t, B c t = true := by
    cases k : B c p
    · exact ⟨q,yes (fun h => n (k.trans h.symm))⟩
    · exact ⟨p,k⟩
  have off : ∀ x, B c x = true → B a x = true ∧ B b x = true := by
    intro x cx
    cases ax : B a x <;> cases bx : B b x
    · rw [j.1 x c (ax.trans ac.symm) (bx.trans bc.symm),T.diag] at cx; contradiction
    · rw [j.1 x a (ax.trans (T.diag a).symm) (by rw [bx,T.sym b a,ab]),T.sym c a,ac] at cx; contradiction
    · rw [j.1 x b (ax.trans ab.symm) (bx.trans (T.diag b).symm),T.sym c b,bc] at cx; contradiction
    · exact ⟨rfl,rfl⟩
  refine ⟨c,?_,ex⟩
  obtain ⟨t,h⟩ := ex
  obtain ⟨at',bt⟩ := off t h
  intro x
  cases ax : B a x <;> cases bx : B b x
  · exact no fun cx => by have g := (off x cx).1; rw [ax] at g; contradiction
  · exact no fun cx => by have g := (off x cx).1; rw [ax] at g; contradiction
  · exact no fun cx => by have g := (off x cx).2; rw [bx] at g; contradiction
  · exact (j.1 x t (ax.trans at'.symm) (bx.trans bt.symm)).trans h

theorem badFlip {a b : X} (h : ¬ good B a b) : ¬ good B b a :=
  fun f => h (exchangeGood f)
theorem spread (T : Table B) (I : inter B) {a b p : X} (ab : B a b = true)
    (bad : ¬ good B a b) (ap : B a p = true) (bp : B b p = true) :
    ¬ good B a p := by
  obtain ⟨c,m,_⟩ := alternative T I ab bad
  rintro ⟨z,s⟩
  have ac : B a c = false := by rw [T.sym,m,T.diag];rfl
  have pc : B p c = true := by rw [T.sym,m,ap,bp];rfl
  have cz : B c z = true := by rw [T.sym,s,ac,pc];rfl
  have bz : B b z = false := by rw [T.sym,s,ab,T.sym p b,bp];rfl
  rw [m,bz,Bool.and_false] at cz; contradiction

def below (B : X → X → Bool) (c a : X) :=
  (∀ z, B c z = true → B a z = true) ∧ (∃ z, B a z = true ∧ B c z = false)

theorem descend (T : Table B) (I : inter B) {a b : X} (ab : B a b = true)
    (bad : ¬ good B a b) : ∃ c p, below B c a ∧ B c p = true ∧ ¬ good B c p := by
  obtain ⟨c,m,p,cp⟩ := alternative T I ab bad
  have on (x : X) (e : B c x = true) : B a x = true ∧ B b x = true := by
    rw [m] at e; exact Bool.and_eq_true_iff.mp e
  obtain ⟨ap,bp⟩ := on p cp
  have apBad := spread T I ab bad ap bp
  refine ⟨c,p,⟨fun x e => (on x e).1, b, ab, by rw [m,T.diag,Bool.and_false]⟩,cp,?_⟩
  rintro ⟨w,s⟩
  have cw : B c w = true := by rw [T.sym,s,T.diag,T.sym p c,cp];rfl
  have pw : B p w = true := by rw [T.sym,s,T.diag,cp];rfl
  have aw := (on w cw).1
  have pwBad := spread T I ((T.sym p a).trans ap) (badFlip apBad) pw aw
  have pcBad := spread T I pw pwBad ((T.sym p c).trans cp) ((T.sym w c).trans cw)
  exact badFlip pcBad ⟨w,s⟩

theorem grounded (T : Table B) (I : inter B) (wf : WellFounded (below B)) :
    closed B := by
  intro a
  refine wf.induction a (C := fun x => ∀ b, B x b = true → good B x b) ?_
  intro x ih b e
  apply Classical.byContradiction
  intro n
  obtain ⟨c,p,sm,l,bad⟩ := descend T I e n
  exact bad (ih c sm p l)

theorem smaller {a c : X} (h : below B c a) (l : List X) (all : ∀ x, x ∈ l) :
    l.countP (B c) < l.countP (B a) := by
  have weak (s : List X) : s.countP (B c) ≤ s.countP (B a) := by
    induction s with
    | nil => exact Nat.le_refl _
    | cons x xs ih =>
      rw [List.countP_cons,List.countP_cons]
      have imp := h.1 x
      split <;> split <;> first | omega | contradiction | (exfalso; solve_by_elim)
  obtain ⟨z,p,q⟩ := h.2
  have mem := all z
  clear all
  induction l with
  | nil => contradiction
  | cons x xs ih =>
    rw [List.countP_cons,List.countP_cons]
    rcases List.mem_cons.mp mem with e | e
    · subst x
      simp only [p,q,ite_true,Bool.false_eq_true,ite_false]
      have := weak xs
      omega
    · have := ih e
      have imp := h.1 x
      split <;> split <;> first | omega | contradiction | (exfalso; solve_by_elim)

theorem finiteClosure (T : Table B) (I : inter B) (l : List X) (all : ∀ x, x ∈ l) :
    closed B := by
  have step : ∀ n : Nat, ∀ a, l.countP (B a) < n → ∀ b, B a b = true → good B a b := by
    intro n
    induction n with
    | zero => intro a h; omega
    | succ n ih =>
      intro a h b e
      apply Classical.byContradiction
      intro bad
      obtain ⟨c,p,sm,cp,nc⟩ := descend T I e bad
      have := smaller sm l all
      exact nc (ih c (by omega) p cp)
  intro a
  exact step _ a (Nat.lt_succ_self _)

theorem necessary (T : Table B) (C : closed B) : inter B := by
  intro a b ab
  obtain ⟨c,h⟩ := C a b ab
  have ac : B a c = true := by rw [T.sym,h,T.diag,T.sym b a,ab];rfl
  have bc : B b c = true := by rw [T.sym,h,T.diag,ab];rfl
  refine ⟨c,fun x y u v => by rw [h,h,u,v],⟨b,c,ab.trans ac.symm,?_⟩,⟨a,c,?_,?_⟩⟩
  · rw [T.sym c b,bc,T.diag]; decide
  · rw [T.sym b a,ab,bc]
  · rw [T.sym c a,ac,T.diag]; decide

theorem finite_iff (T : Table B) (l : List X) (all : ∀ x, x ∈ l) :
    inter B ↔ ∀ a, exposed B a ∧ critical B a :=
  ⟨fun I => (characterization T).mp (finiteClosure T I l all),
   fun h => necessary T ((characterization T).mpr h)⟩

theorem repair (T : Table B) (I : inter B) (l : List X) (all : ∀ x, x ∈ l)
    (a : X) (liveA : active B a) :
    (¬ Rec (quiet B a) id) ∧ (∀ p, B a p = true → Rec (repaired B a p) id) ∧
    (∀ p, B a p = false → ¬ Rec (repaired B a p) id) := by
  obtain ⟨m,f,t⟩ := (actionCriterion T).mp (finiteClosure T I l all) _ liveA
  exact minimum t m

-- In arbitrary cardinality, require one consequence that feeds back on at least one parent.
def reciprocal (B : X → X → Bool) :=
  ∀ a b, B a b = true → ∃ c, joint B a b c ∧ (B a c = true ∨ B b c = true)
theorem any_iff (T : Table B) :
    reciprocal B ↔ ∀ a, exposed B a ∧ critical B a := by
  constructor
  · intro h
    have I : inter B := by
      intro a b e
      obtain ⟨c,j,_⟩ := h a b e
      exact ⟨c,j⟩
    apply (characterization T).mp
    intro a b e
    obtain ⟨c,j,ac|bc⟩ := h a b e
    · exact feedback T I e ac j
    · exact exchangeGood (feedback T I ((T.sym b a).trans e) bc (flip j))
  · intro h a b e
    -- Use the positive disagreement representative for the return edge.
    obtain ⟨w,s⟩ := (characterization T).mpr h a b e
    have aw : B a w = true := by rw [T.sym,s,T.diag,T.sym b a,e];rfl
    have bw : B b w = true := by rw [T.sym,s,T.diag,e];rfl
    refine ⟨w,⟨fun x y u v => by rw [s,s,u,v],⟨b,w,e.trans aw.symm,?_⟩,⟨a,w,?_,?_⟩⟩,Or.inl aw⟩
    · rw [T.sym w b,bw,T.diag]; decide
    · rw [T.sym b a,e,bw]
    · rw [T.sym w a,aw,T.diag]; decide

#print axioms fibre
#print axioms common
#print axioms feedback
#print axioms alternative
#print axioms descend
#print axioms grounded
#print axioms finite_iff
#print axioms any_iff
#print axioms repair
end Dependence

namespace Counter
open Third Dependence
set_option autoImplicit false

-- Every row requires all the others, even though no reacting pair has a joint consequence.
namespace Four
def cmp (i j : Fin 4) := i != j
def rest (a t : Fin 4) := fun i : Fin 4 => (i != a && cmp i t)
def dropTwo (a b t : Fin 4) := fun i : Fin 4 => (i != b && rest a t i)
theorem tab : Table cmp := by
  refine ⟨by decide +kernel,by decide +kernel,?_⟩
  intro i j h
  simpa [cmp] using h j
theorem dependence (a : Fin 4) :
    Rec (rest a) (cmp a) ∧ ∀ b, a ≠ b → ¬ Rec (dropTwo a b) (cmp a) := by
  constructor
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    have cert : ∀ u x y : Fin 4, (∀ i, rest u x i = rest u y i) → cmp u x = cmp u y := by decide +kernel
    exact fun x y h => cert a x y (congrFun h)
  · intro b ne ok
    have cert : ∀ x y : Fin 4, x ≠ y → (∀ i, dropTwo x y x i = dropTwo x y y i) ∧ cmp x x ≠ cmp x y := by
      decide +kernel
    obtain ⟨eq,n⟩ := cert a b ne
    exact n ((Obelisk.recovery_iff_constant_on_fibres _ _).mp ok a b (funext eq))
theorem failure : ¬ Rec (repaired cmp 0 1) id := by
  intro h
  exact (by decide : (2 : Fin 4) ≠ 3)
    ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h 2 3
      (Prod.ext (agree.mpr (by decide +kernel)) rfl))
theorem two : Rec (fun x : Fin 4 => (quiet cmp 0 x,cmp 1 x,cmp 2 x)) id := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  have cert : ∀ x y : Fin 4, cmp x 0 = cmp y 0 → cmp 1 x = cmp 1 y → cmp 2 x = cmp 2 y → x = y :=
    by decide +kernel
  intro x y h
  obtain ⟨q,z⟩ := Prod.mk.inj h
  exact cert x y (agree.mp q 0 rfl) (Prod.mk.inj z).1 (Prod.mk.inj z).2
end Four

namespace Infinite
open Classical
noncomputable section
def Mark := {s : Nat → Prop // (∃ n, s n) ∧ ∃ m, ∀ n, s n → n < m}
def atN (n : Nat) : Mark := ⟨fun k => k = n, ⟨n,rfl⟩, n+1, fun _ e => by subst_vars; omega⟩
def join (a b : Mark) : Mark := ⟨fun n => a.val n ∨ b.val n,by
  obtain ⟨x,hx⟩ := a.property.1
  obtain ⟨u,hu⟩ := a.property.2
  obtain ⟨v,hv⟩ := b.property.2
  refine ⟨⟨x,Or.inl hx⟩,u+v,?_⟩
  rintro k (h|h)
  · have := hu k h; omega
  · have := hv k h; omega⟩
def D (a b : Mark) : Bool := decide (∀ n, a.val n → ¬ b.val n)

theorem dis {a b : Mark} : D a b = true ↔ ∀ n, a.val n → ¬ b.val n := by simp [D]
theorem at_iff (a : Mark) (n : Nat) : D a (atN n) = true ↔ ¬ a.val n := by
  rw [dis]
  exact ⟨fun h u => h n u rfl, fun h k hk (e : k = n) => h (e ▸ hk)⟩
theorem tab : Table D := by
  constructor
  · intro a b
    apply Bool.eq_iff_iff.mpr
    rw [dis,dis]
    exact ⟨fun h n y x => h n x y, fun h n y x => h n x y⟩
  · intro a
    obtain ⟨n,u⟩ := a.property.1
    exact no fun h => dis.mp h n u u
  · intro a b h
    apply Subtype.ext
    funext n
    apply propext
    have k := h (atN n)
    exact ⟨fun u => byContradiction fun v => (at_iff a n).mp (k.trans ((at_iff b n).mpr v)) u,
      fun u => byContradiction fun v => (at_iff b n).mp (k.symm.trans ((at_iff a n).mpr v)) u⟩

theorem law (a b x : Mark) : D (join a b) x = (D a x && D b x) := by
  apply Bool.eq_iff_iff.mpr
  rw [Bool.and_eq_true_iff,dis,dis,dis]
  exact ⟨fun h => ⟨fun n u => h n (Or.inl u),fun n u => h n (Or.inr u)⟩,
    fun ⟨f,g⟩ n e => Or.elim e (f n) (g n)⟩

theorem jointAll : inter D := by
  intro a b ab
  obtain ⟨m,h⟩ := (join a b).property.2
  have fresh := (at_iff (join a b) m).mpr (fun e => (Nat.lt_irrefl m) (h m e))
  have both := fresh
  rw [law,Bool.and_eq_true_iff] at both
  refine ⟨join a b,fun x y f g => by rw [law,law,f,g],
    ⟨b,atN m,ab.trans both.1.symm,?_⟩,⟨a,atN m,((tab.sym b a).trans ab).trans both.2.symm,?_⟩⟩
  · rw [fresh,law,tab.diag,Bool.and_false];decide
  · rw [fresh,law,tab.diag,Bool.false_and];decide

-- Even finitely many restored comparisons cannot identify a target containing a.
theorem outside (l : List Mark) : ∃ m, ∀ n, m ≤ n → ∀ p ∈ l, ¬ p.val n := by
  induction l with
  | nil => exact ⟨0, by simp⟩
  | cons x xs ih =>
    obtain ⟨k,h⟩ := ih
    obtain ⟨u,g⟩ := x.property.2
    refine ⟨k+u,fun n le p mem => ?_⟩
    rcases List.mem_cons.mp mem with e | e
    · subst p
      exact fun a => by have := g n a; omega
    · exact h n (by omega) p e

theorem noFinite (a : Mark) (l : List Mark) :
    ¬ Rec (fun x => (quiet D a x,l.map (D x))) id := by
  obtain ⟨m,h⟩ := outside (a::l)
  have z : D a (atN m) = true := (at_iff a m).mpr (h m (Nat.le_refl m) a (by simp))
  have diff : a ≠ join a (atN m) := by
    intro eq
    have q : D (join a (atN m)) (atN m) = false := by rw [law,tab.diag,Bool.and_false]
    rw [← eq,z] at q
    contradiction
  intro ok
  apply diff
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok a (join a (atN m))
  apply Prod.ext
  · apply agree.mpr
    intro p e
    rw [law,e,Bool.false_and]
  · apply List.map_congr_left
    intro p mem
    rw [law,tab.sym (atN m) p,(at_iff p m).mpr (h m (Nat.le_refl m) p (by simp [mem])),Bool.and_true]

theorem failure (a p : Mark) : ¬ Rec (repaired D a p) id := by
  intro ok
  apply noFinite a [p]
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y eq
  have h := Prod.mk.inj eq
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mp ok
  exact Prod.ext h.1 (by simpa [repaired] using h.2)
end
end Infinite
#print axioms Four.dependence
#print axioms Four.failure
#print axioms Four.two
#print axioms Infinite.tab
#print axioms Infinite.jointAll
#print axioms Infinite.noFinite
#print axioms Infinite.failure
end Counter

namespace Dependence
open Third
set_option autoImplicit false
variable {X : Type} {B : X → X → Bool}
theorem rigidity (T : Table B) (C : closed B) {a b c : X} (e : B a b = true)
    (j : joint B a b c) : sum B a b c := by
  have off (p : X) (r : B a p = false) (s : B b p = false) : B c p = false := by
    apply no
    intro cp
    obtain ⟨q,h⟩ := C c p cp
    have aq : B a q = B a c := by rw [T.sym,h,T.sym p a,r,T.sym c a,Bool.xor_false]
    have bq : B b q = B b c := by rw [T.sym,h,T.sym p b,s,T.sym c b,Bool.xor_false]
    have cq := j.1 q c aq bq
    rw [T.sym c q,h,T.diag,T.sym p c,cp] at cq
    contradiction
  obtain ⟨d,h⟩ := C a b e
  have ad : B a d = true := by rw [T.sym,h,T.diag,T.sym b a,e];rfl
  have bd : B b d = true := by rw [T.sym,h,T.diag,e];rfl
  have formula (p : X) : B c p =
      ((B c b && B a p) ^^ (B c a && B b p)) := by
    cases r : B a p <;> cases s : B b p
    · rw [off p r s,Bool.and_false,Bool.and_false];rfl
    · rw [j.1 p a (r.trans (T.diag a).symm) (by rw [s,T.sym b a,e]),Bool.and_false,Bool.and_true,Bool.false_xor]
    · rw [j.1 p b (r.trans e.symm) (s.trans (T.diag b).symm),Bool.and_false,Bool.and_true,Bool.xor_false]
    · rw [j.1 p d (r.trans ad.symm) (s.trans bd.symm),T.sym c d,h,T.sym a c,T.sym b c,Bool.and_true,Bool.and_true,Bool.xor_comm]
  have ca : B c a = true := by
    obtain ⟨x,y,t,n⟩ := j.2.1
    exact yes fun z => n (by rw [formula x,formula y,t,z];simp)
  have cb : B c b = true := by
    obtain ⟨x,y,t,n⟩ := j.2.2
    exact yes fun z => n (by rw [formula x,formula y,t,z];simp)
  intro p
  rw [formula,ca,cb,Bool.true_and,Bool.true_and]

theorem exactOutput (T : Table B) (I : inter B) (l : List X) (all : ∀ x, x ∈ l)
    {a b : X} (e : B a b = true) :
    ∃ c, joint B a b c ∧ sum B a b c ∧ ∀ d, joint B a b d → d = c := by
  obtain ⟨c,j⟩ := I a b e
  have C := finiteClosure T I l all
  have h := rigidity T C e j
  exact ⟨c,j,h,fun d k => T.sep d c (fun p => (rigidity T C e k p).trans (h p).symm)⟩
#print axioms rigidity
#print axioms exactOutput
end Dependence

namespace Dependence
open Third
set_option autoImplicit false
variable {X : Type} {B : X → X → Bool}

theorem chain (T : Table B) (I : inter B) (l : List X) (all : ∀ x, x ∈ l)
    {a b : X} (e : B a b = true) :
    ∃ c f g, joint B a b c ∧ c = f b ∧ c = g a ∧ c ≠ a ∧ c ≠ b ∧
      live B a f ∧ live B b g ∧ critical B c ∧ live B c (fun x => f (g (f x))) ∧
      (∀ x, f (g (f x)) = g (f (g x))) ∧
      (∀ h, live B c h → ∀ x, h x = f (g (f x))) ∧
      (f (g a) = b ∧ f (g b) = c ∧ f (g c) = a) := by
  have C := finiteClosure T I l all
  have law := (actionCriterion T).mp C
  obtain ⟨ma,f,F⟩ := law a ⟨b,e⟩
  obtain ⟨mb,g,G⟩ := law b ⟨a,(T.sym b a).trans e⟩
  obtain ⟨c,rfl,h,na,nb,s,_,_,agreeAll,_⟩ := reusable T e ma mb F G
  obtain ⟨criticalC,act,uniq⟩ := inheritance T e ma mb F G
  obtain ⟨d,j⟩ := I a b e
  have eq := T.sep d (f b) (fun p => (rigidity T C e j p).trans (s p).symm)
  exact ⟨f b,f,g,eq ▸ j,rfl,h,na,nb,F,G,criticalC,act,agreeAll,uniq,(shortest T e ma mb F G).1⟩
#print axioms chain
end Dependence
