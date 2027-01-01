import Probes

/- Distinguish the number of scalar acquisitions from final retained bits. -/
namespace Calibrate
inductive Parity
  | const : Bool → Parity
  | test : Expr → Expr → Parity
  | other : Parity → Parity → Parity

def output : Parity → Key → Bool
  | .const b,_ => b
  | .test u v,x => read u v x
  | .other b c,x => output b x ^^ output c x

theorem parityLift (b : Parity) : extendsOnBank (output b) := by
  induction b with
  | const t => exact ⟨fun _ => t,fun _ _ _ _ _ => rfl,fun _ _ => rfl⟩
  | test u v => exact raw u v
  | other b c ib ic => exact sumLift ib ic

theorem xorOnly {n : Nat} (terms : Fin n → Parity)
    (ok : ∀ x ∈ cases12, ∀ y ∈ cases12, (∀ i, output (terms i) x = output (terms i) y) → x = y) :
    5 ≤ n := affineWidth _ (fun i => parityLift (terms i)) ok

-- Given the five acquired answers, this four-bit record pays exactly one
-- Boolean AND. The adaptive interface instead acquires only the selected bit.
def compressed (x : Key) : List Bool :=
  let a := B (actor 0 x) 1
  let b := B (actor 1 x) 1
  let c := B (actor 1 x) 2
  let d := B (actor 3 x) 1
  let e := B (actor 3 x) 2
  [a,b,d,c ^^ ((a ^^ b) && (c ^^ e))]

theorem oneChange (x : Key) : compressed x = four x := by
  have gate : ∀ a b c e : Bool, (c ^^ ((a ^^ b) && (c ^^ e))) =
    (if b ^^ a then e else c) := by decide
  simp only [compressed,four,gate]
  split <;> rfl

theorem tight : (cases12.map compressed).Nodup := by
  rw [funext oneChange]
  exact achieve.1

end Calibrate
#print axioms Calibrate.parityLift
#print axioms Calibrate.xorOnly
#print axioms Calibrate.oneChange
#print axioms Calibrate.tight
