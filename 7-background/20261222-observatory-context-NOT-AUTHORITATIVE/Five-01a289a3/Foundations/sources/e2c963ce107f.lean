import SevenEditBoundary
open Finset
namespace QB
open Space
 theorem nineWitness : Attained 4 5 := by
  obtain ⟨U,ft,M,P,R,pc,rc,pg,rg,pp,pr,rr⟩ := pool 3 5 (by decide) (by decide)
  have bg : M.A.Base M.h (16:ℤ) := ⟨M.hzero,M.unit,M.law,M.mass⟩
  obtain ⟨h,u,z,mass,f⟩ := M.A.constructLaw _ _ bg 5 P R pc rc pg rg pp pr rr
  have sz : (Fintype.card U : ℤ) = (16:ℤ)^2 := by
    rw [M.size]; norm_num
  obtain ⟨g,b,d,t⟩ := f
  have e := (M.A.editLaw h 16 5 sz z u mass g b d).2.2.2.mpr t
  have out : M.A.Beyond h 16 5 := by
    intro v bv
    by_contra! short
    have same := M.A.uniqueBall 16 9 (by rw [sz]; norm_num) h v g bv b (by omega) (by omega)
    rw [same] at short
    omega
  let S : Sample U 4 := ⟨M.A,h,u,M.size,mass,z⟩
  refine ⟨S.X,inferInstance,S.table,S.rank,S.count,S.preservesBeyond 5 out,?_⟩
  rw [S.transfer]
  exact e
end QB
#print axioms QB.nineWitness
#print axioms Obelisk.recovery_iff_constant_on_fibres
