import ContactCost

/-! Arbitrary updates on two records. No assumed injection, surjection,
return, reachability, cancellation, or coherence of changed words.
All raw tests are only required on states reached from one preparation. -/
namespace TwistStudy.Memory.React.Formation.Raw
open Return Joint Privilege Circuit
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096

abbrev Rules := Key → Move
variable {f : Rules} {x : X}

def run (f : Rules) (x : X) : Path → X
  | [] => x
  | i::w => f i (run f x w)
abbrev Reach (f : Rules) (x : X) := {y : X // ∃ w, run f x w = y}
def start (f : Rules) (x : X) : Reach f x := ⟨x,[],rfl⟩
def put (i : Key) (y : Reach f x) : Reach f x :=
  ⟨f i y.val,by obtain ⟨w,h⟩ := y.property; exact ⟨i::w,congrArg (f i) h⟩⟩
def play (w : Path) (y : Reach f x) : Reach f x :=
  match w with
  | [] => y
  | i::v => put i (play v y)

theorem play_val (w : Path) (y : Reach f x) : (play w y).val = run f y.val w := by
  induction w with
  | nil => rfl
  | cons i w ih => exact congrArg (f i) ih

theorem join (u v : Path) (x : X) (f : Rules) : run f x (u ++ v) = run f (run f x v) u := by
  induction u with
  | nil => rfl
  | cons i w ih => exact congrArg (f i) ih

abbrev T (y : Reach f x) := put 0 (put 1 (put 2 y))
abbrev U (y : Reach f x) := put 1 (put 0 (put 2 y))

structure Tests (f : Rules) (x : X) : Prop where
  vis : ∀ i (y : Reach f x), (put i y).val.1 = xor y.val.1 (key i)
  rep : ∀ i (y : Reach f x), put i (put i y) ≠ y
  tri : ∀ (y : Reach f x), T y ≠ y ∧ U y ≠ y ∧ T y ≠ U y
  reuse : Reads (fun p : Path × Path => (run f x p.1,run f x p.2))
    (fun p => run f x (p.1 ++ p.2))

theorem slide (r : Tests f x) (a b : Path)
    (e : play a (start f x) = play b (start f x)) (y : Reach f x) : play a y = play b y := by
  have h := congrArg Subtype.val e
  rw [play_val,play_val] at h
  obtain ⟨w,p⟩ := y.property
  apply Subtype.ext
  rw [play_val,play_val,← p,← join,← join]
  exact (fibres _ _).mp r.reuse (a,w) (b,w) (congrArg (fun z => (z,run f x w)) h)

def Base (y : Reach f x) := y.val.1 = x.1

theorem stays (r : Tests f x) {y : Reach f x} (e : Base y) :
    Base (T y) ∧ Base (U y) ∧ ∀ i, Base (put i (put i y)) := by
  simp only [Base,T,U,r.vis,show y.val.1 = x.1 from e]
  generalize x.1 = a; revert a; decide +kernel

theorem exhaust {a b c d y : Reach f x} (pa : Base a) (pb : Base b) (pc : Base c)
    (pd : Base d) (py : Base y) (ab : a ≠ b) (ac : a ≠ c) (ad : a ≠ d)
    (bc : b ≠ c) (bd : b ≠ d) (cd : c ≠ d) :
    y = a ∨ y = b ∨ y = c ∨ y = d := by
  have q : ∀ a b c d y : V, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      y = a ∨ y = b ∨ y = c ∨ y = d := by decide +kernel
  unfold Base at *
  simp only [ne_eq,Subtype.ext_iff,Prod.ext_iff,pa,pb,pc,pd,py,true_and] at ab ac ad bc bd cd ⊢
  exact q _ _ _ _ _ ab ac ad bc bd cd

#print axioms play_val
#print axioms join
#print axioms slide
#print axioms stays
#print axioms exhaust
end TwistStudy.Memory.React.Formation.Raw
