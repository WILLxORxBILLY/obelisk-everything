import FaceGraphs

/-! Drop substitution altogether. The only closure here is concatenation
of experiments lying on the lateral interface. Its image under a legal
kit already fills all eight classes if it sees five distinct depths, or
if some pair in that image fails to commute. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
variable {k : Bool} {i : Fin 4}

def Levels (P : Chart) (n : Nat) := ∃ L : Fin n → Path,
    (∀ j, Obelisk.OnLateralInterface (P (L j))) ∧
    ∀ a b, P (L a) = P (L b) → a = b

def Interaction (P : Chart) := ∃ u v, Diagonal P u ∧ Diagonal P v ∧
    P (u ++ v) ≠ P (v ++ u)
def CoversFace (P : Chart) (c : Kit) := ∀ u, ∃ v, Diagonal P v ∧ Equivalent c v u
def Test (P : Chart) := Levels P 5 ∨ Interaction P

theorem wide_levels (b : Inside P) {n : Nat} (l : Levels P n) :
    Wide (left P) n ∧ Wide (right P) n := by
  obtain ⟨F,g,t⟩ := l
  have same (j) : left P (F j) = right P (F j) := (region b _).2.2.1.mp (g j)
  exact ⟨⟨F,fun i j e => t i j ((ext _ _ _).mpr ⟨e,by rw [← same,← same,e]⟩)⟩,
    ⟨F,fun i j e => t i j ((ext _ _ _).mpr ⟨by rw [same,same,e],e⟩)⟩⟩

theorem fills (p : Models c t s) (cl : FlatProduct P)
    (a : Diagonal P u) (b : Diagonal P v) (n : ¬Equivalent c (u++v) (v++u)) :
    CoversFace P c := by
  let B := fun z => ∃ w, Diagonal P w ∧ away t s w = z
  have join (i j) (l : B i) (r : B j) : B (prod t i j) := by
    obtain ⟨h,x,rfl⟩ := l
    obtain ⟨k,y,rfl⟩ := r
    exact ⟨_,cl _ _ x y,(Joint.append t s h k).2⟩
  have x : B (away t s u) := ⟨_,a,rfl⟩
  have y : B (away t s v) := ⟨_,b,rfl⟩
  have zero := join _ _ (join _ _ x x) (join _ _ x x)
  rw [(by decide +kernel : ∀ t i, prod t (prod t i i) (prod t i i) = 0) t _] at zero
  rw [p,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2] at n
  intro w
  obtain ⟨z,k,e⟩ := Joint.span t B zero join x y n (away t s w)
  exact ⟨_,k,(p _ _).mpr e⟩

theorem cover_levels (b : Inside P) (l : Levels P 5) (cl : FlatProduct P) (p : Models c t s)
    (q : ∀ u v, Diagonal P u → Diagonal P v → Equivalent c u v → P u = P v) :
    CoversFace P c := by
  obtain ⟨F,g,k⟩ := l
  have D (j) := (region b _).2.2.1.mp (g j)
  apply Classical.byContradiction
  intro no
  let code := fun i => shortCode (away t s (F i))
  have inj (i j) (e : code i = code j) : i = j := by
    have commute : Equivalent c (F i ++ F j) (F j ++ F i) :=
      Classical.byContradiction fun n => no (fills p cl (D i) (D j) n)
    rw [p,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2] at commute
    have z := (by decide +kernel : ∀ t i j, prod t i j = prod t j i →
      shortCode i = shortCode j → i = j) _ _ _ commute e
    exact k i j (q _ _ (D i) (D j) ((p _ _).mpr z))
  have impossible : ∀ a b c d e : Fin 4, a=b ∨ a=c ∨ a=d ∨ a=e ∨ b=c ∨ b=d ∨
      b=e ∨ c=d ∨ c=e ∨ d=e := by decide +kernel
  rcases impossible (code 0) (code 1) (code 2) (code 3) (code 4) with
    h|h|h|h|h|h|h|h|h|h <;> have z := inj _ _ h <;> revert z <;> decide

theorem evidence (r : Reuse m x) (J : Join m x A P c e) (cl : FlatProduct P)
    (tab : Table A (prod t)) (test : Test P) :
    CommonBit m x c ∧ CommonBit m x e ∧ CoversFace P c ∧ CoversFace P e := by
  obtain ⟨_,p⟩ := (realizations tab).1 c J.first
  obtain ⟨_,q⟩ := (realizations tab).1 e J.second
  have L (u v) (a : Diagonal P u) (b : Diagonal P v) (l : left P u = left P v) :
      P u = P v := (ext _ _ _).mpr ⟨l,(Eq.symm a).trans (l.trans b)⟩
  have R (u v) (a : Diagonal P u) (b : Diagonal P v) (l : right P u = right P v) :
      P u = P v := (ext _ _ _).mpr ⟨Eq.trans a (l.trans (Eq.symm b)),l⟩
  rcases test with l|⟨u,v,a,b,n⟩
  · have k := wide_levels J.bounds l
    exact ⟨five_read r p J.radial (states J).1 k.1,five_read r q J.vertical (states J).2 k.2,
      cover_levels J.bounds l cl p (fun i j d g e => L _ _ d g (J.radial i j e)),
      cover_levels J.bounds l cl q (fun i j d g e => R _ _ d g (J.vertical i j e))⟩
  · have ll := mt (L _ _ (cl _ _ a b) (cl _ _ b a)) n
    have rr := mt (R _ _ (cl _ _ a b) (cl _ _ b a)) n
    exact ⟨shared r p J.radial (states J).1 ⟨[],u,v,ll⟩,
      shared r q J.vertical (states J).2 ⟨[],u,v,rr⟩,
      fills p cl a b (mt (J.radial _ _) ll),fills q cl a b (mt (J.vertical _ _) rr)⟩

theorem forced_feet (J : Join m x A P c e) (a : CoversFace P c) (b : CoversFace P e) : Feet P := by
  apply (feet_iff _).mpr
  intro u
  obtain ⟨v,l,k⟩ := a u
  obtain ⟨w,g,j⟩ := b u
  have L := J.radial _ _ k
  have R := J.vertical _ _ j
  exact ⟨⟨_,L,(Eq.symm l).trans L⟩,⟨_,Eq.trans g R,R⟩⟩

theorem two (J : Join m x A P c e) (n : OpenPair P) (a : CommonBit m x c)
    (b : CommonBit m x e) (l : CoversFace P c) : Options m x A := by
  obtain ⟨u,z⟩ := n
  obtain ⟨v,q,g⟩ := l u
  exact ⟨c,e,J.first,J.second,a,b,v,u,g,fun h =>
    z ((J.radial _ _ g).symm.trans (Eq.trans q (J.vertical _ _ h)))⟩

#print axioms wide_levels
#print axioms fills
#print axioms cover_levels
#print axioms evidence
#print axioms forced_feet
#print axioms two
end TwistStudy.Memory.React.Formation.Handoff.Meridian
