import MediationGeometry

/-! Exact generation in the sign-trivial sector. Integer faces use
eighths, comparison lines sixteenths. Copies retain arbitrary labels,
with trivial action on those labels. No bound on their number. -/
namespace Med
open Cross Cross.Phases Junction
variable {t : Fin 2} (B : Box t) (s r : Bool) {X : Type} (T : X → X)

def Realized (F : X → Obj) :=
  (∀ x, valid B s (F x)) ∧ ∀ x, F (T x) = rotF (F x)

def Copies (F : X → Obj) :=
  ∃ (I : Type) (e : I → Bool → X),
    (∀ x, ∃ i b, e i b = x) ∧
    (∀ i j b c, e i b = e j c → i = j ∧ b = c) ∧
    (∀ i b, T (e i b) = e i (!b)) ∧
    (∀ i, ∃ p, Hom (F (e i false)) (route B s r) p ∧
               Hom (F (e i true)) (rotF (route B s r)) (rotL p))

theorem physical (F : X → Obj) (h : Realized B s T F) :
    Allowed clock16 B s r T := by
  refine ⟨fun x => cast clock16 (F x),?_,?_⟩
  · intro x a b c d
    have m := h.1 x a b c d
    have n := typed B s r a b c d
    rw [castDelta,castDelta]
    apply eqMap
    unfold df Cross.Zero
    omega
  · intro x
    simp only [h.2 x]
    rfl

theorem half (F : X → Obj) (h : Realized B s T F) (sq : ∀ x, T (T x) = x)
    (x : X) : invariant (F x) halfTurn := by
  have q := h.2 (T x)
  rw [sq,h.2 x] at q
  intro a b c
  have g : ∀ i, turn (turn i) = halfTurn i := by decide
  have k := congrFun (congrFun (congrFun q.symm a) b) c
  simpa only [rotF,pull,g] using k

theorem splitIntoCopies (F : X → Obj) (h : Realized B s T F)
    (sq : ∀ x, T (T x) = x) (m : Marks T) : Copies B s r T F := by
  obtain ⟨mark,k⟩ := m
  let I := {x // mark x = false}
  let e := fun (i : I) (b : Bool) => if b then T i.val else i.val
  have read (i : I) (b : Bool) : mark (e i b) = b := by
    cases b <;> simp [e,k,i.property]
  refine ⟨I,e,?_,?_,?_,?_⟩
  · intro x
    cases a : mark x with
    | false => exact ⟨⟨x,a⟩,false,rfl⟩
    | true => exact ⟨⟨T x,by simp [k,a]⟩,true,sq x⟩
  · intro i j b c g
    have a := congrArg mark g
    rw [read,read] at a
    subst c
    refine ⟨Subtype.ext ?_,rfl⟩
    cases b
    · exact g
    · have l := congrArg T g
      simpa only [e,ite_true,sq] using l
  · intro i b
    cases b <;> simp [e,sq]
  · intro i
    have eq : ∀ a b c d, (df (route B s r) a b c d - df (F i.val) a b c d)%8 = 0 := by
      intro a b c d
      have u := h.1 i.val a b c d
      have v := typed B s r a b c d
      unfold df
      omega
    obtain ⟨p,q⟩ := Cross.compare eq (half B s T F h sq i.val) (fixedHalf B s r)
    refine ⟨p,q,?_⟩
    change Hom (F (T i.val)) _ _
    rw [h.2]
    exact rotate q

theorem noFixedCopies (F : X → Obj) (m : Copies B s r T F) : ∀ x, T x ≠ x := by
  obtain ⟨_,_,onto,inj,k,_⟩ := m
  intro x
  obtain ⟨i,b,rfl⟩ := onto x
  rw [k]
  intro q
  have d := (inj _ _ _ _ q).2
  cases b <;> contradiction

def Complete := ∀ (Y : Type) (u : Y → Y) (F : Y → Obj),
  (∀ y, u (u y) = y) → Realized B s u F → Copies B s r u F

theorem generated : Complete B s r ↔ t = 1 := by
  constructor
  · intro h
    by_cases z : t = 0
    · obtain ⟨D,d⟩ := directFace B s ((diagonals B s r).1.mpr z)
      let F := fun _ : Unit => onSteps D
      have a : Realized B s id F := by
        refine ⟨fun _ => d,?_⟩
        intro x
        funext i j k
        have b : ∀ u v, turn u - turn v = u-v := by decide
        simp only [rotF,pull,F,onSteps,b]
      exact (noFixedCopies B s r id F (h Unit id F (fun _ => rfl) a) () rfl).elim
    · omega
  · intro k Y u F sq h
    have p := physical B s r u F h
    have f : Fourth u := fun x => by rw [sq,sq]
    exact splitIntoCopies B s r u F h sq ((universalMark clock16 B s r).mpr k Y u f p)

theorem routeExists :
    ∃ F : Bool → Obj, Realized B s (!·) F ∧ Copies B s r (!·) F := by
  let F := fun b : Bool => if b then rotF (route B s r) else route B s r
  have z : Realized B s (!·) F := by
    constructor
    · intro x
      cases x with
      | false => exact typed B s r
      | true =>
        have a := exactOverlap (B.distinct s r) (B.distinct (!s) r).symm
          (B.sides s) (B.leg s r) (back B (!s) r)
        intro i j k l
        have e := a (turn i) (turn j) (turn k) (turn l)
        have g := a i j k l
        have q : ∀ u v, turn u - turn v = u-v := by decide
        simp only [q] at e
        have v := typed B s r i j k l
        simp only [F,ite_true,rotF,pull,route] at v ⊢
        unfold df at e g
        omega
    · intro x
      cases x
      · rfl
      · exact (twice (fixedHalf B s r)).symm
  exact ⟨F,z,splitIntoCopies B s r _ F z (by decide) ⟨id,fun _ => rfl⟩⟩

end Med
#print axioms Med.physical
#print axioms Med.half
#print axioms Med.splitIntoCopies
#print axioms Med.noFixedCopies
#print axioms Med.generated
#print axioms Med.routeExists
