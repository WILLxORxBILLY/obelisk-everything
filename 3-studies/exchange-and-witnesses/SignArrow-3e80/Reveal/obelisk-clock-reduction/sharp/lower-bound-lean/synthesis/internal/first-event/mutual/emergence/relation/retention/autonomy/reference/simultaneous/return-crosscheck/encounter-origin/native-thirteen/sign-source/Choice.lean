import Closure
namespace FirstVisit
open BoundaryFoundation Relational Receiver Catalog
open CommonOnly (aa bb abab I idx)
open EncounterOrigin (Reads)
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 20000

-- A comparison that never changes on a fresh fork cannot hide its first output later.
theorem constant {m : M} (d : Doubles m) (o : m []=false)
    (z : ∀ w, openAt m w → ∀ c, m (w++[c])=false) : ∀ w, m w=false := by
  have edge (w : W) (i : I) (j : I) (c : Bool) (h : rowM m i=false)
      (g : (idx w=i ∧ idx (w++[c])=j) ∧ NewAt w) : rowM m j=false := by
    have a : m w=false := (normal d _).trans ((congrArg _ g.1.1).trans h)
    exact ((normal d _).trans (congrArg (rowM m) g.1.2)).symm.trans (z _ ⟨a,g.2⟩ c)
  have r0 : rowM m 0=false := o
  have r1 := edge [] 0 1 false r0 (by unfold NewAt; decide +kernel)
  have r2 := edge [] 0 2 true r0 (by unfold NewAt; decide +kernel)
  have r8 := edge A 1 8 false r1 (by unfold NewAt; decide +kernel)
  have r3 := edge A 1 3 true r1 (by unfold NewAt; decide +kernel)
  have r4 := edge B 2 4 false r2 (by unfold NewAt; decide +kernel)
  have r5 := edge AB 3 5 false r3 (by unfold NewAt; decide +kernel)
  have r14 := edge AB 3 14 true r3 (by unfold NewAt; decide +kernel)
  have r15 := edge BA 4 15 false r4 (by unfold NewAt; decide +kernel)
  have r6 := edge BA 4 6 true r4 (by unfold NewAt; decide +kernel)
  have r12 := edge ABA 5 12 false r5 (by unfold NewAt; decide +kernel)
  have r9 := edge BBA 14 9 false r14 (by unfold NewAt; decide +kernel)
  have r16 := edge (aa++B) 15 16 false r15 (by unfold NewAt; decide +kernel)
  have r7 := edge BAB 6 7 false r6 (by unfold NewAt; decide +kernel)
  have r10 := edge aaab 12 10 true r12 (by unfold NewAt; decide +kernel)
  have r11 := edge aaba 16 11 false r16 (by unfold NewAt; decide +kernel)
  have r13 := edge (BAA++BA) 10 13 false r10 (by unfold NewAt; decide +kernel)
  have cases17 : ∀ i : I, i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨
      i=9 ∨ i=10 ∨ i=11 ∨ i=12 ∨ i=13 ∨ i=14 ∨ i=15 ∨ i=16 := by decide
  intro w
  rw [normal d]
  rcases cases17 (idx w) with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> rw [h] <;> assumption

abbrev Policy := Bool → Bool → Bool
def phase (w : W) := place w == 1 || place w == 2
def emits (p : Policy) (m : M) (w : W) := p (m w) (phase w)
def equality : Policy := fun b t => b == t
def Fair (p : Policy) := ∀ b, p b false ≠ p b true
def Feedback (m : M) (p : Policy) := ∃ u v, phase u=phase v ∧ emits p m u ≠ emits p m v
def Starts (m : M) (p : Policy) := m [emits p m []]=false
def Base (m : M) := m []=false ∧ Blind m ∧ Doubles m
def Loop (m : M) (p : Policy) :=
  Base m ∧ Fair p ∧ Feedback m p ∧ Starts m p
def go (m : M) (p : Policy) : Nat → W
  | 0 => []
  | n+1 => let w := go m p n
           w++[emits p m w]
def sent (m : M) (p : Policy) (n : Nat) := emits p m (go m p n)
theorem wakes {m : M} {p : Policy} (h : Loop m p) : Source m := by
  refine ⟨h.1.1,h.1.2.1,?_⟩
  by_contra silent
  have alloff := constant h.1.2.2 h.1.1 (by
    intro w a c
    have e : m (w++[c])=m [emits p m []] := by
      by_contra z
      exact silent ⟨w,[],a,⟨h.1.1,sites.1⟩,c,emits p m [],z⟩
    exact e.trans h.2.2.2)
  obtain ⟨u,v,g,k⟩ := h.2.2.1
  apply k
  rw [emits,emits,alloff,alloff,g]
theorem selector {m : M} {p : Policy} (h : Loop m p) : p=equality := by
  have s := wakes h
  have a : m A=true := orientation s (patch h.1.2.2).1 [] ⟨s.1,sites.1⟩ false
  have c : p false false=true := by
    have g := h.2.2.2
    unfold Starts emits at g
    rw [s.1,show phase []=false by rfl] at g
    cases b : p false false
    · rw [b] at g
      exact (clash a g).elim
    · rfl
  have j : p false false≠p true false ∨ p false true≠p true true := by
    obtain ⟨u,v,g,k⟩ := h.2.2.1
    unfold emits at k
    rw [g] at k
    by_contra t
    have l : p false false=p true false := Classical.byContradiction fun a => t (Or.inl a)
    have r : p false true=p true true := Classical.byContradiction fun a => t (Or.inr a)
    apply k
    cases m u <;> cases m v <;> cases phase v <;> simp only [l,r]
  have test : ∀ a b c d : Bool, a≠b → c≠d → a=true → (a≠c ∨ b≠d) →
      a=true ∧ b=false ∧ c=false ∧ d=true := by decide
  obtain ⟨l,r,k,t⟩ := test _ _ _ _ (h.2.1 false) (h.2.1 true) c j
  funext m b
  cases m <;> cases b
  · exact l
  · exact r
  · exact k
  · exact t

theorem guided (m : M) (w : W) :
    emits equality m w=Native.next (State m w) := by
  have a : ∀ b : Bool, ∀ q : ObeliskV6.Bridges.QuaternionClass.Q,
      equality b (q.val%4==1 || q.val%4==2)=Native.next (q,b) := by decide +kernel
  exact a _ _
theorem follows (m : M) (n : Nat) : go m equality n=path m n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [go,path,ih,guided]
theorem unavoidable {m : M} {p : Policy} (h : Loop m p) :
    SeenSign m ∧ Break m ∧ p=equality ∧
    go m p 6=[true,false,true,false,true,true] ∧
    sent m p 2≠sent m p 3 ∧ sent m p 3≠sent m p 4 ∧ sent m p 4=sent m p 5 := by
  have a := wakes h
  have e := patch h.1.2.2
  obtain ⟨_,_,_,_,_,_,_,_,k,j⟩ := sign a e
  refine ⟨k,j,selector h,?_⟩
  rw [selector h]
  simp only [sent,follows,guided]
  exact four a e

theorem witness : Loop expected equality := by
  refine ⟨⟨lawful.1.1,lawful.1.2.1,lawful.2.1⟩,?_,?_,?_⟩
  · unfold Fair equality;decide
  · exact ⟨[],aa,by decide +kernel,by decide +kernel⟩
  · rfl
theorem iff (m : M) (p : Policy) :
    (Loop m p ∧ Reusable m) ↔ (m=expected ∧ p=equality) := by
  constructor
  · rintro ⟨h,r⟩
    exact ⟨unique ⟨wakes h,h.1.2.2,r⟩,selector h⟩
  · rintro ⟨rfl,rfl⟩
    exact ⟨witness,lawful.2.2⟩
end FirstVisit
