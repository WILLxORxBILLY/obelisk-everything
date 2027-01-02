import JunctionBoundary

/-! Pull back the full junction to common rows, and construct a typed
pentagon on four composable full junctions with reused decorations. -/
namespace Junction
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.CosetLoops (axis power intersection primitive overlap Full)
open MixedSites (site)
set_option maxHeartbeats 6000000
variable {X : Type} {i j k n : Idx} {A B C D E : Col X}
  {t : Fin 2} {l r m s : Fin 8}

def expn (A U : Col X) : Col (Bool × X) := fun p => if p.1 then U p.2 else A p.2
def common (i j : Idx) (A B : Col X) : Col X := fun x => pin i j (A x) (B x)
def slot (U : Col X) (a b : X) := code (pq (step (U a) (U b)))

theorem diagZero (t : Fin 2) (a b c d : G) : S13 (bulk t) a a b b c c d d = 0 := by
  have q : ∀ x, step x x = 0 := by decide +kernel
  have tx : ∀ a b c, om 0 a b c = 0 ∧ om a 0 b c = 0 ∧ om a b 0 c = 0 ∧
      om a b c 0 = 0 := by decide +kernel
  unfold bulk
  split
  · rfl
  · simp only [S13,C76,q,(tx _ _ _).1,(tx _ _ _).2.1,(tx _ _ _).2.2.1,(tx _ _ _).2.2.2]
    decide

theorem slotAdd (ne : i ≠ j) {U : Col X} (a : Fixed i U) (b : Fixed j U) (x y z : X) :
    slot U x z = slot U x y + slot U y z := by
  apply (intersection i j ne).2.1
  unfold slot
  rw [← (intersection i j ne).1, on_axis i j ne _ _ (a x y) (b x y),
    on_axis i j ne _ _ (a y z) (b y z), on_axis i j ne _ _ (a x z) (b x z),
    ← pq_hom, span]

def start (i j : Idx) (t : Fin 2) (l r : Fin 8) (U : Col X) : Face X := fun x y z =>
  primitive (overlap i j t (r-l)) (slot U x y) (slot U y z)

theorem baseLaw (ne : i ≠ j) (ok : Full (overlap i j t (r-l))) {U : Col X}
    (a : Fixed i U) (b : Fixed j U) (x y z u : X) :
    (df (start i j t l r U) x y z u - decor j t r (U x) (U y) (U z) (U u)
      + decor i t l (U x) (U y) (U z) (U u)) % 8 = 0 := by
  have e := primitiveLaw ne t l r ok (slot U x y) (slot U y z) (slot U z u)
  simp only [df,start,slotAdd ne a b x y z,slotAdd ne a b y z u,decor]
  simp only [slot,on_axis i j ne _ _ (a x y) (b x y),on_axis i j ne _ _ (a y z) (b y z),
    on_axis i j ne _ _ (a z u) (b z u)] at e
  exact e

def leaf (i j : Idx) (t : Fin 2) (l r : Fin 8) (A B : Col X) : Face X :=
  let U := common i j A B
  let T := defect (bulk t) (expn A U) (expn B U) (decor i t l) (decor j t r)
  fun x y z => start i j t l r U x y z -
    prism T (fun a => (false,a)) (fun a => (true,a)) x y z

theorem fullJunction (ne : i ≠ j) (ok : Full (overlap i j t (r-l)))
    (a : Fixed i A) (b : Fixed j B) :
    ModuleLaw (bulk t) A B (decor i t l) (decor j t r) (leaf i j t l r A B) := by
  let U := common i j A B
  have ua (x) : site i (U x) = site i (A x) := (pin_sites i j ne _ _).1
  have ub (x) : site j (U x) = site j (B x) := (pin_sites i j ne _ _).2
  have fa : Fixed i U := fun x y => by rw [ua,ua,a x y]
  have fb : Fixed j U := fun x y => by rw [ub,ub,b x y]
  have eA : Fixed i (expn A U) := by
    rintro ⟨p,x⟩ ⟨q,y⟩
    cases p <;> cases q <;> simp [expn,ua,a x y]
  have eB : Fixed j (expn B U) := by
    rintro ⟨p,x⟩ ⟨q,y⟩
    cases p <;> cases q <;> simp [expn,ub,b x y]
  intro x y z u
  have pr := prismLaw _ (defectClosed (closedBulk t) (valid eA t l) (valid eB t r))
    (fun a => (false,a)) (fun a => (true,a)) x y z u
  have e := baseLaw ne ok fa fb x y z u
  simp only [df,defect,expn,Bool.false_eq_true,ite_false,ite_true,diagZero] at pr
  simp only [df,U] at e
  simp only [U] at pr
  simp only [leaf]
  omega

theorem pathOutput (ab : i ≠ j) (bc : j ≠ k)
    (u : Full (overlap i j t (m-l))) (v : Full (overlap j k t (r-m)))
    (a : Fixed i A) (b : Fixed j B) (c : Fixed k C) :
    ModuleLaw (bulk t) A C (decor i t l) (decor k t r)
      (fuse (bulk t) A B C (leaf i j t l m A B) (leaf j k t m r B C)) :=
  balanced (closedBulk t) (fullJunction ab u a b) (fullJunction bc v b c)

end Junction
#print axioms Junction.diagZero
#print axioms Junction.slotAdd
#print axioms Junction.baseLaw
#print axioms Junction.fullJunction
#print axioms Junction.pathOutput
