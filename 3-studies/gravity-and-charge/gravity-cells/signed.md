# A signed memory and its failure case

**Exploratory extension after the neutral test.** The neighboring [charged-source calculation](../gravity-record-dynamics/field.py) and the variance identity suggest a different experiment. This changes the update. Its results do not count toward the [original protocol](protocol.md).

## One record per arrival

Keep $n$ slots in each row, initially zero. At the coincident address insert a sign $+1$ or $-1$ for each arriving event and shift previous signs forward. Stop before any event must be evicted, so $k\le n$ for $k$ arrivals. Each stored sign occupies one slot. Let $q$ denote the sum of signs. A uniformly chosen slot has value $t$ with
$$
\mathbb E[t]=q/n,\qquad \mathbb E[t^2]=k/n.
$$

Apply the existing glide $I+tN$ to the original symbol at each slot. Average the resulting matrices once at readout. This differs from repeatedly applying the centered update to the whole row. For $H$ with diagonal $a,b$ and upper off-diagonal $p-iw$, the new upper diagonal is $a+2p\mathbb E[t]+b\mathbb E[t^2]$ and the new off-diagonal is $p+b\mathbb E[t]-iw$. The determinant therefore changes by $b^2u$ where
$$
u=\frac{k}{n}-\frac{q^2}{n^2}.
$$

The sign of the quadratic term follows from subtracting the squared mean. Flipping all signs preserves the metric and reverses the mean. Already at eight labels, four signs $+,+,+,-$ give $q=2$ and $u=7/16$. Two signs of each kind give $u=1/2$. With four identical signs $u=1/4$. Equal event counts can give different geometry.

## What would the corresponding source be?

Use geometric units $G=c=1$, with $r=hn$, $M=hk/2$ and $Q=hq$. These are declared physical identifications of two moments. They give
$$
1-u=1-\frac{2M}{r}+\frac{Q^2}{r^2}.
$$
Where the moments have smooth limits $M(v),Q(v)$ this is the charged Vaidya profile, with the Reissner–Nordström exterior when constant. The no-eviction construction covers $r\ge2M$. In particular the slot bound only gives $|Q|\le 2M$. It does not force the black hole bound $|Q|\le M$ or describe the charged interior. At full occupancy with identical signs, the variance is zero.

Adopt the electromagnetic normalization $F_{vr}=Q(v)/r^2$ and stress tensor $(F_{ac}F_b{}^c-g_{ab}F^2/4)/(4\pi)$. The radial and angular Einstein terms agree with this stress. The remaining null component of the required matter stress is
$$
T^{\rm stream}_{vv}=\frac{M'(v)-Q(v)Q'(v)/r}{4\pi r^2}.
$$
This follows by substitution into the [general tensor check](field.md). The [separate symbolic calculation](charge.py) checks the split. The sign of $Q$ is inaccessible to the determinant alone. Interpreting the stored mean as electric charge and adding a Maxwell field require extra physics.

## A positive variance can still give negative source energy

The register guarantees $q^2\le k^2\le kn$, hence $u\ge0$. It does **not** guarantee $M'\ge QQ'/r$. In a smooth sequence of identical positive signs, $Q=2M$, so
$$
M'-QQ'/r=M'(1-4M/r).
$$
When $M'>0$ and $2M<r<4M$, the required ingoing stream has negative energy density. At $k/n=3/4$ the variance is $3/16$ and the required flux coefficient is $-M'/2$. Fractions of occupied slots here label a smooth scaling limit. One must not assign derivatives to a single integer jump.

The sign problem for a prescribed ingoing charged flux is known. See [the critical-radius analysis](https://arxiv.org/pdf/1512.02422#page=2) and [Ori on charged null flow](https://authors.library.caltech.edu/records/8m9c1-1hx79). Charged matter can experience a Lorentz force. The passive register has no turning or field-energy exchange law. In this range it fails as an everywhere positive ingoing matter model. A successful extension must predict how the source evolves rather than discard the inconvenient arrivals.

