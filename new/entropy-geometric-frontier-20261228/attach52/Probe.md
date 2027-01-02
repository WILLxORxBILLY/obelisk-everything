# Finding the orientation at a real mixed contact

There is a way to read the missing x versus y distinction with the actual signed product itself. This avoids a separately supplied answer label. It requires nonconsuming access to an **actual input** and a suitable existing reference. It does not prove such access or the occurrence of consumption.

At the nominal first renewal let $H=17179869184/37822859361$, low radius $H/2$. The collisions use gates (0,13), (12,25), (24,1). Their ordered operand radii are respectively $(H,H/2)$ and $(H/2,H)$ on the same two directed axes. They produce the same tangent. Work with $M(x)_i=\sum_j x_j-x_i$, $K(x,y)=2M(x)\times M(y)$, $d=\sum_i x_i$, $r^2=\sum x_i^2-\sum_{i<j}x_ix_j$. Use the historical $0<d\le r\le1$ and require $r>1/8$ on every hit. The sole measured result is acceptance versus refusal. The floor is a safety obligation. There is no extra below-floor detector.

## A sharp zero, one and three distinction

**With no reference outside the actual pair and its product, no legal cap-only continuation distinguishes the two orientations.** Even knowing the ordered axes does not help. Write the two inputs as A,B and their tangent as C. In the positive order
$$
                  K(A,B)=C,\quad K(A,C)=gA,\quad K(C,B)=gB,\qquad g=4H^2<1 .
$$
Identical rays give zero, reverse orders fail depth. Induction on positive products gives only $g^n$ times one of these three initial expressions with $n\ge0$ and the same ray and n in both worlds. Every positive candidate stays inside the upper cap. A test that generates an unsafe hit in either world is inadmissible. Therefore all admissible finite adaptive histories agree. This is a nominal no-go, which already defeats a universal guarantee over disturbances.

**With the six existing high and low axes, three extra attempts are necessary and sufficient.** Let L be the actual left operand and R the high on the right axis. Compute
$$
                  m=K(L,R),\quad n=K(L,m),\quad o=K(n,m).
$$
The radii are $4r_L H$, $2r_L r_m$, $2r_n r_m$ respectively. For x they are approximately .825260, .749698, 1.237392. For y they are .412630, .187425, .154674. Only x overflows at the last attempt. The accepted low result is above the floor. [Rational replay](probe.py) checks all orientations and both positive orders where applicable. It exhausts all ordered pairs from the nine initially available handles, then all pairs including the first result when it fits. A refusal adds no handle. No common legal branch of length at most two separates. The argument covers arbitrary selection among those handles, with no amplitude reading, other prepared products or side effects. Retaining two working intermediates suffices for the three-call test.

**With a retained null of radius $8H^3$ on the right axis, one attempt suffices.** Such a null can be made as $K(K(H_i,H_{i+1}),H_{i+1})$ in the positive orientation, where each $H_i$ denotes an actual high input vector. It costs two earlier hits unless the required probe already survives. Pairing L with this null produces a would-be radius $32H^4$ or $16H^4$. Only the former overflows. At least one observation is necessary on the initially colliding pair. Retaining this probe or the same left input after consumption is a separate service obligation.

These tests classify a known mixed-class occurrence at its origin. A true 0 with a probe wired to the left argument of 13 instead fails the intended attachment. Erase both parents and leave only the common signed value and the same external inventory. Then even an unlimited bank of tests on that value cannot retrospectively tell the two donors apart. At the later stationary stock even ordered operands can coincide across roles. The first-renewal calibration has no claim to cover a different wiring.
