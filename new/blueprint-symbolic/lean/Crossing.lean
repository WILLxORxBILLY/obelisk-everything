/- Signed words. Orientations K are arbitrary Boolean pair costs.
   The ambient label type and all word lengths are unrestricted. -/
namespace Signed26

variable {I : Type}

def row (K : I → I → Bool) (i : I) : List I → Bool
 | [] => false
 | j :: w => K i j ^^ row K i w

def cross (K : I → I → Bool) : List I → List I → Bool
 | [],_ => false
 | i::w,v => row K i v ^^ cross K w v

def phase (K : I → I → Bool) : List I → Bool
 | [] => false
 | i::w => row K i w ^^ phase K w

theorem four (a b c d : Bool) :
    ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
 cases a <;> cases b <;> cases c <;> cases d <;> rfl

variable (K : I → I → Bool)

theorem rowAs (i : I) (u v : List I) :
    row K i (u ++ v) = (row K i u ^^ row K i v) := by
 induction u <;> simp_all [row]

theorem bilinearL (u v w : List I) :
    cross K (u ++ v) w = (cross K u w ^^ cross K v w) := by
 induction u <;> simp_all [cross]

theorem bilinearR (u v w : List I) :
    cross K u (v ++ w) = (cross K u v ^^ cross K u w) := by
 induction u with
 | nil => rfl
 | cons i u ih => simp only [cross, rowAs, ih]; exact four _ _ _ _

theorem concatenate (u v : List I) :
    phase K (u ++ v) = (phase K u ^^ cross K u v ^^ phase K v) := by
 induction u with
 | nil => simp [phase,cross]
 | cons i u ih =>
    simp only [List.cons_append,phase,cross,rowAs,ih]
    rw [← Bool.xor_assoc, four]

theorem rowPerm {u v : List I} (h : u.Perm v) (i : I) :
    row K i u = row K i v := by
 induction h with
 | nil => rfl
 | cons _ _ ih => simp [row,ih]
 | swap => exact Bool.xor_left_comm _ _ _
 | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem crossL {u v : List I} (h : u.Perm v) (w : List I) :
    cross K u w = cross K v w := by
 induction h with
 | nil => rfl
 | cons _ _ ih => simp [cross,ih]
 | swap => exact Bool.xor_left_comm _ _ _
 | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem crossR {u v : List I} (h : u.Perm v) (w : List I) :
    cross K w u = cross K w v := by
 induction w <;> simp_all [cross,rowPerm K h]

theorem cancelContext {u v : List I} (h : u.Perm v) (l r : List I) :
    phase K (l ++ u ++ r) = phase K (l ++ v ++ r) ↔ phase K u = phase K v := by
 simp only [concatenate, crossR K h, crossL K (h.append_left l), Bool.xor_left_inj, Bool.xor_right_inj]

theorem relabel {J : Type} (H : J → J → Bool) (f : I → J) (w : List I) :
    phase H (w.map f) = phase (fun i j => H (f i) (f j)) w := by
 have aux (i : I) (l : List I) :
     row H (f i) (l.map f) = row (fun a b => H (f a) (f b)) i l := by
   induction l <;> simp_all [row]
 induction w <;> simp_all [phase]

theorem sumPhase (H : I → I → Bool) (w : List I) :
    phase (fun i j => K i j ^^ H i j) w = (phase K w ^^ phase H w) := by
 have aux (i : I) (l : List I) :
     row (fun a b => K a b ^^ H a b) i l = (row K i l ^^ row H i l) := by
   induction l with
   | nil => rfl
   | cons _ _ ih => simp only [row,ih]; exact four _ _ _ _
 induction w with
 | nil => rfl
 | cons _ _ ih => simp only [phase,aux,ih]; exact four _ _ _ _

end Signed26
#print axioms Signed26.bilinearL
#print axioms Signed26.bilinearR
#print axioms Signed26.concatenate
#print axioms Signed26.crossL
#print axioms Signed26.crossR
#print axioms Signed26.cancelContext
#print axioms Signed26.relabel
#print axioms Signed26.sumPhase
