
/-! ## 56. Premise 3 is the absence of a supplied relation. On the full product of the private and shared coordinates,
    only XOR survives fusion (row 63). Tie the private parts together (a = b), a relation the dictionary would have to
    declare (row 01 forbids implicit cross-model casts), and AND survives too. -/
namespace FusionTie
theorem tie_lets_and_survive : let f := fun a h : Bool => a || h
    let g := fun b h : Bool => b || !h
    -- with a = b, the AND decoder never depends on h, is not constant, and h is essential to both readings
    (∀ a h h', (f a h && g a h) = (f a h' && g a h')) ∧ (∃ a h a' h', (f a h && g a h) ≠ (f a' h' && g a' h')) ∧
    (∃ a h h', f a h ≠ f a h') ∧ (∃ b h h', g b h ≠ g b h') ∧
    -- on the full product it fails: with a = 0 and b = 1 the decoder reads h
    (∃ a b h h', (f a h && g b h) ≠ (f a h' && g b h')) := by decide
end FusionTie
