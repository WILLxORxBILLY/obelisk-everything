import Criterion

namespace Blind
open Obelisk.One PortPairs PortChoice Anonymous Classical
noncomputable section
variable {V P : Type} {G R T : Graph V} {H : Op P}

def Aut (G : Graph V) (v : V ≃ V) := ∀ a b, G (v a) (v b) ↔ G a b
def ThinAt (G : Graph V) (x : V) := ∀ u v, pinned G x u → pinned G x v →
  u ≠ Equiv.refl V → v ≠ Equiv.refl V → u = v

theorem path_one (h : Axiom H) (m : Room P) (x y : Act H) (p : P)
    (xp : x.val p = p) (yp : y.val p = p) : ∃ u, Iso u ∧ u x = y := by
  by_cases d : x = y
  · exact ⟨Equiv.refl _,fun _ _ => Iff.rfl,d⟩
  obtain ⟨w,_,u⟩ := midpoint h m x y ((shared h m _ _).mpr ⟨⟨p,xp,yp⟩,d⟩)
  exact ⟨turn h w,permute_iso (acts h w),u⟩

theorem path (h : Axiom H) (m : Room P) (x y : Act H) : ∃ u, Iso u ∧ u x = y := by
  obtain ⟨a,b,ab,v⟩ := x.property
  obtain ⟨c,d,cd,w⟩ := y.property
  have ea := ((fixes_both h m x ab).mpr (Subtype.ext v)).1
  have ec := ((fixes_both h m y cd).mpr (Subtype.ext w)).1
  by_cases eq : a = c
  · subst c
    exact path_one h m x y a ea ec
  have k := (fixes_both h m (pair H eq) eq).mpr rfl
  obtain ⟨i,s,u⟩ := path_one h m x _ a ea k.1
  obtain ⟨j,t,v⟩ := path_one h m _ y c k.2 ec
  exact ⟨i.trans j,fun l r => (t _ _).trans (s l r),by rw [Equiv.trans_apply,u,v]⟩

theorem transitive (r : Represents G R) (x y : V) : ∃ v, Aut G v ∧ v x = y := by
  obtain ⟨_,_,h,m,_,e,g,_⟩ := r
  obtain ⟨i,k,z⟩ := path h m (e x) (e y)
  exact ⟨(e.trans i).trans e.symm,by
    intro a b
    simp only [g,Equiv.trans_apply,Equiv.apply_symm_apply]
    exact k _ _,
    by simp only [Equiv.trans_apply,z,Equiv.symm_apply_apply]⟩

theorem homogeneous (r : Represents G R) (x : V) : ThinAt G x ↔ Thin G := by
  refine ⟨?_,fun t => t x⟩
  intro a y u v pu pv nu nv
  obtain ⟨i,b,rfl⟩ := transitive r x y
  have k (w : V ≃ V) (n : w ≠ Equiv.refl V) :
      (i.trans w).trans i.symm ≠ Equiv.refl V := by
    intro eq
    apply n
    apply Equiv.ext
    intro t
    obtain ⟨z,rfl⟩ := i.surjective t
    exact i.symm.injective (by simpa using (show i.symm (w (i z)) = z from DFunLike.congr_fun eq z))
  have j : ∀ l t, G l t ↔ G (i l) (i t) := fun l t => (b l t).symm
  have eq := a _ _ (pin_under i j pu) (pin_under i j pv) (k u nu) (k v nv)
  apply Equiv.ext
  intro t
  obtain ⟨z,rfl⟩ := i.surjective t
  exact i.symm.injective (DFunLike.congr_fun eq z)

theorem one_cell (r : Represents G R) (x : V) : Exact G ↔ ThinAt G x :=
  (criterion r).trans (homogeneous r x).symm

theorem witness_everywhere (r : Represents G R) (t : Represents G T) (d : R ≠ T) (x : V) :
    ∃ u, pinned G x u ∧ rename R u ≠ R := by
  by_contra no
  obtain ⟨P,H,h,m,n,e,g,i⟩ := r
  let _ := n
  have a (u) (p : pinned G x u) (ne : u ≠ Equiv.refl V) :=
    only_turn h m e g i p ne (not_not.mp (fun j => no ⟨u,p,j⟩))
  have q : ThinAt G x := fun u v b c l k => (a u b l).trans (a v c k).symm
  have w : Represents G R := ⟨P,H,h,m,n,e,g,i⟩
  exact d ((one_cell w x).mpr q _ _ w t)

theorem not_binary (r : Represents G R) (t : Represents G T) (d : R ≠ T) :
    ∃ U, Represents G U ∧ U ≠ R ∧ U ≠ T := by
  by_contra no
  have both (x) (u : V ≃ V) (p : pinned G x u) (f : rename R u = R) : rename T u = T := by
    by_contra nt
    apply no ⟨_,renamed t p,?_,nt⟩
    intro e
    have eq := f.trans e.symm
    apply d
    funext a b
    obtain ⟨c,rfl⟩ := u.surjective a
    obtain ⟨k,rfl⟩ := u.surjective b
    exact congrFun (congrFun eq c) k
  obtain ⟨_,_,h,m,n,e,g,i⟩ := r
  have r : Represents G R := ⟨_,_,h,m,n,e,g,i⟩
  obtain ⟨_,_,k,l,o,f,j,tj⟩ := t
  let _ := o
  have eq : conj e (turn h) = conj f (turn k) := by
    funext x
    obtain ⟨pu,nu⟩ := canonical_pin h m e g x
    apply only_turn k l f j tj pu nu
    apply both _ _ pu
    funext a b
    apply propext
    rw [rename,i,i,one,one,shared h m,shared h m]
    simp only [conj,Equiv.trans_apply,Equiv.apply_symm_apply,ne_eq,(turn h _).injective.eq_iff]
    apply and_congr_left'
    constructor
    · rintro ⟨p,ap,bp⟩
      have t := image_fix h (e x) _ ap
      have u := image_fix h (e x) _ bp
      rw [turn_twice h (e x) (e a)] at t
      rw [turn_twice h (e x) (e b)] at u
      exact ⟨_,t,u⟩
    · rintro ⟨p,ap,bp⟩
      exact ⟨_,image_fix h (e x) _ ap,image_fix h (e x) _ bp⟩
  apply d
  funext a b
  apply propext
  rw [i,tj,← read_exact h m e g,← read_exact k l f j,eq]
end
end Blind
-- AUDIT
#print axioms Blind.path_one
#print axioms Blind.path
#print axioms Blind.transitive
#print axioms Blind.homogeneous
#print axioms Blind.one_cell
#print axioms Blind.witness_everywhere
#print axioms Blind.not_binary
