import Obelisk.Recovery
import Mathlib.Data.Fin.VecNotation
set_option autoImplicit false
namespace Bridge
abbrev I := Fin 11
def B : I → I → Bool := ![![false,false,false,false,false,false,false,false,false,false,false],![false,false,true,true,true,true,true,true,false,false,false],![false,true,false,true,true,true,false,false,true,true,false],![false,true,true,false,true,false,true,false,true,false,true],![false,true,true,true,false,false,false,true,false,true,true],![false,true,true,false,false,false,true,true,true,true,false],![false,true,false,true,false,true,false,true,true,false,true],![false,true,false,false,true,true,true,false,false,true,true],![false,false,true,true,false,true,true,false,false,true,true],![false,false,true,false,true,true,false,true,true,false,true],![false,false,false,true,true,false,true,true,true,true,false]]
def third : I → I → I := ![![0,0,0,0,0,0,0,0,0,0,0],![0,0,5,6,7,2,3,4,0,0,0],![0,5,0,8,9,1,0,0,3,4,0],![0,6,8,0,10,0,1,0,2,0,4],![0,7,9,10,0,0,0,1,0,2,3],![0,2,1,0,0,0,8,9,6,7,0],![0,3,0,1,0,8,0,10,5,0,7],![0,4,0,0,1,9,10,0,0,5,6],![0,0,3,2,0,6,5,0,0,10,9],![0,0,4,0,2,7,0,5,10,0,8],![0,0,0,4,3,0,7,6,9,8,0]]
set_option maxHeartbeats 8000000
set_option maxRecDepth 4096
def mask (a x p : I) := if B a p then false else B x p
theorem geometry : (∀ x, B x x = false) ∧ (∀ x y, B x y = B y x) ∧
    (∀ x y, (∀ q, B x q = B y q) → x = y) := by decide +kernel
theorem completeEdges : ∀ x y, B x y = true →
    ∀ q, B (third x y) q = (B x q ^^ B y q) := by decide +kernel
theorem missing : ¬ ∃ z, ∀ q, B z q = (B 1 q ^^ B 8 q) := by decide +kernel
abbrev Rec {Y Z : Type} (r : I → Y) (t : I → Z) :=
  ∃ d : {y // ∃ i, r i = y} → Z, ∀ i, d ⟨r i,i,rfl⟩ = t i
theorem loss (a b : I) (h : B a b = true) :
    ¬ Rec (mask a) (fun x => decide (x = b)) := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  intro k
  have w : ∀ i j, B i j = true → third i j ≠ j ∧
      ∀ p, mask i (third i j) p = mask i j p := by decide +kernel
  obtain ⟨n,e⟩ := w a b h
  have f := k _ _ (funext e)
  simp [n] at f
theorem repair (a p : I) (h : B a p = true) :
    Rec (fun x => (mask a x,B x p)) id := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  have w : ∀ i j, B i j = true → ∀ x y, B x j = B y j →
      (∀ q, mask i x q = mask i y q) → x = y := by decide +kernel
  exact fun x y e => w a p h x y (congrArg Prod.snd e) (congrFun (congrArg Prod.fst e))

def fits (y w : I) := ∀ q, B q 1 = true → B (third q 1) y = true →
    B q w = true → third q w = third (third q 1) y
instance (y w : I) : Decidable (fits y w) := by unfold fits; infer_instance

theorem impossible (m : I → I → I)
    (s : ∀ x y z, m (m x y) z = m x (m y z))
    (t : ∀ x y, B x y = true → m x y = third x y) : False := by
  have k (y q : I) (u : B q 1 = true) (v : B (third q 1) y = true) :
      m q (m 1 y) = third (third q 1) y := by rw [← s,t q 1 u,t _ y v]
  have f (y : I) : fits y (m 1 y) := by
    intro q u v h
    exact (t _ _ h).symm.trans (k y q u v)
  have l : ∀ w, fits 8 w → w = 0 := by decide +kernel
  have r : ∀ w, fits 9 w → w = 0 := by decide +kernel
  have z := k 8 2 (by decide) (by decide)
  have d := k 9 2 (by decide) (by decide)
  rw [l _ (f 8)] at z
  rw [r _ (f 9)] at d
  exact (by decide : third (third 2 1) 8 ≠ third (third 2 1) 9) (z.symm.trans d)
end Bridge
