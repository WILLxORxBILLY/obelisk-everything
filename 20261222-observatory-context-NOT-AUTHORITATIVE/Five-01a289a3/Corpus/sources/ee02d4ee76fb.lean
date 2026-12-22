import DualityPaths
/-! Compare the actual sets of rational coefficient maps across routes.
The proof uses translation of programs, without a dimension calculation. -/
namespace CrossingSynthesis
open Halfway Duality
open Junction (Arrow Obj halfTurn)
variable {p q : Arrow} {C X D Y : Prop} {F H : Obj}

theorem unbend (h : Can p C X contract) : Can p C X shadow := by
  have t : shadow = (fun v x y =>
      contract v x y + (-1) * coincide (shift 2 2 v) x y) := by
    funext v x y
    simp only [shadow,central]
    grind
  rw [t]
  exact .add h (.scale _ (.old (.chain (.move _ _) (coVisible _))))

theorem accessC (e : Cross.Hom F F p) : Can p C X contract ↔ odd p ∨ C := by
  constructor
  · intro h
    exact (pureLaw (C:=C) (X:=X) e).mp ⟨shadow,unbend h,realStates⟩
  · rintro (o|c)
    · have s : Can p C X signed := by rw [← bridge e o]; exact .old .compare
      have t : contract = (fun v x y =>
          signed (swap v) x y + coincide (shift 2 2 v) x y) := by
        funext v x y
        rw [← crossed]
        simp only [shadow,central]
        grind
      rw [t]
      exact .add (.chain (interchange (fullOfSign s)) s) (.old (.chain (.move _ _) (coVisible _)))
    · exact .bend c

theorem accessX (e : Cross.Hom F F p) : Can p C X swap ↔ odd p ∨ X := by
  constructor
  · intro h
    by_cases o : odd p
    · exact .inl o
    right
    apply Classical.byContradiction
    intro z
    have w := (planar h e o z).1.1 0 0
    simp [swap,pm,plusV,minusV,halfTurn,parity,Fin.ofNat] at w <;> grind
  · rintro (o|x)
    · exact interchange ((exactClosure e).mpr (.inl o))
    · exact .cross x

theorem substitute (s : Can q D Y (fringe p)) (b : C → Can q D Y contract)
    (x : X → Can q D Y swap) {g : Map2} (h : Can p C X g) : Can q D Y g := by
  induction h with
  | old k =>
    induction k with
    | move i j => exact .old (.move i j)
    | mask a => exact .old (.mask a)
    | compare => exact s
    | add _ _ u v => exact .add u v
    | chain _ _ u v => exact .chain u v
    | scale r _ u => exact .scale r u
  | bend c => exact b c
  | cross a => exact x a
  | add _ _ u v => exact .add u v
  | chain _ _ u v => exact .chain u v
  | scale r _ u => exact .scale r u

theorem inclusion (e : Cross.Hom F F p) (f : Cross.Hom H H q) :
    (∀ g, Can p C X g → Can q D Y g) ↔
      ((odd p ∨ C) → (odd q ∨ D)) ∧ ((odd p ∨ X) → (odd q ∨ Y)) := by
  constructor
  · intro k
    exact ⟨fun a => (accessC f).mp (k _ ((accessC e).mpr a)),
           fun a => (accessX f).mp (k _ ((accessX e).mpr a))⟩
  · rintro ⟨u,v⟩ g h
    refine substitute ?_ (fun c => (accessC f).mpr (u (.inr c)))
      (fun x => (accessX f).mpr (v (.inr x))) h
    by_cases o : odd p
    · rw [bridge e o]
      have a := u (.inl o)
      have b := v (.inl o)
      exact fullGives f ((exactClosure f).mpr (by grind))
    · rw [Halfway.null e o]; exact .old (coVisible _)

theorem same (e : Cross.Hom F F p) (f : Cross.Hom H H q) :
    Can p C X = Can q D Y ↔
      ((odd p ∨ C) ↔ (odd q ∨ D)) ∧ ((odd p ∨ X) ↔ (odd q ∨ Y)) := by
  constructor
  · intro a
    rw [← accessC (X:=X) e,← accessC (X:=Y) f,← accessX (C:=C) e,← accessX (C:=D) f,a]
    simp
  · rintro ⟨a,b⟩
    exact funext fun g => propext ⟨(inclusion e f).mpr ⟨a.mp,b.mp⟩ g,
      (inclusion f e).mpr ⟨a.mpr,b.mpr⟩ g⟩

open Cross TwistStudy
open Junction
structure Experiment where
  bit : Fin 2
  face : Box bit
  s : Bool
  r : Bool
  line : Arrow
  valid : Exchanges (route face s r) line

def twiceLine (u : Experiment) := closedLine u.line u.line
def menu (C X : Prop) (u : Experiment) := Can (twiceLine u) C X
def mark (u : Experiment) := fringe (twiceLine u)
def fold (u : Experiment) := Resolve.Generated u.face u.s u.r id ()
def observed (u : Experiment) := (menu True True u,fold u)

theorem realize (i : Fin 2) : ∃ u : Experiment, u.bit = i := by
  obtain ⟨p,e⟩ := (square (exampleBox i) false false).1
  exact ⟨⟨i,exampleBox i,false,false,p,e⟩,rfl⟩

theorem fixedMenu (u v : Experiment) :
    menu C X u = menu C X v ↔ u.bit = v.bit ∨ (C ∧ X) := by
  obtain ⟨l,n,_⟩ := repeated u.face u.s u.r u.valid
  obtain ⟨j,k,_⟩ := repeated v.face v.s v.r v.valid
  unfold menu twiceLine
  rw [same l j,n,k]
  have h : ∀ a b : Fin 2, (a = 1 ↔ b = 1) ↔ a = b := by decide
  have a := h u.bit v.bit
  grind

theorem collapse (u v : Experiment) : menu True True u = menu True True v :=
  (fixedMenu u v).mpr (.inr ⟨trivial,trivial⟩)

theorem markLaw (u : Experiment) :
    (mark u = Duality.signed ↔ u.bit = 1) ∧ (fold u ↔ u.bit = 0) := by
  obtain ⟨l,n,_⟩ := repeated u.face u.s u.r u.valid
  constructor
  · unfold mark twiceLine
    constructor
    · intro h
      apply n.mp
      apply Classical.byContradiction
      exact fun z => distinct ((Halfway.null l z).symm.trans h)
    · exact fun h => bridge l (n.mpr h)
  · unfold fold
    rw [Resolve.criterion u.face u.s u.r id () (fun _ => rfl)]
    simp

def Decodes {A : Type} (read : Experiment → A) :=
  ∃ decode : {y // ∃ u, read u = y} → Fin 2,
    ∀ u, decode ⟨read u,u,rfl⟩ = u.bit

theorem recovery : Decodes (menu C X) ↔ ¬ (C ∧ X) := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro d both
    obtain ⟨u,a⟩ := realize 0
    obtain ⟨v,b⟩ := realize 1
    have z := d u v ((fixedMenu u v).mpr (.inr both))
    omega
  · exact fun k u v h => ((fixedMenu u v).mp h).resolve_right k

theorem repairs : Decodes mark ∧ Decodes fold ∧ Decodes observed := by
  have a : Decodes mark := by
    unfold Decodes
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro u v eq
    have b := (markLaw u).1
    rw [eq,(markLaw v).1] at b
    omega
  have b : Decodes fold := by
    unfold Decodes
    rw [Obelisk.recovery_iff_constant_on_fibres]
    intro u v eq
    have k := (markLaw u).2
    rw [eq,(markLaw v).2] at k
    omega
  refine ⟨a,b,?_⟩
  unfold Decodes at b ⊢
  rw [Obelisk.recovery_iff_constant_on_fibres] at b ⊢
  exact fun u v eq => b u v (congrArg Prod.snd eq)

theorem anyRepair {A : Type} (feature : Experiment → A) :
    Decodes (fun u => (menu True True u,feature u)) ↔ Decodes feature := by
  unfold Decodes
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun d u v h => d u v (Prod.ext (collapse u v) h),
    fun d u v h => d u v (congrArg Prod.snd h)⟩

theorem synthesis (u : Experiment) (f : Bulk) (bl : Blind f)
    (h : Matches f (Contact.repr u.bit)) :
    (mark u = Duality.signed ↔ Matches f twist) ∧ (fold u ↔ Matches f zero) ∧
    (WinsTest (twiceLine u) C X ↔ Matches f twist ∨ (C ∧ X)) ∧
    (WinsTest (twiceLine u) C X ↔ Full (twiceLine u) C X) ∧
    (Decodes (menu C X) ↔ ¬ (C ∧ X)) := by
  have a := (Contact.normal f bl).2 u.bit h
  have b := bulkTest u.face u.s u.r u.valid f bl h C X
  exact ⟨(markLaw u).1.trans a.1,(markLaw u).2.trans a.2,b.1,b.2.2.2.1,recovery⟩

theorem oneBit (b : Experiment → Fin 2)
    (d : Decodes (fun u => (menu True True u,b u))) :
    (∀ u, b u = u.bit) ∨ (∀ u, b u = u.bit + 1) := by
  have h := (anyRepair b).mp d
  unfold Decodes at h
  rw [Obelisk.recovery_iff_constant_on_fibres] at h
  obtain ⟨u,z⟩ := realize 0
  obtain ⟨v,o⟩ := realize 1
  have ne : b u ≠ b v := by
    intro e
    have a := h u v e
    omega
  have t : ∀ w, (b w = b u ↔ w.bit = 0) ∧ (b w = b v ↔ w.bit = 1) := by
    intro w
    have i := h w u
    have j := h w v
    omega
  by_cases r : b u = 0
  · left
    intro w
    have q := t w
    omega
  · right
    intro w
    have q := t w
    have l : ∀ a b : Fin 2, a ≠ b → a = b + 1 := by decide
    apply l
    omega

theorem incomparable (u : Experiment) (h : u.bit = 0) :
    (¬ ∀ g, menu True False u g → menu False True u g) ∧
    (¬ ∀ g, menu False True u g → menu True False u g) := by
  obtain ⟨l,n,_⟩ := repeated u.face u.s u.r u.valid
  unfold menu twiceLine
  rw [inclusion l l,inclusion l l,n,h]
  simp
end CrossingSynthesis
#print axioms CrossingSynthesis.unbend
#print axioms CrossingSynthesis.accessC
#print axioms CrossingSynthesis.accessX
#print axioms CrossingSynthesis.substitute
#print axioms CrossingSynthesis.inclusion
#print axioms CrossingSynthesis.same
#print axioms CrossingSynthesis.realize
#print axioms CrossingSynthesis.fixedMenu
#print axioms CrossingSynthesis.collapse
#print axioms CrossingSynthesis.markLaw
#print axioms CrossingSynthesis.recovery
#print axioms CrossingSynthesis.repairs
#print axioms CrossingSynthesis.anyRepair
#print axioms CrossingSynthesis.synthesis
#print axioms CrossingSynthesis.oneBit
#print axioms CrossingSynthesis.incomparable
