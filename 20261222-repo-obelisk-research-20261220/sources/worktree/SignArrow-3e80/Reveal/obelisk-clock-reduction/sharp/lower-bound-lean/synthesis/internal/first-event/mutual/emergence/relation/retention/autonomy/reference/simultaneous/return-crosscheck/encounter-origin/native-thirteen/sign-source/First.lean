import Probe
namespace FirstVisit
open BoundaryFoundation Relational Receiver
open CommonOnly (aa bb abab)
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 20000

abbrev M := W → Bool
abbrev A : W := [false]
abbrev B : W := [true]
abbrev AB : W := [false,true]
abbrev BA : W := [true,false]
abbrev ABA : W := [false,true,false]
abbrev BAB : W := [true,false,true]
abbrev BBA : W := [true,true,false]
abbrev BAA : W := [true,false,false]
abbrev BABAB : W := [true,false,true,false,true]
abbrev C := BoundaryFoundation.code

-- Only unsigned incidence appears in the first-visit law.
def place (w : W) := (C w).val % 4
def NewAt (w : W) : Prop := ∀ j : Fin w.length, place (w.take j.val) ≠ place w
def apart (w : W) (c : Bool) := c == (place w == 1 || place w == 2)
def openAt (m : M) (w : W) := m w=false ∧ NewAt w
def Blind (m : M) := ∀ u v : W, openAt m u → openAt m v →
  ∀ a b : Bool, apart u a=apart v b → m (u++[a])=m (v++[b])
def Moves (m : M) := ∃ u v : W, openAt m u ∧ openAt m v ∧
  ∃ a b : Bool, m (u++[a]) ≠ m (v++[b])
def FreshLaw (m : M) := ∀ u : W, openAt m u → ∀ a, m (u++[a])=apart u a
def SquarePatch (m : M) :=
  m aa=m abab ∧ m bb=m abab ∧ m BAA=m BABAB
def Source (m : M) := m []=false ∧ Blind m ∧ Moves m
def State (m : M) (u : W) : Point := (C u,m u)
def Reusable (m : M) := ∀ u v, State m u=State m v → ∀ b, m (u++[b])=m (v++[b])
def Real (m : M) := Source m ∧ Doubles m ∧ Reusable m
def SeenSign (m : M) := State m []=(0,false) ∧ State m baba=(4,false) ∧
  m B=false ∧ m BABAB=true
theorem sites : NewAt [] ∧ NewAt A ∧ NewAt AB ∧ NewAt ABA ∧ NewAt B ∧
    NewAt BA ∧ NewAt BAB ∧ NewAt BBA ∧ ¬ NewAt baba := by
  unfold NewAt
  decide +kernel
theorem patch {m : M} (h : Doubles m) : SquarePatch m :=
  ⟨BoundaryFoundation.now (h []).2,
    (BoundaryFoundation.now (h []).1).symm.trans (BoundaryFoundation.now (h []).2),
    BoundaryFoundation.now (h B).2⟩

theorem orientation {m : M} (s : Source m) (eq : m aa=m abab) : FreshLaw m := by
  have start : openAt m [] := ⟨s.1,sites.1⟩
  have act (u) (h : openAt m u) (c : Bool) :
      m (u++[c])=if apart u c then m A else m B := by
    cases e : apart u c
    · exact s.2.1 u [] h start c true e
    · exact s.2.1 u [] h start c false e
  have diff : m A ≠ m B := by
    obtain ⟨u,v,hu,hv,a,b,k⟩ := s.2.2
    intro z
    apply k
    rw [act u hu,act v hv,z]
    simp
  have a : m A=true := by
    cases z : m A with
    | true => rfl
    | false =>
      have atA : openAt m A := ⟨z,sites.2.1⟩
      have atAB : openAt m AB := ⟨act A atA true |>.trans z,sites.2.2.1⟩
      have atABA : openAt m ABA := ⟨act AB atAB false |>.trans z,sites.2.2.2.1⟩
      have d : m aa=m B := act A atA false
      have e : m abab=m A := act ABA atABA true
      exact (diff (e.symm.trans (eq.symm.trans d))).elim
  have b : m B=false := by
    cases z : m B
    · rfl
    · exact (diff (a.trans z.symm)).elim
  intro u h c
  rw [act _ h,a,b]
  cases apart u c <;> rfl

theorem sign {m : M} (s : Source m) (eq : SquarePatch m) :
    FreshLaw m ∧ m B=false ∧ m BA=false ∧ m BAB=false ∧ m baba=false ∧
    m aa=true ∧ m abab=true ∧ m BABAB=true ∧ SeenSign m ∧ Break m := by
  have f := orientation s eq.1
  have a : m B=false := f [] ⟨s.1,sites.1⟩ true
  have t : openAt m B := ⟨a,sites.2.2.2.2.1⟩
  have b : m BA=false := f B t false
  have u : openAt m BA := ⟨b,sites.2.2.2.2.2.1⟩
  have c : m BAB=false := f BA u true
  have v : openAt m BAB := ⟨c,sites.2.2.2.2.2.2.1⟩
  have d : m baba=false := f BAB v false
  have p : m abab=true := eq.2.1.symm.trans (f B t true)
  have e : m BABAB=true := eq.2.2.symm.trans (f BA u false)
  exact ⟨f,a,b,c,d,eq.1.trans p,p,e,⟨Prod.ext rfl s.1,Prod.ext rfl d,a,e⟩,
    fun j => Bool.noConfusion (p.symm.trans ((BoundaryFoundation.now j).trans d))⟩

def path (m : M) : Nat → W
  | 0 => []
  | n+1 => let w := path m n
           w++[Native.next (State m w)]
def contact (m : M) (n : Nat) := Native.next (State m (path m n))
def Turn4 (m : M) (n : Nat) :=
  contact m n ≠ contact m (n+1) ∧ contact m (n+1) ≠ contact m (n+2) ∧
  contact m (n+2)=contact m (n+3)
theorem four {m : M} (s : Source m) (eq : SquarePatch m) :
    path m 6=[true,false,true,false,true,true] ∧ Turn4 m 2 := by
  obtain ⟨_,a,b,c,d,_,_,e,_⟩ := sign s eq
  have p0 : contact m 0=true := by change Native.next (C [],m [])=_; rw [s.1];rfl
  have p1 : path m 1=B := by change path m 0++[contact m 0]=_;rw [p0];rfl
  have t1 : contact m 1=false := by rw [contact,p1,State,a];rfl
  have p2 : path m 2=BA := by change path m 1++[contact m 1]=_;rw [p1,t1];rfl
  have t2 : contact m 2=true := by rw [contact,p2,State,b];rfl
  have p3 : path m 3=BAB := by change path m 2++[contact m 2]=_;rw [p2,t2];rfl
  have t3 : contact m 3=false := by rw [contact,p3,State,c];rfl
  have p4 : path m 4=baba := by change path m 3++[contact m 3]=_;rw [p3,t3];rfl
  have t4 : contact m 4=true := by rw [contact,p4,State,d];rfl
  have p5 : path m 5=BABAB := by change path m 4++[contact m 4]=_;rw [p4,t4];rfl
  have t5 : contact m 5=true := by rw [contact,p5,State,e];rfl
  constructor
  · change path m 5++[contact m 5]=_
    rw [p5,t5];rfl
  · unfold Turn4
    rw [t2,t3,t4,t5];decide
end FirstVisit
