import Charge

/-! Two observable changes give complete coordinates. No bit is postulated
to persist. Invariance is proved by computing the displacement of each
coordinate under every letter. -/
namespace ChangeQuestion.Relative
open Return Record Triangle Charge Factor Cut
set_option autoImplicit false

variable {Q : Type} {M : Machine Q (Option Q)} {x y z : Q}

def profile (M : Machine Q (Option Q)) (x y z : Q) (p : Option Q) :=
  (diff M p x y, diff M p y z)

def contrast (a b : Bool × Bool) := (xor a.1 b.1,xor a.2 b.2)

variable (F : Formula M) (xy : x ≠ y) (yz : y ≠ z) (xz : x ≠ z)
    (cover : ∀ i, i=x ∨ i=y ∨ i=z)
include F
theorem diagonal (i : Q) : M.answer i (some i) = false := by
  have a := F.active i i
  simpa using a

include xy yz xz
theorem table :
    profile M x y z none = (true,true) ∧
    profile M x y z (some x) = (false,true) ∧
    profile M x y z (some y) = (false,false) ∧
    profile M x y z (some z) = (true,false) := by
  simp [profile,diff,F.neutral,F.enter,F.exit,diagonal F,
    F.cross x y z xy yz xz,F.cross y x z xy.symm xz yz,F.cross x z y xz yz.symm xy,
    F.cross y z x yz xz.symm xy.symm,(F.active y x).mpr xy.symm,
    (F.active z y).mpr yz.symm,(F.active y z).mpr yz,(F.active x y).mpr xy, (F.active x z).mpr xz, (F.active z x).mpr xz.symm]

omit F xy yz xz in
theorem cases4 (c : ∀ i, i=x ∨ i=y ∨ i=z) (p : Option Q) :
    p=none ∨ p=some x ∨ p=some y ∨ p=some z := by
  cases p with
  | none => exact .inl rfl
  | some i => simpa using c i

include cover
theorem faithful : Function.Injective (profile M x y z) := by
  obtain ⟨a,b,c,d⟩ := table F xy yz xz
  intro p t same
  rcases cases4 cover p with rfl|rfl|rfl|rfl <;>
    rcases cases4 cover t with rfl|rfl|rfl|rfl <;> simp_all

theorem exact (p t : Option Q) : Same M p t ↔ p = t := by
  constructor
  · intro h
    apply faithful F xy yz xz cover
    exact Prod.ext (h [x,y] [] x y [] rfl) (h [y,z] [] y z [] rfl)
  · rintro rfl
    exact same_refl _ _

theorem translate (p : Option Q) (i : Q) :
    profile M x y z (M.step i p) =
    contrast (profile M x y z p) (contrast (profile M x y z none) (profile M x y z (some i))) := by
  obtain ⟨a,b,c,d⟩ := table F xy yz xz
  rcases cases4 cover p with rfl|rfl|rfl|rfl <;> rcases cover i with e|e|e <;> subst i <;>
    simp only [F.exit,F.enter,F.cross x y z xy yz xz,F.cross x z y xz yz.symm xy,
      F.cross y x z xy.symm xz yz,F.cross y z x yz xz.symm xy.symm,
      F.cross z x y xz.symm xy yz.symm,F.cross z y x yz.symm xy.symm xz.symm,
      a,b,c,d] <;> rfl

omit F xy yz xz cover in
theorem cancel (a b c : Bool × Bool) :
    contrast (contrast a c) (contrast b c) = contrast a b := by
  ext <;> simp [contrast,Bool.xor_left_comm,Bool.xor_comm]

theorem invariant (p t : Option Q) (w : List Q) :
    contrast (profile M x y z (go M p w)) (profile M x y z (go M t w)) =
    contrast (profile M x y z p) (profile M x y z t) := by
  induction w generalizing p t with
  | nil => rfl
  | cons i w ih =>
    rw [go,go,ih,translate F xy yz xz cover,translate F xy yz xz cover,cancel]

def test (M : Machine Q (Option Q)) (a b : Q) (u v : List Q) :=
    xor (diff M (go M none u) a b) (diff M (go M none v) a b)

theorem laws : Law M none (test M x y) ∧ Law M none (test M y z) := by
  have vis (a b : Q) : Observable M none (test M a b) := by
    intro u v c d h g
    rw [test,test,(exact F xy yz xz cover _ _).mp h,(exact F xy yz xz cover _ _).mp g]
  have bin (a b : Q) : Binary (test M a b) :=
    (binary_iff _).mpr ⟨fun u => diff M (go M none u) a b,fun _ _ => rfl⟩
  refine ⟨⟨bin _ _,?_,vis _ _⟩,⟨bin _ _,?_,vis _ _⟩⟩
  · intro u v w
    rw [test,test,Return.append,Return.append]
    exact congrArg Prod.fst (invariant F xy yz xz cover (go M none u) (go M none v) w)
  · intro u v w
    rw [test,test,Return.append,Return.append]
    exact congrArg Prod.snd (invariant F xy yz xz cover (go M none u) (go M none v) w)

theorem separates : Separates M none := by
  intro u v h
  apply (exact F xy yz xz cover _ _).mpr
  apply faithful F xy yz xz cover
  have eq (a b : Q) (l : Law M none (test M a b)) :
      diff M (go M none u) a b = diff M (go M none v) a b := by
    have e := h _ l [] []
    simp [test] at e
    exact e
  exact Prod.ext (eq x y (laws F xy yz xz cover).1) (eq y z (laws F xy yz xz cover).2)

theorem replay (u w : List Q) : go M none (u ++ w ++ w) = go M none u :=
  (exact F xy yz xz cover _ _).mp (inevitable (separates F xy yz xz cover) u w)

omit F xy yz xz cover in
theorem normalized (M : Machine Q (Option Q)) (c : Bool) (i j k : Q) :
    profile (normalize M c) i j k = profile M i j k := by
  funext p
  rw [profile,profile,unchanged,unchanged]

omit F xy yz xz cover in
theorem path (M : Machine Q (Option Q)) (c : Bool) (p : Option Q) (u : List Q) :
    go (normalize M c) p u = go M p u := by
  induction u generalizing p with
  | nil => rfl
  | cons i u ih => exact ih _

omit F cover in
theorem four_questions (sym : Symmetric M) (record : Trace M x y z) :
    (∀ i, i=x ∨ i=y ∨ i=z) ∧
    Function.Injective (profile M x y z) ∧
    (∀ p t w, contrast (profile M x y z (go M p w)) (profile M x y z (go M t w)) =
      contrast (profile M x y z p) (profile M x y z t)) ∧
    (∀ u w, go M none (u ++ w ++ w) = go M none u) ∧
    (∀ p t, Same M p t ↔ p = t) := by
  obtain ⟨c,f⟩ := unoriented sym xy yz xz record
  refine ⟨c,?_,?_,?_,?_⟩
  · simpa only [normalized] using faithful f xy yz xz c
  · intro p t w
    simpa only [normalized,path] using invariant f xy yz xz c p t w
  · intro u w
    simpa only [path] using replay f xy yz xz c u w
  · intro p t
    constructor
    · intro h
      have a := faithful f xy yz xz c
      rw [normalized] at a
      exact a (Prod.ext (h [x,y] [] x y [] rfl) (h [y,z] [] y z [] rfl))
    · rintro rfl
      exact same_refl _ _

omit F cover in
theorem complete (sym : Symmetric M) (record : Trace M x y z) :
    Law M none (test M x y) ∧ Law M none (test M y z) ∧ Separates M none := by
  obtain ⟨_,_,inv,_,idn⟩ := four_questions xy yz xz sym record
  have vis (a b : Q) : Observable M none (test M a b) := by
    intro u v c d h g
    rw [test,test,(idn _ _).mp h,(idn _ _).mp g]
  have bin (a b : Q) : Binary (test M a b) :=
    (binary_iff _).mpr ⟨fun u => diff M (go M none u) a b,fun _ _ => rfl⟩
  have both : Law M none (test M x y) ∧ Law M none (test M y z) := by
    refine ⟨⟨bin _ _,?_,vis _ _⟩,⟨bin _ _,?_,vis _ _⟩⟩
    · intro u v w
      rw [test,test,Return.append,Return.append]
      exact congrArg Prod.fst (inv (go M none u) (go M none v) w)
    · intro u v w
      rw [test,test,Return.append,Return.append]
      exact congrArg Prod.snd (inv (go M none u) (go M none v) w)
  refine ⟨both.1,both.2,?_⟩
  intro u v h
  apply (idn _ _).mpr
  apply (four_questions xy yz xz sym record).2.1
  have eq (a b : Q) (l : Law M none (test M a b)) :
      diff M (go M none u) a b = diff M (go M none v) a b := by
    have e := h _ l [] []
    simp [test] at e
    exact e
  exact Prod.ext (eq x y both.1) (eq y z both.2)
end ChangeQuestion.Relative
#print axioms ChangeQuestion.Relative.diagonal
#print axioms ChangeQuestion.Relative.table
#print axioms ChangeQuestion.Relative.cases4
#print axioms ChangeQuestion.Relative.faithful
#print axioms ChangeQuestion.Relative.exact
#print axioms ChangeQuestion.Relative.translate
#print axioms ChangeQuestion.Relative.cancel
#print axioms ChangeQuestion.Relative.invariant
#print axioms ChangeQuestion.Relative.laws
#print axioms ChangeQuestion.Relative.separates
#print axioms ChangeQuestion.Relative.replay
#print axioms ChangeQuestion.Relative.normalized
#print axioms ChangeQuestion.Relative.path
#print axioms ChangeQuestion.Relative.four_questions
#print axioms ChangeQuestion.Relative.complete
