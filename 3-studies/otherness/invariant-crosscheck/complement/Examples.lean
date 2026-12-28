import Establish
namespace Models
open Incidence

def net {n m : Nat} (l r : Fin m → Fin n) : Net := ⟨Fin n,Fin m,l,r⟩
def path := net (n:=4) (m:=3) (fun i => i.castSucc) (fun i => i.succ)
def ring (n : Nat) [NeZero n] := net (n:=n) (m:=n) id (fun i => i+1)
def fork := net (n:=3) (m:=2) (fun _ => 0) (fun i => i.succ)
set_option maxRecDepth 8000
set_option maxHeartbeats 1500000
set_option synthInstance.maxSize 16384
set_option synthInstance.maxHeartbeats 1000000
theorem line :
    path.clean ∧
    (∀ i : Fin 4, ∃ j : Fin 4, path.partner i j ∧ ∀ k : Fin 4, path.partner i k → j = k) ∧
    path.partner (1 : Fin 4) (0 : Fin 4) ∧
    path.coherent (fun t => t = (2 : Fin 4)) ∧
    path.blocked (fun t => t = (2 : Fin 4)) (1 : Fin 4) ∧
    ¬ path.blocked (fun t => t = (2 : Fin 4)) (0 : Fin 4) ∧
    (0 : Fin 4) ≠ 2 ∧ (1 : Fin 4) ≠ 2 := by
  unfold Net.blocked Net.coherent Net.partner Net.clean Net.links
  simp only [path,net]
  decide

theorem triangle :
    (ring 3).clean ∧ (∀ i j : Fin 3, ¬ (ring 3).partner i j) := by
  unfold Net.clean Net.partner Net.links
  simp only [ring,net]
  decide

theorem pentagon :
    (ring 5).clean ∧
    (∀ i : Fin 5, ∃ j : Fin 5, (ring 5).links i j) ∧
    (∀ i j k : Fin 5, (ring 5).links i j → (ring 5).links j k → ¬ (ring 5).links k i) ∧
    (∀ i j : Fin 5, ¬ (ring 5).partner i j) := by
  unfold Net.clean Net.partner Net.links
  simp only [ring,net]
  decide

theorem twin :
    fork.clean ∧ fork.partner (0 : Fin 3) (1 : Fin 3) ∧
    fork.partner (0 : Fin 3) (2 : Fin 3) ∧ (1 : Fin 3) ≠ 2 := by
  unfold Net.clean Net.partner Net.links
  simp only [fork,net]
  decide
end Models
#print axioms Models.line
#print axioms Models.triangle
#print axioms Models.pentagon
#print axioms Models.twin
