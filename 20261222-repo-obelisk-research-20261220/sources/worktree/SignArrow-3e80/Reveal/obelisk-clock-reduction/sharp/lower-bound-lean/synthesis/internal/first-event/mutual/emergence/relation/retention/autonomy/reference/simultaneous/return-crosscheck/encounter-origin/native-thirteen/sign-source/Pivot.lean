import Rival
import Costs
namespace Pivot
open FirstVisit BoundaryFoundation Relational Receiver
open CommonOnly (aa bb abab)
open EncounterOrigin (Reads)
open Obelisk.Readings.MixedWrites.Persistent (V)
set_option autoImplicit false
set_option maxHeartbeats 1800000
set_option maxRecDepth 18000

-- Only a simultaneous change of both binary inputs.
def Exchange (m : M) := ∀ u v, openAt m u → openAt m v → phase u ≠ phase v →
    ∀ c, m (u++[c])=m (v++[!c])
def Frame (m : M) (p : Policy) := m []=false ∧ Doubles m ∧
    Fair p ∧ Feedback m p ∧ Starts m p
theorem physicalPhase (s : Native.Seed) (w : W) :
    (Pulse.mask (Native.device s w).1.v.1 s.x.1 != 0)=phase w := by
  have z : ∀ x y : V, x≠0 → y≠0 → x≠y →
      ∀ q : ObeliskV6.Bridges.QuaternionClass.Q, ∀ b : Bool,
        (Pulse.mask (Native.picture x y (q,b)).v.1 x != 0)=
          (q.val%4==1 || q.val%4==2) := by decide +kernel
  rw [Native.interaction,← point]
  exact z s.x.1 s.y.1 s.lit.1 s.lit.2.1 s.lit.2.2 (C w) (expected w)
theorem rename (m : M) (p : Policy) (h : Frame m p) : Exchange m ↔ Blind m := by
  have flip : ∀ a b x y : Bool, x≠y → (a==x)=(b==y) → b=(!a) := by decide
  constructor
  · intro e u v hu hv a b ab
    change (a==phase u)=(b==phase v) at ab
    by_cases k : phase u=phase v
    · have tie : a=b :=
        (by decide : ∀ a b x y : Bool, x=y → (a==x)=(b==y) → a=b) _ _ _ _ k ab
      subst b
      have d : ∃ w, openAt m w ∧ phase u ≠ phase w := by
        cases j : phase u
        · let c := emits p m []
          refine ⟨[c],⟨h.2.2.2.2,?_⟩,?_⟩
          · exact (by unfold NewAt; decide +kernel : ∀ b, NewAt [b]) c
          · exact (by decide +kernel : ∀ b, false ≠ phase [b]) c
        · exact ⟨[],⟨h.1,sites.1⟩,by decide +kernel⟩
      obtain ⟨w,hw,r⟩ := d
      rw [e u w hu hw r a,e v w hv hw (k ▸ r) a]
    · rw [flip _ _ _ _ k ab]
      exact e u v hu hv k a
  · intro e u v hu hv d c
    exact e u v hu hv _ _ ((by decide : ∀ c x y : Bool, x≠y →
      (c==x)=((!c)==y)) c _ _ d)

theorem source {m : M} {p : Policy} (h : Frame m p) (e : Exchange m) :
    SeenSign m ∧ Break m ∧ p=equality ∧ go m p 6=[true,false,true,false,true,true] ∧
    sent m p 2≠sent m p 3 ∧ sent m p 3≠sent m p 4 ∧ sent m p 4=sent m p 5 :=
  unavoidable ⟨⟨h.1,(rename m p h).mp e,h.2.1⟩,h.2.2⟩
theorem criterion (m : M) (p : Policy) :
    (Frame m p ∧ Exchange m ∧ Reusable m) ↔ (m=expected ∧ p=equality) := by
  rw [← FirstVisit.iff]
  constructor
  · rintro ⟨h,e,r⟩
    exact ⟨⟨⟨h.1,(rename m p h).mp e,h.2.1⟩,h.2.2⟩,r⟩
  · rintro ⟨h,r⟩
    have k : Frame m p := ⟨h.1.1,h.1.2.2,h.2⟩
    exact ⟨k,(rename m p k).mpr h.1.2.1,r⟩

theorem exception (w : W) (c : Bool) (h : expected w=false) :
    expected (w++[c])≠apart w c ↔ C w=4 ∧ c=true := by
  rw [PriceOfReturn.responseAt,h]
  have k : ∀ q : ObeliskV6.Bridges.QuaternionClass.Q, ∀ a : Bool,
      let t := (a==(q.val%4==1 || q.val%4==2))
      ((false || decide (q=4) || t)≠t ↔ q=4 ∧ a=true) := by decide +kernel
  exact k (C w) c

theorem connected :
    Frame Charge.mark equality ∧ Reusable Charge.mark ∧ ¬ Exchange Charge.mark ∧
    ¬SeenSign Charge.mark ∧ (∀ n, ¬Turn4 Charge.mark n) ∧
    (∀ q m, move first (q,m) true=move Charge.early (q,m) true) := by
  obtain ⟨b,d,r,f,g,s,c,t,_,eq⟩ := Charge.linked
  have k : Frame Charge.mark equality := ⟨b,d,f,g,s⟩
  exact ⟨k,r,fun j => c ((rename _ _ k).mp j),t,Charge.never,eq⟩
theorem innocent (s : Native.Seed) :
    (∀ z, Charge.pulse s false (some true) z=Charge.pulse s true (some true) z) ∧
    (∀ w, Charge.walk s false w=Native.device s w) ∧
    (∀ t, Charge.walk s true (abab++t)=Charge.walk s true (baba++t)) ∧
    expected BA=false ∧ Charge.mark BA=true :=
  ⟨(Charge.meeting s).2.1,(Charge.meeting s).1,(Charge.meeting s).2.2.1,
   by decide +kernel,by decide +kernel⟩

def weak : Policy := fun b _ => !b
def switched : Policy := fun b t => b ^^ t
def indifferent : Policy := fun _ t => !t
def pattern (m : M) (p : Policy) :=
  sent m p 2≠sent m p 3 ∧ sent m p 3≠sent m p 4 ∧ sent m p 4=sent m p 5

theorem controls :
    (¬ Fair weak ∧ Feedback expected weak ∧ Starts expected weak ∧ ¬pattern expected weak) ∧
    (Fair switched ∧ Feedback expected switched ∧ ¬Starts expected switched ∧ ¬pattern expected switched) ∧
    (Fair indifferent ∧ ¬ Feedback expected indifferent ∧ Starts expected indifferent ∧
      ¬pattern expected indifferent) ∧
    (Frame expected equality ∧ Exchange expected) := by
  have k := (criterion _ _).mpr (And.intro (Eq.refl expected) (Eq.refl equality))
  refine ⟨⟨fun h => h false rfl,⟨[],aa,by decide +kernel,by decide +kernel⟩,
    rfl,?_⟩,⟨?_,⟨[],aa,by decide +kernel,by decide +kernel⟩,?_,?_⟩,
    ⟨?_,?_,rfl,?_⟩,k.1,k.2.1⟩
  · unfold pattern;decide +kernel
  · unfold Fair;decide +kernel
  · unfold Starts;decide +kernel
  · unfold pattern;decide +kernel
  · unfold Fair;decide +kernel
  · rintro ⟨u,v,h,e⟩
    apply e
    simp only [emits,indifferent,h]
  · unfold pattern;decide +kernel

def literal : M := fun w => w.foldl (fun z c => (z.1+1, z.2 || (c==(z.1%2==1)))) (0,false) |>.2
theorem literalEdge (u : W) (c : Bool) : literal (u++[c])=(literal u || apart u c) := by
  let f := fun (z : Nat × Bool) (b : Bool) => (z.1+1, z.2 || (b==(z.1%2==1)))
  have a (w : W) : ((w.foldl f (0,false)).1%2==1)=phase w := by
    induction w using List.reverseRecOn with
    | nil => rfl
    | append_singleton w b ih =>
      have d : ∀ n : Nat, ((n+1)%2==1)= !(n%2==1) := by
        intro n
        by_cases t : n%2=1
        · rw [show (n+1)%2=0 by omega,t];decide
        · rw [show (n+1)%2=1 by omega,show n%2=0 by omega];decide
      rw [List.foldl_append,Charge.pairEq,← ih]
      exact d _
  simp only [literal,List.foldl_append,List.foldl_cons,List.foldl_nil]
  exact congrArg (fun v => literal u || (c==v)) (a u)
theorem noSquare :
    literal []=false ∧ Exchange literal ∧ Reusable literal ∧
    Fair equality ∧ Feedback literal equality ∧ Starts literal equality ∧
    ¬Doubles literal ∧ ¬SeenSign literal ∧ ¬pattern literal equality := by
  refine ⟨rfl,?_,?_,witness.2.1,⟨[],aa,by decide +kernel,by decide +kernel⟩,rfl,?_,?_,?_⟩
  · intro u v x y h c
    rw [literalEdge,literalEdge,x.1,y.1]
    exact (by decide : ∀ a b t : Bool, a≠b →
       (false || (t==a))=(false || ((!t)==b))) _ _ _ h
  · intro u v h c
    obtain ⟨a,b⟩ := Prod.mk.inj h
    simp only [literalEdge,apart,place,a,b]
  · intro d
    exact (by decide +kernel : literal BAA ≠ literal BABAB) (patch d).2.2
  · intro s
    exact (by decide +kernel : literal BABAB≠true) s.2.2.2
  · unfold pattern;decide +kernel
end Pivot
