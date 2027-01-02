"""Validated complete phase-circle cover along an off-midpoint stress path."""

from flint import arb, arb_mat, ctx, fmpq
import sympy as sp

from verify_critical_three_phase_gram import circle_interval, fixture
from verify_critical_three_saturated import saturated_phase

MARGIN = fmpq(1, 20_000)
COEFFICIENTS = (
    (fmpq(25663, 10_000_000), -fmpq(3301, 625_000), fmpq(353507, 10_000_000)),
    (fmpq(87, 625_000), -fmpq(6161, 5_000_000), fmpq(6537, 250_000)),
)


def ball(x):
    return arb(str(x))


def cayley_basis():
    """Real coefficient rows multiplying the complex Fourier data."""
    T = sp.Symbol("t", real=True)
    J = sp.I * sp.sqrt(2)
    rational = []
    for j in range(1, 4):
        p = sp.Poly(sp.expand((1+J*T)**(3+j)*(1-J*T)**(3-j)), T)
        rational.append((
            [ball(2*sp.re(p.nth(k))) for k in range(7)],
            [ball(-2*sp.im(p.nth(k))/sp.sqrt(2))*arb(2).sqrt() for k in range(7)],
        ))
    return rational


def bounds(middle, masses, seed, basis):
    levels = [arb(-1), middle, arb(1)]
    b = list(map(ball, masses))
    mean = sum(bi*yi for bi,yi in zip(b,levels))
    V = sum(bi*(yi-mean)**2 for bi,yi in zip(b,levels))
    g = -sum(yi*ball(gi[0]) for yi,gi in zip(levels,seed))
    if not V > 0:
        return None
    axis = ball(seed[0][0])+g*b[0]*(-1-mean)/V
    lam = g/V.sqrt()
    if not (0 < lam < 1 and axis > 0):
        return None
    m,*_ = circle_interval(levels,b,lam)
    # The seed phase rotates gamma, and hence conjugates the u-circle phase.
    coeffs = [(m[0].real-ball(MARGIN))*value for value in (1,0,6,0,12,0,8)]
    for word,(real_basis,imag_basis) in zip(m[1:],basis):
        word = word.conjugate()
        for k,(real,imag) in enumerate(zip(real_basis,imag_basis)):
            coeffs[k] += real*word.real+imag*word.imag
    return coeffs


def gram_rows(a, free):
    x,y,z = map(ball,free)
    return [[a[0],a[1]/2,x,y],
            [a[1]/2,a[2]-2*x,a[3]/2-y,z],
            [x,a[3]/2-y,a[4]-2*z,a[5]/2],
            [y,z,a[5]/2,a[6]]]


def verify():
    levels, masses, seed = fixture(("-1","32/125","1"),"27/67","11/36","-58/65")
    basis = cayley_basis()
    exact, denominator = saturated_phase(levels,masses,seed)
    shift = denominator*MARGIN
    observed = bounds(ball(levels[1]),masses,seed,basis)
    assert all(obs.contains(ball(exact[k]-shift[k])) or obs.overlaps(ball(exact[k]-shift[k]))
               for k,obs in enumerate(observed))
    intervals = ((fmpq(-7,8),fmpq(43,50)), (fmpq(43,50),fmpq(7,8)))
    for domain,free in zip(intervals,COEFFICIENTS):
        stack = [(*domain,0)]
        leaves = splits = 0
        while stack:
            lo,hi,depth = stack.pop()
            mid,rad = (lo+hi)/2,(hi-lo)/2
            a = bounds(arb(str(mid),str(rad)),masses,seed,basis)
            if a is not None:
                G = gram_rows(a,free)
                if all(arb_mat([row[:j] for row in G[:j]]).det() > 0 for j in range(1,5)):
                    leaves += 1
                    continue
            assert depth < 25, (lo,hi)
            splits += 1
            stack.extend(((lo,mid,depth+1),(mid,hi,depth+1)))
        assert leaves == splits+1
        print("Full phase circle on",domain,"certified leaves and splits",leaves,splits,flush=True)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    ctx.prec = 128
    verify()
