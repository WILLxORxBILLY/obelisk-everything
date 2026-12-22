import Symmetry
set_option autoImplicit false
namespace Response.Algebra
variable {W Y R : Type} (B : Algebra W) {d : W}

def liftName (g : W → W) (iso : B.IsAuto g) (fix : g d = d)
    (t : B.Witnesses d) : B.Witnesses d :=
  ⟨g t.val, by
    change B.test d (g t.val) = true
    exact (congrArg (fun u => B.test u (g t.val)) fix.symm).trans
      ((iso.2 d t.val).trans t.property)⟩

/-- A record can be a full response profile. Y is arbitrary other content.
The equality relation alone must be invariant under local renaming. -/
theorem locate_by_renaming (record : B.Witnesses d → Y → R)
    (localFaithful : ∀ x z y, record x y = record z y → x = z)
    (rename : ∀ g (iso : B.IsAuto g) (fix : g d = d) x z y v,
      record x y = record z v →
      record (B.liftName g iso fix x) y = record (B.liftName g iso fix z) v)
    (I : B.Witnesses d → B.Witnesses d) (sq : ∀ x, I (I x) = B.partner d x)
    (t : B.Witnesses d) (s v : Y) : record (I t) s ≠ record t v := by
  intro same
  obtain ⟨_,b,_,_,_,_,_,_,_,hd,ht,moved⟩ := B.root_breaks_plane I sq t
  have h := rename _ (B.flip_auto b) hd _ _ _ _ same
  have e : B.liftName _ (B.flip_auto b) hd t = t := Subtype.ext ht
  rw [e] at h
  exact moved (congrArg Subtype.val (localFaithful _ _ _ (h.trans same.symm)))

end Response.Algebra
#print axioms Response.Algebra.locate_by_renaming
