import PathCert
namespace Compatibility
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
theorem factors {p : T → Bool} (h : Slides p) (s : T) (a : ok s) :
    p s = p (canonical s) := by
  suffices ∀ n, ∀ t : T, (rankStep t).1 < n → ok t → p t = p (canonical t) from
    this _ s (Nat.lt_succ_self _) a
  intro n
  induction n with
  | zero => intro t r;exact False.elim (Nat.not_lt_zero _ r)
  | succ n ih =>
    intro t r g
    rcases descent t.x t.y t.z g with e | lt
    · exact congrArg p e
    · obtain ⟨v,w⟩ := (valid t.x t.y t.z g).1 (rankStep t).2
      have m : (rankStep (down t)).1 < (rankStep t).1 := lt
      have b : total (down t) = total t := w.1
      have c : canonical (down t) = canonical t := by unfold canonical yes odd;rw [b]
      exact (h t g (rankStep t).2).symm.trans
        ((ih (down t) (Nat.lt_of_lt_of_le m (Nat.le_of_lt_succ r)) v).trans (congrArg p c))

theorem classify {p : T → Bool} (h : Slides p) (e : Anonymous p) (s : T) (a : ok s) :
    p s = rule (fun b => p (base b)) s := by
  rw [factors h s a]
  unfold canonical rule
  cases yes s
  · exact e (base (odd s)) (by cases odd s <;> decide)
  · rfl

theorem realize (bits : Bool → Bool) :
    Slides (rule bits) ∧ Anonymous (rule bits) ∧ Steady (rule bits) := by
  constructor
  · intro s a k
    have w : total (slide s k) = total s := ((valid s.x s.y s.z a).1 k).2.1
    unfold rule yes odd;rw [w]
  constructor
  · rintro ⟨x,y,z⟩ a
    obtain ⟨_,_,d,b,_⟩ := valid x y z a
    simp only [rule,d,b]
    cases yes ⟨x,y,z⟩ <;> simp
  · rintro ⟨x,y,z⟩ a i
    obtain ⟨d,b⟩ := (valid x y z a).2.2.2.2 i
    simp only [rule,d,b]
    cases yes ⟨x,y,z⟩ <;> simp

theorem calibrated {p : T → Bool} (h : Slides p) (e : Anonymous p) :
    (∀ s, ok s → p s = yes s) ↔ p (base false) = true ∧ p (base true) = true := by
  constructor
  · intro u;exact ⟨u _ (by decide : ok (base false)),u _ (by decide : ok (base true))⟩
  · intro b s a;rw [classify h e s a]
    unfold rule
    cases yes s <;> cases odd s <;> simp [b.1,b.2]

-- Asking for both decisions at the reference contacts is equivalent to
-- asking for the whole policy, including decisions at future contacts.
theorem cost :
    let profile := fun f : Bool → Bool => fun s : {s : T // ok s} => rule f s.val
    let read := fun _ : Bool → Bool => ()
    ¬ Reads read profile ∧ Reads (fun f => (read f,(f false,f true))) profile ∧
    ∀ (Z : Type) (tag : (Bool → Bool) → Z), Reads (fun f => (read f,tag f)) profile →
      ∀ f g, tag f = tag g → f = g := by
  intro profile read
  have inj : ∀ f g, profile f = profile g → f = g := by
    intro f g h;funext b
    cases b
    · exact congrFun h ⟨base false,by decide⟩
    · exact congrFun h ⟨base true,by decide⟩
  refine ⟨?_,?_,?_⟩
  · intro h
    have v := inj (fun _ => true) (fun _ => false)
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ rfl)
    exact Bool.noConfusion (congrFun v true)
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro f g h;apply congrArg profile;funext b
    cases b
    · exact congrArg (fun x => x.2.1) h
    · exact congrArg (fun x => x.2.2) h
  · intro Z tag h f g v
    exact inj f g ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ (Prod.ext rfl v))
