import Mathlib.FieldTheory.Finiteness
namespace Otherness.Loops
set_option autoImplicit false
abbrev X := Bool × Bool × Bool × Bool × Bool × Bool
def add : X → X → X
 | (a,b,c,d,e,f),(g,h,i,j,k,l) => (a^^g,b^^h,c^^i,d^^j,e^^k,f^^l)
def B : X → X → Bool
 | (a,b,c,d,e,f),(g,h,i,j,k,l) =>
    (a && h) ^^ (b && g) ^^ (c && j) ^^ (d && i) ^^ (e && l) ^^ (f && k)
def Z : X := (false,false,false,false,false,false)
def A : X := (true,false,false,false,false,false)
def D : X := (false,true,false,false,false,false)
def C : X := (false,false,true,false,false,false)
def F : X := (false,false,false,true,false,false)
def G : X := (false,false,false,false,true,false)
def run (w : List X) (p : X) := w.foldl (fun x q => if B x q then add x q else x) p
def record (w : List X) : X × Bool × Bool :=
  w.foldl (fun s q => (add s.1 q,s.2.1 ^^ B s.1 q,s.2.2 ^^ !(B s.1 q))) (Z,false,false)
def seven := [A,C,add A C,G,add A G,add C G,add (add A C) G]
def ten := [D,A,add D A,C,add C A,F,add F A,add C F,add (add C F) A,A]
set_option maxHeartbeats 12000000
set_option maxRecDepth 32000
theorem sevenId : ∀ p : X, run seven p = p := by decide +kernel
theorem tenId : ∀ p : X, run ten p = p := by decide +kernel
theorem composedId (p : X) : run (seven ++ ten) p = p := by
  unfold run
  rw [List.foldl_append]
  exact (congrArg (run ten) (sevenId p)).trans (tenId p)
theorem scores : record [] = (Z,false,false) ∧ record seven = (Z,false,true) ∧
    record ten = (Z,true,true) ∧ record (seven ++ ten) = (Z,true,false) := by exact ⟨rfl,rfl,rfl,rfl⟩
theorem impossible : ¬ ∃ decode : X → (X → X) → Bool × Bool,
    ∀ w, decode (record w).1 (run w) = (record w).2 := by
  rintro ⟨d,h⟩
  have e := h []
  have s := h seven
  rw [scores.1] at e
  rw [scores.2.1,show run seven = run [] from funext sevenId] at s
  exact (by decide : (false,false) ≠ (false,true)) (e.symm.trans s)
end Otherness.Loops
