# Boundary entropy and the exact curvature bit

In the [binary form derivation](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Information/FormEntropy.lean#L117), the lateral boundary is $r=1-h$, equivalently equality of the state and reference spectral entropies. The [fold law](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Information/BoundaryEntropy.lean#L53) gives a cost of $1-H_2((1+r)/2)$ in bits. The maximum-entropy binary law has equal weights, $r=0$, and $h_{\max}=1$. It has one bit of entropy, exactly the cost of folding a sure law. The original [Fisher derivation](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Information/FormEntropy.lean#L143) gives $\alpha=\arcsin r$, equal reference and state angles on the boundary, and Gaussian curvature $K=1/2$ at regular points with equal Fisher weights.

The [packet construction](../../../gravity-complexity/Early.lean#L65) gives $k=4q c_j$ for the early count, where any one $c_j$ can be read. Its [curvature spectrum](../../../gravity-complexity/Bridge.lean#L62) therefore gives $\mathcal I=(16/3)c_j$. The curved value is always attainable. The flat value is attainable exactly when the corresponding exact cover exists.

Take the maximum-entropy law on the attainable **readings** of $b=3\mathcal I/16$. Its support is $\{1\}$ or $\{0,1\}$. The measure on compatible histories may be different because multiple histories can give the same reading. Let

$$
\psi(t)=\log\!\sum_{b\text{ attainable}} e^{tb}.
$$

At $t=0$ this gives the uniform law on attainable readings. The second derivative $\psi''(0)$ is its variance. It is zero for $\{1\}$ and $1/4$ for $\{0,1\}$. This Hessian measures ambiguity of the curvature reading. The value $K=1/2$ above describes the Fisher geometry of the lateral boundary. The physical curvature reading in the packet model is $\mathcal I$.

[Lean verifies](SupportCurvature.lean) the zero versus $1/4$ separation, the corresponding zero versus one bit of Shannon entropy, and the threshold at $1/8$. A polynomial-time evaluation of this Hessian from the original passive record, even with guaranteed error strictly below $1/8$, would decide the general exact-cover instance in this reduction.

## Native replay

From the workspace root:

```sh
./obelisk-core/obelisk run < obelisk-core/replay/curvature-boundary/request.json
```

The fixture comes from the [original packet example](../../../gravity-complexity/example.json). The replay checks both values of $c_0$. It then repeats the check with the late candidate $x_0$ disabled. On these two fixtures every attainable reading has exactly one compatible history, so trace-normalizing the exact SAT counts prepares the maximum-entropy law on readings. The native tensor readout gives the probability that two independent readings differ, which is $2\psi''(0)$.

| Record | Exact law on flat and curved readings | Entropy in bits | $\psi''(0)$ | Removal at $h_{\max}$ |
| --- | --- | ---: | ---: | --- |
| All candidates available | $(1/2,1/2)$ | 1 | $1/4$ | Apex |
| Late candidate disabled | $(0,1)$ | 0 | 0 | Rank-one boundary |

The [saved result](result.json) matches a second run byte for byte. The one-bit conversion from $c_0$ to $\mathcal I$ uses the original derived law in both cases.

## A polynomial-time case in the original counter language

When every counter has at most two available packets and a feasible baseline is supplied, a one-packet counter pins its packet to one. A two-packet counter requires opposite bits at its endpoints. In a connected component of those opposite-bit edges, every assignment is the baseline or its complement. A pinned packet rules out the complement for that whole component. Free components can flip independently. [Original component criterion](../../../gravity-complexity/boundaries.md#L25)

Count $a_j$ early firings in the baseline and $e_j$ early possible packets in component $j$. A pinned component contributes $a_j$. A free component contributes either $a_j$ or $e_j-a_j$. Summing minima and maxima over components gives the exact endpoints of the early count in time linear in the explicit incidence list, in arithmetic operations on counters of logarithmic bit length. For the two-reading construction these endpoints determine the support and hence the exact entropy and Hessian. Wider counters are allowed by the full model and can impose the general exact-cover constraints.
