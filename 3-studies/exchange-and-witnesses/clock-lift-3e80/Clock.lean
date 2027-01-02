import Obelisk.Recovery
import Mathlib.Algebra.Ring.Basic
namespace Lift
abbrev V := BitVec 8
def menu : List V := [1,2,4,8,16,32,64,128,129,11]
def parity (x : V) : Bool :=
  (List.range 8).foldl (fun b i => xor b (x.getLsbD i)) false
def B (x a : V) := parity (x &&& ((a <<< 1) ^^^ (a >>> 1)))
structure State where
  x : V
  t : Bool
  z : Bool
  deriving DecidableEq
def tick (s : State) (a : V) : State := ⟨s.x ^^^ a, !s.t, s.z⟩
def readTurn (s : State) : State := ⟨s.x,s.t,!s.z⟩
def clockTurn (s : State) : State := ⟨s.x,!s.t,!s.z⟩
def C (s : State) := xor s.t s.z
def Moves (s u : State) : Prop :=
  (∃ a ∈ menu, B s.x a != s.z ∧ tick s a = u) ∨ (s.t = true ∧ readTurn s = u)
theorem corrected (s u : State) (m : Moves s u) : C u = !C s := by
  rcases m with ⟨a,_,_,rfl⟩ | ⟨_,rfl⟩ <;> simp [C,tick,readTurn]
theorem selfBlind (s : State) : C (clockTurn s) = C s := by
  simp [C,clockTurn]
def start : State := ⟨68,false,false⟩
def finish : State := ⟨68,true,false⟩
def otherEnd : State := ⟨68,false,true⟩
-- 0 denotes the extra probe, never an old actor.
def follow : State → List V → Option State
  | s, [] => some s
  | s, a::l => if a = 0 then
       if s.t then follow (readTurn s) l else none
     else if a ∈ menu ∧ (B s.x a != s.z) = true then follow (tick s a) l else none
def first : List V := [2,8,128,11,129]
def second : List V := [2,1,8,0,11]
theorem odd : follow start first = some finish := by decide
theorem alternate : follow start second = some otherEnd := by decide
theorem forced (c : State → Bool) (h : ∀ s u, Moves s u → c u = !c s)
    (l : List V) (s u : State) (p : follow s l = some u) :
    c u = l.foldl (fun b _ => !b) (c s) := by
  induction l generalizing s with
  | nil => simp [follow] at p; subst u; rfl
  | cons a l ih =>
    rw [follow] at p
    split at p
    · split at p
      · rename_i ht
        rw [ih _ p,h s _ (.inr ⟨ht,rfl⟩)]; rfl
      · contradiction
    · split at p
      · rename_i ha
        rw [ih _ p,h s _ (.inl ⟨a,ha.1,ha.2,rfl⟩)]; rfl
      · contradiction
theorem noReadActor (c : State → Bool) (h : ∀ s u, Moves s u → c u = !c s)
    (r : ∀ s, C s = true → c (clockTurn s) = !c s) : False := by
  have a := forced c h _ _ _ odd
  have b := forced c h _ _ _ alternate
  have e := r finish rfl
  change c otherEnd = !c finish at e
  simp [first,second] at a b
  rw [a,b] at e
  cases h0 : c start <;> simp [h0] at e
theorem historyRepair {Y : Type} (f : Bool → Y) :
    (∃ d : {y // ∃ b, ((68 : V),f b) = y} → Bool, ∀ b, d ⟨(68,f b),b,rfl⟩ = b) ↔
    f false ≠ f true := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun b => ((68 : V),f b)) (fun b => b)]
  constructor
  · intro h e; exact Bool.false_ne_true (h false true (by simp [e]))
  · intro h x y; cases x <;> cases y <;> simp [h,Ne.symm h]
theorem pairForced {R : Type} [Ring R] (x z : R) (hx : x*x=1) (hz : z*z=1)
    (anti : x*z = -(z*x)) (two : (1:R) ≠ -1) : x*z ≠ z*x := by
  intro eq
  have e : z*x = -(z*x) := eq.symm.trans anti
  have a := congrArg (fun t => z * t * x) e
  simp only [mul_neg,neg_mul,← mul_assoc,hz,one_mul,hx] at a
  exact two a
#print axioms corrected
#print axioms selfBlind
#print axioms odd
#print axioms alternate
#print axioms forced
#print axioms noReadActor
#print axioms historyRepair
#print axioms pairForced
end Lift
namespace Lift
-- Closed-set induction. P contains both old sheets on nonzero profiles.
theorem saturation (P : State → Prop)
    (base : ∀ x : V, x ≠ 0 → ∀ b, P ⟨x,b,false⟩)
    (step : ∀ s u, P s → Moves s u → P u)
    (spare : ∀ x : V, x ≠ 0 → ∃ a ∈ menu, B (x ^^^ a) a = false ∧ x ^^^ a ≠ 0)
    (s : State) (ne : s ≠ ⟨0,false,false⟩) : P s := by
  have upper (x : V) (hx : x ≠ 0) : P ⟨x,true,true⟩ :=
    step _ _ (base x hx true) (.inr ⟨rfl,rfl⟩)
  have lower (x : V) (hx : x ≠ 0) : P ⟨x,false,true⟩ := by
    obtain ⟨a,ha,hb,hn⟩ := spare x hx
    exact step _ _ (upper _ hn) (.inl ⟨a,ha,by simp [hb],by simp [tick,BitVec.xor_assoc]⟩)
  have z0 : P ⟨0,false,true⟩ :=
    step _ _ (upper 1 (by decide)) (.inl ⟨1,by decide,by decide,rfl⟩)
  have z1 : P ⟨0,true,true⟩ :=
    step _ _ (lower 1 (by decide)) (.inl ⟨1,by decide,by decide,rfl⟩)
  have z2 : P ⟨0,true,false⟩ := step _ _ z1 (.inr ⟨rfl,rfl⟩)
  rcases s with ⟨x,t,z⟩
  by_cases h : x = 0
  · subst x; cases t <;> cases z <;> first | exact z0 | exact z1 | exact z2 | exact (ne rfl).elim
  · cases z
    · exact base x h t
    · cases t
      · exact lower x h
      · exact upper x h
end Lift
namespace Lift
def Ready (P : State → Prop) (n : Nat) : Prop :=
  let x := BitVec.ofNat 8 n
  (∀ b, P ⟨x,b,false⟩) ∧ ∃ a ∈ menu, B (x ^^^ a) a = false ∧ x ^^^ a ≠ 0
def Span (P : State → Prop) (i j : Nat) := ∀ n, i ≤ n → n < j → Ready P n
theorem join {P i j k} (a : Span P i j) (b : Span P j k) : Span P i k := by
  intro n h g
  by_cases t : n < j
  · exact a n h t
  · exact b n (by omega) g
theorem single {P i} (h : Ready P i) : Span P i (i+1) := by
  intro n k l
  have : n = i := by omega
  exact this.symm ▸ h
theorem both (P : State → Prop) (step : ∀ s u, P s → Moves s u → P u)
    (h : P start) : P finish := by
  have aux (l : List V) (s u : State) (p : follow s l = some u) (q : P s) : P u := by
    induction l generalizing s with
    | nil => simp [follow] at p; subst u; exact q
    | cons a l ih =>
      rw [follow] at p
      split at p
      · split at p
        · rename_i ht
          exact ih _ p (step _ _ q (.inr ⟨ht,rfl⟩))
        · contradiction
      · split at p
        · rename_i ha
          exact ih _ p (step _ _ q (.inl ⟨a,ha.1,ha.2,rfl⟩))
        · contradiction
  exact aux _ _ _ odd h
theorem transport (P : State → Prop) (step : ∀ s u, P s → Moves s u → P u)
    (x y a : V) (ha : a ∈ menu) (hb : B x a = true) (he : x ^^^ a = y)
    (p : ∀ b, P ⟨x,b,false⟩) : ∀ b, P ⟨y,b,false⟩ := by
  intro b
  exact step _ _ (p (!b)) (.inl ⟨a,ha,by simp [hb], by simp [tick,he]⟩)
theorem seed (P : State → Prop) (step : ∀ s u, P s → Moves s u → P u)
    (h : P start) : ∀ b, P ⟨68,b,false⟩ := by
  intro b; cases b
  · exact h
  · exact both P step h
end Lift
namespace Lift
theorem oldBlind (x a : V) :
    (B x a != (⟨x,false,false⟩ : State).z) =
    (B x a != (⟨x,true,false⟩ : State).z) := rfl
-- A pure record of the base profile cannot alternate even on the first path.
theorem noProfile (c : V → Bool)
    (h : ∀ (s : State) a, a ∈ menu → B s.x a = true → c (tick s a).x = !c s.x) : False := by
  have a := h start 2 (by decide) (by decide)
  have b := h ⟨70,true,false⟩ 8 (by decide) (by decide)
  have d := h ⟨78,false,false⟩ 128 (by decide) (by decide)
  have e := h ⟨206,true,false⟩ 11 (by decide) (by decide)
  have f := h ⟨197,false,false⟩ 129 (by decide) (by decide)
  change c 70 = !c 68 at a
  change c 78 = !c 70 at b
  change c 206 = !c 78 at d
  change c 197 = !c 206 at e
  change c 68 = !c 197 at f
  rw [e,d,b,a] at f
  cases g : c 68 <;> simp at f
#print axioms noProfile
end Lift

namespace Lift
section
variable (P : State → Prop) (step : ∀ s u, P s → Moves s u → P u) (h : P start)
include step h
private theorem m68 : ∀ b, P ⟨68,b,false⟩ := seed P step h
private theorem m70 : ∀ b, P ⟨70,b,false⟩ := transport P step 68 70 2 (by decide) (by decide) rfl (m68 P step h)
private theorem m76 : ∀ b, P ⟨76,b,false⟩ := transport P step 68 76 8 (by decide) (by decide) rfl (m68 P step h)
private theorem m100 : ∀ b, P ⟨100,b,false⟩ := transport P step 68 100 32 (by decide) (by decide) rfl (m68 P step h)
private theorem m196 : ∀ b, P ⟨196,b,false⟩ := transport P step 68 196 128 (by decide) (by decide) rfl (m68 P step h)
private theorem m197 : ∀ b, P ⟨197,b,false⟩ := transport P step 68 197 129 (by decide) (by decide) rfl (m68 P step h)
private theorem m71 : ∀ b, P ⟨71,b,false⟩ := transport P step 70 71 1 (by decide) (by decide) rfl (m70 P step h)
private theorem m66 : ∀ b, P ⟨66,b,false⟩ := transport P step 70 66 4 (by decide) (by decide) rfl (m70 P step h)
private theorem m78 : ∀ b, P ⟨78,b,false⟩ := transport P step 70 78 8 (by decide) (by decide) rfl (m70 P step h)
private theorem m102 : ∀ b, P ⟨102,b,false⟩ := transport P step 70 102 32 (by decide) (by decide) rfl (m70 P step h)
private theorem m198 : ∀ b, P ⟨198,b,false⟩ := transport P step 70 198 128 (by decide) (by decide) rfl (m70 P step h)
private theorem m77 : ∀ b, P ⟨77,b,false⟩ := transport P step 70 77 11 (by decide) (by decide) rfl (m70 P step h)
private theorem m72 : ∀ b, P ⟨72,b,false⟩ := transport P step 76 72 4 (by decide) (by decide) rfl (m76 P step h)
private theorem m92 : ∀ b, P ⟨92,b,false⟩ := transport P step 76 92 16 (by decide) (by decide) rfl (m76 P step h)
private theorem m108 : ∀ b, P ⟨108,b,false⟩ := transport P step 76 108 32 (by decide) (by decide) rfl (m76 P step h)
private theorem m204 : ∀ b, P ⟨204,b,false⟩ := transport P step 76 204 128 (by decide) (by decide) rfl (m76 P step h)
private theorem m205 : ∀ b, P ⟨205,b,false⟩ := transport P step 76 205 129 (by decide) (by decide) rfl (m76 P step h)
private theorem m116 : ∀ b, P ⟨116,b,false⟩ := transport P step 100 116 16 (by decide) (by decide) rfl (m100 P step h)
private theorem m36 : ∀ b, P ⟨36,b,false⟩ := transport P step 100 36 64 (by decide) (by decide) rfl (m100 P step h)
private theorem m228 : ∀ b, P ⟨228,b,false⟩ := transport P step 100 228 128 (by decide) (by decide) rfl (m100 P step h)
private theorem m229 : ∀ b, P ⟨229,b,false⟩ := transport P step 100 229 129 (by decide) (by decide) rfl (m100 P step h)
private theorem m132 : ∀ b, P ⟨132,b,false⟩ := transport P step 196 132 64 (by decide) (by decide) rfl (m196 P step h)
private theorem m69 : ∀ b, P ⟨69,b,false⟩ := transport P step 196 69 129 (by decide) (by decide) rfl (m196 P step h)
private theorem m133 : ∀ b, P ⟨133,b,false⟩ := transport P step 197 133 64 (by decide) (by decide) rfl (m197 P step h)
private theorem m206 : ∀ b, P ⟨206,b,false⟩ := transport P step 197 206 11 (by decide) (by decide) rfl (m197 P step h)
private theorem m67 : ∀ b, P ⟨67,b,false⟩ := transport P step 71 67 4 (by decide) (by decide) rfl (m71 P step h)
private theorem m79 : ∀ b, P ⟨79,b,false⟩ := transport P step 71 79 8 (by decide) (by decide) rfl (m71 P step h)
private theorem m103 : ∀ b, P ⟨103,b,false⟩ := transport P step 71 103 32 (by decide) (by decide) rfl (m71 P step h)
private theorem m199 : ∀ b, P ⟨199,b,false⟩ := transport P step 71 199 128 (by decide) (by decide) rfl (m71 P step h)
private theorem m98 : ∀ b, P ⟨98,b,false⟩ := transport P step 66 98 32 (by decide) (by decide) rfl (m66 P step h)
private theorem m194 : ∀ b, P ⟨194,b,false⟩ := transport P step 66 194 128 (by decide) (by decide) rfl (m66 P step h)
private theorem m73 : ∀ b, P ⟨73,b,false⟩ := transport P step 66 73 11 (by decide) (by decide) rfl (m66 P step h)
private theorem m94 : ∀ b, P ⟨94,b,false⟩ := transport P step 78 94 16 (by decide) (by decide) rfl (m78 P step h)
private theorem m110 : ∀ b, P ⟨110,b,false⟩ := transport P step 78 110 32 (by decide) (by decide) rfl (m78 P step h)
private theorem m118 : ∀ b, P ⟨118,b,false⟩ := transport P step 102 118 16 (by decide) (by decide) rfl (m102 P step h)
private theorem m38 : ∀ b, P ⟨38,b,false⟩ := transport P step 102 38 64 (by decide) (by decide) rfl (m102 P step h)
private theorem m230 : ∀ b, P ⟨230,b,false⟩ := transport P step 102 230 128 (by decide) (by decide) rfl (m102 P step h)
private theorem m109 : ∀ b, P ⟨109,b,false⟩ := transport P step 102 109 11 (by decide) (by decide) rfl (m102 P step h)
private theorem m134 : ∀ b, P ⟨134,b,false⟩ := transport P step 198 134 64 (by decide) (by decide) rfl (m198 P step h)
private theorem m93 : ∀ b, P ⟨93,b,false⟩ := transport P step 77 93 16 (by decide) (by decide) rfl (m77 P step h)
private theorem m88 : ∀ b, P ⟨88,b,false⟩ := transport P step 72 88 16 (by decide) (by decide) rfl (m72 P step h)
private theorem m104 : ∀ b, P ⟨104,b,false⟩ := transport P step 72 104 32 (by decide) (by decide) rfl (m72 P step h)
private theorem m200 : ∀ b, P ⟨200,b,false⟩ := transport P step 72 200 128 (by decide) (by decide) rfl (m72 P step h)
private theorem m201 : ∀ b, P ⟨201,b,false⟩ := transport P step 72 201 129 (by decide) (by decide) rfl (m72 P step h)
private theorem m220 : ∀ b, P ⟨220,b,false⟩ := transport P step 92 220 128 (by decide) (by decide) rfl (m92 P step h)
private theorem m221 : ∀ b, P ⟨221,b,false⟩ := transport P step 92 221 129 (by decide) (by decide) rfl (m92 P step h)
private theorem m87 : ∀ b, P ⟨87,b,false⟩ := transport P step 92 87 11 (by decide) (by decide) rfl (m92 P step h)
private theorem m44 : ∀ b, P ⟨44,b,false⟩ := transport P step 108 44 64 (by decide) (by decide) rfl (m108 P step h)
private theorem m236 : ∀ b, P ⟨236,b,false⟩ := transport P step 108 236 128 (by decide) (by decide) rfl (m108 P step h)
private theorem m237 : ∀ b, P ⟨237,b,false⟩ := transport P step 108 237 129 (by decide) (by decide) rfl (m108 P step h)
private theorem m140 : ∀ b, P ⟨140,b,false⟩ := transport P step 204 140 64 (by decide) (by decide) rfl (m204 P step h)
private theorem m141 : ∀ b, P ⟨141,b,false⟩ := transport P step 205 141 64 (by decide) (by decide) rfl (m205 P step h)
private theorem m52 : ∀ b, P ⟨52,b,false⟩ := transport P step 116 52 64 (by decide) (by decide) rfl (m116 P step h)
private theorem m244 : ∀ b, P ⟨244,b,false⟩ := transport P step 116 244 128 (by decide) (by decide) rfl (m116 P step h)
private theorem m245 : ∀ b, P ⟨245,b,false⟩ := transport P step 116 245 129 (by decide) (by decide) rfl (m116 P step h)
private theorem m127 : ∀ b, P ⟨127,b,false⟩ := transport P step 116 127 11 (by decide) (by decide) rfl (m116 P step h)
private theorem m101 : ∀ b, P ⟨101,b,false⟩ := transport P step 228 101 129 (by decide) (by decide) rfl (m228 P step h)
private theorem m238 : ∀ b, P ⟨238,b,false⟩ := transport P step 229 238 11 (by decide) (by decide) rfl (m229 P step h)
private theorem m142 : ∀ b, P ⟨142,b,false⟩ := transport P step 133 142 11 (by decide) (by decide) rfl (m133 P step h)
private theorem m207 : ∀ b, P ⟨207,b,false⟩ := transport P step 206 207 1 (by decide) (by decide) rfl (m206 P step h)
private theorem m222 : ∀ b, P ⟨222,b,false⟩ := transport P step 206 222 16 (by decide) (by decide) rfl (m206 P step h)
private theorem m65 : ∀ b, P ⟨65,b,false⟩ := transport P step 67 65 2 (by decide) (by decide) rfl (m67 P step h)
private theorem m99 : ∀ b, P ⟨99,b,false⟩ := transport P step 67 99 32 (by decide) (by decide) rfl (m67 P step h)
private theorem m195 : ∀ b, P ⟨195,b,false⟩ := transport P step 67 195 128 (by decide) (by decide) rfl (m67 P step h)
private theorem m95 : ∀ b, P ⟨95,b,false⟩ := transport P step 79 95 16 (by decide) (by decide) rfl (m79 P step h)
private theorem m111 : ∀ b, P ⟨111,b,false⟩ := transport P step 79 111 32 (by decide) (by decide) rfl (m79 P step h)
private theorem m119 : ∀ b, P ⟨119,b,false⟩ := transport P step 103 119 16 (by decide) (by decide) rfl (m103 P step h)
private theorem m39 : ∀ b, P ⟨39,b,false⟩ := transport P step 103 39 64 (by decide) (by decide) rfl (m103 P step h)
private theorem m231 : ∀ b, P ⟨231,b,false⟩ := transport P step 103 231 128 (by decide) (by decide) rfl (m103 P step h)
private theorem m135 : ∀ b, P ⟨135,b,false⟩ := transport P step 199 135 64 (by decide) (by decide) rfl (m199 P step h)
private theorem m114 : ∀ b, P ⟨114,b,false⟩ := transport P step 98 114 16 (by decide) (by decide) rfl (m98 P step h)
private theorem m34 : ∀ b, P ⟨34,b,false⟩ := transport P step 98 34 64 (by decide) (by decide) rfl (m98 P step h)
private theorem m226 : ∀ b, P ⟨226,b,false⟩ := transport P step 98 226 128 (by decide) (by decide) rfl (m98 P step h)
private theorem m105 : ∀ b, P ⟨105,b,false⟩ := transport P step 98 105 11 (by decide) (by decide) rfl (m98 P step h)
private theorem m130 : ∀ b, P ⟨130,b,false⟩ := transport P step 194 130 64 (by decide) (by decide) rfl (m194 P step h)
private theorem m75 : ∀ b, P ⟨75,b,false⟩ := transport P step 73 75 2 (by decide) (by decide) rfl (m73 P step h)
private theorem m89 : ∀ b, P ⟨89,b,false⟩ := transport P step 73 89 16 (by decide) (by decide) rfl (m73 P step h)
private theorem m46 : ∀ b, P ⟨46,b,false⟩ := transport P step 110 46 64 (by decide) (by decide) rfl (m110 P step h)
private theorem m54 : ∀ b, P ⟨54,b,false⟩ := transport P step 118 54 64 (by decide) (by decide) rfl (m118 P step h)
private theorem m246 : ∀ b, P ⟨246,b,false⟩ := transport P step 118 246 128 (by decide) (by decide) rfl (m118 P step h)
private theorem m167 : ∀ b, P ⟨167,b,false⟩ := transport P step 38 167 129 (by decide) (by decide) rfl (m38 P step h)
private theorem m45 : ∀ b, P ⟨45,b,false⟩ := transport P step 38 45 11 (by decide) (by decide) rfl (m38 P step h)
private theorem m7 : ∀ b, P ⟨7,b,false⟩ := transport P step 134 7 129 (by decide) (by decide) rfl (m134 P step h)
private theorem m80 : ∀ b, P ⟨80,b,false⟩ := transport P step 88 80 8 (by decide) (by decide) rfl (m88 P step h)
private theorem m216 : ∀ b, P ⟨216,b,false⟩ := transport P step 88 216 128 (by decide) (by decide) rfl (m88 P step h)
private theorem m217 : ∀ b, P ⟨217,b,false⟩ := transport P step 88 217 129 (by decide) (by decide) rfl (m88 P step h)
private theorem m83 : ∀ b, P ⟨83,b,false⟩ := transport P step 88 83 11 (by decide) (by decide) rfl (m88 P step h)
private theorem m40 : ∀ b, P ⟨40,b,false⟩ := transport P step 104 40 64 (by decide) (by decide) rfl (m104 P step h)
private theorem m232 : ∀ b, P ⟨232,b,false⟩ := transport P step 104 232 128 (by decide) (by decide) rfl (m104 P step h)
private theorem m233 : ∀ b, P ⟨233,b,false⟩ := transport P step 104 233 129 (by decide) (by decide) rfl (m104 P step h)
private theorem m136 : ∀ b, P ⟨136,b,false⟩ := transport P step 200 136 64 (by decide) (by decide) rfl (m200 P step h)
private theorem m203 : ∀ b, P ⟨203,b,false⟩ := transport P step 201 203 2 (by decide) (by decide) rfl (m201 P step h)
private theorem m137 : ∀ b, P ⟨137,b,false⟩ := transport P step 201 137 64 (by decide) (by decide) rfl (m201 P step h)
private theorem m156 : ∀ b, P ⟨156,b,false⟩ := transport P step 220 156 64 (by decide) (by decide) rfl (m220 P step h)
private theorem m215 : ∀ b, P ⟨215,b,false⟩ := transport P step 220 215 11 (by decide) (by decide) rfl (m220 P step h)
private theorem m157 : ∀ b, P ⟨157,b,false⟩ := transport P step 221 157 64 (by decide) (by decide) rfl (m221 P step h)
private theorem m86 : ∀ b, P ⟨86,b,false⟩ := transport P step 87 86 1 (by decide) (by decide) rfl (m87 P step h)
private theorem m20 : ∀ b, P ⟨20,b,false⟩ := transport P step 52 20 32 (by decide) (by decide) rfl (m52 P step h)
private theorem m63 : ∀ b, P ⟨63,b,false⟩ := transport P step 52 63 11 (by decide) (by decide) rfl (m52 P step h)
private theorem m117 : ∀ b, P ⟨117,b,false⟩ := transport P step 244 117 129 (by decide) (by decide) rfl (m244 P step h)
private theorem m255 : ∀ b, P ⟨255,b,false⟩ := transport P step 244 255 11 (by decide) (by decide) rfl (m244 P step h)
private theorem m126 : ∀ b, P ⟨126,b,false⟩ := transport P step 127 126 1 (by decide) (by decide) rfl (m127 P step h)
private theorem m37 : ∀ b, P ⟨37,b,false⟩ := transport P step 101 37 64 (by decide) (by decide) rfl (m101 P step h)
private theorem m239 : ∀ b, P ⟨239,b,false⟩ := transport P step 238 239 1 (by decide) (by decide) rfl (m238 P step h)
private theorem m143 : ∀ b, P ⟨143,b,false⟩ := transport P step 142 143 1 (by decide) (by decide) rfl (m142 P step h)
private theorem m158 : ∀ b, P ⟨158,b,false⟩ := transport P step 142 158 16 (by decide) (by decide) rfl (m142 P step h)
private theorem m15 : ∀ b, P ⟨15,b,false⟩ := transport P step 142 15 129 (by decide) (by decide) rfl (m142 P step h)
private theorem m223 : ∀ b, P ⟨223,b,false⟩ := transport P step 207 223 16 (by decide) (by decide) rfl (m207 P step h)
private theorem m97 : ∀ b, P ⟨97,b,false⟩ := transport P step 65 97 32 (by decide) (by decide) rfl (m65 P step h)
private theorem m193 : ∀ b, P ⟨193,b,false⟩ := transport P step 65 193 128 (by decide) (by decide) rfl (m65 P step h)
private theorem m192 : ∀ b, P ⟨192,b,false⟩ := transport P step 65 192 129 (by decide) (by decide) rfl (m65 P step h)
private theorem m74 : ∀ b, P ⟨74,b,false⟩ := transport P step 65 74 11 (by decide) (by decide) rfl (m65 P step h)
private theorem m115 : ∀ b, P ⟨115,b,false⟩ := transport P step 99 115 16 (by decide) (by decide) rfl (m99 P step h)
private theorem m35 : ∀ b, P ⟨35,b,false⟩ := transport P step 99 35 64 (by decide) (by decide) rfl (m99 P step h)
private theorem m227 : ∀ b, P ⟨227,b,false⟩ := transport P step 99 227 128 (by decide) (by decide) rfl (m99 P step h)
private theorem m131 : ∀ b, P ⟨131,b,false⟩ := transport P step 195 131 64 (by decide) (by decide) rfl (m195 P step h)
private theorem m84 : ∀ b, P ⟨84,b,false⟩ := transport P step 95 84 11 (by decide) (by decide) rfl (m95 P step h)
private theorem m47 : ∀ b, P ⟨47,b,false⟩ := transport P step 111 47 64 (by decide) (by decide) rfl (m111 P step h)
private theorem m55 : ∀ b, P ⟨55,b,false⟩ := transport P step 119 55 64 (by decide) (by decide) rfl (m119 P step h)
private theorem m247 : ∀ b, P ⟨247,b,false⟩ := transport P step 119 247 128 (by decide) (by decide) rfl (m119 P step h)
private theorem m124 : ∀ b, P ⟨124,b,false⟩ := transport P step 119 124 11 (by decide) (by decide) rfl (m119 P step h)
private theorem m166 : ∀ b, P ⟨166,b,false⟩ := transport P step 39 166 129 (by decide) (by decide) rfl (m39 P step h)
private theorem m6 : ∀ b, P ⟨6,b,false⟩ := transport P step 135 6 129 (by decide) (by decide) rfl (m135 P step h)
private theorem m122 : ∀ b, P ⟨122,b,false⟩ := transport P step 114 122 8 (by decide) (by decide) rfl (m114 P step h)
private theorem m50 : ∀ b, P ⟨50,b,false⟩ := transport P step 114 50 64 (by decide) (by decide) rfl (m114 P step h)
private theorem m242 : ∀ b, P ⟨242,b,false⟩ := transport P step 114 242 128 (by decide) (by decide) rfl (m114 P step h)
private theorem m163 : ∀ b, P ⟨163,b,false⟩ := transport P step 34 163 129 (by decide) (by decide) rfl (m34 P step h)
private theorem m41 : ∀ b, P ⟨41,b,false⟩ := transport P step 34 41 11 (by decide) (by decide) rfl (m34 P step h)
private theorem m107 : ∀ b, P ⟨107,b,false⟩ := transport P step 105 107 2 (by decide) (by decide) rfl (m105 P step h)
private theorem m3 : ∀ b, P ⟨3,b,false⟩ := transport P step 130 3 129 (by decide) (by decide) rfl (m130 P step h)
private theorem m91 : ∀ b, P ⟨91,b,false⟩ := transport P step 75 91 16 (by decide) (by decide) rfl (m75 P step h)
private theorem m81 : ∀ b, P ⟨81,b,false⟩ := transport P step 89 81 8 (by decide) (by decide) rfl (m89 P step h)
private theorem m175 : ∀ b, P ⟨175,b,false⟩ := transport P step 46 175 129 (by decide) (by decide) rfl (m46 P step h)
private theorem m22 : ∀ b, P ⟨22,b,false⟩ := transport P step 54 22 32 (by decide) (by decide) rfl (m54 P step h)
private theorem m183 : ∀ b, P ⟨183,b,false⟩ := transport P step 54 183 129 (by decide) (by decide) rfl (m54 P step h)
private theorem m208 : ∀ b, P ⟨208,b,false⟩ := transport P step 80 208 128 (by decide) (by decide) rfl (m80 P step h)
private theorem m209 : ∀ b, P ⟨209,b,false⟩ := transport P step 80 209 129 (by decide) (by decide) rfl (m80 P step h)
private theorem m152 : ∀ b, P ⟨152,b,false⟩ := transport P step 216 152 64 (by decide) (by decide) rfl (m216 P step h)
private theorem m211 : ∀ b, P ⟨211,b,false⟩ := transport P step 216 211 11 (by decide) (by decide) rfl (m216 P step h)
private theorem m219 : ∀ b, P ⟨219,b,false⟩ := transport P step 217 219 2 (by decide) (by decide) rfl (m217 P step h)
private theorem m153 : ∀ b, P ⟨153,b,false⟩ := transport P step 217 153 64 (by decide) (by decide) rfl (m217 P step h)
private theorem m82 : ∀ b, P ⟨82,b,false⟩ := transport P step 83 82 1 (by decide) (by decide) rfl (m83 P step h)
private theorem m235 : ∀ b, P ⟨235,b,false⟩ := transport P step 233 235 2 (by decide) (by decide) rfl (m233 P step h)
private theorem m202 : ∀ b, P ⟨202,b,false⟩ := transport P step 203 202 1 (by decide) (by decide) rfl (m203 P step h)
private theorem m139 : ∀ b, P ⟨139,b,false⟩ := transport P step 203 139 64 (by decide) (by decide) rfl (m203 P step h)
private theorem m188 : ∀ b, P ⟨188,b,false⟩ := transport P step 156 188 32 (by decide) (by decide) rfl (m156 P step h)
private theorem m151 : ∀ b, P ⟨151,b,false⟩ := transport P step 156 151 11 (by decide) (by decide) rfl (m156 P step h)
private theorem m214 : ∀ b, P ⟨214,b,false⟩ := transport P step 215 214 1 (by decide) (by decide) rfl (m215 P step h)
private theorem m189 : ∀ b, P ⟨189,b,false⟩ := transport P step 157 189 32 (by decide) (by decide) rfl (m157 P step h)
private theorem m31 : ∀ b, P ⟨31,b,false⟩ := transport P step 20 31 11 (by decide) (by decide) rfl (m20 P step h)
private theorem m62 : ∀ b, P ⟨62,b,false⟩ := transport P step 63 62 1 (by decide) (by decide) rfl (m63 P step h)
private theorem m190 : ∀ b, P ⟨190,b,false⟩ := transport P step 63 190 129 (by decide) (by decide) rfl (m63 P step h)
private theorem m53 : ∀ b, P ⟨53,b,false⟩ := transport P step 117 53 64 (by decide) (by decide) rfl (m117 P step h)
private theorem m254 : ∀ b, P ⟨254,b,false⟩ := transport P step 255 254 1 (by decide) (by decide) rfl (m255 P step h)
private theorem m159 : ∀ b, P ⟨159,b,false⟩ := transport P step 143 159 16 (by decide) (by decide) rfl (m143 P step h)
private theorem m14 : ∀ b, P ⟨14,b,false⟩ := transport P step 143 14 129 (by decide) (by decide) rfl (m143 P step h)
private theorem m212 : ∀ b, P ⟨212,b,false⟩ := transport P step 223 212 11 (by decide) (by decide) rfl (m223 P step h)
private theorem m113 : ∀ b, P ⟨113,b,false⟩ := transport P step 97 113 16 (by decide) (by decide) rfl (m97 P step h)
private theorem m33 : ∀ b, P ⟨33,b,false⟩ := transport P step 97 33 64 (by decide) (by decide) rfl (m97 P step h)
private theorem m225 : ∀ b, P ⟨225,b,false⟩ := transport P step 97 225 128 (by decide) (by decide) rfl (m97 P step h)
private theorem m224 : ∀ b, P ⟨224,b,false⟩ := transport P step 97 224 129 (by decide) (by decide) rfl (m97 P step h)
private theorem m106 : ∀ b, P ⟨106,b,false⟩ := transport P step 97 106 11 (by decide) (by decide) rfl (m97 P step h)
private theorem m129 : ∀ b, P ⟨129,b,false⟩ := transport P step 193 129 64 (by decide) (by decide) rfl (m193 P step h)
private theorem m64 : ∀ b, P ⟨64,b,false⟩ := transport P step 193 64 129 (by decide) (by decide) rfl (m193 P step h)
private theorem m128 : ∀ b, P ⟨128,b,false⟩ := transport P step 192 128 64 (by decide) (by decide) rfl (m192 P step h)
private theorem m90 : ∀ b, P ⟨90,b,false⟩ := transport P step 74 90 16 (by decide) (by decide) rfl (m74 P step h)
private theorem m123 : ∀ b, P ⟨123,b,false⟩ := transport P step 115 123 8 (by decide) (by decide) rfl (m115 P step h)
private theorem m51 : ∀ b, P ⟨51,b,false⟩ := transport P step 115 51 64 (by decide) (by decide) rfl (m115 P step h)
private theorem m243 : ∀ b, P ⟨243,b,false⟩ := transport P step 115 243 128 (by decide) (by decide) rfl (m115 P step h)
private theorem m120 : ∀ b, P ⟨120,b,false⟩ := transport P step 115 120 11 (by decide) (by decide) rfl (m115 P step h)
private theorem m162 : ∀ b, P ⟨162,b,false⟩ := transport P step 35 162 129 (by decide) (by decide) rfl (m35 P step h)
private theorem m2 : ∀ b, P ⟨2,b,false⟩ := transport P step 131 2 129 (by decide) (by decide) rfl (m131 P step h)
private theorem m213 : ∀ b, P ⟨213,b,false⟩ := transport P step 84 213 129 (by decide) (by decide) rfl (m84 P step h)
private theorem m174 : ∀ b, P ⟨174,b,false⟩ := transport P step 47 174 129 (by decide) (by decide) rfl (m47 P step h)
private theorem m23 : ∀ b, P ⟨23,b,false⟩ := transport P step 55 23 32 (by decide) (by decide) rfl (m55 P step h)
private theorem m182 : ∀ b, P ⟨182,b,false⟩ := transport P step 55 182 129 (by decide) (by decide) rfl (m55 P step h)
private theorem m60 : ∀ b, P ⟨60,b,false⟩ := transport P step 55 60 11 (by decide) (by decide) rfl (m55 P step h)
private theorem m252 : ∀ b, P ⟨252,b,false⟩ := transport P step 247 252 11 (by decide) (by decide) rfl (m247 P step h)
private theorem m253 : ∀ b, P ⟨253,b,false⟩ := transport P step 124 253 129 (by decide) (by decide) rfl (m124 P step h)
private theorem m164 : ∀ b, P ⟨164,b,false⟩ := transport P step 166 164 2 (by decide) (by decide) rfl (m166 P step h)
private theorem m173 : ∀ b, P ⟨173,b,false⟩ := transport P step 166 173 11 (by decide) (by decide) rfl (m166 P step h)
private theorem m4 : ∀ b, P ⟨4,b,false⟩ := transport P step 6 4 2 (by decide) (by decide) rfl (m6 P step h)
private theorem m13 : ∀ b, P ⟨13,b,false⟩ := transport P step 6 13 11 (by decide) (by decide) rfl (m6 P step h)
private theorem m58 : ∀ b, P ⟨58,b,false⟩ := transport P step 122 58 64 (by decide) (by decide) rfl (m122 P step h)
private theorem m250 : ∀ b, P ⟨250,b,false⟩ := transport P step 122 250 128 (by decide) (by decide) rfl (m122 P step h)
private theorem m18 : ∀ b, P ⟨18,b,false⟩ := transport P step 50 18 32 (by decide) (by decide) rfl (m50 P step h)
private theorem m179 : ∀ b, P ⟨179,b,false⟩ := transport P step 50 179 129 (by decide) (by decide) rfl (m50 P step h)
private theorem m161 : ∀ b, P ⟨161,b,false⟩ := transport P step 163 161 2 (by decide) (by decide) rfl (m163 P step h)
private theorem m43 : ∀ b, P ⟨43,b,false⟩ := transport P step 41 43 2 (by decide) (by decide) rfl (m41 P step h)
private theorem m1 : ∀ b, P ⟨1,b,false⟩ := transport P step 3 1 2 (by decide) (by decide) rfl (m3 P step h)
private theorem m144 : ∀ b, P ⟨144,b,false⟩ := transport P step 208 144 64 (by decide) (by decide) rfl (m208 P step h)
private theorem m145 : ∀ b, P ⟨145,b,false⟩ := transport P step 209 145 64 (by decide) (by decide) rfl (m209 P step h)
private theorem m184 : ∀ b, P ⟨184,b,false⟩ := transport P step 152 184 32 (by decide) (by decide) rfl (m152 P step h)
private theorem m147 : ∀ b, P ⟨147,b,false⟩ := transport P step 152 147 11 (by decide) (by decide) rfl (m152 P step h)
private theorem m210 : ∀ b, P ⟨210,b,false⟩ := transport P step 211 210 1 (by decide) (by decide) rfl (m211 P step h)
private theorem m218 : ∀ b, P ⟨218,b,false⟩ := transport P step 219 218 1 (by decide) (by decide) rfl (m219 P step h)
private theorem m155 : ∀ b, P ⟨155,b,false⟩ := transport P step 219 155 64 (by decide) (by decide) rfl (m219 P step h)
private theorem m185 : ∀ b, P ⟨185,b,false⟩ := transport P step 153 185 32 (by decide) (by decide) rfl (m153 P step h)
private theorem m234 : ∀ b, P ⟨234,b,false⟩ := transport P step 235 234 1 (by decide) (by decide) rfl (m235 P step h)
private theorem m138 : ∀ b, P ⟨138,b,false⟩ := transport P step 202 138 64 (by decide) (by decide) rfl (m202 P step h)
private theorem m10 : ∀ b, P ⟨10,b,false⟩ := transport P step 139 10 129 (by decide) (by decide) rfl (m139 P step h)
private theorem m150 : ∀ b, P ⟨150,b,false⟩ := transport P step 151 150 1 (by decide) (by decide) rfl (m151 P step h)
private theorem m30 : ∀ b, P ⟨30,b,false⟩ := transport P step 31 30 1 (by decide) (by decide) rfl (m31 P step h)
private theorem m191 : ∀ b, P ⟨191,b,false⟩ := transport P step 62 191 129 (by decide) (by decide) rfl (m62 P step h)
private theorem m21 : ∀ b, P ⟨21,b,false⟩ := transport P step 53 21 32 (by decide) (by decide) rfl (m53 P step h)
private theorem m148 : ∀ b, P ⟨148,b,false⟩ := transport P step 159 148 11 (by decide) (by decide) rfl (m159 P step h)
private theorem m12 : ∀ b, P ⟨12,b,false⟩ := transport P step 14 12 2 (by decide) (by decide) rfl (m14 P step h)
private theorem m5 : ∀ b, P ⟨5,b,false⟩ := transport P step 14 5 11 (by decide) (by decide) rfl (m14 P step h)
private theorem m85 : ∀ b, P ⟨85,b,false⟩ := transport P step 212 85 129 (by decide) (by decide) rfl (m212 P step h)
private theorem m121 : ∀ b, P ⟨121,b,false⟩ := transport P step 113 121 8 (by decide) (by decide) rfl (m113 P step h)
private theorem m49 : ∀ b, P ⟨49,b,false⟩ := transport P step 113 49 64 (by decide) (by decide) rfl (m113 P step h)
private theorem m241 : ∀ b, P ⟨241,b,false⟩ := transport P step 113 241 128 (by decide) (by decide) rfl (m113 P step h)
private theorem m240 : ∀ b, P ⟨240,b,false⟩ := transport P step 113 240 129 (by decide) (by decide) rfl (m113 P step h)
private theorem m42 : ∀ b, P ⟨42,b,false⟩ := transport P step 33 42 11 (by decide) (by decide) rfl (m33 P step h)
private theorem m96 : ∀ b, P ⟨96,b,false⟩ := transport P step 225 96 129 (by decide) (by decide) rfl (m225 P step h)
private theorem m59 : ∀ b, P ⟨59,b,false⟩ := transport P step 123 59 64 (by decide) (by decide) rfl (m123 P step h)
private theorem m251 : ∀ b, P ⟨251,b,false⟩ := transport P step 123 251 128 (by decide) (by decide) rfl (m123 P step h)
private theorem m112 : ∀ b, P ⟨112,b,false⟩ := transport P step 123 112 11 (by decide) (by decide) rfl (m123 P step h)
private theorem m19 : ∀ b, P ⟨19,b,false⟩ := transport P step 51 19 32 (by decide) (by decide) rfl (m51 P step h)
private theorem m178 : ∀ b, P ⟨178,b,false⟩ := transport P step 51 178 129 (by decide) (by decide) rfl (m51 P step h)
private theorem m56 : ∀ b, P ⟨56,b,false⟩ := transport P step 51 56 11 (by decide) (by decide) rfl (m51 P step h)
private theorem m248 : ∀ b, P ⟨248,b,false⟩ := transport P step 243 248 11 (by decide) (by decide) rfl (m243 P step h)
private theorem m249 : ∀ b, P ⟨249,b,false⟩ := transport P step 120 249 129 (by decide) (by decide) rfl (m120 P step h)
private theorem m169 : ∀ b, P ⟨169,b,false⟩ := transport P step 162 169 11 (by decide) (by decide) rfl (m162 P step h)
private theorem m9 : ∀ b, P ⟨9,b,false⟩ := transport P step 2 9 11 (by decide) (by decide) rfl (m2 P step h)
private theorem m149 : ∀ b, P ⟨149,b,false⟩ := transport P step 213 149 64 (by decide) (by decide) rfl (m213 P step h)
private theorem m172 : ∀ b, P ⟨172,b,false⟩ := transport P step 174 172 2 (by decide) (by decide) rfl (m174 P step h)
private theorem m165 : ∀ b, P ⟨165,b,false⟩ := transport P step 174 165 11 (by decide) (by decide) rfl (m174 P step h)
private theorem m28 : ∀ b, P ⟨28,b,false⟩ := transport P step 23 28 11 (by decide) (by decide) rfl (m23 P step h)
private theorem m180 : ∀ b, P ⟨180,b,false⟩ := transport P step 182 180 2 (by decide) (by decide) rfl (m182 P step h)
private theorem m125 : ∀ b, P ⟨125,b,false⟩ := transport P step 252 125 129 (by decide) (by decide) rfl (m252 P step h)
private theorem m29 : ∀ b, P ⟨29,b,false⟩ := transport P step 13 29 16 (by decide) (by decide) rfl (m13 P step h)
private theorem m26 : ∀ b, P ⟨26,b,false⟩ := transport P step 58 26 32 (by decide) (by decide) rfl (m58 P step h)
private theorem m187 : ∀ b, P ⟨187,b,false⟩ := transport P step 58 187 129 (by decide) (by decide) rfl (m58 P step h)
private theorem m177 : ∀ b, P ⟨177,b,false⟩ := transport P step 179 177 2 (by decide) (by decide) rfl (m179 P step h)
private theorem m170 : ∀ b, P ⟨170,b,false⟩ := transport P step 161 170 11 (by decide) (by decide) rfl (m161 P step h)
private theorem m176 : ∀ b, P ⟨176,b,false⟩ := transport P step 144 176 32 (by decide) (by decide) rfl (m144 P step h)
private theorem m146 : ∀ b, P ⟨146,b,false⟩ := transport P step 147 146 1 (by decide) (by decide) rfl (m147 P step h)
private theorem m154 : ∀ b, P ⟨154,b,false⟩ := transport P step 218 154 64 (by decide) (by decide) rfl (m218 P step h)
private theorem m11 : ∀ b, P ⟨11,b,false⟩ := transport P step 138 11 129 (by decide) (by decide) rfl (m138 P step h)
private theorem m8 : ∀ b, P ⟨8,b,false⟩ := transport P step 12 8 4 (by decide) (by decide) rfl (m12 P step h)
private theorem m57 : ∀ b, P ⟨57,b,false⟩ := transport P step 121 57 64 (by decide) (by decide) rfl (m121 P step h)
private theorem m17 : ∀ b, P ⟨17,b,false⟩ := transport P step 49 17 32 (by decide) (by decide) rfl (m49 P step h)
private theorem m171 : ∀ b, P ⟨171,b,false⟩ := transport P step 42 171 129 (by decide) (by decide) rfl (m42 P step h)
private theorem m32 : ∀ b, P ⟨32,b,false⟩ := transport P step 96 32 64 (by decide) (by decide) rfl (m96 P step h)
private theorem m27 : ∀ b, P ⟨27,b,false⟩ := transport P step 59 27 32 (by decide) (by decide) rfl (m59 P step h)
private theorem m186 : ∀ b, P ⟨186,b,false⟩ := transport P step 59 186 129 (by decide) (by decide) rfl (m59 P step h)
private theorem m48 : ∀ b, P ⟨48,b,false⟩ := transport P step 59 48 11 (by decide) (by decide) rfl (m59 P step h)
private theorem m24 : ∀ b, P ⟨24,b,false⟩ := transport P step 19 24 11 (by decide) (by decide) rfl (m19 P step h)
private theorem m25 : ∀ b, P ⟨25,b,false⟩ := transport P step 9 25 16 (by decide) (by decide) rfl (m9 P step h)
private theorem m181 : ∀ b, P ⟨181,b,false⟩ := transport P step 149 181 32 (by decide) (by decide) rfl (m149 P step h)
private theorem m168 : ∀ b, P ⟨168,b,false⟩ := transport P step 172 168 4 (by decide) (by decide) rfl (m172 P step h)
private theorem m61 : ∀ b, P ⟨61,b,false⟩ := transport P step 125 61 64 (by decide) (by decide) rfl (m125 P step h)
private theorem m160 : ∀ b, P ⟨160,b,false⟩ := transport P step 176 160 16 (by decide) (by decide) rfl (m176 P step h)
private theorem m16 : ∀ b, P ⟨16,b,false⟩ := transport P step 27 16 11 (by decide) (by decide) rfl (m27 P step h)
private theorem cover : Span P 1 256 := (join (join (join (join (join (join (join (single (i:=1) (P:=P) ⟨m1 P step h,4,by decide,by decide,by decide⟩) (join (single (i:=2) (P:=P) ⟨m2 P step h,8,by decide,by decide,by decide⟩) (single (i:=3) (P:=P) ⟨m3 P step h,8,by decide,by decide,by decide⟩))) (join (join (single (i:=4) (P:=P) ⟨m4 P step h,1,by decide,by decide,by decide⟩) (single (i:=5) (P:=P) ⟨m5 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=6) (P:=P) ⟨m6 P step h,16,by decide,by decide,by decide⟩) (single (i:=7) (P:=P) ⟨m7 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=8) (P:=P) ⟨m8 P step h,1,by decide,by decide,by decide⟩) (single (i:=9) (P:=P) ⟨m9 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=10) (P:=P) ⟨m10 P step h,2,by decide,by decide,by decide⟩) (single (i:=11) (P:=P) ⟨m11 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=12) (P:=P) ⟨m12 P step h,1,by decide,by decide,by decide⟩) (single (i:=13) (P:=P) ⟨m13 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=14) (P:=P) ⟨m14 P step h,4,by decide,by decide,by decide⟩) (single (i:=15) (P:=P) ⟨m15 P step h,2,by decide,by decide,by decide⟩))))) (join (join (join (join (single (i:=16) (P:=P) ⟨m16 P step h,1,by decide,by decide,by decide⟩) (single (i:=17) (P:=P) ⟨m17 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=18) (P:=P) ⟨m18 P step h,2,by decide,by decide,by decide⟩) (single (i:=19) (P:=P) ⟨m19 P step h,16,by decide,by decide,by decide⟩))) (join (join (single (i:=20) (P:=P) ⟨m20 P step h,1,by decide,by decide,by decide⟩) (single (i:=21) (P:=P) ⟨m21 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=22) (P:=P) ⟨m22 P step h,8,by decide,by decide,by decide⟩) (single (i:=23) (P:=P) ⟨m23 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=24) (P:=P) ⟨m24 P step h,1,by decide,by decide,by decide⟩) (single (i:=25) (P:=P) ⟨m25 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=26) (P:=P) ⟨m26 P step h,2,by decide,by decide,by decide⟩) (single (i:=27) (P:=P) ⟨m27 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=28) (P:=P) ⟨m28 P step h,1,by decide,by decide,by decide⟩) (single (i:=29) (P:=P) ⟨m29 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=30) (P:=P) ⟨m30 P step h,4,by decide,by decide,by decide⟩) (single (i:=31) (P:=P) ⟨m31 P step h,2,by decide,by decide,by decide⟩)))))) (join (join (join (join (join (single (i:=32) (P:=P) ⟨m32 P step h,1,by decide,by decide,by decide⟩) (single (i:=33) (P:=P) ⟨m33 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=34) (P:=P) ⟨m34 P step h,2,by decide,by decide,by decide⟩) (single (i:=35) (P:=P) ⟨m35 P step h,8,by decide,by decide,by decide⟩))) (join (join (single (i:=36) (P:=P) ⟨m36 P step h,1,by decide,by decide,by decide⟩) (single (i:=37) (P:=P) ⟨m37 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=38) (P:=P) ⟨m38 P step h,32,by decide,by decide,by decide⟩) (single (i:=39) (P:=P) ⟨m39 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=40) (P:=P) ⟨m40 P step h,1,by decide,by decide,by decide⟩) (single (i:=41) (P:=P) ⟨m41 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=42) (P:=P) ⟨m42 P step h,2,by decide,by decide,by decide⟩) (single (i:=43) (P:=P) ⟨m43 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=44) (P:=P) ⟨m44 P step h,1,by decide,by decide,by decide⟩) (single (i:=45) (P:=P) ⟨m45 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=46) (P:=P) ⟨m46 P step h,4,by decide,by decide,by decide⟩) (single (i:=47) (P:=P) ⟨m47 P step h,2,by decide,by decide,by decide⟩))))) (join (join (join (join (single (i:=48) (P:=P) ⟨m48 P step h,1,by decide,by decide,by decide⟩) (single (i:=49) (P:=P) ⟨m49 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=50) (P:=P) ⟨m50 P step h,2,by decide,by decide,by decide⟩) (single (i:=51) (P:=P) ⟨m51 P step h,128,by decide,by decide,by decide⟩))) (join (join (single (i:=52) (P:=P) ⟨m52 P step h,1,by decide,by decide,by decide⟩) (single (i:=53) (P:=P) ⟨m53 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=54) (P:=P) ⟨m54 P step h,8,by decide,by decide,by decide⟩) (single (i:=55) (P:=P) ⟨m55 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=56) (P:=P) ⟨m56 P step h,1,by decide,by decide,by decide⟩) (single (i:=57) (P:=P) ⟨m57 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=58) (P:=P) ⟨m58 P step h,2,by decide,by decide,by decide⟩) (single (i:=59) (P:=P) ⟨m59 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=60) (P:=P) ⟨m60 P step h,1,by decide,by decide,by decide⟩) (single (i:=61) (P:=P) ⟨m61 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=62) (P:=P) ⟨m62 P step h,4,by decide,by decide,by decide⟩) (single (i:=63) (P:=P) ⟨m63 P step h,2,by decide,by decide,by decide⟩))))))) (join (join (join (join (join (join (single (i:=64) (P:=P) ⟨m64 P step h,1,by decide,by decide,by decide⟩) (single (i:=65) (P:=P) ⟨m65 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=66) (P:=P) ⟨m66 P step h,2,by decide,by decide,by decide⟩) (single (i:=67) (P:=P) ⟨m67 P step h,8,by decide,by decide,by decide⟩))) (join (join (single (i:=68) (P:=P) ⟨m68 P step h,1,by decide,by decide,by decide⟩) (single (i:=69) (P:=P) ⟨m69 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=70) (P:=P) ⟨m70 P step h,16,by decide,by decide,by decide⟩) (single (i:=71) (P:=P) ⟨m71 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=72) (P:=P) ⟨m72 P step h,1,by decide,by decide,by decide⟩) (single (i:=73) (P:=P) ⟨m73 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=74) (P:=P) ⟨m74 P step h,2,by decide,by decide,by decide⟩) (single (i:=75) (P:=P) ⟨m75 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=76) (P:=P) ⟨m76 P step h,1,by decide,by decide,by decide⟩) (single (i:=77) (P:=P) ⟨m77 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=78) (P:=P) ⟨m78 P step h,4,by decide,by decide,by decide⟩) (single (i:=79) (P:=P) ⟨m79 P step h,2,by decide,by decide,by decide⟩))))) (join (join (join (join (single (i:=80) (P:=P) ⟨m80 P step h,1,by decide,by decide,by decide⟩) (single (i:=81) (P:=P) ⟨m81 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=82) (P:=P) ⟨m82 P step h,2,by decide,by decide,by decide⟩) (single (i:=83) (P:=P) ⟨m83 P step h,16,by decide,by decide,by decide⟩))) (join (join (single (i:=84) (P:=P) ⟨m84 P step h,1,by decide,by decide,by decide⟩) (single (i:=85) (P:=P) ⟨m85 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=86) (P:=P) ⟨m86 P step h,8,by decide,by decide,by decide⟩) (single (i:=87) (P:=P) ⟨m87 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=88) (P:=P) ⟨m88 P step h,1,by decide,by decide,by decide⟩) (single (i:=89) (P:=P) ⟨m89 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=90) (P:=P) ⟨m90 P step h,2,by decide,by decide,by decide⟩) (single (i:=91) (P:=P) ⟨m91 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=92) (P:=P) ⟨m92 P step h,1,by decide,by decide,by decide⟩) (single (i:=93) (P:=P) ⟨m93 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=94) (P:=P) ⟨m94 P step h,4,by decide,by decide,by decide⟩) (single (i:=95) (P:=P) ⟨m95 P step h,2,by decide,by decide,by decide⟩)))))) (join (join (join (join (join (single (i:=96) (P:=P) ⟨m96 P step h,1,by decide,by decide,by decide⟩) (single (i:=97) (P:=P) ⟨m97 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=98) (P:=P) ⟨m98 P step h,2,by decide,by decide,by decide⟩) (single (i:=99) (P:=P) ⟨m99 P step h,8,by decide,by decide,by decide⟩))) (join (join (single (i:=100) (P:=P) ⟨m100 P step h,1,by decide,by decide,by decide⟩) (single (i:=101) (P:=P) ⟨m101 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=102) (P:=P) ⟨m102 P step h,129,by decide,by decide,by decide⟩) (single (i:=103) (P:=P) ⟨m103 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=104) (P:=P) ⟨m104 P step h,1,by decide,by decide,by decide⟩) (single (i:=105) (P:=P) ⟨m105 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=106) (P:=P) ⟨m106 P step h,2,by decide,by decide,by decide⟩) (single (i:=107) (P:=P) ⟨m107 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=108) (P:=P) ⟨m108 P step h,1,by decide,by decide,by decide⟩) (single (i:=109) (P:=P) ⟨m109 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=110) (P:=P) ⟨m110 P step h,4,by decide,by decide,by decide⟩) (single (i:=111) (P:=P) ⟨m111 P step h,2,by decide,by decide,by decide⟩))))) (join (join (join (join (single (i:=112) (P:=P) ⟨m112 P step h,1,by decide,by decide,by decide⟩) (single (i:=113) (P:=P) ⟨m113 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=114) (P:=P) ⟨m114 P step h,2,by decide,by decide,by decide⟩) (single (i:=115) (P:=P) ⟨m115 P step h,32,by decide,by decide,by decide⟩))) (join (join (single (i:=116) (P:=P) ⟨m116 P step h,1,by decide,by decide,by decide⟩) (single (i:=117) (P:=P) ⟨m117 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=118) (P:=P) ⟨m118 P step h,8,by decide,by decide,by decide⟩) (single (i:=119) (P:=P) ⟨m119 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=120) (P:=P) ⟨m120 P step h,1,by decide,by decide,by decide⟩) (single (i:=121) (P:=P) ⟨m121 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=122) (P:=P) ⟨m122 P step h,2,by decide,by decide,by decide⟩) (single (i:=123) (P:=P) ⟨m123 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=124) (P:=P) ⟨m124 P step h,1,by decide,by decide,by decide⟩) (single (i:=125) (P:=P) ⟨m125 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=126) (P:=P) ⟨m126 P step h,4,by decide,by decide,by decide⟩) (single (i:=127) (P:=P) ⟨m127 P step h,2,by decide,by decide,by decide⟩)))))))) (join (join (join (join (join (join (join (single (i:=128) (P:=P) ⟨m128 P step h,1,by decide,by decide,by decide⟩) (single (i:=129) (P:=P) ⟨m129 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=130) (P:=P) ⟨m130 P step h,2,by decide,by decide,by decide⟩) (single (i:=131) (P:=P) ⟨m131 P step h,8,by decide,by decide,by decide⟩))) (join (join (single (i:=132) (P:=P) ⟨m132 P step h,1,by decide,by decide,by decide⟩) (single (i:=133) (P:=P) ⟨m133 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=134) (P:=P) ⟨m134 P step h,16,by decide,by decide,by decide⟩) (single (i:=135) (P:=P) ⟨m135 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=136) (P:=P) ⟨m136 P step h,1,by decide,by decide,by decide⟩) (single (i:=137) (P:=P) ⟨m137 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=138) (P:=P) ⟨m138 P step h,2,by decide,by decide,by decide⟩) (single (i:=139) (P:=P) ⟨m139 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=140) (P:=P) ⟨m140 P step h,1,by decide,by decide,by decide⟩) (single (i:=141) (P:=P) ⟨m141 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=142) (P:=P) ⟨m142 P step h,4,by decide,by decide,by decide⟩) (single (i:=143) (P:=P) ⟨m143 P step h,2,by decide,by decide,by decide⟩))))) (join (join (join (join (single (i:=144) (P:=P) ⟨m144 P step h,1,by decide,by decide,by decide⟩) (single (i:=145) (P:=P) ⟨m145 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=146) (P:=P) ⟨m146 P step h,2,by decide,by decide,by decide⟩) (single (i:=147) (P:=P) ⟨m147 P step h,16,by decide,by decide,by decide⟩))) (join (join (single (i:=148) (P:=P) ⟨m148 P step h,1,by decide,by decide,by decide⟩) (single (i:=149) (P:=P) ⟨m149 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=150) (P:=P) ⟨m150 P step h,8,by decide,by decide,by decide⟩) (single (i:=151) (P:=P) ⟨m151 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=152) (P:=P) ⟨m152 P step h,1,by decide,by decide,by decide⟩) (single (i:=153) (P:=P) ⟨m153 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=154) (P:=P) ⟨m154 P step h,2,by decide,by decide,by decide⟩) (single (i:=155) (P:=P) ⟨m155 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=156) (P:=P) ⟨m156 P step h,1,by decide,by decide,by decide⟩) (single (i:=157) (P:=P) ⟨m157 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=158) (P:=P) ⟨m158 P step h,4,by decide,by decide,by decide⟩) (single (i:=159) (P:=P) ⟨m159 P step h,2,by decide,by decide,by decide⟩)))))) (join (join (join (join (join (single (i:=160) (P:=P) ⟨m160 P step h,1,by decide,by decide,by decide⟩) (single (i:=161) (P:=P) ⟨m161 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=162) (P:=P) ⟨m162 P step h,2,by decide,by decide,by decide⟩) (single (i:=163) (P:=P) ⟨m163 P step h,8,by decide,by decide,by decide⟩))) (join (join (single (i:=164) (P:=P) ⟨m164 P step h,1,by decide,by decide,by decide⟩) (single (i:=165) (P:=P) ⟨m165 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=166) (P:=P) ⟨m166 P step h,32,by decide,by decide,by decide⟩) (single (i:=167) (P:=P) ⟨m167 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=168) (P:=P) ⟨m168 P step h,1,by decide,by decide,by decide⟩) (single (i:=169) (P:=P) ⟨m169 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=170) (P:=P) ⟨m170 P step h,2,by decide,by decide,by decide⟩) (single (i:=171) (P:=P) ⟨m171 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=172) (P:=P) ⟨m172 P step h,1,by decide,by decide,by decide⟩) (single (i:=173) (P:=P) ⟨m173 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=174) (P:=P) ⟨m174 P step h,4,by decide,by decide,by decide⟩) (single (i:=175) (P:=P) ⟨m175 P step h,2,by decide,by decide,by decide⟩))))) (join (join (join (join (single (i:=176) (P:=P) ⟨m176 P step h,1,by decide,by decide,by decide⟩) (single (i:=177) (P:=P) ⟨m177 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=178) (P:=P) ⟨m178 P step h,2,by decide,by decide,by decide⟩) (single (i:=179) (P:=P) ⟨m179 P step h,64,by decide,by decide,by decide⟩))) (join (join (single (i:=180) (P:=P) ⟨m180 P step h,1,by decide,by decide,by decide⟩) (single (i:=181) (P:=P) ⟨m181 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=182) (P:=P) ⟨m182 P step h,8,by decide,by decide,by decide⟩) (single (i:=183) (P:=P) ⟨m183 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=184) (P:=P) ⟨m184 P step h,1,by decide,by decide,by decide⟩) (single (i:=185) (P:=P) ⟨m185 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=186) (P:=P) ⟨m186 P step h,2,by decide,by decide,by decide⟩) (single (i:=187) (P:=P) ⟨m187 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=188) (P:=P) ⟨m188 P step h,1,by decide,by decide,by decide⟩) (single (i:=189) (P:=P) ⟨m189 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=190) (P:=P) ⟨m190 P step h,4,by decide,by decide,by decide⟩) (single (i:=191) (P:=P) ⟨m191 P step h,2,by decide,by decide,by decide⟩))))))) (join (join (join (join (join (join (single (i:=192) (P:=P) ⟨m192 P step h,1,by decide,by decide,by decide⟩) (single (i:=193) (P:=P) ⟨m193 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=194) (P:=P) ⟨m194 P step h,2,by decide,by decide,by decide⟩) (single (i:=195) (P:=P) ⟨m195 P step h,8,by decide,by decide,by decide⟩))) (join (join (single (i:=196) (P:=P) ⟨m196 P step h,1,by decide,by decide,by decide⟩) (single (i:=197) (P:=P) ⟨m197 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=198) (P:=P) ⟨m198 P step h,16,by decide,by decide,by decide⟩) (single (i:=199) (P:=P) ⟨m199 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=200) (P:=P) ⟨m200 P step h,1,by decide,by decide,by decide⟩) (single (i:=201) (P:=P) ⟨m201 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=202) (P:=P) ⟨m202 P step h,2,by decide,by decide,by decide⟩) (single (i:=203) (P:=P) ⟨m203 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=204) (P:=P) ⟨m204 P step h,1,by decide,by decide,by decide⟩) (single (i:=205) (P:=P) ⟨m205 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=206) (P:=P) ⟨m206 P step h,4,by decide,by decide,by decide⟩) (single (i:=207) (P:=P) ⟨m207 P step h,2,by decide,by decide,by decide⟩))))) (join (join (join (join (single (i:=208) (P:=P) ⟨m208 P step h,1,by decide,by decide,by decide⟩) (single (i:=209) (P:=P) ⟨m209 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=210) (P:=P) ⟨m210 P step h,2,by decide,by decide,by decide⟩) (single (i:=211) (P:=P) ⟨m211 P step h,16,by decide,by decide,by decide⟩))) (join (join (single (i:=212) (P:=P) ⟨m212 P step h,1,by decide,by decide,by decide⟩) (single (i:=213) (P:=P) ⟨m213 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=214) (P:=P) ⟨m214 P step h,8,by decide,by decide,by decide⟩) (single (i:=215) (P:=P) ⟨m215 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=216) (P:=P) ⟨m216 P step h,1,by decide,by decide,by decide⟩) (single (i:=217) (P:=P) ⟨m217 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=218) (P:=P) ⟨m218 P step h,2,by decide,by decide,by decide⟩) (single (i:=219) (P:=P) ⟨m219 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=220) (P:=P) ⟨m220 P step h,1,by decide,by decide,by decide⟩) (single (i:=221) (P:=P) ⟨m221 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=222) (P:=P) ⟨m222 P step h,4,by decide,by decide,by decide⟩) (single (i:=223) (P:=P) ⟨m223 P step h,2,by decide,by decide,by decide⟩)))))) (join (join (join (join (join (single (i:=224) (P:=P) ⟨m224 P step h,1,by decide,by decide,by decide⟩) (single (i:=225) (P:=P) ⟨m225 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=226) (P:=P) ⟨m226 P step h,2,by decide,by decide,by decide⟩) (single (i:=227) (P:=P) ⟨m227 P step h,8,by decide,by decide,by decide⟩))) (join (join (single (i:=228) (P:=P) ⟨m228 P step h,1,by decide,by decide,by decide⟩) (single (i:=229) (P:=P) ⟨m229 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=230) (P:=P) ⟨m230 P step h,64,by decide,by decide,by decide⟩) (single (i:=231) (P:=P) ⟨m231 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=232) (P:=P) ⟨m232 P step h,1,by decide,by decide,by decide⟩) (single (i:=233) (P:=P) ⟨m233 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=234) (P:=P) ⟨m234 P step h,2,by decide,by decide,by decide⟩) (single (i:=235) (P:=P) ⟨m235 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=236) (P:=P) ⟨m236 P step h,1,by decide,by decide,by decide⟩) (single (i:=237) (P:=P) ⟨m237 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=238) (P:=P) ⟨m238 P step h,4,by decide,by decide,by decide⟩) (single (i:=239) (P:=P) ⟨m239 P step h,2,by decide,by decide,by decide⟩))))) (join (join (join (join (single (i:=240) (P:=P) ⟨m240 P step h,1,by decide,by decide,by decide⟩) (single (i:=241) (P:=P) ⟨m241 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=242) (P:=P) ⟨m242 P step h,2,by decide,by decide,by decide⟩) (single (i:=243) (P:=P) ⟨m243 P step h,32,by decide,by decide,by decide⟩))) (join (join (single (i:=244) (P:=P) ⟨m244 P step h,1,by decide,by decide,by decide⟩) (single (i:=245) (P:=P) ⟨m245 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=246) (P:=P) ⟨m246 P step h,8,by decide,by decide,by decide⟩) (single (i:=247) (P:=P) ⟨m247 P step h,2,by decide,by decide,by decide⟩)))) (join (join (join (single (i:=248) (P:=P) ⟨m248 P step h,1,by decide,by decide,by decide⟩) (single (i:=249) (P:=P) ⟨m249 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=250) (P:=P) ⟨m250 P step h,2,by decide,by decide,by decide⟩) (single (i:=251) (P:=P) ⟨m251 P step h,4,by decide,by decide,by decide⟩))) (join (join (single (i:=252) (P:=P) ⟨m252 P step h,1,by decide,by decide,by decide⟩) (single (i:=253) (P:=P) ⟨m253 P step h,1,by decide,by decide,by decide⟩)) (join (single (i:=254) (P:=P) ⟨m254 P step h,4,by decide,by decide,by decide⟩) (single (i:=255) (P:=P) ⟨m255 P step h,2,by decide,by decide,by decide⟩)))))))))
theorem readyAll (x : V) (hx : x ≠ 0) :
    (∀ b, P ⟨x,b,false⟩) ∧ ∃ a ∈ menu, B (x ^^^ a) a = false ∧ x ^^^ a ≠ 0 := by
  have nz : x.toNat ≠ 0 := by intro e; apply hx; apply BitVec.eq_of_toNat_eq; exact e
  have bound : x.toNat < 256 := x.isLt
  have z := cover P step h x.toNat (by omega) bound
  simpa [Ready] using z
theorem full (s : State) (hs : s ≠ ⟨0,false,false⟩) : P s :=
  saturation P (fun x hx => (readyAll P step h x hx).1) step
    (fun x hx => (readyAll P step h x hx).2) s hs
end
#print axioms full
end Lift
