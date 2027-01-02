import Obelisk.Readings.OneOther
import ObeliskV6.Analysis.Record.PanelEntropy
import ObeliskV6.Analysis.Information.SignCircuitCut

/-! Finite shared XOR–AND programs. Every output points into the very same
program or to a constant. Width w permits fewer useful outputs by padding.
The decoder is a whole truth table with zero charge. Only change gates
cost a unit. The cost minimum uses positive width. -/
namespace PanelCost
open ObeliskV6.Analysis.Information.SignCircuitCut
open Perp LogicOfSigns
open Classical
noncomputable section

abbrev Input (n : ℕ) := Fin n → Bool
variable {n w : ℕ}

structure Encoder (n w : ℕ) where
  size : ℕ
  prog : Prog n size
  outs : Fin w → Bool ⊕ Fin size

def cost (Q : Encoder n w) := Q.prog.changeCount
def read (Q : Encoder n w) (x : Input n) (i : Fin w) :=
  Decider.eval ⟨Q.size,Q.prog,Q.outs i⟩ x

def panel (Q : Encoder n w) : List (↥(Set.univ : Set (Question (Input n)))) :=
  List.ofFn fun i : Fin w => ⟨fun x => read Q x i,Set.mem_univ _⟩

def exactRead (Q : Encoder n w) (f : Question (Input n)) :=
  ∃ g : Input w → Bool, ∀ x, g (read Q x) = f x

theorem padding {k : ℕ} (le : k ≤ w) (Q : Encoder n k) (f : Question (Input n))
    (h : exactRead Q f) : ∃ P : Encoder n w, cost P = cost Q ∧ exactRead P f := by
  obtain ⟨g,hg⟩ := h
  let P : Encoder n w := ⟨Q.size,Q.prog,fun i =>
    if a : i.val < k then Q.outs ⟨i.val,a⟩ else .inl false⟩
  refine ⟨P,rfl,fun v => g (fun i => v (Fin.castLE le i)),fun x => ?_⟩
  rw [← hg x]
  apply congrArg g
  funext i
  simp [read,P,i.isLt]

theorem decoder (Q : Encoder n w) (f : Question (Input n)) :
    Asymptotic.E (panel Q) f = 0 ↔ exactRead Q f := by
  rw [Asymptotic.zero_iff,Obelisk.recovery_iff_constant_on_fibres]
  have rows (x y : Input n) :
      Asymptotic.row (panel Q) x = Asymptotic.row (panel Q) y ↔ read Q x = read Q y := by
    rw [Asymptotic.row_eq]
    simp [panel,List.mem_ofFn,funext_iff]
  simp only [rows]
  constructor
  · intro h
    refine ⟨fun z => if hz : ∃ x, read Q x = z then f hz.choose else false, fun x => ?_⟩
    dsimp only
    split
    · rename_i hx; exact h _ _ hx.choose_spec
    · rename_i bad; exact (bad ⟨x,rfl⟩).elim
  · rintro ⟨g,h⟩ x y e
    rw [← h x, ← h y,e]

def repeatOutput (w : ℕ) (D : Decider n) : Encoder n w :=
  ⟨D.totalWires,D.prog,fun _ => D.out⟩

theorem repeat_exact (hw : 0 < w) (D : Decider n) (f : Question (Input n))
    (h : ∀ x, D.eval x = f x) : exactRead (repeatOutput w D) f :=
  ⟨fun y => y ⟨0,hw⟩, h⟩

def prices (w : ℕ) (f : Question (Input n)) :=
  {s : ℕ | ∃ Q : Encoder n w, cost Q = s ∧ exactRead Q f}

def J (w : ℕ) (f : Question (Input n)) := sInf (prices w f)

def scores (s w : ℕ) (f : Question (Input n)) :=
  {a : ℝ | ∃ Q : Encoder n w, cost Q ≤ s ∧ Asymptotic.E (panel Q) f = a}

def E (s w : ℕ) (f : Question (Input n)) := sInf (scores s w f)

theorem least (hw : 0 < w) (f : Question (Input n)) : IsLeast (prices w f) (J w f) := by
  obtain ⟨D,h⟩ := decider_universal n f
  exact ⟨Nat.sInf_mem (show (prices w f).Nonempty from
    ⟨_,repeatOutput w D,rfl,repeat_exact hw D f h⟩),fun _ h => Nat.sInf_le h⟩

theorem minimum (s : ℕ) (hw : 0 < w) (f : Question (Input n)) :
    IsLeast (scores s w f) (if s < J w f then 1 else 0) := by
  have bit (Q : Encoder n w) : Asymptotic.E (panel Q) f = 0 ∨
      Asymptotic.E (panel Q) f = 1 := by unfold Asymptotic.E; split <;> simp
  split
  · rename_i h
    have all (Q : Encoder n w) (hq : cost Q ≤ s) : Asymptotic.E (panel Q) f = 1 := by
      rcases bit Q with z|o
      · exact False.elim ((Nat.not_le_of_gt h)
          (((least hw f).2 ⟨Q,rfl,(decoder Q f).mp z⟩).trans hq))
      · exact o
    let blank : Encoder n w := ⟨n,.nil _,fun _ => .inl false⟩
    refine ⟨⟨blank,Nat.zero_le _,all blank (Nat.zero_le _)⟩,?_⟩
    rintro _ ⟨Q,hq,rfl⟩
    exact le_of_eq (all Q hq).symm
  · rename_i h
    obtain ⟨Q,hq,hf⟩ := (least hw f).1
    refine ⟨⟨Q,hq.le.trans (le_of_not_gt h),(decoder Q f).mpr hf⟩,?_⟩
    rintro _ ⟨P,_,rfl⟩
    rcases bit P with z|o
    · exact z.ge
    · exact zero_le_one.trans o.ge

theorem threshold (s : ℕ) (hw : 0 < w) (f : Question (Input n)) :
    E s w f = 1 ↔ s < J w f := by
  unfold E
  rw [(minimum s hw f).csInf_eq]
  split <;> simp_all

def costs (f : Question (Input n)) :=
  {k : ℕ | ∃ D : Decider n, D.changeCount = k ∧ ∀ x, D.eval x = f x}

def andCost (f : Question (Input n)) := sInf (costs f)

theorem complement (D : Decider n) :
    ∃ D' : Decider n, D'.changeCount = D.changeCount ∧ ∀ x, D'.eval x = !D.eval x := by
  rcases D with ⟨m,p,b|i⟩
  · exact ⟨⟨m,p,.inl (!b)⟩,rfl,fun _ => rfl⟩
  · let q : Prog m (m+2) := .cons (.const true) (.cons (.other i.castSucc (Fin.last m)) (.nil _))
    refine ⟨⟨m+2,p.trans q,.inr (Fin.last _)⟩,?_,?_⟩
    · simp [Decider.changeCount,Prog.changeCount_trans,q,Prog.changeCount]
    · intro x
      simp [Decider.eval,evalProg_trans,q,evalProg,evalGate,snocWire_last,snocWire_castSucc,otherOp]

theorem one (f : Question (Input n)) : J 1 f = andCost f := by
  have hl := least (by decide : 0 < 1) f
  have ex : (costs f).Nonempty := by
    obtain ⟨D,h⟩ := decider_universal n f
    exact ⟨_,D,rfl,h⟩
  apply le_antisymm
  · obtain ⟨D,h,e⟩ := Nat.sInf_mem ex
    exact hl.2 ⟨repeatOutput 1 D,h,repeat_exact (by decide) D f e⟩
  · obtain ⟨Q,hq,g,hg⟩ := hl.1
    let D : Decider n := ⟨Q.size,Q.prog,Q.outs 0⟩
    let u := fun b : Bool => g (fun _ => b)
    have hx (x : Input n) : u (D.eval x) = f x := by
      rw [← hg x]
      exact congrArg g (funext fun i => by rw [Subsingleton.elim i 0]; rfl)
    have law : OneOther.Law Bool.not := oneLaw_not
    have classify : (∀ b, u b = u false) ∨ (∀ b, u b = b) ∨ (∀ b, u b = !b) := by
      have cases2 := OneOther.exhaust law false
      cases h : u false <;> cases k : u true
      · exact .inl fun b => by rcases cases2 b with rfl|rfl <;> simp [h,k]
      · exact .inr (.inl fun b => by rcases cases2 b with rfl|rfl <;> simp [h,k])
      · exact .inr (.inr fun b => by rcases cases2 b with rfl|rfl <;> simp [h,k])
      · exact .inl fun b => by rcases cases2 b with rfl|rfl <;> simp [h,k]
    apply Nat.sInf_le
    rcases classify with c|i|neg
    · exact ⟨⟨Q.size,Q.prog,.inl (u false)⟩,hq,fun x => (c _).symm.trans (hx x)⟩
    · exact ⟨D,hq,fun x => (i _).symm.trans (hx x)⟩
    · obtain ⟨D',c,e⟩ := complement D
      exact ⟨D',c.trans hq,fun x => (e x).trans ((neg _).symm.trans (hx x))⟩
end
end PanelCost
