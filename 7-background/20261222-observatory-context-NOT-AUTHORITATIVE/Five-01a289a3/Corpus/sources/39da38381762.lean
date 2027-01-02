import Rigidity
import Frame
import MakeChart
open Finset QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {V W : Type} [Fintype V] [Fintype W] {q : ℤ}

variable {I J N : Type} [Fintype I] [Fintype J] [Fintype N]

def Gives (A : Space V) (h : V → ℤ) (L : N → N → N → Prop) :=
  ∃ f : N → V, Function.Injective f ∧
    (∀ x y, A.Full h x y = 1 → ∃ j, f j = y) ∧
    ∀ i j k, L i j k ↔ A.b (f i) (f j) = -1 ∧ h (f i) = 1 ∧
      h (f j) = 1 ∧ h (f k) = 1 ∧ A.add (f i) (f j) = f k

theorem readCount (A : Space V) (h : V → ℤ) (L : N → N → N → Prop)
    (rec : Gives A h L) : triples (projected L) = triples (A.Full h) := by
  obtain ⟨f,inj,complete,lines⟩ := rec
  have r := (A.reg h).2
  have yes (x y : V) (ne : A.Full h x y ≠ 0) : A.Full h x y = 1 :=
    ((r.2.2 x y).resolve_left ne).1
  have l (i j : N) : projected L i j = A.Full h (f i) (f j) := by
    have eq : (∃ k, L i j k) ↔ A.Full h (f i) (f j) = 1 := by
      constructor
      · rintro ⟨k,hk⟩
        obtain ⟨b,s,t,u,v⟩ := (lines i j k).mp hk
        simp [Full,line,allBit,b,s,t,u,v]
      · intro a
        obtain ⟨k,hk⟩ := complete _ _ ((r.2.1 _ _).trans a)
        refine ⟨k,(lines i j k).mpr ?_⟩
        rw [hk]
        simpa [Full,line,allBit] using a
    unfold projected
    rw [eq]
    rcases r.2.2 (f i) (f j) with v|⟨v,_⟩ <;> simp [v]
  have row (x : V) : (∑ j, A.Full h x (f j)) = ∑ y, A.Full h x y := by
    calc
      _ = ∑ y ∈ univ.image f, A.Full h x y := (sum_image (fun _ _ _ _ t => inj t)).symm
      _ = _ := by
        apply sum_subset (subset_univ _)
        intro y _ absent
        by_contra! ne
        obtain ⟨j,hj⟩ := complete _ _ (yes _ _ ne)
        exact absent (mem_image.mpr ⟨j,mem_univ _,hj⟩)
  have mass : tot (projected L) = tot (A.Full h) := by
    unfold tot
    simp only [l,row]
    rw [sum_comm]
    conv => rhs; rw [sum_comm]
    apply sum_congr rfl
    intro y _
    simpa only [r.1 y] using row y
  rw [triples,triples,mass]

structure Minimum (T : Table I) (m k : ℕ) : Prop where
  big : 16 ≤ (2:ℤ)^m
  step : 2*(k:ℤ) = 2^m+2
  rank : T.Rank (2*m)
  pop : T.profiles.card = Table.limit m + 1
  out : T.space.Beyond T.H ((2:ℤ)^m) k
  equality : 16*triples (T.space.Full T.H) = ((2:ℤ)^m)^3-2*2^m

theorem chartOf (T : Table I) (m k : ℕ) (h : Minimum T m k) :
    ∃ C : Chart T.V ((2:ℤ)^m), C.A = T.space ∧ C.h = T.H := by
  obtain ⟨⟨g,e⟩,c,_⟩ := (T.correction m k h.big h.step h.rank h.pop h.out).2.1.mp h.equality
  obtain ⟨a,b,j,S,f⟩ := T.space.makeFrame T.H g m _ rfl h.big (T.size h.rank) e c
  exact makeChart _ _ _ _ h.big (T.size h.rank) T.hu _ c a b j S f

theorem sameSize (q t : ℤ) (a : 16 ≤ q) (b : 16 ≤ t)
    (w : q^3 - 2*q = t^3 - 2*t) : q = t := by
  have p : 0 < q^2 + q*t + t^2 - 2 := by
    nlinarith [mul_nonneg (show 0 ≤ q by omega) (show 0 ≤ t by omega)]
  have z : (q-t)*(q^2+q*t+t^2-2) = 0 := by linear_combination w
  exact sub_eq_zero.mp ((mul_eq_zero.mp z).resolve_right p.ne')

theorem orbitFromTriples (T : Table I) (U : Table J) (m k n l : ℕ)
    (a : Minimum T m k) (b : Minimum U n l) (L : N → N → N → Prop)
    (t : Gives T.space T.H L) (u : Gives U.space U.H L) :
    (2:ℤ)^m = 2^n ∧ Same T.space T.H U.space U.H := by
  have size := sameSize _ _ a.big b.big (by
    rw [←a.equality,←b.equality,←readCount _ _ L t,←readCount _ _ L u])
  obtain ⟨C,x,y⟩ := chartOf T m k a
  have v := chartOf U n l b
  rw [←size] at v
  obtain ⟨D,x',y'⟩ := v
  refine ⟨size,?_⟩
  rw [←x,←y] at t ⊢
  rw [←x',←y'] at u ⊢
  obtain ⟨f,i,c,r⟩ := t
  obtain ⟨g,j,d,s⟩ := u
  obtain ⟨F,h⟩ := C.record D L f i c r g j d s
  exact rigid (C := C) (D := D) ⟨F,h⟩
