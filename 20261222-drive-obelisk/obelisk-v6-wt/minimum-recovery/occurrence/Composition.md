# The Parity Trace Obstruction

The one-bit trace is enough to distinguish zero occurrences from one occurrence. It does not remain persistent if sequential composition uses the same otherness operation as the answer algebra.

Let (\tau(0)=0) and compose traces by disagreement.

$$
\tau(n+1)=\tau(n)\oplus1.
$$

Then

$$
\tau(0)=0,\qquad \tau(1)=1,\qquad \tau(2)=1\oplus1=0.
$$

Two occurrences have exactly the same trace as no occurrences. This is a direct consequence of the involution already present in otherness. No physical evolution law is required to produce the collision.

The persistent join has

$$
0\vee1=1,\qquad1\vee1=1.
$$

XOR on scalar answers alone cannot express this join. The existing Obelisk comparison of two derived terms **can** express it. [Join.md](Join.md) gives the construction and classifies the one-bit composition laws. Using the join as the actual rule of accumulation remains a separate choice.

`Composition.lean` verifies the cancellation and the persistent alternative. This is the next frontier because it separates a one-shot event witness from a compositional event memory.
