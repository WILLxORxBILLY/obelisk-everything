import Std
namespace Exterior
variable {X Q R Y : Type}

-- A plan may adapt to stable replies, with every intermediate question legal.
def plan (leg : X → Q → Prop) (reply : X → Q → R) (want : X → Y)
    (S : X → Prop) : Nat → Prop
| 0 => ∃ y, ∀ x, S x → want x=y
| n+1 => (∃ y, ∀ x, S x → want x=y) ∨
         ∃ q, (∀ x, S x → leg x q) ∧
           ∀ r, plan leg reply want (fun x => S x ∧ reply x q=r) n

theorem restrict (leg : X → Q → Prop) (reply : X → Q → R) (want : X → Y)
    (n : Nat) (S T : X → Prop) (sub : ∀ x, T x → S x)
    (h : plan leg reply want S n) : plan leg reply want T n := by
  induction n generalizing S T with
  | zero =>
    rw [plan] at h ⊢
    obtain ⟨y,hy⟩ := h
    exact ⟨y,fun x hx => hy x (sub x hx)⟩
  | succ n ih =>
    rw [plan] at h ⊢
    rcases h with ⟨y,hy⟩ | ⟨q,hq,child⟩
    · exact Or.inl ⟨y,fun x hx => hy x (sub x hx)⟩
    · exact Or.inr ⟨q,fun x hx => hq x (sub x hx),
        fun r => ih _ _ (fun x hx => ⟨sub x hx.1,hx.2⟩) (child r)⟩

theorem cut (leg : X → Q → Prop) (reply : X → Q → R) (want : X → Y)
    (n : Nat) {P : Type} (reaches : P → X → Prop) :
    (∀ p, plan leg reply want (reaches p) n) ↔
    ∀ S, ¬plan leg reply want S n → ¬∃ p, ∀ x, S x → reaches p x := by
  constructor
  · rintro h S bad ⟨p,hp⟩
    exact bad (restrict leg reply want n _ _ hp (h p))
  · intro h p
    exact Classical.byContradiction fun bad => h _ bad ⟨p, fun _ hx => hx⟩

-- A power closes a recurrent path, so one more traversal simulates the inverse edge.
theorem back {P : Type} (a b : P → P) (z : P → P) (ha : ∀ {u v}, a u=a v → u=v)
    (close : ∀ x, a (z (b x))=x) (x : P) : z (b (a x))=x :=
  ha (close (a x))

#print axioms restrict
#print axioms cut
#print axioms back
end Exterior
