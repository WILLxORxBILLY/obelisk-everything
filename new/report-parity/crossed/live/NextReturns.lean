import Certificates
import Next

/-! Use the exact machine of the language branch to read both certificates. -/
namespace NextReturns
open Net Future TraceNet Two
set_option autoImplicit false

variable {O : Type} (v : W → O)

theorem bridge (s t : W) :
    (Next.f22 v).run s = (Next.f22 v).run t ↔ Same appendStep v s t := by
  rw [Next.f22_exact]
  simp only [Next.same,Same,row,append_run]

def Crossed := ∀ (p : W) (a b : E),
   (Next.f22 v).run (p ++ [b,a]) = (Next.f22 v).run (p ++ [a,act a b])

theorem cross_iff : Crossed v ↔ Cross appendStep v := by
  simp only [Crossed,bridge,Cross,appendStep,List.append_assoc,List.singleton_append]
  exact ⟨fun h a b p => h p a b,fun h p a b => h a b p⟩

def Pass (u w : W) := Crossed v ∧
  (Next.f22 v).run u = (Next.f22 v).run [] ∧ (Next.f22 v).run w = (Next.f22 v).run []

theorem exact_test (r : Unordered appendStep v) :
    (Pass v total1 total2 ↔ ∀ s t, Endpoint.Match e s t → v s = v t) ∧
    (Pass v peak1 peak2 ↔ ∀ s t, Endpoint.Match e s t → v s = v t) := by
  simp only [Pass,cross_iff,bridge]
  exact ⟨total v r,peak v r⟩

#print axioms bridge
#print axioms cross_iff
#print axioms exact_test
end NextReturns
