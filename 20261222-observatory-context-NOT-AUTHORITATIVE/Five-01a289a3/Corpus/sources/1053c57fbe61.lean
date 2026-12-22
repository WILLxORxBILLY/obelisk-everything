import Obelisk.Recovery

namespace Relations
variable {V : Type} (D : V → V → Bool)

def change (p a b : V) := D p a != D p b

def Has (p q : V) (i j : Bool) : Prop :=
  (∃ x, D p x = i ∧ D q x = j) ∨
  ∃ a b, D a b = true ∧ change D p a b = i ∧ change D q a b = j

def Free := ∃ p q, D p q = true ∧ ∀ i j, Has D p q i j

def Twins := ∀ a b, D a b = false → D a = D b

def Clique := ∃ a b c d, D a b = true ∧ D a c = true ∧ D a d = true ∧
  D b c = true ∧ D b d = true ∧ D c d = true

theorem corners (diag : ∀ a, D a a = false) (sym : ∀ a b, D a b = D b a)
    {p q} (e : D p q = true) (z : Has D p q false false) : Free D := by
  have f := (sym q p).trans e
  refine ⟨p,q,e,?_⟩
  intro i j
  cases i <;> cases j
  · exact z
  · exact Or.inl ⟨p,diag p,f⟩
  · exact Or.inl ⟨q,e,diag q⟩
  · exact Or.inr ⟨p,q,e,by simp [change,diag,e],by simp [change,diag,f]⟩

theorem classification (diag : ∀ a, D a a = false) (sym : ∀ a b, D a b = D b a) :
    ¬ Free D ↔ Twins D ∧ ¬ Clique D := by
  constructor
  · intro h
    have sub : ∀ a b, D a b = false → ∀ x, D a x = true → D b x = true := by
      intro a b ab x ax
      cases bx : D b x with
      | true => rfl
      | false =>
        exact False.elim (h (corners D diag sym ax
          (Or.inl ⟨b,ab,(sym x b).trans bx⟩)))
    constructor
    · intro a b ab
      funext x
      have l := sub a b ab x
      have r := sub b a ((sym b a).trans ab) x
      cases ha : D a x <;> cases hb : D b x <;> simp_all
    · rintro ⟨a,b,c,d,ab,ac,ad,bc,bd,cd⟩
      exact h (corners D diag sym ab
        (Or.inr ⟨c,d,cd,by simp [change,ac,ad],by simp [change,bc,bd]⟩))
  · rintro ⟨tw,nc⟩ ⟨p,q,e,h⟩
    have cover : ∀ a b x, D a b = true → D x a = false → D x b = true := by
      intro a b x ab xa
      rw [tw x a xa]
      exact ab
    rcases h false false with ⟨x,px,qx⟩ | ⟨a,b,ab,pa,qa⟩
    · have k := cover p q x e ((sym x p).trans px)
      exact Bool.noConfusion (qx.symm.trans ((sym q x).trans k))
    · have both : ∀ x, change D x a b = false → D x a = true ∧ D x b = true := by
        intro x eq
        have k := cover a b x ab
        unfold change at eq
        cases ha : D x a <;> cases hb : D x b <;> simp_all
      exact nc ⟨p,q,a,b,e,(both p pa).1,(both p pa).2,(both q qa).1,(both q qa).2,ab⟩

theorem four (diag : ∀ a, D a a = false) (sym : ∀ a b, D a b = D b a)
    {a b c d} (ab : D a ≠ D b) (ac : D a ≠ D c) (ad : D a ≠ D d)
    (bc : D b ≠ D c) (bd : D b ≠ D d) (cd : D c ≠ D d) : Free D := by
  apply Classical.byContradiction
  intro h
  obtain ⟨tw,nc⟩ := (classification D diag sym).mp h
  have pos : ∀ x y, D x ≠ D y → D x y = true := by
    intro x y ne
    cases eq : D x y with
    | true => rfl
    | false => exact False.elim (ne (tw x y eq))
  exact nc ⟨a,b,c,d,pos a b ab,pos a c ac,pos a d ad,pos b c bc,pos b d bd,pos c d cd⟩

theorem shared (a b c : V) :
    (∀ p, change D p a b = change D p a c) ↔ (∀ p, D p b = D p c) := by
  constructor
  · intro h p
    have k := h p
    unfold change at k
    cases ha : D p a <;> cases hb : D p b <;> cases hc : D p c <;> simp_all
  · intro h p
    simp [change,h p]
end Relations

namespace Relations
variable {V : Type} (D : V → V → Bool)
def Raw := ∃ p q, D p q = true ∧ ∀ i j : Bool, ∃ x, D p x = i ∧ D q x = j

theorem triangleTwins (diag : ∀ a, D a a = false) (sym : ∀ a b, D a b = D b a)
    (h : ¬ Raw D) {a b c} (ab : D a b = true) (ac : D a c = true)
    (bc : D b c = true) : Twins D := by
  have cover : ∀ u v w x, D u v = true → D u w = true → D v w = true →
      D u x = false → D v x = true := by
    intro u v w x uv uw vw ux
    cases vx : D v x with
    | true => rfl
    | false =>
      exfalso
      apply h
      refine ⟨u,v,uv,?_⟩
      intro i j
      cases i <;> cases j
      · exact ⟨x,ux,vx⟩
      · exact ⟨u,diag u,(sym v u).trans uv⟩
      · exact ⟨v,uv,diag v⟩
      · exact ⟨w,uw,vw⟩
  have common : ∀ x y, ∃ z, D x z = true ∧ D y z = true := by
    intro x y
    have hits (z : V) : (D z a = true ∧ D z b = true) ∨
        (D z a = true ∧ D z c = true) ∨ (D z b = true ∧ D z c = true) := by
      rw [sym z a, sym z b, sym z c]
      cases az : D a z with
      | false => exact Or.inr (Or.inr ⟨cover a b c z ab ac bc az,
          cover a c b z ac ab ((sym c b).trans bc) az⟩)
      | true =>
        cases bz : D b z with
        | true => exact Or.inl ⟨rfl,rfl⟩
        | false => exact Or.inr (Or.inl ⟨rfl,cover b c a z bc
            ((sym b a).trans ab) ((sym c a).trans ac) bz⟩)
    rcases hits x with hx|hx|hx <;> rcases hits y with hy|hy|hy <;>
      first | exact ⟨a,hx.1,hy.1⟩ | exact ⟨b,hx.1,hy.1⟩ | exact ⟨b,hx.2,hy.1⟩ |
        exact ⟨b,hx.1,hy.2⟩ | exact ⟨c,hx.2,hy.2⟩
  have sub : ∀ x y z, D x y = false → D x z = true → D y z = true := by
    intro x y z xy xz
    obtain ⟨w,xw,zw⟩ := common x z
    exact (sym y z).trans (cover x z w y xz xw zw xy)
  intro x y xy
  funext z
  have l := sub x y z xy
  have r := sub y x z ((sym y x).trans xy)
  cases i : D x z <;> cases j : D y z <;> simp_all

theorem realized (diag : ∀ a, D a a = false) (sym : ∀ a b, D a b = D b a)
    {a b c} (ab : D a b = true) (rep : ∀ x, D x c = change D x a b)
    (free : Free D) : Raw D := by
  apply Classical.byContradiction
  intro h
  have ac : D a c = true := by rw [rep]; simp [change,diag,ab]
  have bc : D b c = true := by rw [rep]; simp [change,diag,sym b a,ab]
  have tw := triangleTwins D diag sym h ab ac bc
  have types (x : V) : D x = D a ∨ D x = D b ∨ D x = D c := by
    cases xa : D x a with
    | false => exact Or.inl (tw x a xa)
    | true =>
      cases xb : D x b with
      | false => exact Or.inr (Or.inl (tw x b xb))
      | true => exact Or.inr (Or.inr (tw x c (by rw [rep]; simp [change,xa,xb])))
  apply ((classification D diag sym).mpr ⟨tw,?_⟩) free
  rintro ⟨p,q,r,s,pq,pr,ps,qr,qs,rs⟩
  have diff : ∀ x y, D x y = true → D x ≠ D y := by
    intro x y e eq
    rw [eq,diag] at e
    contradiction
  have f := diff p q pq
  have g := diff p r pr
  have i := diff p s ps
  have j := diff q r qr
  have k := diff q s qs
  have l := diff r s rs
  have hp := types p
  have hq := types q
  have hr := types r
  have hs := types s
  grind
end Relations

namespace Relations
variable {X Y Z : Type}
def Recovers (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

theorem unique (read : X → Y) :
    Recovers read id ↔ ∀ x y, read x = read y → x = y :=
  Obelisk.recovery_iff_constant_on_fibres read id

theorem repair (read : X → Y) (extra : X → Z) :
    Recovers (fun x => (read x,extra x)) id ↔
    ∀ x y, read x = read y → x ≠ y → extra x ≠ extra y := by
  rw [unique]
  constructor
  · intro h x y same diff eq
    exact diff (h x y (Prod.ext same eq))
  · intro h x y e
    exact Classical.byContradiction (fun diff =>
      h x y (congrArg Prod.fst e) diff (congrArg Prod.snd e))

theorem labelBlind (f : Bool → Bool → Bool)
    (diag : ∀ b, f b b = false) (sym : f true false = f false true)
    (active : ∃ x y, f x y = true) :
    ∀ a b, f a b = (a != b) := by
  obtain ⟨x,y,h⟩ := active
  have k : f false true = true := by
    cases x <;> cases y <;> simp_all
  intro a b
  cases a <;> cases b <;> simp [diag,sym,k]
end Relations
