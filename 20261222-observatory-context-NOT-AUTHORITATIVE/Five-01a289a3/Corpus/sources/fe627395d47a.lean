import ObeliskV6.Bridges.ExchangeSelectors

/-!
# Joint return and transport records

**Stated choice.** Use three synchronized commands, a known preparation,
a four-slot return machine separating triangles from repeats and three legal
rank-one transports in one rational decoration. Transport is observed modulo
local phase. The comparison assumes a blind bulk, a central crossing
with extra bit one, a compatible decoration and a tested return machine. Order sensitivity requires some pair of words to distinguish
their two concatenations. No alignment of axes or composition decoder is given.
For additional storage distinguish updates by command alone from updates
that read the current return state before each command.
-/
namespace ObeliskV6.Bridges.ExchangeSelectors
open Obelisk.Readings.ClosureMemory
open Obelisk.Readings.PortRecovery (V xor F)
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.GluingRecovery
open ObeliskV6.Bridges.CosetTransport

namespace Return
set_option maxHeartbeats 9000000
namespace Control
abbrev W := ReturnRecovery.Rival.G
def unpack (w : W) : X :=
  (⟨w.1.val%2 + 2*(w.2.val%2),by omega⟩,⟨w.1.val/2 + 2*(w.2.val/2),by omega⟩)
def pack (x : X) : W :=
  (⟨x.1.val%2 + 2*(x.2.val%2),by omega⟩,⟨x.1.val/2 + 2*(x.2.val/2),by omega⟩)
def move (g : W) (x : X) := unpack (ReturnRecovery.Rival.mul g (pack x))
local instance allX (p : X → Prop) [DecidablePred p] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ i j, p (i,j)) ⟨fun h x => h x.1 x.2, fun h i j => h (i,j)⟩
local instance exX (p : X → Prop) [DecidablePred p] : Decidable (∃ x, p x) :=
  decidable_of_iff (∃ i j, p (i,j)) ⟨fun ⟨i,j,h⟩ => ⟨(i,j),h⟩,fun ⟨x,h⟩ => ⟨x.1,x.2,h⟩⟩

def machine : Machine where
  P := move ReturnRecovery.Rival.A
  Q := move ReturnRecovery.Rival.B
  R := move ReturnRecovery.Rival.C
  p := by unfold Covers; decide +kernel
  q := by unfold Covers; decide +kernel
  r := by unfold Covers; decide +kernel
  repeats := by decide +kernel
  persists := by decide +kernel
  order := by decide +kernel
  pr := by decide +kernel
  qr := by decide +kernel

def raw (x : X) := panel (machine.T x) (machine.U x) (machine.S x)
  (machine.Q (machine.Q x)) (machine.R (machine.R x))
def lengthBit (i : Fin 5) := ((panel 3 3 2 2 2 i : Nat)%2 == 1)
theorem minimum (x : X) :
    raw x 0 = raw x 3 ∧ ¬ Reads (raw x) tri ∧
    Reads (fun i => (raw x i,lengthBit i)) tri ∧
    ∀ (Y : Type) (tag : Fin 5 → Y), Reads (fun i => (raw x i,tag i)) tri → tag 0 ≠ tag 3 := by
  have eq : raw x 0 = raw x 3 := (by decide +kernel : ∀ y, raw y 0 = raw y 3) x
  have ne : tri 0 ≠ tri 3 := by decide
  have e : lengthBit = tri := funext (by decide)
  rw [e]
  exact ⟨eq,fun h => ne ((fibres _ _).mp h _ _ eq),
    (repair _ _ _).mpr (fun _ _ _ n => n),fun _ _ h => (repair _ _ _).mp h _ _ eq ne⟩

theorem failure : ¬ machine.Test ∧ ¬ machine.Regular :=
  have n : ¬ machine.Test := fun h => (minimum (0,0)).2.1 (h (0,0))
  ⟨n,fun h => n (machine.regular_iff.mpr h)⟩

end Control
end Return

namespace Joint
set_option maxHeartbeats 14000000
set_option maxRecDepth 10000

abbrev Rel := G → E → Prop
structure System (t : Bool) (J : Rel) : Prop where
  left : ∀ g, ∃ x, J g x
  right : ∀ x, ∃ g, J g x
  join : ∀ {g h x y}, J g x → J h y → J (gmul g h) (prod t x y)

def Single (J : Rel) := ∀ g x y, J g x → J g y → x = y
def flip (t : Bool) (x : E) := prod t 2 x
def neg (g : G) := gmul z g
def inv (t : Bool) (x : E) := prod t (prod t x x) x
def rev (g : G) := gmul (gmul g g) g

theorem unitG : ∀ g, gmul 0 g = g ∧ gmul g 0 = g ∧ gmul (rev g) g = 0 ∧ neg g ≠ g :=
  by decide +kernel
theorem unitE : ∀ t x, prod t 0 x = x ∧ prod t x 0 = x ∧ flip t x ≠ x ∧
    flip t (flip t x) = x ∧ ∀ y, prod t (inv t x) y = 0 ↔ x = y := by decide +kernel

variable {t : Bool} {J : Rel}
theorem reverse (h : System t J) {g x} (p : J g x) : J (rev g) (inv t x) :=
  h.join (h.join p p) p

-- Squaring a noncentral rotation, or commuting a reflection past a
-- suitable partner, extracts the central sign.
theorem hidden (h : System t J) (n : ¬ Single J) : J 0 2 := by
  have key (r : E) (ne : r ≠ 0) (e : J 0 r) : J 0 2 := by
    have casesR : ∀ t r, r ≠ 0 → r = 2 ∨ prod t r r = 2 ∨
        ∃ y, prod t (inv t (prod t r y)) (prod t y r) = 2 := by decide +kernel
    rcases casesR t r ne with rfl|a|⟨y,hy⟩
    · exact e
    · rw [← a]; exact h.join e e
    · obtain ⟨g,p⟩ := h.right y
      have u := h.join e p
      have v := h.join p e
      rw [(unitG g).1] at u
      rw [(unitG g).2.1] at v
      have w := h.join (reverse h u) v
      rwa [(unitG g).2.2.1,hy] at w
  apply Classical.byContradiction; intro no
  apply n; intro g x y p q
  have e := h.join (reverse h p) q
  rw [(unitG g).2.2.1] at e
  exact Classical.byContradiction fun d => no (key _ (fun r =>
    d (((unitE t x).2.2.2.2 y).mp r)) e)

theorem double (h : System t J) (n : ¬ Single J) {g x} (e : J g x) : J g (flip t x) := by
  have r := h.join (hidden h n) e
  rwa [(unitG g).1] at r

theorem both (h : System t J) (n : ¬ Single J) : J z 0 := by
  obtain ⟨x,p⟩ := h.left a
  obtain ⟨y,q⟩ := h.left b
  have e := h.join (reverse h (h.join p q)) (h.join q p)
  rw [show gmul (rev (gmul a b)) (gmul b a) = z by decide] at e
  have comm : ∀ t x y, prod t (inv t (prod t x y)) (prod t y x) = 0 ∨
      prod t (inv t (prod t x y)) (prod t y x) = 2 := by decide +kernel
  rcases comm t x y with r|r <;> rw [r] at e
  · exact e
  · have k := double h n e
    rwa [show flip t 2 = 0 from (by decide : ∀ s, flip s 2 = 0) t] at k

theorem blind (h : System t J) (n : ¬ Single J) {g x} (e : J g x) : J (neg g) x := by
  have r := h.join (both h n) e
  rwa [(unitE t x).1] at r

def Observable (J : Rel) := ∃ u : G → Bool, ∃ v : E → Bool,
  (∀ g x, J g x → u g = v x) ∧ ∃ g, u (neg g) ≠ u g

theorem determined (h : System t J) (p : Observable J) : Single J := by
  obtain ⟨u,v,s,g,d⟩ := p
  obtain ⟨x,e⟩ := h.left g
  exact Classical.byContradiction fun n => d ((s _ _ (blind h n e)).trans (s _ _ e).symm)

end Joint

namespace Joint
open Return
set_option maxHeartbeats 12000000
set_option maxRecDepth 8000
variable {t : Bool} {J : Rel}

def sec (x : E) : G := ⟨(toQ x).val,by omega⟩
def project (k : Bool) (g : G) : E :=
  if k && (aa g == 1) then H (index g) 2 else index g

theorem section_law :
    (∀ x y, sec (H x y) = gmul (sec x) (sec y)) ∧
    (∀ k x, project k (sec x) = x) ∧ sec 0 = 0 ∧ sec 2 = z ∧
    (∀ g, g = gmul (sec (index g)) (if aa g = 1 then tt else 0)) ∧
    (∀ k g h, project k (gmul g h) = H (project k g) (project k h)) := by decide +kernel

def Onto (t : Bool) (f : G → E) :=
  (∀ g h, f (gmul g h) = prod t (f g) (f h)) ∧ ∀ x, ∃ g, f g = x

theorem graph (h : System t J) (p : Single J) :
    ∃ f, Onto t f ∧ ∀ g x, J g x ↔ f g = x := by
  let f := fun g => Classical.choose (h.left g)
  have ok (g) : J g (f g) := Classical.choose_spec (h.left g)
  refine ⟨f,⟨fun g k => p _ _ _ (ok _) (h.join (ok g) (ok k)),?_⟩,?_⟩
  · intro x
    obtain ⟨g,e⟩ := h.right x
    exact ⟨g,p _ _ _ (ok _) e⟩
  · intro g x
    exact ⟨fun e => p _ _ _ (ok _) e, fun e => e ▸ ok g⟩

theorem forced {f : G → E} (h : Onto t f) :
    f 0 = 0 ∧ f z = 2 ∧ t = true := by
  have zero : f 0 = 0 :=
    (by decide : ∀ t x, x = prod t x x → x = 0) t _ (h.1 0 0)
  obtain ⟨g,hg⟩ := h.2 1
  have sq : ∀ u, gmul u u = 0 ∨ gmul u u = z := by decide
  have two := h.1 g g
  rw [hg,show prod t 1 1 = 2 from (by decide : ∀ s, prod s 1 1 = 2) t] at two
  have sign : f z = 2 := by
    rcases sq g with r|r <;> rw [r] at two
    · rw [zero] at two; contradiction
    · exact two
  refine ⟨zero,sign,?_⟩
  cases t
  · obtain ⟨u,hu⟩ := h.2 4
    have eq := h.1 u u
    rw [hu] at eq
    rcases sq u with r|r
    · have central : ∀ x y, gmul x x = 0 → gmul x y = gmul y x := by decide +kernel
      have bad := congrArg f (central u g r)
      rw [h.1,h.1,hu,hg] at bad
      exact False.elim ((by decide : D 4 1 ≠ D 1 4) bad)
    · rw [r,sign] at eq; contradiction
  · rfl

def Iso (t : Bool) (p : E → E) :=
  (∀ x y, p (H x y) = prod t (p x) (p y)) ∧
  (∀ x y, p x = p y → x = y) ∧ (∀ y, ∃ x, p x = y)

def Shared (t : Bool) (J : Rel) := ∃ k p, Iso t p ∧ ∀ g x, J g x ↔ p (project k g) = x

theorem normal_form {f : G → E} (h : Onto t f) :
    ∃ k, Iso t (fun x => f (sec x)) ∧ ∀ g, f (sec (project k g)) = f g := by
  obtain ⟨hz,hs,rfl⟩ := forced h
  have kt : f tt = 0 ∨ f tt = 2 := by
    have e := h.1 tt tt
    rw [show gmul tt tt = 0 by decide,hz] at e
    exact (by decide : ∀ a, 0 = H a a → a = 0 ∨ a = 2) _ e
  let k := f tt == 2
  have eq (g) : f (sec (project k g)) = f g := by
    have decomp := congrArg f (section_law.2.2.2.2.1 g)
    rw [h.1] at decomp
    unfold project k
    split
    · rename_i p
      simp at p
      rw [section_law.1,h.1,section_law.2.2.2.1,hs]
      simpa [p.2,p.1,H] using decomp.symm
    · rename_i p
      have e : f (if aa g = 1 then tt else 0) = 0 := by
        split <;> simp_all
      rw [e,(unitE true _).2.1] at decomp
      exact decomp.symm
  refine ⟨k,⟨fun x y => by simp only [section_law.1,h.1],?_,?_⟩,eq⟩
  · intro x y e
    change f (sec x) = f (sec y) at e
    have test (w : E) (p : f (sec w) = 0) : w = 0 := by
      by_cases d : w = 0
      · exact d
      have q := congrArg f (section_law.1 w w)
      rw [h.1,p] at q
      have law : ∀ v, v ≠ 0 → v = 2 ∨ H v v = 2 := by decide
      rcases law w d with rfl|r
      · rw [section_law.2.2.2.1,hs] at p; contradiction
      · rw [r,section_law.2.2.2.1,hs] at q; contradiction
    apply ((unitE true x).2.2.2.2 y).mp
    apply test
    rw [section_law.1,h.1,← e,← h.1,← section_law.1,
      H,((unitE true x).2.2.2.2 x).mpr rfl,section_law.2.2.1,hz]
  · intro y
    obtain ⟨g,hg⟩ := h.2 y
    exact ⟨project k g,(eq g).trans hg⟩

theorem shared_iff (h : System t J) : Shared t J ↔ Single J := by
  constructor
  · rintro ⟨k,p,_,e⟩ g x y a b
    exact ((e _ _).mp a).symm.trans ((e _ _).mp b)
  · intro s
    obtain ⟨f,hf,e⟩ := graph h s
    obtain ⟨k,iso,eq⟩ := normal_form hf
    exact ⟨k,_,iso,fun g x => by rw [e,eq]⟩

end Joint

namespace Joint
open Return
variable {t : Bool} {J : Rel}

def Fits (J : Rel) (n : Nat) := ∃ r : Fin n → G, ∃ s : Fin n → E,
  ∀ g x, J g x → ∃ i, r i = g ∧ s i = x

theorem count {n k : Nat} (h : Fits J n) (tag : G → E → Fin k)
    (cover : ∀ u, ∃ g x, J g x ∧ tag g x = u) : k ≤ n := by
  obtain ⟨r,s,f⟩ := h
  have sub : List.finRange k ⊆ (List.finRange n).map (fun i => tag (r i) (s i)) := by
    intro u _
    obtain ⟨g,x,p,rfl⟩ := cover u
    obtain ⟨i,rfl,rfl⟩ := f g x p
    exact List.mem_map.mpr ⟨i,List.mem_finRange _,rfl⟩
  have nd : (List.finRange k).Nodup := List.nodup_finRange k
  simpa only [List.length_map,List.length_finRange] using nd.length_le_of_subset sub

theorem lower (h : System t J) {n} (p : Fits J n) : 16 ≤ n := by
  apply count p (fun g _ => g)
  intro g
  obtain ⟨x,e⟩ := h.left g
  exact ⟨g,x,e,rfl⟩

theorem gap (h : System t J) (bad : ¬ Single J) {n} (p : Fits J n) : 32 ≤ n := by
  let f := fun g => Classical.choose (h.left g)
  have ok (g) : J g (f g) := Classical.choose_spec (h.left g)
  let tag := fun (g : G) (x : E) => (⟨g.val + (if x = f g then 0 else 16),by split <;> omega⟩ : Fin 32)
  apply count p tag
  intro i
  let g : G := ⟨i.val%16, by omega⟩
  by_cases e : i.val < 16
  · refine ⟨g,_,ok g,?_⟩
    apply Fin.ext; simp [tag,g]; omega
  · refine ⟨g,_,double h bad (ok g),?_⟩
    apply Fin.ext
    simp only [tag,ite_eq_right (unitE t (f g)).2.2.1]
    unfold g; simp only; omega

theorem fits_iff (h : System t J) : Fits J 16 ↔ Single J := by
  constructor
  · intro p; exact Classical.byContradiction (fun n => (by decide : ¬ 32 ≤ 16) (gap h n p))
  · intro s
    obtain ⟨f,_,e⟩ := graph h s
    exact ⟨id,f,fun g x p => ⟨g,rfl,(e g x).mp p⟩⟩

theorem observable_iff (h : System t J) : Observable J ↔ Shared t J := by
  rw [shared_iff h]
  refine ⟨determined h,fun p => ?_⟩
  obtain ⟨f,hf,e⟩ := graph h p
  obtain ⟨u,v,_⟩ := forced hf
  refine ⟨fun g => f g == 0,fun x => x == 0,fun g x q => by simp only [(e g x).mp q],0,?_⟩
  change (f z == 0) ≠ (f 0 == 0)
  rw [v,u]; decide

-- Exact control. Even full agreement on the two visible bits and
-- composability do not force the central sign to be shared.
def Visible (g : G) (x : E) := Two.vis (index g) = Two.vis x
theorem visible_system (t : Bool) : System t Visible := by
  refine ⟨fun g => ⟨index g,rfl⟩,fun x => ⟨sec x,?_⟩,?_⟩
  · exact congrArg Two.vis (section_law.2.1 false x)
  · intro g k x y p q
    unfold Visible at *
    rw [← product.1, (product.2.1 _ _ _).1,Two.quotient.1,Two.quotient.1,p,q]

theorem extra : ¬ Single Visible := by
  intro h
  exact (by decide : (0:E) ≠ 2) (h 0 0 2 rfl rfl)

theorem one_more : Fits Visible 32 := by
  let r : Fin 32 → G := fun i => ⟨i.val%16,by omega⟩
  let s := fun i => if i.val < 16 then index (r i) else flip true (index (r i))
  refine ⟨r,s,fun g x p => ?_⟩
  have v := (Two.quotient.2.2.1 true x (index g)).mp (Eq.symm p)
  rcases v with rfl|rfl
  · let i : Fin 32 := ⟨g.val,by omega⟩
    have e : r i = g := by apply Fin.ext; simp only [r,i]; omega
    exact ⟨i,e,by simp only [s,ite_eq_left (show i.val < 16 from g.isLt),e]⟩
  · let i : Fin 32 := ⟨g.val+16,by omega⟩
    have e : r i = g := by apply Fin.ext; simp only [r,i]; omega
    exact ⟨i,e,by simp only [s,ite_eq_right (show ¬ i.val < 16 by unfold i; simp),e]; rfl⟩

theorem optimal_control :
    System false Visible ∧ Fits Visible 32 ∧ (∀ n, Fits Visible n → 32 ≤ n) ∧ ¬ Observable Visible :=
  ⟨visible_system _,one_more,fun _ => gap (visible_system false) extra,
    fun p => extra (determined (visible_system false) p)⟩

end Joint

namespace Joint
open Return
set_option maxHeartbeats 14000000
set_option maxRecDepth 8000
abbrev Key := Fin 3
abbrev Path := List Key
abbrev Send := Key → E
def mark (i : Key) : G := if i = 0 then a else if i = 1 then b else c
def home : Path → G
  | [] => 0
  | i::w => gmul (mark i) (home w)
def actual (m : Machine) (x : X) : Path → X
  | [] => x
  | i::w => (if i = 0 then m.P else if i = 1 then m.Q else m.R) (actual m x w)
def away (t : Bool) (send : Send) : Path → E
  | [] => 0
  | i::w => prod t (send i) (away t send w)

theorem run (m : Machine) (ok : m.Test) (x : X) (w : Path) :
    actual m x w = m.orbit x (home w) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [actual,ih,home,mark]
    split
    · exact (m.action ok x _).1
    · split
      · exact (m.action ok x _).2.1
      · exact (m.action ok x _).2.2

theorem same (m : Machine) (ok : m.Test) (x : X) (u v : Path) :
    actual m x u = actual m x v ↔ home u = home v := by
  rw [run m ok,run m ok]
  exact ⟨Machine.faithful16 _ (m.onto ok x) _ _,congrArg _⟩

def spell (g : G) : Path :=
  [[],[1,2],[0,0,0,2],[0,1],[0,0],[0,0,1,2],[0,2],[0,0,0,1],
   [1,0,2],[0],[1],[2],[0,1,2],[0,0,0],[0,0,1],[0,0,2]][g.val]!
theorem reach : ∀ g, home (spell g) = g := by decide +kernel

variable {t : Bool} {send : Send}
def paired (t : Bool) (send : Send) : Rel := fun g x =>
  ∃ w, home w = g ∧ away t send w = x
def Active (t : Bool) (send : Send) := ∃ u v,
  away t send (u++v) ≠ away t send (v++u)

theorem append (t : Bool) (send : Send) (u v : Path) :
    home (u++v) = gmul (home u) (home v) ∧
    away t send (u++v) = prod t (away t send u) (away t send v) := by
  induction u with
  | nil => exact ⟨(unitG _).1.symm,(unitE t _).1.symm⟩
  | cons i w ih => simp only [List.cons_append,home,away,ih.1,ih.2,gmul_assoc,assoc,and_self]

-- Two noncommuting elements already realize all eight classes.
theorem span (t : Bool) (P : E → Prop) (zero : P 0)
    (cl : ∀ x y, P x → P y → P (prod t x y)) {x y : E} (px : P x) (py : P y)
    (ne : prod t x y ≠ prod t y x) : ∀ k, P k := by
  have comm : ∀ t x y, prod t x y ≠ prod t y x →
      prod t (inv t (prod t x y)) (prod t y x) = 2 := by decide +kernel
  have p := cl x y px py
  have q : P 2 := (comm t x y ne) ▸ cl _ _ (cl _ _ (cl _ _ p p) p) (cl _ _ py px)
  have all : ∀ t x y, prod t x y ≠ prod t y x → ∀ k : E,
      k = 0 ∨ k = x ∨ k = y ∨ k = prod t x y ∨ k = 2 ∨
      k = flip t x ∨ k = flip t y ∨ k = flip t (prod t x y) := by decide +kernel
  intro k
  rcases all t x y ne k with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact zero
  · exact px
  · exact py
  · exact p
  · exact q
  · exact cl _ _ q px
  · exact cl _ _ q py
  · exact cl _ _ q p

theorem system (act : Active t send) : System t (paired t send) := by
  refine ⟨fun g => ⟨_,spell g,reach _,rfl⟩,?_,?_⟩
  · obtain ⟨u,v,h⟩ := act
    rw [(append _ _ _ _).2,(append _ _ _ _).2] at h
    have cl : ∀ x y, (∃ w, away t send w = x) → (∃ w, away t send w = y) →
        ∃ w, away t send w = prod t x y := by
      rintro _ _ ⟨a,rfl⟩ ⟨b,rfl⟩; exact ⟨_,(append _ _ a b).2⟩
    intro x
    obtain ⟨w,rfl⟩ := span t _ ⟨[],rfl⟩ cl ⟨u,rfl⟩ ⟨v,rfl⟩ h x
    exact ⟨_,w,rfl,rfl⟩
  · rintro _ _ _ _ ⟨u,rfl,rfl⟩ ⟨v,rfl,rfl⟩
    exact ⟨u++v,append _ _ _ _⟩

-- One bit produced by transport, readable on the two-record state.
def Signal (m : Machine) (x : X) (t : Bool) (send : Send) :=
  ∃ test : E → Bool, Reads (actual m x) (fun w => test (away t send w)) ∧
    ∃ u v, test (away t send (u++v)) ≠ test (away t send (v++u))

theorem signal_iff (m : Machine) (ok : m.Test) (x : X) :
    Signal m x t send ↔ Active t send ∧ Shared t (paired t send) := by
  constructor
  · rintro ⟨test,p,u,v,d⟩
    have act : Active t send := ⟨u,v,fun h => d (congrArg test h)⟩
    have h := system act
    refine ⟨act,(observable_iff h).mp ⟨fun g => test (away t send (spell g)),test,?_,?_⟩⟩
    · rintro _ _ ⟨w,rfl,rfl⟩
      exact (fibres _ _).mp p _ _ ((same m ok x _ _).mpr (reach _))
    · have neq : home (v++u) ≠ home (u++v) := fun e =>
        d ((fibres _ _).mp p _ _ ((same m ok x _ _).mpr e.symm))
      have sw : ∀ g k, gmul k g ≠ gmul g k → neg (gmul g k) = gmul k g := by decide +kernel
      have e : neg (home (u++v)) = home (v++u) := by
        rw [(append t send _ _).1,(append t send _ _).1] at neq ⊢
        exact sw _ _ neq
      have sameBit (w) : test (away t send (spell (home w))) = test (away t send w) :=
        (fibres _ _).mp p _ _ ((same m ok x _ _).mpr (reach _))
      exact ⟨home (u++v),by simp only [e,sameBit]; exact Ne.symm d⟩
  · rintro ⟨act,shared⟩
    have h := system act
    have s := (shared_iff h).mp shared
    have p : Reads (actual m x) (away t send) := (fibres _ _).mpr fun w r k =>
      s _ _ _ ⟨w,rfl,rfl⟩ ⟨r,(same m ok x w r).mp k |>.symm,rfl⟩
    obtain ⟨l,r,ne⟩ := act
    refine ⟨fun z => z == away t send (l++r), (fibres _ _).mpr ?_, l,r,?_⟩
    · exact fun a b k => congrArg (fun z => z == away t send (l++r)) ((fibres _ _).mp p _ _ k)
    · simp [Ne.symm ne]

end Joint

namespace Joint
open Return
set_option maxHeartbeats 8000000

def wired (k : Bool) : Send := fun i => project k (mark i)

theorem quaternion_words (k : Bool) (w : Path) :
    away true (wired k) w = project k (home w) := by
  induction w with
  | nil => exact (by decide : ∀ u, (0:E) = project u 0) k
  | cons i w ih => rw [away,home,ih,section_law.2.2.2.2.2]; rfl

theorem wired_active : ∀ t k, Active t (wired k) := by
  intro t k
  exact ⟨[0],[1],(by decide : ∀ t k, away t (wired k) ([0]++[1]) ≠
    away t (wired k) ([1]++[0])) t k⟩

theorem compact (k : Bool) : Fits (paired true (wired k)) 16 := by
  refine ⟨id,project k,?_⟩
  rintro _ _ ⟨w,rfl,rfl⟩
  exact ⟨_,rfl,(quaternion_words _ _).symm⟩

theorem wired_shared (k : Bool) : Shared true (paired true (wired k)) := by
  have h := system (wired_active true k)
  exact (shared_iff h).mpr ((fits_iff h).mp (compact k))

theorem aligned (t k : Bool) (w : Path) : Visible (home w) (away t (wired k) w) := by
  have h := visible_system t
  induction w with
  | nil => rfl
  | cons i w ih =>
    exact h.join ((by unfold Visible; decide : ∀ i k, Visible (mark i) (wired k i)) i k) ih

-- AABB is an invisible change of transport at the return origin.
theorem loop : home [0,0,1,1] = 0 ∧
    ∀ k, away false (wired k) [0,0,1,1] = 2 ∧ away true (wired k) [0,0,1,1] = 0 := by decide

theorem mismatch (k : Bool) : paired false (wired k) = Visible := by
  have h := system (wired_active false k)
  funext g x; apply propext
  constructor
  · rintro ⟨w,rfl,rfl⟩; exact aligned _ _ w
  · intro e
    obtain ⟨y,p⟩ := h.left g
    have q : Visible g y := by
      obtain ⟨w,rfl,rfl⟩ := p
      exact aligned _ _ w
    have bothSigns : paired false (wired k) 0 2 := ⟨_,loop.1,(loop.2 k).1⟩
    have r := h.join bothSigns p
    rw [(unitG _).1] at r
    rcases (Two.quotient.2.2.1 false x y).mp ((Eq.symm e).trans q) with rfl|rfl
    · exact p
    · exact r

theorem ambiguity :
    (∀ k, Shared true (paired true (wired k))) ∧
    (∀ x, project false (sec x) = project true (sec x)) ∧
    project false tt = 0 ∧ project true tt = 2 :=
  ⟨wired_shared,by decide,by decide,by decide⟩

-- Dropping order sensitivity leaves a composable two-record dihedral
-- example, with a nonconstant transport in the rotation subgroup.
def passive : Send := fun i => if i = 0 then 2 else 0
def collapsed (g : G) : E := if (aa g + (pq g).val/2%2)%2 = 1 then 2 else 0

theorem passive_words (w : Path) : away false passive w = collapsed (home w) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [away,home,ih]
    exact (by decide +kernel : ∀ i g, D (passive i) (collapsed g) =
      collapsed (gmul (mark i) g)) i _

theorem inactive : Fits (paired false passive) 16 ∧
    away false passive [0] ≠ away false passive [] ∧ ¬ Active false passive := by
  refine ⟨⟨id,collapsed,?_⟩,by decide,?_⟩
  · rintro _ _ ⟨w,rfl,rfl⟩; exact ⟨_,rfl,(passive_words _).symm⟩
  · rintro ⟨u,v,ne⟩
    apply ne
    rw [passive_words,passive_words,(append false passive _ _).1,(append false passive _ _).1]
    exact (by decide +kernel : ∀ g h, collapsed (gmul g h) = collapsed (gmul h g)) _ _

end Joint

namespace Joint
open Return
abbrev Entry := Bool × T
abbrev Kit := Key → Entry
def Legal (A : Dec) (c : Kit) := ∀ i, Allowed A (c i).1 (c i).2
def path (c : Kit) : Path → Entry
  | [] => (false,fun _ _ => 0)
  | i::w => ((c i).1 ^^ (path c w).1,composeT (c i).1 (c i).2 (path c w).2)
def Equivalent (c : Kit) (u v : Path) :=
  (path c u).1 = (path c v).1 ∧ Gauge (path c u).2 (path c v).2
def Sensitive (c : Kit) := ∃ u v, ¬ Equivalent c (u++v) (v++u)

-- One binary function of experiments can be read on either side.
def CommonBit (m : Machine) (x : X) (c : Kit) := ∃ b : Path → Bool,
  Reads (actual m x) b ∧ (∀ u v, Equivalent c u v → b u = b v) ∧
  ∃ u v, b (u++v) ≠ b (v++u)

-- Just an encoding of experiments. No decoder law for multiplication.
def Capacity (m : Machine) (x : X) (c : Kit) (n : Nat) :=
  ∃ r : Path → Fin n, ∀ u v, r u = r v →
    actual m x u = actual m x v ∧ Equivalent c u v

-- For all words, the transport class is exactly the return quotient.
def SameLaw (c : Kit) := ∃ k, ∀ u v, Equivalent c u v ↔
  project k (home u) = project k (home v)

def Models (c : Kit) (t : Bool) (send : Send) :=
  ∀ u v, Equivalent c u v ↔ away t send u = away t send v

variable {A : Dec} {c : Kit} {t : Bool} {send : Send}
theorem realizations (table : Table A (prod t)) :
    (∀ c, Legal A c → ∃ send, Models c t send) ∧
    (∀ send, ∃ c, Legal A c ∧ Models c t send) := by
  obtain ⟨lab,onL,eqL,joinL⟩ := table
  let label := fun (c : Kit) i => lab (c i).1 (c i).2
  have zero : Allowed A false (fun _ _ => 0) := by
    intro s g h
    refine ⟨0,?_⟩
    unfold delta; rw [Bool.xor_false]; grind
  have unit : lab false (fun _ _ => 0) = 0 := by
    have e := (joinL _ _ _ _ zero zero).2
    have z : composeT false (fun _ _ => 0) (fun _ _ => 0) = (fun _ _ => 0) := by
      funext s g; unfold composeT; grind
    rw [Bool.xor_self,z] at e
    exact (by decide : ∀ t a, a = prod t a a → a = 0) _ _ e
  have ev (c : Kit) (p : Legal A c) (w) : Allowed A (path c w).1 (path c w).2 ∧
      lab (path c w).1 (path c w).2 = away t (label c) w := by
    induction w with
    | nil => exact ⟨zero,unit⟩
    | cons i w ih =>
      have k := joinL _ _ _ _ (p i) ih.1
      rw [ih.2] at k
      exact k
  have good (c : Kit) (p : Legal A c) : Models c t (label c) := by
    intro u v
    rw [← (ev c p u).2,← (ev c p v).2]
    exact (eqL _ _ _ _ (ev c p u).1 (ev c p v).1).symm
  refine ⟨fun c p => ⟨_,good c p⟩,fun send => ?_⟩
  let e := fun i => Classical.choose (onL (send i))
  let u := fun i => Classical.choose (Classical.choose_spec (onL (send i)))
  let c : Kit := fun i => (e i,u i)
  have spec (i) : Allowed A (c i).1 (c i).2 ∧ label c i = send i :=
    Classical.choose_spec (Classical.choose_spec (onL (send i)))
  have ok : Legal A c := fun i => (spec i).1
  exact ⟨c,ok,(show label c = send from funext fun i => (spec i).2) ▸ good c ok⟩

theorem sensitive (p : Models c t send) : Sensitive c ↔ Active t send := by
  unfold Models at p
  simp only [Sensitive,Active,p,Ne]

theorem common (p : Models c t send) (m : Machine) (x : X) :
    CommonBit m x c ↔ Signal m x t send := by
  constructor
  · rintro ⟨b,r,s,u,v,n⟩
    have k : Reads (away t send) b := (fibres _ _).mpr fun a d e => s a d ((p _ _).mpr e)
    obtain ⟨dec,hd⟩ := k
    classical
    let test := fun z => if h : ∃ w, away t send w = z then dec ⟨z,h⟩ else false
    have eq : (fun w => test (away t send w)) = b := by
      funext w
      simp only [test,dite_eq_left (show ∃ u, away t send u = away t send w from ⟨w,rfl⟩)]
      exact hd w
    refine ⟨test,eq.symm ▸ r,u,v,?_⟩
    exact fun e => n ((congrFun eq _).symm.trans (e.trans (congrFun eq _)))
  · rintro ⟨b,r,n⟩
    exact ⟨_,r,fun u v e => congrArg b ((p _ _).mp e),n⟩

theorem capacity (p : Models c t send) {m : Machine} (ok : m.Test) (x : X) (n : Nat) :
    Capacity m x c n ↔ Fits (paired t send) n := by
  classical
  constructor
  · rintro ⟨r,h⟩
    let rep := fun i => if e : ∃ w, r w = i then Classical.choose e else []
    have eq (w) : r (rep (r w)) = r w := by
      have e : ∃ u, r u = r w := ⟨w,rfl⟩
      simp only [rep,dite_eq_left e]; exact Classical.choose_spec e
    refine ⟨fun i => home (rep i),fun i => away t send (rep i),?_⟩
    rintro _ _ ⟨w,rfl,rfl⟩
    obtain ⟨a,b⟩ := h _ _ (eq w)
    exact ⟨r w,(same m ok x _ _).mp a,(p _ _).mp b⟩
  · rintro ⟨f,g,h⟩
    have got (w) := h _ _ ⟨w,rfl,rfl⟩
    let r := fun w => Classical.choose (got w)
    have e (w) : f (r w) = home w ∧ g (r w) = away t send w := Classical.choose_spec (got w)
    refine ⟨r,fun u v d => ?_⟩
    have a := e u
    rw [d] at a
    exact ⟨(same m ok x _ _).mpr (a.1.symm.trans (e v).1),(p _ _).mpr (a.2.symm.trans (e v).2)⟩

end Joint

namespace Joint
open Return
variable {m : Machine} {t : Bool} {send : Send} {c : Kit}

theorem law_iff (p : Models c t send) (a : Sensitive c) :
    SameLaw c ↔ Shared t (paired t send) := by
  constructor
  · rintro ⟨k,e⟩
    apply (shared_iff (system ((sensitive p).mp a))).mpr
    rintro _ _ _ ⟨u,rfl,rfl⟩ ⟨v,h,rfl⟩
    exact (p _ _).mp ((e _ _).mpr (congrArg _ h.symm))
  · rintro ⟨k,f,iso,j⟩
    have eq (w) := (j _ _).mp ⟨w,rfl,rfl⟩
    refine ⟨k,fun u v => ?_⟩
    rw [p,← eq u,← eq v]
    exact ⟨iso.2.1 _ _,congrArg f⟩

-- Any noncommuting trial supplies the required reachability. A single
-- observed order difference then suffices to recover the entire class.
theorem exact (p : Models c t send) (ok : m.Test) (x : X) (a : Sensitive c) :
    (CommonBit m x c ↔ SameLaw c) ∧
    (Capacity m x c 16 ↔ SameLaw c) ∧
    (∀ n, Capacity m x c n → 16 ≤ n ∧ (n < 32 → SameLaw c)) ∧
    (SameLaw c → t = true ∧ Reads (actual m x) (away t send)) := by
  have act := (sensitive p).mp a
  have h := system act
  have e := (law_iff p a).trans (shared_iff h)
  refine ⟨by rw [common p,signal_iff m ok,and_iff_right act,law_iff p a],
    (capacity p ok x 16).trans ((fits_iff h).trans e.symm),?_,?_⟩
  · intro n q
    have fits := (capacity p ok x n).mp q
    exact ⟨lower h fits,fun b => e.mpr (Classical.byContradiction fun d =>
      Nat.not_le_of_gt b (gap h d fits))⟩
  · intro s
    have single := e.mp s
    obtain ⟨f,hf,_⟩ := graph h single
    refine ⟨(forced hf).2.2,(fibres _ _).mpr ?_⟩
    intro u v r
    exact single _ _ _ ⟨u,rfl,rfl⟩ ⟨v,((same m ok x u v).mp r).symm,rfl⟩

def Can (A : Dec) (m : Machine) (x : X) (n : Nat) :=
  ∃ c, Legal A c ∧ Sensitive c ∧ Capacity m x c n
def Minimum (A : Dec) (m : Machine) (x : X) (n : Nat) :=
  Can A m x n ∧ ∀ k, Can A m x k → n ≤ k

theorem optimum {A : Dec} (table : Table A (prod t)) (ok : m.Test) (x : X) :
    Minimum A m x (if t then 16 else 32) := by
  constructor
  · obtain ⟨kit,l,p⟩ := (realizations table).2 (wired false)
    refine ⟨kit,l,(sensitive p).mpr (wired_active _ _),(capacity p ok x _).mpr ?_⟩
    cases t
    · rw [mismatch]; exact one_more
    · exact compact false
  · rintro n ⟨kit,l,s,b⟩
    obtain ⟨send,p⟩ := (realizations table).1 kit l
    obtain ⟨_,_,h,r⟩ := exact p ok x s
    split
    · exact (h n b).1
    · rename_i ne
      exact Nat.le_of_not_gt fun lt => ne (r ((h n b).2 lt)).1

theorem unique_min {A : Dec} {x : X} {n k : Nat} (p : Minimum A m x n)
    (q : Minimum A m x k) : n = k := Nat.le_antisymm (p.2 _ q.1) (q.2 _ p.1)

theorem comparison (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (A : Dec) (ha : Decorates f d i l A)
    (ok : m.Test) (x : X) :
    (Minimum A m x 16 ↔ Matches f twist) ∧
    (Minimum A m x 32 ↔ Matches f zero) ∧
    (Can A m x 16 ↔ Changes f d i) ∧
    (∀ kit, Legal A kit → Sensitive kit →
      (CommonBit m x kit ↔ SameLaw kit) ∧ (Capacity m x kit 16 ↔ SameLaw kit) ∧
      (SameLaw kit → Matches f twist ∧ Changes f d i)) := by
  obtain ⟨flat,tw,ch⟩ := (end_iff f hf d hd odd i l).2 A ha
  have either : Table A D ∨ Table A H := (cases_bulk f hf).imp flat.mpr tw.mpr
  have low (h : Table A H) : Minimum A m x 16 := optimum (t := true) h ok x
  have high (h : Table A D) : Minimum A m x 32 := optimum (t := false) h ok x
  have cost : Can A m x 16 → Table A H := fun q => either.resolve_left fun e =>
    (by decide : ¬ 32 ≤ 16) ((high e).2 _ q)
  refine ⟨⟨fun q => tw.mp (cost q.1),fun q => low (tw.mpr q)⟩,
    ⟨fun q => flat.mp (either.resolve_right fun r =>
      (by decide : 32 ≠ 16) (unique_min q (low r))),fun q => high (flat.mpr q)⟩,
    ⟨fun q => ch.mp (cost q),fun q => (low (ch.mpr q)).1⟩,?_⟩
  intro kit leg s
  obtain ⟨t,h⟩ : ∃ t, Table A (prod t) :=
    either.elim (fun e => ⟨false,e⟩) (fun e => ⟨true,e⟩)
  obtain ⟨send,p⟩ := (realizations h).1 kit leg
  have r := exact p ok x s
  refine ⟨r.1,r.2.1,fun law => ?_⟩
  have ht := cost ⟨kit,leg,s,r.2.1.mpr law⟩
  exact ⟨tw.mp ht,ch.mp ht⟩

end Joint

namespace Joint
open Return
set_option maxHeartbeats 60000000
set_option maxRecDepth 16000
def nine : List Path := [[0,0],[0,1],[0,2],[1,0],[1,1],[1,2],[2,0],[2,1],[2,2]]
def countBy (eq : Path → Path → Bool) : List Path → Nat
  | [] => 0
  | w::ws => (if ws.any (eq w) then 0 else 1) + countBy eq ws

noncomputable def tally (c : Kit) : Nat := by
  classical
  exact countBy (fun u v => decide (Equivalent c u v)) nine

def number (t : Bool) (s : Send) :=
  countBy (fun u v => away t s u == away t s v) nine
variable {t : Bool} {send : Send} {c : Kit}

theorem observed (p : Models c t send) : tally c = number t send := by
  classical
  unfold tally number
  apply congrArg (fun r => countBy r nine)
  funext u v
  exact Bool.eq_iff_iff.mpr (by simp [p u v])

def triple (x y z : E) : Send := fun i => if i = 0 then x else if i = 1 then y else z
theorem tab (s : Send) : s = triple (s 0) (s 1) (s 2) := by
  funext i
  rcases (by decide : ∀ j : Key, j = 0 ∨ j = 1 ∨ j = 2) i with rfl|rfl|rfl <;> rfl

theorem only_seven : ∀ t x y z, number t (triple x y z) = 7 →
    t = true ∧ prod t x y ≠ prod t y x := by decide +kernel

open ObeliskV6.Bridges.QuaternionFourClass
def value (s : Send) (g : G) := away true s (spell g)
theorem steps : ∀ x y z, number true (triple x y z) = 7 →
    ∀ i g, value (triple x y z) (gmul (mark i) g) =
      H (triple x y z i) (value (triple x y z) g) := by decide +kernel

theorem all_words (s : Send) (e : number true s = 7) (w : Path) :
    away true s w = value s (home w) := by
  have step : ∀ i g, value s (gmul (mark i) g) = H (s i) (value s g) := by
    rw [tab s] at e ⊢; exact steps _ _ _ e
  induction w with
  | nil => rfl
  | cons i w ih => rw [away,home,ih,step]

theorem seven_iff (p : Models c t send) : tally c = 7 ↔ SameLaw c := by
  constructor
  · intro n
    rw [observed p] at n
    have e := only_seven t (send 0) (send 1) (send 2) (by rwa [← tab])
    obtain ⟨rfl,d⟩ := e
    have act : Active true send := by
      refine ⟨[0],[1],?_⟩
      simp only [List.cons_append,List.nil_append,away,(unitE _ _).2.1]
      exact d
    have h := system act
    apply (law_iff p ((sensitive p).mpr act)).mpr
    apply (shared_iff h).mpr
    rintro _ _ _ ⟨u,rfl,rfl⟩ ⟨v,r,rfl⟩
    rw [all_words _ n,all_words _ n,r]
  · rintro ⟨k,e⟩
    have eq : tally c = countBy (fun u v => project k (home u) == project k (home v)) nine := by
      classical
      unfold tally
      apply congrArg (fun r => countBy r nine)
      funext u v
      exact Bool.eq_iff_iff.mpr (by simp [e u v])
    rw [eq]
    exact (by decide +kernel : ∀ j, countBy (fun u v =>
      project j (home u) == project j (home v)) nine = 7) k

end Joint

namespace Joint
open Return
variable {m : Machine} {A : Dec}

theorem aligned_flat (flat : Table A D) (ok : m.Test) (x : X) :
    ∃ c, Legal A c ∧ Sensitive c ∧
      (∀ w, Visible (home w) (away false (wired false) w)) ∧
      Models c false (wired false) ∧ Capacity m x c 32 ∧
      (∀ n, Capacity m x c n → 32 ≤ n) ∧ ¬ SameLaw c ∧
      actual m x [0,0,1,1] = actual m x [] ∧ ¬ Equivalent c [0,0,1,1] [] := by
  obtain ⟨c,l,p⟩ := (realizations (t := false) flat).2 (wired false)
  have s := (sensitive p).mpr (wired_active _ _)
  refine ⟨c,l,s,aligned _ _,p,(capacity p ok x _).mpr ?_,?_,?_,(same _ ok _ _ _).mpr loop.1,?_⟩
  · rw [mismatch]; exact one_more
  · intro n h
    have k := (capacity p ok x _).mp h
    rw [mismatch] at k
    exact optimal_control.2.2.1 _ k
  · intro eq
    exact Bool.false_ne_true (((exact p ok x s).2.2.2 eq).1)
  · rw [p,(loop.2 false).1,away]; decide

theorem commuting_flat (flat : Table A D) (ok : m.Test) (x : X) :
    ∃ c, Legal A c ∧ Capacity m x c 16 ∧ ¬ Sensitive c ∧ ¬ Equivalent c [0] [] := by
  obtain ⟨c,l,p⟩ := (realizations (t := false) flat).2 passive
  exact ⟨c,l,(capacity p ok x _).mpr inactive.1,
    fun e => inactive.2.2 ((sensitive p).mp e),fun e => inactive.2.1 ((p _ _).mp e)⟩

-- The semidirect rival has a genuine dihedral quotient. Project off
-- the high bit of the second residue, using the control's fibre names.
def rivalIndex (x : X) : E :=
  let w := Control.pack x
  ⟨w.1.val + 4*(w.2.val%2),by omega⟩

theorem rival_projection (w : Path) :
    rivalIndex (actual Control.machine (0,0) w) = away false (wired false) w := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [actual,away,← ih]
    have step : ∀ i u v, rivalIndex ((if i = 0 then Control.machine.P else
        if i = 1 then Control.machine.Q else Control.machine.R) (u,v)) =
        D (wired false i) (rivalIndex (u,v)) := by decide +kernel
    exact step _ _ _

theorem rival_flat (flat : Table A D) :
    ¬ Control.machine.Test ∧ ∃ c, Legal A c ∧ Sensitive c ∧
      Capacity Control.machine (0,0) c 16 ∧ ¬ SameLaw c := by
  obtain ⟨c,l,p⟩ := (realizations (t := false) flat).2 (wired false)
  have s := (sensitive p).mpr (wired_active _ _)
  refine ⟨Control.failure.1,c,l,s,⟨fun w => name (actual Control.machine (0,0) w),?_⟩,?_⟩
  · intro u v e
    have inv (x : X) : state (name x) = x := by
      rcases x with ⟨a,b⟩; revert a b; decide
    have eq := congrArg state e
    simp only [inv] at eq
    exact ⟨eq,(p _ _).mpr (by rw [← rival_projection,← rival_projection,eq])⟩
  · intro eq
    have h := system (wired_active false false)
    obtain ⟨_,f,_⟩ := graph h ((shared_iff h).mp ((law_iff p s).mp eq))
    exact Bool.false_ne_true (forced f).2.2

end Joint

namespace Joint
open Return
variable {m : Machine} {c : Kit} {A : Dec}

theorem available (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) :
    ∃ t, Table A (prod t) := by
  obtain ⟨flat,tw,_⟩ := (end_iff f hf d hd odd i l).2 A ha
  exact (cases_bulk f hf).elim (fun h => ⟨false,flat.mpr h⟩) (fun h => ⟨true,tw.mpr h⟩)

theorem detected {t : Bool} {send : Send} (p : Models c t send) :
    SameLaw c → Sensitive c := by
  intro h
  have n := (observed p).symm.trans ((seven_iff p).mpr h)
  have e := only_seven t (send 0) (send 1) (send 2) (by rwa [← tab])
  apply (sensitive p).mpr
  refine ⟨[0],[1],?_⟩
  simp only [List.cons_append,List.nil_append,away,(unitE _ _).2.1]
  exact e.2

-- Multiplication is witnessed directly on the eight gauge classes,
-- with the chosen parity convention recovered as part of the conclusion.
theorem class_product (h : SameLaw c) :
    ∃ k, (∀ u v, Equivalent c u v ↔ project k (home u) = project k (home v)) ∧
      (∀ u v, project k (home (u++v)) = H (project k (home u)) (project k (home v))) ∧
      ∀ a : E, ∃ w, project k (home w) = a := by
  obtain ⟨k,e⟩ := h
  refine ⟨k,e,fun u v => ?_,fun a => ⟨spell (sec a),?_⟩⟩
  · rw [(append true (wired false) u v).1,section_law.2.2.2.2.2]
  · rw [reach,section_law.2.1]

theorem boundary (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x : X)
    (legal : Legal A c) :
    (tally c = 7 ↔ SameLaw c) ∧
    (CommonBit m x c ↔ SameLaw c) ∧
    (Sensitive c ∧ Capacity m x c 16 ↔ SameLaw c) ∧
    (SameLaw c → Table A H ∧ Matches f twist ∧ Changes f d i) ∧
    (Sensitive c → ¬ SameLaw c → ∀ n, Capacity m x c n → 32 ≤ n) := by
  obtain ⟨t,table⟩ := available f hf d hd odd i l ha
  obtain ⟨send,p⟩ := (realizations table).1 c legal
  have det := detected p
  refine ⟨seven_iff p,?_,?_,?_,?_⟩
  · constructor
    · intro b
      obtain ⟨act,sh⟩ := (signal_iff m ok x).mp ((common p m x).mp b)
      exact (law_iff p ((sensitive p).mpr act)).mpr sh
    · exact fun s => (exact p ok x (det s)).1.mpr s
  · exact ⟨fun ⟨a,q⟩ => (exact p ok x a).2.1.mp q,
      fun s => ⟨det s,(exact p ok x (det s)).2.1.mpr s⟩⟩
  · intro s
    have r := ((exact p ok x (det s)).2.2.2 s).1
    subst t
    obtain ⟨_,tw,ch⟩ := (end_iff f hf d hd odd i l).2 A ha
    exact ⟨table,tw.mp table,ch.mp table⟩
  · intro a bad n q
    exact Nat.le_of_not_gt (fun low => bad (((exact p ok x a).2.2.1 n q).2 low))

theorem possible (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x : X) :
    ((∃ kit, Legal A kit ∧ tally kit = 7) ↔ Matches f twist) ∧
    ((∃ kit, Legal A kit ∧ CommonBit m x kit) ↔ Changes f d i) := by
  have h {kit : Kit} (p : Legal A kit) := boundary f hf d hd odd i l ha ok x p
  have q := (comparison f hf d hd odd i l A ha ok x).2.2.1
  have e : (∃ kit, Legal A kit ∧ CommonBit m x kit) ↔ Can A m x 16 := by
    constructor
    · rintro ⟨kit,p,b⟩
      exact ⟨kit,p,(h p).2.2.1.mpr ((h p).2.1.mp b)⟩
    · rintro ⟨kit,p,b⟩
      exact ⟨kit,p,(h p).2.1.mpr ((h p).2.2.1.mp b)⟩
  refine ⟨?_,e.trans q⟩
  constructor
  · rintro ⟨kit,p,b⟩
    exact ((h p).2.2.2.1 ((h p).1.mp b)).2.1
  · intro tw
    obtain ⟨kit,p,b⟩ := (comparison f hf d hd odd i l A ha ok x).1.mpr tw |>.1
    exact ⟨kit,p,(h p).1.mpr ((h p).2.2.1.mp b)⟩

-- A fully synchronized, visibly aligned, order-sensitive countermodel
-- if the extra bit may be stored. The bulk remains trivial.
theorem survives (ok : m.Test) (x : X) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧ Legal A c ∧ Sensitive c ∧
      Models c false (wired false) ∧ Capacity m x c 32 ∧ ¬ SameLaw c ∧
      ¬ CommonBit m x c ∧ (∀ n, Capacity m x c n → 32 ≤ n) := by
  obtain ⟨_,A,dec,flat,_⟩ := Two.independent
  obtain ⟨kit,p,a,_,mD,cap,low,bad,_⟩ := aligned_flat flat ok x
  have e := boundary zero controls.1 tt (by unfold Central; decide) (by decide) 0 0 dec ok x p
  exact ⟨A,kit,dec,flat,p,a,mD,cap,bad,fun b => bad (e.2.1.mp b),low⟩

end Joint

namespace Joint
open Return
set_option maxHeartbeats 30000000
set_option maxRecDepth 9000

-- The return index determines the parity of each key. Any transport's
-- image modulo the centre is an XOR sum of the same three parities.
def readV (p q r : V) : Path → V
  | [] => 0
  | i::w => xor (if i = 0 then p else if i = 1 then q else r) (readV p q r w)

theorem parity_step : ∀ p q r i g,
    readV p q r (spell (gmul (mark i) g)) = readV p q r (i::spell g) := by decide +kernel

theorem visible_word (t : Bool) (s : Send) (w : Path) :
    Two.vis (away t s w) =
    readV (Two.vis (s 0)) (Two.vis (s 1)) (Two.vis (s 2)) (spell (home w)) := by
  induction w with
  | nil => rw [home,show spell 0 = [] by decide,readV,away]; decide
  | cons i w ih =>
    rw [away,Two.quotient.1,home,parity_step,readV,ih]
    rcases (by decide : ∀ j : Key, j = 0 ∨ j = 1 ∨ j = 2) i with rfl|rfl|rfl <;> rfl

theorem one_bit (t : Bool) (s : Send) : Fits (paired t s) 32 := by
  let base := fun g => away t s (spell g)
  let r : Fin 32 → G := fun i => ⟨i.val%16,by omega⟩
  let q := fun i => if i.val < 16 then base (r i) else flip t (base (r i))
  refine ⟨r,q,?_⟩
  rintro g x ⟨w,h,e⟩
  have sameV : Two.vis x = Two.vis (base g) := by
    unfold base; rw [← e,visible_word,visible_word t s (spell g),reach,h]
  rcases (Two.quotient.2.2.1 t x (base g)).mp sameV with rfl|rfl
  · let i : Fin 32 := ⟨g.val,by omega⟩
    have p : r i = g := by apply Fin.ext; simp only [r,i]; omega
    exact ⟨i,p,by simp only [q,ite_eq_left (show i.val < 16 from g.isLt),p]⟩
  · let i : Fin 32 := ⟨g.val+16,by omega⟩
    have p : r i = g := by apply Fin.ext; simp only [r,i]; omega
    exact ⟨i,p,by simp only [q,ite_eq_right (show ¬ i.val < 16 by unfold i; simp),p]; rfl⟩

def Least (m : Machine) (x : X) (c : Kit) (n : Nat) :=
  Capacity m x c n ∧ ∀ j, Capacity m x c j → n ≤ j

theorem sharp {A : Dec} {m : Machine} {c : Kit}
    (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : ObeliskV6.Bridges.CosetTransport.I) (ha : Decorates f d i l A)
    (ok : m.Test) (x : X) (legal : Legal A c) (active : Sensitive c) :
    (tally c = 7 ∧ SameLaw c ∧ Matches f twist ∧ Least m x c 16) ∨
    (tally c ≠ 7 ∧ ¬ SameLaw c ∧ ¬ CommonBit m x c ∧ Least m x c 32) := by
  obtain ⟨t,tab⟩ := available f hf d hd odd i l ha
  obtain ⟨s,p⟩ := (realizations tab).1 c legal
  obtain ⟨seven,commonBit,small,classify,large⟩ := boundary f hf d hd odd i l ha ok x legal
  by_cases e : SameLaw c
  · refine Or.inl ⟨seven.mpr e,e,(classify e).2.1,(small.mpr e).2,?_⟩
    exact fun j cap => lower (system ((sensitive p).mp active)) ((capacity p ok x j).mp cap)
  · exact Or.inr ⟨fun k => e (seven.mp k),e,fun b => e (commonBit.mp b),
      (capacity p ok x _).mpr (one_bit _ _),large active e⟩

end Joint

namespace Auxiliary
open Joint
set_option maxHeartbeats 30000000
set_option maxRecDepth 8000
variable {t : Bool} {s : Send} {c : Kit}

def sq (t : Bool) (x : E) := prod t x x
def sample : List Path := [[0],[1],[2],[0,1],[0,2],[1,2]]
theorem sample_return : ∀ w ∈ sample, gmul (home w) (home w) = z := by
  simp only [sample,List.mem_cons,List.not_mem_nil,or_false]
  intro w h; rcases h with rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem square_screen : ∀ t x y z,
    (sample.all (fun w => sq t (away t (triple x y z) w) == 2)) →
    number t (triple x y z) = 7 := by decide +kernel

theorem square_collision (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c) :
    ∃ u v, gmul (home u) (home u) = gmul (home v) (home v) ∧
      sq t (away t s u) ≠ sq t (away t s v) := by
  obtain ⟨_,w,_,e⟩ := (system ((sensitive p).mp a)).right 1
  have two : sq t (away t s w) = 2 := by
    rw [e]; exact (by decide : ∀ b, sq b 1 = 2) t
  rcases (by decide : ∀ g, gmul g g = 0 ∨ gmul g g = z) (home w) with h|h
  · exact ⟨w,[],h,by rw [two,away]; exact (by decide : ∀ b, (2:E) ≠ sq b 0) t⟩
  · apply Classical.byContradiction; intro no
    have all : sample.all (fun v => sq t (away t s v) == 2) := by
      apply List.all_eq_true.mpr
      intro v hv
      apply beq_iff_eq.mpr
      exact Classical.byContradiction fun d =>
        no ⟨v,w,(sample_return v hv).trans h.symm,fun r => d (r.trans two)⟩
    apply bad; apply (seven_iff p).mp
    rw [observed p]
    rw [tab s] at all ⊢
    exact square_screen _ _ _ _ all

def twice (w : Path) := w ++ w
def six (w : Path) := twice w ++ (twice w ++ twice w)
def loopWord (u v : Path) := six u ++ six v

theorem powers (t : Bool) (s : Send) (w : Path) :
    home (six w) = gmul (home w) (home w) ∧ away t s (six w) = sq t (away t s w) := by
  have hG : ∀ g, gmul (gmul g g) (gmul (gmul g g) (gmul g g)) = gmul g g := by decide
  have hE : ∀ t x, prod t (prod t x x) (prod t (prod t x x) (prod t x x)) = sq t x := by decide
  simp only [six,twice,(Joint.append t s _ _).1,(Joint.append t s _ _).2,hG,hE,and_self]

theorem loop_exists (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c) :
    ∃ u v, home (loopWord u v) = 0 ∧ away t s (loopWord u v) = 2 := by
  obtain ⟨u,v,r,d⟩ := square_collision p a bad
  refine ⟨u,v,?_⟩
  rw [loopWord,(Joint.append t s _ _).1,(Joint.append t s _ _).2,
    (powers t s u).1,(powers t s v).1,(powers t s u).2,(powers t s v).2,r]
  exact ⟨(by decide : ∀ g, gmul (gmul g g) (gmul g g) = 0) _,
    (by decide +kernel : ∀ b x y, sq b x ≠ sq b y → prod b (sq b x) (sq b y) = 2) _ _ _ d⟩

end Auxiliary

namespace Auxiliary
open Joint Return
set_option maxHeartbeats 30000000
set_option maxRecDepth 10000

def apply6 {Y : Type} (f : Y → Y) (x : Y) := f (f (f (f (f (f x)))))
def composed {Y : Type} (f g : Y → Y) (x : Y) := apply6 f (apply6 g x)
def stable {Y : Type} (h : Y → Y) (x : Y) := h (h (h x)) = h (h x)
abbrev R := Fin 3
def table3 (a b c : R) (x : R) := if x = 0 then a else if x = 1 then b else c
theorem identity3 (f g : R → R) (x : R) : stable (composed f g) x := by
  have tab (h : R → R) : h = table3 (h 0) (h 1) (h 2) := by
    funext i
    rcases (by decide : ∀ i : R, i = 0 ∨ i = 1 ∨ i = 2) i with rfl|rfl|rfl <;> rfl
  rw [tab f,tab g]
  exact (by unfold stable; decide +kernel : ∀ a b c d e f x,
    stable (composed (table3 a b c) (table3 d e f)) x) _ _ _ _ _ _ _

abbrev Rule (Y : Type) := Key → Y → Y
def scan {Y : Type} (d : Rule Y) : Path → Y → Y
  | [], x => x
  | i::w, x => d i (scan d w x)

theorem append_scan {Y : Type} (d : Rule Y) (u v : Path) (x : Y) :
    scan d (u++v) x = scan d u (scan d v x) := by
  induction u with
  | nil => rfl
  | cons i u ih => simp only [List.cons_append,scan,ih]

theorem fold_loop {Y : Type} (d : Rule Y) (u v : Path) (x : Y) :
    scan d (loopWord u v) x = composed (scan d u) (scan d v) x := by
  simp only [loopWord,six,twice,append_scan,composed,apply6]

theorem small {Y : Type} (enc : Y → R) (inj : ∀ a b, enc a = enc b → a = b)
    (d : Rule Y) (x : Y) (u v : Path) :
    let w := loopWord u v
    scan d (w++twice w) x = scan d (twice w) x := by
  classical
  let dec (r : R) := if h : ∃ y, enc y = r then Classical.choose h else x
  have left (a : Y) : dec (enc a) = a := by
    have h : ∃ y, enc y = enc a := ⟨a,rfl⟩
    simp only [dec,dite_eq_left h]
    exact inj _ _ (Classical.choose_spec h)
  let e : Rule R := fun i r => enc (d i (dec r))
  have sim (w : Path) : scan e w (enc x) = enc (scan d w x) := by
    induction w with
    | nil => rfl
    | cons i w ih => simp only [scan,ih,e,left]
  intro w
  apply inj
  rw [← sim,← sim]
  simp only [w,twice,append_scan,fold_loop]
  exact identity3 _ _ _

def Resolved {Y : Type} (m : Machine) (x : X) (c : Kit) (read : Path → Y) :=
  ∀ u v, Joint.actual m x u = Joint.actual m x v → read u = read v → Equivalent c u v
def Sufficient (m : Machine) (x : X) (c : Kit) :=
  ∀ u v, Joint.actual m x u = Joint.actual m x v → Equivalent c u v

variable {m : Machine} {t : Bool} {s : Send} {c : Kit}
theorem collision (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (x : X) :
    ∃ u v, Joint.actual m x u = Joint.actual m x v ∧ ¬ Equivalent c u v ∧
      ∀ (Y : Type) (enc : Y → R), (∀ i j, enc i = enc j → i = j) →
        ∀ (d : Rule Y) y, scan d u y = scan d v y := by
  obtain ⟨l,r,zero,sign⟩ := loop_exists p a bad
  let w := loopWord l r
  refine ⟨w++twice w,twice w,(same m ok x _ _).mpr ?_,?_,fun _ e i d y => small e i d y l r⟩
  · rw [(Joint.append t s _ _).1,show home w = 0 from zero,(unitG _).1]
  · rw [p,twice,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,
        show away t s w = 2 from sign]
    exact (unitE t _).2.2.1

theorem sufficient_iff (p : Models c t s) (a : Sensitive c) (ok : m.Test) (x : X) :
    Sufficient m x c ↔ SameLaw c := by
  constructor
  · intro h
    apply Classical.byContradiction; intro bad
    obtain ⟨u,v,e,d,_⟩ := collision p a bad ok x
    exact d (h u v e)
  · rintro ⟨k,eq⟩ u v e
    exact (eq u v).mpr (congrArg _ ((same m ok x u v).mp e))

-- Arbitrarily many independent components, arbitrary initialization.
theorem bank {I : Type} {Y : I → Type} (enc : ∀ i, Y i → R)
    (inj : ∀ i a b, enc i a = enc i b → a = b) (d : ∀ i, Rule (Y i)) (y : ∀ i, Y i)
    (p : Models c t s) (a : Sensitive c) (ok : m.Test) (x : X) :
    Resolved m x c (fun w i => scan (d i) w (y i)) ↔ Sufficient m x c := by
  constructor
  · intro h
    apply (sufficient_iff p a ok x).mpr
    apply Classical.byContradiction; intro bad
    obtain ⟨u,v,e,n,k⟩ := collision p a bad ok x
    exact n (h u v e (funext fun i => k _ (enc i) (inj i) (d i) (y i)))
  · exact fun h u v e _ => h u v e

end Auxiliary

namespace Auxiliary
open Joint Return
set_option maxHeartbeats 50000000
set_option maxRecDepth 12000

def carry (t : Bool) (u v : V) : Bool :=
  (((u.val.testBit 0) ^^ (u.val.testBit 1)) && v.val.testBit 0) ^^
  (t && u.val.testBit 1 && v.val.testBit 1)

theorem sign_law : ∀ t x y, sign (prod t x y) =
    (sign y ^^ sign x ^^ carry t (Two.vis x) (Two.vis y)) := by decide +kernel

theorem unique : ∀ x y, Two.vis x = Two.vis y → sign x = sign y → x = y := by decide

-- Bits 0..15 give a parity of the return, 16..31 the correction
-- to the transport sign, and 32..34 the commands reading that parity.
def masks : List Nat :=
  [0, 17179908454, 0, 0, 8589956522, 25251702374, 25769825706, 26057266602,
   0, 25769843046, 0, 17467332010, 0, 26057283942, 17179891114, 0,
   4294980556, 29812090470, 21474849740, 21764518860, 12884928102, 30064836352, 30064797286, 30071481958,
   12884915148, 30064814762, 30064784332, 21775672934, 13179040716, 30075955882, 21474862694, 30078153676,
   0, 21474875750, 0, 17469551564, 12884923818, 30064823500, 30064793002, 26070640230,
   0, 30064810342, 0, 17186580070, 8884073420, 16927188582, 21474858410, 25783186380,
   0, 21764544870, 17179882444, 0, 13179049386, 30078192844, 25769829990, 30075934122,
   8589947852, 16661767782, 25769817036, 21485999530, 0, 30071495014, 17179895398, 0,
   0, 17179908454, 17179908454, 17179908454, 8589956522, 25251702374, 33851454412, 34101146572,
   8589956522, 34101146572, 25251702374, 33851454412, 8589956522, 33851454412, 34101146572, 25251702374,
   4294980556, 29812090470, 34095257002, 33847530922, 12884928102, 30064836352, 12620411852, 12622377932,
   33853446502, 20968518604, 21216253354, 4042260480, 34097240422, 20962620364, 3776839680, 21212321194,
   4294980556, 33847530922, 29812090470, 34095257002, 34097240422, 21212321194, 20962620364, 3776839680,
   12884928102, 12622377932, 30064836352, 12620411852, 33853446502, 4042260480, 20968518604, 21216253354,
   4294980556, 34095257002, 33847530922, 29812090470, 33853446502, 21216253354, 4042260480, 20968518604,
   34097240422, 3776839680, 21212321194, 20962620364, 12884928102, 12620411852, 12622377932, 30064836352]
def lookup (t : Bool) (a b c : V) :=
  masks[64*t.toNat + 16*a.val + 4*b.val + c.val]!
def parity (k : Nat) (g : G) := k.testBit g.val
def adjust (k : Nat) (g : G) := k.testBit (16+g.val)
def gate (k : Nat) (i : Key) := k.testBit (32+i.val)

theorem certificate : ∀ t a b c, let k := lookup t a b c
    (parity k 0 = false ∧ adjust k 0 = false) ∧
    ∀ (i : Key) (g : G),
      parity k (gmul (mark i) g) = (parity k g ^^ parity k (mark i)) ∧
      adjust k (gmul (mark i) g) = (adjust k g ^^ (gate k i && parity k g) ^^
        carry t (if i = 0 then a else if i = 1 then b else c) (readV a b c (spell g))) := by
  decide +kernel

end Auxiliary

namespace Auxiliary
open Joint Return
variable {m : Machine} {t : Bool} {s : Send} {c : Kit}
set_option maxHeartbeats 5000000

def code (t : Bool) (s : Send) := lookup t (Two.vis (s 0)) (Two.vis (s 1)) (Two.vis (s 2))
def toggle (t : Bool) (s : Send) (i : Key) (r : Bool) :=
  sign (s i) ^^ (gate (code t s) i && r)
def pairRule (t : Bool) (s : Send) : Rule (Bool × Bool) := fun i q =>
  (q.1 ^^ parity (code t s) (mark i), q.2 ^^ toggle t s i q.1)
def extra (t : Bool) (s : Send) (w : Path) :=
  sign (away t s w) ^^ adjust (code t s) (home w)

theorem track (t : Bool) (s : Send) (w : Path) :
    scan (pairRule t s) w (false,false) = (parity (code t s) (home w),extra t s w) := by
  have cert := certificate t (Two.vis (s 0)) (Two.vis (s 1)) (Two.vis (s 2))
  induction w with
  | nil =>
    simp only [scan,extra,home,away,code,cert.1.1,cert.1.2]
    rfl
  | cons i w ih =>
    have key : (if i = 0 then Two.vis (s 0) else if i = 1 then Two.vis (s 1)
        else Two.vis (s 2)) = Two.vis (s i) := by
      rcases (by decide : ∀ j : Key, j = 0 ∨ j = 1 ∨ j = 2) i with rfl|rfl|rfl <;> rfl
    rw [scan,ih]
    simp only [pairRule,toggle,extra,home,away,sign_law,visible_word t s w,
      code,(cert.2 i (home w)).1,(cert.2 i (home w)).2,key]
    exact Prod.ext rfl ((by decide : ∀ a b c d e : Bool,
      ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c ^^ e) ^^ (b ^^ d ^^ e))) _ _ _ _ _)

theorem extra_resolves (p : Models c t s) (ok : m.Test) (x : X) :
    Resolved m x c (extra t s) := by
  intro u v h eq
  have e := (same m ok x u v).mp h
  rw [p]
  apply unique
  · rw [visible_word,visible_word t s v,e]
  · rw [extra,extra,e] at eq
    exact (by decide : ∀ a b k : Bool, (a ^^ k) = (b ^^ k) → a = b) _ _ _ eq

theorem four_states (p : Models c t s) (ok : m.Test) (x : X) :
    Resolved m x c (fun w => scan (pairRule t s) w (false,false)) := by
  intro u v h e
  simp only [track] at e
  exact extra_resolves p ok x u v h (congrArg Prod.snd e)

-- A general field-dependent register, allowing arbitrary updates.
abbrev Update := Key → X → Bool → Bool
def feed (m : Machine) (x : X) (d : Update) (b : Bool) : Path → Bool
  | [] => b
  | i::w => d i (Joint.actual m x w) (feed m x d b w)

theorem read_home (ok : m.Test) (x : X) :
    ∃ read : X → G, ∀ w, read (Joint.actual m x w) = home w := by
  classical
  obtain ⟨r,h⟩ := (fibres (Joint.actual m x) home).mpr (fun u v => (same m ok x u v).mp)
  refine ⟨fun y => if hy : ∃ w, Joint.actual m x w = y then r ⟨y,hy⟩ else 0,fun w => ?_⟩
  simp only [dite_eq_left (show ∃ v, Joint.actual m x v = Joint.actual m x w from ⟨w,rfl⟩)]
  exact h w

theorem coupled (p : Models c t s) (ok : m.Test) (x : X) :
    ∃ probe : X → Bool, ∃ change : Key → Bool → Bool,
      Resolved m x c (feed m x (fun i y b => b ^^ change i (probe y)) false) := by
  obtain ⟨r,h⟩ := read_home ok x
  let d : Update := fun i y b => b ^^ toggle t s i (parity (code t s) (r y))
  refine ⟨fun y => parity (code t s) (r y),toggle t s,?_⟩
  have sim (w) : feed m x d false w = (scan (pairRule t s) w (false,false)).2 := by
    induction w with
    | nil => rfl
    | cons i w ih => simp only [feed,scan,ih,d,h,track,pairRule]
  have e : feed m x d false = extra t s := by
    funext w; rw [sim,track]
  change Resolved m x c (feed m x d false)
  rw [e]; exact extra_resolves p ok x

end Auxiliary

namespace Auxiliary
open Joint Return
variable {m : Machine} {t : Bool} {s : Send} {c : Kit} {x : X}

theorem opposite (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (x y : X) :
    ∃ u v, Joint.actual m x u = y ∧ Joint.actual m x v = y ∧
      away t s v = flip t (away t s u) := by
  obtain ⟨g,h⟩ := m.onto ok x y
  obtain ⟨l,r,zero,two⟩ := loop_exists p a bad
  refine ⟨spell g,loopWord l r ++ spell g,?_,?_,?_⟩
  · rw [Joint.run m ok,reach,h]
  · rw [Joint.run m ok,(Joint.append t s _ _).1,zero,(unitG _).1,reach,h]
  · rw [(Joint.append _ _ _ _).2,two]; rfl

-- Even an offline one-bit code is unique up to swapping its two
-- names separately at each return. This includes every online repair.
theorem rigidity (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (b : Path → Bool) :
    Resolved m x c b ↔
      ∃ k : X → Bool, ∀ u, b u = (sign (away t s u) ^^ k (Joint.actual m x u)) := by
  constructor
  · intro res
    have localCode (y : X) : ∃ k : Bool, ∀ w, Joint.actual m x w = y →
        b w = (sign (away t s w) ^^ k) := by
      obtain ⟨u,v,e,f,h⟩ := opposite p a bad ok x y
      have ne : b u ≠ b v := fun eq =>
        (unitE t _).2.2.1 (h.symm.trans ((p _ _).mp (res _ _ (f.trans e.symm) eq.symm)))
      refine ⟨b u ^^ sign (away t s u),fun w hw => ?_⟩
      by_cases sameB : b w = b u
      · rw [sameB,(p _ _).mp (res _ _ (hw.trans e.symm) sameB)]
        exact (by decide : ∀ i j : Bool, i = (j ^^ (i ^^ j))) _ _
      · have q := (by decide : ∀ i j k : Bool, i ≠ j → k ≠ i → k = j) _ _ _ ne sameB
        rw [q,(p _ _).mp (res _ _ (hw.trans f.symm) q),h]
        exact (by decide +kernel : ∀ t z (i j : Bool), i ≠ j →
          j = (sign (flip t z) ^^ (i ^^ sign z))) _ _ _ _ ne
    exact ⟨fun y => Classical.choose (localCode y),fun w =>
      Classical.choose_spec (localCode _) w rfl⟩
  · rintro ⟨k,h⟩ u v e sameB
    rw [h,h,e] at sameB
    apply (p _ _).mpr
    apply unique
    · rw [visible_word,visible_word t s v,(same m ok x u v).mp e]
    · exact (by decide : ∀ i j k : Bool, (i ^^ k) = (j ^^ k) → i = j) _ _ _ sameB

def encBool (b : Bool) : R := if b then 1 else 0
theorem enc_inj : ∀ i j, encBool i = encBool j → i = j := by decide

theorem must_read (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (d : Update) (b : Bool) (res : Resolved m x c (feed m x d b)) :
    (∀ y r, ∃ w, Joint.actual m x w = y ∧ feed m x d b w = r) ∧
    (∀ i y r, d i y r = (r ^^ d i y false)) ∧
    ∃ i y z, d i y false ≠ d i z false := by
  have pair (y : X) : ∃ u v, Joint.actual m x u = y ∧ Joint.actual m x v = y ∧
      feed m x d b u ≠ feed m x d b v ∧
      ∀ i, d i y (feed m x d b u) ≠ d i y (feed m x d b v) := by
    obtain ⟨u,v,e,f,h⟩ := opposite p a bad ok x y
    have ne : away t s u ≠ away t s v := fun eq => (unitE t _).2.2.1 (h.symm.trans eq.symm)
    refine ⟨u,v,e,f,fun r => ne ((p _ _).mp (res _ _ (e.trans f.symm) r)),fun i r => ?_⟩
    have q := (p _ _).mp (res (i::u) (i::v) (by rw [Joint.actual,Joint.actual,e,f])
      (by rw [feed,feed,e,f]; exact r))
    exact ne ((by decide +kernel : ∀ t h j k, prod t h j = prod t h k → j = k) t (s i) _ _ q)
  have form (i y r) : d i y r = (r ^^ d i y false) := by
    obtain ⟨u,v,_,_,ne,h⟩ := pair y
    have aux (f : Bool → Bool) (j k : Bool) (diff : j ≠ k) (e : f j ≠ f k) :
        f r = (r ^^ f false) := by
      have z : f false ≠ f true := by
        cases j <;> cases k <;> exact (by first | contradiction | exact e | exact Ne.symm e)
      cases r
      · simp
      · exact (by decide : ∀ j k : Bool, j ≠ k → k = (true ^^ j)) _ _ z
    exact aux _ _ _ ne (h i)
  refine ⟨?_,form,?_⟩
  · intro y r
    obtain ⟨u,v,e,f,ne,_⟩ := pair y
    rcases (by decide : ∀ i j k : Bool, i ≠ j → i = k ∨ j = k) _ _ r ne with l|l
    · exact ⟨u,e,l⟩
    · exact ⟨v,f,l⟩
  · apply Classical.byContradiction
    intro no
    have const (i y z) : d i y false = d i z false :=
      Classical.byContradiction fun r => no ⟨i,y,z,r⟩
    obtain ⟨u,v,h,n,j⟩ := collision p a bad ok x
    let rule : Rule Bool := fun i r => r ^^ d i x false
    have sim (w) : feed m x d b w = scan rule w b := by
      induction w with
      | nil => rfl
      | cons i w ih =>
        rw [feed,form,const i _ x,ih]; rfl
    exact n (res _ _ h (by rw [sim,sim]; exact j Bool encBool enc_inj rule b))

end Auxiliary

namespace Auxiliary
open Joint Return
set_option maxHeartbeats 10000000
variable {m : Machine} {c : Kit}
def high (x : X) := x.1.val.testBit 1
def countStep : Update := fun i y b => b ^^ (decide (i ≠ 0) && high y)
def corr (b : Bool) (g : G) := sign (index g) ^^ (b && g.val.testBit 1)

theorem high_step (m : Machine) (x : X) (w : Path) :
    high (Joint.actual m x w) = (high x ^^ (home w).val.testBit 1) := by
  have bit (v : V) (i : Key) (g : G) : (xor v (if i = 0 then 1 else if i = 1 then 2 else 3)).val.testBit 1 =
      ((v.val.testBit 1 ^^ g.val.testBit 1) ^^ (gmul (mark i) g).val.testBit 1) := by
    revert v i g; decide +kernel
  induction w with
  | nil => simp [home,Joint.actual]
  | cons i w ih =>
    have e : (Joint.actual m x (i::w)).1 =
        xor (Joint.actual m x w).1 (if i = 0 then 1 else if i = 1 then 2 else 3) := by
      rw [Joint.actual]; split
      · exact m.p.1 _
      · split
        · exact m.q.1 _
        · exact m.r.1 _
    change (Joint.actual m x (i::w)).1.val.testBit 1 = _
    unfold high at ih
    rw [e,bit _ i (home w),ih,home]
    exact (by decide : ∀ a b c : Bool, ((a ^^ b) ^^ b ^^ c) = (a ^^ c)) _ _ _

theorem count_sign (m : Machine) (x : X) (w : Path) :
    feed m x countStep false w =
    (sign (away false (wired false) w) ^^ corr (high x) (home w)) := by
  have step : ∀ (b : Bool) i g y, Two.vis (index g) = Two.vis y →
      ((sign y ^^ corr b g) ^^ (decide (i ≠ 0) && (b ^^ g.val.testBit 1))) =
      (sign (prod false (wired false i) y) ^^ corr b (gmul (mark i) g)) := by decide +kernel
  induction w with
  | nil => cases h : high x <;> rfl
  | cons i w ih =>
    rw [feed,ih,countStep,high_step,away,home]
    exact step _ _ _ _ (aligned false false w)

theorem count_resolves (p : Models c false (wired false)) (ok : m.Test) (x : X) :
    Resolved m x c (feed m x countStep false) := by
  intro u v e h
  have eq := (same m ok x u v).mp e
  rw [count_sign,count_sign,eq] at h
  apply (p u v).mpr
  apply unique
  · rw [← show Two.vis (index (home u)) = _ from aligned false false u,eq]
    exact aligned false false v
  · exact (by decide : ∀ i j k : Bool, (i ^^ k) = (j ^^ k) → i = j) _ _ _ h

theorem flat_control (ok : m.Test) :
    ∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧ Legal A c ∧ Sensitive c ∧
      Models c false (wired false) ∧ ¬ SameLaw c ∧
      ∀ x, Least m x c 32 ∧ ¬ Sufficient m x c ∧
        Resolved m x c (feed m x countStep false) ∧
        Joint.actual m x [0,0,1,1] = Joint.actual m x [] ∧
        feed m x countStep false [0,0,1,1] = true ∧ ¬ Equivalent c [0,0,1,1] [] := by
  obtain ⟨A,c,h,flat,l,a,p,_,bad,_⟩ := survives ok (0,0)
  refine ⟨A,c,h,flat,l,a,p,bad,fun x => ?_⟩
  have lower := (boundary zero controls.1 tt (by unfold Central; decide)
    (by decide) 0 0 h ok x l).2.2.2.2 a bad
  refine ⟨⟨(capacity p ok x _).mpr (one_bit _ _),lower⟩,
    fun q => bad ((sufficient_iff p a ok x).mp q),count_resolves p ok x,
    (same m ok x _ _).mpr loop.1,?_,?_⟩
  · rw [count_sign,loop.1,(loop.2 false).1]
    cases high x <;> rfl
  · rw [p,(loop.2 false).1,away]; decide

end Auxiliary

namespace Auxiliary
open Joint Return
variable {m : Machine} {t : Bool} {s : Send} {c : Kit} {x : X}

abbrev Policy := List X → Key
def future (m : Machine) (policy : Policy) : Nat → List X → X → List X
  | 0, _, y => [y]
  | n+1, trace, y =>
    let i := policy (y::trace)
    y :: future m policy n (y::trace) (Joint.actual m y [i])

def observe (m : Machine) (x : X) (w : Path) (p : Policy) (n : Nat) :=
  future m p n [] (Joint.actual m x w)

theorem fields (m : Machine) (x : X) (u v : Path) :
    (∀ p n, observe m x u p n = observe m x v p n) ↔
    Joint.actual m x u = Joint.actual m x v := by
  constructor
  · intro h
    exact (List.cons.inj (h (fun _ => 0) 0)).1
  · intro h p n
    unfold observe
    rw [h]

-- One instance of one ordering can be separated from all representatives
-- of the other class. Tests may depend on the rival representative.
def Effect (m : Machine) (x : X) (c : Kit) :=
  ∃ u v, ∀ w, Equivalent c w (v++u) →
    ∃ p n, observe m x (u++v) p n ≠ observe m x w p n

-- In the failed branch every swap can be matched at the very same
-- field point, against every field-only continuation simultaneously.
theorem invisible (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (x : X) (u v : Path) :
    ∃ w, Equivalent c w (v++u) ∧
      ∀ policy n, observe m x (u++v) policy n = observe m x w policy n := by
  have casesE : ∀ t y z, prod t y z = prod t z y ∨ flip t (prod t y z) = prod t z y :=
    by decide +kernel
  rcases casesE t (away t s u) (away t s v) with e|e
  · refine ⟨u++v,?_,fun _ _ => rfl⟩
    rw [p,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,e]
  · obtain ⟨l,r,h,g⟩ := loop_exists p a bad
    refine ⟨loopWord l r ++ (u++v),?_,(fields m x _ _).mpr ((same m ok x _ _).mpr ?_)⟩
    · rw [p,(Joint.append _ _ _ _).2,g,(Joint.append _ _ u v).2,(Joint.append _ _ v u).2]
      exact e
    · rw [(Joint.append t s (loopWord l r) _).1,h,(unitG _).1]

theorem effect_iff (p : Models c t s) (a : Sensitive c) (ok : m.Test) (x : X) :
    Effect m x c ↔ Sufficient m x c := by
  constructor
  · rintro ⟨u,v,h⟩
    apply (sufficient_iff p a ok x).mpr
    apply Classical.byContradiction; intro bad
    obtain ⟨w,e,q⟩ := invisible p a bad ok x u v
    obtain ⟨k,n,d⟩ := h w e
    exact d (q k n)
  · intro h
    obtain ⟨u,v,r⟩ := a
    refine ⟨u,v,fun w e => ⟨fun _ => 0,0,fun eq => r ?_⟩⟩
    have sameX : Joint.actual m x (u++v) = Joint.actual m x w := (List.cons.inj eq).1
    exact (p _ _).mpr (((p _ _).mp (h _ _ sameX)).trans ((p _ _).mp e))

end Auxiliary

namespace Auxiliary
open Joint Return
variable {m : Machine} {c : Kit} {A : Dec}

theorem independent {t : Bool} {s : Send} (p : Models c t s) (a : Sensitive c)
    (ok : m.Test) (x : X) (d : Rule Bool) (b : Bool) :
    Resolved m x c (fun w => scan d w b) ↔ Sufficient m x c := by
  constructor
  · intro h
    apply (sufficient_iff p a ok x).mpr
    apply Classical.byContradiction; intro bad
    obtain ⟨u,v,e,n,q⟩ := collision p a bad ok x
    exact n (h _ _ e (q Bool encBool enc_inj d b))
  · exact fun h u v eq _ => h u v eq

theorem selection (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x : X)
    (legal : Legal A c) (a : Sensitive c) :
    (∀ rule : Rule Bool, ∀ b, Resolved m x c (fun w => scan rule w b) ↔ Sufficient m x c) ∧
    (Effect m x c ↔ Sufficient m x c) ∧
    (Sufficient m x c ↔ SameLaw c) ∧
    (Sufficient m x c → Least m x c 16 ∧ Table A H ∧ Matches f twist ∧ Changes f d i) ∧
    (¬ Sufficient m x c → Least m x c 32 ∧
      ∀ rule b, Resolved m x c (feed m x rule b) →
        ∃ i y z, rule i y false ≠ rule i z false) ∧
    (∃ probe : X → Bool, ∃ change : Key → Bool → Bool,
      Resolved m x c (feed m x (fun j y b => b ^^ change j (probe y)) false)) ∧
    ∃ rule : Rule (Bool × Bool), Resolved m x c (fun w => scan rule w (false,false)) := by
  obtain ⟨t,table⟩ := available f hf d hd odd i l ha
  obtain ⟨s,p⟩ := (realizations table).1 c legal
  have eq := sufficient_iff p a ok x
  have size := sharp f hf d hd odd i l ha ok x legal a
  refine ⟨independent p a ok x,effect_iff p a ok x,eq,?_,?_,coupled p ok x,
    pairRule t s,four_states p ok x⟩
  · intro h
    have law := eq.mp h
    refine ⟨?_,(boundary f hf d hd odd i l ha ok x legal).2.2.2.1 law⟩
    exact size.elim (fun q => q.2.2.2) (fun q => False.elim (q.2.1 law))
  · intro h
    have bad : ¬ SameLaw c := fun law => h (eq.mpr law)
    exact ⟨size.elim (fun q => False.elim (bad q.2.1)) (fun q => q.2.2.2),
      fun rule b r => (must_read p a bad ok rule b r).2.2⟩

-- The existential quantifier over kits is essential for the converse.
theorem possible_effect (f : Bulk) (hf : Blind f) (d : G) (hd : Central d) (odd : aa d = 1)
    (i : Fin 4) (l : I) (ha : Decorates f d i l A) (ok : m.Test) (x : X) :
    (∃ kit, Legal A kit ∧ Effect m x kit) ↔ Matches f twist := by
  have eq := (possible f hf d hd odd i l ha ok x).1
  obtain ⟨t,table⟩ := available f hf d hd odd i l ha
  rw [← eq]
  constructor
  · rintro ⟨kit,h,e⟩
    obtain ⟨s,p⟩ := (realizations table).1 kit h
    have a : Sensitive kit := by
      obtain ⟨u,v,q⟩ := e
      refine ⟨u,v,fun r => ?_⟩
      obtain ⟨_,_,n⟩ := q (u++v) r
      exact n rfl
    exact ⟨kit,h,(seven_iff p).mpr ((sufficient_iff p a ok x).mp
      ((effect_iff p a ok x).mp e))⟩
  · rintro ⟨kit,h,e⟩
    obtain ⟨s,p⟩ := (realizations table).1 kit h
    have law := (seven_iff p).mp e
    have a := detected p law
    exact ⟨kit,h,(effect_iff p a ok x).mpr ((sufficient_iff p a ok x).mpr law)⟩

end Auxiliary

theorem shared_boundary_witness :
    ∃ A c, Decorates zero tt 0 0 A ∧ Table A D ∧ Joint.Legal A c ∧ Joint.Sensitive c ∧
      Joint.Models c false (Joint.wired false) ∧ Joint.Capacity Return.example16 (0,0) c 32 ∧
      ¬ Joint.SameLaw c ∧ ¬ Joint.CommonBit Return.example16 (0,0) c ∧
      (∀ n, Joint.Capacity Return.example16 (0,0) c n → 32 ≤ n) :=
  Joint.survives Return.realized (0,0)
end ObeliskV6.Bridges.ExchangeSelectors

namespace ObeliskV6.Bridges.ExchangeSelectors
open Obelisk.Readings.ClosureMemory
open ObeliskV6.Bridges.QuaternionFourClass
open ObeliskV6.Bridges.GluingRecovery
open ObeliskV6.Bridges.CosetTransport

theorem shared_twist_witness :
    ∃ A c, Decorates twist tt 0 0 A ∧ Table A H ∧ Joint.Legal A c ∧ Joint.Sensitive c ∧
      Joint.Models c true (Joint.wired false) ∧ Joint.Capacity Return.example16 (0,0) c 16 ∧
      Joint.SameLaw c ∧ Joint.CommonBit Return.example16 (0,0) c ∧
      ¬ Joint.Capacity Return.example16 (0,0) c 15 := by
  obtain ⟨⟨A,h⟩,p⟩ := end_iff twist controls.2.1 tt (by unfold Central; decide) (by decide) 0 0
  have ht := (cases_bulk twist controls.2.1).resolve_left
    (fun e => controls.2.2 ((to_zero twist).mp e))
  have tab := (p A h).2.1.mpr ht
  obtain ⟨c,l,e⟩ := (Joint.realizations (t := true) tab).2 (Joint.wired false)
  have s := (Joint.sensitive e).mpr (Joint.wired_active _ _)
  have z := Joint.exact e Return.realized (0,0) s
  have cap := (Joint.capacity e Return.realized (0,0) 16).mpr (Joint.compact false)
  have law := z.2.1.mp cap
  exact ⟨A,c,h,tab,l,s,e,cap,law,z.1.mpr law,fun q => by have := (z.2.2.1 _ q).1; omega⟩
end ObeliskV6.Bridges.ExchangeSelectors
