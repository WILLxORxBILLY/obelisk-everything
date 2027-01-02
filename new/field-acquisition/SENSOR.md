# Repair through one sensor

[Controller](sensor_only.py) · [Prices and tags](sensor-only.json) · [Independent integer audit](check_zero.py) · [Native bit circuits](zero-native/receipts.json)

**Historical theorem.** On the two specific [CARRY schedules](carry.json), a deterministic feedback controller can restore the state and the six answers with only F18 actors and the fixed sensor. The controller receives no separate dual or prepared comparisons. Assume the same sensor returns b·y even for x≠0, reads are nondestructive, and the entire run has at most one skipped turn or one flipped response. The classical controller, actor selection, clock and retained observations are reliable. These are real additional conditions. In particular the purely clean-boundary model alone does not entail the dirty sensor law.

|Sensor|Nominal turns including diagnosis|Nominal reads|Active skip turns|Active skip reads|
|---|---:|---:|---:|---:|
|313 over ℚ|24|15|27|16|
|2 over K|27|17|30|18|

There are ten required observations. The dyadic sequence also buffers a guard at the opening 63. Costs count scheduled slots including the missed one. The active path needs no replay. The reorders emitted by zero.py do not automatically inherit these tables.

## Procedure

1. Run the earlier closed word. By [CARRY §3](CARRY.md), an active omission in pair i leaves (dᵢ,s+e) where dᵢ=aᵢ+aᵢ₊₁, dᵢ·s=1. Both possible e are public from suffix propagation. Their difference hits aᵢ. The pre-pair answer aᵢ·s is reliable. A silent omission leaves all responses correct.
2. Read the end sensor. For each successive z below apply (0,z) then read again. This adds z(z·x) to y and leaves x unchanged. Since b·z=1 the response changes by z·x. XOR each response with the first. The normalized word consists of evaluations of x against the prefix XORs of the z's, starting at zero.
3. In the rational case take z=2,11,30,51. In the dyadic case take z=1,2,11,25,52. The normalized words for the respective 10 and 11 edge differences are distinct within each schedule. Each has weight between two and m−2 for m diagnostic reads. A clean run, even with a single diagnostic flip, cannot produce such a word. If a diagnostic turn itself is missed, x=0 so it was silent. On no matching tag use the ordinary distance-three decoder on the ten data responses. It handles a single flip there. No role is assigned to the guard in ordinary decoding.
4. On a matching tag the only fault has already occurred. The state now equals (d,s+e+c) with known c=Σ z(z·d). Choose v with b·v=1. Apply g=(aᵢ+b,v), read b·y, then apply g again. The reading is aᵢ·(s+e+c)+v·d. XOR the stored pre-pair answer, v·d and aᵢ·c to get aᵢ·e, choosing the unique effect. Apply (d,e+c). Its comparison is d·s=1, so it returns (0,s). No inverse diagnostic sweep is needed.
5. XOR the corresponding ten-bit response patch from [carry.json](carry.json). It transports the skipped actor through every subsequent prefix and projects the discrepancy at each affected observation, as proved in CARRY. Ordinary decoding now returns s.

This splits the two possibilities for an omission without inspecting any actuator's success. The physical oracle must implement only its existing bit response, extended to the prepared projection throughout the motion. In a mathematical implementation on the six primes the corresponding product depends only on y. One can recompute it exactly within 21 bits. The earlier local square and dyadic tests apply. The circuit receipts charge the bit-expanded simulator and feedback DAG together. They do not price an experimental detector.

## Exact limited lower bound

Consider a diagnostic phase whose m successive readings identify the pair by the tag alone, with a common unknown baseline bit, a clean constant sequence, and the same identification after complementing all readings. Require rejection of every clean tag with at most one flip. For m≥3 there are 2^(m−1) complement classes. The constant and m single-flip classes are forbidden, leaving 2^(m−1)−m−1. Shorter tags cannot separate ten possibilities. Thus ten locations need at least five reads and eleven need at least six. Both lists attain their bound. Our listed schedule uses m−1 shears. No lower bound on the whole adaptive protocol is claimed.

## Why unrestricted dirty output cannot suffice in this menu

For s with d₀·s=1 skip the first turn. Immediately after that pair the dual is nonzero. The remaining intact clean-preserving pairs transport it invertibly, and the diagnostic shears preserve it exactly. If the dirty sensor is unconstrained it can report the ordinary fault-free transcript for s from that point on. The opening read before the omission is genuine. The controller accepts the clean path, leaving the wrong state. More generally the same indistinguishability holds for clean-path tests made of blocks preserving the full prepared plane at each observation, with exact return on that path. Such a block induces an invertible map on the quotient by that plane. This argument does not cover arbitrary adaptive paths that leave the plane even on nominal inputs. The trusted comparisons in CARRY and the dirty parity law here are two different sufficient premises.
