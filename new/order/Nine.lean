import LinksCollision
import OrbitBridge
open ObeliskUnified ObeliskDictionary Preservation Geometry Cert_Collision Ledger LinksCollision
namespace Nine
local notation "B" => pairD modelD

theorem keeps : Keeps modelD obs := Consequences.every_word modelD modelD_valid.1 modelD_valid.2 _

def input (u v w r : Bool) : V := fun i => [u,v,w,r].getD i.val false
theorem pack (x : V) : input (x 0) (x 1) (x 2) (x 3) = x := by
  funext i
  match i with
  | ⟨0,_⟩ | ⟨1,_⟩ | ⟨2,_⟩ | ⟨3,_⟩ => rfl

theorem fixed_iff (x : V) : obs x = x ↔ x = alg_o ∨ x = c := by
  have check : ∀ i j k l : Bool, let v := input i j k l
      (∀ t, obs v t = v t) ↔ ((∀ t, v t = alg_o t) ∨ ∀ t, v t = c t) := by decide
  rw [funext_iff,funext_iff (f:=x) (g:=alg_o),funext_iff (f:=x) (g:=c)]
  simpa only [pack] using check (x 0) (x 1) (x 2) (x 3)

theorem complete : Full modelD (old d) := by
  let inv (x : V) := input (xor (xor (x 0) (x 1)) (x 2)) (xor (x 0) (x 2))
    (xor (x 2) (x 3)) (xor (x 0) (x 1))
  have good : ∀ i j k l : Bool, let t := input i j k l
      ∀ r, delta (old d) (inv t) r = t r := by unfold inv;decide
  intro x
  have u : delta (old d) (inv x) = x := by
    funext r;simpa only [pack] using good (x 0) (x 1) (x 2) (x 3) r
  exact ⟨inv x,by rw [u];intro;rfl⟩

theorem passive : OrbitBridge.Passive modelD obs [d] :=
    (OrbitBridge.fixed modelD modelD_valid.1 modelD_valid.2 keeps).mpr (necessary modelD modelD_valid.1 keeps (l:=[d]) complete)

-- Index eight outside actors followed by c. All nine observations after
-- reapplying the last turn are obs, on all targets, by LinksCollision.undo.
def last (i : Fin 9) := (case_actors ++ [c]).getD i.val c
def liftB (i : Fin 9) := [alg_ad,alg_acd,alg_acd,alg_ad,alg_acd,alg_ad,alg_ad,alg_acd,alg_bd].getD i.val c
def liftD (i : Fin 9) := case_sources.getD i.val c
def prev (i : Fin 9) := old (last i)
def bit (m : V) (i : Fin 9) := B m (liftD i)

theorem previous (i : Fin 9) : Keeps modelD (prev i) :=
  kept modelD modelD_valid.1 modelD_valid.2 keeps (applied modelD obs (last i))

theorem facts :
    (∀ i, ∀ t, delta (prev i) (liftB i) t = b t) ∧
    (∀ i, B a (liftB i) = decide (i.val = 8)) ∧
    (∀ i, i.val ≠ 8 → ∀ t, delta (prev i) (liftD i) t = d t) ∧
    (∀ i, i.val ≠ 8 → B (last i) c = true) ∧
    (∀ i j : Fin 9, i.val ≠ 8 → j.val ≠ 8 →
        bit c i = bit c j → bit alg_ac i = bit alg_ac j → bit alg_bc i = bit alg_bc j → i = j) := by
  decide

theorem in_space (i : Fin 9) (h : i.val ≠ 8) : Full modelD (prev i) := by
  have step : After modelD obs (last i) (prev i) := applied modelD _ _
  have fresh : ¬ Space modelD obs (last i) :=
    (dual modelD modelD_valid.1 keeps).mpr ⟨c,fun r => congrArg (B r) fixed.1,facts.2.2.2.1 i h⟩
  apply (enough modelD modelD_valid.1 (previous i)).mpr
  intro z p _ r
  obtain ⟨fixedZ,silent⟩ := (fixed_after modelD modelD_valid.1 modelD_valid.2 keeps step fresh z).mp p
  have sep : ∀ m n : Bool, ∀ x y : Bool,
      let u := input m n x y
      (∀ t : Fin 4, B (atomProfile t) (obs u) = B (atomProfile t) u) →
        (∀ t, u t = alg_o t) ∨ (∀ t, u t = c t) := by decide
  have u := sep (z 0) (z 1) (z 2) (z 3)
  simp only [pack] at u
  rcases u (fun t => fixedZ (atomProfile t)) with l|l
  · rw [funext l]; exact zero_read modelD r
  · rw [funext l,facts.2.2.2.1 i h] at silent; contradiction

theorem has_a (i : Fin 9) : Space modelD (prev i) a := by
  by_cases h : i.val = 8
  · have eq : i = ⟨8,by decide⟩ := Fin.ext h
    subst i
    refine ⟨d,?_⟩
    have e : ∀ t, delta (prev 8) d t = a t := by decide
    exact fun r => congrArg (B r) (funext e).symm
  · exact in_space i h a

-- Every pair of distinct histories conflicts on a jointly defined positive
-- query. No arbitrary choice of how to answer undefined queries helps.
theorem nine (i j : Fin 9) (e : Agree modelD (prev i) (prev j)) : i = j := by
  have l (k) : delta (prev k) (liftB k) = b := funext (facts.1 k)
  have r := e a (liftB i) (liftB j) (has_a i) (has_a j)
    (by rw [l,l];intro;rfl) (by rw [l];decide)
  rw [facts.2.1,facts.2.1] at r
  by_cases f : i.val = 8
  · have g : j.val = 8 := by simpa [f] using r
    exact Fin.ext (f.trans g.symm)
  have g : j.val ≠ 8 := by simpa [f] using r
  have m (w : V) (hit : B w d = true) : bit w i = bit w j := by
    have x := funext (facts.2.2.1 i f)
    have y := funext (facts.2.2.1 j g)
    exact e w (liftD i) (liftD j) (in_space i f w) (in_space j g w)
      (by rw [x,y];intro;rfl) (by rw [x,hit])
  exact facts.2.2.2.2 i j f g (m c (by decide)) (m alg_ac (by decide)) (m alg_bc (by decide))
end Nine
#print axioms Nine.keeps
#print axioms Nine.pack
#print axioms Nine.fixed_iff
#print axioms Nine.complete
#print axioms Nine.passive
#print axioms Nine.previous
#print axioms Nine.facts
#print axioms Nine.in_space
#print axioms Nine.has_a
#print axioms Nine.nine
