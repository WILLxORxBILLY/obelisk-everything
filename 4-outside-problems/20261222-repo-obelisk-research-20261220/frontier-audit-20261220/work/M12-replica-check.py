from collections import Counter
from fractions import Fraction
from itertools import product

def partition(amplitudes, n):
    total = 0
    supported_terms = 0
    for ket in product(amplitudes, repeat=n*n):
        bra = tuple((ket[(i+1)%n*n+j][0], ket[i*n+(j+1)%n][1],
                     ket[i*n+j][2])
                    for i, j in product(range(n), repeat=2))
        weight = 1
        for ket_word, bra_word in zip(ket, bra):
            weight *= amplitudes[ket_word] * amplitudes.get(bra_word, 0)
        supported_terms += weight != 0
        total += weight
    return Fraction(total, sum(a*a for a in amplitudes.values())**(n*n)), supported_terms

w = {(1,0,0):1, (0,1,0):1, (0,0,1):1}
bog = {(0,0,0):-1, (0,1,1):1, (1,1,0):1}
dimer = {(0,0,0):1, (0,1,1):1, (1,0,1):1, (1,1,0):1}
non_gaussian = {(0,0,0):2, (1,1,0):1, (2,0,1):1, (3,1,1):-1}
for state in (w, bog, dimer, non_gaussian):
    print(partition(state, 2), partition(state, 3))
