import Quotient

/- Reading only the scalar parity of final differences on the same path.
   The three actors are v, x and v; no selector argument reaches the caller. -/
namespace Blueprint18.Native
set_option autoImplicit false
open Blueprint18

variable {V : Type} (B : V → V → Bool)

/-- m(z) is the current comparison B(z,signal). -/
def turn (v : V) (m : V → Bool) := fun z => m z ^^ (m v && B z v)
def mid (v x : V) (m : V → Bool) := turn B x (turn B v m)
def echo (v x : V) (m : V → Bool) := turn B v (mid B v x m)
def lastChange (v x : V) (m : V → Bool) (z : V) :=
  echo B v x m z ^^ mid B v x m z

theorem undo (alt : ∀ u, B u u = false) (v x : V) (m : V → Bool) :
    echo B v x (echo B v x m) = m := by
  have inv (a : V) (w : V → Bool) : turn B a (turn B a w) = w := by
    funext z
    simp [turn,alt]
  simp only [echo,mid,inv]

theorem lane (alt : ∀ u, B u u = false) (sym : ∀ a b, B a b = B b a)
    (v x : V) (m : V → Bool) (z : V) :
    lastChange B v x m z =
      ((m v && B z v) ^^ ((B v x && B z v) && m x) ^^ (B v x && m v && B z v)) := by
  have h : lastChange B v x m z = (mid B v x m v && B z v) :=
    (by decide : ∀ a b : Bool, (a ^^ b ^^ a) = b) _ _
  rw [h]
  simp only [mid,turn,alt,sym x v]
  exact (by decide : ∀ a b c d : Bool,
    (((b ^^ (b && false)) ^^ ((c ^^ (b && a)) && a)) && d) =
      ((b && d) ^^ ((a && d) && c) ^^ (a && b && d))) _ _ _ _

theorem gated (vs : List V) (f : V → Bool) (a : Bool) :
    tally vs (fun v => f v && a) = (tally vs f && a) := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    unfold tally at *
    simp only [List.foldr_cons,ih]
    exact (by decide : ∀ a b c : Bool, ((a && c) ^^ (b && c)) = ((a ^^ b) && c)) _ _ _

/-- Ordinary public scalar calibration, i.e. the numerical B(z,Lp). -/
def cal (vs : List V) (p z : V) := tally vs (fun v => B v p && B z v)
def raw (vs : List V) (x y z : V) :=
  tally vs (fun v => lastChange B v x (fun a => B a y) z)
def corrected (vs : List V) (x y z : V) :=
  raw B vs x y z ^^ cal B vs y z ^^ (cal B vs x z && B x y)

theorem scalar (alt : ∀ u, B u u = false) (sym : ∀ a b, B a b = B b a)
    (vs : List V) (x y z : V) :
    corrected B vs x y z = tally vs (fun v => B v x && B v y && B z v) := by
  unfold corrected raw cal
  simp only [lane B alt sym,tally_xor,gated]
  exact (by decide : ∀ a b d : Bool, (a ^^ b ^^ d ^^ a ^^ b) = d) _ _ _

private theorem tally_congr (vs : List V) (f g : V → Bool) (h : ∀ v ∈ vs, f v = g v) :
    tally vs f = tally vs g := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    change (f v ^^ tally vs f) = (g v ^^ tally vs g)
    rw [h v (by simp), ih (fun w hw => h w (by simp [hw]))]

/-- Aggregate chart inputs use the common physical transport D.
    The parameters quantify the source binding and public calibration. -/
theorem delivered {W : Type} {plus : W → W → W} {g : W → W → Bool} {c : W}
    (F : Chart V plus g c) (D : W → V)
    (binding : ∀ v ∈ F.members, ∀ a, B v (D a) = F.atBit v a)
    (alt : ∀ u, B u u = false) (sym : ∀ a b, B a b = B b a)
    (x y z : W) : corrected B F.members (D x) (D y) (D z) = cubic F x y z := by
  rw [scalar B alt sym]
  unfold cubic
  apply tally_congr
  intro v hv
  rw [sym (D z) v,binding v hv,binding v hv,binding v hv]

#print axioms undo
#print axioms lane
#print axioms scalar
#print axioms delivered
end Blueprint18.Native
