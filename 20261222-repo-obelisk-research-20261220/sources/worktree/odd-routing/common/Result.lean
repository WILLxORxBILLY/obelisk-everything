import Independent
import Pairs

namespace Shared
open ObeliskV6.Bridges.ReturnRecovery ObeliskV6.Bridges.QuaternionFourClass
variable {X Y : Type}
def op (m : Device X) (w : W) (x : X) := run m.step x w
def code (x : Cell) := pack x.1 x.2
theorem faithful (x y : Cell) (e : code x = code y) : x = y :=
  Prod.ext (quaternion.1 _ _ _ _ e).1 (quaternion.1 _ _ _ _ e).2
theorem stepCode (x : Cell) (a : L) : code (qstep x a) = gmul (lift (key a)) (code x) := by
  have p : ∀ v a, v ≠ add v a ∧ v ^^^ add v a = key a := by decide
  have h := quaternion.2.2 x.1 (add x.1 a) x.2 (p x.1 a).1
  rw [(p x.1 a).2] at h
  exact h
theorem rightMul (x y z : Cell) (h : code x = gmul (code y) (code z)) (w : W) :
    code (run qstep x w) = gmul (code (run qstep y w)) (code z) := by
  induction w generalizing x y with
  | nil => exact h
  | cons a w ih =>
    apply ih (qstep x a) (qstep y a)
    rw [stepCode,stepCode,h,gmul_assoc]
theorem opQ (w : W) (x : Cell) : code (op Q w x) = gmul (code (read Q w)) (code x) := by
  have h : ∀ g, g = gmul (code Q.start) g := by decide +kernel
  exact rightMul x Q.start x (h _) w
theorem erase (i : V) (w : W) : op alt (sample i ++ w) = op alt w := by
  funext x
  change run tick x (sample i ++ w) = run tick x w
  unfold run
  rw [List.foldl_append]
  exact congrArg (fun p => run tick p w) (identical i x)

theorem independent (w : W) (y : Cell) (e : y.1 = vis w) :
    ∃ v, op alt v = op alt w ∧ read Q v = y := by
  let i := (read Q w).2 ^^^ y.2
  refine ⟨sample i ++ w,erase _ _,?_⟩
  rw [joinRun,distinctQ]
  have init : ∀ a, (0,a) = toggle a Q.start := by decide
  rw [init]
  refine (toggleRun i Q.start w).trans (Prod.ext ?_ ?_)
  · exact (project Q w).trans e.symm
  · exact (show ∀ a b : V, a ^^^ (a ^^^ b) = b by decide) (read Q w).2 y.2

theorem complete (t : W → Y) :
    (∀ (Z : Type) (m : Device Z), Strong m → Decode (op m) t) ↔ Decode vis t := by
  constructor
  · intro h
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u w eq
    obtain ⟨v,ev,eqv⟩ := independent w (read Q u) ((project Q u).trans eq)
    have eo : op Q v = op Q u := by
      funext x
      apply faithful
      rw [opQ,opQ,eqv]
    exact ((Obelisk.recovery_iff_constant_on_fibres _ _).mp (h _ Q qs) v u eo).symm.trans
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp (h _ alt altStrong) v w ev)
  · intro h Z m _
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u v e
    exact (Obelisk.recovery_iff_constant_on_fibres _ _).mp (liftDecode m h) u v (congrFun e m.start)

theorem minimum (f : W → Y) (h : Decode (fun w => (op alt w, f w)) (read Q)) (w : W) :
    ∃ g : V → W, (∀ i, op alt (g i) = op alt w) ∧
      ∀ i j, f (g i) = f (g j) → i = j := by
  refine ⟨fun i => sample i ++ w,fun i => erase i w,?_⟩
  intro i j eq
  have a := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h (sample i ++ w) (sample j ++ w)
    (Prod.ext ((erase i w).trans (erase j w).symm) eq)
  rw [joinRun,joinRun,distinctQ,distinctQ] at a
  have init : ∀ k, (0,k) = toggle k Q.start := by decide
  rw [init i,init j] at a
  change run qstep _ w = run qstep _ w at a
  rw [toggleRun,toggleRun] at a
  exact (show ∀ x i j : V, x ^^^ i = x ^^^ j → i = j by decide) _ _ _ (congrArg Prod.snd a)

theorem attain (m : Device X) :
    Decode (fun w => (read m w,(read Q w).2)) (read Q) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro u v h
  have e : vis u = vis v :=
    (project m u).symm.trans ((congrArg m.showV (congrArg Prod.fst h)).trans (project m v))
  exact Prod.ext ((project Q u).trans (e.trans (project Q v).symm)) ((congrArg (fun p : X × V => p.2) h))
end Shared
