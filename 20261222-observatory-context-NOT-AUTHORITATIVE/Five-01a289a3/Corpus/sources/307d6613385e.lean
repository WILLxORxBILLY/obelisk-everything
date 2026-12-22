import NoPrivilege

/-! On any reusable machine one shared order bit already determines
all gauge classes. The regular quaternion conclusion is not used. -/
namespace TwistStudy.Memory.Privilege
open Return Joint Auxiliary
variable {m : Machine} {x : X} {t : Bool} {s : Send} {c : Kit}
set_option maxHeartbeats 12000000

def Relates (m : Machine) (x : X) (t : Bool) (s : Send) (a b : E) :=
  ∃ u v, Joint.actual m x u = Joint.actual m x v ∧ away t s u = a ∧ away t s v = b

theorem mult (r : Reuse m x) {a b i j}
    (l : Relates m x t s a b) (h : Relates m x t s i j) :
    Relates m x t s (prod t a i) (prod t b j) := by
  obtain ⟨u,v,e,rfl,rfl⟩ := l
  obtain ⟨w,z,f,rfl,rfl⟩ := h
  exact ⟨u++w,v++z,(fibres _ _).mp r (u,w) (v,z) (Prod.ext e f),
    (Joint.append t s _ _).2,(Joint.append t s _ _).2⟩

theorem shares_iff (r : Reuse m x) (p : Models c t s) :
    CommonBit m x c ↔ Sensitive c ∧ Sufficient m x c := by
  refine ⟨?_,fun h => shares p h.1 h.2⟩
  rintro ⟨bit,read,transport,u,v,d⟩
  have a : Sensitive c := ⟨u,v,fun e => d (transport _ _ e)⟩
  have active := system ((sensitive p).mp a)
  have diag (j : E) : Relates m x t s j j := by
    obtain ⟨_,w,_,h⟩ := active.right j
    exact ⟨w,w,rfl,h,h⟩
  refine ⟨a,fun l q e => ?_⟩
  rw [p]
  apply Classical.byContradiction; intro n
  have h : Relates m x t s (away t s l) (away t s q) := ⟨l,q,e,rfl,rfl⟩
  have z := mult r (diag (inv t (away t s l))) h
  rw [((unitE t _).2.2.2.2 _).mpr rfl] at z
  have extract (k : E) (ne : k ≠ 0) (k0 : Relates m x t s 0 k) : Relates m x t s 0 2 := by
    have casesE : ∀ t k, k ≠ 0 → k = 2 ∨ prod t k k = 2 ∨
        ∃ j, prod t (prod t k j) (prod t k (inv t j)) = 2 := by decide +kernel
    rcases casesE t k ne with rfl|b|⟨j,g⟩
    · exact k0
    · have b2 := mult r k0 k0
      rwa [(unitE t _).1,b] at b2
    · have b2 := mult r (mult r k0 (diag j)) (mult r k0 (diag (inv t j)))
      rwa [(unitE t _).1,(unitE t _).1,
        (by decide : ∀ t j, prod t j (inv t j) = 0) t j,g] at b2
  have hidden := extract _ (fun eq => n (((unitE t _).2.2.2.2 _).mp eq)) z
  have ne : away t s (u++v) ≠ away t s (v++u) :=
    fun eq => d (transport _ _ ((p _ _).mpr eq))
  have sw : prod t 2 (away t s (u++v)) = away t s (v++u) := by
    rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2] at ne ⊢
    exact (by decide +kernel : ∀ t a b, prod t a b ≠ prod t b a →
      prod t 2 (prod t a b) = prod t b a) _ _ _ ne
  have pair := mult r hidden (diag (away t s (u++v)))
  rw [(unitE t _).1,sw] at pair
  obtain ⟨u',v',sameH,first,last⟩ := pair
  exact d ((transport _ _ ((p _ _).mpr first.symm)).trans
    (((fibres _ _).mp read _ _ sameH).trans (transport _ _ ((p _ _).mpr last))))

#print axioms mult
#print axioms shares_iff
end TwistStudy.Memory.Privilege
