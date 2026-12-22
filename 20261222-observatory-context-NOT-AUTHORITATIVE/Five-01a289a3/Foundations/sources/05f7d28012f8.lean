import FreeGauge

/-! Pass from either canonical wall to any cohomologous bulk, then to
every rational decoration satisfying its wall differential. -/
open ObeliskV6.Bridges.QuaternionClass (Q mul δ2 one)
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory
open Circuit.Routes
set_option maxHeartbeats 12000000

def Decorates (f : Bulk) (d : G) (i : Fin 4) (l : I) (A : Dec) := ∀ s a b c,
  Eq4 (A s b c + A s a (mul b c))
    (A s (mul a b) c + A (site s c) a b - 4*slide f d i (rot l a) (rot l b) (rot l c))
def delta (A : Dec) (e : Bool) : Dec := fun s a b => A (s ^^ e) a b - A s a b
def model (t : Bool) (l : I) : Dec := fun s g h => B t l s g h

theorem base (t : Bool) (d : G) (hd : Central d) (odd : aa d = 1) (i : Fin 4) (l : I) :
    Decorates (bulk t) d i l (model t l) := by
  intro s a b c
  have h := wall_input t l d hd odd i a b c
  have hB : (B t l s b c + B t l s a (mul b c))%4 =
      (B t l s (mul a b) c + B t l (site s c) a b + 2*alpha t l a b c)%4 := by
    cases t
    · rfl
    · exact decoration _ _ _ _ _
  obtain ⟨n,hn⟩ := fromNat _ _ hB
  refine ⟨n,?_⟩
  unfold model; push_cast at *; grind

theorem change_bulk {t : Bool} {f : Bulk} (h : Matches f (bulk t)) (d : G)
    (hd : Central d) (odd : aa d = 1) (i : Fin 4) (l : I) :
    ∃ A, Decorates f d i l A ∧ ∀ e, delta A e = delta (model t l) e := by
  obtain ⟨j,hj⟩ := gauge _ _ h d hd i
  refine ⟨fun s a b => model t l s a b - 4*j (rot l a) (rot l b),?_,?_⟩
  · intro s a b c
    obtain ⟨m,hm⟩ := base t d hd odd i l s a b c
    obtain ⟨n,hn⟩ := hj (rot l a) (rot l b) (rot l c)
    unfold δ2 one at hn
    refine ⟨m+n,?_⟩
    simp only [axes.1]
    push_cast at *; grind
  · intro e; funext s a b; unfold delta; grind

def adjust (v : T) (e : Bool) (u : T) : T := fun s g => u s g - (v (s ^^ e) g - v s g)

theorem reduce_all {t : Bool} {f : Bulk} (h : Matches f (bulk t)) (d : G)
    (hd : Central d) (odd : aa d = 1) (i : Fin 4) (l : I)
    (A : Dec) (ha : Decorates f d i l A) :
    ∃ v : T, ∀ e u, Split (delta A e) u ↔ Valid t e (adjust v e u) := by
  obtain ⟨C,hc,k⟩ := change_bulk h d hd odd i l
  have diffC : Closed (fun s a b => A s a b - C s a b) := by
    intro s a b c
    obtain ⟨m,hm⟩ := ha s a b c
    obtain ⟨n,hn⟩ := hc s a b c
    refine ⟨m-n,?_⟩; push_cast; grind
  obtain ⟨v,hv⟩ := splitting _ diffC
  refine ⟨v,fun e u => ?_⟩
  have eq (s : Bool) (g h : Q) : Eq4
      ((v (site s h ^^ e) g - v (site s h) g) + (v (s ^^ e) h - v s h) -
       (v (s ^^ e) (mul g h) - v s (mul g h))) (delta A e s g h - factor t e g h) := by
    obtain ⟨m,hm⟩ := hv (s ^^ e) g h
    obtain ⟨n,hn⟩ := hv s g h
    obtain ⟨r,hr⟩ := fromNat _ _ (multiplier t l s e g h)
    have he := congrFun (congrFun (congrFun (k e) s) g) h
    unfold delta model at he
    rw [show site (s ^^ e) h = (site s h ^^ e) by
      unfold site; simp only [Bool.xor_assoc,Bool.xor_comm e (ObeliskV6.Bridges.QuaternionClass.y h == 1)]] at hm
    refine ⟨m-n-r,?_⟩
    unfold delta; push_cast at *; grind
  constructor <;> intro p s g b <;>
    obtain ⟨m,hm⟩ := p s g b <;> obtain ⟨n,hn⟩ := eq s g b
  · refine ⟨m-n,?_⟩; unfold adjust; push_cast; grind
  · refine ⟨m+n,?_⟩; unfold adjust at hm; push_cast; grind

theorem natural (v : T) (e f : Bool) (u w : T) :
    adjust v (e ^^ f) (composeT e u w) = composeT e (adjust v e u) (adjust v f w) := by
  funext s g
  unfold adjust composeT; simp only [Bool.xor_assoc]; grind

theorem faithful (v : T) (e : Bool) (u w : T) :
    Gauge (adjust v e u) (adjust v e w) ↔ Gauge u w := by
  have eq (s g) : adjust v e u s g - adjust v e w s g = u s g - w s g := by unfold adjust; grind
  simp only [Gauge,eq]

#print axioms base
#print axioms change_bulk
#print axioms reduce_all
#print axioms natural
#print axioms faithful
end TwistStudy.Memory
