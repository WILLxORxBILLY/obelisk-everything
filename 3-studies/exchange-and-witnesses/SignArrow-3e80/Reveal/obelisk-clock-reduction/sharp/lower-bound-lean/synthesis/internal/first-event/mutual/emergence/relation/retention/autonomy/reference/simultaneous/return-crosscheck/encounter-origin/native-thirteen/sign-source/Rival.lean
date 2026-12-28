import Wound
namespace Charge
open Receiver BoundaryFoundation Relational FirstVisit
open EncounterOrigin (Reads)
open CommonOnly (aa bb abab)
open ObeliskV6.Bridges.QuaternionClass (Q)
open Native (Seed embed)
set_option autoImplicit false
set_option maxHeartbeats 650000
set_option maxRecDepth 16000

def mark (w : W) := (atWord early w).2
theorem pair (w : W) : State mark w=atWord early w := Prod.ext (Receiver.product _ _).symm rfl
theorem saturated : ∀ q : Q, ∀ m c b : Bool, (move early (move early (q,m) c) b).2=true :=
  by decide +kernel
theorem filled (p : W) (c b : Bool) : mark (p++[c,b])=true := by
  have h : atWord early (p++[c,b])=move early (move early (atWord early p) c) b := by
    simp only [atWord,List.foldl_append,List.foldl_nil,List.foldl_cons]
  rw [mark,h]
  exact saturated _ _ _ _
theorem remains (w : W) (h : mark w=true) (t : W) : mark (w++t)=true := by
  induction t using List.reverseRecOn with
  | nil => simpa only [List.append_nil] using h
  | append_singleton t b ih =>
    rw [← List.append_assoc,mark,snoc,← pair,State,ih]
    exact (by decide +kernel : ∀ q : Q, ∀ c, response early (q,true) c=true) _ _
theorem law : Doubles mark := by
  have all (p : W) (c b : Bool) : Future mark (p++[c,b])=fun _ => true :=
    funext (remains _ (filled p c b))
  intro p
  constructor
  · exact (all p false false).trans (all p true true).symm
  · have e : p++abab=(p++AB)++AB := by rw [List.append_assoc];rfl
    change Future mark (p++aa)=Future mark (p++abab)
    rw [e]
    exact (all p false false).trans (all (p++AB) false true).symm
theorem doubled {m : M} (h : Doubles m) : Doubles (State m) := by
  have q := (triangle.mp instance8).1
  intro p
  constructor
  · funext t
    exact Prod.ext (congrFun (q p).1 t) (congrFun (h p).1 t)
  · funext t
    exact Prod.ext (congrFun (q p).2 t) (congrFun (h p).2 t)

theorem other : ¬ Blind mark := by
  intro t
  have e := t [] B ⟨rfl,sites.1⟩ ⟨rfl,sites.2.2.2.2.1⟩ true false (by decide +kernel)
  exact (by decide +kernel : mark B ≠ mark BA) e

theorem noMeeting (w : W) : State mark w ≠ (4,false) := by
  induction w using List.reverseRecOn with
  | nil => decide +kernel
  | append_singleton w c ih =>
    cases w using List.reverseRecOn with
    | nil => cases c <;> decide +kernel
    | append_singleton p b =>
      intro k
      have a : mark ((p++[b])++[c])=false := (Prod.mk.inj k).2
      rw [List.append_assoc] at a
      exact clash (filled p b c) a

theorem stepMark (u : W) (b : Bool) :
    mark (u++[b])=response early (State mark u) b := by rw [pair,mark,snoc];rfl
theorem reusable : Reusable mark := by
  intro u v e b
  rw [stepMark,stepMark,e]
theorem linked :
    mark []=false ∧ Doubles mark ∧ Reusable mark ∧ Fair equality ∧
    Feedback mark equality ∧ Starts mark equality ∧ ¬ Blind mark ∧
    ¬ SeenSign mark ∧ ¬ Break (State mark) ∧
    (∀ q m, move first (q,m) true=move early (q,m) true) := by
  refine ⟨rfl,law,reusable,witness.2.1,
    ⟨[],aa,by decide +kernel,by decide +kernel⟩,rfl,other,fun h => noMeeting _ h.2.1,?_,?_⟩
  · intro b
    apply b
    rw [show State mark=atWord early from funext pair]
    exact (predicts _ _ _).mpr (by decide +kernel)
  · decide +kernel

theorem pairEq (u : W) (b : Bool) : FirstVisit.phase (u++[b])= !FirstVisit.phase u := by
  have a : ∀ q : Q, ∀ c : Bool,
      ((Receiver.shift q c).val%4==1 || (Receiver.shift q c).val%4==2) =
      !((q.val%4==1) || (q.val%4==2)) := by decide +kernel
  unfold FirstVisit.phase place C
  rw [BoundaryFoundation.join]
  simp only [BoundaryFoundation.code,(ObeliskV6.Bridges.QuaternionClass.one_mul _).2,
    ← Receiver.multiplication]
  exact a _ _

theorem never (n : Nat) : ¬Turn4 mark n := by
  let u := path mark n
  have l : path mark (n+2)=u++[contact mark n,contact mark (n+1)] := by
    change (u++[contact mark n])++[contact mark (n+1)]=_
    rw [List.append_assoc];rfl
  have k : mark (path mark (n+2))=true := by rw [l];exact filled _ _ _
  have j : path mark (n+3)=path mark (n+2)++[contact mark (n+2)] := rfl
  intro h
  have b := h.2.2
  change Native.next (State mark (path mark (n+2)))=Native.next (State mark (path mark (n+3))) at b
  rw [← guided,← guided,emits,emits,j,remains _ k,k,pairEq] at b
  exact (by decide : ∀ v, equality true v ≠ equality true (!v)) _ b

def traceMark (alt : Bool) := if alt then mark else expected
theorem matching (alt : Bool) (w : W) : State (traceMark alt) w=atWord (rule alt) w := by
  cases alt
  · exact point w
  · exact pair w
theorem physical (s : Seed) (alt : Bool) (n : Nat) :
    Encounter.run (hold s alt) (n*8) (Native.startBox s)=
      embed s (State (traceMark alt) (path (traceMark alt) n)) := by
  induction n with
  | zero => rw [matching];exact Native.blank s
  | succ n ih =>
    rw [Nat.succ_mul,Encounter.add,ih,matching,autonomous _ _ _ (valid _ _),
      matching,path,snoc,matching]
theorem meeting (s : Seed) :
    (∀ w, walk s false w=Native.device s w) ∧
    (∀ z, pulse s false (some true) z=pulse s true (some true) z) ∧
    (∀ t, walk s true (abab++t)=walk s true (baba++t)) ∧
    (∀ n, ¬Turn4 (traceMark true) n) ∧
    Turn4 (traceMark false) 2 := by
  refine ⟨fun w => by rw [allWords,Native.interaction];rfl,?_,?_,never,(four lawful.1 (patch lawful.2.1)).2⟩
  · intro z
    simp only [pulse,Option.getD_some,load,Bool.not_true,Bool.false_and,Bool.true_and]
  · intro t
    rw [allWords,allWords]
    exact congrArg (embed s) (congrFun ((predicts early abab baba).mpr (by decide +kernel)) t)

def branch (b : Bool) := if b then baba else abab
theorem tagPrice {Y X Z : Type} (g : Bool → X) (f : Bool → Z)
    (e : g false=g true) (k : f false≠f true) (tag : Bool → Y) :
    Reads (fun i => (g i,tag i)) f ↔ tag false≠tag true := by
  rw [Reads,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro a h
    exact k (a false true (Prod.ext e h))
  · intro h i j e
    have p := (Prod.mk.inj e).2
    cases i <;> cases j
    · rfl
    · exact (h p).elim
    · exact (h p.symm).elim
    · rfl
theorem repair (s : Seed) {Y : Type} (tag : Bool → Y) :
    Reads (fun i => (walk s true (branch i),tag i))
      (fun i => Future (Native.answer s) (branch i)) ↔ tag false≠tag true := by
  have e := (meeting s).2.2.1 []
  simp only [List.append_nil] at e
  exact tagPrice (fun i => walk s true (branch i))
    (fun i => Future (Native.answer s) (branch i)) e (Native.observer s).2.1 tag
end Charge
