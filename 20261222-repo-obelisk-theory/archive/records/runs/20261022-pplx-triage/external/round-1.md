# Round 1 paste (verbatim, Will, 2026-10-22; Perplexity, "quick response")

Prompt sent: see PACKET.md round 1.

---

Let me set up the geometry precisely.
Cone: apex $A = (0,0,1)$, base disk on $z=0$ radius 1 centered at origin. Side slopes at 45°, so at height $z$ the radius is $1-z$. The cone is ${(x,y,z): 0 \le z \le 1, x^2+y^2 \le (1-z)^2}$.
Point $p$: outside the cone, with $0 < p_z < 1$. Since $p$ is outside, its radial distance exceeds $1-p_z$.
Rule 1 (shadow): adds the convex hull of cone ∪ {p}. This is a convex set by definition.
Rule 2 (sweep): for each $x$ on segment $A!-!p$, adds $x + v$ where $v$ points from $A$ into the solid cone (i.e., $A+v \in$ cone), keeping $0 \le z \le 1$. This is a union of translated cone copies, one per $x$ on the segment — generally not convex.
The distinguishing property: convexity.

* Rule 1 is always convex (a convex hull is always convex).
* Rule 2 is not always convex.

Concrete example: Let $p = (2, 0, 0.5)$. This is outside the cone (at $z=0.5$, cone radius is $0.5$, and $p$'s radius is 2), and its height $0.5$ is strictly between 0 and 1.

* Rule 1 region: the convex hull of the cone and $p$ — a single convex, ice-cream-cone-like solid stretched out to include $p$, with all interior segments between $p$ and any cone point filled in.
* Rule 2 region: the union of cone-shaped slabs swept along the segment from $A=(0,0,1)$ to $p=(2,0,0.5)$ — a non-convex, ribbon-like volume with gaps between the swept cone copies.

One-sentence property: The added region is always convex under the shadow rule but not always convex under the sweep rule.
confirms the convex hull is the smallest convex set containing its points; confirms convex hulls are always convex.[[zib](https://www.zib.de/userpage/sagnol/uploads/cvx/chapter2_convex_geometry.pdf)][[en.wikipedia](https://en.wikipedia.org/wiki/Convex_hull)]
The added region is always convex under the shadow rule (Rule 1) but not always convex under the sweep rule (Rule 2).
For the concrete point $p = (2, 0, 0.5)$:

* Rule 1 adds the convex hull of the cone and $p$ — one solid convex body that fills in every straight segment from $p$ to any point of the cone, looking like an elongated ice-cream cone with $p$ as an extended tip.
* Rule 2 adds the union of cone-shaped cross-sections swept along the segment from apex $A$ to $p$ — a bumpy, non-convex ribbon of overlapping cone slices with gaps between them.
