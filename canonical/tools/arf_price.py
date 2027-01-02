"""Independent check of the J8 linear-query prices. Python 3.10+."""
J = [22, 41, 73, 134, 97, 146, 148, 104]
X = range(256)

def bit(a, x):
    return (x & a).bit_count() % 2

def q(x):
    return sum(bit(1 << i, x) * bit(row & ~((2 << i)-1), x)
               for i,row in enumerate(J)) % 2

def arf(c):
    gauss = sum((-1)**(q(x) ^ bit(c,x)) for x in X)
    assert abs(gauss) == 16
    return int(gauss < 0)

values = [arf(c) for c in X]
assert values == list(map(q, X))
assert sum(values) == 120 and 120 % 16 != 0
# Every nonzero fixed-panel kernel has a pair of conflicting labels.
assert all(any(values[x] != values[x ^ h] for x in X) for h in range(1,256))
# Even-weight chart vertices are 0,3,5,6. The remaining vertices 1,2,4,7
# are independent in the cube. Each term has exactly one endpoint on each side.
left = (0,3,5,6)
for x in X:
    mask = 0
    for i in left:
        if bit(1 << i, x):
            mask ^= J[i]
    assert bit(mask, x) == values[x]
print("256 Gauss sums, 255 kernel tests and 256 adaptive paths passed.")
