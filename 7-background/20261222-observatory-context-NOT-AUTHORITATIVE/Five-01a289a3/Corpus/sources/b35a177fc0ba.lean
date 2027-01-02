import Obelisk.Recovery
import ObeliskV6.Forms.HarmonicQuadruple

/-! The choice of harmonic quadruple orbit fixes the available observations. -/

/- A pointed action. No sign operation, arithmetic or finite carrier is assumed.
   Word, its product and the generator labels are the actual v6 definitions. -/
namespace Recovery
open ObeliskV6.Forms.HarmonicQuadruple (Word wX wZ wXZ)

def half : Word := ⟨true,false,false⟩
variable {S : Type} (x z : S → S) (p : S)

def test : Prop :=
  x (z (x (z p))) = z (x (z (x p))) ∧ x (z (x (z p))) ≠ p

-- f labels reachable states. Distinct words must act differently somewhere,
-- even when they have the same value at p.
def realizes : Prop :=
  ∃ f : Word → S, f Word.one = p ∧
    (∀ a, f (wX.mul a) = x (f a)) ∧ (∀ a, f (wZ.mul a) = z (f a)) ∧
    ∀ a b : Word, (∀ w : Word, f (a.mul w) = f (b.mul w)) → a = b

def path : Word → S
  | ⟨false,false,false⟩ => p
  | ⟨false,true,false⟩ => x p
  | ⟨false,false,true⟩ => z p
  | ⟨false,true,true⟩ => x (z p)
  | ⟨true,false,false⟩ => x (z (x (z p)))
  | ⟨true,true,false⟩ => z (x (z p))
  | ⟨true,false,true⟩ => x (z (x p))
  | ⟨true,true,true⟩ => z (x p)

set_option maxHeartbeats 800000 in
theorem recovery (xx : ∀ s, x (x s) = s) (zz : ∀ s, z (z s) = s) :
    test x z p ↔ realizes x z p := by
  have run (f : Word → S) (fx : ∀ a, f (wX.mul a) = x (f a))
      (fz : ∀ a, f (wZ.mul a) = z (f a)) (a w : Word) :
      f (a.mul w) = path x z (f w) a := by
    obtain ⟨s,i,j⟩ := a
    obtain ⟨u,v,t⟩ := w
    cases s <;> cases i <;> cases j <;>
      simp only [path, ← fx, ← fz, wX, wZ, Word.mul, Bool.false_and, Bool.true_and,
        Bool.false_xor, Bool.true_xor, Bool.not_not] <;> cases u <;> cases v <;> rfl
  constructor
  · rintro ⟨cl, ne⟩
    let f := path x z p
    have fx : ∀ w, f (wX.mul w) = x (f w) := by
      rintro ⟨_|_, _|_, _|_⟩ <;> simp [f, path, wX, Word.mul, xx]
    have fz : ∀ w, f (wZ.mul w) = z (f w) := by
      rintro ⟨_|_, _|_, _|_⟩ <;> simp [f, path, wZ, Word.mul, cl, zz]
    refine ⟨f,rfl,fx,fz,?_⟩
    have shift (a b c : Word) (e : f b = f c) : f (a.mul b) = f (a.mul c) := by
      rw [run f fx fz,run f fx fz,e]
    have assoc (a b c : Word) : (a.mul b).mul c = a.mul (b.mul c) := by
      obtain ⟨_,_,j⟩ := a
      obtain ⟨_,i,k⟩ := b
      obtain ⟨_,l,_⟩ := c
      simp only [Word.mul]
      cases j <;> cases i <;> cases k <;> cases l <;> simp
    have ident (a : Word) : Word.one.mul a = a ∧ a.mul Word.one = a ∧
        a.inv.mul a = Word.one ∧ a.mul a.inv = Word.one := by
      obtain ⟨_|_,_|_,_|_⟩ := a <;> exact ⟨rfl,rfl,rfl,rfl⟩
    have kernel (g : Word) (k : ∀ w, f (g.mul w) = f w) : g = Word.one := by
      apply Classical.byContradiction
      intro bad
      have hit : g = half ∨ ∃ u v : Word, u.mul (g.mul v) = half ∧
          u.mul (v.mul g) = Word.one := by
        suffices g = half ∨ (wX.mul g).inv.mul (g.mul wX) = half ∨
            (wZ.mul g).inv.mul (g.mul wZ) = half by
          rcases this with h|h|h
          · exact .inl h
          · exact .inr ⟨_,wX,h,(ident _).2.2.1⟩
          · exact .inr ⟨_,wZ,h,(ident _).2.2.1⟩
        obtain ⟨_|_,_|_,_|_⟩ := g <;>
          first | exact (bad rfl).elim | exact .inl rfl
                | exact .inr (.inl rfl) | exact .inr (.inr rfl)
      rcases hit with rfl | ⟨u,v,h1,h2⟩
      · exact ne (k Word.one)
      have e := k Word.one
      rw [(ident g).2.1] at e
      have r := shift v _ _ e
      rw [(ident v).2.1] at r
      have eq := shift u _ _ ((k v).trans r.symm)
      rw [h1,h2] at eq
      exact ne eq
    intro a b h
    have e : a.inv.mul b = Word.one := by
      apply kernel
      intro w
      have r := shift a.inv _ _ (h w)
      rw [← assoc, ← assoc, (ident a).2.2.1, (ident w).1] at r
      exact r.symm
    have u := congrArg (fun t => a.mul t) e
    simp only [← assoc, (ident a).2.2.2, (ident b).1, (ident a).2.1] at u
    exact u.symm
  · rintro ⟨f,h,fx,fz,sep⟩
    have cl : x (z (x (z p))) = f half := by rw [← h, ← fz, ← fx, ← fz, ← fx]; rfl
    have cr : z (x (z (x p))) = f half := by rw [← h, ← fx, ← fz, ← fx, ← fz]; rfl
    refine ⟨cl.trans cr.symm,fun same => ?_⟩
    have e : f half = f Word.one := cl.symm.trans (same.trans h.symm)
    have ex : ∀ w, f (half.mul w) = f (Word.one.mul w) := by
      have move (a : Word) : f (a.mul half) = f (a.mul Word.one) := by
        rw [run f fx fz,run f fx fz,e]
      rintro w
      have r := move w
      obtain ⟨_|_,_|_,_|_⟩ := w <;> exact r
    have r := sep half Word.one ex
    contradiction
end Recovery

namespace Recovery
open ObeliskV6.Forms.HarmonicQuadruple (Word wX wZ)

theorem decoded_action {S : Type} (x z : S → S) (p : S)
    (xx : ∀ s, x (x s) = s) (zz : ∀ s, z (z s) = s) :
    test x z p ↔ ∃ f : Word → S, f Word.one = p ∧
      (∀ a, f (wX.mul a) = x (f a)) ∧ (∀ a, f (wZ.mul a) = z (f a)) ∧
      let profile (a : Word) := fun w => f (a.mul w)
      ∃ d : {v // ∃ a, profile a = v} → Word, ∀ a, d ⟨profile a,a,rfl⟩ = a := by
  rw [recovery x z p xx zz]
  unfold realizes
  refine exists_congr fun f => and_congr_right fun _ => and_congr_right fun _ =>
    and_congr_right fun _ => ?_
  let profile (a : Word) := fun w => f (a.mul w)
  exact (by simpa [profile,funext_iff] using (Obelisk.recovery_iff_constant_on_fibres profile id).symm)

/-- In the regular action even the half turn is visible at the origin. -/
theorem regular_witness :
    test wX.mul wZ.mul Word.one ∧ realizes wX.mul wZ.mul Word.one := by
  have h : test wX.mul wZ.mul Word.one := by unfold test; decide +kernel
  refine ⟨h, (recovery _ _ _ ?_ ?_).mp h⟩
  all_goals rintro ⟨a,b,c⟩; cases a <;> cases b <;> cases c <;> rfl

end Recovery
