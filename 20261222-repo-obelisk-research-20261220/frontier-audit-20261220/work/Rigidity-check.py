from collections import Counter
from fractions import Fraction
from itertools import combinations_with_replacement, product

def pauli_forms_on_real_vectors(qubits):
    dimension = 1 << qubits
    forms = []
    for x, z in product(range(dimension), repeat=2):
        y_count = (x & z).bit_count()
        if y_count % 2:
            continue
        form = Counter()
        for basis in range(dimension):
            sign = (-1) ** ((z & basis).bit_count() + y_count // 2)
            form[tuple(sorted((basis, basis ^ x)))] += sign
        forms.append(form)
    return forms

def product_polynomials(left, right):
    result = Counter()
    for first, a in left.items():
        for second, b in right.items():
            result[tuple(sorted(first + second))] += a * b
    return {monomial: c for monomial, c in result.items() if c}

def exact_rank(columns):
    pivots = {}
    for column in columns:
        residual = {monomial: Fraction(c) for monomial, c in column.items()}
        while residual:
            leading = min(residual)
            coefficient = residual[leading]
            if leading not in pivots:
                pivots[leading] = {monomial: c / coefficient for monomial, c in residual.items()}
                break
            for monomial, c in pivots[leading].items():
                updated = residual.get(monomial, 0) - coefficient * c
                if updated:
                    residual[monomial] = updated
                else:
                    residual.pop(monomial, None)
    return len(pivots)

for qubits in (1, 2):
    forms = pauli_forms_on_real_vectors(qubits)
    probabilities = [product_polynomials(f, f) for f in forms]
    columns = [product_polynomials(a, b) for a, b in combinations_with_replacement(probabilities, 2)]
    rank = exact_rank(columns)
    print(f"real n={qubits} columns={len(columns)} rank={rank} nullity={len(columns)-rank}")

amplitudes = [1, 2, 2, 3j]
rows = [15, 14, 4, 8]
checks = []
for q in range(16):
    bits = [(q >> position) & 1 for position in range(4)]
    x = 2 * bits[0] + bits[2]
    z = 2 * bits[1] + bits[3]
    y_count = (x & z).bit_count()
    overlap = (1j ** y_count) * sum((-1) ** ((z & basis).bit_count()) *
                                      amplitudes[basis ^ x] * amplitudes[basis]
                                      for basis in range(4))
    if overlap:
        checks.append((q, sum(bits[i] * ((rows[i] & q).bit_count() % 2) for i in range(4)) % 2))
assert all(value == 1 for _, value in checks)
print("c=1 witness (label, quadratic):", checks)
