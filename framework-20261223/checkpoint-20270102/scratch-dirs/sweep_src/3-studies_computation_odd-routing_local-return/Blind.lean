import Handshake
namespace LocalReturn
open Future
open Separate (Law)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
variable {I : Type} [DecidableEq I] {side : I → Bool}

-- One request per near site. A local test misses at least one request.
def cutOne (i : I) (x : I) : Bool := decide (x ≠ i)
def ask (i : I) (b : Bool) : I → Bool := if b then fun _ => true else cutOne i

theorem verdict (r : Ring side) (small : Small I) (k : Law)
    (i : I) (near : side i = true) (b : Bool) :
    Reads (snap k (r.wires (ask i b))) id ↔ b = false := by
  rw [← (universal small k _).2.2]
  cases b with
  | false => exact iff_of_true (r.cut _ ⟨i,near,by simp [ask,cutOne]⟩) rfl
  | true =>
    constructor
    · intro ac
      let h := fun _ : I => (0 : Obelisk.Readings.MixedWrites.Persistent.V)
      have full : Full (Ring.colours side h) := by
        intro d;cases e : side d <;> simp [Ring.colours,e]
      exact ((r.obstruction k h).2.2 (((universal small k _).2.1.mp ac) _ full)).elim
    · intro h;contradiction

theorem hiddenRequest {Y : Type} (r : Ring side) (small : Small I) (k : Law)
    (i : I) (near : side i = true) (read : (I → Bool) → Y)
    (blind : read (fun _ => true) = read (cutOne i)) :
    let obs := fun b => read (ask i b)
    let target := fun b => Reads (snap k (r.wires (ask i b))) id
    ¬ Reads obs target ∧ Reads (fun b => (obs b,ask i b i)) target ∧
    ∀ (Z : Type) (g : Bool → Z), Reads (fun b => (obs b,g b)) target →
      g true ≠ g false := by
  intro obs target
  have same : obs true = obs false := blind
  have ne : target true ≠ target false := by
    intro h
    have t : target false := (verdict r small k i near false).mpr rfl
    rw [← h] at t
    exact Bool.noConfusion ((verdict r small k i near true).mp t)
  refine ⟨fun h => ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h true false same),?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro a b e
    have c : ask i a i = ask i b i := congrArg Prod.snd e
    have bit (x : Bool) : ask i x i = x := by cases x <;> simp [ask,cutOne]
    rw [bit,bit] at c
    exact congrArg target c
  · intro Z g h eq
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h true false (Prod.ext same eq))

theorem noVeto {J : Type} (r : Ring side) (small : Small I) (k : Law)
    (pass : J → (I → Bool) → Prop)
    (blind : ∀ j, ∃ i, side i = true ∧ (pass j (cutOne i) → pass j (fun _ => true))) :
    ¬ ∀ x, (∀ j, pass j x) ↔ Reads (snap k (r.wires x)) id := by
  intro exactTest
  obtain ⟨a,ha⟩ := r.near
  have all : ∀ j, pass j (fun _ => true) := by
    intro j
    obtain ⟨i,h,f⟩ := blind j
    exact f ((exactTest (cutOne i)).mpr ((verdict r small k i h false).mpr rfl) j)
  exact Bool.noConfusion ((verdict r small k a ha true).mp ((exactTest _).mp all))
