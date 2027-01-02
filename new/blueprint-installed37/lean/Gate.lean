import Std
namespace Station37
structure Form (S : Type) where
  zero : S
  plus : S → S → S
  hit : S → S → Bool
  right : ∀ x, plus x zero = x
  flip : ∀ x y, plus x y = plus y x
  grp : ∀ x y z, plus (plus x y) z = plus x (plus y z)
  twice : ∀ x, plus x x = zero
  alt : ∀ x, hit x x = false
  linear : ∀ x y z, hit (plus x y) z = (hit x z ^^ hit y z)
  swap : ∀ x y, hit x y = hit y x
namespace Form
variable {S : Type} (F : Form S)
def turn (u z : S) : S := if F.hit u z then F.plus u z else z
theorem zeroLeft (z : S) : F.plus F.zero z = z := by rw [F.flip,F.right]
theorem cancel (a z : S) : F.plus (F.plus a z) z = a := by
  rw [F.grp,F.twice,F.right]
theorem leftSilent (z : S) : F.hit F.zero z = false := by
  have h := F.linear z z z
  rwa [F.twice,F.alt, Bool.false_xor] at h
theorem rightSilent (z : S) : F.hit z F.zero = false := by rw [F.swap,F.leftSilent]
theorem distinct {a z : S} (h : F.hit a z = true) : a ≠ z := by
  rintro rfl
  rw [F.alt] at h
  contradiction

def syndrome (u v : S) : S := F.plus (F.turn u v) v
theorem syndromeEq (u v : S) :
    F.syndrome u v = if F.hit u v then u else F.zero := by
  unfold syndrome turn
  cases F.hit u v <;> simp [F.twice,F.cancel]
def filterPass (bs : List S) (z : S) : S := bs.foldl F.syndrome z
theorem vanishes (bs : List S) : F.filterPass bs F.zero = F.zero := by
  induction bs with
  | nil => rfl
  | cons b t ih =>
    change F.filterPass t (F.syndrome F.zero b) = _
    rw [F.syndromeEq, F.leftSilent]
    exact ih
theorem passes (bs : List S) (z : S) :
    F.filterPass bs z = if bs.all (F.hit z) then z else F.zero := by
  induction bs with
  | nil => rfl
  | cons b t ih =>
    change F.filterPass t (F.syndrome z b) = _
    rw [F.syndromeEq,List.all_cons]
    cases F.hit z b
    · exact F.vanishes t
    · exact ih
theorem survives (bs : List S) (z : S) (nz : z ≠ F.zero) :
    F.filterPass bs z = z ↔ ∀ b ∈ bs, F.hit z b = true := by
  rw [F.passes,← List.all_eq_true]
  cases bs.all (F.hit z) <;> simp [Ne.symm nz]

def armed (a : S) (bs : List S) (z : S) : Bool :=
  bs.all (F.hit z) && F.hit a z
theorem requirements (a : S) (bs : List S) (z : S) :
    F.armed a bs z = true ↔ (∀ b ∈ bs, F.hit z b = true) ∧ F.hit a z = true := by
  simp [armed,List.all_eq_true]
def delta (a : S) (bs : List S) (z : S) : S :=
  F.syndrome a (F.filterPass bs z)
theorem deltaEq (a : S) (bs : List S) (z : S) :
    F.delta a bs z = if F.armed a bs z then a else F.zero := by
  rw [delta,F.syndromeEq,F.passes,armed]
  cases bs.all (F.hit z)
  · simp [F.rightSilent]
  · rfl
theorem selected (a : S) (bs : List S) (z : S) (nz : a ≠ F.zero) :
    F.delta a bs z = a ↔ F.armed a bs z = true := by
  rw [F.deltaEq]
  cases F.armed a bs z <;> simp [Ne.symm nz]
def actor (a : S) (bs : List S) (z : S) : S :=
  F.plus z (F.delta a bs z)
theorem enabled (a : S) (bs : List S) (z : S) :
    F.hit (F.actor a bs z) z = F.armed a bs z := by
  rw [actor,F.linear,F.alt,Bool.false_xor,F.deltaEq]
  by_cases h : F.armed a bs z = true
  · rw [ite_eq_left h,h]
    exact ((F.requirements a bs z).mp h).2
  · rw [ite_eq_right h,F.leftSilent]
    cases e : F.armed a bs z <;> simp_all
theorem output (a : S) (bs : List S) (z : S) :
    F.turn (F.actor a bs z) z = if F.armed a bs z then a else z := by
  rw [turn,F.enabled]
  split
  · rename_i h
    rw [actor,F.deltaEq,ite_eq_left h,F.flip z a,F.cancel]
  · rfl
theorem changes (a : S) (bs : List S) (z : S) :
    F.turn (F.actor a bs z) z ≠ z ↔ F.armed a bs z = true := by
  rw [F.output]
  cases h : F.armed a bs z with
  | false => simp
  | true => simp [F.distinct ((F.requirements a bs z).mp h).2]
theorem spent (a : S) (bs : List S) :
    F.hit (F.actor a bs a) a = false := by
  rw [F.enabled,armed,F.alt,Bool.and_false]
theorem single (a z : S) :
    F.hit (F.plus z a) z = F.hit a z ∧
    F.turn (F.plus z a) z = if F.hit a z then a else z := by
  have e : F.hit (F.plus z a) z = F.hit a z := by
    rw [F.linear,F.alt,Bool.false_xor]
  refine ⟨e,?_⟩
  rw [turn,e]
  split
  · rw [F.flip z a,F.cancel]
  · rfl

-- Pinned two-profile produce, including the zero output on a silent pair.
def produce (s t : S) : S :=
  if F.hit s t then F.plus s t else F.zero

def W (d v z : S) : S := F.plus v (F.turn d z)
def U (d v z : S) : S := F.plus d (F.produce z (F.W d v z))

theorem cross (d v z : S) :
    F.hit z (F.W d v z) = (F.hit d z ^^ F.hit v z) := by
  rw [F.swap, W, F.linear, turn]
  cases h : F.hit d z <;> cases k : F.hit v z <;> simp [F.linear,F.alt,h]

theorem reduce (d v z : S) : F.plus z (F.W d v z) =
    if F.hit d z then F.plus v d else v := by
  rw [W,turn]
  cases F.hit d z
  · exact (F.flip z (F.plus v z)).trans (F.cancel _ _)
  · change F.plus z (F.plus v (F.plus d z)) = F.plus v d
    rw [← F.grp v d z,F.flip z (F.plus (F.plus v d) z),F.cancel]

theorem fourCases (d v z : S) : F.U d v z =
    if F.hit d z then
      (if F.hit v z then d else v)
    else
      (if F.hit v z then F.plus d v else d) := by
  rw [U,produce,F.cross,F.reduce]
  cases F.hit d z <;> cases F.hit v z <;> simp [F.right]
  exact (F.flip d (F.plus v d)).trans (F.cancel _ _)

theorem fourEnabled (d v z : S) : F.hit (F.U d v z) z = F.hit v z := by
  rw [F.fourCases]
  cases a : F.hit d z <;> cases b : F.hit v z <;> simp [F.linear,a,b]

#print axioms syndromeEq
#print axioms passes
#print axioms survives
#print axioms requirements
#print axioms deltaEq
#print axioms selected
#print axioms enabled
#print axioms output
#print axioms changes
#print axioms spent
#print axioms single
#print axioms cross
#print axioms reduce
#print axioms fourCases
#print axioms fourEnabled
end Form
end Station37
