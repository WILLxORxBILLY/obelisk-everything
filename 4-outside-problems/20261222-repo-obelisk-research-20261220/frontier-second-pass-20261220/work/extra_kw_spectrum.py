from math import lcm
from sympy import isprime, primitive_root, sqrt_mod

def cycle_left(word, L, j):
    mask = (1 << L) - 1
    return ((word >> j) | (word << (L-j))) & mask

def traces(L):
    n = 1 << L
    mask = n - 1
    even_t, odd_t, signed = [], [], []
    for j in range(L):
        fixed = flipped = sign_sum = 0
        for x in range(n):
            v = cycle_left(x, L, j)
            fixed += (v == x)
            flipped += (v ^ mask == x)
            # The diagonal of T^j D takes output word T^{-j}x in the unshifted D kernel.
            y = cycle_left(x, L, (-j) % L)
            s = bin(x & (y ^ cycle_left(y, L, L-1))).count("1") % 2
            sign_sum += 1 - 2*s
        even_t.append((fixed+flipped)//2)
        odd_t.append((fixed-flipped)//2)
        signed.append(sign_sum)
    return even_t, odd_t, signed

def counts(L):
    n = 1 << L
    stride = lcm(8,2*L)
    p = next(j for j in range(1+stride*(1+n//stride),10*n+stride,stride) if isprime(j))
    z = pow(int(primitive_root(p)), (p-1)//(2*L), p)
    root = int(sqrt_mod(pow(2,L+1,p),p))
    ev, od, signs = traces(L)
    powers_even = [v for pair in zip(ev,[x*pow(root,-1,p)%p for x in signs]) for v in pair]
    def fft_counts(vals, w):
        q=len(vals)
        return [sum(t*pow(w,(-j*k)%q,p) for j,t in enumerate(vals))*pow(q,-1,p)%p
                for k in range(q)]
    m_even=fft_counts(powers_even,z)
    m_odd=fft_counts(od,z*z%p)
    assert sum(m_even)==sum(m_odd)==n//2
    return m_even,m_odd

for L in range(2,13):
    ev, od=counts(L)
    assert all(od)
    assert all(ev) == (L>=5)
    print(f"L={L:2} even={sum(x>0 for x in ev)}/{2*L} odd={sum(x>0 for x in od)}/{L}")
