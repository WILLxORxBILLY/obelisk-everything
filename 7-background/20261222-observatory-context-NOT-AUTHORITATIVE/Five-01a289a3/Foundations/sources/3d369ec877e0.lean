import Frames

/-! Compare the pentagon as a closed port diagram. Three parallel
relations are added at BOTH ends. The short path has two moves and
the candidate correction. -/
open ObeliskV6.Bridges.QuaternionFourClass ObeliskV6.Cited.PointedMorita
namespace TwistStudy.Bond
open Context Circuit Circuit.Routes
set_option maxHeartbeats 9000000

def sum3 (x y z : Rec) := plusR (plusR x y) z
def bundle (P Q S : Rel) : Rel := fun x y =>
  ∃ a b c d e f, P a d ∧ Q b e ∧ S c f ∧ sum3 a b c = x ∧ sum3 d e f = y

theorem bundle_rev (P Q S : Rel) :
    rev (bundle P Q S) = bundle (rev P) (rev Q) (rev S) := by
  funext u v; apply propext
  constructor <;> rintro ⟨a,b,c,d,e,f,h,k,l,p,q⟩ <;> exact ⟨d,e,f,a,b,c,h,k,l,q,p⟩

theorem add6 (x y z a b c : Rec) :
    sum3 (plusR x a) (plusR y b) (plusR z c) =
      plusR (sum3 x y z) (sum3 a b c) := by
  have h : ∀ x y z a b c : Bool, ((x ^^ a) ^^ (y ^^ b) ^^ (z ^^ c)) =
    ((x ^^ y ^^ z) ^^ (a ^^ b ^^ c)) := by decide
  simp only [sum3,plusR,h]

theorem parallel (g : G) (a b c : Rec) :
    bundle (edge g a) (edge g b) (edge g c) = edge g (sum3 a b c) := by
  have add (x y z : Rec) : parity.act g (sum3 x y z) =
      sum3 (parity.act g x) (parity.act g y) (parity.act g z) := by
    simp only [sum3,additive]
  funext x y; apply propext
  constructor
  · rintro ⟨u,v,w,p,q,r,h,k,l,rfl,rfl⟩
    unfold edge at *
    rw [h,k,l,add6,add]
  · intro h
    unfold edge at h
    refine ⟨x,blank,blank,_,_,_,rfl,rfl,rfl,?_,?_⟩
    · simp only [sum3,(unit _).1]
    · rw [add6,← add]
      simpa only [sum3,(unit _).1] using h.symm

abbrev D3 := G → G → G → Rec
def three (a b c : G) := gmul (gmul a b) c
def four (a b c d : G) := gmul (three a b c) d

-- Only the individual moves and the unmodified spectator are supplied.
def path3 (D : D3) (a b c d : G) : Rel :=
  bundle (join (edge (three a b c) (D a b c)) (edge d blank))
    (edge (three a (gmul b c) d) (D a (gmul b c) d))
    (join (edge a blank) (edge (three b c d) (D b c d)))

def path2 (D : D3) (a b c d : G) (k : Bool) : Rel :=
  bundle (edge (three (gmul a b) c d) (D (gmul a b) c d))
    (edge (three a b (gmul c d)) (D a b (gmul c d)))
    (edge (four a b c d) (false,k))

def Fits (D : D3) (K : Four) := ∀ a b c d, compatible (path3 D a b c d) (path2 D a b c d (K a b c d))

theorem paths (D : D3) (a b c d : G) (k : Bool) :
    compatible (path3 D a b c d) (path2 D a b c d k) ↔
    sum3 (parity.act d (D a b c)) (D a (gmul b c) d) (D b c d) =
    sum3 (D (gmul a b) c d) (D a b (gmul c d)) (false,k) := by
  simp only [path3,path2,glue,three,four,gmul_assoc,parity.fixed,(unit _).1,(unit _).2,
    parallel,same_ports]

theorem raw (T : Triple) (K : Four) :
    Fits (deposit T) K ↔ Restores quiet parity T K := by
  have q (g : G) (x : Rec) : quiet.act g x = x := by rw [normal]; exact shear_zero _
  simp only [Fits,paths,Restores,long,short,q,sum3,assocR]
  constructor
  · intro h a b c d w
    rw [h]
  · intro h a b c d
    simpa only [(unit _).2] using h a b c d blank

-- This proof never chooses an end to supply a state or to read out.
theorem pointwise (K : Four) : Fits (deposit standard) K ↔ halves K = measured :=
  (raw _ _).trans (canonical K)

-- End-independent probe pattern X,Y,X. No local choice of the sign
-- on each triple permits all closed diagrams without a correction.
theorem palindrome (i j : I) (p q r : G) :
    move i j i p q r = move i j i r q p := by
  unfold move
  exact (by decide : ∀ x y z : Bool, (x && y && z) = (z && y && x)) _ _ _

theorem no_zero (i j : I) (h : i ≠ j) (D : D3)
    (hd : ∀ a b c, (D a b c).1 = move i j i a b c) :
    ¬ Fits D (fun _ _ _ _ => false) := by
  intro fit
  have he : exactPaths quiet parity D := by
    intro a b c d
    have hq (x : Rec) : quiet.act a x = x := by rw [normal]; exact shear_zero _
    rw [hq]
    simpa only [sum3,(unit _).1] using (paths D a b c d false).mp (fit a b c d)
  have hf := (repair_implies_flat quiet parity _ ⟨D,hd,he⟩).2
  exact (nontrivial quiet parity i j i).mpr ⟨by simp [two,h],by decide⟩ hf

def signed (T S : Triple) : D3 := fun a b c => (T a b c,S a b c)
theorem decorated_iff (T S : Triple) (K : Four) :
    Fits (signed T S) K ↔ Fits (deposit T) (fun a b c d => K a b c d ^^ delta S a b c d) := by
  have law : ∀ l m a b c d e k : Bool,
      (((a ^^ (m && l)) ^^ b ^^ c) = (d ^^ e ^^ k)) ↔
      ((false ^^ (m && l) ^^ false ^^ false) = (false ^^ false ^^ (k ^^ (c ^^ d ^^ b ^^ e ^^ a)))) :=
    by decide +kernel
  simp only [Fits,paths,signed,sum3,plusR,normal,shear,Prod.mk.injEq,deposit,delta]
  apply forall_congr'; intro a; apply forall_congr'; intro b
  apply forall_congr'; intro c; apply forall_congr'; intro d
  exact and_congr Iff.rfl (law _ _ _ _ _ _ _ _)

theorem any_sign (i j : I) (S : Triple) (K : Four) :
    Fits (signed (move i j i) S) K ↔
    K = (fun a b c d => gap quiet parity (move i j i) a b c d ^^ delta S a b c d) := by
  rw [decorated_iff,raw,completion,and_iff_right (move_closed _ _ _)]
  have cancelX : ∀ a b c : Bool, (a ^^ b) = c ↔ a = (c ^^ b) := by decide
  simp only [funext_iff,cancelX]

theorem mirrored_class (i j : I) (h : i ≠ j) (S : Triple) (K : Four)
    (hk : Fits (signed (move i j i) S) K) :
    Blind (halves K) ∧ Matches (halves K) twist ∧
    ∀ a b c d, compatible (rev (path3 (signed (move i j i) S) a b c d))
      (rev (path2 (signed (move i j i) S) a b c d (K a b c d))) := by
  have hm : Matches (halves K) (induced quiet parity (move i j i)) := by
    apply lift_sum _ _ S
    intro a b c d
    rw [(any_sign i j S K).mp hk]
    exact (by decide : ∀ a b : Bool, (a ^^ b ^^ a) = b) _ _
  have hb := transfer _ _ hm (admissible _ _ _ _ _)
  refine ⟨hb,?_,fun a b c d => (no_end _ _).mpr (hk a b c d)⟩
  rw [← exact_failure _ hb,explanation,restricted_gauge _ _ hm univ,nontrivial]
  exact ⟨by simp [two,h],by decide⟩

#print axioms parallel
#print axioms paths
#print axioms pointwise
#print axioms no_zero
#print axioms any_sign
#print axioms mirrored_class
end TwistStudy.Bond
