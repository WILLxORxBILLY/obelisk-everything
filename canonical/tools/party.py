"""Compare two party measurements on one return recovered from native outputs."""
from pathlib import Path
import tempfile

import sympy as S

from cross_return import determinant_ratio
from plane import CHARTS, central
from replay import WORK, require

# Frozen outputs of menu.py. Its search can be repeated independently.
WORDS = {
    'E': [1,2,4,16,1,32,2,64,4,16,1,6,64,32,6,16,4,64,2,32,6],
    'U': [1,2,4,128,32,64,1,2,4,128,6,64,32,6,1,4,2,128,64,32,6],
}


def restriction(rows, readings, tag):
    # Invert the comparison profile on ten bits by exhaustive lookup.
    inverse = {tuple((x & r).bit_count() % 2 for r in rows+[512,256]): x
               for x in range(1024)}
    require(len(inverse) == 1024, 'degenerate profile')
    states = [512+e+x for e in (0,256) for x in (0,1,2)]
    action = S.zeros(6)
    for j,x in enumerate(states):
        # Linearity of each turn allows extension of the observed basis columns.
        signature = tuple(sum(v for i,v in enumerate(readings[f'{tag}bit{k}'])
                              if (x >> i) & 1) % 2 for k in range(10))
        action[states.index(inverse[signature]),j] = 1
    return action


def main():
    blocks = [[0,3],[1,4],[2,5]]
    for name,rows in CHARTS.items():
        with tempfile.TemporaryDirectory(dir=WORK) as tmp:
            readings = central(rows,Path(tmp)/'return.obl',WORDS[name])
        turn = restriction(rows,readings,'y')
        require(restriction(rows,readings,'z') == S.eye(6), 'correction')
        for mixed in (False,True):
            # Columns define the measurement, supplied outside Fundamental.
            u = S.eye(3) - (S.Rational(2,3) if mixed else 0)*S.ones(3)
            basis = S.diag(S.eye(3),S.I*u)
            require(basis.H*basis == S.eye(6), 'nonunitary')
            gamma = -S.I*basis.H*turn*basis
            require(all(x.is_real for x in gamma) and gamma.T == -gamma and
                    gamma**2 == -S.eye(6), 'impure')
            total = 0
            for k in blocks:
                i,j = [b for b in blocks if b != k]
                path = gamma.extract(i,k)*gamma.extract(k,j)
                total += S.trace(path.T*path)
            ratio = determinant_ratio(gamma,blocks)
            expected = (S.Rational(32,27), S.Rational(125,81)**2) if mixed else (0,1)
            require((total,ratio) == expected, 'party split')
            print(name,'mixed' if mixed else 'coordinate','Sigma',total,'ratio',ratio)


if __name__ == '__main__':
    main()
