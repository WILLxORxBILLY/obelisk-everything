import ChartDef
import Plane

/-! The three affine layers arise from the three nonzero vectors
of the residual anisotropic plane. No layer origins enter the record. -/

open Finset QB QB.Space
namespace Orbit
variable {V : Type} [Fintype V]

theorem makeChart (A : Space V) (h g : V → ℤ) (q : ℤ) (hq : 16 ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (hu : UnitS h) (e : V)
    (c : A.Corrected h g q e) (a b j : V) (S : Finset V)
    (f : A.Frame h g q e a b j S) : ∃ C : Chart V q, C.A = A ∧ C.h = h := by
  have ort (x : V) (hx : x ∈ S) : A.planeX a b e j S x :=
    ⟨(A.sym _ _).trans (f.sa _ hx), (A.sym _ _).trans (f.sb _ hx),
    (A.sym _ _).trans (f.se _ hx), (A.sym _ _).trans (f.sj _ hx),
    fun s hs => f.ss s x hs hx⟩
  obtain ⟨u,v,xu,xv,gu,gv,uv,cosets⟩ := A.plane g q hq size c.base a b e j
    f.ga f.gb f.ge f.gj f.ab f.ej ((A.sym _ _).trans f.ea) f.aj ((A.sym _ _).trans f.eb)
    f.bj S f.card f.zero (fun x hx y hy => f.add x y hx hy) f.gs ort
  let t := A.add a b
  let d := fun i : Fin 3 => if i = 0 then u else if i = 1 then v else A.add u v
  let r := fun i : Fin 3 => A.add t (d i)
  have cases3 (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  have dx (i : Fin 3) : A.planeX a b e j S (d i) := by
    rcases cases3 i with rfl|rfl|rfl
    · exact xu
    · exact xv
    change A.planeX a b e j S (A.add u v)
    refine ⟨?_,?_,?_,?_,?_⟩
    · rw [A.mul,xu.1,xv.1,one_mul]
    · rw [A.mul,xu.2.1,xv.2.1,one_mul]
    · rw [A.mul,xu.2.2.1,xv.2.2.1,one_mul]
    · rw [A.mul,xu.2.2.2.1,xv.2.2.2.1,one_mul]
    · intro s hs
      rw [A.mul,xu.2.2.2.2 _ hs,xv.2.2.2.2 _ hs,one_mul]
  have pol := c.base.2.2.1
  have gd (i : Fin 3) : g (d i) = -1 := by
    rcases cases3 i with rfl|rfl|rfl
    · exact gu
    · exact gv
    change g (A.add u v) = -1
    rw [pol,gu,gv,uv]
    decide
  have dd (i k : Fin 3) (ne : i ≠ k) : A.b (d i) (d k) = -1 := by
    have l : A.b u (A.add u v) = -1 := (A.radd u v).trans uv
    have m : A.b v (A.add u v) = -1 := by rw [A.mul,A.alt,mul_one,A.sym v u,uv]
    rcases cases3 i with rfl|rfl|rfl <;> rcases cases3 k with rfl|rfl|rfl
    · exact (ne rfl).elim
    · exact uv
    · exact l
    · exact (A.sym _ _).trans uv
    · exact (ne rfl).elim
    · exact m
    · exact (A.sym _ _).trans l
    · exact (A.sym _ _).trans m
    · exact (ne rfl).elim
  have gt : g t = -1 := by unfold t; rw [pol,f.ga,f.gb,f.ab]; decide
  have at' : A.b a t = -1 := (A.radd a b).trans f.ab
  have bt : A.b b t = -1 := by unfold t; rw [A.mul,A.alt,mul_one,A.sym b a,f.ab]
  have et : A.b e t = 1 := by unfold t; rw [A.mul,f.ea,f.eb,one_mul]
  have jt : A.b j t = 1 := by unfold t; rw [A.mul,A.sym j a,A.sym j b,f.aj,f.bj,one_mul]
  have st (s : V) (hs : s ∈ S) : A.b s t = 1 := by unfold t; rw [A.mul,f.sa s hs,f.sb s hs,one_mul]
  have td (i : Fin 3) : A.b t (d i) = 1 := by
    unfold t
    rw [A.sym,A.mul,A.sym _ a,A.sym _ b,(dx i).1,(dx i).2.1,one_mul]
  have rg (i : Fin 3) : g (r i) = 1 := by unfold r; rw [pol,gt,gd,td]; decide
  have ra (i : Fin 3) : A.b a (r i) = -1 := by unfold r; rw [A.mul,at',(dx i).1,mul_one]
  have rb (i : Fin 3) : A.b b (r i) = -1 := by unfold r; rw [A.mul,bt,(dx i).2.1,mul_one]
  have re (i : Fin 3) : A.b e (r i) = 1 := by unfold r; rw [A.mul,et,(dx i).2.2.1,mul_one]
  have rj (i : Fin 3) : A.b j (r i) = 1 := by unfold r; rw [A.mul,jt,(dx i).2.2.2.1,mul_one]
  have rs (i : Fin 3) (s : V) (hs : s ∈ S) : A.b s (r i) = 1 := by
    unfold r
    rw [A.mul,st _ hs,(dx i).2.2.2.2 _ hs,one_mul]
  have rr (i k : Fin 3) (ne : i ≠ k) : A.b (r i) (r k) = -1 := by
    unfold r
    rw [A.mul,A.sym _ t,A.radd,td,A.sym _ (d k),A.mul,A.sym _ t,td,A.sym (d k),dd i k ne,
      one_mul,one_mul]
  have shift (x y : V) : A.add (A.add t x) y = A.add x (A.add t y) := by
    rw [A.comm t x,A.assoc]
  have sum : A.add a b = A.add (r 0) (A.add (r 1) (r 2)) := by
    change t = A.add (A.add t u) (A.add (A.add t v) (A.add t (A.add u v)))
    rw [shift v,A.cancel,A.comm u v,A.cancel,A.assoc,A.double,A.zero]
  have cover (x : V) (gx : g x = 1) (ax : A.b a x = -1) (bx : A.b b x = -1)
      (ex : A.b e x = 1) (jx : A.b j x = 1) (sx : ∀ s ∈ S, A.b s x = 1) :
      ∃ i, A.add (r i) x ∈ S := by
    have xt : A.planeX a b e j S (A.add t x) := by
      refine ⟨?_,?_,?_,?_,?_⟩
      · rw [A.mul,at',ax]; decide
      · rw [A.mul,bt,bx]; decide
      · rw [A.mul,et,ex,one_mul]
      · rw [A.mul,jt,jx,one_mul]
      · intro s hs; rw [A.mul,st _ hs,sx _ hs,one_mul]
    rcases cosets _ xt with h0|h1|h2|h3
    · have tx : A.b t x = 1 := by
        unfold t; rw [A.sym,A.mul,A.sym _ a,A.sym _ b,ax,bx]; decide
      have bad := f.gs _ h0
      rw [pol,gt,gx,tx] at bad
      contradiction
    · exact ⟨0,by unfold r; rw [shift]; exact h1⟩
    · exact ⟨1,by unfold r; rw [shift]; exact h2⟩
    · exact ⟨2,by unfold r; rw [shift]; exact h3⟩
  exact ⟨⟨A,h,g,e,a,b,j,S,r,hq,size,hu,c,f,rg,ra,rb,re,rj,rs,rr,sum,cover⟩,rfl,rfl⟩
end Orbit
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Orbit.makeChart
